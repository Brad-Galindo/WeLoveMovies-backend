#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
OUT="$(pwd)/Fallen_Reapers_Chapter_Book.pdf"
HTML="$(pwd)/book.html"
DIR="$(mktemp -d /tmp/fr-chrome.XXXXXX)"

timeout 25s google-chrome \
  --headless \
  --disable-gpu \
  --no-sandbox \
  --disable-dev-shm-usage \
  --user-data-dir="$DIR" \
  --no-pdf-header-footer \
  --virtual-time-budget=8000 \
  --print-to-pdf="$OUT" \
  "file://${HTML}" || true

rm -rf "$DIR"

if [[ ! -s "$OUT" ]]; then
  echo "PDF was not created" >&2
  exit 1
fi

echo "Wrote $OUT"
ls -la "$OUT"
