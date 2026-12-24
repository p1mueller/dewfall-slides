# AGENTS.md

Single-file Typst presentation theme ("dewfall") built on the Touying package.
`typst.toml` exists for completeness, but the package is **not published** to
Typst Universe — consumers `#import "dewfall.typ": *` directly, or vendor it
via git (see README "Using it in other projects"). No tests, lint, or
formatter; the only CI is `.github/workflows/compile.yml`, which runs
`./compile-all.sh` for every palette and uploads the PDF matrix as an
artifact.

## Verifying changes

- The quick check: `typst compile example.typ` from the repo root (typst
  CLI 0.15.1). It writes `example.pdf`, which is gitignored (`.gitignore` is
  just `*.pdf`).
- Dark mode: `typst compile example.typ --input dark=true` (the example reads
  the `dark` input; there is no dark-mode flag in the theme itself — the flag
  only picks the `light:`/`dark:` dict of the selected `dew-palettes` entry).
- Full matrix check: `./compile-all.sh` compiles 40 PDFs (4 title/section
  pairs — the three synced styles plus `outline` for section slides — × 5
  headers × light/dark) into `build/`, keeps title and section style in
  sync, and passes every input explicitly, so it is unaffected by changes
  to the example's defaults. `--fixed` compiles a single configuration per
  palette (ruled / dots-filled / ruled, light+dark); CI runs the full matrix
  only for `dewfall` and `--fixed` for the other palettes.
- Compiling `dewfall.typ` alone also exits 0 but produces an empty PDF — it is
  a library, not a document. Never use it as a smoke test.
- First compile fetches packages from Typst Universe (cached under
  `~/.cache/typst/packages`); later compiles work offline.
- For quick checks without a full compile, the Code Mode `tools.typst.*`
  tools validate Typst snippets and look up Typst docs. Note their sandbox has
  fewer fonts than the local CLI (`Adwaita Sans`/`Noto Sans` are missing
  there), so font warnings in tool output are not real.

## Releasing

- The changelog is `CHANGELOG.md` (Keep a Changelog style, newest first).
  Write entries from the consumer's point of view — what the version can do
  or what changed for someone vendoring `dewfall.typ` — distilled from the
  merged PRs, never copied verbatim from them. In-flight changes collect
  under `## [Unreleased]` as PRs merge to master (Added / Changed / Fixed /
  Removed).
- Release ritual, on master after merging the PR:
  1. Rename `## [Unreleased]` to `## [x.y.z] - YYYY-MM-DD` in
     `CHANGELOG.md` (the entries it collected become the release notes);
     add a fresh empty `## [Unreleased]` above it.
  2. Bump `version` in `typst.toml` to match.
  3. Commit ("Release x.y.z"), push, then tag.
- Tags: annotated, on the master merge commit, bare semver **without** a
  `v` prefix (`0.1.0`) — switch to `v`-prefixed tags only if the package is
  ever published to Typst Universe.
- Semver: new components, palettes or options → minor; breaking API changes
  or a touying major bump → major; docs and layout fixes → patch.
- GitHub Releases are optional; if used, paste the changelog section as the
  notes.

## Layout

- `dewfall.typ` — the entire theme. Entry point is `dewfall-theme(...)`, a
  `show` rule wrapping `touying-slides`.
- `example.typ` — demo deck and de facto test suite; it exercises every theme
  feature (animations, CeTZ/Fletcher diagrams, theorems via theorion, content
  components, dark theme via `--input dark=true`). When changing the theme,
  update `example.typ` to demonstrate the change — that is the pattern
  throughout git history. Inputs: `dark`, `palette`, `title-style`,
  `section-style`, `header-style`; their defaults live in the file and change
  often — don't quote them from memory, read them.
- `compile-all.sh` — style-matrix compile script (see Verifying above);
  outputs to `build/`, all gitignored via `*.pdf`.
- `preview/*.png` — README screenshots rendered from `example.typ`
  (dewfall palette); re-render them after visual theme changes.
- `.agents/skills/dewfall-slides/` — agent skill for authoring decks with
  the theme (SKILL.md + reference.md). Update it whenever the theme's
  public API (components, palettes, options) changes; a symlink in
  `~/.agents/skills/` points here on this machine.

## Components

Content building blocks for slide bodies: `dew-callout` and `dew-badge`
(kinds `note`/`tip`/`secondary`/`info`/`success`/`warning`/`danger`),
`dew-card`, `dew-keypoint`, `dew-quote`, `dew-divider`, `dew-columns`. They need the theme colors but component
functions have no access to `self`, and Typst show rules cannot target custom
functions ("only element functions can be used as selectors");
`touying-get-config()` leaves are display-only (the parser resolves marks in
bodies, never in fields like `fill:`). The working mechanism is therefore a
module-level `state` (`_dew-colors`, defaulting to `default-colors`) that
`config-methods(init:)` refreshes with `self.colors`; every component wraps
its body in `context` and reads the state. Consequences to remember:

- New components must follow the same pattern (`context` + `_dew-colors.get()`).
- Components also work outside the theme (default palette) — keep it that way.
- The palette carries semantic colors (`secondary`, `info`, `success`,
  `warning`, `danger`) next to `primary`/`accent`/neutrals; callout and
  badge kinds map onto them via `_callout-colors`, so custom and dark
  palettes are respected. Dark palettes carry brighter variants
  (see the `dark:` dicts in `dew-palettes`).
- `dew-callout` tints are `transparentize`d, so they adapt to light and dark
  pages without mode detection.
- `init` additionally styles code: block `raw` becomes a soft rounded panel,
  inline `raw` picks up the primary color. List markers are deliberately not
  styled (`show list.marker` needs context — not worth it).

## Quirks

- Touying is pinned to `0.8.1` in **both** `dewfall.typ` and `example.typ`;
  keep the versions in sync. The theme is built directly on touying 0.8.x
  APIs (`config-*` dicts, `utils.*`, `components.*`, `self.store`,
  `touying-notes`), so a version bump can break it. Note `utils.short-heading`
  no longer exists in 0.8.x (it is `utils._short-heading` now), and
  `simple-navigation` (the `list` header styles) calls that **private**
  helper — there is no public alternative, so re-check it on every touying
  bump. `clip()` is gone — `block(clip: true, ..)` replaces it.
- Theme options are nested dicts (`title-page`, `header`, `footer`,
  `new-section`, `colors`) merged with defaults via `_dew-merge` (a
  variadic wrapper around touying's `utils.merge-dicts`) and read back as
  `self.store.<key>`. The doc comment above `dewfall-theme` is the
  authoritative option list — update it when adding options.
- Typst gotcha: `()` is an empty **array**; the empty dict literal is
  `(:)`. Touying's `merge-dicts` crashes on arrays ("type array has no
  method `keys`"), so optional dict arguments in the theme use `none` as
  their sentinel and `_dew-merge` filters those out.
- Style arguments are string-dispatched: header styles match prefixes
  `dots`/`list`, suffix `-filled`, plus `simple` (anything else must be a
  function, see `dewfall-header`); `new-section.style` panics unless it is
  `simple|ruled|filled|outline` or a function; `title-page.style` panics
  unless `simple|ruled|filled`.
- There is no dark-mode flag: dark theme = swap the neutral (and semantic)
  colors via `colors:`. `example.typ`'s `dark` flag only selects between the
  `light:`/`dark:` dicts of the chosen `dew-palettes` entry. `colors:` is
  merged over `default-colors`, so partial dicts are fine — but semantic keys
  should get brighter variants in dark mode.
- Named light/dark palettes live in `dew-palettes` in `dewfall.typ`
  (`dewfall`, `ember`, `sakura`, `noir`, `fog`), each with `light:`/`dark:`
  dicts covering all palette keys. `example.typ` picks one via
  `--input palette=<name>` (unknown names panic with the list of keys).
- `outline-depth: auto` cannot be resolved inside `dewfall-theme` (no `self`
  there); it is resolved lazily in `outline-slide` via `self.slide-level`.
- The example's Fletcher self-loop uses the 0.6 API
  (`edge(.., loop: top, size: ..)`); the old identical-endpoints + `bend`
  form divides by zero in fletcher 0.6.0.
- The default font stack is `("Adwaita Sans", "Noto Sans", "DejaVu Sans")`,
  overridable with the `font:` theme argument.
- Accents and filled surfaces are **solid** primary (helper `dew-fill`):
  filled title/section boxes, filled headers, the progress bar and all
  accent rules/bars. The only gradients left are the soft radial `dew-drops`
  corner decorations (kept faint on purpose) — the user prefers solid
  backgrounds, so don't reintroduce gradients on large surfaces.
- Inline `raw` is colored with the primary color (show rule in `init`).
  Literals on filled backgrounds (e.g. fletcher node bodies) inherit that
  color — keep such fills light in light mode / dark in dark mode so the
  text keeps contrast (see `start_color`/`stop_color` in `example.typ`).