#!/usr/bin/env bash
# Clone OpenCode ở đúng tag trong base-tag vào .upstream/opencode.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TAG="$(tr -d '[:space:]' < "$ROOT/base-tag")"
DEST="${1:-$ROOT/.upstream/opencode}"
UPSTREAM="https://github.com/anomalyco/opencode.git"

if [ -d "$DEST/.git" ]; then
  echo "Đã có $DEST. Xóa thư mục đó nếu muốn clone lại."
  exit 0
fi

mkdir -p "$(dirname "$DEST")"
git clone --branch "$TAG" "$UPSTREAM" "$DEST"
echo "Đã clone OpenCode $TAG vào $DEST"
