# S2J Package Dashboard - スクリーン仕様

## 概要 `{@screen_spec:s-h001}`

本ドキュメントは、S2J Package Dashboard の初期設計における、スクリーン・アーキテクチャーを定義します。

実装結果、iOS/iPadOS/Android のプラットフォーム UX、Kotlin Multiplatform (KMP) アーキテクチャー、および関連仕様の変更に応じて、更新します。

## 目的 `{@screen_spec:s-h002}`

本ドキュメントでは、各スクリーンの責務、表示内容、状態、レイアウト、レスポンシブ挙動およびアクセシビリティ要件を定義します。

目的は、iPhone/iPad/Android において同一のアプリケーションのセマンティクスを維持しながら、各プラットフォームおよびウィンドウサイズに適したスクリーンを提供することです。

## 非目的 `{@screen_spec:s-h003}`

本仕様では、下記を必須としません。

* iOS/Android で完全に同一のスクリーン・レイアウト
* スクリーン UI の Kotlin Multiplatform (KMP) 化
* Compose Multiplatform (CMP) によるスクリーン共有
* スクリーンからの API 直接アクセス
* スクリーンからのストレージ直接アクセス
* スクリーンからのクレデンシャル (資格情報) 直接アクセス
* 全スクリーンの3ペイン化
* ディープリンクを、初期バージョンの最優先とすること。実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-27を正本とします

## 責務 `{@screen_spec:s-h004}`

画面の責務・構成・画面固有の表示を正本とします。

## 非責務 `{@screen_spec:s-h005}`

ロード/エラー/空/アクセシビリティ等の横断ルールは [`ui.md`](./ui.md)、Viewport は [`ui-viewport.md`](./ui-viewport.md)、ナビゲーションは [`navigation_spec.md`](./navigation_spec.md)、操作経路は [`ux_flows_spec.md`](./ux_flows_spec.md)、目的は [`use_cases.md`](./use_cases.md)、指標の意味は [`statistics_spec.md`](./statistics_spec.md)、認証状態は [`authentication_spec.md`](./authentication_spec.md)、プライバシー方針は [`security_spec.md`](./security_spec.md)、状態の分類・復元は [`application_state.md`](./application_state.md)、層とネイティブ UI は [`architecture.md`](./architecture.md)、Kotlin Multiplatform (KMP) の HOW は [`kmp_spec.md`](./kmp_spec.md)、コンポーネント境界は [`component_spec.md`](./component_spec.md)、ビジュアル Token は [`design_spec.md`](./design_spec.md)、検証の種類は [`testing_spec.md`](./testing_spec.md)、ファイル名簿は [`specs.md`](./specs.md) を正本とします。

## シナリオ分担 `{@screen_spec:s-h006}`

| 問い | 正本 |
| --- | --- |
| 誰が何を達成するか | [`use_cases.md`](./use_cases.md) |
| どの状態をどの順で通るか | [`ux_flows_spec.md`](./ux_flows_spec.md) |
| その画面は何を出すか | 本仕様 |
| 行き先と戻り方 | [`navigation_spec.md`](./navigation_spec.md) |

## スクリーンの定義 `{@screen_spec:s-h007}`

スクリーンとは、「ナビゲーション上の、一つの独立したアプリケーション・コンテキスト」と定義します。スクリーンは、必ずしも1つの UI ビューと1対1で対応するとは限りません。

## スクリーン/ビュー/コンポーネント `{@screen_spec:s-h008}`

スクリーンはプラットフォーム・ビューを持ち、ビューは UI コンポーネントを合成します。たとえば、パッケージ詳細スクリーンは PackageDetailView を持ち、Header、RepositoryInfo、MetricSummary、StatisticsChart、SecurityAdvisory、PackageActions に分解します。コンポーネント境界は [`component_spec.md`](./component_spec.md) を正本とします。
本仕様は、「スクリーンが何を示すか」だけを定めます。

## スクリーンの責務 `{@screen_spec:s-h009}`

スクリーンは、下記を定義します。

* ユーザー・コンテキスト
* 画面状態
* レイアウト
* ナビゲーション・コンテキスト
* コンポーネント・コンポジション

## スクリーンの非責務 `{@screen_spec:s-h010}`

スクリーン自身は、下記を直接実装しません。

* Packagist API 通信
* GitHub API 通信
* クレデンシャル (資格情報) ストレージ
* キャッシュ・ストレージ
* スナップショット・ストレージ
* ドメイン・ルール

## スクリーン・アーキテクチャー `{@screen_spec:s-h011}`

層の依存方向は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「スクリーンが ViewModel/プレゼンテーション経由でユースケースを呼び、プロバイダに直接依存しない」ことのみを定めます。

## 初期スクリーン `{@screen_spec:s-h012}`

起動時のルート遷移先は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「そのスクリーンがダッシュボードの表示内容を持つ」ことのみを定めます。

## スクリーン一覧 `{@screen_spec:s-h013}`

初期バージョンでは、下記のスクリーンを定義します。

* ダッシュボード
* パッケージリスト
* パッケージ詳細
* 統計

設定画面のうち Packagist のクレデンシャル (資格情報) 節と、そこに進むナビゲーションの実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。設定画面の残りの実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。About は設定画面から開き、表示できることの確認も UC-31を正本とします。表示内容は UC-32を正本とします。初期バージョンの最優先ではありません。

## スクリーンのヒエラルキー `{@screen_spec:s-h014}`

概念:

```text
S2J Package Dashboard
│
├── ダッシュボード
│
├── パッケージ
│   ├── 管理対象のパッケージ
│   ├── お気に入りのパッケージ
│   └── パッケージ詳細
│       └── 統計
│
└── 設定
    └── About
```

## 「ダッシュボード」スクリーン `{@screen_spec:s-h015}`

ダッシュボードは、アプリケーションのプライマリ・スクリーンとします。

## ダッシュボードの目的 `{@screen_spec:s-h016}`

ダッシュボードは、ユーザーが管理するパッケージおよびお気に入りのパッケージの状態を、一目で把握するためのスクリーンとします。

## 「ダッシュボード」コンテンツ `{@screen_spec:s-h017}`

ダッシュボードでは、下記を表示可能とします。

* 管理対象のパッケージ
* お気に入りのパッケージ
* 統計の概要
* 最新のアップデート
* スナップショットのステータス

## ダッシュボードの優先順位 `{@screen_spec:s-h018}`

ダッシュボードの情報の優先順位は、下記の通りです。

1. 管理対象のパッケージ
2. お気に入りのパッケージ
3. 重要統計
4. 最近の変更
5. 二次的な情報

管理対象は、タップや選択の対象とします。取得の実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-02を正本とします。認証の設定は UC-16を正本とします。

パッケージ詳細の提示順は [「パッケージ詳細」コンテンツ](#パッケージ詳細コンテンツ) / [パッケージ見出し](#パッケージ見出し) を正本とします。
ビジュアル上のタイポグラフィ対応は、[`design_spec.md`](./design_spec.md) とします。

## ダッシュボードのレイアウト `{@screen_spec:s-h019}`

コンパクト幅では、ダッシュボードの下に管理対象とお気に入りを縦に並べます。

## ダッシュボードのレギュラー・レイアウト `{@screen_spec:s-h020}`

レギュラー幅では、管理対象、お気に入り、統計概要を並列で表示可能とします。2/3ペインの分割は [`navigation_spec.md`](./navigation_spec.md)、到達性は [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「画面が、どの情報グループを見せるか」だけを定めます。

## ダッシュボードの「空」状態 `{@screen_spec:s-h021}`

管理対象のパッケージが存在しない場合、「空」状態を表示します。

## ダッシュボードのエラー状態 `{@screen_spec:s-h022}`

ダッシュボードのデータ取得に失敗した場合、エラー状態を表示します。

既存キャッシュが利用可能な場合は、キャッシュ・データを表示可能とします。

## ダッシュボードのリフレッシュ `{@screen_spec:s-h023}`

ダッシュボードは、「引っ張って更新」等のネイティブ・リフレッシュ・インタラクションを利用可能とします。ジェスチャと既存データの維持は、[`ui.md`](./ui.md) を正本とします。

## ダッシュボードのロード `{@screen_spec:s-h024}`

初回ロード時には、必要に応じて、スケルトン/進捗インジケータを表示します。

## 「パッケージリスト」スクリーン `{@screen_spec:s-h025}`

「パッケージリスト」スクリーンは、複数パッケージを一覧表示します。

## パッケージリストのカテゴリー `{@screen_spec:s-h026}`

パッケージリストには、下記のカテゴリーを持たせます。

* 管理対象
* お気に入り

## 管理対象のパッケージ `{@screen_spec:s-h027}`

管理対象/お気に入りの意味は、[`domain_rules.md`](./domain_rules.md) を正本とします。管理対象の取得の実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-02を正本とします。認証の設定は UC-16を正本とします。管理対象は、タップや選択の対象とします。お気に入りの追加は認証を要求しません。実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-06を正本とします。初期バージョンの最優先ではありません。
本仕様は、「パッケージリスト上の表示カテゴリー」だけを定めます。

## お気に入りのパッケージ `{@screen_spec:s-h028}`

お気に入りのリスト表示も、意味は [`domain_rules.md`](./domain_rules.md) を正本とします。

## パッケージリストの行 `{@screen_spec:s-h029}`

パッケージの行には、必要に応じて、下記を表示します。

* パッケージ名
* 説明
* 現在のバージョン
* ダウンロード数
* お気に入り状態

## パッケージリストの並べ替え `{@screen_spec:s-h030}`

パッケージリストのソート条件は、UI 仕様およびドメイン・ルールに従います。

## パッケージリストのフィルター `{@screen_spec:s-h031}`

パッケージリストは、必要に応じて、フィルターを提供します。

## パッケージリストの検索 `{@screen_spec:s-h032}`

パッケージ検索の実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-04を正本とします。
本仕様は、「検索を提供できる画面構造にする」ことのみを定めます。

## パッケージリストの `空` `{@screen_spec:s-h033}`

該当パッケージが存在しない場合、「空」として扱います。

## パッケージリストのエラー `{@screen_spec:s-h034}`

取得エラーと空の区別は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「パッケージリストが、その区別を表示する」ことのみを定めます。

## 「パッケージ詳細」スクリーン `{@screen_spec:s-h035}`

パッケージ詳細は、1つのパッケージについて詳細情報を表示します。

## 「パッケージ詳細」コンテンツ `{@screen_spec:s-h036}`

* README
* パッケージ・メタデータ
* 依存関係
* リポジトリ
* 現在のバージョン
* ダウンロード数
* 統計
* セキュリティ告知
* お気に入りの状態
* 管理対象の状態

## README `{@screen_spec:s-readme}`

本文の取得元は [`api-github.md` リポジトリ README](./api-github.md#リポジトリ-readme) を正本とします。
本仕様は、「パッケージ詳細のコンテンツに、README を含める」ことのみを定めます。

## 依存関係 `{@screen_spec:s-h038}`

見せ方は [`design_spec.md` 依存関係の設計](./design_spec.md#依存関係の設計) を正本とします。
本仕様は、「パッケージ詳細のコンテンツに、依存関係を含める」ことのみを定めます。

## セキュリティ告知 `{@screen_spec:s-h039}`

初期バージョンでは、パッケージ詳細にセキュリティ告知を出します。有無と件数の見せ方は [`api-packagist.md` セキュリティ告知のユースケース](./api-packagist.md#セキュリティ告知のユースケース) を正本とします。
本仕様は、「パッケージ詳細のコンテンツに、セキュリティ告知を含める」ことのみを定めます。

## パッケージ見出し `{@screen_spec:s-h040}`

パッケージ見出しには、下記を表示します。

* パッケージ名
* 説明
* 現在のバージョン

## リポジトリ情報 `{@screen_spec:s-h041}`

リポジトリ情報には、下記を表示可能とします。

* GitHub リポジトリ
* オーナー
* リポジトリ名
* デフォルト・ブランチ

## パッケージ・アクション `{@screen_spec:s-h042}`

パッケージ詳細では、必要に応じて、下記を提供します。外部 URL の開き方とリフレッシュの見え方は [`ui.md`](./ui.md) を正本とします。

* お気に入り
* お気に入り解除
* Open Packagist
* Open GitHub
* リフレッシュ

## パッケージ詳細のロード `{@screen_spec:s-h043}`

パッケージ詳細は、ナビゲーション後にデータを遅延ロード可能とします。

## パッケージ詳細のキャッシュ `{@screen_spec:s-h044}`

キャッシュ・データが存在する場合、リモートデータ取得前に表示可能とします。鮮度/Stale の判定は [`cache_spec.md`](./cache_spec.md)、Stale の見え方は [`ui.md`](./ui.md) を正本とします。

## パッケージ詳細のエラー `{@screen_spec:s-h045}`

GitHub を特定できないとき、および Packagist も取得できないときの表示順は [`api-github.md` リポジトリ解決失敗](./api-github.md#リポジトリ解決失敗) を正本とします。空とエラーの区別は [`ui.md`](./ui.md) を正本とします。
本仕様は、「失敗時に、原因を短く示し、取れたデータまたは最後のキャッシュを残す」ことのみを定めます。

データ取得に失敗した場合、下記を提供可能とします。

* エラー
* リトライ

## パッケージ詳細のオフライン `{@screen_spec:s-h046}`

オフライン時でも、キャッシュ・データが利用可能であれば、パッケージ詳細を表示可能とします。

## 「統計」スクリーン `{@screen_spec:s-h047}`

「統計」スクリーンは、パッケージの統計情報を時系列で可視化します。キー指標の意味は [`statistics_spec.md`](./statistics_spec.md) を正本とします。

## 統計の範囲 `{@screen_spec:s-h048}`

統計は、選択されたパッケージを対象とします。

## 「統計」コンテンツ `{@screen_spec:s-h049}`

表示する指標の意味と対象は、[`statistics_spec.md`](./statistics_spec.md) を正本とします。
本節は、「概要、チャート、期間など画面上の置き場所」だけを定義します。

## 統計の概要 `{@screen_spec:s-h050}`

主要指標は、概要カードとして表示可能とします。

## 統計のチャート `{@screen_spec:s-h051}`

履歴データは、チャート・コンポーネントで可視化します。

チャートは、タッチ/ポインタで操作可能とします。データポイント選択時は、日付、値、出典を表示します。ジェスチャは、タップ / ドラッグ / ピンチ / スクロールを必要な場合に限定します。水平スクロールが必要な場合の到達可能性は [`ui-viewport.md`](./ui-viewport.md) に従います。

## 統計の期間 `{@screen_spec:s-h052}`

統計では、必要に応じて、期間を選択可能とします。期間にデータがない場合の扱いは、[`statistics_spec.md`](./statistics_spec.md) を正本とします。

例:

* `7 Days`
* `30 Days`
* `90 Days`
* `1 Year`
* All

## 統計データの可用性 `{@screen_spec:s-h053}`

指標ごとに取得可能な期間が異なる場合、その違いを考慮します。

## 統計の欠落データ `{@screen_spec:s-h054}`

欠測を0にしないことは [`domain_rules.md`](./domain_rules.md)、チャート上のギャップは [`statistics_spec.md`](./statistics_spec.md) を正本とします。
本仕様は、「統計画面が欠測期間を隠して連続値に見せない」ことのみを定めます。

## 統計の部分データ `{@screen_spec:s-h055}`

一部指標のみ取得できた場合、取得できた指標を表示可能とします。部分失敗の見え方は、[`ui.md`](./ui.md) を正本とします。

## 統計のスナップショット `{@screen_spec:s-h056}`

長期統計は、スナップショット・データを利用します。

## 統計のリフレッシュ `{@screen_spec:s-h057}`

統計のリフレッシュでは、既存チャートを、可能な限り、維持します。既存データの維持は、[`ui.md`](./ui.md) を正本とします。

## 統計のロード `{@screen_spec:s-h058}`

チャート表示中のロードは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「統計画面が、意味のない空白だけにならない」ことのみを定めます。

## 統計のエラー `{@screen_spec:s-h059}`

リトライ可能なエラー UI は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「統計取得エラーを、画面固有のリトライ状態として出す」ことのみを定めます。

## 「設定」スクリーン `{@screen_spec:s-h060}`

Packagist のクレデンシャル (資格情報) 節と、そこに進むナビゲーションの実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。設定画面の残りの実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。初期バージョンの最優先ではありません。
設定は、アプリケーションおよびデータソースに関する設定を管理します。

## 「設定」コンテンツ `{@screen_spec:s-h061}`

Packagist アカウントと認証は、[`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。リフレッシュ方針、ストレージ、プライバシーは、UC-31の候補です。About は設定画面から開き、表示できることの確認は UC-31、表示内容は UC-32を正本とします。

* Packagist アカウント
* 認証
* リフレッシュ方針
* ストレージ
* プライバシー
* About

## クレデンシャル (資格情報) 設定 `{@screen_spec:s-h062}`

Secret を常時表示しないこと、および UI に出してよい状態は [`authentication_spec.md`](./authentication_spec.md) を正本とします。
マスクと漏洩面は [`security_spec.md`](./security_spec.md) を正本とします。
本仕様は、「クレデンシャル (資格情報) 設定セクションを設定に置く」ことのみを定めます。Packagist の節は `SAFE` Token を扱い、実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。パスワードと `MAIN` Token は使いません。更新と削除の時期は UC-18と UC-19を正本とします。

## 認証状態 `{@screen_spec:s-h063}`

UI に出してよい状態は [`authentication_spec.md`](./authentication_spec.md) を正本とします。
本仕様は、「設定で、サービス単位の認証状態、アカウント名、機能を見せる」ことのみを定めます。

## ストレージ設定 `{@screen_spec:s-h064}`

ローカル・ストレージの状態を、必要に応じて、確認可能とします。キャッシュ・クリアおよびローカルデータ削除の確認 UI は、[`ui.md`](./ui.md) の破壊的なアクション方針と、[`cache_spec.md`](./cache_spec.md) / [`storage_spec.md`](./storage_spec.md) に従います。

## プライバシー設定 `{@screen_spec:s-h065}`

プライバシー関連設定は、[`security_spec.md`](./security_spec.md) に従います。

## 「About」スクリーン `{@screen_spec:s-about}`

About は、設定画面から開きます。表示できることの確認は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。表示内容は UC-32を正本とします。初期バージョンの最優先ではありません。
About スクリーンでは、アプリケーション情報を表示します。

## About コンポーネント `{@screen_spec:s-about-2}`

既存 [S2J About Window](https://github.com/stein2nd/s2j-about-window) のコンポーネント境界は [`component_spec.md`](./component_spec.md) を正本とします。
本仕様は、「About スクリーンでそれを利用する」ことのみを定めます。

## 「About」コンテンツ `{@screen_spec:s-about-3}`

下記を表示可能とします。

* アプリケーション名
* バージョン
* ビルド
* 著作権
* ライセンス
* オープンソース

## 画面状態 `{@screen_spec:s-h069}`

状態の分類は [`application_state.md`](./application_state.md)、見え方は [`ui.md`](./ui.md)、遷移は [`state_machine.md`](./state_machine.md) を正本とします。
本仕様は、「各スクリーンがそれらの状態を持つ」ことのみを定めます。

## Stale 状態 `{@screen_spec:s-stale}`

Stale の分類は [`application_state.md`](./application_state.md)、判定は [`cache_spec.md`](./cache_spec.md)、見え方は [`ui.md`](./ui.md) を正本とします。
本仕様は、「各スクリーンがキャッシュ表示時に、Stale を表現できる」ことのみを定めます。

## 画面状態の所有権 `{@screen_spec:s-h071}`

状態の分類と、信頼できる唯一の情報源 (SSoT) は [`application_state.md`](./application_state.md) を正本とします。
本仕様は、「画面状態を ViewModel/プレゼンテーション層が管理する」ことのみを定めます。

## ローカルの UI 状態 `{@screen_spec:s-ui}`

UI のローカル状態の分類は、[`application_state.md`](./application_state.md) を正本とします。
本仕様は、「スクロール位置等を UI コンポーネントが管理してよい」ことのみを定めます。

## 画面状態の永続化 `{@screen_spec:s-h073}`

永続化の境界は、[`application_state.md`](./application_state.md) を正本とします。
本仕様は、「画面が、永続化ストレージに直接保存しない」ことのみを定めます。

## ナビゲーション状態 `{@screen_spec:s-h074}`

ナビゲーション状態は、[`navigation_spec.md`](./navigation_spec.md) に従います。

## スクリーン ID `{@screen_spec:s-id}`

スクリーンは、ナビゲーション遷移先によって識別可能とします。

## スクリーンの経路 `{@screen_spec:s-h076}`

スクリーンの経路には、必要最小限の識別子のみを渡します。

## パッケージ詳細の経路 `{@screen_spec:s-h077}`

`PackageDetail(packageIdentifier)` を基本とします。

## 統計の経路 `{@screen_spec:s-h078}`

`Statistics(packageIdentifier)` を基本とします。

## スクリーンのデータ・ロード `{@screen_spec:s-h079}`

スクリーンは、経路パラメータからデータを取得します。

## 大きな経路ペイロード、なし `{@screen_spec:s-h080}`

経路に大量のパッケージ・データや統計データを埋め込みません。

## スクリーン・コンポジション `{@screen_spec:s-h081}`

スクリーンは、[`component_spec.md`](./component_spec.md) で定義されたコンポーネントを組み合わせて構築します。

## スクリーン/コンポーネント境界 `{@screen_spec:s-h082}`

下記を基本とします。

```text
スクリーン
├── セクション
│   └── 機能コンポーネント
└── 機能コンポーネント
```

## スクリーン固有コンポーネント `{@screen_spec:s-h083}`

特定スクリーンでしか利用しないコンポーネントを、無理にグローバル・コンポーネントに昇格させません。

## 共有コンポーネント `{@screen_spec:s-h084}`

複数スクリーンで意味的に再利用するコンポーネントは、共有コンポーネントとして扱います。

## スクリーン・レイアウト `{@screen_spec:s-h085}`

スクリーン・レイアウトは、下記を考慮します。

* ウィンドウサイズ
* 画面の向き
* セーフエリア
* ダイナミック・タイプ
* アクセシビリティ
* キーボード
* ポインタ (カーソル)

## コンパクト・レイアウト `{@screen_spec:s-h086}`

サイズクラスは [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「コンパクトな幅で、情報を縦方向に置く」ことのみを定めます。

## レギュラー・レイアウト `{@screen_spec:s-h087}`

サイズクラスは [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「レギュラー幅で複数セクションを並列し得る」ことのみを定めます。

## ラージ・レイアウト `{@screen_spec:s-h088}`

大きなウィンドウでは、単純な余白拡大ではなく、情報グルーピングを改善します。

## iPhone レイアウト `{@screen_spec:s-iphone}`

[コンパクト・レイアウト](#コンパクトレイアウト) および [`ui-viewport.md`](./ui-viewport.md) を正本とします。

## iPhone (横置き) `{@screen_spec:s-iphone-2}`

横置き時の到達可能性は [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「iPhone 横置きでも、シングル・カラムの情報階層を維持する」ことのみを定めます。

## iPad レイアウト `{@screen_spec:s-ipad}`

2ペイン/3ペインのナビゲーションは [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「広い Viewport で複数の情報領域を、同時に出せる」だけを定めます。

## iPad (2ペイン) `{@screen_spec:s-ipad-2}`

2ペインのナビゲーションは [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「広い Viewport でソースリストとコンテンツ (パッケージ詳細) を同時に出せる」ことのみを定めます。

## iPad (3ペイン) `{@screen_spec:s-ipad-3}`

3ペインのナビゲーションは [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「ソースリスト、パッケージリスト、パッケージ詳細を同時に出せる」ことのみを定めます。

## iPad (コンパクト・コラプス) `{@screen_spec:s-ipad-4}`

iPad のウィンドウが狭くなった場合、複数ペインを縦積みに折りたたみ可能とします。

SwiftUI の `NavigationSplitView` も、iPhone 等のコンパクトサイズでは、カラムを縦積みに折りたたみます。

(参考: [NavigationSplitView | Apple Developer Documentation](https://developer.apple.com/documentation/swiftui/navigationsplitview?changes=_9))

## Android レイアウト `{@screen_spec:s-android}`

Android では、ウィンドウサイズに応じて、スクリーン・レイアウトをアダプティブに変更します。

## Android (幅狭) `{@screen_spec:s-android-2}`

コンパクトな幅では、シングル・カラム/ナビゲーション・バーを基本候補とします。

## Android (幅広) `{@screen_spec:s-android-3}`

大きな幅では、ナビゲーション・レール、ドロワー、「リスト・詳細」等を利用可能とします。

## Android アダプティブ・ナビゲーション `{@screen_spec:s-android-4}`

Android では、ウィンドウサイズ・クラスに応じて、ナビゲーション UI を変更可能とします。

2026年時点の Android 公式アダプティブ UI でも、ウィンドウサイズに応じた、ナビゲーション変更と「リスト・詳細」等の正規レイアウトが推奨されています。

(参考: [Build adaptive apps | Jetpack Compose | Android Developers](https://developer.android.com/develop/ui/compose/build-adaptive-apps?hl=en))

## Android `NavigationSuite` `{@screen_spec:s-android-navigationsuite}`

Android では、必要に応じて、`Material 3` アダプティブの `NavigationSuiteScaffold` を利用可能とします。

## スクリーン・ナビゲーション `{@screen_spec:s-h100}`

スクリーン間ナビゲーションは、[`navigation_spec.md`](./navigation_spec.md) に従います。

## スクリーンのエントリー・ポイント `{@screen_spec:s-h101}`

各スクリーンには、明確なエントリー・ポイントを定義します。

## スクリーン Exit `{@screen_spec:s-exit}`

Back ナビゲーションによって、ユーザーが直前のコンテキストに戻れることを保証します。

## スクリーンの復元 `{@screen_spec:s-h103}`

向き変更やウィンドウ・リサイズによって、現在のスクリーンを不必要にリセットしません。

アプリケーション再起動時には、必要に応じて、スクリーン・コンテキストを復元します。

## 無効な画面状態 `{@screen_spec:s-h104}`

復元できない画面状態は、安全なスクリーンにフォールバックします。

## スクリーン更新 `{@screen_spec:s-h105}`

スクリーン更新では、スクリーン・コンテキストを維持します。

## スクリーン更新の例 `{@screen_spec:s-h106}`

リフレッシュ後も同じスクリーン・コンテキスト (例: パッケージ詳細) を維持します。リフレッシュの結果として、ダッシュボードに戻しません。

## スクリーン・エラー境界 `{@screen_spec:s-h107}`

スクリーン内のデータ取得エラーが、アプリケーション全体を停止させません。

## スクリーン・エラー UI `{@screen_spec:s-ui-2}`

エラー UI は、下記を提供可能とします。

* メッセージ
* リトライ
* 付加情報

## 「空」のスクリーン `{@screen_spec:s-h109}`

「空」状態は、ユーザーが次に取るべきアクションを、可能な範囲で、提示します。

## 空の管理対象 `{@screen_spec:s-h110}`

「空」の型は [`ui.md`](./ui.md) を正本とします。
本仕様は、「管理対象が0件のときに、空を出す」ことのみを定めます。

## 空のお気に入り `{@screen_spec:s-h111}`

「空」の型は [`ui.md`](./ui.md) を正本とします。
本仕様は、「お気に入りが0件のときに、追加方法を案内し得る」ことのみを定めます。

## オフライン・スクリーン `{@screen_spec:s-h112}`

オフライン時の既存表示は [`ui.md`](./ui.md)、キャッシュは [`cache_spec.md`](./cache_spec.md) を正本とします。
本仕様は、「キャッシュがあれば、スクリーンを出せる」ことのみを定めます。

## オフライン・インジケータ `{@screen_spec:s-h113}`

見え方は、[`ui.md`](./ui.md) を正本とします。

## Stale インジケータ `{@screen_spec:s-stale-2}`

[Stale 状態](#stale-状態) および [`ui.md`](./ui.md) を正本とします。

## 最終更新 `{@screen_spec:s-h115}`

鮮度の文言は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「統計/パッケージ詳細に、取得時刻を出し得る」ことのみを定めます。

## データ鮮度 `{@screen_spec:s-h116}`

判定は、[`cache_spec.md`](./cache_spec.md) を正本とします。
本仕様は、「スクリーンが鮮度を判定しない」ことのみを定めます。

## スクリーン・パフォーマンス `{@screen_spec:s-h117}`

スクリーン表示時に、不要な重い処理を同期実行しません。

## 遅延ロード `{@screen_spec:s-h118}`

大量パッケージ/統計データは、必要に応じて、遅延ロードします。

## 長いパッケージ名 `{@screen_spec:s-h119}`

長いパッケージ名/長いリポジトリ名、巨大な数でもスクリーンの意味が破綻しないこと。レイアウト破綻の判定は [`ui-viewport.md`](./ui-viewport.md)、識別不能な省略をしないことは [`ui.md`](./ui.md) を正本とします。

## 欠落データ `{@screen_spec:s-h120}`

欠測と0の区別は [`domain_rules.md`](./domain_rules.md)、表示は [`ui.md`](./ui.md) を正本とします。
本仕様は、「各スクリーンがその区別を表示する」ことのみを定めます。

## ローカライズ `{@screen_spec:s-h121}`

ローカライズ方針は [`ui.md`](./ui.md) / [`design_spec.md`](./design_spec.md) を正本とします。
本仕様は、「各スクリーンのユーザー向けテキストが、その方針に従う」ことのみを定めます。

## ダイナミック・タイプ `{@screen_spec:s-h122}`

フォントサイズ適応は [`ui.md`](./ui.md)、大きいテキストでのレイアウト破綻は [`ui-viewport.md`](./ui-viewport.md) を正本とします。

## フォント・スケーリング `{@screen_spec:s-h123}`

大きいフォントでの到達可能性は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## アクセシビリティ `{@screen_spec:s-h124}`

各スクリーンは、アクセシビリティ・ツリーとして意味のある構造を提供します。

## スクリーン・タイトル `{@screen_spec:s-h125}`

スクリーン・タイトルは、現在のコンテキストを明確にします。

## ナビゲーション・タイトル `{@screen_spec:s-h126}`

ナビゲーション・タイトルは、[`navigation_spec.md`](./navigation_spec.md) に従います。

## アクセシビリティ見出し `{@screen_spec:s-h127}`

セクション見出しは、アクセシビリティ見出しとして識別可能とします。

## スクリーン・アクション `{@screen_spec:s-h128}`

主要アクションは、アクセシビリティからも到達可能とします。

## スクリーン色のセマンティクス `{@screen_spec:s-h129}`

ステータスを色だけで表現しません。

## スクリーンのアニメーション `{@screen_spec:s-h130}`

アニメーションは、スクリーン・コンテンツの理解を妨げません。

## オリエンテーション・トランジション `{@screen_spec:s-h131}`

向き変更時の中間レイアウト禁止とスクロール位置の維持は [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「各スクリーンの構成が、向き変更後も意味の維持が可能」だけを定めます。

## 選択 `{@screen_spec:s-h132}`

iPad/タブレットの「リスト・詳細」構成では、現在選択されているアイテムを明確に表示します。

## 選択同期 `{@screen_spec:s-h133}`

ソースリスト/パッケージリスト、詳細の選択整合は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「同時表示時に選択中アイテムが、各領域で一致して見える」ことのみを定めます。

## スクリーン Viewport `{@screen_spec:s-viewport}`

到達可能性、スクロール到達、水平オーバーフロー、セーフエリア、操作領域は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「各スクリーンの構成」だけを定義します。

## キーボード `{@screen_spec:s-h135}`

物理キーボード使用時も、主要アクションにアクセス可能とします。

## ポインタ (カーソル) `{@screen_spec:s-h136}`

iPadOS/Android タブレットでは、ポインタ (カーソル) インタラクションを考慮します。

## スクリーンの構成例 `{@screen_spec:s-h137}`

パッケージ詳細:

```text
PackageDetailScreen
│
├── PackageHeader
│   ├── PackageName
│   ├── Description
│   └── Version
│
├── RepositoryInfo
│
├── MetricSummary
│   ├── ダウンロード数
│   ├── スター数
│   └── Releases
│
├── StatisticsChart
│
└── PackageActions
```

## ダッシュボードの構成例 `{@screen_spec:s-h138}`

```text
DashboardScreen
│
├── MaintainedSection
│   └── PackageList
│
├── FavoritesSection
│   └── PackageList
│
└── StatisticsSummarySection
    └── MetricCards
```

## 統計の構成例 `{@screen_spec:s-h139}`

「統計」スクリーンは、PackageHeader、PeriodSelector、MetricSelector、MetricSummary、StatisticsChart で構成します。指標の意味は、[`statistics_spec.md`](./statistics_spec.md) を正本とします。

## 設定の構成例 `{@screen_spec:s-h140}`

セクション一覧は、[「設定」コンテンツ](#設定コンテンツ) を正本とします。

## About の構成例 `{@screen_spec:s-about-4}`

About は、[S2J About Window](https://github.com/stein2nd/s2j-about-window) をホストします。内容は [「About」コンテンツ](#aboutコンテンツ) を正本とします。

## スクリーン/Kotlin Multiplatform (KMP) 境界 `{@screen_spec:s-kotlin-multiplatform-kmp}`

スクリーンは、KMP 共有ロジックを、直接ではなくプレゼンテーション層経由で利用します。

## Kotlin Multiplatform (KMP) 共有ロジック `{@screen_spec:s-kotlin-multiplatform-kmp-2}`

共有対象の優先順位は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「スクリーンが、共有ロジックをプレゼンテーション層経由で利用する」ことのみを定めます。

## プラットフォーム UI `{@screen_spec:s-ui-3}`

スクリーンのビジュアル表現は、プラットフォーム・ネイティブ UI で実装します。初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、下記に分けます。時期は [`overview.md`](./overview.md) を正本とします。

* iOS/iPadOS: SwiftUI
* Android: Jetpack Compose

## プラットフォーム横断型 UI の要件なし `{@screen_spec:s-ui-4}`

ビジュアル構造の完全一致は、要求しません。非同一ピクセルは [`design_spec.md`](./design_spec.md) / [`ui.md`](./ui.md) を正本とします。

## 共有スクリーンのセマンティクス `{@screen_spec:s-h146}`

下記は、プラットフォーム間で、可能な限り、統一します。指標の意味は [`statistics_spec.md`](./statistics_spec.md)、ナビゲーションの意味は [`navigation_spec.md`](./navigation_spec.md)、エラーの意味は [`ui.md`](./ui.md) を正本とします。

* スクリーンの目的
* 情報のヒエラルキー
* ユーザー・アクション

## プラットフォーム固有のスクリーン・レイアウト `{@screen_spec:s-h147}`

ナビゲーション・コンテナ、ツールバー、タブ、サイドバー等は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「スクリーン内レイアウトが、プラットフォーム固有でよい」ことのみを定めます。

## iOS ネイティブ・スクリーン `{@screen_spec:s-ios}`

iOS/iPadOS スクリーンは、SwiftUI ネイティブ・パターンを優先します。

## Android ネイティブ・スクリーン `{@screen_spec:s-android-5}`

Android は、今後のターゲットです。初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、Android スクリーンは Jetpack Compose ネイティブ・パターンを優先します。時期は [`overview.md`](./overview.md) を正本とします。

## スクリーンテスト `{@screen_spec:s-h150}`

各スクリーンは、最低限、下記の状態をテストします。

* 初期
* 読込中
* 読込完了
* 更新中
* 空
* エラー
* オフライン
* Stale

## スクリーンの向きテスト `{@screen_spec:s-h151}`

向き、幅、サイズ・クラスの確認は、[`ui-viewport.md`](./ui-viewport.md) のテストのマトリックスを正本とします。
本仕様のテストでは、「各スクリーンの構成と表示内容」を確認します。

## iPhone リファレンス `{@screen_spec:s-iphone-3}`

初期リファレンス・デバイスは、[`ui-viewport.md`](./ui-viewport.md) の基準端末を正本とします。

## iPad リファレンス `{@screen_spec:s-ipad-5}`

iPad の初期リファレンス・デバイスも、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## Android リファレンス `{@screen_spec:s-android-6}`

Android は、今後のターゲットです。時期は [`overview.md`](./overview.md) を正本とします。Android 版の開発に着手したタイミングで、リファレンス・デバイスを [`ui-viewport.md`](./ui-viewport.md) に従い定義します。

具体的なデバイス・モデルは、別途定義します。

## スクリーン・テストのマトリックス `{@screen_spec:s-h155}`

| -- | iPhone | iPad | Android |
| --- | --- | --- | --- |
| ダッシュボード | ✓ | ✓ | ✓ |
| パッケージリスト | ✓ | ✓ | ✓ |
| パッケージ詳細 | ✓ | ✓ | ✓ |
| 統計 | ✓ | ✓ | ✓ |
| 設定 (Packagist のクレデンシャル節) | ✓ | ✓ | ✓ |
| 設定 (残り) | 優先順位-2 | 優先順位-2 | 優先順位-2 |
| About | 優先順位-2 | 優先順位-2 | 優先順位-2 |

Packagist のクレデンシャル (資格情報) 節と、そこに進むナビゲーションの時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。設定画面の残りの時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。About は設定画面から開き、表示できることの確認も UC-31を正本とします。表示内容は UC-32を正本とします。初期バージョンの最優先ではありません。✓ は、初期バージョンで確認するスクリーンです。

## 画面の向きテストのマトリックス `{@screen_spec:s-h156}`

向きおよびサイズ・クラスの組み合わせは、[`ui-viewport.md`](./ui-viewport.md) の Viewport テストのマトリックスを正本とします。
本仕様のマトリックスは、「どのスクリーンを対象にするか」だけを定義します。

## Viewport テスト `{@screen_spec:s-viewport-2}`

Viewport の確認項目は、[`ui-viewport.md`](./ui-viewport.md) のテストのマトリックス、受け入れ条件を正本とします。
本仕様のテストでは、「各スクリーンの構成と表示内容」を確認します。

## 長いコンテンツ・テスト `{@screen_spec:s-h158}`

長いパッケージ名、説明等の表示確認は、各スクリーンで行います。レイアウト破綻の判定は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## ナビゲーション・テスト `{@screen_spec:s-h159}`

スクリーン・ナビゲーションは、[`navigation_spec.md`](./navigation_spec.md) で定義された、ナビゲーションのフローをテストします。

## ダッシュボード・フロー `{@screen_spec:s-h160}`

経路は [`ux_flows_spec.md`](./ux_flows_spec.md)、Back は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様のテストでは、「ダッシュボードの表示内容と画面固有の状態」のみを確認します。

## スクリーン・リグレッション `{@screen_spec:s-h161}`

スクリーン・レイアウト変更時には、主要スクリーンのビジュアル・リグレッションを確認します。

## スクリーンショット・レビュー `{@screen_spec:s-h162}`

向き、サイズ・クラス、長いコンテンツの判定は [`ui-viewport.md`](./ui-viewport.md)、テスト種類は [`testing_spec.md`](./testing_spec.md) を正本とします。
本仕様のビジュアル・レビューでは、「ロード、エラー、空など画面固有の状態」を確認します。

## スクリーン・パフォーマンス `{@screen_spec:s-h163}`

スクリーン遷移中に、不要な「メイン・スレッドのブロック」を発生させません。

## 初期レンダリング `{@screen_spec:s-h164}`

スクリーンの初期ビジュアルを、可能な限り、早く表示します。

## 真っ白なスクリーン `{@screen_spec:s-h165}`

空白/全面スケルトン禁止は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「各スクリーンがデータ取得中に、意味のない空白だけを出さない」ことのみを定めます。

## スケルトン `{@screen_spec:s-h166}`

スケルトンの使い方は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「使う場合に、そのスクリーンのコンテンツ・レイアウトに近付ける」ことのみを定めます。

## スクリーン・メモリ `{@screen_spec:s-h167}`

スクリーン・ナビゲーションによって、不要なデータを無期限に保持しません。

## 大規模リスト `{@screen_spec:s-h168}`

遅延レンダリングは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「パッケージリストが大量になっても、全件を一度に描画しない」ことのみを定めます。

## チャート・パフォーマンス `{@screen_spec:s-h169}`

表示用範囲への絞り込みは、[`ui.md`](./ui.md) を正本とします。
指標の意味は、[`statistics_spec.md`](./statistics_spec.md) を正本とします。

## スクリーン・データ契約 `{@screen_spec:s-h170}`

各スクリーンは、必要なデータ契約を明確にします。

例:

* `PackageDetailScreen`:
    * インプット:
        * `PackageIdentifier`
    * アウトプット:
        * ユーザー・アクション

## スクリーン・インプット `{@screen_spec:s-h171}`

スクリーン・インプットは、必要最小限とします。

## スクリーン・アウトプット `{@screen_spec:s-h172}`

スクリーンから外部に通知するアクションは、セマンティックなイベントとして定義します。

## スクリーン・アクション例 `{@screen_spec:s-h173}`

* `onRefresh`
* `onFavorite`
* `onOpenRepository`
* `onOpenPackagist`
* `onOpenStatistics`

## スクリーン・アクション所有権 `{@screen_spec:s-h174}`

アクションのビジネスロジックは、スクリーンではなくユースケースに委譲します。

## スクリーン・エラー契約 `{@screen_spec:s-h175}`

スクリーン・エラーは、プレゼンテーション層が UI で表現可能な状態に変換します。

## スクリーン・ローディング契約 `{@screen_spec:s-h176}`

ロード状態もプレゼンテーション層から提供します。

## スクリーン・ローカライズ `{@screen_spec:s-h177}`

スクリーン内のテキストは、ローカライズ・リソースから取得します。

## スクリーン・ブランディング `{@screen_spec:s-h178}`

ビジュアル Token/ブランディングは、[`design_spec.md`](./design_spec.md) を正本とします。
本仕様の分担は、[非責務](#非責務) を正本とします。

## スクリーン UI `{@screen_spec:s-ui-5}`

横断 UI は [`ui.md`](./ui.md)、Viewport は [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「画面の責務・構成・画面固有の表示」だけを定めます。

## スクリーン・コンポーネント `{@screen_spec:s-h180}`

[`component_spec.md`](./component_spec.md) を正本とします。

## スクリーン・ナビゲーション `{@screen_spec:s-h181}`

[`navigation_spec.md`](./navigation_spec.md) を正本とします。

## スクリーン・ドメイン `{@screen_spec:s-h182}`

[`domain_rules.md`](./domain_rules.md) を正本とします。

## スクリーン統計 `{@screen_spec:s-h183}`

[`statistics_spec.md`](./statistics_spec.md) を正本とします。

## スクリーン・ストレージ `{@screen_spec:s-h184}`

[`storage_spec.md`](./storage_spec.md) を正本とします。

## スクリーン・キャッシュ `{@screen_spec:s-h185}`

[`cache_spec.md`](./cache_spec.md) を正本とします。

## スクリーン・セキュリティ `{@screen_spec:s-h186}`

[`authentication_spec.md`](./authentication_spec.md) / [`security_spec.md`](./security_spec.md) を正本とします。

## スクリーン API `{@screen_spec:s-api}`

[`api-packagist.md`](./api-packagist.md) / [`api-github.md`](./api-github.md) を正本とします。

## スクリーン・モデル `{@screen_spec:s-h188}`

[`models_spec.md`](./models_spec.md) を正本とします。

## スクリーン Kotlin Multiplatform (KMP) `{@screen_spec:s-kotlin-multiplatform-kmp-3}`

[`architecture.md`](./architecture.md) / [`kmp_spec.md`](./kmp_spec.md) を正本とします。

## スクリーン・アーキテクチャー `{@screen_spec:s-h190}`

ファイル名簿は、[`specs.md`](./specs.md) を正本とします。
本仕様の分担は [非責務](#非責務) を正本とします。

## スクリーン仕様の責務 `{@screen_spec:s-h191}`

本仕様の責務は [責務](#責務) を正本とします。
画面が何を出し、どの状態とアクションを持つかを定義します。

## コンポーネント仕様の責務 `{@screen_spec:s-h192}`

[`component_spec.md`](./component_spec.md) を正本とします。

## ナビゲーション仕様の責務 `{@screen_spec:s-h193}`

[`navigation_spec.md`](./navigation_spec.md) を正本とします。

## UI 仕様の責務 `{@screen_spec:s-ui-6}`

[`ui.md`](./ui.md) を正本とします。

## デザイン仕様の責務 `{@screen_spec:s-h195}`

[`design_spec.md`](./design_spec.md) を正本とします。

## 最終的なスクリーン・アーキテクチャー `{@screen_spec:s-h196}`

画面の並びと行き先は [`navigation_spec.md`](./navigation_spec.md)、層の置き場所は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「各画面の表示内容」だけを定めます。

## プラットフォーム・スクリーン・アーキテクチャー `{@screen_spec:s-h197}`

ネイティブ UI は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「画面の意味を共通化し、表現をプラットフォームに適応させる」ことのみを定めます。

## 最終原則 `{@screen_spec:s-h198}`

スクリーンの意味は共通化し、表現はプラットフォームに適応させます。ネイティブ UI の置き場所は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「スクリーンをナビゲーション・コンテキストとして定義し、ビジネスロジックを直接保持しない」ことのみを定めます。
