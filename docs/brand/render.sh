#!/usr/bin/env bash
# Render the SVGs in this directory to 2x PNGs with headless Chromium.
# Usage: CHROME=/path/to/chromium docs/brand/render.sh
set -euo pipefail

cd "$(dirname "$0")"
chrome="${CHROME:-/Applications/Chromium.app/Contents/MacOS/Chromium}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

render() {
  local name="$1" w="$2" h="$3"
  printf '<html><body style="margin:0"><img src="file://%s/%s.svg" width="%s" height="%s"></body></html>' \
    "$PWD" "$name" "$w" "$h" >"$tmp/$name.html"
  "$chrome" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
    --default-background-color=00000000 --window-size="$w,$h" --allow-file-access-from-files \
    --screenshot="$PWD/$name.png" "file://$tmp/$name.html" 2>/dev/null
}

render banner 1280 360
render social-preview 1280 640
