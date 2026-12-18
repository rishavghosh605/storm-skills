#!/usr/bin/env bash
# Build upload-ready zips for claude.ai (Customize -> Skills). Output: dist/<skill>.zip
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist && rm -f dist/*.zip
for d in */SKILL.md; do
  s="${d%/SKILL.md}"
  zip -qr "dist/$s.zip" "$s" -x '*.DS_Store'
  echo "built dist/$s.zip"
done
