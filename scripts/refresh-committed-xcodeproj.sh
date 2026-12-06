#!/usr/bin/env bash
# xcodebuild が書き換える project.pbxproj / 共有 .xcscheme を、正本 project.yml へ戻す。
# Git 追跡対象の s2j-package-dashboard.xcodeproj と .swiftfpm をコミット前提で安定させる。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

npm run --silent xcode:generate

echo "info: XcodeGen で s2j-package-dashboard.xcodeproj（共有スキーム含む）を project.yml から再生成しました"