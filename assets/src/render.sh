#!/bin/bash
# Re-renders every README image from the HTML files in this folder. Needs Chrome, macOS sips and a network connection (Google Fonts).
set -euo pipefail
cd "$(dirname "$0")"
src="$PWD"; out="$(cd .. && pwd)"; tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

shot() { # html, width, height, scale, output png
  "$chrome" --headless=new --hide-scrollbars --allow-file-access-from-files --default-background-color=00000000 \
    --force-device-scale-factor="$4" --virtual-time-budget=8000 --user-data-dir="$tmp/profile" \
    --screenshot="$5" --window-size="$2,$3" "file://$src/$1.html" 2>/dev/null
}
jpeg() { sips -s format jpeg -s formatOptions 85 "$tmp/$1.png" --out "$out/$1.jpg" >/dev/null; }

shot banner-light 1280 460 2 "$out/banner-light.png"
shot banner-dark 1280 460 2 "$out/banner-dark.png"
shot localloop 1280 600 2 "$tmp/localloop.png"; jpeg localloop
shot islam2go 800 800 1.5 "$tmp/islam2go.png"; jpeg islam2go
shot daiary 800 800 1.5 "$tmp/daiary.png"; jpeg daiary
shot icon 160 160 1 "$out/apps/loopstudio-portal.png"
