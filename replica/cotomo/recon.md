# Recon map: Cotomo（コトモ, iOS / Android）

Scope: 音声で雑談する基本ループ — アプリを開く → 声で話しかける → AI が自然な間で声で返す → 会話を覚えていて次回に活かす。AI の名前・アイコン・性格・口調・声の設定を含む
For: 一般向けに販売する「話し相手 AI」アプリ
Date: 2026-12-20

> 方針と限界: Cotomo の利用規約 第6条(18) は利用者に「当社の競合他社にとって有用な行為又は有用と考えられる行為」を禁止し、
> 第11条3項(2) は生成物（AI の音声・返答）を競合サービスの機械学習データやプロンプトに使うことを禁止している。
> そのため **ユーザー本人の Cotomo アカウントや Cotomo の生成物は一切使っていない**（今後も使わないこと）。
> 根拠は公開ページ（公式サイトのトップと FAQ、利用規約 PDF）、Apple の App Store 掲載ページ、報道記事のみ。
> スクリーンショットは未取得。画面の細部は **推定**。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | 公式サイト | https://cotomo.ai/ | 「だれと、おしゃべりする？」、Web でもおしゃべり可、声優ボイス（一部有料）、FAQ: アイコン・名前・性格・口調・記憶をカスタマイズ、配信・SNS シェア可 |
| 2 | 利用規約（PDF） | https://storage.googleapis.com/starley_terms/terms_of_use.pdf | 第6条(18) 競合に有用な行為の禁止、(20) リバースエンジニアリング禁止、第11条 生成物の権利（AI を人間の声と偽る利用・競合の学習データ化を禁止） |
| 3 | App Store（日本） | https://apps.apple.com/jp/app/id6460890513 | 利用シーン（運転中、晩酌、深夜）、名前・4種の声とテンポ・アイコン、記憶、評価 4.1・8,230件、18+、開発元の回答（会話中はマイク＝録音が ON） |
| 4 | ITmedia: 創業者インタビュー p1 | https://www.itmedia.co.jp/news/article/2403/28/1240328109/ | 背景 |
| 5 | ITmedia: 創業者インタビュー p2 | https://www.itmedia.co.jp/news/articles/2403/28/news109_2.html | 音声認識 → 自社 LLM → 音声合成、途切れたときの継続判定、相槌、ターンを取る、感情推定、日本語の「間」や主語省略に合わせた調整、返答速度を重点開発 |
| 6 | ITmedia: 創業者インタビュー p3 | https://www.itmedia.co.jp/news/article/2403/28/1240328109/3 | 今後 |
| 7 | BRIDGE: かまいたち Cotomo | https://thebridge.jp/2024/11/starley-fany-launch-kamaitachi-cotomo | 芸人とのコラボ版（大阪弁） |
| 8 | Business Insider Japan | https://www.businessinsider.jp/post-296514 | 他社 LLM をカスタマイズした独自 LLM |
| 9 | WEEL: Cotomo の使い方 | https://weel.co.jp/media/cotomo | 無料のコア機能、声優ボイス等は有料オプション |
| 10 | DIME | https://dime.jp/genre/1837188/ | 紹介記事 |

## Core loop

「アプリを開く → 電話のように会話を始める → 自分が話す → AI がすぐに、相槌や間を取りながら声で返す → 以前の話を覚えていて話題にする → 1人の時間のお供になる」。課金ポイントは追加の声（声優ボイス）や追加機能。価値は **返答の速さと自然な間**、そして **覚えていてくれること**。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | 初回起動 / 利用規約同意 | 初回 | 同意と年齢確認 | 規約・プライバシーへのリンク、同意、年齢確認（18+） | — |
| S02 | ログイン / 登録 | 公式サイトに「ログイン」 | アカウント（記憶とキャラを端末間で引き継ぐ） | Apple / Google / 電話番号（推定） | — |
| S03 | マイク許可 | 初回の会話前 | 権限 | OS のマイク許可ダイアログ＋事前説明 | 拒否（設定への誘導） |
| S04 | 初回の設定会話 | 初回 | 会話しながら呼び名などを決める | 会話画面と同じ | 途中で中断（レビュー: 中断後に状態を引きずる不具合） |
| S05 | ホーム / キャラ選択 | 起動後 | 「だれと、おしゃべりする？」 | 作成済みキャラのカード（アイコン・名前）、キャラ作成、公式・コラボキャラ | 0体（作成へ誘導） |
| S06 | キャラ作成・編集 | S05 → つくる | 自分の Cotomo をつくる | 名前、アイコン（画像アップロード）、性格・背景、口調、声の選択（試聴）、テンポ、記憶の管理 | 有料ボイスのロック |
| S07 | 声の選択 | S06 | 声を選ぶ | 既定4種（男性風2・女性風2）、声優ボイス（一部有料）、試聴ボタン、話す速さ | 試聴中、購入済み |
| S08 | 会話（通話）画面 | S05 でキャラを選ぶ | 声でおしゃべり | キャラのアイコン（話している時に動く）、状態表示（聞いている / 考えている / 話している）、ミュート、終了、字幕（会話テキスト、推定）、スピーカー切替 | 接続中、聞き取り中、応答中、無音が続く、通信が遅い/切断、マイク拒否、バックグラウンド |
| S09 | 会話履歴 | S05 / S08 | 過去の会話を見る | 日付ごとの会話ログ（テキスト）、検索（推定） | 0件 |
| S10 | 記憶の確認・管理 | S06 | 覚えていることを見る・消す | 覚えた事実の一覧（推定）、削除、リセット | 0件 |
| S11 | ショップ / 課金 | ロックされた声 / メニュー | 声や機能を買う | ボイスパック、サブスク（推定）、復元 | 購入中、失敗 |
| S12 | 設定 | メニュー | アカウント・データ | 通知、データ削除、ログアウト、退会、規約、問い合わせ | — |

## Flows

```
F01 初めて話す
    S01 同意 -> S02 登録 -> S03 マイク許可 -> S04 設定会話 -> S08
    happy path taps: 約5
    edge: マイク拒否、途中で電話がかかってくる/中断（中断状態を次回に引きずらないこと）、18歳未満

F02 いつもの雑談（コアループ）
    起動 -> S05 キャラ -> S08 話す ⇄ AI が返す -> 終了
    happy path taps: 2（キャラ → 会話開始。会話中は 0 タップ）
    edge: ユーザーが考えて黙る（継続判定と相槌）、話している途中で AI が話し出す/ユーザーが AI の発話をさえぎる（割り込み）、雑音・運転中の環境音、通信の揺れ、長時間の会話でのコスト

F03 自分だけのキャラをつくる
    S05 -> S06 名前・アイコン・性格・口調 -> S07 声を試聴して選ぶ -> 保存 -> S08
    happy path taps: 約6（入力を除く）

F04 前に話したことを覚えている
    （前回の会話）-> 要点を記憶に保存 -> 次回の S08 で自然に話題に出す
    happy path taps: 0
    edge: 間違って覚える、消してほしい記憶（S10）、記憶が多すぎる

F05 声を買う
    S07 ロックされた声 -> S11 -> 購入 -> S07 で選択
    happy path taps: 3

F06 会話を振り返る
    S05 -> S09 -> 日付 -> ログ
    happy path taps: 2

F07 データを消す・退会する
    S12 -> データ削除 / 退会 -> 確認
    happy path taps: 3
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| キャラカード | 自作、公式/コラボ | 選択、ロック | S05 |
| キャラのアバター（会話中） | 静止、話している（揺れ・波形） | 聞いている、考えている、話している | S08 |
| 状態インジケーター | — | 接続中、聞き取り中、考え中、話し中、再接続中 | S08 |
| 通話コントロール | ミュート、スピーカー、終了 | オン/オフ | S08 |
| 会話テキスト（字幕） | ユーザー、AI | 確定、途中（ストリーミング） | S08, S09 |
| 声の試聴ボタン | 既定、有料 | 再生中、ロック | S07 |
| スライダー | 話す速さ（テンポ） | — | S06, S07 |
| テキスト入力 | 名前、性格、口調（長文） | 文字数上限 | S06 |
| 画像ピッカー | アイコン | トリミング | S06 |
| 権限の事前説明シート | マイク | 拒否後の設定誘導 | S03 |
| 購入シート | ボイスパック、サブスク | 購入中、成功、失敗、復元 | S11 |
| 一覧行 | 会話履歴、記憶 | スワイプで削除 | S09, S10 |
| 確認ダイアログ | 削除、退会 | — | S10, S12 |
| Toast | — | — | all |

## Inferred data model

```
User           id, auth_provider, created_at, birth_year (年齢確認), locale
               confidence: high

Character      id, owner_id, name, icon_url, persona (性格・背景), speaking_style (口調), voice_id, tempo,
               is_official, created_at
               evidence: 公式 FAQ（アイコン・名前・性格・口調・記憶）、App Store（名前・4種の声とテンポ・アイコン）
               confidence: high

Voice          id, name, gender_style, provider (自前 TTS / 声優ライセンス), sample_url, is_paid, product_id
               evidence: 既定4種＋声優ボイス（一部有料）
               confidence: high

Conversation   id, user_id, character_id, started_at, ended_at, duration_s, end_reason (user|timeout|network)
Turn           id, conversation_id, speaker (user|ai), text, started_at, ended_at, kind (utterance|backchannel 相槌),
               interrupted (bool), latency_ms (ユーザー発話終了 → AI 発話開始)
               evidence: 相槌・ターンを取る（ITmedia）、会話テキスト
               confidence: medium（latency と interrupted は設計上の推定）

Memory         id, user_id, character_id, fact (text), source_turn_id, importance, created_at, last_used_at, deleted
               evidence: 「話したことはしっかりと覚えています」（App Store）、記憶をカスタマイズ（FAQ）
               confidence: medium（保存形式は guess: 会話の要約から事実を抜き出して保存し、関連するものを次回プロンプトに入れる）

Emotion（推定） turn_id, label (共感|喜び|…)
               evidence: 感情推定（ITmedia）
               confidence: guess

Purchase       user_id, product_id (voice pack | subscription), store (apple|google), status, purchased_at
               confidence: medium

AudioRecording（保存するなら） conversation_id, url, retention_until
               evidence: 開発元回答「会話中は録音機能が ON」
               confidence: guess（保存の有無・期間はプライバシーポリシーで明示すべき設計判断）
```

Relationships: User 1-n Character, Character n-1 Voice, User 1-n Conversation 1-n Turn, Character 1-n Memory, User 1-n Purchase

## Feature matrix

See `features.csv`. Must: 18, should: 12, could: 8, skip: 6.

## Out of scope (cannot or should not be cloned)

- Cotomo の自社 LLM・音声認識/合成の調整・学習データ: Starley の資産。クローンは公開 API（OpenAI Realtime / Gemini Live などの音声対話 API、または STT＋LLM＋TTS の組み合わせ）を使う
- Cotomo の生成物（会話・音声）を使った学習や調整: 規約で禁止
- 声優ボイス・芸人コラボ（かまいたち Cotomo 等）: 個別のライセンス契約。クローンで声優の声を使うなら自分で契約する。実在の人物の声を無断で真似るのは不可
- Cotomo のキャラ・名前・ロゴ・キャッチコピー（「だれと、おしゃべりする？」）
- カウンセリング・医療的な助言: 規約でも医療情報の扱いに制限あり。クローンも「医療・心理の専門家ではない」表示と危機時の相談窓口の案内が必要

## Size

Screens 12, flows 7, entities 9.
Hard parts:
1. 低遅延で自然な会話 — 話し終わりの判定（VAD とターン判定）、相槌、割り込み（ユーザーが AI をさえぎったら即止める）、ストリーミングで STT → LLM → TTS を数百ミリ秒台で繋ぐ。日本語の「間」と主語の省略。ここが製品の価値のほぼ全部
2. 記憶 — 会話から覚えるべき事実を抜き出し、間違いを減らし、次の会話で自然に使う。ユーザーが見て消せること
3. 安全・プライバシーとコスト — 18+ と依存への配慮、危険な話題への対応、録音・会話ログの扱いの明示、ストア審査（AI チャットの UGC/安全要件）。長時間の音声会話は API 費用が重く、料金設計を誤ると赤字

（＋モバイル特有: バックグラウンドでの音声セッション、イヤホン/Bluetooth・運転中の音声ルーティング、エコーキャンセル）

Size: **M〜L**。音声対話 API（Realtime 系）を使い、キャラ作成と簡単な記憶だけの MVP なら **M**（数週間）。自前で STT/LLM/TTS を繋いで日本語の間を詰めるなら **L**。
