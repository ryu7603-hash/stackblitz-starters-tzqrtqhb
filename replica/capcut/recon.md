# Recon map: CapCut (Web editor)

Scope: 動画編集の基本ループ — 素材を読み込む → タイムラインでカット・並べ替え → テキスト・音楽・トランジション・エフェクト → 書き出し
For: 一般向けに販売するブラウザ動画エディタ
Date: 2026-12-20

> 方針と限界: CapCut の利用規約は「自動スクリプトなどでサービスから情報を収集したり、操作したりすること」と
> 「リバースエンジニアリング・派生物の作成」を禁止している。そのため規約の確認後は capcut.com をツールで読むのをやめ、
> ユーザーのアカウントも使っていない。根拠は Apple の App Store 掲載ページと第三者のレビュー・比較記事、
> 一般に広く知られた動画編集ソフトの画面構成のみ。スクリーンショット（`replica/screens/`）は未取得。
> 画面の細部と状態の多くは **推定**。ユーザー本人が手で CapCut Web を触って気づいた点を足すと精度が上がる。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | 利用規約 | https://www.capcut.com/clause/terms-of-service | 自動アクセス・リバースエンジニアリング・派生物の禁止。条項確認のため1回だけ取得 |
| 2 | App Store listing | https://apps.apple.com/us/app/capcut-video-editor/id1500855883 | 機能一覧（トリム・分割・結合・速度・トランジション・音楽・テキスト・ステッカー・エフェクト・テンプレート・AI）、Pro 特典（4K 60fps、透かしなし、AI クレジット、クラウド容量）、評価 4.6・110万件 |
| 3 | 比較: Free vs Pro（第三者） | https://dupple.com/learn/is-capcut-free | Pro の価格、Web の 4K 書き出しに透かし/ビットレート制限 |
| 4 | 比較: Free vs Pro 2026（第三者） | https://vidpros.com/capcut-pro-vs-free/ | AI 機能の多くが Pro に |
| 5 | 料金戦略（第三者） | https://flowith.io/blog/capcut-pricing-2026-free-vs-pro-vs-team | Free / Pro / Team |
| 6 | 2026 年の Free と Pro（第三者・日本語） | https://bigvu.tv/blog/ja/2026-年の-capcut-free-と-pro-286/ | 無料の範囲 |
| 7 | 公式: Standard vs Pro（タイトルのみ、本文は未読） | https://capcut.com/resource/capcut-standard-vs-pro | 規約に従い開いていない |

## Core loop

「素材（動画・写真・音声）をアップロード → タイムラインに置いてカット・並べ替え → テキスト・音楽・トランジションで仕上げる → プレビューで確認 → 書き出してダウンロード / SNS へ」。ユーザーは「高画質（4K 60fps）・透かしなし・AI 機能・クラウド容量」に課金する（App Store の Pro 特典）。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | ランディング | `/` | 価値訴求、エディタを開く | ヒーロー、「無料で始める」CTA、機能紹介 | ログアウト |
| S02 | サインイン / 登録 | CTA | 認証 | メール、Google 等（推定） | エラー |
| S03 | ホーム / プロジェクト一覧 | ログイン後 | プロジェクトを選ぶ・作る | 新規作成（比率選択 16:9 / 9:16 / 1:1）、最近のプロジェクトのグリッド（サムネイル・更新日・長さ）、テンプレート入口、容量表示 | 空、一覧、読み込み中 |
| S04 | エディタ | プロジェクトを開く | 編集の全部 | 左: 素材パネル（メディア / 音声 / テキスト / ステッカー / エフェクト / トランジション / フィルター）、中央: プレビュー（再生、時間、比率、全画面）、右: プロパティパネル（選択中クリップの設定）、下: タイムライン、上: プロジェクト名・元に戻す/やり直し・書き出し | 空プロジェクト、アップロード中、編集中、保存中/保存済み、オフライン |
| S05 | 素材パネル: メディア | S04 左 | 素材を読み込む・並べる | アップロード（ドラッグ＆ドロップ）、素材グリッド、タイムラインへドラッグ | 空、アップロード中（進捗）、非対応形式 |
| S06 | タイムライン | S04 下 | 時間軸で並べて切る | トラック（動画 / テキスト / 音声 / オーバーレイ）、クリップ（サムネイル帯・波形）、再生ヘッド、ルーラー、ズーム、分割・削除・複製ボタン、スナップ | 空（「ここにドラッグ」）、選択中、ドラッグ中、トリム中 |
| S07 | プロパティ: 動画クリップ | クリップ選択 | クリップの調整 | 位置・サイズ・回転、不透明度、速度（0.1x〜100x、推定）、音量、フェード、色調整、反転、トリミング | — |
| S08 | テキスト | S04 左 → テキスト | 文字を入れる | 既定スタイル一覧、入力、フォント・サイズ・色・縁取り・影・背景、アニメーション（入り/出）、プレビュー上で直接移動 | — |
| S09 | 音声 | S04 左 → 音声 | 音楽・効果音 | 音源ライブラリ、アップロード音声、波形、音量、フェード、ビート（推定） | — |
| S10 | トランジション / エフェクト / フィルター | S04 左 | 見た目の演出 | プリセットのグリッド（ホバーでプレビュー）、クリップ間にドラッグ、長さ | Pro 限定のロック |
| S11 | 自動字幕 | S04 左 → 字幕 | 音声から字幕 | 言語選択、生成、字幕一覧の編集、スタイル | 生成中、失敗、Pro 制限（推定） |
| S12 | 書き出しダイアログ | S04 右上 → 書き出し | 書き出し設定 | ファイル名、解像度（480p〜4K）、フレームレート（24〜60）、品質/ビットレート、形式（MP4）、Pro 限定項目のロック | Pro 誘導、透かしあり |
| S13 | 書き出し中 / 完了 | S12 → 書き出す | レンダリングを待つ・受け取る | 進捗、キャンセル、ダウンロード、SNS へ共有（TikTok / YouTube 等） | 失敗→再試行、タブを閉じても続く（サーバー書き出しの場合、推定） |
| S14 | テンプレート | S03 / S04 | 雛形から作る | テンプレートのグリッド、プレビュー、素材差し替え | Pro 限定 |
| S15 | 料金 / Pro アップグレード | ロックされた機能 / 書き出し | 課金 | プラン（Free / Pro / Team）、月/年、特典一覧 | — |
| S16 | アカウント / 容量 | プロフィールメニュー | 契約とストレージ | プラン、クラウド容量の使用量、ログアウト | 容量不足 |

## Flows

```
F01 新しい動画を作って書き出す（コアループ）
    S03 新規作成（比率）-> S04 -> S05 アップロード -> タイムラインへドラッグ -> S06 分割・不要部分を削除 -> S08 テキスト -> S09 音楽 -> S12 書き出し -> S13 ダウンロード
    happy path clicks: 約12（テキスト入力を除く）
    edge: 大きなファイル（数GB）、非対応コーデック（HEVC / ProRes）、縦横比が混在、アップロード中にタブを閉じる、容量不足、書き出し失敗

F02 途中のプロジェクトを続ける
    S03 -> 最近のプロジェクト -> S04（前回の状態で開く）
    happy path clicks: 1
    edge: 別端末で編集した版、素材ファイルが消えている（再リンク）

F03 クリップの不要部分を切る
    S06 再生ヘッドを置く -> 分割 -> 不要側を選択 -> 削除（後ろが自動で詰まる）
    happy path clicks: 3
    edge: スナップ、複数選択、元に戻す

F04 字幕を自動で付ける
    S04 -> S11 言語 -> 生成 -> 字幕を直す -> スタイル
    happy path clicks: 3
    edge: 雑音・複数話者、日本語の改行位置、無料枠の上限

F05 クリップ間にトランジションを入れる
    S10 -> プリセットをクリップの境目にドラッグ -> 長さ調整
    happy path clicks: 2

F06 速度を変える
    S06 クリップ選択 -> S07 速度 -> 値
    happy path clicks: 3

F07 Pro にアップグレードする
    S12 で 4K / 透かしなしを選ぶ or ロック機能 -> S15 -> 決済 -> 元の画面に戻る
    happy path clicks: 3〜4

F08 テンプレートで作る
    S14 -> テンプレート -> 素材を差し替え -> 書き出し
    happy path clicks: 約5
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| Button | primary（書き出し）、secondary、icon、Pro バッジ付き | default, hover, disabled, loading | all |
| 左ツールレール | メディア / 音声 / テキスト / ステッカー / エフェクト / トランジション / フィルター / 字幕 / テンプレート | active | S04 |
| アセットグリッド | 素材、プリセット、テンプレート | ホバープレビュー、ロック（Pro）、ダウンロード中 | S05, S08–S11, S14 |
| アップロードドロップゾーン | 全画面ドロップ、パネル内 | ドラッグ中、アップロード中（進捗）、エラー | S04, S05 |
| プレビュープレイヤー | — | 再生, 停止, バッファ, 全画面; キャンバス上での移動・拡大ハンドル | S04 |
| タイムライン | — | ズーム, スクロール, スナップ | S04, S06 |
| トラック | 動画（メイン）、オーバーレイ、テキスト、音声 | ミュート、ロック、非表示（推定） | S06 |
| クリップ | 動画（サムネイル帯）、音声（波形）、テキスト（ラベル）、画像 | 選択, ドラッグ, トリムハンドル, 読み込み中 | S06 |
| 再生ヘッド | — | ドラッグ中 | S06 |
| プロパティパネル | 動画、テキスト、音声、画像 | セクションの開閉 | S04, S07–S09 |
| スライダー＋数値入力 | 速度、音量、不透明度、サイズ | — | S07–S09 |
| カラーピッカー | — | — | S08 |
| フォント選択 | — | 読み込み中 | S08 |
| 比率セレクタ | 16:9 / 9:16 / 1:1 / 4:5 / カスタム | — | S03, S04 |
| モーダル | 書き出し、アップグレード、確認 | — | S12, S13, S15 |
| 進捗表示 | バー、パーセント | — | S05, S11, S13 |
| Toast | 保存済み、エラー、元に戻す | — | all |
| キーボードショートカット | スペース=再生、Ctrl+B=分割、Del、Ctrl+Z（推定） | — | S04 |

## Inferred data model

```
User         id, email, name, avatar_url, created_at
             confidence: high

Plan / Subscription  plan (free|pro|team), billing (monthly|annual), status, period_end,
             max_export_resolution, max_fps, watermark (bool), monthly_ai_credits, storage_quota_bytes
             evidence: App Store の Pro 特典（4K 60fps、透かしなし、AI クレジット、クラウド容量）、第三者比較
             confidence: high

Project      id, owner_id, name, aspect_ratio, canvas_w, canvas_h, fps, duration_ms, thumbnail_url,
             timeline (json), version, updated_at
             evidence: S03 プロジェクト一覧、比率選択
             confidence: high（timeline を json で持つかどうかは guess）

MediaAsset   id, owner_id, kind (video|image|audio), storage_url, proxy_url, filename, size_bytes,
             duration_ms, width, height, fps, codec, waveform_url?, thumb_strip_url?, status (uploading|processing|ready|failed)
             evidence: S05 アップロード、タイムラインのサムネイル帯・波形
             confidence: high（proxy_url は guess: 軽い編集用の低画質版）

Timeline（Project.timeline の中身）
  Track      id, kind (video|overlay|text|audio), order, muted, locked
  Clip       id, track_id, asset_id?, start_ms (タイムライン上), in_ms / out_ms (素材の範囲), speed,
             volume, opacity, transform {x, y, scale, rotation}, filters[], fade_in_ms, fade_out_ms
  TextClip   Clip + text, font, size, color, stroke, shadow, bg, animation_in, animation_out
  Transition between clip_a and clip_b, preset_id, duration_ms
  Effect     clip_id or track-level, preset_id, params
             evidence: S06–S10、App Store（trim / split / merge / speed / transitions / text / stickers / effects）
             confidence: high（構造自体は一般的な NLE の作り）

Caption      project_id, language, segments [{start_ms, end_ms, text}], style
             evidence: S11
             confidence: medium

Preset       id, kind (transition|effect|filter|text_style|sticker|template), name, preview_url, is_pro
             evidence: S10、Pro 限定のロック
             confidence: medium

ExportJob    id, project_id, resolution, fps, bitrate, format, watermark, status (queued|rendering|done|failed),
             progress, output_url, created_at
             evidence: S12, S13、第三者「Web の 4K 書き出しは透かし/ビットレート制限」
             confidence: high

AICreditLedger  user_id, delta, reason (auto_caption|auto_edit|…), created_at
             evidence: App Store「monthly AI credits」、第三者「無料は AI 自動編集が月5回」
             confidence: medium
```

Relationships: User 1-1 Subscription, User 1-n Project, User 1-n MediaAsset, Project 1-n Track 1-n Clip,
Clip n-1 MediaAsset, Project 1-n ExportJob, Project 1-n Caption

## Feature matrix

See `features.csv`. Must: 20, should: 14, could: 9, skip: 6.

## Out of scope (cannot or should not be cloned)

- CapCut の音楽・効果音ライブラリ、ストック素材、テンプレート、フォント、ステッカー: ライセンスまたは CapCut 所有のコンテンツ。クローンは自前の素材か、商用ライセンスの素材（自分で契約）を使う
- TikTok との直接連携・トレンド素材: ByteDance の提携エコシステム
- CapCut 独自の AI モデル: 字幕は Whisper など公開モデル/API、背景除去などは公開モデルで代替
- ブランド: 名前、ロゴ、UI の見た目そのもの
- 今回の範囲外: 写真編集、AI での動画生成、チーム機能、モバイル/デスクトップアプリ

## Size

Screens 16, flows 8, entities 13.
Hard parts:
1. ブラウザでのプレビュー再生 — 複数トラックを合成してフレーム単位で正確にシーク・再生する（WebCodecs + Canvas/WebGL、または軽いプロキシ動画）。遅いと使い物にならない
2. 書き出し（レンダリング）— プレビューと完全に同じ見た目で書き出す。サーバー側 FFmpeg（キュー・ワーカー・GPU）か、ブラウザ内 WebCodecs。4K 60fps は重い
3. 大きな素材の扱い — 数 GB のアップロード（再開可能アップロード）、HEVC 等のコーデック変換、サムネイル帯・波形・プロキシ生成、ストレージ費用

（＋タイムライン UI 自体: ドラッグ・トリム・スナップ・元に戻す/やり直しの履歴、自動保存の競合）

Size: **L**（四半期）。トラック2本（動画＋音声）・テキスト・カット・1080p 書き出しだけの MVP なら **M**。
