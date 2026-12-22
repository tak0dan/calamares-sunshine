#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
module="$root/modules/sunshinestars"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
cat >"$tmp/bin/curl" <<'EOF'
#!/bin/sh
exit "${SUNSHINE_TEST_CURL_EXIT:-7}"
EOF
chmod +x "$tmp/bin/curl"
moc=$(command -v qt6-moc || printf '%s' /usr/lib/qt6/moc)
"$moc" -I"$module" "$module/StarMap.h" -o "$tmp/moc_StarMap.cpp"
g++ -std=c++17 -fPIC -I"$module" "$root/tests/starmap-filter-ui.cpp" "$module/StarMap.cpp" \
  "$tmp/moc_StarMap.cpp" $(pkg-config --cflags --libs Qt6Widgets Qt6Test) -o "$tmp/starmap-filter-ui"
for status in 7 0; do
  SUNSHINE_TEST_CURL_EXIT=$status SUNSHINE_TEST_NETWORK_AVAILABLE=$(( status == 0 )) \
    PATH="$tmp/bin:$PATH" QT_QPA_PLATFORM=offscreen "$tmp/starmap-filter-ui"
done
