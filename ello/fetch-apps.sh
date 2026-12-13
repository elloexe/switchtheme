#!/usr/bin/env bash
# Downloads the apps Ello ships unmodified (GPL-3.0; sources: THIRD_PARTY_NOTICES.md) into
# ello/extras/switch/CardsNX/apps, checked against the hashes they were tested with.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)/extras/switch/CardsNX/apps"
mkdir -p "$DIR"
get() { # name url sha256
  local out="$DIR/$1"
  if [ -f "$out" ] && echo "$3  $out" | sha256sum -c --quiet 2>/dev/null; then return; fi
  curl -fsSL --retry 5 --retry-all-errors -o "$out.part" "$2"
  echo "$3  $out.part" | sha256sum -c --quiet
  mv "$out.part" "$out"
}
get Goldleaf.nro https://github.com/XorTroll/Goldleaf/releases/download/1.2.1/Goldleaf.nro \
  4f05301db5d090d79bf04503af7e1eca587a60709c626e7e67f9e57b2fcc0017
get Switch-NewPipe.nro https://github.com/mirusu400/switch-newpipe/releases/latest/download/switch_newpipe.nro \
  45d1ada00b63c1ad2ed8b6b3c4e64eb084420af6c6adf04094d1af3d7a79b9b7
