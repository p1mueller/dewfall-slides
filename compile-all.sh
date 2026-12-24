#!/usr/bin/env bash
# Compile example.typ for every style combination x light/dark.
#
# Style dimensions (see `dewfall-theme`):
#   title/section style (kept in sync, like the theme's `new-section.style:
#   auto` default): simple | ruled | filled
#   header.style:    dots | dots-filled | list | list-filled | simple
#
# Output: build/example-<title>-<header>-<light|dark>.pdf  (3 x 5 x 2 = 30).
# Trim the arrays below to compile a subset.
set -euo pipefail

cd "$(dirname "$0")"

OUT=build
mkdir -p "$OUT"

STYLES=(simple ruled filled)
HEADER_STYLES=(dots dots-filled list list-filled simple)

# One line per combination: "style header dark"
{
  for t in "${STYLES[@]}"; do
    for h in "${HEADER_STYLES[@]}"; do
      printf '%s %s false\n' "$t" "$h"
      printf '%s %s true\n' "$t" "$h"
    done
  done
} | xargs -P "$(nproc)" -L 1 bash -c '
  set -euo pipefail
  t=$1 h=$2 d=$3
  if [ "$d" = true ]; then mode=dark; else mode=light; fi
  out="build/example-$t-$h-$mode.pdf"
  typst compile example.typ "$out" \
    --input "title-style=$t" \
    --input "header-style=$h" \
    --input "section-style=$t" \
    --input "dark=$d"
  echo "compiled $out"
' _

echo "done: $(ls "$OUT"/*.pdf | wc -l) PDFs in $OUT/"