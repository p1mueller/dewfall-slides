# Changelog

Notable changes to dewfall, newest first. Entries follow
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) conventions
(Added / Changed / Fixed / Removed); the project follows semantic
versioning. The first release is written as a feature catalog instead.

## [Unreleased]

<!-- In-flight changes collect here as PRs merge to master, under
     Added / Changed / Fixed / Removed. At release time this heading
     becomes the new version (see "Releasing" in AGENTS.md). -->

## [0.1.0] - 2026-12-24

First release: a single-file presentation theme (`dewfall.typ`) built on
Typst and [Touying](https://typst.app/universe/package/touying) 0.8.1. Its
only dependency is touying — copy the file into a project or pull it in as a
git submodule.

### Slides

- `title-slide` — title, subtitle, author, institution, contact, date, logo
  and free-form extra info; styles `simple`, `ruled`, `filled`
- `new-section-slide` — section divider in `simple` / `ruled` / `filled` /
  `outline` (progressive outline of what is coming), or any custom function
- `slide` — content slide; top-level blocks reveal one step at a time on
  successive sub-slides, with all Touying animation primitives available
  (`#pause`, `#meanwhile`, `#uncover`, `#only`, `#alternatives`)
- `outline-slide` — agenda slide with configurable depth
- `focus-slide` — full-bleed emphasis slide
- `notes` — speaker-note panel

### Palettes

- Five named palettes, each with a `light` and a `dark` variant covering
  every palette key: `dewfall` (default — cyan dew on slate), `ember`
  (burnt orange on warm paper), `sakura` (blossom pink on porcelain), `fog`
  (near-grayscale with faintly tinted semantics), `noir` (ink monochrome
  with an acid-lime spark)
- Dark decks are just the `dark:` palette — there is no dark-mode flag;
  semantic colors (`secondary`, `info`, `success`, `warning`, `danger`) ship
  bright variants for dark backgrounds
- Custom colors: any partial dict merges over the defaults

### Components

Content blocks that follow the theme (and dark) palette automatically, and
still work outside the theme with the default palette:

- `dew-callout` — callout box with colored bar and soft tint; seven kinds
  (`note`, `tip`, `secondary`, `info`, `success`, `warning`, `danger`)
- `dew-badge` — inline pill in the same kinds, plus an explicit `color:`
  override
- `dew-card`, `dew-keypoint`, `dew-quote`, `dew-divider`, `dew-columns`

### Headers, footers and chrome

- Header styles: `dots` (mini-slide progress dots), `list` (section
  navigation), `simple` — each optionally with a `-filled` variant
- Footer with title / date / slide counter and an optional rounded progress
  bar
- Flat solid-color fills throughout; the only gradients are the faint
  `dew-drops` corner decorations

### Typography and code

- Modern type scale; headings styled, inline code picked up in the primary
  color, block code rendered as soft rounded panels
- Default font stack `Adwaita Sans → Noto Sans → DejaVu Sans`, overridable
  with the `font:` option

### Packaging and authoring support

- `example.typ` — runnable demo exercising every feature, including theorem
  boxes (theorion) and diagrams (CeTZ / Fletcher); configurable via
  `--input dark=`, `palette=`, `title-style=`, `section-style=`,
  `header-style=`
- Agent skill in `.agents/skills/dewfall-slides/` for LLM-assisted deck
  authoring
- CI compiles a 40-configuration style matrix per palette on every push