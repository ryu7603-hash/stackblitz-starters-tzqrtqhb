# Recon map: 補助金ポータル（hojyokin-portal.jp）

- 対象: Web（PC・スマホ）
- 範囲: 補助金を探す → 詳細を見る → 保存・新着メール → 専門家（士業）への無料相談につなぐ
- 誰向け: ユーザー自身が運営するサイト（収益は士業の掲載料・送客、広告）
- 調査日: 2026-12-20
- 方法: 公開ページを手で読む速さで数ページだけ読んだ（curl）。ヘッドレスブラウザは 403 で拒否されたので使っていない。ログイン・会員登録はしていない。

## 規約の確認（利用規約 第7条）

- ①「本サービスにより提供する情報（全部、一部を問いません）を、事前の同意なしに複写・複製・転載・保管すること」は禁止。
  → **補助金データ・コラム本文・専門家情報は一切コピーしない。** クローンのデータは官公庁の一次情報（jGrants 公開API、各自治体の公募ページ）から自前で集める。
- ⑦ リバースエンジニアリングその他の解析は禁止。→ JS や通信は見ていない。
- 競合サービスの開発そのものを禁じる条項はなし。
- 調査メモで実例として挙げている補助金名・件数は画面構成の説明用で、クローンには入れない。

## Sources

| source | URL | 得られたもの |
| --- | --- | --- |
| トップ | https://hojyokin-portal.jp/ | グローバルナビ（補助金を探す／専門家を探す／コラム／士業の方へ／士業ブログ／はじめての方／会員登録／ログイン） |
| はじめての方 | https://hojyokin-portal.jp/beginners | 5つのサービス（検索、コラム、無料会員＝メルマガ、専門家マッチング、顧問サービス） |
| 補助金一覧 | https://hojyokin-portal.jp/subsidies/list | 件数表示、並び替え3種、カード構成、ページ送り |
| 補助金詳細 | https://hojyokin-portal.jp/subsidies/88179 | 詳細の項目、CTA 2つ、おすすめ、市区町村リンク |
| 専門家トップ | https://hojyokin-portal.jp/professional | エリア・士業種・分野・お悩みで探す |
| 専門家一覧 | https://hojyokin-portal.jp/professional/search | 新着専門家、キーワード検索 |
| 無料相談フォーム | https://hojyokin-portal.jp/consult?subsidy_id=88179 | フォーム項目（下記 S07） |
| 士業ポータル告知 | https://hojyokin-portal.jp/news/90 | 士業の記事型広告 月額11,000円（2022年時点） |
| 利用規約 | https://hojyokin-portal.jp/rule | 禁止事項、サービス構成（無料診断・専門家マッチング・検索・無料相談） |
| ITreview | https://www.itreview.jp/products/hojyokin-portal/price | 価格は「調査中」 |
| データ源の候補 | https://www.jgrants-portal.go.jp/ | 国の補助金の公開API（jGrants）。クローンの一次データ源 |

## Core loop

事業者が「使える補助金」を探す → 地域・目的・対象者で絞る → 詳細で金額・期間・対象経費を確認 → 「申請サポートしてほしい」で専門家に相談（無料）→ 運営は士業から掲載料・送客で稼ぐ。
新着をメールで受け取る（無料会員）ことで再訪させる。

## Screens

| ID | screen | route | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | トップ | / | 入口。最新の補助金、検索導線 | ヘッダーナビ、最新一覧、もっと見る | filled |
| S02 | 補助金一覧・検索 | /subsidies/list（/subsidies/search はここへリダイレクト） | 絞り込みと並び替え | 件数（例: 6万件超）、並び替え（新着／締切日が近い／金額が高い）、補助金カード、ページ送り、「さがす」で絞り込みパネル | filled。絞り込みパネルの中身は JS 描画で未確認（推定: 都道府県・市区町村・目的・対象者・キーワード） |
| S03 | 補助金詳細 | /subsidies/{id} | 判断材料を1画面に | タイトル、概要、地域（県・市町村）、実施機関、公募ステータス、申請期間、上限金額、補助率、目的、対象経費、対象事業者、公式公募ページURL＋「終了している可能性」注記、関連タグ、CTA「お問い合わせ」「専門家を探す」、検索結果に戻る、おすすめ5件、同エリアの市区町村リンク | filled。締切を過ぎても「公募中」のままの例あり（データ鮮度の弱点） |
| S04 | 地域別一覧 | 詳細下部の市区町村リンク | SEO 用の地域ランディング | 市区町村リスト、一覧 | 推定 |
| S05 | 専門家トップ | /professional | 専門家を探す入口 | エリア地図リンク（地方→県）、士業種select（行政書士・社労士・診断士・税理士・会計士・司法書士・弁護士・弁理士・民間コンサル）、分野select（約20）、フリーワード、お悩みカード6つ、執筆記事 | filled |
| S06 | 専門家一覧・詳細 | /professional/search, /professional/{code} | 専門家の比較・指名 | 新着専門家カード（キャッチコピー・日付）、キーワード検索、記事型プロフィール、問い合わせ | 一覧 filled。詳細本文は JS 描画で未確認 |
| S07 | 無料相談フォーム | /consult?subsidy_id={id} | 送客の要 | 補助金名（詳細から自動入力）、お問合せ種類（法人／個人事業主／個人）、希望内容（融資・協力金・給付金・補助金）、会社名、業種（18）、従業員数（4段階）、資本金（4段階）、氏名、役職、都道府県、電話、メール、相談内容、同意チェック、honeypot | filled。送信後画面は未確認 |
| S08 | 相談送信完了 | フォーム送信後 | 受付と次の流れ | 「担当者よりご連絡」 | 推定 |
| S09 | コラム一覧・記事 | /columns | SEO と信頼 | キーワード検索、人気タグ、目的別、カテゴリ、業種別、地域別 | filled |
| S10 | 会員登録 | /register | メルマガ・保存 | 登録フォーム（JS描画で未確認） | 推定 |
| S11 | ログイン | /login | 会員機能へ | メール・パスワード | 推定 |
| S12 | マイページ | ログイン後 | 保存・通知設定 | 推定: お気に入り、通知条件 | 未確認 |
| S13 | 士業の方へ（掲載案内） | /professional（士業向け）, 外部LP | 掲載営業 | 料金、申込 | 外部サイトは未読 |
| S14 | 士業管理画面 | 掲載士業のログイン後 | プロフィール・記事・問い合わせ管理 | 推定 | 未確認 |
| S15 | はじめての方 | /beginners | サービス説明 | 5つの使い方 | filled |
| S16 | 規約・プライバシー・運営会社 | /rule, /privacy | 法務 | 本文 | filled |

## Flows

```
F01 事業者が使える補助金を見つける
    S01 → S02（絞り込み: 県・目的）→ S03
    happy path: 4クリック（さがす→県→目的→カード）
    edge: 0件、締切切れ、市区町村まで絞ると少ない、公式ページがリンク切れ

F02 補助金から無料相談する（収益の中心）
    S03 →「お問い合わせ」→ S07（補助金名は自動入力）→ 送信 → S08
    happy path: 2クリック＋必須10項目の入力
    edge: 入力漏れ、スパム（honeypot あり）、個人からの相談、対象外の地域

F03 専門家を指名して相談する
    S05（エリア or 士業種 or 分野）→ S06 一覧 → 詳細 → 問い合わせ
    happy path: 4クリック
    edge: 該当0人、地方に専門家がいない

F04 新着をメールで受け取る
    S10 会員登録 → 条件設定（推定）→ 定期メール
    edge: 配信停止、条件変更、メール不達（規約5条3項で配信停止できる）

F05 コラムから補助金・相談へ
    検索流入 → S09 記事 → 関連補助金 S03 or 相談 S07

F06 士業が掲載を申し込み、問い合わせを受ける
    S13 → 申込・支払い（月額）→ S14 でプロフィール・記事作成 → S06 に掲載 → 問い合わせ受信
```

## Components

| name | variants / states | screens |
| --- | --- | --- |
| ヘッダーナビ | PC / スマホ（ハンバーガー）、ログイン前後 | 全部 |
| 補助金カード | NEW バッジ、公募ステータス（公募中／終了など）、地域、申請期間（開始のみ／期間）、上限金額（万円／億円）、概要2〜3行、タグ | S01 S02 S03 |
| 並び替えselect | 新着／締切が近い／金額が高い | S02 |
| 絞り込みパネル | 都道府県・市区町村・目的・対象者（推定） | S02 |
| ページ送り | 前後、番号 | S02 S06 S09 |
| 詳細項目テーブル | ラベル＋値、複数値はスラッシュ区切り | S03 |
| CTA ブロック | 吹き出し見出し＋ボタン（相談／専門家） | S03 |
| タグチップ | #目的、#経費、#対象者 | S02 S03 |
| 専門家カード | キャッチコピー、会社名、日付 | S05 S06 |
| エリア選択 | 地方→都道府県のリンク群、select | S05 |
| フォーム部品 | text, tel, email, radio, select, textarea, 同意チェック, 必須ラベル, エラー表示 | S07 S10 S11 |
| 記事カード・タグ群 | 人気タグ、目的、カテゴリ、業種、地域 | S09 |
| フッター | 運営会社・プライバシー・規約 | 全部 |

## Inferred data model

```
Subsidy      id, title, summary, prefecture_id, municipality_id, agency_name,
             status (公募予定 | 公募中 | 終了), apply_start_at, apply_end_at (nullable),
             max_amount_yen, subsidy_rate_text, official_url, published_at
             evidence: S03 の項目、S02 カード   confidence: high

Purpose / ExpenseType / TargetType   タグのマスタ（目的、対象経費、対象事業者）
             SubsidyTag で多対多            evidence: S03 目的・対象経費・対象事業者、#タグ   confidence: high

Region       prefecture(47) → municipality      evidence: S03 地域、市区町村リンク   confidence: high

Professional id, public_code, office_name, name, qualification (行政書士…民間コンサル),
             prefecture_id, fields[], catchcopy, body (記事型), plan, published
             evidence: S05 select、S06 一覧、news/90   confidence: medium

Inquiry      id, subsidy_id (nullable), professional_id (nullable), applicant_type (法人|個人事業主|個人),
             request_type (融資|協力金|給付金|補助金), company_name, industry_id,
             employees_band, capital_band, contact_name, position, prefecture_id,
             tel, email, message, status (新規|対応中|送客済|完了), created_at
             evidence: S07 フォームの name 属性   confidence: high（status は推定）

User         id, email, password_hash, newsletter_opt_in, created_at      confidence: medium（推定）
SavedSearch / Favorite   user_id, conditions(json) / subsidy_id          confidence: low（推定）
Column       id, title, body, tags, category, industry, region, author(professional or 編集部)
             evidence: S09, S05 執筆記事   confidence: high
Subscription professional_id, plan, amount, status, period      evidence: news/90 月額   confidence: medium
```

## Out of scope / cannot be cloned

- 補助金ポータルの補助金データ・コラム・専門家情報（規約7条①で複製禁止）。自前で集める。
- 掲載している士業ネットワークと会員リスト。
- ブランド名・ロゴ・コピー・見た目。
- 運営会社の顧問サービス（補助金コモン）や電話相談所（人が動くサービス）。
- 無料相談の「担当者が電話する」部分は人の業務。クローンでは士業への自動転送で代替する。

## 注意（法律まわり）

- 補助金の申請書類の作成代行は行政書士の独占業務（行政書士法）。運営者が自分で申請代行をしない。士業への紹介にとどめる。
- 士業から紹介料（成果報酬）を取る形は、弁護士・税理士・社労士などの各業法や会則で紹介料の授受が制限される場合がある。**月額の掲載料（広告）モデルが安全**。採用前に専門家に確認。
- 「必ず採択」「もらえる」などの表現は景品表示法に注意。
- 相談フォームは個人情報を扱うので、プライバシーポリシーと第三者提供（士業へ渡す）への同意が必須。

## Size

- 画面 16、フロー 6、エンティティ 10前後。機能: must 24 / should 10 / could 6 / skip 5
- 難しいところ:
  1. **データ収集と鮮度**: 国は jGrants 公開APIで取れるが、件数の大半は市区町村。自治体ページの定期チェック・手入力・締切切れの自動「終了」化が一番重い。元サイトですら締切切れが「公募中」のまま残っている。
  2. **検索と SEO**: 県×市区町村×目的の組み合わせページ、構造化データ、大量ページの生成と速度。
  3. **相談の送客と士業側の管理**: 問い合わせの振り分け、士業の管理画面、月額課金、スパム対策、個人情報の扱い。
- サイズ: **M**（数週間）。データ収集を国のAPI＋主要県に絞れば M、全国の市区町村まで網羅すると L。
