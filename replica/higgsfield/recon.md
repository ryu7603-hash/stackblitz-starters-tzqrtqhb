# Recon map: Higgsfield (Web)

Scope: 生成スタジオ — プロンプト入力 → モデル選択 → 画像/動画生成 → Assets（ライブラリ）保存、およびそれを支えるクレジット課金
For: 一般クリエイター向けに販売する SaaS
Date: 2026-12-20

> 方針: 公開情報のみで調査（clean-room）。Higgsfield の利用規約 §5(iii) は「サービスや出力を、競合製品の開発に使うこと」を禁止しているため、
> ユーザー本人の Higgsfield アカウント／MCP コネクタは調査に使っていない。スクリーンショット（`replica/screens/`）も未取得
> （ログイン後の画面は公開されていないため）。ログイン後の画面構成はヘルプ記事の記述からの推定を含む。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | marketing site (home) | https://higgsfield.ai/ | ナビ構成、モデル一覧、ツール一覧、Studios |
| 2 | pricing (markdown版) | https://higgsfield.ai/pricing.md | プラン/クレジット/Unlimited/同時生成数 |
| 3 | help: 初めての生成 | https://higgsfield.ai/creator-hub/help-center/getting-started/how-do-i-create-my-first-generation | コアループの手順そのもの |
| 4 | help: クレジットの仕組み | https://higgsfield.ai/creator-hub/help-center/credits/how-credits-work | クレジット種別、消費順、残高、使用履歴 |
| 5 | help: クレジットの使い道 | https://higgsfield.ai/creator-hub/help-center/credits/what-uses-my-credits | バッチ数×課金、失敗時返金 |
| 6 | help: アカウントの中身 | https://higgsfield.ai/creator-hub/help-center/getting-started/whats-in-my-higgsfield-account | アカウントメニュー、Manage Account、公開プロフィール、Assets |
| 7 | help: 透かし | https://higgsfield.ai/creator-hub/help-center/credits/watermark-and-how-to-remove | 無料プランは可視透かし、有料は無し |
| 8 | help: モデルの選び方 | https://higgsfield.ai/creator-hub/help-center/ai-models/which-ai-model-should-i-use | モデルファミリーと用途 |
| 9 | help center トップ | https://higgsfield.ai/creator-hub/help-center | カテゴリ構成（Credits 8, Tools 18, Models 14 記事 等） |
| 10 | 公開 API docs | https://docs.higgsfield.ai/ | 非同期ジョブ: queued → status_url/cancel_url、Webhook、出力は最低7日保持 |
| 11 | 利用規約 | https://higgsfield.ai/terms-of-use-agreement | §5(iii) 競合開発への利用禁止、§5(vi) スクレイピング禁止 |

## Core loop

「Image / Video を選ぶ → モデルを選ぶ → プロンプト（＋参照画像）を書く → 設定（長さ・比率・解像度・枚数）→ Generate（ボタンに消費クレジット表示）→ 数分後に結果が表示され、Assets に自動保存」。ユーザーはこのループの回数（＝クレジット）に課金している。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | ランディング / ホーム | `/` | 新モデル告知、各ツールへの入口、CTA | ヒーローバナー、モデルカード、カウントダウン付きプロモ、メガメニュー、フッター | ログアウト / ログイン |
| S02 | 画像生成 | `/ai/image`（`?model=`） | 画像を生成 | モデルセレクタ、プロンプト入力、参照画像アップロード、比率/解像度/枚数、Generate ボタン（コスト表示）、結果フィード | 空、生成中、完了、失敗、クレジット不足、無料透かし |
| S03 | 動画生成 | `/ai/video`（`?model=…&resolution=`） | 動画を生成（Text→Video / Image→Video） | S02 と同じ＋長さ（秒）、開始/終了フレーム | 空、キュー待ち、生成中、完了、失敗（返金） |
| S04 | モデル選択ピッカー | S02/S03 内 | モデルファミリーを選ぶ | ファミリー→バージョン一覧、New/4K バッジ、Unlimited 表示 | プランで使えないモデル（ロック） |
| S05 | Assets（ライブラリ） | `/asset/all` | 全生成物の私的ライブラリ | グリッド、種類フィルタ（画像/動画/音声）、プレビュー、ダウンロード、公開 | 空、一覧、読み込み中 |
| S06 | Asset 詳細 / ビューア | S05 からクリック | 1 件を確認・再利用 | 大きいプレビュー、プロンプト/モデル/設定表示、Recreate（同設定で再生成）、ダウンロード、削除、公開 | 画像、動画 |
| S07 | アカウントメニュー | 右上アバター | 残高確認とショートカット | 残高、Top-up、Boost speed、Unlimited、プロフィール、Manage Account、Sign out | — |
| S08 | Manage Account | `/me/settings` | 設定ハブ | サイドバー（Profile / Gifts / Subscription / Usage / Promocode）、残高カード＋Top-up、使用量チャート | — |
| S09 | 使用履歴 | Manage Account → Usage | クレジットの出入りを確認 | 履歴テーブル（モデル・消費・返金・出所）、モデル別内訳 | 空、一覧 |
| S10 | サブスク管理 | Manage Account → Subscription | プラン・更新日・Auto-Refill | プランカード、更新日、Credits カード | Free / 有料 / 解約予定 |
| S11 | 料金 | `/pricing` | プラン選択・購入 | 月/年トグル、プランカード（クレジット、同時生成数、Unlimited、無料生成）、Business タブ | ログアウト / ログイン（現在のプラン） |
| S12 | 公開プロフィール | `/@username` | 公開作品の表示 | アバター、フォロワー、いいね、タブ（All works / Projects / Generations）、Edit profile | 自分 / 他人、作品なし |
| S13 | サインイン / サインアップ | Get started | 認証 | メール / Google 等（推定） | — |
| S14 | クレジット購入（Top-up） | S07/S08 の Top-up | クレジットパック購入 | パック一覧、決済 | 成功 / 失敗 |

## Flows

```
F01 テキストから画像を生成する（コアループ）
    S02 画像生成 -> S04 モデル選択 -> S02 プロンプト入力・設定 -> Generate -> S02 結果 -> S05 Assets
    happy path clicks: 3（Image → Generate → 結果を開く。モデル・設定は既定値のまま）
    edge: クレジット不足、プランで使えないモデル、生成失敗→自動返金、バッチ 4 枚で 4 倍課金、無料プランで透かし

F02 画像から動画を生成する
    S03 動画生成 -> 参照画像アップロード -> 長さ/比率/解像度 -> Generate -> 数分待ち -> S03 結果 -> S05
    happy path clicks: 5
    edge: アップロード形式/サイズ不可、長時間生成中のタブ離脱（後で Assets で受け取る）、キュー混雑、同時生成数上限

F03 過去の生成をやり直す（Recreate）
    S05 Assets -> S06 詳細 -> Recreate -> S02/S03 に設定が入った状態 -> Generate
    happy path clicks: 3

F04 クレジットを買い足す
    S07 アカウントメニュー -> Top-up -> S14 パック選択 -> 決済 -> 残高反映
    happy path clicks: 4
    edge: 決済失敗、プロモコード適用

F05 有料プランに加入する
    S11 料金 -> プラン選択（月/年）-> S13 サインイン（未ログイン時）-> 決済 -> S10
    happy path clicks: 3〜5
    edge: アップグレード/ダウングレード、解約後も購入クレジットは有効期限まで使える

F06 クレジットの使い道を確認する
    S07 -> Manage Account -> S09 Usage
    happy path clicks: 3

F07 作品を公開する
    S06 詳細 -> 公開 -> S12 プロフィールに表示
    happy path clicks: 2
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| Button | primary（Generate）、secondary、ghost、danger | default, hover, focus, disabled, loading | all |
| Generate ボタン | コスト表示付き | 押せる、クレジット不足、生成中 | S02, S03 |
| プロンプト入力 | 複数行テキスト | empty, filled, 文字数上限 | S02, S03 |
| モデルセレクタ | ファミリー一覧 / バージョン | 選択中、ロック（プラン外）、New / 4K / Unlimited バッジ | S02, S03, S04 |
| 設定チップ | 比率、解像度、長さ、枚数 | 選択中、無効 | S02, S03 |
| 画像アップローダ | ドロップゾーン、サムネイル | empty, uploading, done, error | S02, S03 |
| ジョブカード | 画像 / 動画 | queued, running（進捗）, done, failed（返金済み） | S02, S03, S05 |
| メディアグリッド | 画像 / 動画混在 | empty, loading, filled | S05, S12 |
| メディアビューア | 画像 / 動画プレイヤー | — | S06 |
| メガメニュー | Image / Video / Audio / Studios … | open, closed | 全ページヘッダー |
| アカウントメニュー | ドロップダウン | open | S07 |
| プランカード | 月 / 年、Popular バッジ | 現在のプラン、選択可 | S11 |
| 残高バッジ | — | 通常、残り少ない | ヘッダー, S07, S08 |
| テーブル | 使用履歴 | empty, filled, ページング | S09 |
| Toast | success, error | — | all |
| Modal | 確認、購入 | — | S14, 削除確認 |
| サイドバーナビ | 設定 | active | S08–S10 |

## Inferred data model

```
User         id, email, username, display_name, avatar_url, bio, social_links, created_at
             evidence: help「What's in my account」(Personal profile / public profile)
             confidence: high

Plan         id, name (free|starter|plus|ultra|team|scale), billing (monthly|annual),
             monthly_credits, max_parallel_images, max_parallel_videos, model_access (selected|all),
             watermark (bool)
             evidence: pricing.md
             confidence: high

Subscription id, user_id, plan_id, status, current_period_start, current_period_end, auto_renew
             evidence: help「How credits work」(reset at renewal / every 30 days on annual)
             confidence: high

CreditGrant  id, user_id, type (subscription|pack|auto_refill|promo), amount, remaining,
             expires_at, source_ref
             evidence: help「How credits work」(4種類、有効期限、消費順＝subscription→期限が近い順)
             confidence: high

CreditLedger id, user_id, delta (+/-), reason (generation|refund|reset|purchase|promo),
             generation_id?, model, source (web|api|mcp…), created_at
             evidence: help「What uses my credits」(Usage history: model・返金・出所タグ)
             confidence: high

Model        id, family (soul|nano_banana|seedance|kling|…), kind (image|video|audio), version,
             params_schema (json), credit_cost_rule, badges, plan_min
             evidence: home モデル一覧、help「Which AI model」、API docs（モデルごとに JSON body が違う）
             confidence: medium

Generation   id, user_id, model_id, kind, prompt, reference_asset_ids[], params (json:
             aspect_ratio, resolution, duration, batch_size), status (queued|running|done|failed|canceled),
             credits_charged, provider_request_id, error, created_at, completed_at
             evidence: help「first generation」、API docs（queued / status_url / cancel_url）
             confidence: high

Asset        id, user_id, generation_id, kind (image|video|audio), url, width, height, duration,
             watermarked (bool), is_public, likes_count, created_at
             evidence: help「What is Assets」、透かし記事、公開プロフィール
             confidence: high

Follow / Like  follower_id → user_id / user_id → asset_id
             evidence: 公開プロフィール（followers, likes）
             confidence: medium

Promocode    code, credits, expires_at, redeemed_by
             evidence: help「How do promocodes work」(タイトルのみ)
             confidence: guess
```

Relationships: User 1-1 Subscription, User 1-n CreditGrant, User 1-n CreditLedger, User 1-n Generation,
Generation 1-n Asset（batch_size 分）, Model 1-n Generation, User n-n User（Follow）, User n-n Asset（Like）

## Feature matrix

See `features.csv`. Must: 16, should: 10, could: 8, skip: 6.

## Out of scope (cannot or should not be cloned)

- 自社モデル（Soul, Popcorn, DOP, Genjutsu など）: Higgsfield 独自の学習済みモデル。クローンは Replicate / fal.ai などの公式 API 経由で公開モデルを使う
- 他社モデルとの提携条件・独占提供（例: 新モデルの先行提供）: 提携契約であり機能ではない
- コミュニティ・Contests・Arena・Creative Partners: 既存ユーザーのネットワーク
- Higgsfield のブランド、ロゴ、モデル名、マーケティング文言、生成例画像
- Studios 群（Cinema Studio、Marketing Studio、Anime Studio など）: 今回のスライス外
- 「Unlimited」生成: 原価のかかるモデルを無制限にするのは、提携価格がないと再現不可（skip ではなく、価格設計の問題として entrepreneur で検討）

## Size

Screens 14, flows 7, entities 10.
Hard parts:
1. 非同期ジョブ管理 — 外部モデル API への投入、ポーリング/Webhook、タイムアウト、失敗時の自動返金
2. クレジット台帳 — 4 種類の付与、消費順（期限順）、月次リセット、二重課金防止
3. マルチモデル対応 — モデルごとに違うパラメータ（params_schema）から UI を作り、原価からコストを計算
（＋決済: Stripe のサブスク＋単発購入、メディア保存: 出力を自分のストレージへコピー）

Size: **M**（数週間）。モデルを 2〜3 個に絞った MVP なら S 寄り。
