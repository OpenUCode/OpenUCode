#!/usr/bin/env bash
# Áp toàn bộ patch theo thứ tự core -> terminal -> desktop.
# Dùng: bash scripts/apply-patches.sh [thư-mục-opencode]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-$ROOT/.upstream/opencode}"

if [ ! -d "$TARGET/.git" ]; then
  echo "Không tìm thấy bản OpenCode ở $TARGET."
  echo "Chạy trước: bash scripts/clone-upstream.sh"
  exit 1
fi

shopt -s nullglob
PATCHES=(
  "$ROOT"/patches/core/*.patch
  "$ROOT"/patches/terminal/*.patch
  "$ROOT"/patches/desktop/*.patch
)

if [ ${#PATCHES[@]} -eq 0 ]; then
  echo "Chưa có tệp .patch nào trong patches/."
  exit 0
fi

git -C "$TARGET" -c user.name="OpenUCode" -c user.email="openucode@localhost" am --3way "${PATCHES[@]}"
echo "Đã áp ${#PATCHES[@]} patch."
