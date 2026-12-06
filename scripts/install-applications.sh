#!/usr/bin/env bash
# Release ビルド済み PackageDashboard.app を起動中の iOS シミュレーターへインストールする。
# (macOS の /Applications への ditto は iOS では使わない。)
#
# Usage:
#   ./scripts/install-applications.sh              # install のみ (build/DerivedData に .app がある前提)
#   ./scripts/install-applications.sh --build        # Release ビルド → simctl install
#   ./scripts/install-applications.sh --build-only   # Release ビルドのみ
#   ./scripts/install-applications.sh --build --clean
#   ./scripts/install-applications.sh --src /path/to/PackageDashboard.app
#   ./scripts/install-applications.sh --udid <simulator-udid>
#
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
# shellcheck source=ios-app-config.sh
source "$ROOT/scripts/ios-app-config.sh"

PROJECT="$S2J_XCODE_PROJECT"
SCHEME="$S2J_SCHEME"
CONFIGURATION="Release"
DERIVED_DATA="${DERIVED_DATA:-$ROOT/build/DerivedData}"
# xcodebuild -sdk iphonesimulator → .../Release-iphonesimulator/
PRODUCT_NAME="$S2J_APP_PRODUCT"
DEFAULT_SRC="$DERIVED_DATA/Build/Products/${CONFIGURATION}-iphonesimulator/$PRODUCT_NAME"
SIM_UDID="${SIMULATOR_UDID:-}"
DO_BUILD=false
BUILD_ONLY=false
DO_INSTALL=true
DO_CLEAN=false
SRC=""

usage() {
  sed -n '3,11p' "$0" | sed 's/^# \{0,1\}//'
  echo ""
  echo "環境変数: DERIVED_DATA, SIMULATOR_UDID (未指定時は booted シミュレーター)"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --build) DO_BUILD=true ;;
    --build-only)
      DO_BUILD=true
      BUILD_ONLY=true
      DO_INSTALL=false
      ;;
    --clean) DO_CLEAN=true ;;
    --src)
      shift
      SRC="${1:?--src requires a path}"
      ;;
    --udid)
      shift
      SIM_UDID="${1:?--udid requires a value}"
      ;;
    -h|--help|help)
      usage
      exit 0
      ;;
    *)
      echo "不明な引数: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

if [[ "$DO_BUILD" == true ]]; then
  if [[ "$DO_CLEAN" == true ]]; then
    echo "== clean (derivedDataPath: $DERIVED_DATA) =="
    rm -rf "$DERIVED_DATA"
  fi
  echo "== Release ビルド ($S2J_XCODE_DESTINATION, derivedDataPath: $DERIVED_DATA) =="
  npm run --silent xcode:generate
  xcodebuild build \
    -project "$PROJECT" \
    -scheme "$SCHEME" \
    -configuration "$CONFIGURATION" \
    -sdk "$S2J_SDK" \
    -destination "$S2J_XCODE_DESTINATION" \
    -derivedDataPath "$DERIVED_DATA" \
    CODE_SIGNING_ALLOWED=NO
  "$ROOT/scripts/refresh-committed-xcodeproj.sh"
fi

if [[ -z "$SRC" ]]; then
  if [[ -d "$DEFAULT_SRC" ]]; then
    SRC="$DEFAULT_SRC"
  elif [[ -d "$DERIVED_DATA/Build/Products/$CONFIGURATION/$PRODUCT_NAME" ]]; then
    SRC="$DERIVED_DATA/Build/Products/$CONFIGURATION/$PRODUCT_NAME"
  else
    SRC="$DEFAULT_SRC"
  fi
fi

if [[ ! -d "$SRC" ]]; then
  cat >&2 <<EOF
エラー: Release .app が見つかりません:
  $SRC

次のいずれかを試してください:
  npm run build:release
  npm run install:applications -- --build
EOF
  exit 1
fi

if [[ "$DO_INSTALL" != true ]]; then
  echo "OK: Release 成果物: $SRC"
  exit 0
fi

if [[ -z "$SIM_UDID" ]]; then
  SIM_UDID="$(xcrun simctl list devices booted | awk -F '[()]' '/Booted/{print $2; exit}')"
fi

if [[ -z "$SIM_UDID" ]]; then
  echo "エラー: 起動中のシミュレーターがありません。Simulator を起動するか --udid を指定してください。" >&2
  exit 1
fi

echo "== シミュレーターへインストール =="
echo "  from: $SRC"
echo "  udid: $SIM_UDID"
xcrun simctl install "$SIM_UDID" "$SRC"

echo "OK: シミュレーター ($SIM_UDID) に $PRODUCT_NAME をインストールしました。"