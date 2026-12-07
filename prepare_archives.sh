#!/usr/bin/env bash
# Unpack the original computation archives (archives/*.zip) into archives/extracted/
# in the layout expected by geometry/, exterior_recheck/ and figures/.
# Usage (from the top folder of the deposit): ./prepare_archives.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
A="$HERE/archives"
mkdir -p "$A/extracted"
cd "$A/extracted"
unzip -q -o ../KR_V68IL_M4_FIX3_PORTABLE.zip
for d in k22 k23 k24 k8 k17 k12 m4; do
  mkdir -p "$d"; unzip -q -o kr_il_$d/*.zip -d "$d"
done
mkdir -p ffix && unzip -q -o kr_il_f_fix1/*.zip -d ffix
mkdir -p "$HERE/exterior_recheck/root"
cp kr_il_f_fix1/*.zip kr_il_k8/*.zip kr_il_k17/*.zip "$HERE/exterior_recheck/root/"
echo "archives unpacked into archives/extracted"
