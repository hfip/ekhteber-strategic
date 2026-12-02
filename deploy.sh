#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="/root/ekhteber_strategic.html"
[ -f "$SRC" ] || SRC="/tmp/opencode/ekhteber_strategic.html"
cp "$SRC" "$DIR/index.html"
cd "$DIR"
git add index.html
git commit -m "Update page $(date +%F)" || true
git push origin main
echo "Published: https://hfip.github.io/ekhteber-strategic/"
