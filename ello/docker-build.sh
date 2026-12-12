#!/bin/bash
# Runs inside devkitpro/devkita64. /src = source tree, /out = output dir.
set -ex
export HOMENX_BUILD=${HOMENX_BUILD:-1}
if ! command -v xmake >/dev/null; then
  apt-get update -qq && apt-get -y -qq install curl gcc g++ zip unzip zstd cmake python3 git >/dev/null
  curl -fsSL --retry 5 --retry-all-errors --retry-delay 3 https://xmake.io/shget.text -o /tmp/xm.sh && bash /tmp/xm.sh dev || true
  export PATH=$HOME/.local/bin:$PATH
  command -v xmake >/dev/null || { echo "xmake could not be installed" >&2; exit 1; }
fi
export PATH=$HOME/.local/bin:$PATH
export XMAKE_ROOT=y
cd /src
git config --global --add safe.directory '*'
printf '#pragma once\n#define HOMENX_BUILD "build %s"\n' "$HOMENX_BUILD" > projects/common/include/switchu/build_number.hpp
xmake repo -u --root || true
dkp-pacman -S --noconfirm --needed switch-ffmpeg || true
mkdir -p romfs/bin
[ -s romfs/bin/sphaira.nro ] || { curl -fsSL -o /tmp/sphaira.zip https://github.com/ITotalJustice/sphaira/releases/download/1.0.8/sphaira.zip && unzip -p /tmp/sphaira.zip switch/sphaira/sphaira.nro > romfs/bin/sphaira.nro; }
xmake f --yes -p cross -m release -a aarch64 --toolchain=devkita64 --root
mkdir -p build/cards-romfs
[ -s build/cards-romfs/gametdb.tsv ] || python3 tools/make_gametdb_index.py build/cards-romfs/gametdb.tsv || echo "GameTDB skipped"
git log -60 --no-merges --date=short --pretty=format:'%ad%x09%s' | awk -F '\t' '$2 !~ /^Revert/' > build/cards-romfs/updates.txt || true
xmake build -j$(nproc) --root HomeNX-Loader
mkdir -p projects/menu/src/generated
python3 tools/embed_loader.py build/cross/aarch64/release/HomeNX-Loader.nro projects/menu/src/generated/loader_nro.inc
xmake build -j$(nproc) --root
echo BUILD_OK
# ---- Package (mirrors upstream CI "Package install layout") ----
rm -rf dist/frontend
xmake install -o dist/frontend --root
D=dist/frontend
test -s $D/atmosphere/contents/4200000000484D59/exefs.nsp
mkdir -p $D/switch/CardsNX/bin
cp build/cross/aarch64/release/HomeNX-Loader.nro $D/switch/CardsNX/bin/homenx-loader.nro
cp romfs/bin/sphaira.nro $D/switch/CardsNX/bin/sphaira.nro
mv $D/switch/NXToggle/NXToggle.nro $D/switch/CardsNX/bin/homenx-toggle.nro
mv "$D/switch/Homebrew Manager/Homebrew Manager.nro" $D/switch/CardsNX/bin/homebrew-manager.nro
# (the app is titled "Ello", so xmake installs it as switch/Ello/Ello.nro)
mv $D/switch/Ello/Ello.nro $D/switch/CardsNX/bin/cardsnx.nro
rm -rf $D/switch/Ello $D/switch/NXToggle $D/switch/HomeNX-Loader "$D/switch/Homebrew Manager"
mkdir -p $D/switch/CardsNX/cards
cp -r build/cards-romfs/. $D/switch/CardsNX/cards/
echo "build $HOMENX_BUILD" > $D/switch/CardsNX/homenx-build.txt
echo "v$(tr -d '[:space:]' < VERSION)" > $D/switch/CardsNX/homenx-version.txt
test -s $D/switch/CardsNX/bin/menu/main
test -s $D/switch/CardsNX/bin/cardsnx.nro
echo PACKAGE_OK
