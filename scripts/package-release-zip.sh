#!/usr/bin/env bash
# Release ビルド済み .app を配布用 zip にまとめる (iOS Simulator 向け)。
#
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
# shellcheck source=ios-app-config.sh
source "$ROOT/scripts/ios-app-config.sh"

DERIVED_DATA="${DERIVED_DATA:-$ROOT/build/DerivedData}"
CONFIGURATION="Release"
PRODUCT_NAME="$S2J_APP_PRODUCT"
DISPLAY_APP="$S2J_DISPLAY_APP"
SRC="${RELEASE_APP_SRC:-$DERIVED_DATA/Build/Products/${CONFIGURATION}-iphonesimulator/$PRODUCT_NAME}"
if [[ ! -d "$SRC" ]]; then
  SRC="$DERIVED_DATA/Build/Products/$CONFIGURATION/$PRODUCT_NAME"
fi
STAGING="$ROOT/build/release-asset"
VERSION="$(node -p "require('./package.json').version")"
ZIP="$ROOT/build/${S2J_ZIP_PREFIX}-${VERSION}-${S2J_ZIP_SUFFIX}.zip"

if [[ ! -d "$SRC" ]]; then
  cat >&2 <<EOF
error: Release .app が見つかりません:
  $SRC

先に npm run build:release を実行してください。
EOF
  exit 1
fi

rm -rf "$STAGING"
mkdir -p "$STAGING"
ditto "$SRC" "$STAGING/$DISPLAY_APP"
rm -f "$ZIP"
ditto -c -k --sequesterRsrc --keepParent "$STAGING/$DISPLAY_APP" "$ZIP"
ls -lh "$ZIP"
echo "OK: $ZIP"