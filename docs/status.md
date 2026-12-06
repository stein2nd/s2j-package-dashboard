# S2J Package Dashboard — 実装状況

| 項目 | 内容 |
| --- | --- |
| 最終更新 | 2026-12-05 |
| アプリケーション版 (正本) | `package.json` → **0.0.6** — 開発中の変更は [CHANGELOG.md](../CHANGELOG.md) `unreleased` |

---

## 概要 `{@status:s-h001}`

本ドキュメントは **現時点の実装スナップショット** を一ヵ所で確認するための索引です。タスク本文、受け入れ条件の定義、仕様の正本は持ちません。

## 目的 `{@status:s-h002}`

* モジュール別の完了度と、**今フォーカスすべき未了** を短時間で把握する。
* **100% 完了条件チェックリスト** で Must 範囲を `[x]` / `[ ]` として追跡する。
* 仕様書・コードを開く前の「どこまでできているか」の入口にする。

## 非目的 `{@status:s-h003}`

* ユースケースごとのタスク状態の定義 ([`docs_mod/implementation.md`](../docs_mod/implementation.md) の役割)。
* Packagist / GitHub API 契約の詳細 (各 `docs/*_spec.md` の役割)。
* 完了した initiative の長期アーカイブ (必要なら `CHANGELOG.md` と Git tag を参照)。

## 正本との関係 `{@status:s-h004}`

| トピック | 正本 |
| --- | --- |
| 実装時期・ユースケース優先順位 | [use_cases.md](use_cases.md) |
| 進行中 initiative のタスク一覧 | [docs_mod/implementation.md](../docs_mod/implementation.md) |
| 自動テストの生出力 | [docs_mod/test-results.md](../docs_mod/test-results.md) |
| プロダクト定義、MVP 範囲 | [overview.md](overview.md)、[spec.md](spec.md) |
| アーキテクチャー・層 | [architecture.md](architecture.md) |
| CI ジョブ・ワークフロー | [cicd.md](cicd.md) |
| リリース条件 | [release.md](release.md) |

**運用:** マイルストーン完了やユースケースの状態が変わったときに、本ファイルの **最終更新** と機能一覧・チェックリストを更新し、[docs_mod/implementation.md](../docs_mod/implementation.md) と整合させます。

**完了条件列:** `[x]` = 満たし済み、`[ ]` = 未。実装％は当該§の `[x]` 数 ÷ 全項目数 (ゲート外を除く)。ユースケース行の **2/13** は「一部完了」を1件として数えた概算です (厳密な完了は `[x]` のみ)。

## 機能一覧 `{@status:s-h005}`

| 機能名 | 実装済み/未実装 | 実装％ | 完了条件 (100%) |
| --- | --- | --- | --- |
| 仕様 (`docs/`) | 確定 | 100 | [§仕様・ドキュメント](#status-spec-docs) (12/12) |
| リポジトリ基盤 (npm / Lint) | 実装済み | 100 | [§リポジトリ基盤](#status-repo-base) (6/6) |
| Swift Package / Xcode (Must) | 実装済み | 86 | [§SPM、Xcode](#status-spm-base) (6/7) |
| S2JPackageDashboardCore (Must) | 一部 | 57 | [§コア](#status-core) (4/7) |
| iOS アプリケーション・シェル (Must) | 一部 | 57 | [§iOS シェル](#status-app-shell) (4/7) |
| `優先順位-1` ユースケース | 進行中 | 15 | [§優先順位-1](#status-uc-p1) (0/13、[implementation.md](../docs_mod/implementation.md) で UC-01 / UC-21は一部完了) |
| CI、ローカル品質 | 実装済み | 88 | [§CI、品質](#status-ci) (7/8) |

**現状:** 初期 iOS SwiftUI シェル、ローカル JSON 永続化、`LoadDashboardUseCase` (UC-01の骨子)、サイドバーと各画面プレースホルダーまで。Packagist 認証 (UC-16)、パッケージ一覧・詳細・統計は未着手。**次フォーカス:** UC-16→ UC-02 (管理対象パッケージ取得) を [use_cases.md 優先順位-1](use_cases.md#優先順位-1) に沿って実装する。

**チェックリスト合計 (上表の Must 骨格):** 構造 **39/47** ≈ **83%** (ユースケース **13** 件は別途 **15%** 概算)。

## 100% 完了条件チェックリスト `{@status:s100}`

[S2J CozyBrew `docs/status.md`](https://github.com/stein2nd/s2j-cozy-brew/blob/main/docs/status.md) / [S2J CLI Manager `docs/status.md`](https://github.com/stein2nd/s2j-cli-manager/blob/main/docs/status.md) 同型。検証は `npm run lint:docs` / `npm run lint:swift` / GitHub Actions (`swift-test.yml`、`docs-lint.yml`) を正本とする。

<a id="status-spec-docs"></a>

### 仕様・ドキュメント `{@status:s-h007}`

* [x] [specs.md](specs.md) 仕様索引
* [x] [overview.md](overview.md)
* [x] [architecture.md](architecture.md)
* [x] [use_cases.md](use_cases.md)
* [x] [status.md](status.md) 実装状況の入口と本チェックリスト
* [x] [spec.md](spec.md) 統合の見取り図
* [x] [cicd.md](cicd.md) と `.github/workflows/` の同期
* [x] [testing_spec.md](testing_spec.md)
* [x] [release.md](release.md)
* [x] [docs_mod/implementation.md](../docs_mod/implementation.md) タスク一覧
* [x] [docs_mod/test-results.md](../docs_mod/test-results.md) テスト結果の枠
* [x] GitHub Actions `docs-lint.yml` (`npm run lint:docs`)
* [x] `npm run docs:heading-tags` ([scripts/apply-heading-tags.py](../scripts/apply-heading-tags.py))

<a id="status-repo-base"></a>

### リポジトリ基盤 `{@status:s-h008}`

* [x] `package.json` / `package-lock.json`
* [x] `.textlintrc.json` + `lint:docs`
* [x] `.swiftlint.yml` / `.swift-version` (6.3) / `.periphery.yml`
* [x] `npm run lint:swift` / `format:swift` / `lint:build` / `analyze:swift`
* [x] `project.yml` + [Package.swift](../Package.swift)
* [x] `npm run xcode:generate` (XcodeGen)

<a id="status-spm-base"></a>

### Swift Package / Xcode (Must) `{@status:s-swift-package-xcode-must}`

正本: [architecture.md](architecture.md)、[ios_spec.md](ios_spec.md)、[Package.swift](../Package.swift)

* [x] `Package.swift` — iOS v17+ (iPadOS 含む)、`swift-tools-version` v6.3
* [x] `S2JPackageDashboardCore` + `S2JPackageDashboardCoreTests`
* [x] `xcodegen generate` + `S2JPackageDashboard-iOS` スキーム
* [x] `AppIcon.appiconset` (XcodeGen `--app-icon AppIcon`、CI ビルド)
* [x] ユニットテスト `TEST_HOST` = `S2JPackageDashboard.app`
* [x] `npm run lint:build` (iOS Simulator、署名オフ)
* [ ] `Info.plist` / マーケティングバージョンの一元同期スクリプト (CozyBrew 型の `version:sync` は未導入)

<a id="status-core"></a>

### S2JPackageDashboardCore (Must) `{@status:s-s2jpackagedashboardcore-must}`

正本: [models_spec.md](models_spec.md)、[domain_rules.md](domain_rules.md)、[storage_spec.md](storage_spec.md)

* [x] ドメイン型 (`PackageName`、`MyPackage`、`Favorite`、`DashboardSnapshot` 等)
* [x] `LoadDashboardUseCase` (UC-01のローカル読込)
* [x] `LocalDataStore` + `FileLocalDataStore` / インメモリ実装
* [x] `ConnectivityMonitoring` プロトコル
* [ ] Packagist API アダプタ ([api-packagist.md](api-packagist.md))
* [ ] キャッシュ、TTL ([cache_spec.md](cache_spec.md))
* [ ] GitHub API アダプタ ([api-github.md](api-github.md))

<a id="status-app-shell"></a>

### iOS アプリケーション・シェル (Must) `{@status:s-ios-must}`

正本: [screen_spec.md](screen_spec.md)、[navigation_spec.md](navigation_spec.md)、[ux_flows_spec.md](ux_flows_spec.md)

* [x] `@main` + `AppEnvironment.live()`
* [x] `RootView` / `NavigationSplitView` / `AppSection`
* [x] `DashboardView` + `DashboardViewModel` (空ダッシュボード・ローカル JSON)
* [x] パッケージ / 統計 / 設定のプレースホルダー画面
* [ ] Packagist 認証 UI + Keychain (UC-16、[authentication_spec.md](authentication_spec.md))
* [ ] パッケージリスト・検索・詳細 (UC-03〜05)
* [ ] 統計画面 (UC-10〜13)

<a id="status-uc-p1"></a>

### `優先順位-1` ユースケース `{@status:s-h012}`

正本: [use_cases.md 優先順位-1](use_cases.md#優先順位-1)、[docs_mod/implementation.md](../docs_mod/implementation.md)

* [ ] UC-01: ダッシュボードを表示する (一部: 空状態・ローカルのみ)
* [ ] UC-16: Packagist 認証を設定する
* [ ] UC-02: 管理対象のパッケージを取得する
* [ ] UC-03: パッケージリストを表示する
* [ ] UC-04: パッケージを検索する
* [ ] UC-05: パッケージ詳細を表示する
* [ ] UC-10: 統計を表示する
* [ ] UC-11: 統計期間を変更する
* [ ] UC-12: 統計をリフレッシュする
* [ ] UC-13: 履歴統計を表示する
* [ ] UC-21: ローカルデータを表示する (一部: ファイル永続化・読込)
* [ ] UC-22: オフライン・データを利用する
* [ ] UC-33: エラーから復旧する

<a id="status-ci"></a>

### CI、ローカル品質 `{@status:s-ci}`

正本: [cicd.md](cicd.md)

* [x] GitHub Actions `swift-test.yml` (`test-macos` / `test-ios` / `build-release`)
* [x] GitHub Actions `docs-lint.yml`
* [x] Codecov best-effort (`codecov-action@v6`、`handle_no_reports_found`)
* [x] Node.js v24向けアクション (`upload-artifact@v6` 等)
* [x] `npm run lint:swift` (SwiftLint / SwiftFormat / Periphery)
* [x] `npm run analyze:swift`
* [x] macOS 上 `swift test --enable-code-coverage`
* [ ] `scripts/test-local.sh` — CI 同等のローカル一括実行 (プレースホルダーのみ)