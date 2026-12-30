# Recon map: Relive（GPS の行程から 3D 動画を作るアプリ）

- 対象: iOS / Android（Apple Watch でも記録可）
- 範囲: GPS で行程を記録（または他サービスから取り込み）→ 写真を自動で地点に配置 → **3D 地形の上を飛ぶ動画**を生成 → シェア
- 誰向け: 一般向けに配信（無料＋サブスク）
- 調査日: 2026-12-30
- 方法: 公式サイト（トップ、Plus、FAQ、写真ガイド、開発者ページ、規約）と App Store を手で読んだ。ユーザー本人の無料アカウントのホーム画面のスクショ1枚（本人提供）。アプリへのログインや操作はしていない。

## 規約の確認（https://www.relive.com/terms）

- 競合サービスの開発を禁じる条項はない。
- 7.4: Webサイト・アプリ・動画の中身を、スクリーンスクレイピングや URL 推測でアクセス・配布してはならない。→ 自動取得はしていない。
- 3.7: アプリからルートを抜き出して売るのは禁止。
- 規約 (b): リバースエンジニアリング禁止。→ アプリの解析はしていない。
- 7.5: フォトリアルな 3D マップは Vantor のライセンス素材で、Relive 内での個人利用に限られる。→ クローンでは使えない。地図・地形・衛星画像は自分で別の提供元と契約する。
- ユーザー本人のアカウントは、本人が画面を見てスクショを渡す形なら問題ない。スクショ（`screens/`）は本人の氏名が写っているので git には入れていない。

## Sources

| source | URL | 得られたもの |
| --- | --- | --- |
| 公式トップ | https://www.relive.com/ | Track / Create（アニメーション 3D 動画）/ Connect（フォロー）、他トラッカー連携 |
| Relive Plus | https://www.relive.com/plus | 月 $6.99 / 年 $38.99、7日無料。HD、速度調整、何度でも編集、過去のアクティビティ、音楽、優先処理、12時間超、インタラクティブ 3D ルート、写真の表示時間延長、12色テーマ、エンドクレジット削除、写真・クリップ最大100 |
| 写真ガイド | https://www.relive.com/resources/add-photos-to-route-video | 写真は撮影時刻（と位置）でルートに自動配置、無料10枚、WhatsApp や GoPro は手動配置、GPX/FIT/TCX 取り込み |
| FAQ | https://www.relive.com/resources/faq | 50以上のトラッカー連携、記録はオフライン可・生成は要通信、公開範囲（非公開・友達・公開）、リンクはアプリ不要でブラウザ視聴 |
| 開発者 | https://www.relive.com/developers | OAuth2、スコープ user:read / activity:read / activity:write（新規パートナー募集停止、参照のみ） |
| 規約 | https://www.relive.com/terms | 上記 |
| App Store（日本） | https://apps.apple.com/jp/app/id1201703657 | 機能一覧、評価4.6・1.2万件、連携先（Appleヘルスケア、Suunto、Garmin、Polar、MapMy系）、リアルな 3D マップ（一部都市）、Relive Rewind（年間まとめ）、レビュー（撮影地点のずれ、ver.6 以降の不具合、長い動画で音楽が途切れる） |
| 本人アカウントのスクショ | replica/relive/screens/01-home-own-account.png（git 管理外） | ホームの構成（下記 S02） |

## Core loop

外でアクティビティを記録（Relive アプリ or Garmin などから自動同期 or GPX 取り込み）→ 終了後に開くと、その時間帯に撮った写真が候補に出る → 選んで「動画を作る」→ 数秒〜数分でサーバーが 3D 地形の上をカメラが飛ぶ動画を生成（写真の地点で止まって見せる、最後にハイライトの数字）→ SNS やリンクでシェア → 友達がいいね・コメント。
価値の核は「編集の手間ゼロで、行程が映画のような 3D 動画になる」こと。

## Screens

| ID | screen | how | purpose | key components | states |
| --- | --- | --- | --- | --- | --- |
| S01 | オンボーディング・ログイン | 初回 | アカウント作成（Google など）、位置情報・写真・通知の許可、連携先の選択 | 許可ダイアログ、連携ボタン | 推定。許可拒否 |
| S02 | ホーム（概要） | タブ1 | 自分の記録とプロモーション | 上部タブ（概要・統計・トロフィー・友達）、プロモバナー、プロフィールカード（合計時間・アクティビティ数、Web・インポート・シェア）、「Reliveを最大限に活用しよう」、マイアクティビティ（マップを表示）、未シェアの促しカード、動画サムネイル＋ルート地図、中央の「＋」ボタン | **本人スクショで確認** |
| S03 | 記録中 | ＋ → 記録 | GPS で記録 | 種目選択、地図と現在地、時間・距離・速度、一時停止・終了、カメラ | 推定（掲載文に「主要データと現在地をリアルタイム」「記録中に写真撮影」）。GPS 弱い、バックグラウンド |
| S04 | 記録の保存 | 記録終了 | 名前・種目・公開範囲 | タイトル、種目、公開範囲 | 推定 |
| S05 | 写真・クリップの選択 | 保存後・編集から | 時間帯の写真を選ぶ | 自動候補グリッド、チェック、上限（無料10・Plus100）、手動追加 | 確定（ガイド） |
| S06 | 動画のカスタマイズ | 作成前・後 | タイトル、写真の位置修正、テーマ色、音楽（P）、速度（P） | 地図上のピン移動、テーマ選択、音楽リスト | 確定（Plus・レビュー「3D動画をカスタマイズ」） |
| S07 | 生成中 | 作成 | 待つ | 進捗、優先処理（P） | 推定。失敗・時間がかかる |
| S08 | 動画プレーヤー／アクティビティ詳細 | 生成後 | 見る・シェア | 3D 動画、統計（距離・時間・獲得標高・最高速度）、写真、いいね・コメント、シェア | 確定 |
| S09 | インタラクティブ 3D ルート（P） | 詳細から | 自分で 3D を動かして見る | 3D ビュー、ドラッグ | 確定（Plus） |
| S10 | シェア | 詳細・ホーム | 外部へ | 動画保存、Instagram・TikTok・Facebook、リンクコピー | 確定 |
| S11 | Web の動画ページ | 共有リンク | アプリなしで視聴 | 動画、ルート、アプリへの誘導 | 確定（FAQ） |
| S12 | インポート・連携設定 | ホーム「インポート」・設定 | 他サービスを連携、GPX/FIT/TCX 取り込み | 連携先一覧、ファイル選択、過去分の取り込み | 確定 |
| S13 | マップ表示 | マイアクティビティ「マップを表示」 | 全アクティビティを地図で | 地図、ルートの重ね表示 | スクショで入口を確認 |
| S14 | 統計 | 上部タブ2 | 期間ごとの集計 | 合計距離・時間、グラフ | 推定（アイコン） |
| S15 | トロフィー・チャレンジ | 上部タブ3 | 継続の動機 | バッジ、チャレンジ、未読ドット | 推定（アイコン） |
| S16 | 友達・フィード | 上部タブ4 | フォローと他人の動画 | フォロー、フィード、検索 | 推定（アイコン、公式「Connect」） |
| S17 | 年間まとめ（Rewind） | イベント | 1年をまとめた動画 | 年間統計、まとめ動画 | 確定（App Store イベント） |
| S18 | Plus 購入 | バナー・ロック機能 | サブスク | 月額・年額、7日無料、復元 | 確定 |
| S19 | 設定 | 右上の歯車 | 公開範囲の初期値、単位、連携、アカウント削除 | トグル | 確定（FAQ に公開範囲） |

（P）= Plus

## Flows

```
F01 記録して 3D 動画を作る（中心）
    S02 ＋ → S03 記録 → 終了 → S04 保存 → S05 写真を選ぶ → 作成 → S07 → S08
    happy path: 記録終了から動画まで 4タップ
    edge: GPS の飛び・トンネルでの欠け、記録中のバッテリー、アプリが落ちる、オフラインで終了（生成は後で）、写真の時刻ずれ

F02 他のアプリ・時計の記録から作る
    （初回）S12 連携 → 以降は自動同期 → 通知「動画ができました」→ S08
    happy path: 連携後は 0〜1タップ
    edge: 連携切れ、重複取り込み、過去分の大量取り込み（Plus）

F03 GPX ファイルから作る
    S02 インポート → ファイル選択 → S05 → 作成

F04 写真の位置を直す・作り直す
    S08 → S06 ピンを動かす／テーマ／音楽 → 再生成
    edge: 位置修正が反映されない（レビューの不具合報告）、無料版の編集回数制限

F05 シェアする
    S08 or S02 の促しカード → S10 → Instagram など or リンク → 相手は S11 でブラウザ視聴
    happy path: 2タップ

F06 友達と見せ合う
    S16 フォロー → フィードで動画 → いいね・コメント
```

## Components

| name | variants / states | screens |
| --- | --- | --- |
| 上部タブ | 概要・統計・トロフィー・友達、未読ドット | S02 S14 S15 S16 |
| 中央の＋ボタン（FAB） | 記録・インポート | S02 |
| プロモバナー | 新機能・Plus 誘導、閉じる | S02 |
| プロフィールカード | 合計時間・回数、3つのリンク | S02 |
| アクティビティカード | 動画サムネイル＋ルート地図の2分割、日時、メニュー（…）、未シェア促し | S02 S16 |
| 3D 動画プレーヤー | 再生・一時停止、速度（P）、HD（P） | S08 S11 |
| 地図＋ルート線 | 2D 地図、現在地、ピン | S03 S06 S13 |
| 統計タイル | 距離・時間・標高・速度 | S03 S08 S14 |
| 写真グリッド | 自動候補・選択済み・上限 | S05 |
| テーマ色チップ | 12色（P） | S06 |
| 音楽リスト | 試聴・選択（P） | S06 |
| 公開範囲セレクタ | 非公開・友達・公開 | S04 S19 |
| シェアシート | 保存・各 SNS・リンク | S10 |
| ペイウォール | ロック、比較、7日無料 | S18 ほか |
| 空状態 | アクティビティ0件、連携なし、友達0人 | S02 S13 S16 |

## Inferred data model

```
User          id, name, avatar, auth_provider (google|apple|email), default_visibility, units   confidence: high
Activity      id, user_id, type (ride|run|hike|walk|ski|… 100+), name, started_at, ended_at,
              distance_m, duration_s, elevation_gain_m, max_speed, visibility (private|friends|public),
              source (relive|garmin|apple_health|suunto|polar|gpx…), source_external_id
              evidence: FAQ、App Store、開発者 API（activity:read/write）   confidence: high
TrackPoint    activity_id, t, lat, lon, ele, speed (hr などは任意)   evidence: GPX/FIT/TCX   confidence: high
Media         id, activity_id, kind (photo|clip), taken_at, lat, lon (nullable), placed_at_index, manual (bool), display_seconds
              evidence: 写真ガイド（時刻で自動配置、位置なしは手動）   confidence: high
Video         id, activity_id, status (queued|rendering|done|failed), quality (sd|hd), theme, music_track_id,
              speed, end_credits (bool), url, rendered_at, priority (bool)
              evidence: Plus 機能一覧、生成の待ち時間   confidence: high
MusicTrack    id, title, duration   evidence: 100曲以上   confidence: medium（ライセンス曲）
Connection    user_id, provider, tokens, last_synced_at, status   evidence: 連携先一覧   confidence: high
Follow        follower_id, followee_id    Like / Comment   evidence: Connect、フィード   confidence: medium
Trophy / Challenge   user_id, kind, achieved_at   evidence: トロフィータブ   confidence: low
Subscription  user_id, platform, product (monthly|yearly), trial_ends_at, status   evidence: Plus   confidence: high
YearReview    user_id, year, stats(json), video_id   evidence: Rewind   confidence: medium
```


## 差別化の設計方針: Relive より軽く（電池も位置情報も）

Relive は「スタートを押して記録する」が前提。クローンは**記録しなくても後から作れる**ことを主役にする。

- **初期設定では位置情報を使わない**。必要な許可は写真だけ。行程は写真の撮影時刻と位置（EXIF）から復元する。
- **日付を選ぶだけで作れる**：その日の写真を時刻順に並べて骨格にし、Google マップ タイムラインの書き出しファイル（Android は設定 → 位置情報 → 位置情報サービス → タイムライン → エクスポート）や GPX があれば重ねて精度を上げる。
- **粗い点は道路・線路・航路に沿わせて補正**（マップマッチング）。移動手段を推定し、電車・車・飛行機の区間は演出を変える。旅行と相性がよい。
- **記録したい人には軽い記録**：任意で「大きく動いた時と滞在だけ記録」するモード、記録中も止まっている間は頻度を下げる。常時の位置許可は求めない。
- **重い処理は端末でやらない**：3D 動画の描画はサーバーか Web。写真の位置の解析は端末内で行い、送るのは間引いたルートだけ。
- これに合わせて、GPS 記録の系統は must から should / could に下げ、「後から作る」系統を must にした（features.csv の area=light）。

## Out of scope / cannot be cloned

- Relive のブランド名・ロゴ・見た目・動画の演出テンプレート。
- Vantor のフォトリアル 3D マップ（ライセンス素材）。
- Relive の音楽ライブラリ（ライセンス曲）。
- 2,400万人のユーザーとフィード、各トラッカーとの提携（Garmin などの連携は自分で各社の開発者プログラムに申請する）。
- Relive の公開 API（新規パートナー募集停止、そもそも自分のデータ源ではない）。

## 注意（技術・法律）

- **3D 地図・地形データのライセンス**: 標高データ（地形）と衛星・航空写真のタイル、レンダリングエンジンが必要。候補は Mapbox / MapTiler / Cesium ion / Google Photorealistic 3D Tiles など。どれも商用条件と**動画として書き出して SNS に配る使い方**が許されるかを必ず確認する（タイルの録画・配布を禁じる地図サービスが多い）。地図のクレジット表示も必須。
- **動画の書き出し**: サーバー側でヘッドレスに 3D を描画して mp4 にするか、端末側で描画して録画するか。サーバーなら GPU コストと待ち時間、端末なら機種差と電池。最初は Web 上のインタラクティブ 3D（S09 相当）＋端末での画面録画が最も安い。
- **位置情報と健康データ**: 自宅の位置がルートからばれる。開始・終了地点をぼかす「プライバシーゾーン」を最初から入れる（元アプリの有無は未確認だが、同種アプリでは定番）。App Store の申告も正確に。
- **連携**: Garmin・Apple ヘルスケア・Google ヘルスコネクトなどは各社の審査と規約がある。最初は GPX 取り込み＋自前記録で始めるのが現実的。
- **音楽**: 動画に入れる曲は SNS 配布まで許諾されたロイヤリティフリー音源に限る。

## Size

- 画面 19、フロー 6、エンティティ 12前後。機能: must 29 / should 15 / could 11 / skip 5
- 難しいところ:
  1. **3D 地形の上を飛ぶ動画の生成**: 地形・衛星タイル＋ルート線＋カメラワーク（ルートに沿った滑らかな追従、写真地点での停止と写真の演出、最後の統計）を描画し、mp4 に書き出す処理。GPU コスト、待ち時間、地図ライセンス。
  2. **後から行程を復元する精度**: 写真の時刻と位置、タイムラインの粗い点から、道路・線路に沿った自然なルートを作るマップマッチングと移動手段の推定（タイムゾーン、位置なし写真、時刻ずれ）。GPS 記録は任意機能に下げたので、電池と常時位置情報の重さはなくなる。
  3. **写真の自動配置と取り込み**: 端末の写真ライブラリから時刻で候補を出し、ルート上の位置に合わせる（タイムゾーン、時刻ずれ、位置なし写真の手動配置）、GPX/FIT/TCX の解析、外部トラッカー連携。
- サイズ: **L**（3か月）。連携・SNS フィード・トロフィー・年間まとめを外し、GPX 取り込み＋自前記録＋写真配置＋3D 動画＋シェアに絞れば、それでも **M〜L**。3D 動画の書き出しが一番重いので、ここを先に試作で確かめる。
