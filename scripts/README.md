# scripts/ — S2J Package Dashboard (iOS / iPadOS)

Cozy Brew 由来の運用スクリプトを **iOS / iPadOS** 向けに読み替えています。定数の正本は [`ios-app-config.sh`](./ios-app-config.sh) です。

## フォルダ構成 (Cozy Brew との対応)

| Cozy Brew | 本リポジトリ |
| --- | --- |
| `CozyBrewApp/` | `S2JPackageDashboardApp/` |
| `CozyBrewApp/Assets.xcassets/` | 同左 |
| `CozyBrewApp/Resources/LICENSE.txt` | `S2JPackageDashboardApp/Resources/LICENSE.txt` |
| `CozyBrewApp/Resources/ACKNOWLEDGEMENTS.md` | 同左 (`ack:generate` で更新) |
| `Sources/CozyBrewCore/` 等 | `Sources/S2JPackageDashboardCore/` |
| `Sources/.../en.lproj` (UI モジュール内) | `S2JPackageDashboardApp/Resources/en.lproj` (当面は App バンドル) |

## macOS → iOS の主な差分

| スクリプト | macOS (Cozy Brew) | iOS (本リポ) |
| --- | --- | --- |
| `install-applications.sh` | `/Applications` に ditto | 起動中 **Simulator** に `simctl install` |
| `package-release-zip.sh` | `…-macOS.zip` | `…-iOS-Simulator.zip` |
| `verify-single-instance-policy.sh` | `LSMultipleInstancesProhibited` 等 | `@main` / `platform: iOS` / iPhone+iPad |
| `build:release` | `platform=macOS` | `iphonesimulator` + `generic/platform=iOS Simulator` |

## よく使う npm コマンド

* `npm run version:sync` — `package.json` → `project.yml` (`S2JPackageDashboard-iOS`)
* `npm run lint:swift` — SwiftLint / Format / Periphery + iOS ポリシー
* `npm run build:release` — Release ビルド (Simulator)
* `npm run test:local` — コア `swift test` + Xcode プロジェクト ( scheme は `S2JPackageDashboard-iOS` )
* `npm run l10n:check-ja` / `l10n:sync-ja` — `Resources/*.lproj/Localizable.strings`
* `npm run ack:init` / `ack:doctor` / `ack:generate` — OSS 謝辞 (`PackageDashboardApp/Resources/ACKNOWLEDGEMENTS.md`)

### Acknowledgements (iOS 向け)

`@s2j/acknowledgements` の **`ios-app`** preset (v0.1.20 以降) が `Release-iphonesimulator` と `xcode.sdk: iphonesimulator` でシミュレーター向け `.app` を解決します。リポジトリは DerivedData を `build/DerivedData` に置くため、`ack.config.json` の `xcode.appPath` で `PackageDashboard.app` を指します。

* `npm run ack:generate` — Release ビルド → `s2j-acknowledgements generate` → `sync-ack-host-from-package.mjs`
* `npm run ack:generate:skip-build` — 既存 `.app` がある前提で generate のみ

ONOT 形式の Markdown が `PackageDashboardApp/Resources/ACKNOWLEDGEMENTS.md` に出力され、S2J About Window の謝辞表示に使います。

### リリース commit に含めるパス

`xcodebuild` は `project.pbxproj` / 共有 `.xcscheme` を書き換えるため、ビルド後は [`refresh-committed-xcodeproj.sh`](./refresh-committed-xcodeproj.sh) で **project.yml** から再生成します (`install-applications.sh --build*` と `release-milestones.sh` の該当マイルストーンから自動実行)。

[`check-release-working-tree.sh`](./check-release-working-tree.sh) が、`s2j-package-dashboard.xcodeproj` / `.swiftfpm` / `ACKNOWLEDGEMENTS.md` などの未コミット差分を表示します。`npm run release:before-tag-push` は `--require-clean` で差分があると停止します。

App Store / TestFlight 用の **archive / ipa** は別途 Xcode または CI で署名付きビルドが必要です (現状の zip は Simulator 配布向け)。