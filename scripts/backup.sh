#!/bin/bash
# Every hour, back up any changed files in the vault to the user's own private GitHub repo.
# Called by launchd. Does nothing if nothing changed.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO"

# Don't push until the user has set up their own repo (origin still points at the template)
url="$(git remote get-url origin 2>/dev/null || true)"
if [ -z "$url" ] || echo "$url" | grep -q "chiukaun/life-zen"; then
  echo "No backup repo of your own set up yet, skipping"; exit 0
fi

git add -A
if git diff --cached --quiet; then
  exit 0
fi
git commit -q -m "Auto backup $(date '+%Y-%m-%d %H:%M')"
git push -q origin HEAD
