# Recon map: Animal Art - Sticker & Pack（Neku Avatar Studio, Android）

Target: https://play.google.com/store/apps/details?id=com.getsticker.wasticker.wastickerapp.stickerpack.detectivedog
Scope: スタンプを選んでチャットに追加 — パック一覧 → パックの中身を見る → WhatsApp に追加 / 1枚を他アプリへ共有。広告で収益。スタンプの絵は自分で用意
For: Google Play で一般向けに無料配信（広告収益）
Date: 2026-12-20

> 方針と限界: 根拠は Google Play の公開掲載ページ（1回、手動の速さで読んだ）と、WhatsApp 公式のスタンプアプリ仕様（GitHub の公開ドキュメント）。
> アプリはインストールしておらず、ユーザーのアカウントも使っていない。スクリーンショットは未取得。画面は掲載文と、
> WhatsApp 公式サンプルアプリが前提とする一般的な構成からの **推定**。開発元サイト・規約は読んでいない。
> 動物のイラスト（スタンプの絵）は開発元の著作物なので、クローンには一切使わない。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | Google Play listing | https://play.google.com/store/apps/details?id=com.getsticker.wasticker.wastickerapp.stickerpack.detectivedog | 名前「Animal Art - Sticker & Pack」、開発元 Neku Avatar Studio、広告あり、全年齢、100万+ DL、2026-12-15 更新、カテゴリ Entertainment。説明: 無料・課金なし、200+ の動物スタンプ、毎週追加、LINE / WhatsApp / Instagram / Telegram で使える、日英対応。予定: アニメーション、お気に入り・検索、季節イベント、リクエスト。データ安全性: 位置情報・アプリ操作などを第三者と共有、「収集なし」、データ削除不可 |
| 2 | WhatsApp 公式: Android スタンプアプリの作り方 | https://github.com/WhatsApp/stickers/blob/main/Android/README.md | 1パック 3〜30枚、静止とアニメの混在不可、512x512 の WebP、静止 ≤100KB / アニメ ≤500KB（1フレーム ≥8ms、合計 ≤10秒）、トレイアイコン 96x96 ≤50KB、1枚ごとに絵文字 1〜3個（必須）、アクセシビリティ文、任意でサウンド（≤256KB）、contents.json のメタデータ、ContentProvider（`com.whatsapp.sticker.READ` 権限）と追加用 Intent |

## Core loop

「アプリを開く → かわいいパックを見つける → 『WhatsApp に追加』を押す → WhatsApp の確認で追加 → チャットのスタンプ欄から使う」。利用者は無料。運営は一覧・詳細・追加の前後に出す広告（バナー・インタースティシャル・リワード）で稼ぐ。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | スプラッシュ / 同意 | 起動 | 読み込み、広告・データの同意（地域による） | ロゴ、同意ダイアログ（UMP / GDPR 等） | オフライン |
| S02 | パック一覧（ホーム） | 起動後 | パックを選ぶ | パック行（トレイアイコン、名前、作者、先頭の数枚のプレビュー、「追加済み」チェック or 追加ボタン）、新着/人気のタブ（推定）、バナー広告 | 読み込み中、オフライン（同梱パックのみ）、新パックのダウンロード中 |
| S03 | パック詳細 | パックをタップ | 中身を見て追加 | パック名・作者・枚数、スタンプのグリッド（4列）、「WhatsApp に追加」ボタン、共有メニュー、ネイティブ広告（推定） | 追加済み（ボタン無効）、WhatsApp 未インストール、パックのダウンロード中/失敗 |
| S04 | スタンプ拡大 | グリッドの1枚をタップ | 1枚を見る・送る | 大きいプレビュー（アニメ再生）、共有（LINE / Instagram / Telegram 等へ画像として） | — |
| S05 | WhatsApp の追加確認（WhatsApp 側） | 追加ボタン → Intent | 追加の最終確認 | WhatsApp が出すダイアログ（パック名・プレビュー・追加） | キャンセル、エラー（仕様違反のパック） |
| S06 | インタースティシャル / リワード広告 | 追加前後・一定回数ごと（推定） | 収益 | 全画面広告、閉じる | 広告なし（読み込み失敗時はスキップ） |
| S07 | 設定 / 情報 | メニュー | 法的情報 | プライバシーポリシー、評価する、共有、お問い合わせ、同意の変更 | — |
| S08 | お気に入り・検索（予定機能） | — | 探す | 検索バー、お気に入り一覧 | 0件 |

## Flows

```
F01 パックを WhatsApp に追加する（コアループ）
    S02 -> パック -> S03 -> WhatsApp に追加 -> (S06 広告) -> S05 追加 -> S03 に戻る（追加済み）
    happy path taps: 3（パック → 追加 → WhatsApp で追加）＋広告を閉じる 1
    edge: WhatsApp 未インストール / 古い、パックが仕様違反で追加失敗、すでに追加済み、ネット切れで新パックが取れない、
          WhatsApp 側でパックが削除された（「追加済み」の状態を戻す）

F02 1枚を他のアプリへ送る
    S03 -> スタンプ -> S04 -> 共有 -> 送り先アプリ
    happy path taps: 3
    edge: LINE は外部アプリからスタンプとして追加できないので「画像」として送られる（説明文の「LINE で使える」は画像共有の意味）

F03 新しいパックを受け取る
    （毎週の更新）-> S02 に新着表示 -> F01
    happy path taps: 0（自動）
    edge: アプリ更新なしでサーバーから配信するか、アプリ更新で同梱するか（パック数が増えるとアプリが重くなる）
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| パック行 | 静止、アニメ（バッジ） | 追加済み、未追加、ダウンロード中 | S02 |
| トレイアイコン | 96x96 | — | S02, S03 |
| スタンプのグリッド | 4列 | 読み込み中、アニメ再生 | S03 |
| 「WhatsApp に追加」ボタン | — | 有効、追加済み（無効）、処理中 | S02, S03 |
| スタンプ拡大ビュー | 静止、アニメ | — | S04 |
| 共有シート | Android 標準 | — | S03, S04 |
| バナー広告 | 下部固定 | 読み込み中、なし | S02, S03 |
| ネイティブ広告 | リストに混在 | — | S02, S03 |
| 全画面広告 | インタースティシャル、リワード | — | S06 |
| 同意ダイアログ | 広告の同意 | — | S01, S07 |
| エラー表示 | WhatsApp 未インストール、オフライン、追加失敗 | — | S02, S03 |

## Inferred data model

```
StickerPack    identifier (unique, <128 chars), name (<128), publisher (<128), tray_image_file,
               image_data_version, animated_sticker_pack (bool), avoid_cache,
               publisher_website?, privacy_policy_website?, license_agreement_website?,
               android_play_store_link?, ios_app_store_link?,
               source (bundled|remote), added_to_whatsapp (cached flag), created_at
               evidence: WhatsApp 公式仕様の contents.json フィールド
               confidence: high

Sticker        pack_identifier, image_file (512x512 WebP), emojis[1..3], accessibility_text (≤125 静止 / ≤255 アニメ),
               sticker_sound_file_name?, order
               evidence: WhatsApp 公式仕様
               confidence: high

PackCatalog（リモート配信する場合） version, packs[] {identifier, name, download_url, size, is_new, tags[]}
               evidence: 「毎週追加」（Play 説明文）
               confidence: guess（同梱か配信かは不明）

Favorite（予定） sticker_id or pack_identifier, created_at（端末内）
               evidence: 「お気に入りと検索を追加予定」
               confidence: medium

AdEvent（推定） placement (banner|native|interstitial|rewarded), screen, shown_at
               evidence: 「広告あり」
               confidence: guess
```

Relationships: StickerPack 1-n Sticker（3〜30）, PackCatalog 1-n StickerPack

## Feature matrix

See `features.csv`. Must: 14, should: 8, could: 8, skip: 5.

## Out of scope (cannot or should not be cloned)

- 元アプリの動物イラスト（全スタンプ）、アプリ名・アイコン・ストア画像・説明文: 開発元の著作物。クローンのスタンプは自分で描くか、商用利用と再配布が許可された素材だけ
- 他社キャラクター・有名人・ブランドの絵（よくある無断のスタンプパック）: 著作権・商標侵害、Google Play の知的財産ポリシー違反で削除・アカウント停止の対象
- 「WhatsApp」「LINE」の名前・ロゴをアプリ名やアイコンに使うこと: 商標。説明文で「WhatsApp で使える」と書く範囲にとどめる
- LINE への直接追加: LINE は外部アプリからスタンプを追加する公開手段がない（画像として共有のみ）
- 元アプリのデータ安全性の書き方（共有ありなのに「収集なし」、削除不可）は真似しない。正しく申告する

## Size

Screens 8, flows 3, entities 5.
Hard parts:
1. スタンプの絵そのもの — アプリの価値の大部分。200枚規模を描く/発注するコストと、WhatsApp 仕様（512x512 WebP、≤100KB/500KB、絵文字付け）に合わせる書き出しパイプライン
2. Google Play の審査 — 「スパムと最小限の機能」ポリシー（中身の薄い量産スタンプアプリは却下されやすい）、知的財産、広告ポリシー（誤タップを誘う配置の禁止）、データ安全性の正確な申告、子ども向けと見なされた場合の広告制限
3. 広告と使いやすさの両立 — インタースティシャルの頻度、同意管理（UMP）、広告 SDK のデータ共有の申告。新パックの配信（アプリ更新か、サーバー配信か）

Size: **S**（週末〜1週間）。WhatsApp 公式サンプルアプリの構成に沿えばアプリ自体は小さい。時間がかかるのは絵と審査。
