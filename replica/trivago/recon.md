# Recon map: trivago（トリバゴ, Web）

Scope: 検索 → 比較 → 送客 — 行き先・日付・人数で宿を検索 → 絞り込み・並べ替え → 宿ごとに予約サイトの料金を比較 → 予約サイトへ送る（ここで収益）
For: ユーザー自身が運営する宿の料金比較サイト（予約サイトへの送客でアフィリエイト収入。「味くらべ」と同じ稼ぎ方）
Date: 2026-12-20

> 方針と限界: trivago の利用規約は「商用目的でのプラットフォームやその内容の利用」と、
> 「ロボット等の自動手段 **または手動** で、許可なく内容にアクセス・監視・コピーすること」を禁止している。
> そのため規約の確認後は trivago のページ（ヘルプセンター含む）を読むのをやめた。ユーザーのアカウントも使っていない。
> 根拠は Apple の App Store 掲載ページ、第三者の解説記事、一般に広く知られたホテル比較サイトの画面構成、
> クローンが実際にデータ源として使う楽天ウェブサービスの公開情報のみ。スクリーンショットは未取得。画面の細部は **推定**。
> 楽天ウェブサービスのドキュメントは調査時に 503（一時停止）で直接読めず、API の項目は第三者の情報から。**実装前に公式ドキュメントで要確認**。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | 利用規約 | https://www.trivago.com/en-US/st/terms-of-service | 非商用の個人利用のみ、自動/手動での内容の取得・監視・コピー禁止。条項確認のため1回だけ取得 |
| 2 | App Store listing | https://apps.apple.com/us/app/trivago-compare-hotel-prices/id376888389 | 機能: 主要予約サイトの料金比較、モバイル限定料金、値下がりアラート、お気に入りと横並び比較、複数サイトの口コミを集約した評価指標、500万施設・190か国、フィルター例（ペット可、レイトチェックアウト、無料キャンセル、朝食） |
| 3 | Wikipedia: Trivago | https://en.wikipedia.org/wiki/Trivago | 会社と事業の概要 |
| 4 | ProductMint: trivago のビジネスモデル | https://productmint.com/the-trivago-business-model-how-does-trivago-make-money/ | 収益の大半は CPC（予約サイトのクリック課金） |
| 5 | PhocusWire: metasearch model | https://www.phocuswire.com/Trivago-metasearch-model | オークションで掲載順が決まる |
| 6 | Mirai: trivago の CPA モデル | https://www.mirai.com/blog/trivago-launches-its-cpa-or-commissionable-model-what-is-it-and-how-does-it-work/ | 2020年に成果報酬型を追加、クリック後30日 |
| 7 | SiteMinder: metasearch の進化 | https://www.siteminder.com/r/hotel-distribution/hotel-metasearch/how-metasearch-is-evolving | メタサーチの位置づけ |
| 8 | Sharetribe: trivago のようなサイトの作り方 | https://www.sharetribe.com/create/how-to-build-website-like-trivago/ | 構成要素の一般論 |
| 9 | 楽天ウェブサービス: キーワード施設検索 API | https://webservice.rakuten.co.jp/documentation/keyword-hotel-search | 共通パラメータに affiliateId |
| 10 | 楽天ウェブサービス: ランキング API | https://webservice.rakuten.co.jp/documentation/hotel-ranking | affiliateId を付けるとアフィリエイト URL が返る |
| 11 | 楽天ウェブサービス: エリアコード API | https://webservice.rakuten.co.jp/documentation/get-area-class | 大/中/小/詳細エリア |
| 12 | 第三者 MCP: 空室検索のパラメータ | https://glama.ai/mcp/servers/mrslbt/rakuten-mcp/tools/travel_vacant_hotel_search | checkinDate, checkoutDate, adultNum, roomNum, エリアコード, 緯度経度＋半径, hits, page（非公式） |
| 13 | CodeZine: 空室検索 API 追加 | https://codezine.jp/news/detail/1061 | 提供の経緯（古い） |

## Core loop

「行き先・日付・人数を入れて検索 → 料金・評価・場所で宿を絞って並べる → 宿を開いて予約サイトごとの料金を比べる → 一番良い予約サイトのボタンを押して移動」。利用者は無料。運営は送客したクリック（CPC）や予約（CPA / アフィリエイト）で稼ぐ。trivago 自体は予約を受けない。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| S01 | トップ（検索） | `/` | 検索を始める | 行き先入力（候補: 都市・エリア・駅・施設名）、日付（カレンダー2か月）、人数・部屋数、検索ボタン、人気の行き先 | 候補なし、日付未選択 |
| S02 | 検索結果（リスト） | `/search?dest=&in=&out=&adults=` | 宿を比べて選ぶ | 上部: 検索条件の再編集、並べ替え（おすすめ / 料金の安い順 / 評価 / 距離）、フィルター（料金帯スライダー、評価、星、施設タイプ、設備: 無料キャンセル・朝食・駐車場・ペット可・温泉 等）、宿カード（写真、名前、星、場所、評価指標、最安値と予約サイト名、「他◯サイト」、取引ボタン）、ページング or 無限スクロール | 読み込み中（料金を集めている間のスケルトン）、0件、日付なし（料金なし表示）、満室 |
| S03 | 検索結果（地図） | S02 の地図切替 | 場所で選ぶ | 地図上の料金ピン、ピン選択で宿カード、地図移動で再検索 | ピン密集（クラスタ） |
| S04 | 宿の料金比較（展開/詳細） | 宿カード → 料金を見る | 予約サイトを選ぶ | 予約サイトごとの行（サイト名、プラン/部屋、税込料金、無料キャンセル・朝食付きなどのバッジ、取引ボタン）、最安値ハイライト | 料金取得中、1サイトのみ、全サイト満室 |
| S05 | 宿の詳細 | 宿名タップ | 宿を知る | 写真ギャラリー、住所・地図、設備一覧、評価指標と内訳（複数サイトの評価をまとめたもの）、口コミの要約、チェックイン/アウト時間、S04 の料金表 | 写真なし、評価なし |
| S06 | 予約サイトへの遷移 | 取引ボタン | 送客 | 新しいタブで予約サイト（日付・人数を引き継いだ URL）、遷移中の表示 | リンク切れ |
| S07 | お気に入り | ハートボタン / メニュー | 候補を保存 | 保存した宿の一覧、横並び比較（料金・評価・設備） | 0件、未ログイン（端末内保存） |
| S08 | 値下がりアラート | 宿のベルボタン | 安くなったら知らせる | 対象の宿と日付、通知方法（メール/プッシュ）、解除 | 登録済み、期限切れ（日付を過ぎた） |
| S09 | ログイン / 会員登録 | ヘッダー | お気に入り・アラートを端末間で共有 | メール、Google / Apple | — |
| S10 | 人気の行き先・特集ページ | `/destinations/:area` | SEO 集客 | エリア説明、人気の宿、平均料金、月別の料金傾向 | — |
| S11 | 運営者情報・料金表示について・広告表記 | フッター | 法令・信頼 | 掲載順の決め方（広告の影響の説明）、料金の注意（税・手数料）、プライバシー | — |

## Flows

```
F01 宿を探して予約サイトへ行く（コアループ）
    S01 行き先 -> 日付 -> 人数 -> 検索 -> S02 並べ替え/絞り込み -> 宿の料金を見る（S04）-> 取引ボタン -> S06 予約サイト
    happy path clicks: 約7（行き先候補1、日付2、検索1、宿1、取引1、＋並べ替え1）
    edge: 日付未指定（料金が出せない）、料金取得が遅い/一部の予約サイトが応答しない、表示料金と予約サイトの料金が違う（税・在庫変動）、0件

F02 地図で場所から選ぶ
    S02 -> 地図切替 -> S03 地図を動かす -> ピン -> S04 -> S06
    happy path clicks: 4

F03 条件で絞り込む
    S02 -> フィルター（料金帯・評価・無料キャンセル・朝食）-> 適用
    happy path clicks: 3
    edge: 絞りすぎて0件（条件を外す提案）

F04 候補を保存して比べる
    S02 ハート x 複数 -> S07 -> 横並び比較
    happy path clicks: 3〜4

F05 値下がりを待つ
    S05 ベル -> S08 通知方法 -> 登録 -> （値下がり）-> 通知 -> S05
    happy path clicks: 3
    edge: ログインが必要、日付を過ぎたアラートの自動終了

F06 検索から来た人が行き先ページから入る
    外部検索 -> S10 -> 日付入力 -> S02
    happy path clicks: 2
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| 行き先オートコンプリート | 都市、エリア、駅、施設名（アイコンで種類表示） | 入力中、候補なし、最近の検索 | S01, S02 |
| 日付ピッカー | 2か月表示（PC）、縦スクロール（スマホ） | 範囲選択中、過去日不可、泊数表示 | S01, S02, S10 |
| 人数・部屋数ステッパー | 大人、子ども（年齢）、部屋 | 上限/下限 | S01, S02 |
| 宿カード | リスト用、地図用（小） | 料金取得中、料金あり、満室、お気に入り済み | S02, S03, S07 |
| 料金表示 | 最安値（大）、サイト別、「1泊あたり / 合計」切替、税込 | 取得中、なし | S02, S04, S05 |
| 取引ボタン（予約サイトへ） | 最安値（強調）、通常 | ホバー、遷移中 | S02, S04, S05 |
| 予約サイトの料金行 | サイト名、プラン、バッジ（無料キャンセル・朝食・モバイル限定） | 最安値ハイライト | S04, S05 |
| 評価バッジ | 数値（例 8.6）＋言葉（とても良い）＋件数 | 評価なし | S02, S05, S07 |
| 星（施設クラス） | 1〜5 | — | S02, S05 |
| 並べ替えドロップダウン | おすすめ、料金、評価、距離 | — | S02 |
| フィルターパネル | 料金帯スライダー（ヒストグラム）、チェックボックス群、評価のチップ | 適用中の数バッジ、クリア | S02, S03 |
| 地図 | ピン（料金表示）、クラスタ | 選択中、再検索ボタン | S03, S05 |
| 写真ギャラリー | カルーセル、全画面 | 写真なし | S02, S05 |
| ハート（お気に入り） / ベル（アラート） | — | オン/オフ | S02, S05 |
| 比較テーブル | 2〜4軒の横並び | — | S07 |
| スケルトン | カード、料金 | — | S02, S04 |
| 広告表記ラベル（PR / 広告） | — | — | S02, S04 |

## Inferred data model

```
Destination   id, type (city|area|station|landmark|hotel), name, name_kana, lat, lng,
              provider_area_codes (json: 楽天 large/middle/small/detail など)
              evidence: S01 の候補の種類、楽天エリアコード API
              confidence: high

Hotel         id, name, address, lat, lng, star_class, type (hotel|ryokan|hostel|...), photos[], amenities[],
              checkin_time, checkout_time, provider_ids (json: {rakuten: hotelNo, jalan: ..., ...})
              evidence: App Store（設備・施設タイプ）、楽天 API の施設情報、同じ宿を複数サイトで束ねる必要
              confidence: high（provider_ids による名寄せは設計上の推定）

HotelMatch    hotel_id, provider, provider_hotel_id, match_confidence, matched_by (name+geo|manual)
              evidence: 「同じ宿の各サイトの料金を並べる」こと自体（S04）
              confidence: guess（実装上必須の推定）

Offer（料金）  hotel_id, provider, checkin, checkout, adults, rooms, plan_name, room_name, price_total, price_per_night,
              currency, taxes_included, free_cancellation, breakfast_included, deeplink_url (アフィリエイト付き),
              fetched_at, expires_at
              evidence: S04 の行、App Store（無料キャンセル・朝食・モバイル料金）、楽天 API はアフィリエイト URL を返す
              confidence: high

SearchQuery   id, destination_id, checkin, checkout, adults, children_ages[], rooms, filters (json), sort, created_at
              confidence: high

Rating        hotel_id, provider, score, scale, review_count, fetched_at
RatingIndex   hotel_id, score (正規化した加重平均), review_count_total
              evidence: App Store「複数予約サイトの評価をまとめた rating index」
              confidence: medium（計算式は guess）

User          id, email, created_at（任意。未ログインは端末保存）
Favorite      user_id or device_id, hotel_id, created_at
PriceAlert    user_id, hotel_id, checkin, checkout, adults, threshold_price?, last_price, channel (email|push), active, expires_at
              evidence: App Store（お気に入り・横並び比較・値下がりアラート）
              confidence: high

ClickOut      id, session_id, hotel_id, provider, offer_price, position, created_at
              evidence: 収益の単位がクリック/予約（CPC / CPA）
              confidence: high

Provider      id, name, logo_url, affiliate_network, commission_note, enabled
              confidence: high
```

Relationships: Destination 1-n Hotel（エリア所属）, Hotel 1-n HotelMatch / Offer / Rating, Hotel 1-1 RatingIndex,
User 1-n Favorite / PriceAlert, Hotel 1-n ClickOut, Provider 1-n Offer

## Feature matrix

See `features.csv`. Must: 17, should: 12, could: 9, skip: 6.

## Out of scope (cannot or should not be cloned)

- trivago と予約サイトの提携（CPC オークション、CPA 契約）、「モバイル限定料金」: 提携条件であり機能ではない。クローンは公開アフィリエイト API / 提携プログラムで代替
- trivago の施設データベース（500万施設）、写真、口コミ、rating index の値: trivago または各予約サイトの所有物。表示できるのは各 API の利用規約で許された範囲だけ
- trivago や予約サイトのページのスクレイピングによる料金収集: 規約違反。料金は必ず正規 API から
- 宿からの直接課金（trivago Business Studio 相当）: 範囲外
- ブランド: 名前、ロゴ、色、「Hotel? trivago.」のフレーズ

## Size

Screens 11, flows 6, entities 13.
Hard parts:
1. 料金データの確保 — 予約サイトごとの API 契約（楽天トラベル、じゃらん、Agoda / Booking.com 等のアフィリエイト）、各 API の規約（キャッシュ期間・表示義務・クレジット表記）、呼び出し回数の制限。比較サイトの価値は「並ぶサイト数」で決まるので、提携が増えるまで薄い
2. 同じ宿の名寄せ — サイトごとに名前・住所の書き方が違う同じ宿を1つにまとめる（名前の正規化＋緯度経度の近さ＋手動修正）
3. 速くて正しい料金表示 — 複数 API を並列に呼んで数秒で出す、キャッシュと鮮度のバランス、税込/税別・1泊/合計の統一、「表示と予約サイトで料金が違う」苦情の防止（景品表示法の有利誤認にも注意）

（＋値下がりアラート: 定期的な料金の再取得ジョブとメール/プッシュ）

Size: **M**（数週間）。楽天トラベル1社だけ・地図なし・アラートなしで始めるなら **S**（ただしそれは「比較」ではなく「検索サイト」なので、2社目のじゃらんが実質の最低ライン）。
