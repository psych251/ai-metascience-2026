#!/usr/bin/env bash
# Publish analysis.qmd to https://mcfrank.quarto.pub/psych251-metascience-2026 (id in _publish.yml).
# Renders a copy with separate resource files: the single-file version is too large to upload.
# Needs QUARTO_PUB_AUTH_TOKEN, or an earlier `quarto publish quarto-pub` sign-in on this computer.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cp -r "$here"/{analysis.qmd,R,data,manifest.csv,deviations.md,_publish.yml} "$tmp"
cd "$tmp"
sed 's/embed-resources: true/embed-resources: false/' "$here/analysis.qmd" > analysis.qmd
quarto render analysis.qmd
quarto publish quarto-pub analysis.qmd --no-render --no-prompt --no-browser
