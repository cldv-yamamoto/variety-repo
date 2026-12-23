#!/usr/bin/env bash
set -euo pipefail

SRC="${1:?usage: backup.sh <src> [dest]}"
DEST="${2:-$HOME/backups}"
STAMP=$(date +%Y%m%d-%H%M%S)

mkdir -p "$DEST"
tar -czf "$DEST/$(basename "$SRC")-$STAMP.tar.gz" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "✔ backup created: $DEST/$(basename "$SRC")-$STAMP.tar.gz"

# 7日より古いバックアップを削除
find "$DEST" -name '*.tar.gz' -mtime +7 -delete
