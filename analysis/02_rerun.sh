#!/usr/bin/env bash
# Render one project's report, unmodified, from a clean copy of its pinned commit, and record
# whether it ran. Usage: 02_rerun.sh <project>   (all: see README.md)
# Writes $OUT/<project>/{status,log.txt,replication-report.html}; nothing in the clone changes.
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
CACHE="${CACHE:-$here/cache}"; OUT="${OUT:-$here/rerun}"; LIMIT="${LIMIT:-3600}"
p="$1"; work="$OUT/$p/work"
rm -rf "$OUT/$p"; mkdir -p "$work"
git -C "$CACHE/$p" archive HEAD | tar -x -C "$work" --exclude='tutor/*' --exclude='lib/*'
start=$(date +%s)
(cd "$work/writeup" && timeout "$LIMIT" quarto render replication-report.qmd --to html) > "$OUT/$p/log.txt" 2>&1
code=$?
[ -f "$work/writeup/replication-report.html" ] && cp "$work/writeup/replication-report.html" "$OUT/$p/"
echo "$p,$code,$(( $(date +%s) - start ))" > "$OUT/$p/status"
