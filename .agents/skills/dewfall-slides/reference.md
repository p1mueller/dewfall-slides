# Dewfall reference

Catalog for authoring decks with the theme. The theme's own doc comment
above `dewfall-theme` in `dewfall.typ` remains the authoritative option
list.

## Palettes

Pass via `colors: dew-palettes.<name>.<light|dark>`. Dark decks: the `dark:`
dict (brighter semantic colors baked in).

| Name      | Character                                       |
| --------- | ----------------------------------------------- |
| `dewfall` | default: cyan dew on slate                      |
| `ember`   | burnt orange on warm paper, stone neutrals      |
| `sakura`  | blossom pink on porcelain, plum ink             |
| `fog`     | mostly grayscale, faintly tinted semantics      |
| `noir`    | ink monochrome with an acid-lime spark          |

Custom colors: any partial dict merges over the defaults (keys: `primary`,
`accent`, `secondary`, `info`, `success`, `warning`, `danger`, and the four
neutrals).

## Components

Body-level blocks; they follow the theme palette automatically:

- `dew-callout(kind: "note"|"tip"|"secondary"|"info"|"success"|"warning"|"danger", title: none)[…]`
- `dew-badge(kind: …, color: none)[label]` — inline pill; `color` overrides
  `kind`
- `dew-card(title: none)[…]`, `dew-keypoint(title: none)[…]`
- `dew-quote(author: none)[…]`, `dew-divider()`
- `dew-columns(count: 2)[a][b]`

## Animations

Touying primitives, all demonstrated in `example.typ`:

- automatic: top-level content blocks of a `==` slide reveal on successive
  subslides
- `#pause` — reveal the next block later; `#meanwhile` — reveal together
- `#uncover("2-")[…]` — reserve space; `#only("2-")[…]` — no space;
  `#alternatives[…]` — pick one

## Theme options (short list)

`dewfall-theme(aspect-ratio:, font:, colors:, outline-depth:, alpha:,
subslide-preamble:, title-page:, header:, footer:, new-section:)`:

- `title-page.style` / `new-section.style`: `simple` | `ruled` | `filled`
  (`new-section` also `outline`; defaults to the title-page style)
- `header.style`: `dots` | `list` | `simple`, optionally `-filled`
- `footer.show-progress`, `header.display-section` and friends per the doc
  comment.

## Filled surfaces are solid

Brand gradients were removed by user preference: filled boxes, headers,
progress bars and accent rules are solid primary (`dew-fill`). Keep large
surfaces solid; the only gradients are the faint `dew-drops` corner
decorations.