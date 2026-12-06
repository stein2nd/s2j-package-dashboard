#!/usr/bin/env bash
# iOS / iPadOS: アプリエントリと project.yml のプラットフォーム契約を確認する。
# macOS 向け LSMultipleInstancesProhibited / SingleInstanceLaunchGuard は対象外。
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"
# shellcheck source=ios-app-config.sh
source "$REPO_ROOT/scripts/ios-app-config.sh"

APP_SWIFT="$S2J_APP_SWIFT_ENTRY"
PROJECT_YML="project.yml"

require_file() {
  if [[ ! -f "$1" ]]; then
    echo "ERROR: missing $1"
    exit 1
  fi
}

require_file "$APP_SWIFT"
require_file "$PROJECT_YML"

grep -q "type: application" "$PROJECT_YML" || {
  echo "ERROR: application ターゲットがありません ($PROJECT_YML)"
  exit 1
}

grep -q "platform: iOS" "$PROJECT_YML" || {
  echo "ERROR: platform: iOS が $PROJECT_YML にありません"
  exit 1
}

grep -q 'TARGETED_DEVICE_FAMILY: "1,2"' "$PROJECT_YML" || {
  echo "ERROR: iPhone / iPad (TARGETED_DEVICE_FAMILY 1,2) が project.yml にありません"
  exit 1
}

grep -q '@main' "$APP_SWIFT" || {
  echo "ERROR: @main が $APP_SWIFT にありません"
  exit 1
}

grep -q 'struct PackageDashboardApp: App' "$APP_SWIFT" || {
  echo "ERROR: PackageDashboardApp が $APP_SWIFT にありません"
  exit 1
}

echo "OK: iOS app entry and project platform policy ($S2J_APP_SWIFT_DIR)"