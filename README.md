# dewfall

A presentation theme for [Typst](https://typst.app), built on
[Touying](https://typst.app/universe/package/touying) 0.8.x. Flat solid-color
surfaces, soft dew-drop corner decorations, a modern type scale, and named
light/dark color palettes. The whole theme is a single file (`dewfall.typ`)
whose only dependency is touying.

## Preview

`dewfall` palette, light and dark:

| Light                                     | Dark                                      |
| ----------------------------------------- | ----------------------------------------- |
| ![Light title slide](preview/dewfall-light-title.png) | ![Dark title slide](preview/dewfall-dark-title.png) |

Content slide with the solid-fill header, the title line and the callouts:

![Content slide](preview/dewfall-light-content.png)

## Quick start

```typst
#import "dewfall.typ": *

#show: dewfall-theme.with(
  colors: dew-palettes.ember.light,

  config-info(
    title: [My Talk],
    subtitle: [Optional subtitle],
    author: [Ada Lovelace],
  ),
)

= First slide

Slide content.

== A subslide

Subslides animate in one step at a time.
```

`example.typ` is a complete, runnable configuration exercising every theme
feature — start there for a full setup.

## Using it in other projects

The theme is a single file with one dependency — touying 0.8.1, which Typst
fetches from the registry on first compile. The example deck, palettes and
scripts are development extras; ship only `dewfall.typ`.

**Copy the file** — drop `dewfall.typ` next to your document and import it:

```typst
#import "dewfall.typ": *

#show: dewfall-theme.with(colors: dew-palettes.ember.light)
```

**Git submodule** — keeps the theme updatable with
`git submodule update --remote`:

```sh
git submodule add <repo-url> themes/dewfall
```

```typst
#import "themes/dewfall/dewfall.typ": *
```

Note that the theme pins `@preview/touying:0.8.1`; if you bump touying in
your project, re-check the theme against the new version.

**LLM-assisted authoring** — the repo ships an agent skill in
`.agents/skills/dewfall-slides/` (OpenCode, Claude-code-compatible tools and
other `.agents/skills` readers pick it up automatically when working in the
repo; copy or symlink it into your global skills directory to use it from
any project).

## Palettes

Five named palettes, each with a `light:` and a `dark:` variant covering all
palette keys (brand, accent, semantic, neutrals):

| Name     | Character                                        |
| -------- | ------------------------------------------------ |
| `dewfall`| the default: cyan dew on slate                    |
| `ember`  | burnt orange on warm paper, stone neutrals        |
| `sakura` | blossom pink on porcelain, plum ink               |
| `fog`    | mostly grayscale, faintly tinted semantics        |
| `noir`   | editorial ink monochrome with an acid-lime spark  |

Pick one with `colors: dew-palettes.<name>.<light|dark>`. There is no
dark-mode flag in the theme: a dark deck is simply the `dark:` palette (dark
palettes carry brighter semantic colors). Custom colors are fine — `colors:`
is merged over the defaults, so you may pass a partial dict; the keys are
documented in the doc comment above `dewfall-theme`, which is the
authoritative option list.

## Components

Content building blocks for slide bodies, which follow the theme (and dark)
palette automatically and also work outside the theme:

- `dew-callout` / `dew-badge` — kinds `note`, `tip`, `secondary`, `info`,
  `success`, `warning`, `danger`; `dew-badge` also takes an explicit
  `color:` that overrides the kind
- `dew-card`, `dew-keypoint`, `dew-quote`, `dew-divider`, `dew-columns`

## Theme options

`dewfall-theme(...)` accepts `aspect-ratio`, `font`, `colors`,
`outline-depth`, `alpha`, `subslide-preamble`, and the nested style dicts
`title-page`, `header`, `footer`, `new-section`:

- `title-page.style` / `new-section.style`: `simple`, `ruled`, `filled`
  (`new-section` additionally supports `outline` and defaults to the
  title-page style)
- `header.style`: `dots`, `list`, `simple`, each optionally with a `-filled`
  suffix

See the doc comment above `dewfall-theme` in `dewfall.typ` for the full,
up-to-date option list.

## Example and build matrix

```sh
typst compile example.typ                      # light (default inputs)
typst compile example.typ --input dark=true    # dark
typst compile example.typ --input palette=fog  # another palette
```

`example.typ` reads the inputs `dark`, `palette`, `title-style`,
`section-style` and `header-style` (see the top of the file for the current
defaults).

`./compile-all.sh [palette...]` compiles the full style matrix — 4 title/
section pairs (the three synced styles plus `outline`, which only exists for
section slides) × 5 header styles × light/dark = 40 PDFs per palette, written
to `build/example-<palette>-<title>-<section>-<header>-<light|dark>.pdf`.
Without arguments it compiles the `dewfall` palette; pass palette names to
compile several at once. `./compile-all.sh --fixed <palettes...>` compiles
only one configuration per palette (title `ruled`, header `dots-filled`,
section `ruled`, light and dark) — CI uses it for the palettes other than
`dewfall`.