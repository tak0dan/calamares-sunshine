#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
module="$root/modules/sunshinestars"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
moc=$(command -v qt6-moc || printf '%s' /usr/lib/qt6/moc)
"$moc" -I"$module" "$module/StarMap.h" -o "$tmp/moc_StarMap.cpp"
g++ -std=c++17 -fPIC -I"$module" "$root/tests/starmap-filter-ui.cpp" "$module/StarMap.cpp" \
  "$tmp/moc_StarMap.cpp" $(pkg-config --cflags --libs Qt6Widgets Qt6Test) -o "$tmp/starmap-filter-ui"
QT_QPA_PLATFORM=offscreen "$tmp/starmap-filter-ui"
