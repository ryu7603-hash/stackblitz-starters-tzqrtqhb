# Recon map: 5ch まとめサイト（形式としてのまとめサイト, Web）

Scope: 読む側＋まとめる側 — 自前の匿名掲示板（スレ・レス）→ 編集者がレスを選んで色・大きさを付ける → まとめ記事として公開 → 読者が記事一覧・記事・コメント・関連記事・ランキングを回遊。アンテナ/相互 RSS による集客
For: 一般向けに販売する「まとめサイト作成 CMS / SaaS」（掲示板つき）
Date: 2026-12-20

> 方針: まとめサイトは特定の1製品ではなく、多数の個人ブログ（多くは livedoor ブログ等のブログサービス上）が共有する
> **形式**。なので「原典」は形式そのもので、画面はジャンル共通の構成として記録した（特定サイトのデザイン・文言・記事は取らない）。
> 中身は 5ch ではなく **自前の掲示板** の書き込みを使う（ユーザーの選択）。5ch の書き込みを使う場合は 5ch のまとめブログ規約
> （改変・捏造禁止、ステマ禁止、元スレへのリンク必須、一部の板はまとめ禁止）と著作権の扱いに従う必要があり、本クローンの範囲外。
> 特定のまとめサイトや 5ch はツールで読んでいない。スクリーンショット（`replica/screens/`）は未取得。

## Sources

| # | source | URL | notes |
| --- | --- | --- | --- |
| 1 | 弁護士ドットコム: 2ch 書き込みの著作権とまとめサイト | https://www.bengo4.com/internet/n_7019/ | 著作権の帰属、コピーと改変（抜き出し・再編集）の扱い |
| 2 | 弁護士ドットコム: 関連記事 | https://www.bengo4.com/c_23/n_28/ | まとめと転載 |
| 3 | ねとらぼ: 5ch のまとめブログ条件 | https://nlab.itmedia.co.jp/cont/articles/3233815/ | ステマ禁止、レスの捏造・改変禁止（伏せ字は可）、元スレへのリンク、違反時は DMCA・法的対応 |
| 4 | ねとらぼ: 関連 | https://nlab.itmedia.co.jp/cont/articles/3234048/ | 「転載禁止」表示の扱い |
| 5 | ねとらぼ: まとめサイトの現状 | https://nlab.itmedia.co.jp/cont/articles/3263803/ | 2ch 由来のまとめサイトの方針転換 |
| 6 | livedoor ニュース: まとめサイトは稼げるのか | https://news.livedoor.com/article/detail/8520202/ | レスのコピーで作る、PC1台、広告収入モデル |
| 7 | livedoor ニュース: 元管理人インタビュー | https://news.livedoor.com/article/detail/7788632/ | アンテナでつながりリンクを送り合う構造 |
| 8 | ピクシブ百科事典: まとめブログ | https://dic.pixiv.net/a/まとめブログ | 形式の概要 |
| 9 | ニコニコ大百科: 2ch 関連まとめサイトの一覧 | https://dic.nicovideo.jp/a/2ch%E9%96%A2%E9%80%A3%E3%81%BE%E3%81%A8%E3%82%81%E3%82%B5%E3%82%A4%E3%83%88%E3%81%AE%E4%B8%80%E8%A6%A7 | ジャンル別のサイトの多さ |
| 10 | まとめサイト用テンプレート解説 wiki | https://wikiwiki.jp/wiki2chmatom/templa3 | ブログパーツ（BlogRoll、iframe）の古い仕組み（2013年） |
| 11 | monolith 法律事務所: まとめサイトの削除 | https://monolith.law/reputation/delation-of-scraping-site-roundup-website | 削除請求・権利侵害のリスク |

## Core loop

読者側: 「タイトルに釣られて記事を開く → 色付きで読みやすく整えたレスを読む → コメント欄・関連記事・ランキングで次の記事へ（回遊）」。運営者側: 「掲示板の盛り上がったスレからレスを選ぶ → 色と大きさを付けて記事化 → 公開 → アンテナ/RSS 経由で読者が来る → 広告で収益」。売るのは後者（運営者が簡単に記事を作れる仕組み）。

## Screens

| ID | screen | route / how to reach | purpose | key components | states seen |
| --- | --- | --- | --- | --- | --- |
| **掲示板（中身の源）** | | | | | |
| S01 | 板一覧 / 掲示板トップ | `/bbs` | 板（カテゴリ）を選ぶ | 板リスト、人気スレ | — |
| S02 | スレッド一覧 | `/bbs/:board` | スレを選ぶ・立てる | スレタイ＋レス数＋勢い、新規スレ作成 | 0件、1000到達で落ちたスレ |
| S03 | スレッド | `/bbs/:board/:thread` | 読む・書く | レス（番号・名前・日時・ID・本文）、アンカー `>>n` ポップアップ、書き込みフォーム（名前・メール欄・本文） | 1000到達で書き込み不可、連投規制、NG ワード |
| **まとめる側（管理画面）** | | | | | |
| S04 | 管理ダッシュボード | `/admin` | 状況確認 | 下書き・公開数、PV、人気記事、勢いのあるスレ（まとめ候補） | — |
| S05 | まとめ記事エディタ | `/admin/articles/new?thread=` | レスを選んで記事化 | 左: スレの全レス（チェックボックス、アンカー関係の表示）、右: 記事プレビュー、レスごとに文字色・サイズ・太字、レスの並べ替え、伏せ字、タイトル・カテゴリ・タグ・サムネイル・続きを読む位置、元スレへのリンク自動挿入 | 選択0件、保存中、公開予約 |
| S06 | 記事一覧（管理） | `/admin/articles` | 管理 | 下書き / 予約 / 公開、編集、削除 | — |
| S07 | カテゴリ・タグ管理 | `/admin/categories` | 分類 | 一覧、追加 | — |
| S08 | コメント管理 | `/admin/comments` | 荒らし対応 | 一覧、削除、承認、NG ワード、IP/端末でブロック | — |
| S09 | サイト設定 | `/admin/settings` | 見た目と収益 | サイト名、ロゴ、色テーマ、広告枠のコード、相互 RSS / アンテナの登録先、SNS 自動投稿 | — |
| **読む側（公開サイト）** | | | | | |
| S10 | トップ（記事一覧） | `/` | 新着を見る | ヘッダー、記事カード（サムネイル・タイトル・カテゴリ・日時・コメント数）、サイドバー（人気ランキング、カテゴリ、相互 RSS ＝他サイトの新着）、ページング、広告枠 | 0件 |
| S11 | まとめ記事 | `/archives/:id` | 読む | タイトル、日付、カテゴリ、元スレ情報、レス（番号・名前・ID・本文、色/サイズ）、アンカーのポップアップ、画像・動画埋め込み、「続きを読む」、SNS シェア、関連記事、他サイトの新着（相互 RSS）、広告、コメント欄 | 削除済み、画像読み込み中 |
| S12 | コメント欄 | S11 下部 | 読者の反応 | コメント（番号・名前・日時・本文）、投稿フォーム、アンカー | 0件、コメント停止、NG |
| S13 | カテゴリ / タグ別一覧 | `/category/:slug` | 絞り込み | S10 と同じ | 0件 |
| S14 | ランキング | `/ranking` | 人気記事 | 日間/週間/月間 | — |
| S15 | 検索 | `/search?q=` | 記事を探す | 検索窓、結果一覧 | 結果なし |
| S16 | RSS フィード | `/rss` | アンテナ・他サイトへの配信 | RSS 2.0 / Atom（サムネイル付き） | — |
| S17 | 運営者情報 / お問い合わせ / 削除依頼 | `/about` `/contact` | 法的対応 | フォーム（削除依頼の理由・URL） | 送信完了 |
| **販売用（SaaS）** | | | | | |
| S18 | 申し込み / サイト作成 | `/signup` | 顧客がまとめサイトを作る | サイト名、サブドメイン、プラン、支払い | — |

## Flows

```
F01 掲示板で話題になったスレをまとめ記事にする（運営者のコアループ）
    S04 勢いのあるスレ -> S05 レスを選ぶ -> 色・大きさ -> タイトル・カテゴリ -> 公開
    happy path clicks: 約10 + 選んだレスの数（1レス1クリック、色付けは数クリック）
    edge: 個人情報を含むレス（伏せ字）、画像付きレス、アンカーで繋がるレスをまとめて選ぶ、長いスレ（1000レス）

F02 読者が記事を読んで次の記事へ（読者のコアループ）
    外部（アンテナ / SNS / 検索）-> S11 -> 関連記事 or 人気ランキング -> S11
    happy path clicks: 1（記事 → 次の記事）
    edge: スマホ、広告で読みにくい、画像の多い記事の表示速度

F03 読者がコメントする
    S11 -> S12 入力 -> 投稿
    happy path clicks: 2
    edge: 連投、NG ワード、荒らし

F04 掲示板にスレを立てる・書き込む（中身の源）
    S01 -> S02 -> 新規スレ -> S03 -> 書き込み
    happy path clicks: 3
    edge: 連投規制、スパム、1000到達、削除依頼

F05 荒らしコメント・レスを消す
    S08 -> 削除 / ブロック
    happy path clicks: 2

F06 削除依頼に対応する
    S17 フォーム -> 運営者に通知 -> S06 で記事を非公開
    happy path clicks: 3

F07 新しい顧客がまとめサイトを開設する（SaaS）
    S18 -> サイト名・サブドメイン -> プラン -> 支払い -> S04
    happy path clicks: 4
```

## Components

| component | variants | states | used on |
| --- | --- | --- | --- |
| レス表示 | 通常、色付き（赤/青/緑…）、大きい、太字、スレ主（1）、画像付き | アンカー先のポップアップ表示 | S03, S05, S11 |
| レスヘッダー | 番号、名前（既定「名無しさん」）、日時、ID | — | S03, S05, S11, S12 |
| アンカーリンク `>>n` | 単体、範囲 `>>1-3` | ホバーでポップアップ、スマホはタップ | S03, S11, S12 |
| 書き込みフォーム | スレ作成、レス、コメント | 送信中、規制、エラー | S02, S03, S12 |
| 記事カード | サムネイル大、リスト小 | — | S10, S13, S14, S15 |
| サイドバーブロック | ランキング、カテゴリ、相互 RSS、広告 | — | S10, S11, S13 |
| 相互 RSS ブロック | 他サイトの新着（タイトル＋サムネイル） | 読み込み中 | S10, S11 |
| 広告枠 | 記事上、記事中、記事下、サイドバー、インフィード | 空（未設定なら非表示） | 公開側の全ページ |
| 「続きを読む」 | — | — | S10, S11 |
| シェアボタン | X、LINE、はてブ、Facebook | — | S11 |
| ページング | 前へ/次へ、番号 | — | S10, S13 |
| レス選択リスト | チェックボックス付き | 選択中、アンカーで関連 | S05 |
| 色・サイズパレット | 定番の数色＋サイズ3段 | — | S05 |
| 管理テーブル | 記事、コメント | 一括操作 | S06, S08 |
| Toast | 保存済み、公開済み | — | 管理画面 |

## Inferred data model

```
Site (tenant)   id, owner_id, name, subdomain, custom_domain?, theme, logo_url, ad_slots (json),
                antenna_targets (json), plan, created_at
                evidence: SaaS として売るための前提（原典の各ブログ = 1サイト）
                confidence: guess（設計上の決定）

Board           id, site_id, slug, name, order
Thread          id, board_id, title, res_count, last_posted_at, momentum, is_archived (1000到達)
Res（書き込み） id, thread_id, number, name, mail, poster_id_hash (日替わり ID), body, image_urls[], created_at,
                ip_hash, deleted
                evidence: 掲示板の一般的な表示（番号・名前・日時・ID）
                confidence: high

Article         id, site_id, thread_id?, title, slug, category_id, tags[], thumbnail_url, status (draft|scheduled|published|hidden),
                published_at, more_after_index, source_url, views
                evidence: 記事一覧・記事ページ・「続きを読む」・元スレへのリンク（5ch 規約の必須項目）
                confidence: high

ArticleRes      article_id, res_id, position, color, size (normal|large|xlarge), bold, masked_spans (伏せ字範囲)
                evidence: レスの色付け・大きさ（まとめ記事の定番）、伏せ字は可・改変は不可（5ch 規約）
                confidence: high

Category / Tag  id, site_id, name, slug
Comment         id, article_id, number, name, body, ip_hash, created_at, status (visible|hidden|pending)
NgWord / Block  site_id, pattern / ip_hash
                evidence: コメント欄、荒らし対応
                confidence: high

AntennaLink     site_id, partner_name, rss_url, last_fetched_at; AntennaItem partner_id, title, url, thumbnail, published_at
                evidence: 相互 RSS ブロック、アンテナでリンクを送り合う構造（元管理人インタビュー）
                confidence: high

PageView        article_id, date, count（ランキング用の日次集計）
                confidence: medium

TakedownRequest id, site_id, article_id?, url, reason, contact, status, created_at
                evidence: 削除依頼フォーム（権利侵害リスク）
                confidence: medium
```

Relationships: Site 1-n Board 1-n Thread 1-n Res, Site 1-n Article, Article n-n Res（ArticleRes, 色・大きさ付き）,
Article 1-n Comment, Site 1-n AntennaLink 1-n AntennaItem

## Feature matrix

See `features.csv`. Must: 19, should: 13, could: 8, skip: 5.

## Out of scope (cannot or should not be cloned)

- 5ch（や他の掲示板・SNS）の書き込み: 権利と転載ルールの問題。本クローンは自前の掲示板の書き込みだけをまとめる
- 既存まとめサイトの記事・デザイン・サイト名・イラスト
- 既存のアンテナサイト・相互 RSS ネットワーク（他人の集客網）: 参加するには各運営者との合意が必要
- 自動まとめ（スクレイピングで他サイトのレスを自動収集・自動投稿）: 規約違反と権利侵害の温床なので作らない
- 炎上狙いの捏造・ステマ機能（レスの改変、自作自演の投稿）: 5ch 規約でも禁止、景品表示法のステマ規制にも触れる

## Size

Screens 18, flows 7, entities 13.
Hard parts:
1. 掲示板に人を集めること（機能ではないが最大の壁）と荒らし・スパム対策 — 連投規制、NG ワード、IP/端末ブロック、通報、削除依頼の運用
2. まとめエディタの使いやすさ — 1000レスから素早く選ぶ UI、アンカーで繋がったレスの一括選択、色付け、プレビュー同期
3. マルチテナント配信 — 顧客ごとのサブドメイン/独自ドメイン、テーマ、広告枠、表示速度（広告が多くても速い静的配信・キャッシュ）、RSS

（＋法的対応: 削除依頼フォームと運営者情報、発信者情報開示請求への対応手順）

Size: **M**（数週間）。1サイト（自分用）・テーマ1つ・掲示板＋エディタ＋公開側の MVP なら **S〜M**。
