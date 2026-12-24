#import "@preview/touying:0.8.1": *
#import "dewfall.typ": *
#import "@preview/cetz:0.5.3"
#import "@preview/fletcher:0.6.0" as fletcher: edge, node
// Only used by the commented-out `numbly` heading numbering further down.
//#import "@preview/numbly:0.1.0": numbly
#import "@preview/theorion:0.6.0": *
// `cosmos` is not imported from the registry: theorion re-exports its
// internal `cosmos` module through `: *`, and `clouds` is theorion's badge
// theme. Hence the bare module path below.
#import cosmos.clouds: *
#show: show-theorion

// Dark mode via `typst compile example.typ --input dark=true`
#let dark-theme = sys.inputs.at("dark", default: "false") == "true"

// Palette via `--input palette=<name>`; the names come from `dew-palettes`
// (dewfall.typ): dewfall | ember | sakura | noir | fog.
#let palette = sys.inputs.at("palette", default: "dewfall")
#let palette-entry = dew-palettes.at(palette, default: none)
#if palette-entry == none {
  panic(
    "Unknown palette \"" + palette + "\", known palettes: " + dew-palettes.keys().join(", "),
  )
}
#let theme = palette-entry.at(if dark-theme { "dark" } else { "light" })

// Style variants via inputs (looped over by `compile-all.sh`); the defaults
// below are the deck's current working configuration.
#let title-style = sys.inputs.at("title-style", default: "ruled")
#let header-style = sys.inputs.at("header-style", default: "dots-filled")
#let section-style = sys.inputs.at("section-style", default: "ruled")

// fletcher bindings for touying
#let fletcher-diagram = touying-reduce.with(fletcher)

// explicit bindings no longer needed we can just write `touying-(diagram|reduce)(cetz, {...})`
//#let cetz-canvas = touying-reducer.with(reduce: cetz.canvas, cover: cetz.draw.hide.with(bounds: true))
#let cetz-canvas = touying-reduce.with(cetz)

#show: dewfall-theme.with(
  aspect-ratio: "16-9",
  title-page: (
    style: title-style,
    radius: 1em,
    inset: 1em,
    width: 80%,
  ),
  header: (
    style: header-style,
    inline: false,
  ),
  footer: (
    show-progress: true,
    margin: 0.5em,
  ),
  new-section: (
    style: section-style,
    // Reference for a fully custom section slide: `style` also accepts a
    // function. Kept commented out as a starting point.
    // style: self => align(center + horizon, text(
    //   fill: green,
    //   heading(
    //     //place invisible heading so that the title is discoverable via get-current-heading
    //     level: self.slide-level,
    //     utils.call-or-display(self, "New Section Slide"),
    //     bookmarked: false,
    //     outlined: false,
    //     numbering: none,
    //   )
    //     + components.progressive-outline(depth: 1, title: none),
    // )),
    width: 60%,
    inset: 2em,
    radius: 1em,
    header: false,
    footer: false,
    numbered: false,
  ),
  outline-depth: 2,
  config-common(frozen-counters: (theorem-counter,), datetime-format: "[day].[month].[year]"), // freeze theorem counter for animation
  config-info(
    title: [My Slides Tèmpläte],
    subtitle: [Hopefully easy and beautiful slides in typst \ ]
      + $display(integral_0^infinity e^(1/2 ((x-mu)/sigma)^2))$,
    author: [Patrik Müller, Johne Doe & Du],
    date: datetime.today(),
    institution: [Your Institutiön],
    contact: [contact\@mail.com],
    logo: emoji.fire, //emoji.school,
    extra: (supervisor: "super duper dude"),
  ),
  colors: theme,
)

// #set heading(numbering: numbly("{1}.", default: "1.1"))
#set heading(numbering: none)
#let theorem = theorem.with(fill: theme.neutral-light)
#let theorem-box = theorem-box.with(fill: theme.neutral-light)
#let definition = definition.with(fill: theme.neutral-light)
#let definition-box = definition-box.with(fill: theme.neutral-light)
#let example = example.with(fill: theme.neutral-light)
#let example-box = example-box.with(fill: theme.neutral-light)
#let corollary = corollary.with(fill: theme.neutral-light)
#let corollary-box = corollary-box.with(fill: theme.neutral-light)


// #set heading(numbering: none)

#title-slide()

#outline-slide()
// == Outline <touying:hidden>

// #components.adaptive-columns(outline(title: none, indent: 1em))

= Animation #short-heading[Motion]

== Simple Animation

We can use `#pause` to #pause display something later.

#pause

Just like this.

#meanwhile

Meanwhile, #pause we can also use `#meanwhile` to #pause display other content synchronously.

#speaker-note[
  + This is a speaker note.
  + You won't see it unless you use `config-common(show-notes-on-second-screen: right)`
]

#slide()[What does this do?]


== Complex Animation

At subslide #touying-fn-wrapper((self: none) => str(self.subslide)), we can

use #uncover("2-")[`#uncover` function] for reserving space,

use #only("2-")[`#only` function] for not reserving space,

#alternatives[call `#only` multiple times \u{2717}][use `#alternatives` function #sym.checkmark] for choosing one of the alternatives.


== Callback Style Animation

#slide(
  repeat: 3,
  self => [
    #let (uncover, only, alternatives) = utils.methods(self)

    At subslide #self.subslide, we can

    use #uncover("2-")[`#uncover` function] for reserving space,

    use #only("2-")[`#only` function] for not reserving space,

    #alternatives[call `#only` multiple times \u{2717}][use `#alternatives` function #sym.checkmark] for choosing one of the alternatives.
  ],
)

#focus-slide([
  WAKE UP!!!
  #circle("Hi", fill: theme.danger, radius: 2cm, stroke: theme.neutral-lightest + 3pt)
  #rect(text([Test], fill: theme.neutral-lightest, weight: "extrabold"), fill: theme.success, width: 30%, height: 20%)
])

== Math Equation Animation

Equation with `pause`:

$
  f(x) & = pause x^2 + 2x + 1 \
       & = pause (x + 1)^2 \
$

#meanwhile

Here, #pause we have the expression of $f(x)$.

#pause

By factorizing, we can obtain this result.


== CeTZ Animation

CeTZ Animation in Touying:

#cetz-canvas({
  import cetz.draw: *

  set-style(
    stroke: theme.neutral-darkest,
  )
  rect((0, 0), (5, 5))

  (pause,)

  rect((0, 0), (1, 1))
  rect((1, 1), (2, 2))
  rect((2, 2), (3, 3))

  (pause,)

  line((0, 0), (2.5, 2.5), name: "line")
})


== Fletcher Animation

Fletcher Animation in Touying:

// Node bodies are literals, so they pick up the theme's inline-raw color
// (primary). The node fill must therefore stay light in light mode and dark
// in dark mode, or the node text has no contrast against it.
#let (start_color, stop_color) = if dark-theme {
  (theme.primary.darken(70%), theme.primary.darken(88%))
} else {
  (theme.primary.lighten(92%), theme.primary.lighten(70%))
}
#fletcher-diagram(
  node-stroke: .1em + theme.neutral-darkest,
  node-fill: gradient.radial(start_color, stop_color, center: (30%, 20%), radius: 80%),
  edge-stroke: theme.neutral-darkest,
  spacing: 4em,
  edge(
    (-1, 0),
    "r",
    "-|>",
    `open(path)`,
    label-pos: 0,
    label-side: center,
    label-fill: theme.neutral-lightest,
    stroke: theme.neutral-darkest,
  ),
  node((0, 0), `reading`, radius: 2em),
  edge((0, 0), `read()`, "--|>", loop: top, size: 3em),
  pause,
  edge(`read()`, "-|>"),
  node((1, 0), `eof`, radius: 2em),
  pause,
  edge(`close()`, "-|>"),
  node((2, 0), `closed`, radius: 2em, extrude: (-2.5, 0)),
  edge((0, 0), (2, 0), `close()`, "-|>", bend: -40deg),
)


= Theorems

== Prime numbers

#definition[
  A natural number is called a #highlight[_prime number_] if it is greater
  than 1 and cannot be written as the product of two smaller natural numbers.
]
#example[
  The numbers $2$, $3$, and $17$ are prime.
  @cor_largest_prime shows that this list is not exhaustive!
]

#theorem(title: "Euclid")[
  There are infinitely many primes.
]
#pagebreak(weak: true)
#proof[
  Suppose to the contrary that $p_1, p_2, dots, p_n$ is a finite enumeration
  of all primes. Set $P = p_1 p_2 dots p_n$. Since $P + 1$ is not in our list,
  it cannot be prime. Thus, some prime factor $p_j$ divides $P + 1$. Since
  $p_j$ also divides $P$, it must divide the difference $(P + 1) - P = 1$, a
  contradiction.
]

#corollary[
  There is no largest prime number.
] <cor_largest_prime>
#corollary[
  There are infinitely many composite numbers.
]

#theorem[
  There are arbitrarily long stretches of composite numbers.
]

#proof[
  For any $n > 2$, consider $ n! + 2, quad n! + 3, quad ..., quad n! + n $
]


= Components #short-heading[Blocks]

== Callouts

#dew-columns(2)[
  #dew-callout(kind: "note", title: [Note])[
    Palette-driven — the tint adapts in dark mode.
  ]
  #dew-callout(kind: "tip", title: [Tip])[
    Uses the accent color. Code: `self.store`.
  ]
  #dew-callout(kind: "info", title: [Info])[
    A title is optional.
  ]
][
  #dew-callout(kind: "success", title: [Success])[
    Badges take the same kinds: #dew-badge(kind: "success")[Stable].
  ]
  #dew-callout(kind: "warning", title: [Heads up])[
    All semantic colors come from the palette.
  ]
  #dew-callout(kind: "danger", title: [Danger])[
    Tints stay readable in both modes.
  ]
]

== Cards and keypoints

#dew-columns(2)[
  #dew-card(title: [Simple])[
    Short content in a soft card with a hairline border.
  ]
][
  #dew-card(title: [Structured])[
    - Lists work too
    - As do nested components
  ]
]

#dew-keypoint(title: [Takeaway])[
  Bordered boxes mark the one thing to remember.
]

== Quotes, dividers and code

#dew-quote(author: [Grace Hopper])[
  Most dangerous phrase in any language: "We've always done it this
  way."
]

#dew-divider()

```typ
#let code = "code blocks are styled by the theme"
```


= Others

== Multiple columns

#cols[
  First column.
][
  Second column.
]

== Multiple columns with equal height blocks

#let fancy-block = block.with(fill: theme.neutral-light, inset: 1em, radius: 1em, stroke: (
  dash: "dashed",
  thickness: 2pt,
  paint: theme.primary,
))
#cols(columns: (1fr, 1fr), gutter: 1em, lazy-layout: true)[
  #fancy-block[
    First column with equal height: #lorem(10)
    #lazy-v(1fr)
  ]
][
  #fancy-block[
    Second column with equal height: : #lorem(15)
    #lazy-v(1fr)
  ]
]


== Multiple Pages

#lorem(200)


#show: appendix

= Appendix

== Appendix

Please pay attention to the current slide number.
