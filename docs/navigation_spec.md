# S2J Package Dashboard - ナビゲーション仕様

## 概要 `{@navigation_spec:s-h001}`

本ドキュメントは、S2J Package Dashboard の初期設計における、ナビゲーション・アーキテクチャーを定義します。

実装結果、iOS/iPadOS/Android のプラットフォーム UX、Kotlin Multiplatform のアーキテクチャー、および各関連仕様の変更に応じて、更新します。

## 目的 `{@navigation_spec:s-h002}`

本ドキュメントでは、ナビゲーション・アーキテクチャー、ヒエラルキー、遷移先、経路、バック・スタック、ディープリンク、アダプティブ・ナビゲーション、およびナビゲーション状態の管理方針を定義します。

目的は、iOS/iPadOS/Android でプラットフォーム・ネイティブなナビゲーション UX を維持しながら、共通するナビゲーションのセマンティクスを一貫して提供することです。

## 非目的 `{@navigation_spec:s-h003}`

本仕様では、下記を必須としません。

* iOS/Android 間でナビゲーション・コントローラを共有すること
* Compose Multiplatform (CMP) ナビゲーションを iOS に強制すること
* SwiftUI ナビゲーションを Android に移植すること
* 全ナビゲーション UI を Kotlin Multiplatform (KMP) 化すること
* ナビゲーション・スタックをクラウドに保存すること
* ナビゲーション・アナリティクスの導入
* ディープリンク、ユニバーサル・リンク、アプリケーションリンクを、初期バージョンの最優先とすること。実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-27を正本とします

## 責務 `{@navigation_spec:s-h004}`

ナビゲーション挙動、遷移先、経路、Back、ディープリンク意味論の正本とします。

## 非責務 `{@navigation_spec:s-h005}`

横断的な UI の状態は [`ui.md`](./ui.md)、Viewport は [`ui-viewport.md`](./ui-viewport.md)、画面構成は [`screen_spec.md`](./screen_spec.md)、操作経路は [`ux_flows_spec.md`](./ux_flows_spec.md)、目的は [`use_cases.md`](./use_cases.md)、ビジュアルは [`design_spec.md`](./design_spec.md)、層とネイティブ UI は [`architecture.md`](./architecture.md)、Kotlin Multiplatform (KMP) の HOW は [`kmp_spec.md`](./kmp_spec.md)、状態の分類・復元は [`application_state.md`](./application_state.md)、検証の種類は [`testing_spec.md`](./testing_spec.md) を正本とします。

## シナリオ分担 `{@navigation_spec:s-h006}`

| 問い | 正本 |
| --- | --- |
| 誰が何を達成するか | [`use_cases.md`](./use_cases.md) |
| どの状態をどの順で通るか | [`ux_flows_spec.md`](./ux_flows_spec.md) |
| その画面は何を出すか | [`screen_spec.md`](./screen_spec.md) |
| 行き先と戻り方 | 本仕様 |

## 基本方針 `{@navigation_spec:s-h007}`

ナビゲーションは、下記の二層に分離します。

* ナビゲーションのセマンティクス: Kotlin Multiplatform
* ナビゲーション UI/ナビゲーション・スタック: プラットフォーム・ネイティブ

## ナビゲーション・アーキテクチャー `{@navigation_spec:s-h008}`

Kotlin Multiplatform (KMP) 共有は、遷移先セマンティクス、経路、ディープリンク定義、ナビゲーション関連ドメイン・インテントです。初期バージョンでは、プラットフォーム・アダプタが SwiftUI ナビゲーションに接続します。Android 版の開発に着手したタイミングで、Android 側は Jetpack Compose ナビゲーションに接続します。時期は [`overview.md`](./overview.md) を正本とします。

## ネイティブ・ナビゲーションの原則 `{@navigation_spec:s-h009}`

初期バージョンの UI は、SwiftUI のみです。iOS/iPadOS では、SwiftUI ネイティブ・ナビゲーションを第一候補とします。

Android は、今後のターゲットです。Android 版の開発に着手したタイミングで、UI は「iOS/iPadOS: SwiftUI」と「Android: Jetpack Compose」に分けます。Android では、Jetpack Compose ネイティブ・ナビゲーションを第一候補とします。時期は [`overview.md`](./overview.md) を正本とします。

## ナビゲーション共有の原則 `{@navigation_spec:s-h010}`

Kotlin Multiplatform (KMP) で共有するのは、下記とします。ナビゲーション・コントローラやナビゲーション UI 自体を共有することは必須としません。

* 遷移先の意味
* 経路データ
* ナビゲーション・インテント
* ディープリンクのセマンティクス

## ナビゲーション UI の独立性 `{@navigation_spec:s-ui}`

下記は、プラットフォーム固有とします。

* NavigationStack
* NavigationSplitView
* TabView
* NavigationBar
* サイドバー
* ボトム・ナビゲーション
* Back ジェスチャ
* Back ボタン

## ナビゲーションのセマンティクス `{@navigation_spec:s-h012}`

ナビゲーション遷移先は、アプリケーション上の意味を持つ、識別子として定義します。

例:

* ダッシュボード
* PackageList
* PackageDetail
* 統計
* 設定
* About

## ナビゲーション・ヒエラルキー `{@navigation_spec:s-h013}`

基本的なナビゲーション・ヒエラルキー:

```text
S2J Package Dashboard
│
├── ダッシュボード
│
├── パッケージ
│   ├── 管理対象のパッケージ
│   ├── お気に入りのパッケージ
│   └── パッケージ詳細
│
├── 統計
│   └── パッケージ 統計
│
└── 設定
    └── About
```

## ルート遷移先 `{@navigation_spec:s-h014}`

アプリケーション起動時および復元失敗時のルート遷移先は、ダッシュボードを基本とします。復元対象は [`application_state.md`](./application_state.md)、表示内容は [`screen_spec.md`](./screen_spec.md) を正本とします。

## ルート・ナビゲーション `{@navigation_spec:s-h015}`

ルート・ナビゲーションは、アプリケーション全体の主要機能へのエントリー・ポイントを提供します。

## トップレベルの遷移先 `{@navigation_spec:s-h016}`

トップレベルの遷移先候補は、下記の通りです。ただし、UI 上で、常にすべての表示を必須としません。

* ダッシュボード
* パッケージ
* 統計
* 設定

## ダッシュボード `{@navigation_spec:s-h017}`

ダッシュボードは、アプリケーションのプライマリ・エントリー・ポイント / ルートのフォールバック遷移先とします。表示内容は、[`screen_spec.md`](./screen_spec.md) を正本とします。

## パッケージ・ナビゲーション `{@navigation_spec:s-h018}`

パッケージリストからパッケージを選択すると、パッケージ詳細にナビゲーションします。

表示内容は、[`screen_spec.md`](./screen_spec.md) を正本とします。

## 統計ナビゲーション `{@navigation_spec:s-h019}`

統計は、ダッシュボードまたはパッケージ詳細から、ナビゲーション可能とします。

## 設定 `{@navigation_spec:s-h020}`

設定は、アプリケーション・ユーザー設定 (Preference) および、アカウント/クレデンシャル (資格情報) 関連設定へのエントリー・ポイントとします。Packagist のクレデンシャル (資格情報) 節に進む実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。設定画面の残りの実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。初期バージョンの最優先ではありません。

## About `{@navigation_spec:s-about}`

About は、設定画面から開くアプリケーション情報です。表示できることの確認は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。表示内容は UC-32を正本とします。初期バージョンの最優先ではありません。

既存の [S2J About Window](https://github.com/stein2nd/s2j-about-window) を利用可能とします。

## ソースリスト `{@navigation_spec:s-h022}`

iPadOS 等でソースリストを利用する場合、既存の [S2J Source List](https://github.com/stein2nd/s2j-source-list) をナビゲーション・コンポーネントとして利用可能とします。

## ソースリストのセマンティクス `{@navigation_spec:s-h023}`

ソースリストのアイテムは、ナビゲーション遷移先またはナビゲーション・フィルターを表現します。

## ソースリストの例 `{@navigation_spec:s-h024}`

* 管理対象
* お気に入り
* 統計
* 設定

## iPhone ナビゲーション `{@navigation_spec:s-iphone}`

iPhone では、コンパクトな幅を前提とした、縦積みベースのナビゲーションを基本とします。

ダッシュボードからパッケージ詳細、パッケージ詳細から統計に進みます。

## iPhone (縦置き) `{@navigation_spec:s-iphone-2}`

縦置きでは、単一プライマリ・コンテンツを優先します。

## iPhone (横置き) `{@navigation_spec:s-iphone-3}`

横置きでも、コンテンツが Viewport 外に、意図せず隠れないことを保証します。

## iPad ナビゲーション `{@navigation_spec:s-ipad}`

iPad では、レギュラー幅を活用したスプリット・ビュー・ナビゲーションを、優先的に検討します。

Apple ヒューマン・インターフェース・ガイドライン (HIG) でも、iPadOS ではスプリット・ビューによって、複数階層を同時に表示する構成が想定されています。

(参考: [Split views | Apple Developer Documentation](https://developer.apple.com/design/human-interface-guidelines/split-views?changes=_6))

## iPad スプリット・ビュー `{@navigation_spec:s-ipad-2}`

基本構成:

```mermaid
block-beta
    columns 2

    block:A["ソースリスト"]
        columns 1
        A1["管理対象"]
        A2["お気に入り"]
        A3["統計"]
        A4["設定"]
    end

    block:B["コンテンツ"]
        columns 1
        B1["パッケージ詳細"]
    end
```

## iPad の3カラム・ナビゲーション `{@navigation_spec:s-ipad-3}`

必要に応じて、下図の3ペイン構成を利用可能とします。ソースリストの選択でパッケージリスト、パッケージリストの選択でパッケージ詳細を出します。

```mermaid
block-beta
    columns 3

    A1["ソースリスト"]
    A2["パッケージリスト"]
    A3["パッケージ詳細"]
```

## スプリット・ビューの幅 `{@navigation_spec:s-h031}`

各ペインの到達可能な最小幅は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「スプリット・ビューでペインを潰して、操作不能にしない」ことのみを定めます。

## スプリット・ビューの狭い状態 `{@navigation_spec:s-h032}`

ペインが狭くなりすぎる場合、無理に3ペインを維持しません。サイズクラスは、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## コンパクト・トランジション `{@navigation_spec:s-h033}`

サイズクラスは、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「コンパクトな幅でスプリット・ビューを、縦積みナビゲーションに折りたたむ」ことのみを定めます。

## `NavigationSplitView` `{@navigation_spec:s-navigationsplitview}`

SwiftUI では、iPadOS ナビゲーションに `NavigationSplitView` を利用可能とします。

## `NavigationSplitView` 選択 `{@navigation_spec:s-navigationsplitview-2}`

スプリット・ビューでは、現在選択されているアイテムを明確に表示します。

Apple ヒューマン・インターフェース・ガイドライン (HIG) でも、スプリット・ビューでは現在の選択を、各ペインで永続的にハイライト表示することが推奨されています。

(参考: [Split views | Apple Developer Documentation](https://developer.apple.com/design/human-interface-guidelines/split-views?changes=_6))

## 選択状態 `{@navigation_spec:s-h036}`

選択状態は、ナビゲーション状態として管理します。

## ナビゲーション状態 `{@navigation_spec:s-h037}`

ナビゲーション状態には、最低限、下記を含めます。

* 現在の遷移先
* 選択中のパッケージ
* 選択中のソース
* ナビゲーション・パス

## ナビゲーション状態の所有権 `{@navigation_spec:s-h038}`

ナビゲーション状態は、プラットフォーム・ナビゲーション層をプライマリ・オーナーとします。

## Kotlin Multiplatform (KMP) ナビゲーション状態 `{@navigation_spec:s-kotlin-multiplatform-kmp}`

KMP 共有ロジックがプラットフォーム・ナビゲーション・スタック自体を所有することは、必須としません。

## ナビゲーション・パス `{@navigation_spec:s-h040}`

* iOS: `NavigationPath` 等のネイティブ・メカニズムを利用可能とする。
* Android: `NavController`、バック・スタック等を利用可能とする。

## バック・スタック `{@navigation_spec:s-h041}`

バック・スタックは、プラットフォーム・ナビゲーション・フレームワークに委譲します。

## Back ナビゲーション `{@navigation_spec:s-back}`

Back 操作は、プラットフォーム・ネイティブ挙動を尊重します。

## iOS Back ジェスチャ `{@navigation_spec:s-ios-back}`

iOS では、ネイティブ Back ジェスチャを利用します。

## Android Back ジェスチャ `{@navigation_spec:s-android-back}`

Android では、システム Back ジェスチャ/Back ボタンを、ネイティブ・ナビゲーションに接続します。

## Back ボタン `{@navigation_spec:s-back-2}`

Back ボタンのビジュアル表現は、プラットフォーム UI に委ねます。

## Back 挙動 `{@navigation_spec:s-back-3}`

Back 操作は、直前のナビゲーション・コンテキストに戻ります。

## ルート Back `{@navigation_spec:s-back-4}`

ルート遷移先で Back 操作した場合の、プラットフォーム固有の挙動を尊重します。

## 上に戻る `{@navigation_spec:s-h048}`

Back と上に戻るを、必要に応じて、区別します。

## ナビゲーション・スタック復元 `{@navigation_spec:s-h049}`

アプリケーション再開時には、必要に応じて、ナビゲーション状態を復元可能とします。実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-26を正本とします。初期バージョンの最優先ではありません。

## 状態復元 `{@navigation_spec:s-h050}`

状態復元では、下記を復元候補とします。

* 現在の遷移先
* 選択中のパッケージ
* ナビゲーション・パス

## 状態復元と安全性 `{@navigation_spec:s-h051}`

存在しなくなったパッケージ等のナビゲーション状態を復元した場合、安全にダッシュボード等にフォールバック します。

## 削除されたパッケージ `{@navigation_spec:s-h052}`

ナビゲーション中のパッケージが、お気に入りから削除された場合でも、現在表示中のパッケージ詳細を、不必要に即座に閉じません。

## 無効な遷移先 `{@navigation_spec:s-h053}`

存在しない遷移先にナビゲーションしようとした場合、「Not Found」エラー、またはフォールバック遷移先に遷移します。

## ディープリンク `{@navigation_spec:s-h054}`

ディープリンクは、初期バージョンの最優先ではありません。実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-27を正本とします。v1.1または v1.2など、なるべく早い時期に実装します。それまでも、外部からパッケージ識別子を渡せるナビゲーション構造とします。

## ディープリンクの原則 `{@navigation_spec:s-h055}`

ディープリンクは、外部 URL を経路に変換し、遷移先に到達する構造で処理します。

## ディープリンクの例 `{@navigation_spec:s-h056}`

概念:

`s2jpackagedashboard://package/vendor/package` または `https://example.com/package/vendor/package` 等を、UC-27の実装時期に利用可能とします。時期は [ディープリンク](#ディープリンク) を正本とします。

## ディープリンクの経路 `{@navigation_spec:s-h057}`

ディープリンクの経路は、UI の具体的なビューではなく、セマンティックに遷移先を識別します。

## ディープリンク・パラメータ `{@navigation_spec:s-h058}`

パッケージの識別子等のリソース識別子を、経路パラメータとして利用可能とします。

## ディープリンク検証 `{@navigation_spec:s-h059}`

ディープリンクから受け取った識別子は、ドメイン・ルールに従って検証します。

## ディープリンク・エラー `{@navigation_spec:s-h060}`

存在しないパッケージへのディープリンクは、「Not Found」エラー、または「ダッシュボード」等に、適切にフォールバックします。

## 外部 URL `{@navigation_spec:s-url}`

外部 URL からアプリケーションを起動した場合、必要な遷移先までナビゲーションします。

## ユニバーサル・リンク `{@navigation_spec:s-h062}`

将来的に、iOS では、ユニバーサル・リンクを検討可能とします。

## Android アプリケーションリンク `{@navigation_spec:s-android}`

将来的に、Android では、アプリケーションリンクを検討可能とします。

## ナビゲーション経路 `{@navigation_spec:s-h064}`

経路は、遷移先とパラメータを表現します。

## 経路の例 `{@navigation_spec:s-h065}`

概念:

* `Dashboard`
* `PackageList(filter)`
* `PackageDetail(packageIdentifier)`
* `Statistics(packageIdentifier)`
* `Settings`
* `About`

## 経路の型安全性 `{@navigation_spec:s-h066}`

可能な限り、文字列のみで経路を表現しません。

## 共有の経路モデル `{@navigation_spec:s-h067}`

Kotlin Multiplatform (KMP) 共有ロジックでは、必要に応じて、直列化可能な経路モデルを定義します。

例:

* `DashboardRoute`
* `PackageListRoute`
* `PackageDetailRoute`
* `StatisticsRoute`
* `SettingsRoute`
* `AboutRoute`

## 経路と UI `{@navigation_spec:s-ui-2}`

経路は、具体的な UI コンポーネントを参照しません。

## 経路とドメイン `{@navigation_spec:s-h069}`

経路は、ドメイン・モデル自体をナビゲーション状態として保持しません。

## 識別子ベースのナビゲーション `{@navigation_spec:s-h070}`

パッケージ詳細へのナビゲーションでは、可能な限り、パッケージ・オブジェクト全体ではなく、下記のようにパッケージの識別子を渡します。

`PackageDetail(packageIdentifier)`

## ナビゲーション・データ `{@navigation_spec:s-h071}`

ナビゲーションに渡すデータは、最小限とします。

## 大量のナビゲーション・データ `{@navigation_spec:s-h072}`

ナビゲーション経路に大量の統計データを直接埋め込みません。

## パッケージ詳細のロード `{@navigation_spec:s-h073}`

パッケージ詳細は、識別子から必要なデータを、アプリケーション層経由で取得します。

## ナビゲーションとキャッシュ `{@navigation_spec:s-h074}`

ナビゲーション先のスクリーンは、キャッシュから既存データを取得可能とします。

## ナビゲーションとスナップショット `{@navigation_spec:s-h075}`

「統計の履歴」スクリーンは、スナップショット・リポジトリから 履歴データを取得します。

## ナビゲーションと認証 `{@navigation_spec:s-h076}`

認証が必要な遷移先には、必要に応じて、認証のフローを挟みます。

## 認証のフロー `{@navigation_spec:s-h077}`

認証が必要な遷移先では、クレデンシャル (資格情報) の有無に応じて、認証を挟みます。経路は、[`ux_flows_spec.md` の認証のフロー](./ux_flows_spec.md#認証のフロー) を正本とします。
本仕様は、「保護された遷移先と復帰先」だけを定義します。

## 認証後のリターン `{@navigation_spec:s-h078}`

認証完了後、元の遷移先に復帰可能とします。

## ナビゲーション・ガード `{@navigation_spec:s-h079}`

ナビゲーション・ガードは、必要な場合のみ使用します。

## ガードの原則 `{@navigation_spec:s-h080}`

ナビゲーション・ガードによって、ユーザーが意図したナビゲーションを不必要に阻害しません。

## 未保存の状態 `{@navigation_spec:s-h081}`

将来的に、編集機能を追加した場合、未保存の状態を持つスクリーンには、確認を提供します。

## モーダル・ナビゲーション `{@navigation_spec:s-h082}`

シート、ダイアログ、フルスクリーン・カバーは、通常のナビゲーション・スタックとは区別します。

## シート `{@navigation_spec:s-h083}`

シートは、補助的なタスクに利用します。

例:

* お気に入りの追加
* フィルター
* ソート
* パッケージの選択

## ダイアログ `{@navigation_spec:s-h084}`

ダイアログは、短い確認またはエラー通知に利用します。

## フルスクリーンのフロー `{@navigation_spec:s-h085}`

複数ステップからなる独立したタスクでは、フルスクリーンのフローを利用可能とします。

## 認証のモーダル `{@navigation_spec:s-h086}`

認証 UI は、必要に応じて、シート/フルスクリーンとして提供可能とします。

## ナビゲーションとモーダルの境界 `{@navigation_spec:s-h087}`

モーダルから通常ナビゲーション・スタックに、無秩序に遷移しません。

## タブ・ナビゲーション `{@navigation_spec:s-h088}`

複数のトップレベルの機能を、頻繁に切り替える必要がある場合、タブ・ナビゲーションを検討します。

## 初期タブ `{@navigation_spec:s-h089}`

タブ・ナビゲーションを採用する場合のプライマリ・タブは、[ルート遷移先](#ルート遷移先) を正本とします。

## iPhone タブ `{@navigation_spec:s-iphone-4}`

iPhone では、トップレベルのナビゲーションが多い場合に、タブバーを利用可能とします。

## iPad タブ `{@navigation_spec:s-ipad-4}`

iPad では、タブとサイドバーを、アダプティブに切り替え可能な構成を検討します。

Apple ヒューマン・インターフェース・ガイドライン (HIG) では、iPadOS のアダプティブ・サイドバー/タブ構成が、画面幅や画面回転に応じて変化できる、ナビゲーション・パターンとして示されています。

(参考: [Sidebars | Apple Developer Documentation](https://developer.apple.com/design/human-interface-guidelines/sidebars?changes=_6))

## タブ数 `{@navigation_spec:s-h092}`

タブを過剰に増やしません。

## タブのセマンティクス `{@navigation_spec:s-h093}`

タブは、ナビゲーション・スタックとは異なる、独立したトップレベルのコンテキストとして扱います。

## タブのバック・スタック `{@navigation_spec:s-h094}`

タブごとに、独立したナビゲーション状態を保持可能とします。

## タブの状態復元 `{@navigation_spec:s-h095}`

タブ切替後、各タブのナビゲーション状態を、可能な範囲で、維持します。

## Android ナビゲーション `{@navigation_spec:s-android-2}`

Android は、今後のターゲットです。初期バージョンの UI は、SwiftUI のみです。Android 版の開発に着手したタイミングで、Jetpack Compose ナビゲーション等のネイティブ・ナビゲーション機構を利用します。時期は [`overview.md`](./overview.md) を正本とします。

## Android ナビゲーション・グラフ `{@navigation_spec:s-android-3}`

Android 側では、遷移先とナビゲーション・グラフを明確に定義します。

## Android バック・スタック `{@navigation_spec:s-android-4}`

Android ナビゲーションでは、ネイティブバック・スタックを利用します。

## Android ディープリンク `{@navigation_spec:s-android-5}`

Android では、ディープリンク/アプリケーションリンクとの統合を可能とします。

## iOS ナビゲーション `{@navigation_spec:s-ios}`

iOS/iPadOS では、SwiftUI ナビゲーションをネイティブ・ナビゲーション層として利用します。

## iOS ナビゲーション・スタック `{@navigation_spec:s-ios-2}`

iPhone では、`NavigationStack` を基本候補とします。

## iPad ナビゲーション `{@navigation_spec:s-ipad-5}`

iPad では、`NavigationSplitView` を基本候補とします。

## ナビゲーション・コンテナ `{@navigation_spec:s-h103}`

ナビゲーション・コンテナは、スクリーン・コンテンツとは分離します。

## ナビゲーション・コーディネーター `{@navigation_spec:s-h104}`

必要に応じて、プラットフォーム固有のコーディネーターを導入します。

## コーディネーターの責務 `{@navigation_spec:s-h105}`

コーディネーターは、共有経路をネイティブ・ナビゲーションに変換します。

## コーディネーターの非目標 `{@navigation_spec:s-h106}`

コーディネーターに、ドメイン・ロジックを実装しません。

## 経路マッパー `{@navigation_spec:s-h107}`

プラットフォーム固有の経路マッパーを利用可能とします。共有経路を iOS/Android それぞれのナビゲーションに変換します。

## ナビゲーション・インテント `{@navigation_spec:s-h108}`

アプリケーションから UI にナビゲーション・インテントを通知する場合、セマンティックなインテントとして定義します。

例:

* `OpenPackage(packageIdentifier)`
* `OpenStatistics(packageIdentifier)`
* `OpenSettings`

## ナビゲーション・インテントの所有権 `{@navigation_spec:s-h109}`

ナビゲーション・インテントの発生元は、アプリケーション/プレゼンテーション層でもよいが、実際のナビゲーション・スタック操作は、プラットフォーム UI 層が担当します。

## ナビゲーション・イベント `{@navigation_spec:s-h110}`

例:

* `onPackageSelected`
* `onStatisticsSelected`
* `onSettingsSelected`
* `onAboutSelected`

## ナビゲーション・イベントの方向 `{@navigation_spec:s-h111}`

UI →プレゼンテーション→ナビゲーション・インテント→プラットフォーム・ナビゲーションを基本とします。

## ナビゲーションと ViewModel `{@navigation_spec:s-viewmodel}`

ViewModel は、「ナビゲーション・コントローラ自体を直接操作しない」を基本とします。

## ナビゲーション・コマンド `{@navigation_spec:s-h113}`

必要に応じて、`NavigationCommand` 等の抽象イベントを利用します。

## ナビゲーション・コマンドの例 `{@navigation_spec:s-h114}`

* `NavigateToPackage(packageIdentifier)`
* `NavigateToStatistics(packageIdentifier)`
* `NavigateBack`

## ナビゲーション・コマンドの実行 `{@navigation_spec:s-h115}`

ナビゲーション・コマンドは、プラットフォーム・ナビゲーション・アダプタが実行します。

## 循環型ナビゲーション `{@navigation_spec:s-h116}`

ナビゲーション・グラフに、意図しない循環型ナビゲーションを作りません。

## ヒエラルキーの深さ `{@navigation_spec:s-h117}`

ナビゲーション・ヒエラルキーは、可能な限り、浅く保ちます。

## サイドバーの深さ `{@navigation_spec:s-h118}`

サイドバーに、過剰なヒエラルキーを詰め込みません。

Apple ヒューマン・インターフェース・ガイドライン (HIG) でも、原則として、サイドバーは、2階層程度までを目安とし、より深いヒエラルキーではスプリット・ビュー等を検討することが推奨されています。

(参考: [Sidebars | Apple Developer Documentation](https://developer.apple.com/design/human-interface-guidelines/sidebars?changes=_6))

## パッケージのヒエラルキー `{@navigation_spec:s-h119}`

パッケージ・ナビゲーションでは、パッケージ群→パッケージ→統計程度を基本とします。

## ナビゲーションの `パン屑リスト` `{@navigation_spec:s-h120}`

モバイル UI では、デスクトップ的な「パン屑リスト」を常用しません。

## タイトル `{@navigation_spec:s-h121}`

ナビゲーション・タイトルは、現在のコンテキストを明確にします。

## パッケージのタイトル `{@navigation_spec:s-h122}`

パッケージ詳細では、パッケージ名をナビゲーション・タイトルとして利用可能とします。

## 統計のタイトル `{@navigation_spec:s-h123}`

統計では、対象パッケージを識別できるタイトルを表示します。

## 長いタイトル `{@navigation_spec:s-h124}`

長いパッケージ名でも、ナビゲーション・バーから、意図せずコンテンツを破壊しません。

## タイトルの衝突 `{@navigation_spec:s-h125}`

ツールバー/ナビゲーション・アイテムとタイトルが衝突しないようにします。

## 画面の向き `{@navigation_spec:s-h126}`

ナビゲーション・コンテナは、縦置き/横置きの変更に追従します。

## 画面の向き状態 `{@navigation_spec:s-h127}`

向き変更によって、現在の遷移先を不必要にリセットしません。

## オリエンテーション・トランジション `{@navigation_spec:s-h128}`

向き変更時の中間レイアウト禁止は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「向き変更で遷移先をリセットしない」ことのみを定めます。

## ナビゲーション・レイアウトの安定性 `{@navigation_spec:s-h129}`

ナビゲーション・バー/サイドバー/コンテンツが、画面回転時にジャンプしないようにします。レイアウト/到達可能性の要件は、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## Viewport `{@navigation_spec:s-viewport}`

到達可能性、スクロール到達、水平オーバーフロー、セーフエリアは、[`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「ナビゲーション UI の行き先と戻り方」だけを定義します。

## キーボード `{@navigation_spec:s-h131}`

物理キーボード利用時も、ナビゲーション・アクションが可能であることを考慮します。

## ポインタ (カーソル) `{@navigation_spec:s-h132}`

iPadOS/Android タブレットでは、ポインタ (カーソル) 操作を考慮します。

## アクセシビリティ `{@navigation_spec:s-h133}`

ナビゲーション要素には、適切なアクセシビリティ・ラベルを提供します。

## アクセシビリティの現在の状態 `{@navigation_spec:s-h134}`

現在選択されているナビゲーション・アイテムを、アクセシビリティでも識別可能とします。

## アクセシビリティの Back `{@navigation_spec:s-back-5}`

Back ナビゲーションを、アクセシビリティからも利用可能とします。

## アクセシビリティのディープリンク `{@navigation_spec:s-h136}`

ディープリンクによるナビゲーション後も、現在のコンテキストをアクセシビリティ・ツリーから理解できる構造とします。

## ローカライズ `{@navigation_spec:s-h137}`

ナビゲーション・ラベルは、ローカライズ対象とします。

## 経路の識別子 `{@navigation_spec:s-h138}`

経路の識別子自体は、ローカライズしません。

## アナリティクス `{@navigation_spec:s-h139}`

ナビゲーション・アナリティクスを導入する場合、ナビゲーション・イベントを観測可能な構造とします。

## プライバシー `{@navigation_spec:s-h140}`

ナビゲーション・アナリティクスに、不要なユーザーデータを含めません。

## パッケージの識別子 `{@navigation_spec:s-h141}`

ナビゲーション・イベントにパッケージの識別子を含める必要がある場合、セキュリティ/プライバシー仕様に従います。

## パフォーマンス `{@navigation_spec:s-h142}`

ナビゲーション遷移時に、不要なネットワーク・リクエストを発生させません。

## 事前読み込み `{@navigation_spec:s-h143}`

次の遷移先で必要なデータを、必要に応じて、事前読み込み可能とします。

## 事前読み込みの境界 `{@navigation_spec:s-h144}`

事前読み込みは、ナビゲーション層ではなく、アプリケーション/リポジトリ層で管理します。

## 遅延ロード `{@navigation_spec:s-h145}`

「パッケージ詳細」スクリーンは、必要なデータを遅延ロード可能とします。

## ナビゲーションのキャンセル `{@navigation_spec:s-h146}`

ナビゲーション中に不要となった非同期処理は、キャンセル可能とします。

## ナビゲーション中のエラー `{@navigation_spec:s-h147}`

ナビゲーション先のデータ・ロードに失敗した場合、ナビゲーション自体を必ずキャンセルする必要はありません。

例: パッケージ詳細でロードのあと、エラー + リトライを出す。

## オフラインのナビゲーション `{@navigation_spec:s-h148}`

オフライン時でも、キャッシュに存在する遷移先には、ナビゲーション可能とします。

## オフラインのパッケージ詳細 `{@navigation_spec:s-h149}`

オフライン時に表示可能なキャッシュがある場合、パッケージ詳細を表示します。

## オフラインの統計 `{@navigation_spec:s-h150}`

履歴スナップショットが存在する場合、オフラインでも統計を表示可能とします。

## Stale の遷移先 `{@navigation_spec:s-stale}`

Stale データを表示する場合、UI 上で適切に示します。

## ナビゲーションとリフレッシュ `{@navigation_spec:s-h152}`

ナビゲーションとリフレッシュを、独立した状態として扱います。

## ナビゲーション中のリフレッシュ `{@navigation_spec:s-h153}`

ナビゲーション中にリフレッシュが発生しても、ナビゲーション状態を、不必要にリセットしません。

## バックグラウンド更新 `{@navigation_spec:s-h154}`

バックグラウンド・スナップショット更新によって、現在のナビゲーション遷移先を、不必要に変更しません。

## パッケージの削除 `{@navigation_spec:s-h155}`

パッケージがリモートから削除された場合、現在表示中のパッケージ詳細について、適切なフォールバックを提供します。

## お気に入りの削除 `{@navigation_spec:s-h156}`

お気に入り解除によって、パッケージ詳細を自動的に閉じません。

## 管理対象の状態変更 `{@navigation_spec:s-h157}`

管理対象のパッケージの状態変化によって、ナビゲーション・スタックを自動リセットしません。

## ナビゲーション復元 `{@navigation_spec:s-h158}`

アプリケーション再起動後、可能な範囲で、最後のナビゲーション・コンテキストを復元します。

## コールドスタート `{@navigation_spec:s-h159}`

コールドスタートでは、原則として、ダッシュボードを初期遷移先とします。

ただし、有効なディープリンクがある場合は、ディープリンク遷移先を優先します。

## ウォームスタート `{@navigation_spec:s-h160}`

ウォームスタートでは、プラットフォームが保持するナビゲーション状態を、可能な範囲で、利用します。

## ディープリンクの優先順位 `{@navigation_spec:s-h161}`

優先順は、下記を基本とします。

1. ディープリンク
2. 復元されたナビゲーション状態
3. デフォルト・ダッシュボード

## 無効な、復元された状態 `{@navigation_spec:s-h162}`

復元したナビゲーション状態が、現在のデータモデルと矛盾する場合、安全な遷移先にフォールバックします。

## ナビゲーションのテスト `{@navigation_spec:s-h163}`

ナビゲーションは、下記の状態をテストします。

* 初期
* プッシュ
* ポップ
* 置換
* ディープリンク
* 復元
* 無効経路
* オフライン
* エラー

## iOS ナビゲーション・テスト `{@navigation_spec:s-ios-3}`

iOS では、SwiftUI ナビゲーションの実機/シミュレーター・テストを行います。

## Android ナビゲーション・テスト `{@navigation_spec:s-android-6}`

Android では、Compose ナビゲーションのテストを行います。

## Kotlin Multiplatform (KMP) 経路テスト `{@navigation_spec:s-kotlin-multiplatform-kmp-2}`

KMP 共有ロジックでは、経路の直列化、解析、検証をテスト可能とします。

## ディープリンク・テスト `{@navigation_spec:s-h167}`

下記をテストします。

* 有効パッケージ
* 無効パッケージ
* 不明経路
* 不正形式の識別子

## 画面の向きテスト `{@navigation_spec:s-h168}`

下記をテストします。

* 縦置き→横置き
* 横置き→縦置き

## スプリット・ビューテスト `{@navigation_spec:s-h169}`

iPad では、下記の各幅をテスト対象とします。

* コンパクト
* 中間
* レギュラー

Apple ヒューマン・インターフェース・ガイドライン (HIG) でも、iPadOS のスプリット・ビューは、ウィンドウ幅が流動的に変化することを前提として、複数の幅でナビゲーション可能であることを確認するよう求めています。

(参考: [Split views | Apple Developer Documentation](https://developer.apple.com/design/human-interface-guidelines/split-views?changes=_6))

## Viewport テスト `{@navigation_spec:s-viewport-2}`

Viewport の確認項目は [`ui-viewport.md` Viewport テストのマトリックス](./ui-viewport.md#viewport-テストのマトリックス) / [`ui-viewport.md` Viewport 受け入れ条件](./ui-viewport.md#viewport-受け入れ条件) を正本とします。
本仕様のテストでは、「到達不能な Back / 隠れているナビゲーション・アイテムがない」ことだけを確認します。

## ナビゲーションのリグレッション検出 `{@navigation_spec:s-h171}`

ナビゲーションの構造を変更した場合、主要ナビゲーションのフローをリグレッション・テストします。

## プライマリ・ナビゲーションのフロー `{@navigation_spec:s-h172}`

経路は、[`ux_flows_spec.md`](./ux_flows_spec.md) を正本とします。
本仕様のテストは、ダッシュボード→パッケージ→パッケージ詳細→統計と、そこからの Back が遷移先として到達可能であることだけを確認します。

## お気に入りのフロー `{@navigation_spec:s-h173}`

経路は、[`ux_flows_spec.md` お気に入りのパッケージのフロー](./ux_flows_spec.md#お気に入りのパッケージのフロー) を正本とします。
本仕様のテストは、ダッシュボード→お気に入り→パッケージ詳細→ Back が到達可能であることだけを確認します。

## 管理対象のフロー `{@navigation_spec:s-h174}`

経路は、[`ux_flows_spec.md` 管理対象のパッケージのフロー](./ux_flows_spec.md#管理対象のパッケージのフロー) を正本とします。
本仕様のテストは、ダッシュボード→管理対象→パッケージ詳細が到達可能であることだけを確認します。確認する時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-02を正本とします。管理対象は、タップや選択の対象とします。

## 設定のフロー `{@navigation_spec:s-h175}`

経路は、[`ux_flows_spec.md` 設定のフロー](./ux_flows_spec.md#設定のフロー) を正本とします。
本仕様のテストは、ダッシュボードから設定の Packagist のクレデンシャル (資格情報) 節に進み、Back でダッシュボードに戻れることを確認します。確認する時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。設定画面の残りに進む確認の時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。

## About のフロー `{@navigation_spec:s-about-2}`

経路は、[`ux_flows_spec.md` About のフロー](./ux_flows_spec.md#about-のフロー) を正本とします。
本仕様のテストは、ダッシュボード→設定→ About → Back が到達可能であることだけを確認します。確認する時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。

## ディープリンクのフロー `{@navigation_spec:s-h177}`

経路は、[`ux_flows_spec.md` ディープリンクのフロー](./ux_flows_spec.md#ディープリンクのフロー) を正本とします。
本仕様のテストは、外部リンクからパッケージ詳細に到達可能であることだけを確認します。確認する時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-27を正本とします。

## iPad ナビゲーションのフロー `{@navigation_spec:s-ipad-6}`

iPad では、ソースリスト、パッケージリスト、パッケージ詳細の同時表示をテストします。

## iPad 画面回転のフロー `{@navigation_spec:s-ipad-7}`

横置き↔縦置きの向き変更で、選択/遷移先/ナビゲーション状態を維持します。向き変更時のレイアウトは、[`ui-viewport.md`](./ui-viewport.md) を正本とします。

## Android Back のフロー `{@navigation_spec:s-android-back-2}`

Android では、システム Back ジェスチャ/Back ボタンによって、期待する遷移先に戻ることを確認します。

## コンポーネント連携 `{@navigation_spec:s-h181}`

ナビゲーション・コンポーネントと、[`component_spec.md`](./component_spec.md) で定義された UI コンポーネントを分離します。

## ナビゲーションとコンポーネント `{@navigation_spec:s-h182}`

ナビゲーションは、コンポーネントを直接生成する責務を持つが、コンポーネント内部にナビゲーション・ロジックを過剰に持ち込みません。

## ソースリスト連携 `{@navigation_spec:s-h183}`

[S2J Source List](https://github.com/stein2nd/s2j-source-list) からナビゲーション遷移先を選択可能とします。

## ソースリスト選択 `{@navigation_spec:s-h184}`

ソースリスト選択とナビゲーション遷移先を同期させます。

## 選択同期 `{@navigation_spec:s-h185}`

ソース選択とナビゲーション遷移先を双方向に同期し、一貫性を維持します。

## 選択復元 `{@navigation_spec:s-h186}`

ナビゲーション状態を復元した場合、ソースリストの選択も、可能な範囲で、復元します。

## 選択の無効 `{@navigation_spec:s-h187}`

現在選択されているパッケージが利用できなくなった場合、適切なフォールバック選択を設定します。

## ナビゲーションと About Window `{@navigation_spec:s-about-window}`

About UI は、通常のパッケージ・ナビゲーションとは異なる、アプリケーション情報のフローとして扱います。

## About プレゼンテーション `{@navigation_spec:s-about-3}`

[S2J About Window](https://github.com/stein2nd/s2j-about-window) を利用する場合、プラットフォーム・ネイティブのウィンドウ/シート等のプレゼンテーションの方法に従います。

## ナビゲーションと設定 `{@navigation_spec:s-h190}`

設定は、必要に応じて、階層型ナビゲーションを利用します。

## 設定の深さ `{@navigation_spec:s-h191}`

設定のナビゲーションの深さを、可能な限り、浅くします。

## ナビゲーションとデザイン `{@navigation_spec:s-h192}`

ナビゲーションのビジュアル・デザインは、[`design_spec.md`](./design_spec.md) を「信頼できる情報源 (SoT)」とします。

## ナビゲーションと UI `{@navigation_spec:s-ui-3}`

ナビゲーション挙動は、本仕様を正本とします。
横断的な UI の状態の表示は [`ui.md`](./ui.md)、Viewport は [`ui-viewport.md`](./ui-viewport.md) を正本とします。

## ナビゲーションとコンポーネント `{@navigation_spec:s-h194}`

ナビゲーション・コンポーネント境界は、[`component_spec.md`](./component_spec.md) と整合させます。

## ナビゲーションと Kotlin Multiplatform (KMP) `{@navigation_spec:s-kotlin-multiplatform-kmp-3}`

KMP 共有ナビゲーション・モデルは、[`kmp_spec.md`](./kmp_spec.md) と整合させます。

## ナビゲーションとドメイン `{@navigation_spec:s-h196}`

ナビゲーションが扱うリソース識別子は、[`models_spec.md`](./models_spec.md) と整合させます。

## ナビゲーションとセキュリティ `{@navigation_spec:s-h197}`

認証/クレデンシャル (資格情報) 関連ナビゲーションは [`authentication_spec.md`](./authentication_spec.md) および [`security_spec.md`](./security_spec.md) に従います。

## ナビゲーションとキャッシュ `{@navigation_spec:s-h198}`

オフライン/Stale ナビゲーションは、[`cache_spec.md`](./cache_spec.md) と整合させます。

## ナビゲーションとストレージ `{@navigation_spec:s-h199}`

ナビゲーション状態の永続化は、[`storage_spec.md`](./storage_spec.md) と整合させます。

## ナビゲーションと統計 `{@navigation_spec:s-h200}`

統計の遷移先は、[`statistics_spec.md`](./statistics_spec.md) の 指標のセマンティクスを変更しません。

## ナビゲーション API `{@navigation_spec:s-api}`

ナビゲーション API は、下記の概念を基本とします。

* `Destination`
* `Route`
* `NavigationIntent`
* `NavigationState`

### `Destination` `{@navigation_spec:s-destination}`

遷移先は、ユーザーが到達可能なアプリケーション・コンテキストを表現します。

### `Route` `{@navigation_spec:s-route}`

Route は、遷移先を識別するデータを表現します。

### `NavigationIntent` `{@navigation_spec:s-navigationintent}`

`NavigationIntent` は、「どこに移動したいか」を表現します。

### `NavigationState` `{@navigation_spec:s-navigationstate}`

`NavigationState` は、「現在どこにいるか」を表現します。

## ナビゲーション・コントローラ `{@navigation_spec:s-h206}`

ナビゲーション・コントローラは、プラットフォーム UI 層の責務とします。

## 共有ナビゲーション・モデル `{@navigation_spec:s-h207}`

Kotlin Multiplatform (KMP) 共有ロジックでは、必要に応じて、下記のみを提供します。

* `Route`
* `Destination`
* `NavigationIntent`
* DeepLink パーサー

## プラットフォーム・アダプタ `{@navigation_spec:s-h208}`

プラットフォーム・アダプタは、共有経路をネイティブ・ナビゲーションに変換します。

## SwiftUI アダプタ `{@navigation_spec:s-swiftui}`

iOS/iPadOS では、Kotlin Multiplatform (KMP) 経路を SwiftUI NavigationStack / NavigationSplitView に接続します。

## Compose アダプタ `{@navigation_spec:s-compose}`

Android では、Kotlin Multiplatform (KMP) 経路を Compose ナビゲーションに接続します。

## 共有ナビゲーション・コントローラなし `{@navigation_spec:s-h211}`

iOS/Android 間でナビゲーション・コントローラを共有しません。

## UI の依存関係なし `{@navigation_spec:s-ui-4}`

共有ナビゲーション・モデルは、下記に依存しません。

* SwiftUI
* Compose
* UIKit
* Android SDK

## ネイティブ UX `{@navigation_spec:s-ux}`

プラットフォーム固有の、下記を尊重します。

* Back ジェスチャ
* 遷移
* ナビゲーション・バー
* タブバー
* サイドバー
* スプリット・ビュー

## iOS v26考慮事項 `{@navigation_spec:s-ios-v26}`

iOS v26では、ネイティブ SwiftUI ナビゲーションを優先的に利用します。

特にナビゲーション UI については、システムが提供する最新のビジュアル/インタラクションを利用可能な構造を維持します。

## リキッドグラス `{@navigation_spec:s-h215}`

iOS v26のリキッドグラス等のシステム・ナビゲーションの外観を、必要に応じて、ネイティブ SwiftUI ナビゲーションに委譲します。

Kotlin Multiplatform (KMP) 共有ロジックが、ナビゲーション UI 外観を制御しません。

## Android Material `{@navigation_spec:s-android-material}`

Android では、Material デザイン/Android プラットフォーム UX と整合するナビゲーションを利用します。

## プラットフォーム横断型の一貫性 `{@navigation_spec:s-h217}`

下記は、プラットフォーム間で統一するものです。

* 遷移先の意味
* 経路の意味
* ナビゲーションのヒエラルキー
* リソース識別子
* ディープリンクのセマンティクス

## プラットフォームの違い `{@navigation_spec:s-h218}`

下記は、プラットフォーム間で差異を許容するものです。

* ナビゲーション UI
* 遷移
* Back ジェスチャ
* サイドバー
* タブバー
* スプリット・ビュー
* ナビゲーション・バー

## ナビゲーション契約 `{@navigation_spec:s-h219}`

ナビゲーション・コンポーネントは、下記の契約を満たします。

* 遷移先は、到達可能
* Back は、予測可能
* 選択は、視認可能
* 状態は、復元可能
* Viewport は、有効
* アクセシビリティは、サポート対象

## 到達不能な遷移先なし `{@navigation_spec:s-h220}`

ナビゲーション・グラフ上に存在する遷移先は、通常操作または明確なディープリンクから到達可能であること。

## 行き詰まりなし `{@navigation_spec:s-h221}`

ナビゲーションのフローが、意図せず行き詰まりになりません。

## 予測可能性 `{@navigation_spec:s-h222}`

同じユーザー・アクションは、同じナビゲーションのセマンティクスを提供します。

## ナビゲーション履歴 `{@navigation_spec:s-h223}`

ナビゲーション履歴は、ユーザーが期待する Back 挙動を提供できるよう管理します。

## ナビゲーション・グラフ `{@navigation_spec:s-h224}`

ダッシュボードから、管理対象/お気に入りに進みます。管理対象とお気に入りからパッケージ詳細、パッケージ詳細から統計に進みます。管理対象の取得と、Packagist のクレデンシャル (資格情報) 節に進む実装時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-02と UC-16を正本とします。設定画面の残りに進む実装時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。About は設定画面から開き、表示できることの確認も UC-31を正本とします。初期バージョンの最優先ではありません。

## ネストしたナビゲーション `{@navigation_spec:s-h225}`

必要に応じて、機能単位で、ネストしたナビゲーションを利用可能とします。

## 機能ナビゲーション `{@navigation_spec:s-h226}`

パッケージ機能は、PackageList → PackageDetail →統計。

## ナビゲーションの分離 `{@navigation_spec:s-h227}`

機能ナビゲーションは、他機能のバック・スタックを、不必要に破壊しません。

## マルチスタック `{@navigation_spec:s-h228}`

タブ・ナビゲーションを採用した場合、タブごとのナビゲーション・スタックを独立して保持可能とします。

## 縦積みリセット `{@navigation_spec:s-h229}`

タブ再選択時の縦積みリセット等は、プラットフォーム UX に従って設計します。

## ナビゲーション・パフォーマンス `{@navigation_spec:s-h230}`

ナビゲーション開始時に、不要な重い処理を、同期実行しません。

## 初期レンダリング `{@navigation_spec:s-h231}`

ナビゲーション先の初期 UI を、可能な限り、早く表示します。

## ナビゲーション後のロード `{@navigation_spec:s-h232}`

データ・ロードの見え方は、[`ui.md`](./ui.md) を正本とします。
本仕様は、「ナビゲーション完了をデータ完了まで待たない」ことのみを定めます。

## 空白ナビゲーションなし `{@navigation_spec:s-h233}`

ナビゲーション後に、意味のない真っ白なスクリーンを長時間表示しません。

## ナビゲーションの失敗 `{@navigation_spec:s-h234}`

ナビゲーション自体が失敗した場合、ユーザーに明確なフォールバックを提供します。

## ナビゲーションのログ記録 `{@navigation_spec:s-h235}`

デバッグ・ビルドでは、ナビゲーション・イベントをログ可能とします。

## 本番環境のログ記録 `{@navigation_spec:s-h236}`

本番環境では、機密情報をナビゲーション・ログに出力しません。

## 経路のログ記録 `{@navigation_spec:s-h237}`

経路パラメータに、クレデンシャル (資格情報) /Secret を含めません。

## セキュリティ境界 `{@navigation_spec:s-h238}`

ナビゲーション経路に、下記を含めません。

* パスワード
* API Token
* リフレッシュ Token
* Secret

## ディープリンク・セキュリティ `{@navigation_spec:s-h239}`

外部ディープリンクのインプットを信頼しません。

## ディープリンクの検証 `{@navigation_spec:s-h240}`

ディープリンク・パラメータを必ず検証してから利用します。

## URL 漏洩 `{@navigation_spec:s-url-2}`

クレデンシャル (資格情報) を URL に含めません。

## ナビゲーション・アナリティクスのプライバシー `{@navigation_spec:s-h242}`

ナビゲーション・アナリティクスを導入する場合、ユーザー識別子等の扱いは、プライバシー仕様に従います。

## ナビゲーション・テスト・マトリックス `{@navigation_spec:s-h243}`

検証の種類は [`testing_spec.md`](./testing_spec.md)、Viewport/基準端末は [`ui-viewport.md`](./ui-viewport.md) を正本とします。
本仕様は、「各サイズで遷移先に到達可能である」ことだけを確認します。

## 基準端末 `{@navigation_spec:s-h244}`

初期リファレンス・デバイスは、[`ui-viewport.md` 基準端末](./ui-viewport.md#基準端末) を正本とします。

## 画面の向きマトリックス `{@navigation_spec:s-h245}`

向きおよびウィンドウ幅の組み合わせは、[`ui-viewport.md` Viewport テストのマトリックス](./ui-viewport.md#viewport-テストのマトリックス) を正本とします。
本仕様のテストでは、「ナビゲーションが、各サイズで到達可能である」ことだけを確認します。

## ナビゲーション・リグレッションのチェックリスト `{@navigation_spec:s-h246}`

検証の種類は [`testing_spec.md`](./testing_spec.md)、到達可能性は [`ui-viewport.md`](./ui-viewport.md)、復元対象は [`application_state.md`](./application_state.md) を正本とします。
本仕様は、「ナビゲーション変更時に、ルート/リスト/詳細/統計/Back が到達可能である」ことだけを確認します。Packagist のクレデンシャル (資格情報) 節に進む確認の時期は [`use_cases.md` 優先順位-1](./use_cases.md#優先順位-1) の UC-16を正本とします。設定画面の残りと、設定画面から開く About の確認時期は [`use_cases.md` 優先順位-2](./use_cases.md#優先順位-2) の UC-31を正本とします。ディープリンクの確認時期は UC-27を正本とします。

## 最終的なアーキテクチャー `{@navigation_spec:s-h247}`

層とネイティブ・ナビゲーションの置き場所は、[`architecture.md`](./architecture.md) を正本とします。
本仕様の構造は、[ナビゲーション・アーキテクチャー](#ナビゲーションアーキテクチャー) を正本とします。

## 最終原則 `{@navigation_spec:s-h248}`

ナビゲーションの意味は共有し、体験はプラットフォームに合わせます。共有対象 (経路/遷移先/インテント/ディープリンク意味論) と ネイティブ・スタックの置き場所は [`architecture.md`](./architecture.md) および [ナビゲーション・アーキテクチャー](#ナビゲーションアーキテクチャー) を正本とします。
