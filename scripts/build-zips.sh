#!/usr/bin/env bash
# Build upload-ready zips for claude.ai (Customize -> Skills). Output: dist/<skill>.zip
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist && rm -f dist/*.zip
for s in storm-research storm-roles storm-learn; do
  zip -qr "dist/$s.zip" "$s" -x '*.DS_Store'
  echo "built dist/$s.zip"
done
