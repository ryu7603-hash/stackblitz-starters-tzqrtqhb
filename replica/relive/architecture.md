# Architecture: 仮称「あとから 3D」（Relive の中心機能を、記録なし・軽量で作り直す）

前提: `recon.md` と `features.csv`（方針「Relive より軽く」: 記録しなくても、写真・タイムライン・GPX から後で 3D 動画を作る。初期設定で位置情報の許可なし、重い処理は端末でやらない）。

## Stack

| layer | choice | why |
| --- | --- | --- |
| mobile | Expo（React Native）+ TypeScript | iOS/Android を1本で。写真ライブラリ（expo-media-library）、ファイル読み込み、プッシュ通知が揃う。常時位置情報は使わない |
| web | Next.js（App Router）+ TypeScript | 共有リンクの視聴ページ（S11）、インタラクティブ 3D（S09）、**動画の描画ページ**（レンダラーが開く）を同じコードで |
| 3D 地図 | MapLibre GL JS（地形つき、カメラはルート追従を自前実装） | オープンソースでライセンス料なし。Web 表示と動画描画で同じシーンを使い回せる |
| 地図データ | 日本から開始: 国土地理院の標高タイル＋空中写真タイル（出典表示）。海外展開時に MapTiler など | 日本は無料で出典表示だけ。動画にして配る使い方の可否は**各提供元の規約を着手前に確認**（下の「噛みつく所」） |
| database | Postgres（Supabase）＋ PostGIS | ルート・範囲・プライバシーゾーンの計算を DB で。1つの DB で完結 |
| ORM | Drizzle（マイグレーションは `schema.sql` を初回に） | SQL に近く、PostGIS の生 SQL も書きやすい |
| auth | Supabase Auth（Apple / Google / メール） | App Store は他社ログインを出すなら Apple ログインが必要 |
| 課金 | RevenueCat（App Store / Google Play のアプリ内課金）、Web は将来 Stripe | スマホのサブスクはアプリ内課金が必須。RevenueCat がレシート検証と状態管理を肩代わり |
| ルートの補正 | Valhalla（自前ホスト、OSM データ）で map matching。電車は OSM の線路形状を PostGIS で、飛行機は大圏航路 | 公式 API・自分の鍵・自分のサーバーだけ。OSM は ODbL の出典表示 |
| 動画の描画 | レンダラー: コンテナ上のヘッドレス Chromium（Playwright）で描画ページを開き、1フレームずつ進めて撮り、ffmpeg で mp4 | 同じ Web シーンを使えるので作る物が1つで済む。まずは CPU（720p）、遅ければ GPU インスタンスへ |
| jobs | Postgres のキュー（`render_jobs` を `FOR UPDATE SKIP LOCKED` で取る）＋ Supabase Cron（掃除） | キュー専用サービスを増やさない |
| files | Supabase Storage（写真・動画・GPX） | 署名 URL で期限つき配信 |
| push | Expo Notifications | 「動画ができました」 |
| email | Resend（ログイン・アカウント削除の確認だけ） | 最小限 |
| hosting | Web: Vercel。レンダラーと Valhalla: Fly.io（コンテナ） | レンダラーは長時間処理なので Vercel 関数に載せない |

マイクロサービスにはしない。外に出すのは「長く重い」レンダラーと Valhalla の2つだけ。

## Schema

Tables: **12**。Access rules: **Postgres RLS（全テーブル）**。キューと webhook はクライアントから触れない（サーバーの service role だけ）。

`replica/relive/schema.sql`（初回マイグレーション。pglast で構文を確認済み、51文。実 DB での適用はまだ）。

| table | 役割 | 消したとき |
| --- | --- | --- |
| profiles | ユーザー設定（公開範囲の初期値、単位） | auth ユーザー削除でカスケード |
| privacy_zones | 自宅などを公開ルートから切り取る円 | ユーザーと一緒に |
| activities | 1回の旅・外出。`route`（本人用）と `public_route`（ゾーンを切り取った公開用）を分けて持つ | ユーザーと一緒に。中身すべてカスケード |
| activity_inputs | 元になった入力（GPX ファイルなど）。作り直せるように残す。タイムラインの JSON 全体はアップロードしない | アクティビティと一緒に |
| segments | 移動手段ごとの区間（徒歩・車・電車・飛行機・滞在…）と推定の確からしさ | アクティビティと一緒に |
| track_points | 間引いたルートの点（数百〜数千） | アクティビティと一緒に。区間を消したら null |
| media | 動画に入れる写真・クリップ（選んだものだけ、端末で縮小してから上げる）、止まる位置、表示時間 | アクティビティと一緒に |
| music_tracks | SNS 配布まで許諾されたロイヤリティフリー曲 | 曲を消したら動画側は null |
| videos | 描画結果。作り直すたびに version を上げ、古いものは superseded | アクティビティと一緒に |
| render_jobs | 描画キュー。同じ動画の二重投入は部分一意インデックスで防ぐ | 動画と一緒に |
| entitlements | 無料・Plus の状態（RevenueCat の webhook だけが書く） | ユーザーと一緒に |
| webhook_events | (provider, event_id) の一意制約で重複処理を防ぐ | 保持 90 日（掃除ジョブ） |

ソーシャル（follows / likes / comments）、トロフィー、年間まとめは could。2本目以降のマイグレーションで足す。

## API

クライアントの単純な読み書き（自分の activities / media / privacy_zones / profiles）は **Supabase クライアント＋RLS** で直接行う。下は、サーバーでやる必要がある処理だけ。

### F01 日付を選んで後から作る（中心）

| method path | does | who | input | output | flow |
| --- | --- | --- | --- | --- | --- |
| （端末内） | その日の写真を読み、時刻と位置で並べ、位置のある写真から骨格を作る。候補を選ばせる | 本人 | 日付 | 候補写真・粗い点 | F01 |
| POST /api/activities | 下書きを作る（source、timezone、間引いた点、選んだ写真の位置と時刻） | ログイン済み | points[]（最大 5,000）、photos[]（メタデータのみ）、date、tz | activity_id | F01 |
| POST /api/media/upload-url | 選んだ写真・クリップの署名付きアップロード URL | 本人 | activity_id、件数、サイズ | URL[]。無料10・Plus100 を超えたら 403 | F01 |
| POST /api/activities/:id/compose | 移動手段の推定 → Valhalla で道・線路に沿わせる → 統計 → プライバシーゾーンで `public_route` を作る → 写真の止まる位置を決める | 本人 | —（または区間ごとの手段の上書き） | status=ready、ルート、統計 | F01 F04 |
| POST /api/activities/:id/videos | 描画を予約（version を上げ、render_jobs に投入。Plus は priority 10） | 本人 | quality、aspect、theme、music_track_id、speed、end_credits（Plus 限定の項目はサーバーで権限確認） | video_id | F01 F04 |
| GET /api/videos/:id | 状態と、完了なら署名 URL | 本人 | — | status、url、poster | F01 |

### F02 / F03 取り込み（タイムライン・GPX）

| method path | does | who | input | output | flow |
| --- | --- | --- | --- | --- | --- |
| （端末内） | Google タイムラインの書き出し JSON を読み、選んだ日付の区間だけ点にする。ファイル全体は送らない | 本人 | ファイル | 点と移動手段のヒント | F02 |
| POST /api/imports/gpx | GPX / FIT / TCX を保存して解析、下書きを作る | ログイン済み | ファイル（最大 20MB） | activity_id | F03 |
| POST /api/activities/:id/merge | 写真の骨格にタイムライン・GPX の点を重ねる（時刻で統合） | 本人 | input の種類と点 | 更新されたルート | F01 F02 |

### F04 直す・F05 シェア

| method path | does | who | input | output | flow |
| --- | --- | --- | --- | --- | --- |
| PATCH /api/activities/:id/segments/:seq | 区間の移動手段を手で直す → 再 compose | 本人 | mode | ルート | F04 |
| PATCH media（Supabase 直接） | 写真の止まる位置・表示時間・並び | 本人 | placed_seq、display_ms、sort_order | — | F04 |
| POST /api/activities/:id/share | share_slug を発行し visibility を public に | 本人 | — | URL | F05 |
| GET /v/:slug（Web ページ） | 公開動画と `public_route` だけを表示。アプリなしで視聴 | 誰でも | — | HTML（OGP つき） | F05 |
| GET /render/:videoId?token=（Web ページ） | レンダラー専用の描画ページ。短命トークンで保護 | レンダラーのみ | — | 3D シーン | 内部 |

### アカウント・課金

| method path | does | who | input | output | flow |
| --- | --- | --- | --- | --- | --- |
| POST /api/webhooks/revenuecat | サブスク状態を entitlements に反映（署名確認、webhook_events で重複排除） | RevenueCat | イベント | 200 | 課金 |
| DELETE /api/account | ストレージのファイルを消してから auth ユーザー削除（カスケード） | 本人 | 確認 | 202 | 設定 |

Webhooks in: RevenueCat。 Webhooks out: なし（Expo プッシュのみ）。

Jobs:
- **renderer**（Fly.io、常駐ワーカー。キューが空なら縮退）: render_jobs を1件取る → 描画ページを開く → フレームを撮る → ffmpeg → Storage → videos.done → プッシュ。失敗は最大3回、間隔を伸ばして再試行。
- **stale-locks**（5分ごと）: 15分以上 running のジョブを queued に戻す。
- **cleanup**（毎日）: superseded の古い動画ファイル、どこからも参照されないファイル、90日より古い webhook_events を消す。
- **valhalla-tiles**（月1）: OSM データを更新して Valhalla のタイルを作り直す。

元アプリ（Relive）の非公開エンドポイントは使わない。外部は地理院タイル、OSM、RevenueCat、Expo など、公式の公開 API を自分の鍵で使うだけ。

## The parts that bite

- **time zones**: 写真の撮影時刻（EXIF）には時差の情報がないことが多い。撮影地点の緯度経度からタイムゾーンを引いて UTC に直す。海外旅行や日付をまたぐ移動では「その日」の区切りを現地時刻で決める。
- **idempotency**: RevenueCat の webhook は二重に届く → webhook_events の一意制約。「作成」の連打 → render_jobs の部分一意インデックス。compose は入力が同じなら同じ結果を返す作りにする。
- **races**: 描画中に編集して作り直す → videos.version を上げ、古い描画が後から終わっても superseded として捨てる。
- **rate limits / タイル**: レンダラーが 1本ごとに地図タイルを大量に取る。タイルはレンダラー側でキャッシュし、提供元の利用条件（アクセス量、動画での再配布）を守る。地理院タイルは出典表示と利用規約の確認が前提。
- **地図の規約**: 動画に焼き込んで SNS で配れるかどうかは提供元ごとに違う。**着手前に必ず確認**。ここがだめなら地図の選び方から変わる。
- **file size**: 写真は端末で長辺 1920px に縮小してから上げる。クリップは1本 30 秒・100MB まで。GPX は 20MB まで。
- **描画コスト**: 1本の描画時間（＝サーバー代）が事業性を決める。最初に試作で「720p・30秒の動画が何秒で描けるか」を測る。
- **offline**: 写真の読み込みと骨格作りは端末でオフラインでも可。compose と描画は通信が必要（元アプリと同じ）。
- **プライバシー**: 自宅がばれないよう、公開ページと動画は `public_route` だけを使う。元の点（track_points）は本人以外に出さない。
- **権限と審査**: 初期は写真ライブラリの許可だけ。iOS の「選択した写真のみ」でも動くようにする。位置情報（常時）は任意の軽量記録モードを入れる時だけ、目的を説明して求める。
- **GDPR / 削除**: アカウント削除はストレージのファイル → DB のカスケードの順に消す。写真の位置の解析は端末内で行い、アップロードは選んだものだけ。
- **search / realtime / multi-tenancy / email**: 今回はほぼ不要。フィードを作る時に見直す。

## Build order

1. **Vertical slice（最初の 2〜3 週）**: 日付を選ぶ → 位置つき写真から骨格（直線つなぎ、補正なし）→ 下書き保存 → 720p で 3D 動画を描画 → 見る・端末に保存。
   - screens: S02（簡易ホーム）, S05, S07, S08, S10
   - tables: profiles, activities, track_points, media, videos, render_jobs
   - routes: POST /api/activities, POST /api/media/upload-url, POST /api/activities/:id/videos, GET /api/videos/:id, /render/:videoId
   - **同時に検証するリスク**: 描画時間、地形タイルの見え方、地図規約の確認
2. **Must-haves**
   - light: Valhalla の補正と移動手段の区間（segments）、タイムライン取り込み（端末で解析）、GPX 取り込み、compose、写真の自動配置と手動修正（S06）
   - video: 写真の地点で止まる演出、最後の統計
   - share / privacy: 共有ページ（S11）、公開範囲、プライバシーゾーン
   - billing / account: RevenueCat、写真の上限、entitlements、設定とアカウント削除（S19）、地図と OSM の出典表示
   - UX: 生成完了のプッシュ通知、ホーム（S02 の本来の形）
3. **Should-haves**: HD、テーマ色、BGM、インタラクティブ 3D（S09、Web）、全アクティビティの地図（S13）、クリップ、軽量記録モード（任意・大きく動いた時と滞在だけ）、記録時の間引き、外部トラッカー連携（各社の審査）。そのあと could（速度調整、優先処理、ソーシャル、トロフィー、年間まとめ）。
4. **Fixes from replica-entrepreneur**: 未実施。`/replica-entrepreneur` を回したら、その結果をここに追加する。
