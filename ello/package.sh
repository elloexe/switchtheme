#!/usr/bin/env bash
# Packs Ello's SD-card zip from a finished build (docker-build.sh leaves it in dist/frontend).
# Usage: ello/package.sh <source tree with dist/frontend> <output dir>
set -euo pipefail
SRC="$(cd "$1" && pwd)"; OUT="$(mkdir -p "$2" && cd "$2" && pwd)"
HERE="$(cd "$(dirname "$0")" && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

cp -r "$SRC/dist/frontend/atmosphere" "$SRC/dist/frontend/switch" "$STAGE/"
# Ello's wallpapers, where Settings > Look > Background and the lock screen look for them.
mkdir -p "$STAGE/config/CardsNX/backgrounds"
cp "$HERE"/backgrounds/*.jpg "$STAGE/config/CardsNX/backgrounds/"
# GPL-3.0: the license and where the source is, beside the program.
cp "$SRC/LICENSE" "$STAGE/switch/CardsNX/LICENSE.txt"
cp "$HERE/SD-README.txt" "$STAGE/switch/CardsNX/ELLO-README.txt"
# Extra apps Ello ships as they are (ello/fetch-apps.sh; GPL-3.0, see THIRD_PARTY_NOTICES.md).
cp -r "$HERE"/extras/switch/. "$STAGE/switch/"

test -s "$STAGE/switch/CardsNX/bin/menu/main"
test -s "$STAGE/atmosphere/contents/0100000000001000/exefs.nsp" || test -d "$STAGE/atmosphere/contents/0100000000001000"
rm -f "$OUT/Ello-SD.zip"
(cd "$STAGE" && zip -qr -X "$OUT/Ello-SD.zip" atmosphere switch config)

# Optional: a Hekate boot logo (720x1280, rotated as Hekate wants). Not in the SD zip.
if command -v convert >/dev/null; then
  X="$(mktemp -d)"; mkdir -p "$X/bootloader"
  # Hekate: a 1280x720 picture turned 90 degrees counter-clockwise (720x1280), 32-bit BMP.
  convert "$HERE/backgrounds/Ello Logo.jpg" -resize 1280x720! -rotate -90 -alpha set \
    -define bmp:format=bmp4 "$X/bootloader/bootlogo.bmp"
  rm -f "$OUT/Ello-hekate-bootlogo.zip"
  (cd "$X" && zip -qr -X "$OUT/Ello-hekate-bootlogo.zip" bootloader)
  rm -rf "$X"
fi
ls -la "$OUT"
