# S2J Package Dashboard - コンポーネント仕様

## 概要 `{@component_spec:s-h001}`

本ドキュメントは、S2J Package Dashboard の初期設計における、コンポーネント・アーキテクチャーを定義します。

UI/UX 仕様、Kotlin Multiplatform (KMP) 構成、ドメイン・モデル、統計、ストレージ、キャッシュ、認証およびプラットフォーム連携の設計進展に応じて、更新します。

## 目的 `{@component_spec:s-h002}`

本ドキュメントでは、UI/プレゼンテーション/ドメイン/プラットフォーム・コンポーネントの分類、責務、依存関係および再利用方針を定義します。

目的は、責務を分離し、ネイティブ UX を維持しながら、共通ロジックを Kotlin Multiplatform (KMP) に移行可能なコンポーネント構造を実現することです。

## 非目的 `{@component_spec:s-h003}`

本仕様では、下記を必須としません。

* 全 UI コンポーネントの Kotlin Multiplatform (KMP) 化
* Compose Multiplatform (CMP) による UI 共有
* 全コンポーネントの独立パッケージ化
* UI コンポーネントからの API 直接呼び出し
* UI コンポーネントによる、永続化ストレージ管理
* UI コンポーネントによる、クレデンシャル (資格情報) 管理
* コンポーネント単位での独立バージョン管理
* コンポーネント単位での外部公開

## 責務 `{@component_spec:s-h004}`

コンポーネント境界、依存方向、再利用可能な UI/プレゼンテーション単位を定義します。

## 非責務 `{@component_spec:s-h005}`

画面構成は [`screen_spec.md`](./screen_spec.md)、ナビゲーションは [`navigation_spec.md`](./navigation_spec.md)、横断 UI は [`ui.md`](./ui.md)、視ビジュアル Token は [`design_spec.md`](./design_spec.md)、Viewport は [`ui-viewport.md`](./ui-viewport.md)、層と I/O 境界は [`architecture.md`](./architecture.md)、Kotlin Multiplatform (KMP) の HOW は [`kmp_spec.md`](./kmp_spec.md)、ファイル名簿は [`specs.md`](./specs.md) を正本とします。

## 仕様の責務 `{@component_spec:s-h006}`

各ファイルの責務は、当該ファイルを正本とします。
分割方針は、[`spec_structure.md`](./spec_structure.md) を正本とします。
本仕様は、「コンポーネント境界」だけを定めます。

## 関連仕様 `{@component_spec:s-h007}`

ファイル名簿は、[`specs.md`](./specs.md) を正本とします。
本仕様の分担は、[非責務](#非責務) を正本とします。

## コンポーネントの定義 `{@component_spec:s-h008}`

コンポーネントとは、「アプリケーションを構成する責務が明確な、独立した再利用可能なソフトウェア・ユニット」と定義します。コンポーネントには、下記を含みます。

* ドメイン・コンポーネント
* アプリケーション・コンポーネント
* プレゼンテーション・コンポーネント
* UI コンポーネント
* プラットフォーム・コンポーネント
* 基盤コンポーネント

## コンポーネントの基本原則 `{@component_spec:s-h009}`

コンポーネントは、下記を原則とします。

1. 単一の責務を維持する
2. 明確な公開インターフェースを持つ
3. 不要なプラットフォームの依存関係を持たない
4. UI コンポーネントとドメイン・ロジックを混在させない
5. Kotlin Multiplatform (KMP) 共有ロジックへの移行可能性を考慮する
6. プラットフォーム固有のコンポーネントを無理に共有しない
7. コンポーネント間の依存方向を一方向にする
8. 循環した依存関係を禁止する
9. UI コンポーネントはネイティブ UX を尊重する
10. コンポーネント単位でテスト可能とする

## コンポーネントの分類 `{@component_spec:s-h010}`

コンポーネントを下記の層に分類します。

* ドメイン
* アプリケーション
* プレゼンテーション
* UI
* プラットフォーム
* 基盤

## 層の概要 `{@component_spec:s-h011}`

論理層は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「コンポーネントを [コンポーネントの分類](#コンポーネントの分類) の層に割り当てる」ことのみを定めます。

## 依存関係の方向 `{@component_spec:s-h012}`

層の依存方向は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「UI →プレゼンテーション→アプリケーション→ドメインとし、基盤はインターフェース経由とする」ことのみを定めます。

## 依存関係ルール `{@component_spec:s-h013}`

下記を禁止します。

* ドメイン→ UI
* ドメイン→プレゼンテーション
* ドメイン→ SwiftUI
* ドメイン→ Compose

## プラットフォームの依存関係 `{@component_spec:s-h014}`

Keychain / Keystore の HOW は [`ios_spec.md`](./ios_spec.md) / [`android_spec.md`](./android_spec.md) を正本とします。
本仕様は、「OS API (HTTP、バックグラウンド、通知、ファイルシステム含む) をプラットフォーム固有のコンポーネントとして扱う」ことのみを定めます。

## Kotlin Multiplatform (KMP) 境界 `{@component_spec:s-kotlin-multiplatform-kmp}`

共有対象の優先順位は [`architecture.md`](./architecture.md)、HOW は [`kmp_spec.md`](./kmp_spec.md) を正本とします。
本仕様は、「コンポーネント分類上のドメイン、アプリケーション、リポジトリ・インターフェースを共有候補とする」ことのみを定めます。

## ネイティブ・コンポーネント `{@component_spec:s-h016}`

ネイティブ UI は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「SwiftUI / Compose のビュー、ナビゲーション、ツールバー、シート、アラート、ウィンドウ、プラットフォーム設定をネイティブ・コンポーネントとして扱う」ことのみを定めます。

## コンポーネント共有の原則 `{@component_spec:s-h017}`

コンポーネントは、「共有可能であること」よりも、「責務が明確であること」を優先します。

## UI コンポーネント共有 `{@component_spec:s-ui}`

iOS/iPadOS/Android で UI を共有することを必須としません。

## ロジック・コンポーネントの共有 `{@component_spec:s-h019}`

ドメイン/アプリケーション・ロジックは、可能な限り、Kotlin Multiplatform (KMP) 共有ロジックとして共有可能な構造にします。

## コンポーネント所有権 `{@component_spec:s-h020}`

各コンポーネントには、下記のように明確なオーナー層を持たせます。

* `PackageCard`: 
    * オーナー: UI
* `PackageViewModel`: 
    * オーナー: プレゼンテーション
* `RefreshPackage`: 
    * オーナー: アプリケーション
* `Package`: 
    * オーナー: ドメイン

## ドメイン・コンポーネント `{@component_spec:s-h021}`

ドメイン・コンポーネントは、ビジネス・ルールおよびドメイン状態を表現します。

## ドメイン・モデル・コンポーネント `{@component_spec:s-h022}`

初期バージョンでは、下記を想定します。

* `Package`
* `Repository`
* `Metric`
* `Statistic`
* `Snapshot`
* `Favorite`
* `MaintainedPackage`

## 値オブジェクト `{@component_spec:s-h023}`

必要に応じて、値オブジェクトを定義します。

例:

* `PackageIdentifier`
* `RepositoryIdentifier`
* `MetricType`
* `ProviderIdentifier`

## ドメイン・コンポーネントのルール `{@component_spec:s-h024}`

ドメイン・コンポーネントは、下記に依存しません。

* SwiftUI
* Compose
* UIKit
* Android SDK
* ネットワーク
* ファイルシステム

## アプリケーション・コンポーネント `{@component_spec:s-h025}`

アプリケーション・コンポーネントは、ドメイン・コンポーネントを組み合わせて ユーザー・インテントを実行します。

## ユースケース・コンポーネント `{@component_spec:s-h026}`

代表的なユースケース:

* `LoadDashboard`
* `RefreshPackage`
* `AddFavorite`
* `RemoveFavorite`
* `DiscoverMaintainedPackages`
* `LoadPackageStatistics`
* `CaptureSnapshot`

## ユースケースの責務 `{@component_spec:s-h027}`

ユースケースは、ユーザー・インテントをアプリケーション操作に落とし、ドメイン操作を調整します。

## ユースケースの独立性 `{@component_spec:s-h028}`

ユースケースは、具体的な UI コンポーネントを知りません。

## プレゼンテーション・コンポーネント `{@component_spec:s-h029}`

プレゼンテーション・コンポーネントは、ドメイン・データ/アプリケーション・データを UI が扱いやすい状態に変換します。

## UI モデル `{@component_spec:s-ui-2}`

プレゼンテーション・コンポーネントがドメイン・モデルを UI モデルに変換し、UI は UI モデルだけを扱います。層の向きは [`architecture.md`](./architecture.md) を正本とします。

## UI モデルの例 `{@component_spec:s-ui-3}`

例:

`PackageDetailViewState` が、下記を保持します。

* `name`
* `version`
* `downloads`
* `stars`
* `isFavorite`
* `isMaintained`
* `lastUpdated`

## ViewModel `{@component_spec:s-viewmodel}`

ViewModel の層責務は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「ViewModel をプレゼンテーション・コンポーネントとして扱う」ことのみを定めます。

## ViewModel の責務 `{@component_spec:s-viewmodel-2}`

UI の状態の保持とユースケース呼び出しに限定します。詳細は [`architecture.md`](./architecture.md) を正本とします。

## ViewModel の非目標 `{@component_spec:s-viewmodel-3}`

API URL、SQL、ドメイン・フォーミュラ を ViewModel に置かないことは [`architecture.md`](./architecture.md) を正本とします。

## UI コンポーネント `{@component_spec:s-ui-4}`

UI コンポーネントは、ビジュアル表現とユーザー・インタラクションを担当します。

## UI コンポーネントの例 `{@component_spec:s-ui-5}`

代表的なコンポーネント:

* `DashboardView`
* `PackageListView`
* `PackageDetailView`
* `StatisticsView`
* `SettingsView`
* `FavoritePackageRow`
* `PackageCard`
* `MetricCard`
* `StatisticsChart`

## UI コンポーネント責務 `{@component_spec:s-ui-6}`

UI コンポーネントは、渡された状態をビジュアル表現にし、ユーザー・インタラクションを返します。

## UI コンポーネントの独立性 `{@component_spec:s-ui-7}`

UI コンポーネントは、プロバイダ API に直接アクセスしません。I/O の置き場所は、[`architecture.md`](./architecture.md) を正本とします。

## UI コンポーネントのデータソース `{@component_spec:s-ui-8}`

UI コンポーネントのデータソースは、基本的に、プレゼンテーション層とします。

## UI イベント `{@component_spec:s-ui-9}`

ユーザー・インタラクションは、アクションとしてプレゼンテーション層に通知します。

例:

* `onRefresh`
* `onFavorite`
* `onPackageSelected`
* `onRetry`

## コンポーネント・イベント `{@component_spec:s-h041}`

コンポーネント間通信には、コールバック/イベント/状態等を利用します。

## コンポーネント状態 `{@component_spec:s-h042}`

UI コンポーネントは、必要最小限のローカル状態のみを保持します。

## 状態の所有権 `{@component_spec:s-h043}`

状態の分類と、信頼できる唯一の情報源 (SSoT) は [`application_state.md`](./application_state.md) を正本とします。
本仕様は、「グローバル→アプリケーション/プレゼンテーション、画面→ ViewModel、ローカル UI →コンポーネントとする」ことのみを定めます。

## 状態の重複 `{@component_spec:s-h044}`

同一状態を複数コンポーネントで独立管理しません。信頼できる唯一の情報源 (SSoT) は [`application_state.md`](./application_state.md) を正本とします。

## 「信頼できる唯一の情報源」(SSoT) `{@component_spec:s-ssot}`

[状態の所有権](#状態の所有権) を正本とします。

## ロードの状態 `{@component_spec:s-h046}`

ロード/更新中/エラー/空/Stale の横断ルールは [`ui.md`](./ui.md) を正本とします。
本仕様は、「UI コンポーネントがプレゼンテーション層から渡された状態を表現できる」ことのみを定めます。

## Stale の状態 `{@component_spec:s-stale}`

Stale の意味は [`cache_spec.md`](./cache_spec.md)、表示は [`ui.md`](./ui.md) を正本とします。

## 更新中の状態 `{@component_spec:s-h048}`

既存データを消さないリフレッシュ表示は、[`ui.md`](./ui.md) を正本とします。

## エラー状態 `{@component_spec:s-h049}`

エラー UI の横断ルールは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「エラーをユーザー・アクションに変換可能な形で、プレゼンテーション層から渡す」ことのみを定めます。

## 空の状態 `{@component_spec:s-h050}`

空とエラーの区別は [`ui.md`](./ui.md) を正本とします。

## 部分データ `{@component_spec:s-h051}`

欠測と0の区別は [`domain_rules.md`](./domain_rules.md)、表示は [`ui.md`](./ui.md) を正本とします。
本仕様は、「部分データを受け取って表示できる」ことのみを定めます。

## パッケージのコンポーネント `{@component_spec:s-h052}`

パッケージを UI で表示する場合、パッケージのコンポーネントを利用可能とします。

## パッケージの行 `{@component_spec:s-h053}`

パッケージリストに出す項目は、[`screen_spec.md`](./screen_spec.md) を正本とします。
本仕様は、「再利用可能なパッケージの、行コンポーネントを用意し得る」ことのみを定めます。

## パッケージ・カード `{@component_spec:s-h054}`

パッケージ・カードは、ダッシュボード等でパッケージ概要を表示する再利用コンポーネントとします。画面上の置き場所は [`screen_spec.md`](./screen_spec.md) を正本とします。

## パッケージ詳細 `{@component_spec:s-h055}`

パッケージ詳細の表示内容は [`screen_spec.md`](./screen_spec.md) を正本とします。
本仕様は、「詳細用コンポーネントが、プレゼンテーション層から渡された内容を表示する」ことのみを定めます。

## 管理対象のパッケージ `{@component_spec:s-h056}`

管理対象/お気に入りの意味と独立性は [`domain_rules.md`](./domain_rules.md)、型は [`models_spec.md`](./models_spec.md) を正本とします。管理対象は、タップや選択の対象とします。取得の実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-02を正本とします。認証の設定は UC-16を正本とします。
本仕様は、「UI コンポーネントが、両状態を混同して表示しない」ことのみを定めます。

## ダッシュボードのコンポーネント `{@component_spec:s-h057}`

ダッシュボードの画面構成は [`screen_spec.md`](./screen_spec.md) を正本とします。
本仕様は、「ダッシュボードが、複数の機能コンポーネントを組み合わせる、コンテナである」ことのみを定めます。

## ダッシュボード・コンテナ `{@component_spec:s-h058}`

ダッシュボード・コンテナは、スクリーン・レベルのコンポーネントとして扱います。

## コンテナ/プレゼンテーション用 `{@component_spec:s-h059}`

可能な限り、コンテナとプレゼンテーション用コンポーネントの責務を分離します。

## プレゼンテーション用コンポーネント `{@component_spec:s-h060}`

プレゼンテーション用コンポーネントは、ドメイン・ロジックを持ちません。

## コンテナ・コンポーネント `{@component_spec:s-h061}`

コンテナ・コンポーネントは、ViewModel/アプリケーション状態を UI コンポーネントに渡します。

## 統計コンポーネント `{@component_spec:s-h062}`

統計コンポーネントは、指標を可視化します。

## 指標カード `{@component_spec:s-h063}`

指標カードは、単一指標の概要を表示する、再利用コンポーネントとします。指標の意味は [`statistics_spec.md`](./statistics_spec.md)、画面上の置き場所は [`screen_spec.md`](./screen_spec.md) を正本とします。

## 統計チャート `{@component_spec:s-h064}`

統計チャートは、履歴データを可視化します。

## チャート・データ `{@component_spec:s-h065}`

チャート・データは プレゼンテーション層から提供します。派生の算出を UI で行わないことは [`architecture.md`](./architecture.md) / [`statistics_spec.md`](./statistics_spec.md) を正本とします。

## チャートのセマンティクス `{@component_spec:s-h066}`

指標の意味は、[`statistics_spec.md`](./statistics_spec.md) を正本とします。
本仕様は、「チャートのコンポーネントが、フォーミュラを持たない」ことのみを定めます。

## チャートのレンダリング `{@component_spec:s-h067}`

ネイティブ UI は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「統計データを共有し、描画を SwiftUI チャート / Compose チャートに委譲する」ことのみを定めます。

## チャートのアクセシビリティ `{@component_spec:s-h068}`

テキスト要約は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「チャートのコンポーネントが画像扱いにせず、アクセシビリティ表現を出せる」ことのみを定めます。

## アクセシビリティ `{@component_spec:s-h069}`

ラベル、値、ヒント、役割は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「UI コンポーネントが、それらを受け取って提供できる」ことのみを定めます。

## ダイナミック・タイプ `{@component_spec:s-h070}`

ダイナミック・タイプ、フォント・スケーリングは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「コンポーネントが固定フォントサイズ前提にならない」ことのみを定めます。

## フォント・スケーリング `{@component_spec:s-h071}`

[ダイナミック・タイプ](#ダイナミックタイプ) を正本とします。

## 操作領域 `{@component_spec:s-h072}`

最小サイズは [`ui.md`](./ui.md)、到達可能性は [`ui-viewport.md`](./ui-viewport.md) を正本とします。

## ポインタ (カーソル) インタラクション `{@component_spec:s-h073}`

ポインタ、キーボードの横断ルールは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「コンポーネントが、タッチ専用前提にならない」ことのみを定めます。

## キーボード・インタラクション `{@component_spec:s-h074}`

[ポインタ (カーソル) インタラクション](#ポインタ-カーソル-インタラクション) を正本とします。

## 横置き `{@component_spec:s-h075}`

横向きを第一級のレイアウトの状態として扱います。向き変更時のレイアウト/到達可能性は [`ui-viewport.md`](./ui-viewport.md) を正本とします。

## Viewport `{@component_spec:s-viewport}`

到達可能性、スクロール到達、水平オーバーフロー、セーフエリア、サイズ・クラスは [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「コンポーネント境界」だけを定義します。

iPhone/iPad / Android タブレット の画面構成は [`screen_spec.md`](./screen_spec.md)、ナビゲーション構造は [`navigation_spec.md`](./navigation_spec.md) を正本とします。

## インセット `{@component_spec:s-h077}`

コンポーネントが、独自に固定インセットをハードコーディングしすぎません。

## レスポンシブのコンポーネント `{@component_spec:s-h078}`

コンポーネントは、特定デバイスのピクセルサイズに過度に依存しません。

## コンポーネントのサイズ `{@component_spec:s-h079}`

コンポーネントのサイズは、可能な限り、コンテンツ/制約から決定します。

コンポーネントが巨大化した場合、責務ごとに分割します。

## 固定幅 `{@component_spec:s-h080}`

固定幅は、必要性が明確な場合のみ、使用します。

## ナビゲーションのコンポーネント `{@component_spec:s-h081}`

行き先と戻り方は、[`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「ナビゲーション UI が、プラットフォーム固有のコンポーネントである」ことのみを定めます。

ビジュアル表現は、プラットフォーム固有でかまいません。初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、下記に分けます。時期は [`overview.md`](./overview.md) を正本とします。

* iOS/iPadOS: SwiftUI ナビゲーション・パターン
* Android: Jetpack Compose ナビゲーション等のネイティブ・パターン

## モーダルのコンポーネント `{@component_spec:s-h082}`

モーダル、シート、ダイアログの行き先は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「これらがプラットフォーム・ネイティブ UX の UI コンポーネントである」ことのみを定めます。

## 破壊的なアクション `{@component_spec:s-h083}`

確認 UI の横断ルールは [`ui.md`](./ui.md) を正本とします。
本仕様は、「破壊的なアクション用コンポーネントを、確認なしで完了させない」ことのみを定めます。

## フィードバックのコンポーネント `{@component_spec:s-h084}`

ロード/エラー/オフライン/Stale/リフレッシュの表示は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「それらの状態を受け取る、フィードバックのコンポーネントを用意し得る」ことのみを定めます。

## キャッシュ・コンポーネント `{@component_spec:s-h085}`

キャッシュ自体を UI コンポーネントとして扱いません。

キャッシュは、基盤/アプリケーションの関心事です。

## 認証のコンポーネント `{@component_spec:s-h086}`

認証 UI の横断ルールは [`ui.md`](./ui.md)、方針は [`authentication_spec.md`](./authentication_spec.md) を正本とします。
本仕様は、「認証 UI がプラットフォーム固有のコンポーネントである」「クレデンシャル (資格情報) を UI の状態に保持しない」ことのみを定めます。

## 設定のコンポーネント `{@component_spec:s-h087}`

設定の画面構成は、[`screen_spec.md`](./screen_spec.md) を正本とします。
本仕様は、「設定のコンポーネントが、ユーザー設定 (Preference) を編集する」ことのみを定めます。

## 設定の責務 `{@component_spec:s-h088}`

設定のコンポーネントは、ドメイン・ルールを直接変更しません。ドメイン・ルールは、[`domain_rules.md`](./domain_rules.md) を正本とします。

## 既存 S2J コンポーネント `{@component_spec:s-s2j}`

既存 S2J コンポーネントを Kotlin Multiplatform (KMP) 共有ロジックに移植する必要はありません。

## About コンポーネント `{@component_spec:s-about}`

About 画面は、既存の [S2J About Window](https://github.com/stein2nd/s2j-about-window) を利用可能とします。

### S2J About Window `{@component_spec:s-s2j-about-window}`

[S2J About Window](https://github.com/stein2nd/s2j-about-window) は、iOS/iPadOS の ネイティブ UI コンポーネントとして扱う。

Kotlin Multiplatform (KMP) 共有ロジックへの移植を必須としない。

## ソースリスト・コンポーネント `{@component_spec:s-h092}`

[S2J Source List](https://github.com/stein2nd/s2j-source-list) は、パッケージ/リポジトリ/お気に入り等のナビゲーション UI コンポーネントとして利用可能とします。

### S2J Source List `{@component_spec:s-s2j-source-list}`

[S2J Source List](https://github.com/stein2nd/s2j-source-list) は、iOS/iPadOS ネイティブ UI コンポーネントとして扱う。

## コンポーネント・パッケージの構造 `{@component_spec:s-h094}`

モジュール配置は [`kmp_spec.md`](./kmp_spec.md) を正本とします。
本仕様は、「UI 側 `Components/` の責務分割」だけを定めます。

### SwiftUI コンポーネント `{@component_spec:s-swiftui}`

`Components/` は、パッケージ、統計、共通、ナビゲーション、フィードバックに分けます。

### Android コンポーネント `{@component_spec:s-android}`

Android 側も、`ui/`、`screens/`、`components/`、`viewmodel/` に分けます。

## 共有ロジック・コンポーネント `{@component_spec:s-h097}`

共有モジュールのソースセット配置は、[`kmp_spec.md`](./kmp_spec.md) を正本とします。
本仕様は、「ドメイン、アプリケーション、統計、キャッシュ、リポジトリをコンポーネント分類上の共有候補とする」ことのみを定めます。

## コンポーネントの命名 `{@component_spec:s-h098}`

コンポーネント名は、責務を表す名前とします。

良い例:

* `PackageRow`
* `StatisticsChart`
* `PackageDetailView`
* `RefreshPackage`

### 汎用の命名 `{@component_spec:s-h099}`

下記のような、過度に汎用の名前を避けます。

* Manager
* Helper
* Util
* Common
* Data
* Thing

### ビューの命名 `{@component_spec:s-h100}`

SwiftUI では、原則として、ビューのコンポーネントには、`...View` を利用します。

### Compose の命名 `{@component_spec:s-compose}`

Compose では、コンポーザブル関数名を UI の意味に合わせます。

### ViewModel の命名 `{@component_spec:s-viewmodel-4}`

`...ViewModel` を基本とします。

### ユースケースの命名 `{@component_spec:s-h103}`

ユースケースは `Verb + Object` を基本とします。

例:

* `RefreshPackage`
* `AddFavorite`
* `CaptureSnapshot`

## コンポーネントのインターフェース `{@component_spec:s-h104}`

コンポーネントのインターフェースは、必要最小限とします。

## コンポーネント・インプット `{@component_spec:s-h105}`

UI コンポーネントには、必要なデータのみを渡します。

## コンポーネント・アウトプット `{@component_spec:s-h106}`

UI コンポーネントは、ユーザー・アクションをコールバック/イベントとして返します。

## コンポーネントの結合 `{@component_spec:s-h107}`

コンポーネント間の直接の依存関係を最小化します。

## 親子間の依存関係 `{@component_spec:s-h108}`

親コンポーネントが、子コンポーネントを組み立てます。子コンポーネントは、親コンポーネントに直接依存しません。

## コンポーネント・コンポジション `{@component_spec:s-h109}`

複雑なスクリーンは、小さな機能コンポーネントに分解します。画面の構成例は、[`screen_spec.md`](./screen_spec.md) を正本とします。

## コンポーネントの粒度 `{@component_spec:s-h110}`

コンポーネントを細かく分割しすぎません。再利用性だけを理由に、意味のないコンポーネントを作りません。

## 再利用性 `{@component_spec:s-h111}`

コンポーネントの再利用性は、セマンティック再利用を優先します。

## コピー & ペースト `{@component_spec:s-h112}`

単純な UI フラグメントを、過剰に共通コンポーネント化しません。

## デザイントークン `{@component_spec:s-h113}`

色、タイポグラフィ、間隔等のデザイントークンは、[`design_spec.md`](./design_spec.md) を「信頼できる情報源 (SoT)」とします。

## コンポーネントのスタイリング `{@component_spec:s-h114}`

コンポーネント内で、ブランディング・ルールをハードコーディングしません。

## テーマ `{@component_spec:s-h115}`

テーマは、プラットフォーム UI 側で管理します。

### iOS テーマ `{@component_spec:s-ios}`

SwiftUI では、環境/テーマ等を利用可能とします。

### Android テーマ `{@component_spec:s-android-2}`

Compose では、Material テーマ等を利用可能とします。

## プラットフォーム横断型デザイン `{@component_spec:s-h118}`

完全に同一なビジュアル・デザインは、[`design_spec.md`](./design_spec.md) を正本とします。
本仕様は、「コンポーネントのビジュアル一致を要求しない」ことのみを定めます。

## 共有のセマンティクス `{@component_spec:s-h119}`

機能 / リフレッシュ / お気に入り / 管理対象の意味は、ドメイン仕様を正本とします。
指標は [`statistics_spec.md`](./statistics_spec.md)、エラーは [`ui.md`](./ui.md) を正本とします。
本仕様は、「コンポーネント境界が、それらの意味を再定義しない」ことのみを定めます。

## プラットフォーム UX `{@component_spec:s-ux}`

ナビゲーション Chrome は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「コンポーネントが、プラットフォーム固有の Chrome を抽象化して共有しない」ことのみを定めます。

## アクセシビリティのセマンティクス `{@component_spec:s-h121}`

ラベル、値、ヒントの横断ルールは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「セマンティクスを、プラットフォーム間で、可能な限り、統一する」ことのみを定めます。

## ローカライズ `{@component_spec:s-h122}`

UI 文字列のハードコーディング禁止は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「コンポーネントが、固定文字列を埋め込まない」ことのみを定めます。

## 文字列リソース `{@component_spec:s-h123}`

* iOS: `Localizable.xcstrings` 等を利用します。
* Android: `strings.xml` 等を利用します。

## 日付の書式設定 `{@component_spec:s-h124}`

日付/数値のビジュアル書式は、[`design_spec.md`](./design_spec.md) を正本とします。
本仕様は、「書式化をプレゼンテーション / UI 側で行う」ことのみを定めます。

## 数値の書式設定 `{@component_spec:s-h125}`

[日付の書式設定](#日付の書式設定) を正本とします。

## ロードのアクセシビリティ `{@component_spec:s-h126}`

ロード/エラーの通知は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「状態変化を、アクセシビリティに渡せる」ことのみを定めます。

## エラーのアクセシビリティ `{@component_spec:s-h127}`

色だけで伝えないことは、[`ui.md`](./ui.md) を正本とします。

## 色の依存関係 `{@component_spec:s-h128}`

[エラーのアクセシビリティ](#エラーのアクセシビリティ) を正本とします。

## アニメーション `{@component_spec:s-h129}`

アニメーションは、情報伝達を阻害しません。

## オリエンテーション・トランジション `{@component_spec:s-h130}`

向き変更時のレイアウト / スクロール位置は [`ui-viewport.md`](./ui-viewport.md)、ナビゲーション状態の維持は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「コンポーネントがビジュアル・ジャンプを起こさない」ことのみを定めます。

## コンポーネントのテスト `{@component_spec:s-h131}`

UI コンポーネントは、可能な範囲で、独立テスト可能とします。

## ドメイン・コンポーネントのテスト `{@component_spec:s-h132}`

ドメイン・コンポーネントは、Kotlin Multiplatform (KMP) 共通テストでテストします。

## プレゼンテーションのテスト `{@component_spec:s-h133}`

ViewModel/プレゼンテーションのロジックは、プラットフォーム UI なしでテスト可能とします。

## UI のテスト `{@component_spec:s-ui-10}`

UI 挙動は、プラットフォーム UI テストで検証します。

## スナップショットのテスト `{@component_spec:s-h135}`

ビジュアル・リグレッション検出テストを、必要に応じて、導入します。

## アクセシビリティのテスト `{@component_spec:s-h136}`

アクセシビリティのラベル/役割/値等を、テスト可能とします。

## 画面の向きテスト `{@component_spec:s-h137}`

縦置き/横置き、コンパクト/レギュラーの確認項目は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様のテストでは、「コンポーネント単体の表示とインタラクション」を確認します。

## Viewport のテスト `{@component_spec:s-viewport-2}`

Viewport の確認項目は [`ui-viewport.md` のテストのマトリックス](./ui-viewport.md#viewport-テストのマトリックス) / [`ui-viewport.md` の受け入れ条件](./ui-viewport.md#viewport-受け入れ条件) を正本とします。

## iPhone のテスト `{@component_spec:s-iphone}`

初期リファレンス・デバイスは、[`ui-viewport.md` の基準端末](./ui-viewport.md#基準端末) を正本とします。

## iPad のテスト `{@component_spec:s-ipad}`

iPad の初期リファレンス・デバイスも、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## Android のテスト `{@component_spec:s-android-3}`

Android は、今後のターゲットです。時期は [`overview.md`](./overview.md) を正本とします。Android 版の開発に着手したタイミングで、iOS/iPad トラックとは別に Android トラックで確認します。分け方は [`release.md`](./release.md) を正本とします。リファレンス・デバイスは [`ui-viewport.md`](./ui-viewport.md) を正本とします。

## デバイスの独立性 `{@component_spec:s-h142}`

特定の基準端末だけを前提にしないことは、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## スクリーンショット・レビュー `{@component_spec:s-h143}`

向き、長い名称、大きな数値の判定は [`ui-viewport.md`](./ui-viewport.md)、テスト種類は [`testing_spec.md`](./testing_spec.md) を正本とします。
本仕様のビジュアル・レビューでは、欠落データ/エラー/ロードなどコンポーネント状態を確認します。

## 長文 `{@component_spec:s-h144}`

長いパッケージ/長いリポジトリ名の扱いは、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
コンポーネントは、固定長前提で設計しません。

## 巨大な数 `{@component_spec:s-h145}`

大きな数値の表示幅は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## 動的コンテンツ `{@component_spec:s-h146}`

API から取得するデータを、固定長 UI として設計しません。

## ネットワークの状態 `{@component_spec:s-h147}`

ビューがネットワークを直接判定しないことは [`ui.md`](./ui.md) / [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「ネットワークの状態で、コンポーネントのレイアウト自体を切り替えない」ことのみを定めます。

## リフレッシュ・インタラクション `{@component_spec:s-h148}`

既存コンテンツを維持するリフレッシュは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「リフレッシュを、コンポーネント内のドメイン処理にしない」ことのみを定めます。

## リトライ・インタラクション `{@component_spec:s-h149}`

リトライ UI は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「リトライ・アクションをプレゼンテーションに渡す」ことのみを定めます。

## コンポーネント・エラー境界 `{@component_spec:s-h150}`

UI コンポーネントのエラー状態が、アプリケーション全体を破壊しない構造を目指します。

## コンポーネント・ライフサイクル `{@component_spec:s-h151}`

コンポーネント・ライフサイクルは、プラットフォーム UI フレームワークのライフサイクルを尊重します。

## リソース・ライフサイクル `{@component_spec:s-h152}`

I/O の置き場所は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「UI コンポーネントが、ネットワーク/データベースを直接管理しない」ことのみを定めます。

## キャンセル `{@component_spec:s-h153}`

非同期の制御は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「UI 消滅時に、不要な処理をキャンセルできる」ことのみを定めます。

## バックグラウンド操作 `{@component_spec:s-h154}`

バックグラウンド・スナップショットは [`statistics_spec.md`](./statistics_spec.md) を正本とします。GitHub トラフィックの取得タイミングは [`api-github.md` トラフィック・スナップショット・スケジュール](./api-github.md#トラフィックスナップショットスケジュール) を正本とします。キャッシュのライフサイクルは [`cache_spec.md`](./cache_spec.md) を正本とします。
本仕様は、「収集を UI ライフサイクルから独立させる」ことのみを定めます。

## コンポーネントの依存関係の注入 `{@component_spec:s-h155}`

必要な依存関係は、コンストラクタ/環境/DI 等で明示的に提供します。

## Hidden グローバルの依存関係 `{@component_spec:s-hidden}`

グローバル Singleton への、過度な依存を避けます。

## Singleton `{@component_spec:s-singleton}`

Singleton は、アプリケーション全体のリソース等、明確な理由がある場合のみ利用します。

## コンポーネント・ドキュメント `{@component_spec:s-h158}`

再利用コンポーネントには、最低限、下記を文書化します。仕様変更時に関連ドキュメントを更新します。

* 目的
* インプット
* アウトプット
* 状態
* イベント
* 依存関係
* プラットフォーム
* アクセシビリティ

## コンポーネント API `{@component_spec:s-api}`

公開コンポーネント API は、必要最小限にします。

## 内部コンポーネント `{@component_spec:s-h160}`

アプリケーション内部だけで利用するコンポーネントは、公開パッケージ API として公開しません。

## 共有コンポーネント `{@component_spec:s-h161}`

将来、Kotlin Multiplatform (KMP) 共有 UI に移行するコンポーネントは、`sharedUI` への移行可能性を考慮します。

ただし、初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、「iOS/iPadOS: SwiftUI」と「Android: Jetpack Compose」に分けます。時期は [`overview.md`](./overview.md) を正本とします。

## 共有 UI の非目標 `{@component_spec:s-ui-11}`

本仕様では、Compose Multiplatform (CMP) による UI 共有を必須としません。

## 「ネイティブ」ファーストの原則 `{@component_spec:s-h163}`

初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、下記に分けます。時期は [`overview.md`](./overview.md) を正本とします。

* iOS/iPadOS: SwiftUI ファースト
* Android: Jetpack Compose ファースト

## 「Kotlin Multiplatform (KMP) ロジック」ファーストの原則 `{@component_spec:s-kotlin-multiplatform-kmp-2}`

KMP では、ロジック共有を UI 共有より優先します。

## 既存コンポーネントの再利用 `{@component_spec:s-h165}`

既存の S2J コンポーネントを、可能な限り、再利用します。

### S2J About Window 連携 `{@component_spec:s-s2j-about-window-2}`

About 画面では、[S2J About Window](https://github.com/stein2nd/s2j-about-window) を利用可能とする。

### S2J Source List 連携 `{@component_spec:s-s2j-source-list-2}`

ソースリストでは、[S2J Source List](https://github.com/stein2nd/s2j-source-list) を利用可能とする。

## S2J Package Dashboard コンポーネント・ツリー `{@component_spec:s-s2j-package-dashboard}`

画面構成は [`screen_spec.md`](./screen_spec.md)、到達経路は [`navigation_spec.md`](./navigation_spec.md) を正本とします。
本仕様は、「スクリーンを、機能コンポーネント (PackageRow / MetricCard 等) に分解する」ことのみを定めます。

## コンポーネントとユースケースのマッピング `{@component_spec:s-h169}`

例:

* PackageListView → `LoadDashboard`
* リフレッシュ・ボタン → `RefreshPackage`
* お気に入りボタン → `AddFavorite` / `RemoveFavorite`
* StatisticsView → `LoadPackageStatistics`

## コンポーネントとドメインのマッピング `{@component_spec:s-h170}`

* PackageRow ← パッケージ
* MetricCard ← 指標/統計
* StatisticsChart ← 履歴スナップショット
* FavoriteButton ← お気に入りの状態

## コンポーネントの依存関係の例 `{@component_spec:s-h171}`

依存の向きは [`architecture.md`](./architecture.md) を正本とします。
例: PackageDetailView → ViewModel → `LoadPackageDetail` → PackageRepository → Packagist/GitHub。

## コンポーネント境界の例 `{@component_spec:s-h172}`

UI コンポーネントは、Packagist API に直接依存しません。

推奨経路は、ビュー→ ViewModel →ユースケース→リポジトリ→プロバイダとします。

## コンポーネント・データのフロー `{@component_spec:s-h173}`

データは、プロバイダ→リポジトリ→ドメイン→ユースケース→ ViewModel → UI コンポーネントの向きとします。層は [`architecture.md`](./architecture.md) を正本とします。

## ユーザー・アクションのフロー `{@component_spec:s-h174}`

ユーザー・アクションは、UI コンポーネント→ ViewModel →ユースケース→ドメイン/リポジトリ→状態の更新→ UI とします。遷移の形式は [`state_machine.md`](./state_machine.md) を正本とします。

## リフレッシュのフロー `{@component_spec:s-h175}`

データの流れは [`architecture.md`](./architecture.md)、リフレッシュの見え方は [`ui.md`](./ui.md) を正本とします。
本仕様は、「リフレッシュ操作がユースケースを起動し、コンポーネントがキャッシュ/スナップショットの方針を持たない」ことのみを定めます。

## コンポーネントとキャッシュ `{@component_spec:s-h176}`

UI コンポーネントは、キャッシュ方針を直接実装しません。

## コンポーネントとスナップショット `{@component_spec:s-h177}`

UI コンポーネントは、スナップショット・ストレージを直接操作しません。

## コンポーネントと認証 `{@component_spec:s-h178}`

UI コンポーネントは、クレデンシャル (資格情報) ストレージを直接操作しません。

## コンポーネントとセキュリティ `{@component_spec:s-h179}`

セキュリティ機密操作は、UI コンポーネント外に委譲します。

## コンポーネントとアナリティクス `{@component_spec:s-h180}`

アナリティクス・イベントを、UI コンポーネントにハードコーディングしすぎません。

## コンポーネントのバージョン管理 `{@component_spec:s-h181}`

独立パッケージとして公開するコンポーネントには、セマンティックなバージョン管理を適用可能とします。

## 内部コンポーネントのバージョン管理 `{@component_spec:s-h182}`

アプリケーション内部コンポーネントは、アプリケーション・バージョンとともに管理します。

## 破壊的変更 `{@component_spec:s-h183}`

公開コンポーネント API 変更は、破壊的変更として扱います。

## コンポーネントの削除 `{@component_spec:s-h184}`

コンポーネント削除時には、使用箇所を確認してから削除します。

## コンポーネントの重複 `{@component_spec:s-h185}`

同一のセマンティクスを持つコンポーネントを、複数実装しません。

## コンポーネントのリファクタリング `{@component_spec:s-h186}`

コンポーネントのリファクタリングでは、下記への影響を確認します。

* 挙動
* アクセシビリティ
* レイアウト
* 状態
* 依存関係

## コンポーネント・パフォーマンス `{@component_spec:s-h187}`

コンポーネントは、不要な再描画/リコンポジションを、可能な範囲で、避けます。

## 遅延レンダリング `{@component_spec:s-h188}`

遅延レンダリングの横断方針は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「長いパッケージリストのコンポーネントが、全件を UI ツリーに載せない」ことのみを定めます。

## 大量のデータセット `{@component_spec:s-h189}`

大量データの保持上限は、[`storage_spec.md`](./storage_spec.md) を正本とします。
本仕様は、「大量パッケージを、一度に UI ツリーに生成しない」ことのみを定めます。

## ページネーション `{@component_spec:s-h190}`

プロバイダ/リポジトリがページネーションを必要とする場合、ページネーション・ロジックは UI コンポーネントに置きません。

## 無限スクロール `{@component_spec:s-h191}`

無限スクロールを採用する場合も、ページネーションの状態は、プレゼンテーション/アプリケーション側で管理します。

## 検索のコンポーネント `{@component_spec:s-h192}`

パッケージ検索 UI の実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-04を正本とします。実装するときは、検索インプットと検索結果を分離します。

## フィルターのコンポーネント `{@component_spec:s-h193}`

フィルター UI は、フィルターの状態をプレゼンテーション層に通知します。

## ソートのコンポーネント `{@component_spec:s-h194}`

ソート UI は、ソート条件をアプリケーション/プレゼンテーションに渡します。

## 検索/フィルター/ソート `{@component_spec:s-h195}`

これらを UI コンポーネント内のドメイン・ルールとして実装しません。

## コンポーネント・コンポジションのルール `{@component_spec:s-h196}`

スクリーンは、コンテナ/コンポーネント/セクションの階層で、構成可能とします。階層の正本は、[コンポーネント・ヒエラルキー](#コンポーネントヒエラルキー) とします。

## スクリーン `{@component_spec:s-h197}`

スクリーンは、ナビゲーション単位または機能単位の、最上位 UI コンポーネントとします。

## セクション `{@component_spec:s-h198}`

セクションは、スクリーン内の意味的グループです。

## プリミティブ・コンポーネント `{@component_spec:s-h199}`

ボタン/ラベル/アイコン等のプリミティブは、デザイン・システムのコンポーネントとして扱います。

## デザイン・システム `{@component_spec:s-h200}`

デザイン・システムのコンポーネントは、[`design_spec.md`](./design_spec.md) と整合させます。

## コンポーネント・ヒエラルキー `{@component_spec:s-h201}`

階層は、スクリーン→セクション→機能コンポーネント→プリミティブ・コンポーネントを基本とします。

## プリミティブ vs 機能 `{@component_spec:s-vs}`

プリミティブとは、下記のようなものとします。

* ボタン
* テキスト
* アイコン
* 区切り線

機能とは、下記のようなものとします。

* `PackageCard`
* `MetricCard`
* `StatisticsChart`

## コンポーネントのセマンティクス `{@component_spec:s-h203}`

コンポーネント名・構造は、ビジュアルな見た目ではなく、セマンティックな役割を優先します。

## 汎用カード `{@component_spec:s-h204}`

単に、CardView という名前だけで、機能コンポーネントを表現しません。

必要に応じて、下記とします。

* PackageCard
* MetricCard
* RepositoryCard

## アクセシビリティ・ツリー `{@component_spec:s-h205}`

コンポーネント・ヒエラルキーが、アクセシビリティ・ツリーとしても意味のある構造になるよう設計します。

## コンポーネントのテスト・マトリックス `{@component_spec:s-h206}`

検証の種類は、[`testing_spec.md`](./testing_spec.md) を正本とします。
本仕様は、「コンポーネントが、通常/ロード/空/エラー/Stale/長文/巨大な数/ダイナミック・タイプ/横置き/アクセシビリティを検討対象とする」ことのみを定めます。

## UI リグレッション検出 `{@component_spec:s-ui-12}`

既存コンポーネントを変更した場合、主要スクリーンのビジュアル・リグレッションを確認します。

## デバイス・リグレッション検出 `{@component_spec:s-h208}`

対象デバイスは、[`ui-viewport.md` の基準端末](./ui-viewport.md#基準端末) を正本とします。

## Viewport リグレッション検出 `{@component_spec:s-viewport-3}`

縦置き/横置き、および、オーバーフロー/到達可能性の確認は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様のリグレッション検出では、「コンポーネント単体の表示」を確認します。

## コンポーネントのアクセシビリティ `{@component_spec:s-h210}`

ラベル、値、ヒントは、[`ui.md`](./ui.md) を正本とします。
本仕様は、「コンポーネントがビジュアル的だけでなく、意味的な情報を持つ」ことのみを定めます。

## コンポーネント状態復元 `{@component_spec:s-h211}`

復元する状態は、[`application_state.md`](./application_state.md) を正本とします。
本仕様は、「ナビゲーション/向き変更後に、コンポーネントが表示用状態を失わない」ことのみを定めます。

## コンポーネントの永続化 `{@component_spec:s-h212}`

永続化は、[`storage_spec.md`](./storage_spec.md) を正本とします。
本仕様は、「UI コンポーネントが、永続化ストレージを直接管理しない」ことのみを定めます。

## 状態復元の境界 `{@component_spec:s-h213}`

復元する状態は、[`application_state.md`](./application_state.md) を正本とします。
本仕様は、「復元をアプリケーション/プレゼンテーション層で管理する」ことのみを定めます。

## コンポーネント・ライフサイクルの境界 `{@component_spec:s-h214}`

コンポーネント・ライフサイクルとデータのライフサイクルを分離します。ネットワーク・リクエストを UI ライフサイクルに直接結合しないことは、[リソース・ライフサイクル](#リソースライフサイクル) を正本とします。

## ネットワーク・ライフサイクル `{@component_spec:s-h215}`

[リソース・ライフサイクル](#リソースライフサイクル) を正本とします。

## コンポーネント・エラーの分離 `{@component_spec:s-h216}`

一つの機能コンポーネントのエラーが、他機能の UI を不必要に破壊しません。

## コンポーネントのロードの分離 `{@component_spec:s-h217}`

一つのコンポーネントのロードが、スクリーン全体をブロックしない構造を、可能な範囲で、採用します。

## コンポーネントと Kotlin Multiplatform (KMP) 境界 `{@component_spec:s-kotlin-multiplatform-kmp-3}`

ロジック、プレゼンテーション、UI の置き場所は [`architecture.md`](./architecture.md) / [`kmp_spec.md`](./kmp_spec.md) を正本とします。
本仕様は、ネイティブ UI コンポーネントとプレゼンテーション・コンポーネントの境界だけを定めます。

## 移行候補 `{@component_spec:s-h219}`

Kotlin Multiplatform (KMP) 移行候補は [`architecture.md`](./architecture.md) / [`kmp_spec.md`](./kmp_spec.md) を正本とします。
本仕様は、「プレゼンテーション/ネイティブ UI コンポーネントを、共有対象にしない」ことのみを定めます。

## 非移行候補 `{@component_spec:s-h220}`

Kotlin Multiplatform (KMP) に移行しない対象は、[`kmp_spec.md`](./kmp_spec.md) を正本とします。
本仕様は、「ネイティブ UI コンポーネントを、プラットフォーム内再利用とする」ことのみを定めます。

## ネイティブ・コンポーネントの再利用 `{@component_spec:s-h221}`

ネイティブ・コンポーネントは、そのプラットフォーム内での再利用を優先します。

## プラットフォーム横断型セマンティック再利用 `{@component_spec:s-h222}`

プラットフォーム横断型で共有する必要があるものは、UI コンポーネントではなく、ドメイン/アプリケーションのセマンティクスを優先して共有します。

## 最終的なコンポーネント・アーキテクチャー `{@component_spec:s-h223}`

層とネイティブ UI の置き場所は、[`architecture.md`](./architecture.md) を正本とします。
本仕様は、「その置き場所に合わせて、コンポーネント境界を切る」ことのみを定めます。

## 最終原則 `{@component_spec:s-h224}`

責務の置き場所は [`architecture.md`](./architecture.md) を正本とします。
本仕様は、「コンポーネント境界を、その置き場所に合わせて切る」ことのみを定めます。
既存 [S2J About Window](https://github.com/stein2nd/s2j-about-window) / [S2J Source List](https://github.com/stein2nd/s2j-source-list) の再利用は、[既存コンポーネントの再利用](#既存コンポーネントの再利用) を正本とします。
