#!/usr/bin/env bash
# package-release-zip.sh の成果物を、同バージョンの GitHub Release に添付する。
#
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
# shellcheck source=ios-app-config.sh
source "$ROOT/scripts/ios-app-config.sh"

VERSION="$(node -p "require('./package.json').version")"
TAG="${1:-v$VERSION}"
ZIP="$ROOT/build/${S2J_ZIP_PREFIX}-${VERSION}-${S2J_ZIP_SUFFIX}.zip"

if ! command -v gh >/dev/null 2>&1; then
  echo "error: gh (GitHub CLI) が PATH にありません" >&2
  exit 127
fi

if [[ ! -f "$ZIP" ]]; then
  echo "error: zip がありません: $ZIP (npm run release:package-zip を先に実行)" >&2
  exit 1
fi

if ! gh release view "$TAG" >/dev/null 2>&1; then
  cat >&2 <<EOF
error: GitHub Release $TAG が見つかりません。
先に git push と gh release create $TAG を完了してください。
EOF
  exit 1
fi

gh release upload "$TAG" "$ZIP" --clobber
echo "OK: uploaded $(basename "$ZIP") to $TAG"