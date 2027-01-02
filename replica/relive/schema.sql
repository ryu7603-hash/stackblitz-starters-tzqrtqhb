-- Relive clone ("after the fact, lightweight") — first migration
-- Postgres on Supabase. Access: row level security on every table.
-- Times are timestamptz (UTC). Money is not stored here (store subscriptions come from RevenueCat).

create extension if not exists postgis;
create extension if not exists pgcrypto;

-- updated_at helper
create or replace function set_updated_at() returns trigger
language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

-- 1. profiles: one row per auth user
create table profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  avatar_path text,
  default_visibility text not null default 'private'
    check (default_visibility in ('private','friends','public')),
  units text not null default 'metric' check (units in ('metric','imperial')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2. privacy_zones: parts of a route hidden from anyone but the owner (home, work)
create table privacy_zones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(user_id) on delete cascade,
  label text not null default '',
  center geography(Point, 4326) not null,
  radius_m integer not null default 300 check (radius_m between 100 and 2000),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index on privacy_zones (user_id);

-- 3. activities: one trip / day / outing, however it was built
create table activities (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(user_id) on delete cascade,
  title text not null default '',
  kind text not null default 'trip'
    check (kind in ('trip','walk','run','ride','hike','ski','drive','other')),
  -- where the route came from; 'mixed' when several were merged
  source text not null
    check (source in ('photos','timeline','gpx','recording','mixed')),
  status text not null default 'draft'
    check (status in ('draft','composing','ready','failed')),
  started_at timestamptz,
  ended_at timestamptz,
  timezone text,                       -- IANA name at the start point, e.g. Asia/Tokyo
  distance_m integer check (distance_m >= 0),
  duration_s integer check (duration_s >= 0),
  elevation_gain_m integer check (elevation_gain_m >= 0),
  route geography(LineStringZ, 4326),  -- matched, simplified route (owner view)
  public_route geography(LineStringZ, 4326), -- same route with privacy zones cut out
  bbox geometry(Polygon, 4326),
  visibility text not null default 'private'
    check (visibility in ('private','friends','public')),
  share_slug text unique,              -- set when first shared; random, not guessable
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint time_order check (ended_at is null or started_at is null or ended_at >= started_at)
);
create index on activities (user_id, started_at desc);
create index on activities (visibility) where visibility = 'public';
create index on activities using gist (bbox);

-- 4. activity_inputs: raw inputs kept so a route can be rebuilt (GPX file, timeline export summary, photo cluster)
create table activity_inputs (
  id uuid primary key default gen_random_uuid(),
  activity_id uuid not null references activities(id) on delete cascade,
  user_id uuid not null references profiles(user_id) on delete cascade,
  kind text not null check (kind in ('photos','timeline','gpx','fit','tcx','recording')),
  storage_path text,                   -- raw file in storage, if any (GPX etc.); timeline JSON is NOT uploaded whole
  point_count integer not null default 0 check (point_count >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index on activity_inputs (activity_id);
create index on activity_inputs (user_id);

-- 5. segments: parts of the route by travel mode (decides map matching and how the video shows it)
create table segments (
  id uuid primary key default gen_random_uuid(),
  activity_id uuid not null references activities(id) on delete cascade,
  seq integer not null check (seq >= 0),
  mode text not null default 'unknown'
    check (mode in ('walk','bike','car','bus','train','ferry','plane','stay','unknown')),
  mode_confidence real check (mode_confidence between 0 and 1),
  mode_set_by_user boolean not null default false,
  start_at timestamptz,
  end_at timestamptz,
  matched boolean not null default false, -- snapped to roads / rails / great circle
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (activity_id, seq)
);

-- 6. track_points: the route as points (after simplification; a few hundred to a few thousand per activity)
create table track_points (
  activity_id uuid not null references activities(id) on delete cascade,
  seq integer not null check (seq >= 0),
  segment_id uuid references segments(id) on delete set null,
  t timestamptz,                       -- null for points added by map matching between samples
  lat double precision not null check (lat between -90 and 90),
  lon double precision not null check (lon between -180 and 180),
  ele real,
  origin text not null check (origin in ('photo','timeline','gpx','recording','matched','manual')),
  primary key (activity_id, seq)
);
create index on track_points (segment_id);

-- 7. media: photos and clips chosen for the video (only chosen ones are uploaded, resized on device)
create table media (
  id uuid primary key default gen_random_uuid(),
  activity_id uuid not null references activities(id) on delete cascade,
  user_id uuid not null references profiles(user_id) on delete cascade,
  kind text not null check (kind in ('photo','clip')),
  storage_path text not null,
  taken_at timestamptz,
  lat double precision check (lat between -90 and 90),
  lon double precision check (lon between -180 and 180),
  placed_seq integer,                  -- index into track_points where the camera stops
  placed_manually boolean not null default false,
  display_ms integer not null default 2500 check (display_ms between 500 and 15000),
  sort_order integer not null default 0,
  width integer, height integer, duration_ms integer,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index on media (activity_id, sort_order);
create index on media (user_id);

-- 8. music_tracks: royalty-free tracks licensed for social distribution
create table music_tracks (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  artist text not null default '',
  license text not null,               -- licence name / proof reference
  storage_path text not null,
  duration_ms integer not null check (duration_ms > 0),
  premium boolean not null default true,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 9. videos: one rendered output per activity version
create table videos (
  id uuid primary key default gen_random_uuid(),
  activity_id uuid not null references activities(id) on delete cascade,
  user_id uuid not null references profiles(user_id) on delete cascade,
  version integer not null default 1 check (version >= 1),
  status text not null default 'queued'
    check (status in ('queued','rendering','done','failed','superseded')),
  quality text not null default 'sd' check (quality in ('sd','hd')),
  aspect text not null default '9:16' check (aspect in ('9:16','16:9','1:1')),
  theme text not null default 'default',
  music_track_id uuid references music_tracks(id) on delete set null,
  speed real not null default 1.0 check (speed between 0.5 and 2.0),
  end_credits boolean not null default true,
  storage_path text,
  poster_path text,
  duration_ms integer,
  error text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (activity_id, version)
);
create index on videos (user_id, created_at desc);
create index on videos (activity_id, status);

-- 10. render_jobs: the queue (Postgres, claimed with FOR UPDATE SKIP LOCKED — no extra queue service)
create table render_jobs (
  id uuid primary key default gen_random_uuid(),
  video_id uuid not null references videos(id) on delete cascade,
  status text not null default 'queued'
    check (status in ('queued','running','done','failed')),
  priority smallint not null default 0, -- 10 for subscribers
  attempts smallint not null default 0 check (attempts between 0 and 5),
  run_after timestamptz not null default now(),
  locked_at timestamptz,
  locked_by text,
  error text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index on render_jobs (status, priority desc, run_after) where status = 'queued';
-- a double tap on "create" must not queue two renders of the same video
create unique index render_jobs_one_live_per_video on render_jobs (video_id)
  where status in ('queued','running');

-- 11. entitlements: subscription state, written only by the RevenueCat webhook
create table entitlements (
  user_id uuid primary key references profiles(user_id) on delete cascade,
  plan text not null default 'free' check (plan in ('free','plus')),
  platform text check (platform in ('ios','android','web')),
  product_id text,
  status text not null default 'none'
    check (status in ('none','trial','active','grace','expired','cancelled')),
  expires_at timestamptz,
  store_customer_id text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 12. webhook_events: idempotency for incoming webhooks (they arrive twice)
create table webhook_events (
  id uuid primary key default gen_random_uuid(),
  provider text not null check (provider in ('revenuecat')),
  event_id text not null,
  payload jsonb not null,
  processed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (provider, event_id)
);

-- updated_at triggers
do $$ declare t text; begin
  foreach t in array array['profiles','privacy_zones','activities','activity_inputs','segments',
    'media','music_tracks','videos','render_jobs','entitlements','webhook_events'] loop
    execute format('create trigger %I_updated before update on %I for each row execute function set_updated_at()', t, t);
  end loop;
end $$;

-- Row level security ------------------------------------------------------
alter table profiles enable row level security;
alter table privacy_zones enable row level security;
alter table activities enable row level security;
alter table activity_inputs enable row level security;
alter table segments enable row level security;
alter table track_points enable row level security;
alter table media enable row level security;
alter table music_tracks enable row level security;
alter table videos enable row level security;
alter table render_jobs enable row level security;
alter table entitlements enable row level security;
alter table webhook_events enable row level security;

create policy own_profile on profiles for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own_zones on privacy_zones for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own_activities on activities for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own_inputs on activity_inputs for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own_media on media for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own_videos_read on videos for select using (user_id = auth.uid());

create policy own_segments on segments for all
  using (exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid()))
  with check (exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid()));
create policy own_points on track_points for all
  using (exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid()))
  with check (exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid()));

create policy music_read on music_tracks for select using (active);
create policy own_entitlement_read on entitlements for select using (user_id = auth.uid());
-- render_jobs and webhook_events: no policies = no client access; only the server (service role) touches them.
-- Public share pages are served by the web server with the service role, reading only
-- activities.public_route and done videos where visibility = 'public' (raw track_points never leave).
