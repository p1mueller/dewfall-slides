#import "@preview/touying:0.7.4": *
#import "dewfall.typ": *
#import "@preview/cetz:0.5.2"
#import "@preview/fletcher:0.5.8" as fletcher: edge, node
#import "@preview/numbly:0.1.0": numbly
#import "@preview/theorion:0.6.0": *
#import cosmos.clouds: *
#show: show-theorion

#let dark-theme = true

// fletcher bindings for touying
#let fletcher-diagram = touying-reduce.with(fletcher)

// explicit bindings no longer needed we can just write `touying-(diagram|reduce)(cetz, {...})`
//#let cetz-canvas = touying-reducer.with(reduce: cetz.canvas, cover: cetz.draw.hide.with(bounds: true))
#let cetz-canvas = touying-reduce.with(cetz)

#let theme = if dark-theme {
  (
    primary: rgb("#00B1E3"),
    // primary: rgb("#00aa58"),
    neutral-lightest: rgb("#202020"),
    neutral-light: rgb("#404040"),
    neutral-dark: rgb("#f3f3f3"),
    neutral-darkest: rgb("#ffffff"),
  )
} else {
  (
    primary: rgb("#3558AA"),
    // primary: rgb("#0c4842"),
    neutral-darkest: rgb("#000000"),
    neutral-dark: rgb("#202020"),
    neutral-light: rgb("#f3f3f3"),
    neutral-lightest: rgb("#ffffff"),
  )
}

#show: dewfall-theme.with(
  aspect-ratio: "16-9",
  title-page: (
    style: "ruled",
    radius: 1em,
    inset: 1em,
    width: 80%,
  ),
  header: (
    style: "dots-filled",
    inline: false,
  ),
  footer: (
    show-progress: true,
    margin: 0.5em,
  ),
  new-section: (
    // style: "ruled",
    style: self => [Test, WTF?],
    height: 4pt,
    width: 60%,
    inset: 2em,
    radius: 1em,
    header: false,
    footer: false,
    numbered: true,
  ),
  outline-depth: 2,
  config-common(frozen-counters: (theorem-counter,), datetime-format: "[day].[month].[year]"), // freeze theorem counter for animation
  config-info(
    title: [My Slides Tèmpläte],
    subtitle: [Hopefully easy and beautiful slides in typst \ ] + $integral_0^infinity e^(1/2 ((x-mu)/sigma)^2)$,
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

= Animation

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
  #circle("Hi", fill: red, radius: 2cm, stroke: theme.neutral-lightest + 3pt)
  #rect(text([Test], fill: theme.neutral-lightest, weight: "extrabold"), fill: green, width: 30%, height: 20%)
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

#let (start_color, stop_color) = if dark-theme {
  (theme.primary, theme.primary.darken(60%))
} else {
  (theme.primary.lighten(80%), theme.primary)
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
  edge((0, 0), (0, 0), `read()`, "--|>", bend: 130deg),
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

=== Colors
#config-colors(
  primary: rgb("#00B1E3"),
  neutral-lightest: rgb("#000000"),
  neutral-light: rgb("#202020"),
  neutral-dark: rgb("#f3f3f3"),
  neutral-darkest: rgb("#ffffff"),
)
