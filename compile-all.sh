#!/usr/bin/env bash
# Compile example.typ for every style combination x light/dark, for each
# given palette.
#
# Usage: ./compile-all.sh [palette...]
#   Palettes are the names of `dew-palettes` in dewfall.typ (dewfall, ember,
#   sakura, fog, noir). Without arguments, only `dewfall` is compiled.
#
# Style dimensions (see `dewfall-theme`):
#   title/section style (kept in sync, like the theme's `new-section.style:
#   auto` default): simple | ruled | filled
#   header.style:    dots | dots-filled | list | list-filled | simple
#
# Output: build/example-<palette>-<title>-<header>-<light|dark>.pdf
#   (3 x 5 x 2 = 30 per palette). Trim the arrays below to compile a subset.
set -euo pipefail

cd "$(dirname "$0")"

OUT=build
mkdir -p "$OUT"

PALETTES=("$@")
if [ ${#PALETTES[@]} -eq 0 ]; then
  PALETTES=(dewfall)
fi

# Validate palette names against the top-level keys of `dew-palettes` in
# dewfall.typ; skip the check when the keys cannot be extracted.
known=$(sed -n '/^#let dew-palettes = (/,/^)/p' dewfall.typ \
  | grep -oE '^  [a-z][a-z-]*:' | tr -d ' :')
if [ -n "$known" ]; then
  for p in "${PALETTES[@]}"; do
    if ! printf '%s\n' "$known" | grep -qx "$p"; then
      echo "unknown palette '$p'; known: $(printf '%s' "$known" | paste -sd, -)" >&2
      exit 1
    fi
  done
fi

STYLES=(simple ruled filled)
HEADER_STYLES=(dots dots-filled list list-filled simple)

# Collect this run's outputs so the final count is not polluted by older
# files left in build/.
BUILT=$(mktemp)
export BUILT

# One line per combination: "palette style header dark"
{
  for p in "${PALETTES[@]}"; do
    for t in "${STYLES[@]}"; do
      for h in "${HEADER_STYLES[@]}"; do
        printf '%s %s %s false\n' "$p" "$t" "$h"
        printf '%s %s %s true\n' "$p" "$t" "$h"
      done
    done
  done
} | xargs -P "$(nproc)" -L 1 bash -c '
  set -euo pipefail
  p=$1 t=$2 h=$3 d=$4
  if [ "$d" = true ]; then mode=dark; else mode=light; fi
  out="build/example-$p-$t-$h-$mode.pdf"
  typst compile example.typ "$out" \
    --input "palette=$p" \
    --input "title-style=$t" \
    --input "header-style=$h" \
    --input "section-style=$t" \
    --input "dark=$d"
  echo "compiled $out"
  echo "$out" >> "$BUILT"
' _

echo "done: $(wc -l < "$BUILT") PDFs in $OUT/"