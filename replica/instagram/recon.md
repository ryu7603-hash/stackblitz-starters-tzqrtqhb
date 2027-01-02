# Recon map: Instagram (iOS / Android)

Scope: 投稿とフィード — 写真/動画の投稿（カルーセル含む）→ フォロー → ホームフィード → いいね・コメント・保存・シェア → プロフィール → 通知
For: 一般向けに販売する SNS（汎用の写真 SNS、またはブランド変更して他社に提供）
Date: 2026-12-20

> 方針と限界: Instagram の利用規約は「明示的な許可なく、自動化された方法で情報にアクセス・収集すること」を
> ログインの有無を問わず禁止し、「派生物の作成・リバースエンジニアリング」も禁止している。
> そのため規約の確認後は Instagram / Meta のページをツールで読むのをやめた。ユーザーのアカウントも使っていない。
> 根拠は Apple の App Store 掲載ページ、第三者の報道・ガイド、一般に広く知られた Instagram の画面構成のみ。
> スクリーンショット（`replica/screens/`）は未取得。画面・状態の多くは **推定** なので、可能ならユーザー本人が実機で確認して補うこと（手動で）。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | App Store listing | https://apps.apple.com/us/app/instagram/id389801252 | 説明文（Feed / Reels / Stories / Notes / Close Friends / Explore / Shopping）、評価 4.7・3,000万件、13+、週1ペースの更新 |
| 2 | 利用規約 | https://help.instagram.com/581066165581870 | 自動アクセス禁止、派生物・リバースエンジニアリング禁止。条項確認のため1回だけ開いた |
| 3 | 報道: カルーセル20枚 | https://www.macrumors.com/2024/08/08/instagram-20-photos-carousel-posts/ | 1投稿あたり最大20枚 |
| 4 | Meta 公式ニュース: 2025年8月の新機能 | https://about.fb.com/news/2025/08/new-instagram-features-help-you-connect/ | リポスト、マップ、Friends タブ |
| 5 | 報道: リポストタブ | https://petapixel.com/2025/08/06/instagram-adds-a-reposts-tab-to-users-profiles-similar-to-tiktok/ | プロフィールにリポストタブ、元投稿者のクレジット |
| 6 | サイズガイド（第三者） | https://buffer.com/resources/instagram-image-size/ | 1:1 / 4:5 / 1.91:1、グリッドは3:4で中央切り抜き |
| 7 | グリッド仕様（第三者） | https://www.kapwing.com/resources/instagrams-new-grid-layout-size-and-dimensions-2025/ | 3:4 グリッド |

## Core loop

「フォローしている人の写真・動画がホームに流れてくる → いいね・コメントする → 自分も投稿する → 反応（いいね・コメント・フォロー）が通知で届く → また開く」。ユーザーはお金ではなく時間と注意で払い、運営は広告で収益化する。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | ようこそ / ログイン | 初回起動 | サインイン | ロゴ、ユーザー名/電話/メール＋パスワード、パスワードを忘れた、新規登録 | エラー、2段階認証コード入力 |
| S02 | 新規登録 | S01 → 登録 | アカウント作成 | 電話/メール → 確認コード → 名前・パスワード → 生年月日 → ユーザー名 → プロフィール写真 → 連絡先からの友だち提案 | ユーザー名重複、13歳未満 |
| S03 | ホームフィード | 下タブ1 | フォロー中の投稿を見る | 上部: ロゴ・通知(ハート)・DM、ストーリーズ行、投稿カード（ヘッダー・メディア・アクション・いいね数・キャプション・コメント導線）、おすすめ投稿、無限スクロール | 新規（フォロー0 → おすすめアカウント）、読み込み中、引っ張って更新、オフライン、見終わった（「すべて確認済み」） |
| S04 | 投稿詳細 | 通知・プロフィールグリッドから | 1件を表示 | 投稿カード単体、コメントへ | 削除済み、非公開アカウント |
| S05 | コメント | 投稿のコメントアイコン | 読む・書く・返信 | コメント一覧（スレッド返信）、コメントへのいいね、入力欄、絵文字ショートカット、@メンション候補 | 0件、コメントオフ、送信中、失敗 |
| S06 | 作成: メディア選択 | 下タブ中央の＋ | 写真/動画を選ぶ | カメラロールのグリッド、複数選択（最大20）、比率切替（1:1 / 4:5 / 横）、カメラ | 写真へのアクセス拒否、0枚 |
| S07 | 作成: 編集 | S06 → 次へ | 見た目を整える | フィルター、調整（明るさ等）、トリミング、動画の長さ・カバー | — |
| S08 | 作成: キャプション・共有 | S07 → 次へ | 公開する | キャプション（ハッシュタグ・@候補）、人物タグ付け、場所、公開範囲（全員 / 親しい友達）、詳細設定（いいね数非表示、コメントオフ）、シェア | アップロード中（ホーム上部に進捗）、失敗→再試行 |
| S09 | 自分のプロフィール | 下タブ5 | 自分の作品と数字 | アバター、投稿/フォロワー/フォロー中の数、名前・自己紹介・リンク、プロフィール編集、タブ（グリッド / リポスト / タグ付け）、3:4 グリッド | 投稿0、非公開 |
| S10 | 他人のプロフィール | 名前タップ | 見る・フォローする | S09 と同じ＋フォロー / フォロー中 / リクエスト済み ボタン、メッセージ | 非公開（グリッド非表示）、ブロック、存在しない |
| S11 | フォロワー / フォロー中一覧 | S09/S10 の数字 | 一覧と操作 | 検索、ユーザー行＋フォローボタン、削除 | 0件 |
| S12 | プロフィール編集 | S09 → 編集 | 自己紹介を直す | 写真変更、名前、ユーザー名、自己紹介、リンク、性別、非公開切替（設定側） | ユーザー名重複 |
| S13 | 検索 / 発見 | 下タブ2 | 人と投稿を見つける | 検索バー（アカウント・タグ・場所）、発見グリッド | 結果なし、最近の検索 |
| S14 | 通知（アクティビティ） | ホームのハート | 反応を知る | 期間グループ（今日・今週）、いいね/コメント/フォロー/メンションの行、フォローリクエスト | 0件、未読あり |
| S15 | 保存済み | プロフィールメニュー → 保存済み | 保存した投稿 | コレクション、グリッド | 0件 |
| S16 | 設定 | プロフィールメニュー | アカウント・プライバシー | 非公開アカウント、ブロック、制限、ミュート、親しい友達リスト、通知設定、パスワード、ログアウト、アカウント削除 | — |
| S17 | 投稿メニュー（シート） | 投稿右上の「…」 | 投稿への操作 | 自分: 編集・削除・アーカイブ・いいね数非表示・コメントオフ / 他人: 保存・報告・興味なし・フォロー解除・リンクをコピー | — |
| S18 | シェアシート | 投稿の紙飛行機 | 投稿を送る | 送り先（DM の相手）、リンクをコピー、外部アプリへ共有、ストーリーズに追加 | — |

## Flows

```
F01 新規登録して最初の投稿を見る
    S02 電話/メール → 確認コード → 名前・パスワード → 生年月日 → ユーザー名 → 写真（スキップ可）→ おすすめフォロー → S03
    happy path taps: 約10
    edge: 確認コードが届かない、ユーザー名が使用中、13歳未満で登録不可

F02 いつものフィード閲覧（コアループ）
    アプリ起動 → S03 スクロール → ダブルタップでいいね
    happy path taps: 1（いいねまで）
    edge: 見終わった後のおすすめ、オフライン、動画の自動再生（ミュート）

F03 写真を投稿する
    S03 → ＋ → S06 選択 → 次へ → S07（フィルターはスキップ可）→ 次へ → S08 キャプション → シェア → S03 上部にアップロード進捗
    happy path taps: 4（＋ → 写真 → 次へ → 次へ → シェア。キャプション入力を除く）
    edge: 大きい動画、アップロード中に圏外、カルーセルの比率は1枚目に揃う、20枚超え

F04 コメントする・返信する
    S03 → コメントアイコン → S05 → 入力 → 投稿
    happy path taps: 3
    edge: コメントオフの投稿、ブロックされている、削除された投稿

F05 人を見つけてフォローする
    S13 検索 → ユーザー → S10 → フォロー
    happy path taps: 3（検索 → 入力 → 候補 → フォロー）
    edge: 非公開アカウント（フォローリクエスト → 承認待ち）、フォロー解除

F06 通知から反応を確認する
    S03 ハート → S14 → 行をタップ → S04 / S10
    happy path taps: 2

F07 投稿を保存して後で見る
    S03 ブックマーク → S15
    happy path taps: 1

F08 嫌なアカウントを避ける
    S10 / S17 → ブロック / 制限 / ミュート / 報告
    happy path taps: 3

F09 自分の投稿を編集・削除する
    S09 → 投稿 → S17 → 編集 or 削除 → 確認
    happy path taps: 4

F10 親しい友達だけに投稿する
    F03 の S08 で公開範囲 → 親しい友達 → シェア
    happy path taps: +2
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| 下タブバー | ホーム / 検索 / 作成 / リール / プロフィール | active, 通知ドット | 全メイン画面 |
| 上部バー | ホーム（ロゴ＋アイコン）、戻る付きタイトル | — | 全画面 |
| アバター | サイズ S/M/L、ストーリーズのリング（未読グラデーション・既読グレー・親しい友達の緑） | — | S03, S05, S09–S14 |
| 投稿カード | 写真、動画、カルーセル（ドット表示）、おすすめ、リポスト | 読み込み中（スケルトン）、いいね済み、保存済み | S03, S04 |
| アクション行 | いいね・コメント・シェア・保存 | いいね（ハート塗り＋ポップ）、保存済み | S03, S04 |
| ダブルタップのハートアニメーション | — | — | S03, S04 |
| メディアビューア | 画像、動画（ミュート切替）、カルーセルのスワイプ | — | S03, S04 |
| キャプション | 省略（…もっと見る）、展開、#タグ・@メンションのリンク | — | S03, S04 |
| コメント行 | 通常、返信（インデント）、作者の返信 | いいね済み、送信中、失敗 | S05 |
| テキスト入力 | コメント、キャプション（@・#候補）、検索 | フォーカス、候補表示 | S05, S08, S13 |
| フォローボタン | フォロー（青）、フォロー中（灰）、リクエスト済み、フォローバック | 読み込み中 | S10, S11, S13, S14 |
| プロフィールヘッダー | 自分 / 他人 | 非公開 | S09, S10 |
| 3:4 グリッド | 投稿、リポスト、タグ付け、保存、発見 | 0件の空状態、カルーセル/動画アイコン | S09, S10, S13, S15 |
| 通知行 | いいね、コメント、フォロー、メンション、フォローリクエスト（承認/削除） | 未読 | S14 |
| ボトムシート | 投稿メニュー、シェア、公開範囲 | — | S08, S17, S18 |
| メディアピッカー | グリッド、複数選択の番号、比率切替 | 権限なし | S06 |
| フィルター / 調整スライダー | — | — | S07 |
| アップロード進捗バー | — | 進行中、失敗→再試行 | S03 |
| Toast | 成功、エラー、元に戻す | — | all |
| 確認ダイアログ | 削除、ブロック、フォロー解除 | — | S16, S17 |

## Inferred data model

```
User           id, username (unique), name, bio, link_url, avatar_url, phone?, email?, birthdate,
               is_private, is_verified, created_at
               evidence: S02 登録手順、S09/S12 プロフィール項目（一般に知られた画面）
               confidence: high

Follow         follower_id, followee_id, status (active|requested), created_at
               evidence: 非公開アカウントのフォローリクエスト（S10, S14）
               confidence: high

Post           id, author_id, caption, location_id?, audience (public|close_friends),
               hide_like_count, comments_disabled, is_archived, created_at, edited_at
               evidence: S08 の公開範囲・詳細設定、S17 の操作、報道（親しい友達向けフィード投稿）
               confidence: high

PostMedia      id, post_id, position (1..20), type (image|video), url, width, height,
               aspect_ratio (1:1|4:5|3:4|1.91:1), duration_s?, thumbnail_url, filter
               evidence: カルーセル最大20枚（MacRumors）、比率は1枚目に揃う（サイズガイド）
               confidence: high

Repost         user_id, post_id, created_at
               evidence: 2025年8月のリポスト機能、プロフィールのリポストタブ
               confidence: high

Like           user_id, post_id, created_at
CommentLike    user_id, comment_id
Comment        id, post_id, author_id, parent_comment_id?, body, created_at, deleted_at
               evidence: S05 スレッド返信、コメントへのいいね
               confidence: high

Save / Collection  user_id, post_id, collection_id? / id, user_id, name
               evidence: S15
               confidence: medium

Tag / Mention  post_id, user_id, x, y（写真内の人物タグ） / source (caption|comment), user_id
Hashtag        id, name; PostHashtag post_id, hashtag_id
Location       id, name, lat, lng
               evidence: S08 タグ付け・場所、S13 検索対象
               confidence: medium

Notification   id, recipient_id, actor_id, type (like|comment|follow|follow_request|mention|tag),
               post_id?, comment_id?, read_at, created_at
               evidence: S14
               confidence: high

CloseFriend    owner_id, friend_id
Block / Restrict / Mute   actor_id, target_id, kind
Report         reporter_id, target_type (post|comment|user), target_id, reason, status
               evidence: S16, S17
               confidence: medium

FeedItem（キャッシュ・推定） user_id, post_id, score, reason (following|suggested|repost), seen_at
               evidence: おすすめ投稿の混在、「すべて確認済み」
               confidence: guess
```

Relationships: User n-n User（Follow / CloseFriend / Block）, User 1-n Post 1-n PostMedia（最大20）,
Post 1-n Comment（自己参照で返信）, User n-n Post（Like / Save / Repost / Tag）, Post n-n Hashtag

## Feature matrix

See `features.csv`. Must: 20, should: 14, could: 8, skip: 9.

## Out of scope (cannot or should not be cloned)

- Instagram のユーザーと social graph（ネットワークそのもの）: 最大の価値だが移せない。クローンはゼロから人を集める必要がある
- Instagram の投稿・写真・音楽ライブラリ（ライセンス楽曲）
- Meta のおすすめ・広告ターゲティングのアルゴリズムと行動データ
- Meta アカウントセンター連携（Facebook / Threads との相互投稿）
- 広告配信網、ショッピングの決済・提携ブランド
- 認証バッジ（Meta Verified）の本人確認プロセス
- ブランド: 名前、ロゴ、グラデーションのアイコン、アイコンの絵柄
- 今回の範囲外: リール、ストーリーズ、DM、ライブ、マップ

## Size

Screens 18, flows 10, entities 17.
Hard parts:
1. メディア処理 — 端末側での圧縮・トリミング・フィルター、写真/動画のアップロード再開、サーバーでのサムネイル・動画トランスコード、CDN 配信
2. フィード生成 — フォロー中の投稿を新しい順で速く出す（fan-out on write か read か）、おすすめ混在、無限スクロールのページング、既読管理
3. 安全とモデレーション — ブロック/非公開の権限チェックを全クエリに、通報キュー、スパム・ボット対策、App Store / Google Play の UGC 審査要件（通報・ブロック・利用規約同意が必須）

（＋プッシュ通知、iOS/Android 両対応 — React Native / Expo なら1コードベース）

Size: **L**（四半期）。iOS/Android をワンコード（Expo）で、フィードは新着順のみ・おすすめなしの MVP なら **M**。
