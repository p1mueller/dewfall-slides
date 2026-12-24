---
name: dewfall-slides
description: Create or edit Typst presentations with the dewfall theme (Touying-based): scaffold a deck, author slides with components, palettes and animations, verify by compiling and rendering. Use when the user asks for slides, a deck, or a Typst presentation built on dewfall, or works in the dewfall-slides repo.
---

# Dewfall slides

Single-file theme (`dewfall.typ`, dependency `@preview/touying:0.8.1`).
The template repo keeps it at the repo root; consumer projects vendor it
(a copy next to the deck) or pull it as a git submodule.

## Steps

1. **Locate the theme.** Find `dewfall.typ` relative to the deck you are
   writing (repo root, vendored copy, or submodule path) and note the
   import path. If the project has none, copy it from the template repo or
   add it as a submodule (see that repo's README, "Using it in other
   projects").
2. **Scaffold the deck** with the skeleton below: pick a palette from
   `reference.md` (dark decks use the `dark:` dict), pass metadata via
   `config-info`.
3. **Author content.** `= Section` starts a section (gets a section slide),
   `== Slide` a subslide. Top-level content blocks reveal on successive
   subslides automatically; use `#pause`, `#meanwhile`, `#uncover("2-")`,
   `#only`, `#alternatives` for pacing (patterns in `example.typ` of the
   template repo). Use the components from `reference.md` for callouts,
   cards, quotes, keypoints.
4. **Verify.** `typst compile deck.typ` must exit 0 with no errors, then
   render a page or two (`pdftoppm -png -r 60 -f 1 -l 3 deck.pdf page`)
   and look at them: the classic failure is text-on-fill contrast. In dark
   palettes, check a second render with the dark dict before calling it
   done.

## Skeleton

```typst
#import "dewfall.typ": *

#show: dewfall-theme.with(
  colors: dew-palettes.ember.light,
  config-info(
    title: [My Talk],
    author: [Name],
  ),
)

= First section

== Slide title

- bullet one
- bullet two
```

## Gotchas

- Touying is pinned to `0.8.1` by `dewfall.typ`; a deck on a newer touying
  may break the theme.
- `()` is an empty **array**, `(:)` an empty dict — touying's
  `merge-dicts` crashes on arrays; the theme's optional dict arguments use
  `none` as sentinel.
- Inline `raw` is colored with the primary color: literals sitting on
  filled backgrounds (e.g. fletcher node bodies) need light fills in light
  mode and dark fills in dark mode to stay readable.

## Reference

`reference.md` (next to this file): palette table, component catalog,
animation primitives, theme options. `example.typ` in the template repo is
the living catalog of every pattern; `AGENTS.md` there governs editing the
theme itself.