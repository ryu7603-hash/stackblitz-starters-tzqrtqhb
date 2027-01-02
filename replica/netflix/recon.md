# Recon map: Netflix (Web)

Scope: 視聴の基本ループ — サインアップ・プラン選択 → プロフィール選択 → ホームの作品棚 → 作品詳細 → 再生 → 続きから見る、とサブスク課金
For: 一般向けに販売する動画配信プラットフォーム（他社が自前の動画をサブスク配信できる SaaS）
Date: 2026-12-20

> 方針: 公開情報のみ（clean-room）。Netflix の利用規約は「ロボット・スクレイパー等の自動手段でのアクセス」と
> 「リバースエンジニアリング」を禁止している（競合開発の禁止条項は見当たらない）。ヘルプ記事を少数、手動の速さで読んだだけで、
> ユーザーのアカウントは使っていない。スクリーンショット（`replica/screens/`）は未取得。ログイン後の画面構成はヘルプ記事の記述からの推定を含む。
> 作品（映画・ドラマ）は全てライセンスコンテンツなので対象外。クローンの中身は販売先の顧客が権利を持つ動画。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | help: Plans and Pricing | https://help.netflix.com/en/node/24926 | 3プラン、同時視聴数、画質、DL台数、追加メンバー、月額のみ |
| 2 | help: Getting started | https://help.netflix.com/en/node/102377 | 全体像: サインイン、プロフィール、検索、アカウント、デバイス |
| 3 | help: プロフィール作成・編集・削除 | https://help.netflix.com/en/node/10421 | 最大5、プロフィールごとの設定一覧、Kids |
| 4 | help: サインアップ | https://help.netflix.com/en/node/112419 | プラン選択 → メール/パスワード → 支払い |
| 5 | help: 検索とブラウズ | https://help.netflix.com/en/node/47765 | 検索対象、Shows/Movies ショートカット、New & Popular、Top 10 |
| 6 | help: おすすめの仕組み | https://help.netflix.com/en/node/100639 | 棚（row）の選択・並び順のパーソナライズ、初回の好み選択 |
| 7 | help: Continue Watching から削除 | https://help.netflix.com/en/node/115312 | 「Remove From Row」 |
| 8 | help: 視聴履歴とデバイス | https://help.netflix.com/en/node/101917 | Watch history、CSV ダウンロード、デバイス一覧 |
| 9 | help: ペアレンタルコントロール | https://help.netflix.com/en/node/264 | 年齢制限、作品ブロック、プロフィールロック PIN、自動再生 |
| 10 | help: 字幕・音声言語 | https://help.netflix.com/en/node/372 | 再生中の Audio & Subtitles メニュー、SDH |
| 11 | 利用規約 | https://help.netflix.com/legal/termsofuse | 自動アクセス・リバースエンジニアリング禁止 |
| 12 | help center トップ | https://help.netflix.com/en | Quick Links（パスワード再設定、メール変更、支払い方法） |

## Core loop

「プロフィールを選ぶ → ホームの棚から作品を選ぶ（または検索）→ 再生 → 途中でやめても『続きを見る』から再開」。ユーザーは見放題のカタログと、どのデバイスからでも続きが見られることに月額を払っている。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | ランディング（ログアウト時） | `/` | 価値訴求とメール入力でサインアップ開始 | ヒーロー、メール入力 CTA、FAQ アコーディオン、フッター | ログアウト |
| S02 | プラン選択 | `/signup/planform` | プランを選ぶ | プランカード（価格・画質・同時視聴数・DL台数・広告有無） | 選択中 |
| S03 | アカウント作成 | サインアップ手順 2 | メール＋パスワード | フォーム | 入力エラー、既存メール |
| S04 | 支払い | サインアップ手順 3 | 支払い方法の登録 | カード入力、プラン確認、変更リンク | 失敗、成功 |
| S05 | サインイン | `/login` | ログイン | メール/パスワード、パスワード再設定リンク | エラー |
| S06 | プロフィール選択 | ログイン直後 | 誰が見るか選ぶ | アバターグリッド（最大5）、プロフィール追加、管理、ロック PIN 入力 | プロフィール1つ、5つ（追加不可）、ロック中 |
| S07 | プロフィール管理・編集 | Manage Profiles | 追加/編集/削除 | 名前、アイコン選択、Kids 切替、年齢制限、言語、自動再生、ロック | 新規、編集、削除確認 |
| S08 | 初回の好み選択 | 新しいプロフィール作成直後 | おすすめの初期化（任意） | 作品ポスターのグリッド、スキップ | 未選択、選択中 |
| S09 | ホーム（Browse） | `/browse` | 作品棚を眺めて選ぶ | ヘッダーナビ（Home / Shows / Movies / New & Popular / My List / 検索 / プロフィール）、ビルボード（大きい自動再生プレビュー）、横スクロールの棚（Continue Watching / Top 10 / ジャンル）、ホバー拡大カード | 新規プロフィール（Continue Watching 無し）、読み込み中、Kids |
| S10 | Shows / Movies 絞り込み | ナビのショートカット | 種類別のホーム | S09 と同じ＋ジャンルのドロップダウン | — |
| S11 | New & Popular | ナビ | 新作・ランキング | 新着の棚、Top 10（順位の大きな数字） | — |
| S12 | 作品詳細モーダル | カードクリック / More info | 作品を知って再生する | トレーラー、再生ボタン、My List 追加、評価（thumbs）、あらすじ、キャスト、年齢区分、シーズン選択＋エピソード一覧（進捗バー）、似ている作品 | 映画、シリーズ、視聴途中、ロック（プラン外） |
| S13 | 再生プレイヤー | `/watch/:id` | 視聴 | 動画、再生/停止、10秒戻る/進む、シークバー、音量、Audio & Subtitles、次のエピソード、エピソード一覧、全画面、イントロスキップ | 読み込み/バッファ、エラー、同時視聴数超過、最終話の終了後 |
| S14 | 検索 | ナビの検索アイコン | 作品を探す | 検索入力、結果グリッド、関連キーワード | 空、結果なし、結果あり |
| S15 | My List | ナビ | 後で見る作品 | ポスターグリッド | 空、一覧 |
| S16 | アカウント | Account | 契約・プロフィールの管理 | 会員情報（メール/電話/パスワード）、プラン（変更）、支払い、解約、プロフィール一覧、デバイス一覧 | 有効、解約予定 |
| S17 | 視聴履歴 | Account → Profiles → Watch history | プロフィールごとの視聴記録 | 日付付きリスト、非表示、Show More、CSV ダウンロード | 空、一覧 |
| S18 | プラン変更 / 解約 | S16 から | 変更・解約 | プランカード、確認、解約確認 | 次回請求日から反映 |

## Flows

```
F01 新規ユーザーがサインアップして最初の作品を見る
    S01 -> S02 プラン選択 -> S03 アカウント作成 -> S04 支払い -> S06 プロフィール -> S08 好み選択（任意）-> S09 -> S12 -> S13
    happy path clicks: 約8
    edge: 支払い失敗、既存メール、好み選択をスキップ

F02 いつもの視聴（コアループ）
    S05 サインイン（または保存済みセッション）-> S06 プロフィール選択 -> S09 ホーム -> Continue Watching のカード -> S13 続きから再生
    happy path clicks: 2（プロフィール → 続きを見る）
    edge: 同時視聴数の上限超え、別デバイスで見た続き、最後まで見た作品は棚から消える、ネットワーク切断

F03 見たい作品を探して再生する
    S09 -> S14 検索（タイトル/ジャンル/人名/言語）-> S12 詳細 -> 再生 -> S13
    happy path clicks: 4（検索 → 入力 → 作品 → 再生）
    edge: 結果なし、年齢制限で表示されない作品

F04 シリーズを続けて見る
    S13 再生終了 -> 「次のエピソード」自動再生のカウントダウン -> 次の話
    happy path clicks: 0
    edge: シーズン最終話、自動再生オフ、「まだ見てる？」確認

F05 後で見るために My List に入れる
    S09 カードのホバー or S12 -> My List に追加 -> S15
    happy path clicks: 1

F06 家族用にプロフィールを追加する（Kids 含む）
    S06 -> プロフィール追加 -> 名前・Kids 切替 -> 保存 -> S08
    happy path clicks: 3
    edge: 5つ目で上限、追加時に PIN 要求

F07 子どもの視聴を制限する
    S16 -> プロフィール -> 年齢区分 / 作品ブロック / プロフィールロック PIN
    happy path clicks: 4

F08 プランを変更する・解約する
    S16 -> S18 -> 選択 -> 確認
    happy path clicks: 3
    edge: 次回請求日から反映、解約後も期間末まで視聴可（推定）

F09 Continue Watching から作品を外す
    S09 カードのホバー -> Remove From Row
    happy path clicks: 2
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| Button | primary（再生・白）、secondary（More info・半透明灰）、icon（＋ / thumbs / 閉じる） | default, hover, focus, disabled | all |
| ヘッダーナビ | 透明（ページ最上部）→ 塗り（スクロール後） | active タブ | S09–S15 |
| ビルボード | 大きい画像 / 自動再生トレーラー | 再生中、ミュート | S09–S11 |
| 作品の棚（Row） | 通常、Top 10（順位付き）、Continue Watching（進捗バー付き） | 読み込み中、左右の矢印、端 | S09–S11 |
| 作品カード | ポスター、横長サムネイル | default、ホバーで拡大（ミニ詳細＋ボタン）、進捗バー、New バッジ | S09–S11, S14, S15 |
| 詳細モーダル | 映画 / シリーズ | 開閉、スクロール | S12 |
| エピソード行 | サムネイル、話数、長さ、あらすじ | 視聴済み・視聴中（進捗） | S12, S13 |
| シーズン選択 | ドロップダウン | — | S12, S13 |
| 動画プレイヤー | — | 再生, 一時停止, バッファ, エラー, 全画面 | S13 |
| シークバー | — | ホバーでサムネイルプレビュー（推定） | S13 |
| Audio & Subtitles メニュー | 音声一覧、字幕一覧 | 選択中 | S13 |
| 次のエピソード カウントダウン | — | カウント中、キャンセル | S13 |
| プロフィールアバター | 通常、Kids、追加（＋）、ロック | 選択、編集モード | S06, S07 |
| PIN 入力 | 4桁 | エラー | S06, S07 |
| プランカード | 3プラン | 選択中 | S02, S18 |
| フォーム入力 | メール、パスワード、カード | エラー、フォーカス | S01, S03–S05, S16 |
| 年齢区分バッジ | 地域ごとの区分 | — | S12, S13 |
| Toast / インライン通知 | — | — | My List 追加など |

## Inferred data model

```
Account        id, email, phone, password_hash, country, created_at
               evidence: help「Getting started」「sign up」(メールかパスワード、国で内容が変わる)
               confidence: high

Plan           id, name (standard_with_ads|standard|premium), price_monthly, currency,
               max_streams (2|4), max_quality (1080p|4k_hdr), max_download_devices (2|6),
               has_ads, max_extra_members (0|1|2)
               evidence: help「Plans and Pricing」
               confidence: high

Subscription   id, account_id, plan_id, status (active|canceled|past_due), billing_day,
               current_period_end, payment_method_id
               evidence: help「Plans and Pricing」(月額のみ、契約日に請求)、「sign up」
               confidence: high

Profile        id, account_id, name, avatar_id, is_kids, maturity_level, blocked_title_ids[],
               lock_pin_hash, language, subtitle_style (json), autoplay_next, autoplay_previews
               evidence: help「create, edit, delete profiles」(最大5、プロフィールごとの設定一覧)、「Parental controls」
               confidence: high

Title          id, type (movie|series), name, synopsis, genres[], cast[], release_year,
               maturity_rating, original_language, artwork (poster, backdrop, logo), trailer_asset_id,
               available_regions[], plan_min (広告プランで見られない作品あり)
               evidence: help「search」(ジャンル・人名・言語で検索)、「recommendations」(ジャンル・キャスト・年)、Plans（lock icon）
               confidence: high

Season         id, title_id, number
Episode        id, season_id, number, name, synopsis, duration_s, thumbnail, video_asset_id
               evidence: シリーズのエピソード一覧（一般的な UI、help「Continue Watching」）
               confidence: medium

VideoAsset     id, renditions (HLS/DASH, bitrate ladder), audio_tracks[], subtitle_tracks[] (sdh flag),
               intro_start_s, intro_end_s
               evidence: help「subtitles」(言語ごとの音声・字幕、SDH)、プランの画質上限
               confidence: medium（intro 区間は guess）

PlaybackProgress  profile_id, title_id, episode_id?, position_s, duration_s, completed, updated_at, hidden_from_row
               evidence: help「Continue Watching」「watch history」
               confidence: high

ViewingHistory profile_id, title_id, episode_id?, watched_at, hidden
               evidence: help「watch history」(日付リスト、非表示、CSV)
               confidence: high

MyListItem     profile_id, title_id, added_at
Rating         profile_id, title_id, value (thumbs_down|up|double_up)
               evidence: help「recommendations」(thumbs up)、Profile 設定一覧（My List、Ratings）
               confidence: high（評価の3段階は guess）

Device / StreamSession  account_id, device_name, last_used_at / profile_id, device_id, started_at, last_heartbeat
               evidence: help「watch history and device activity」、同時視聴数の上限
               confidence: medium

Row (Home)     profile_id, kind (continue_watching|top10|genre|because_you_watched|new), title_ids[], rank
               evidence: help「recommendations」(棚の選択・中身・順序をパーソナライズ)
               confidence: medium
```

Relationships: Account 1-1 Subscription, Account 1-n Profile（最大5）, Title 1-n Season 1-n Episode,
Episode/Title 1-1 VideoAsset, Profile n-n Title（MyList / Rating / Progress / History）, Account 1-n StreamSession

## Feature matrix

See `features.csv`. Must: 17, should: 12, could: 9, skip: 7.

## Out of scope (cannot or should not be cloned)

- Netflix の作品カタログ（映画・ドラマ・ゲーム）とその画像・トレーラー: ライセンスコンテンツ。クローンは顧客自身の動画を配信
- Netflix のおすすめアルゴリズムと視聴データ: 他社の資産。クローンは単純なルール（続きから / 新着 / ジャンル / 人気順）から始める
- DRM のスタジオ認証・CDN（Open Connect）・端末メーカーとの提携（TV アプリ、リモコンの Netflix ボタン）
- 「家庭外共有」判定（Household）: Netflix 独自の端末・ネットワーク判定
- ゲーム、ライブ配信、広告付きプランの広告配信網
- Netflix のブランド、ロゴ、赤のロゴタイプ、Top 10 の見た目そのもの

## Size

Screens 18, flows 9, entities 13.
Hard parts:
1. 動画パイプライン — アップロード → トランスコード（HLS の画質ラダー）→ 配信、字幕・複数音声トラック。Mux / Cloudflare Stream などのマネージド動画 API を使う前提
2. 再生位置の同期と同時視聴数の制限 — 定期的な位置保存（heartbeat）、デバイスをまたいだ「続きから」、プランごとの同時ストリーム上限
3. マルチテナント — 販売先の顧客ごとにカタログ・ブランド・料金・会員を分ける（Stripe Connect 等で顧客側の売上を受ける）

（＋コンテンツ保護: 有料動画には署名付き URL、本格的にやるなら DRM）

Size: **L**（四半期）。顧客1社・Web のみ・マネージド動画 API の MVP なら **M**。
