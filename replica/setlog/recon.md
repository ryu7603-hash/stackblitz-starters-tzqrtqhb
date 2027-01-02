# Recon map: setlog（セットログ, iOS / Android）

Scope: 撮る → まとめる → 共有 — 毎時間の通知で2秒の動画を撮る → 1日の終わりに自動で1本の Vlog にまとめる → 招待制グループ（ログ）で見合う → アーカイブで振り返る・書き出す
For: 一般向けに配信するスマホアプリ
Date: 2026-12-20

> 方針と限界: setlog の利用規約は「許可なく自動化プログラム・ボット・スクリプト・クローラーを使うこと」を禁止し、
> サービスの利用を個人的・非商用に限っている（競合開発の禁止条項は見当たらない）。調査は公開ページ（公式サイト、利用規約）と
> Apple の App Store 掲載ページを手動の速さで読み、残りは第三者の解説記事（検索結果）から。アプリはインストールしておらず、
> ユーザーのアカウントも使っていない。スクリーンショットは未取得。画面の細部は **推定**。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | App Store（日本） | https://apps.apple.com/jp/app/id6587576438 | 「セットログ : 同じ1日、それぞれの瞬間」「毎時間のちょっとした瞬間を、友だちと一緒にVlogに残そう」、ソーシャルネットワーキング1位、評価 4.6・10万件、13+、開発元 new chat。レビュー: 2秒しか撮れない、タイマー/ジャンプカット撮影、加工は少ない、文字は少しだけ、カメラロールから投稿できない、内/外カメラ、投稿しなくても友達の投稿は見られる、デイリー動画を1本ずつ書き出し（複数日まとめては不可）、カメラロールへの自動保存の要望、左利き対応 |
| 2 | 公式サイト | https://setlog.kr/ | 開発元 New Chat Inc.（ニューヨーク・ソウル）、Android 版の存在 |
| 3 | 利用規約 | https://setlog.kr/tos | 13歳以上、自動化ツール禁止、個人的・非商用の利用許諾、メッセージ・写真・動画はエンドツーエンド暗号化で保存（と記載）、韓/英/日で 2026-09-19 改定 |
| 4 | プライバシーポリシー | https://newchat.kr/privacy | （存在のみ確認） |
| 5 | docomo: 使い方と安全設定 | https://ichioshi.smt.docomo.ne.jp/articles/limited/39443 | 毎時間の通知で約2秒を撮影、1日の終わりに自動で1本の動画に |
| 6 | docomo: 1人で楽しむ | https://ichioshi.smt.docomo.ne.jp/articles/limited/39593 | 招待しなければ自分だけのログ |
| 7 | docomo: Android 版 | https://ichioshi.smt.docomo.ne.jp/articles/common/40134 | 端末保存と Google フォト自動同期の注意 |
| 8 | docomo: 危険性と非公開設定 | https://ichioshi.smt.docomo.ne.jp/articles/limited/39468 | 検索機能なし、完全招待制のグループ（ログ）単位で共有 |
| 9 | docomo: アーカイブを見返す | https://ichioshi.smt.docomo.ne.jp/articles/limited/39501 | アーカイブ、スマホへの保存 |
| 10 | 宣伝会議: 女子高生が考える流行要因 | https://www.koukoku.jp/truemarketing/genzlab/20261110/ | mini vlog ブームと新学期のタイミング |
| 11 | AppLiv | https://app-liv.jp/5354561/?from_genre=1928 | アプリ紹介 |

## Core loop

「毎時間、通知が来る → 2秒だけ撮る（内カメラ/外カメラ、文字を少し）→ 友だちの今の2秒も届く → 夜に自分の1日と、グループ全員の『同じ1日』が自動で Vlog になる → アーカイブで見返す・書き出す」。投稿のハードルが極端に低い（2秒・加工なし・カメラロール不可）ことと、少人数の招待制であることが価値。無料（課金・広告は確認できず）。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | ようこそ / 登録 | 初回 | アカウント作成 | 電話番号 or Apple / Google（推定）、名前・ユーザー名、年齢確認（13+） | — |
| S02 | 権限の許可 | 初回 | カメラ・マイク・通知 | 事前説明＋OS ダイアログ | 拒否（通知が来ないと成立しないので強く誘導） |
| S03 | ログ（グループ）一覧 / ホーム | 起動 | どのログを見るか | ログのカード（メンバーのアイコン、今日の本数、新着）、新しいログを作る、招待を受ける | 0件（作るか招待リンクを待つ）、1人用ログ |
| S04 | ログの中（今日） | ログをタップ | 今日の瞬間を見る | 時間ごとの並び（例: 9時・10時…）× メンバー、各セルに2秒動画のサムネイル、撮影ボタン、日付切替 | まだ誰も撮っていない、自分だけ未投稿、見たことがない新着 |
| S05 | カメラ | 通知 or 撮影ボタン | 2秒を撮る | 2秒の録画ボタン（プログレスリング）、内/外カメラ切替、タイマー撮影、ジャンプカット撮影（推定: 短いカットを連結）、左利きモード、閉じる | 権限なし、録画中、撮り直し |
| S06 | 撮影後プレビュー / 文字入れ | S05 → 撮影後 | 確認して送る | ループ再生、短い文字（文字数制限）、時刻スタンプ、送る / 撮り直し | 送信中、失敗→再送 |
| S07 | デイリー Vlog 再生 | 1日の終わり / S04 | 1日を1本で見る | 全画面プレイヤー、時刻の表示、メンバーの並び（複数人ルーム）、書き出し | 生成中、自分の分だけ、メンバーの分も |
| S08 | アーカイブ（カレンダー） | ログのメニュー | 過去の日を振り返る | カレンダー or 日付リスト（その日のサムネイル）、日付をタップで S07 | 空の日 |
| S09 | 書き出し | S07 → 書き出し | 端末に保存・SNS 共有 | 書き出し中の進捗、保存先、共有シート | 保存の権限なし、失敗 |
| S10 | 招待 | S03 / ログ設定 | メンバーを呼ぶ | 招待リンク（共有シートで送る）、QR（推定）、メンバー一覧、上限（推定） | リンク期限切れ |
| S11 | ログ設定 | S04 メニュー | 名前・メンバー管理 | ログ名、アイコン、通知の時間帯（推定）、メンバーの削除、退出 | — |
| S12 | 通知設定 / アカウント設定 | プロフィール | 通知の頻度・時間帯、アカウント | 通知 ON/OFF・時間帯、プロフィール、ブロック・通報、アカウント削除、規約 | — |

## Flows

```
F01 毎時間の通知から2秒を撮る（コアループ）
    通知をタップ -> S05 カメラ（すぐ起動）-> 2秒撮る -> S06（文字はスキップ可）-> 送る -> S04
    happy path taps: 3（通知 → 撮る → 送る）
    edge: 通知を見逃した（その時間はあとで撮れるか: 推定で不可/制限あり）、圏外で送信失敗→あとで再送、カメラが遅く起動して瞬間を逃す、
          夜中の通知（時間帯設定）

F02 1日の Vlog を見る
    （1日の終わり）-> 通知 or S04 -> S07 再生
    happy path taps: 2
    edge: その日1本も撮っていない、メンバーの動画のダウンロードが遅い

F03 友だちとログを始める
    S03 -> 新しいログ -> 名前 -> S10 招待リンク -> 共有シート（LINE 等）-> 友だちがリンクから参加
    happy path taps: 4
    edge: 相手が未インストール（ストア → 起動 → 自動で参加）、リンクの転送で知らない人が入る（承認制にするか）

F04 1人で使う
    S03 -> 新しいログ -> 招待しない -> F01
    happy path taps: 2

F05 過去の日を見返して書き出す
    S04 -> S08 -> 日付 -> S07 -> 書き出し -> S09 -> カメラロール / SNS
    happy path taps: 5
    edge: 複数日まとめての書き出しは不可（レビュー要望）、他人が映った動画の書き出し・SNS 投稿（プライバシー）

F06 嫌な相手から離れる
    S11 -> メンバー削除 / 退出、S12 -> ブロック・通報
    happy path taps: 3
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| 2秒録画ボタン | 通常、タイマー、ジャンプカット | 待機、録画中（リング進行）、完了 | S05 |
| カメラ切替 | 内 / 外 | — | S05 |
| 2秒クリップのセル | 自分、メンバー | サムネイル、未投稿（空）、新着、再生中 | S04, S08 |
| 時間軸グリッド | 時間 × メンバー | 今の時間を強調 | S04 |
| 時刻スタンプ | 動画の上の時刻 | 明るい背景で読みにくい（レビュー） | S06, S07 |
| 短文入力 | 文字数制限つき | — | S06 |
| ログカード | 複数人、1人 | 新着バッジ | S03 |
| メンバーのアイコン列 | — | 今日投稿済み/未投稿 | S03, S04, S11 |
| 全画面 Vlog プレイヤー | 1人、複数人ルーム | 生成中、再生、一時停止 | S07 |
| カレンダー | 月表示、サムネイル付き | 空の日 | S08 |
| 招待リンクシート | — | 期限切れ | S10 |
| 権限の事前説明 | カメラ、マイク、通知、写真保存 | 拒否 → 設定へ | S02, S09 |
| 進捗バー | 送信、書き出し | 失敗 → 再試行 | S06, S09 |

## Inferred data model

```
User          id, display_name, username, avatar_url, birth_year, created_at, notification_prefs (時間帯・頻度)
              evidence: 13歳以上（規約）、プロフィール
              confidence: high（通知の設定項目は guess）

Log（グループ） id, name, icon_url, owner_id, created_at, member_limit (guess), invite_code
LogMember     log_id, user_id, role (owner|member), joined_at, left_at
              evidence: 招待制のグループ（ログ）単位で共有（docomo）、1人用ログ
              confidence: high

Clip（2秒）    id, log_id, author_id, slot_hour (撮影した時間枠), recorded_at, duration_ms (≈2000),
              camera (front|back), mode (normal|timer|jumpcut), caption (短い), media_url (暗号化), thumbnail_url, status (uploading|ready|failed)
              evidence: 毎時間約2秒（docomo）、内外カメラ・タイマー・ジャンプカット・短い文字（App Store レビュー）
              confidence: high（slot_hour の厳密なルールは guess）

DailyVlog     id, log_id, date, user_id? (個人の Vlog) or null (ルーム全体), clip_ids[], rendered_url?, rendered_at
              evidence: 1日の終わりに自動で1本に（docomo）、複数人ルームの並べ表示（レビュー）、デイリー動画を1本ずつ書き出し（開発元回答）
              confidence: medium（端末で都度合成するか、サーバーで1本に焼くかは guess）

HourlyPrompt  user_id, log_id?, scheduled_at, sent_at, opened_at
              evidence: 毎時間の通知
              confidence: medium

Export        user_id, daily_vlog_id, created_at
Report / Block reporter_id, target_user_id, clip_id?, reason
              confidence: medium

暗号化鍵（E2E） user_id / device keys, log の共有鍵
              evidence: 規約「メッセージ・写真・動画などはエンドツーエンド暗号化で保存」
              confidence: medium（実装方式は不明）
```

Relationships: User n-n Log（LogMember）, Log 1-n Clip, User 1-n Clip, Log 1-n DailyVlog n-n Clip

## Feature matrix

See `features.csv`. Must: 18, should: 13, could: 7, skip: 4.

## Out of scope (cannot or should not be cloned)

- setlog のユーザーと友だち関係（ネットワーク）
- setlog の名前・ロゴ・キャッチコピー（「同じ1日、それぞれの瞬間」）・UI の見た目そのもの
- 他の「毎日決まった瞬間を撮る」系アプリ（BeReal 型）の固有のデザイン・名前
- setlog の E2E 暗号化の実装（中身は非公開）。クローンは公開された方式（Signal プロトコル系や MLS）で自前実装するか、まずはサーバー側暗号化から

## Size

Screens 12, flows 6, entities 10.
Hard parts:
1. 毎時間の通知とすぐ起動するカメラ — iOS/Android のローカル通知の上限（iOS は予約できる通知に上限あり）、時間帯の設定、通知タップからカメラまでの速さ（遅いと瞬間を逃す）、2秒の録画と即時アップロード（圏外での再送キュー）
2. 1日の Vlog への合成 — 数十本の2秒クリップを並べて時刻スタンプを乗せた1本の動画にする（端末で再生時に連続再生するか、書き出し時に端末で合成するか、サーバーで焼くか）。複数人ルームの並べ表示
3. 招待制の安全とプライバシー — 招待リンクの扱い（転送で知らない人が入る）、13歳以上の未成年が多いことへの配慮（ブロック・通報・退出、位置や制服が映るリスク）、E2E 暗号化を名乗るなら本当に実装すること、Android の Google フォト自動同期で意図せず残る問題

（＋ストレージ費用: 2秒でも毎時間×人数×日数で積み上がる）

Size: **M**（数週間）。1人用ログと少人数ログ、再生時の連続再生（焼き込みなし）、サーバー側暗号化から始めれば M の下の方。
