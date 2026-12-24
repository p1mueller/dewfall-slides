#!/usr/bin/env bash
# Compile example.typ for every style combination x light/dark, for each
# given palette.
#
# Usage: ./compile-all.sh [--fixed] [palette...]
#   Palettes are the names of `dew-palettes` in dewfall.typ (dewfall, ember,
#   sakura, fog, noir). Without arguments, only `dewfall` is compiled.
#   --fixed: compile a single configuration per palette instead of the full
#   matrix — title `ruled`, header `dots-filled`, section `ruled`, light and
#   dark (the example's defaults). CI uses it for the non-default palettes.
#
# Style dimensions (see `dewfall-theme`):
#   title/section style (kept in sync, like the theme's `new-section.style:
#   auto` default): simple | ruled | filled
#   section-slide-only style: outline (title pages reject it, so it is
#   paired with a single title style; the title style does not affect
#   section slides)
#   header.style:    dots | dots-filled | list | list-filled | simple
#
# Output: build/example-<palette>-<title>-<section>-<header>-<light|dark>.pdf
#   (4 pairs x 5 headers x 2 = 40 per palette). Trim the arrays below to
#   compile a subset.
set -euo pipefail

cd "$(dirname "$0")"

OUT=build
mkdir -p "$OUT"

FIXED=0
if [ "${1:-}" = "--fixed" ]; then
  FIXED=1
  shift
fi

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

if [ "$FIXED" = 1 ]; then
  # One configuration per palette: the example's defaults.
  PAIRS=("ruled ruled")
  HEADER_STYLES=(dots-filled)
else
  # (title-style section-style) pairs; see the style dimensions above.
  PAIRS=(
    "simple simple"
    "ruled ruled"
    "filled filled"
    "ruled outline"
  )
  HEADER_STYLES=(dots dots-filled list list-filled simple)
fi

# Collect this run's outputs so the final count is not polluted by older
# files left in build/.
BUILT=$(mktemp)
export BUILT

# One line per combination: "palette title section header dark"
{
  for p in "${PALETTES[@]}"; do
    for pair in "${PAIRS[@]}"; do
      t=${pair% *}
      s=${pair#* }
      for h in "${HEADER_STYLES[@]}"; do
        printf '%s %s %s %s false\n' "$p" "$t" "$s" "$h"
        printf '%s %s %s %s true\n' "$p" "$t" "$s" "$h"
      done
    done
  done
} | xargs -P "$(nproc)" -L 1 bash -c '
  set -euo pipefail
  p=$1 t=$2 s=$3 h=$4 d=$5
  if [ "$d" = true ]; then mode=dark; else mode=light; fi
  out="build/example-$p-$t-$s-$h-$mode.pdf"
  typst compile example.typ "$out" \
    --input "palette=$p" \
    --input "title-style=$t" \
    --input "header-style=$h" \
    --input "section-style=$s" \
    --input "dark=$d"
  echo "compiled $out"
  echo "$out" >> "$BUILT"
' _

echo "done: $(wc -l < "$BUILT") PDFs in $OUT/"