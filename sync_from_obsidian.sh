#!/usr/bin/env bash
set -euo pipefail
SRC="/Users/lindy/Vault/MyObsidian/Blog"
DST="/Users/lindy/Vault/Projects/chase-yuan-blog/src/content/blog"
MEDIA_SRC="$SRC/media"
MEDIA_DST="/Users/lindy/Vault/Projects/chase-yuan-blog/public/media"

mkdir -p "$SRC" "$DST" "$MEDIA_SRC" "$MEDIA_DST"
rsync -a --delete --include='*.md' --exclude='*' "$SRC/" "$DST/"
rsync -a --delete "$MEDIA_SRC/" "$MEDIA_DST/"
echo "Synced Obsidian Blog/ (*.md + media/) -> chase-yuan-blog"
