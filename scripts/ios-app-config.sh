# shellcheck shell=bash
# S2J Package Dashboard (iOS / iPadOS) — npm / shell スクリプト共通の定数。
# macOS アプリ向け Cozy Brew 由来スクリプトを iOS 向けに読み替えるときの正本。

readonly S2J_PLATFORM="ios"
readonly S2J_XCODE_PROJECT="s2j-package-dashboard.xcodeproj"
readonly S2J_SCHEME="PackageDashboardApp"
readonly S2J_APP_TARGET="PackageDashboardApp"
readonly S2J_APP_PRODUCT="PackageDashboard.app"
readonly S2J_APP_EXECUTABLE="PackageDashboard"
readonly S2J_DISPLAY_APP="S2J Package Dashboard.app"
readonly S2J_APP_SWIFT_DIR="PackageDashboardApp"
readonly S2J_APP_SWIFT_ENTRY="PackageDashboardApp/PackageDashboardApp.swift"
readonly S2J_NOTICE_PRODUCT_NAME="S2J Package Dashboard"
readonly S2J_ZIP_PREFIX="S2J-Package-Dashboard"
readonly S2J_ZIP_SUFFIX="iOS-Simulator"
# Release .app の導出先 (iphonesimulator)
readonly S2J_XCODE_DESTINATION="${S2J_XCODE_DESTINATION:-generic/platform=iOS Simulator}"
readonly S2J_SDK="${S2J_SDK:-iphonesimulator}"