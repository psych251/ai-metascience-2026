#!/usr/bin/env bash
# Clone every project in manifest.csv and check out its pinned commit.
# Clones go to $CACHE (default analysis/cache, which is gitignored: about 1 GB in all).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
CACHE="${CACHE:-$here/cache}"
mkdir -p "$CACHE"
export GIT_LFS_SKIP_SMUDGE=1 GIT_TERMINAL_PROMPT=0
python3 -I -c 'import csv, sys
for r in csv.DictReader(open(sys.argv[1])): print(r["project"], r["commit"])' "$here/manifest.csv" |
while read -r project commit; do
  [ -d "$CACHE/$project/.git" ] || git clone -q "https://github.com/psych251/$project" "$CACHE/$project"
  git -C "$CACHE/$project" checkout -q --detach "$commit"
  echo "$project $(git -C "$CACHE/$project" rev-parse --short HEAD)"
done
