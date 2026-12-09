#!/usr/bin/env bash
set -euo pipefail
cd "/Users/lindy/Vault/Projects/chase-yuan-blog"
bash ./sync_from_obsidian.sh
npx astro build
git add -A
if git diff --cached --quiet; then
  echo "No new changes to publish."
else
  MSG="${1:-Publish blog update $(date '+%Y-%m-%d %H:%M')}"
  git commit -m "$MSG"
  git push origin main
  echo "Pushed to GitHub -> https://chase-yuan.github.io will update in ~30s."
fi
