// dewfall — a modern presentation theme for Touying.
//
// A redesign of the original dewfall theme (itself inspired by Dewdrop,
// https://github.com/touying-typ/touying/blob/main/themes/dewdrop.typ),
// rebuilt for Touying 0.8: solid color accents, soft dew-drop decorations,
// a modern type scale and a coherent light/dark palette.

#import "@preview/touying:0.8.1": *

/// The font stack the theme uses by default. Override with `font:` in
/// `dewfall-theme` if you prefer another typeface.
#let default-font = ("Adwaita Sans", "Noto Sans", "DejaVu Sans")

/// A color with the given alpha (0%-100%).
#let soft(color, value) = color.transparentize(100% - value)

/// The theme's default (light) palette. Also the fallback for the
/// components when they are used outside `dewfall-theme`.
///
/// Besides the brand and neutral colors, the palette carries the semantic
/// colors most modern themes have (`secondary`, `info`, `success`,
/// `warning`, `danger`). Override any of them per theme — dark palettes
/// should use brighter variants of the semantic colors.
#let default-colors = (
  primary: rgb("#0E7490"),
  accent: rgb("#06B6D4"),
  secondary: rgb("#7C3AED"),
  info: rgb("#2563EB"),
  success: rgb("#16A34A"),
  warning: rgb("#D97706"),
  danger: rgb("#DC2626"),
  neutral-darkest: rgb("#0F172A"),
  neutral-dark: rgb("#475569"),
  neutral-light: rgb("#F1F5F9"),
  neutral-lightest: rgb("#FFFFFF"),
)

/// Named color themes. Each entry maps a name to `light:` and `dark:`
/// palettes that can be handed to `dewfall-theme`'s `colors:` argument:
///
/// ```typst
/// #show: dewfall-theme.with(colors: dew-palettes.ember.dark)
/// ```
///
/// `dewfall` is the built-in default (identical to `default-colors`). The
/// semantic colors (`secondary`, `info`, `success`, `warning`, `danger`)
/// follow each theme's brand hue family; the dark variants are brighter.
#let dew-palettes = (
  dewfall: (
    light: default-colors,
    dark: (
      primary: rgb("#22D3EE"),
      accent: rgb("#67E8F9"),
      secondary: rgb("#A78BFA"),
      info: rgb("#60A5FA"),
      success: rgb("#4ADE80"),
      warning: rgb("#FBBF24"),
      danger: rgb("#F87171"),
      neutral-lightest: rgb("#0F172A"),
      neutral-light: rgb("#1E293B"),
      neutral-dark: rgb("#CBD5E1"),
      neutral-darkest: rgb("#F8FAFC"),
    ),
  ),
  // Warm paper, burnt orange, stone neutrals.
  ember: (
    light: (
      primary: rgb("#C2410C"),
      accent: rgb("#F97316"),
      secondary: rgb("#7C3AED"),
      info: rgb("#0369A1"),
      success: rgb("#15803D"),
      warning: rgb("#A16207"),
      danger: rgb("#B91C1C"),
      neutral-darkest: rgb("#1C1917"),
      neutral-dark: rgb("#57534E"),
      neutral-light: rgb("#F5F5F4"),
      neutral-lightest: rgb("#FFFBF5"),
    ),
    dark: (
      primary: rgb("#FB923C"),
      accent: rgb("#FDBA74"),
      secondary: rgb("#A78BFA"),
      info: rgb("#38BDF8"),
      success: rgb("#4ADE80"),
      warning: rgb("#FACC15"),
      danger: rgb("#F87171"),
      neutral-lightest: rgb("#1C1917"),
      neutral-light: rgb("#292524"),
      neutral-dark: rgb("#A8A29E"),
      neutral-darkest: rgb("#FAFAF9"),
    ),
  ),
  // Blossom pink on porcelain with plum ink.
  sakura: (
    light: (
      primary: rgb("#DB2777"),
      accent: rgb("#EC4899"),
      secondary: rgb("#4F46E5"),
      info: rgb("#0284C7"),
      success: rgb("#15803D"),
      warning: rgb("#CA8A04"),
      danger: rgb("#991B1B"),
      neutral-darkest: rgb("#332029"),
      neutral-dark: rgb("#7A6670"),
      neutral-light: rgb("#F8F1F4"),
      neutral-lightest: rgb("#FFFFFF"),
    ),
    dark: (
      primary: rgb("#F472B6"),
      accent: rgb("#F9A8D4"),
      secondary: rgb("#818CF8"),
      info: rgb("#38BDF8"),
      success: rgb("#4ADE80"),
      warning: rgb("#FACC15"),
      danger: rgb("#FCA5A5"),
      neutral-lightest: rgb("#1E1218"),
      neutral-light: rgb("#2C1E26"),
      neutral-dark: rgb("#CBB8C0"),
      neutral-darkest: rgb("#FDF7F9"),
    ),
  ),
  // Gray mist: a mostly grayscale scheme with only faintly tinted
  // semantic colors (dusty blue, sage, ochre, brick).
  fog: (
    light: (
      primary: rgb("#56616B"),
      accent: rgb("#8D979E"),
      secondary: rgb("#7B7468"),
      info: rgb("#6E87A0"),
      success: rgb("#7D9474"),
      warning: rgb("#A88F5E"),
      danger: rgb("#A06E6E"),
      neutral-darkest: rgb("#26292C"),
      neutral-dark: rgb("#6C7378"),
      neutral-light: rgb("#E9EAEB"),
      neutral-lightest: rgb("#FDFDFD"),
    ),
    dark: (
      primary: rgb("#AEB6BC"),
      accent: rgb("#7E858B"),
      secondary: rgb("#8F887B"),
      info: rgb("#92A9BF"),
      success: rgb("#97AE8E"),
      warning: rgb("#C4A879"),
      danger: rgb("#C29090"),
      neutral-lightest: rgb("#1D1F21"),
      neutral-light: rgb("#282B2E"),
      neutral-dark: rgb("#9BA1A6"),
      neutral-darkest: rgb("#E7E8E9"),
    ),
  ),
  // Editorial monochrome: ink brand, one acid-lime spark.
  noir: (
    light: (
      primary: rgb("#18181B"),
      accent: rgb("#65A30D"),
      secondary: rgb("#71717A"),
      info: rgb("#0284C7"),
      success: rgb("#15803D"),
      warning: rgb("#CA8A04"),
      danger: rgb("#B91C1C"),
      neutral-darkest: rgb("#18181B"),
      neutral-dark: rgb("#52525B"),
      neutral-light: rgb("#F4F4F5"),
      neutral-lightest: rgb("#FFFFFF"),
    ),
    dark: (
      primary: rgb("#FAFAFA"),
      accent: rgb("#A3E635"),
      secondary: rgb("#A1A1AA"),
      info: rgb("#38BDF8"),
      success: rgb("#4ADE80"),
      warning: rgb("#FACC15"),
      danger: rgb("#F87171"),
      neutral-lightest: rgb("#09090B"),
      neutral-light: rgb("#27272A"),
      neutral-dark: rgb("#A1A1AA"),
      neutral-darkest: rgb("#F4F4F5"),
    ),
  ),
)

/// The theme's colors, published as a state so that the components below can
/// read them from anywhere — component functions have no access to `self`.
/// `dewfall-theme` refreshes it whenever a slide is set up.
#let _dew-colors = state("dewfall-colors", default-colors)

/// Variadic `utils.merge-dicts` that tolerates `none` arguments (optional
/// dict arguments use `none` as their sentinel: `()` is an empty array, the
/// empty dict literal is `(:)`).
#let _dew-merge(defaults, ..given) = utils.merge-dicts(
  defaults,
  ..given.pos().filter(d => d != none),
)

/// The color of each callout/badge `kind`. All of them come from the theme
/// palette, so custom and dark palettes are respected.
#let _callout-colors(c) = (
  note: c.primary,
  tip: c.accent,
  secondary: c.secondary,
  info: c.info,
  success: c.success,
  warning: c.warning,
  danger: c.danger,
)

/// Resolves a callout/badge `kind` to its palette color, panicking with the
/// full kind list on unknown kinds. `what` names the component in the error
/// message ("callout" or "badge").
#let _callout-color(c, kind, what) = {
  let colors = _callout-colors(c)
  let base = colors.at(kind, default: none)
  if base == none {
    panic("Unknown " + what + " kind \"" + kind + "\", expected one of " + colors.keys().map(k => "\"" + k + "\"").join(", "))
  }
  base
}

/// The style names accepted by the string-dispatched slides: title pages use
/// the base set, section slides additionally accept `"outline"`. Shared so
/// the dispatch checks and the panic messages cannot drift apart.
#let _title-styles = ("simple", "ruled", "filled")
#let _section-styles = ("simple", "ruled", "filled", "outline")

/// Builds the shared "<name> style must be either 'a', 'b' or 'c'" panic
/// message from a style list. `tail` is an extra option (e.g. "a function")
/// appended after the full comma-separated list.
#let _style-message(name, styles, tail: none) = {
  let quoted = styles.map(s => "'" + s + "'")
  let list = if tail != none {
    quoted.join(", ") + " or " + tail
  } else {
    quoted.slice(0, quoted.len() - 1).join(", ") + " or " + quoted.last()
  }
  name + " style must be either " + list
}

/// The theme's signature solid fill (the primary color), used for rules,
/// bars and filled surfaces.
#let dew-fill(self) = self.colors.primary

/// A thin rounded rule filled with the theme color (or `color`).
#let dew-rule(self, width: 100%, height: 3pt, color: none) = rect(
  width: width,
  height: height,
  radius: 999pt,
  fill: if color == none { dew-fill(self) } else { color },
)

/// The slide title line: a small primary bar next to bold text. Shown at
/// the top of every slide by the default `subslide-preamble`, and reused by
/// the outline slides so that every slide title looks the same. The ink
/// fill is explicit: outline slides do not pass through `slide()`, which is
/// where the body text color is set.
#let dew-slide-title(self, title) = block(
  inset: (bottom: 0.5em),
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.6em,
    align(horizon, rect(
      width: 0.18em,
      height: 0.9em,
      radius: 999pt,
      fill: self.colors.primary,
    )),
    text(1.2em, weight: "bold", fill: self.colors.neutral-darkest, title),
  ),
)

/// Soft radial "dew drops" for the corners of a slide.
#let dew-drops(self, color: none) = {
  let main = if color == none { self.colors.accent } else { color }
  place(
    top + right,
    dx: -70pt,
    dy: -120pt,
    circle(
      radius: 150pt,
      fill: gradient.radial(
        soft(main, 20%),
        soft(main, 0%),
        center: (35%, 30%),
        radius: 80%,
      ),
    ),
  )
  place(
    bottom + left,
    dx: -50pt,
    dy: 60pt,
    circle(
      radius: 90pt,
      fill: gradient.radial(
        soft(main, 12%),
        soft(main, 0%),
        center: (35%, 30%),
        radius: 80%,
      ),
    ),
  )
}

/// Rounded progress bar with a solid fill over a soft track.
#let progress-bar(self, height: 3pt) = utils.touying-progress(ratio => block(
  width: 100%,
  height: height,
  radius: 999pt,
  fill: soft(self.colors.neutral-dark, 20%),
  clip: true,
  rect(
    width: ratio * 100%,
    height: 100%,
    fill: dew-fill(self),
  ),
))

#let cell = block.with(
  width: 100%,
  height: 100%,
  above: 0pt,
  below: 0pt,
  outset: 0pt,
  breakable: false,
)

/// Paints `body` in a solid box ("filled") or passes it through ("ruled",
/// "simple"). The rule under a title is added by the callers.
#let framed-text(self, body, width: auto, radius: 1em, inset: 1em, style: "filled") = {
  if style == "filled" {
    block(
      fill: dew-fill(self),
      width: width,
      radius: radius,
      inset: inset,
      block(inset: 0pt, text(fill: self.colors.neutral-lightest, body)),
    )
  } else {
    block(
      width: width,
      inset: 0pt,
      text(fill: self.colors.neutral-darkest, body),
    )
  }
}

#let simple-navigation(
  self: none,
  short-heading: true,
  primary: white,
  secondary: gray,
  background: none,
  logo: none,
) = (
  context {
    let sections = query(heading.where(level: 1, outlined: true))
    if sections.len() == 0 {
      return
    }
    let current-page = here().page()
    let items = ()
    for (section, next-section) in sections.zip(sections.slice(1) + (none,)) {
      let current = (
        section.location().page() <= current-page
          and (
            next-section == none or current-page < next-section.location().page()
          )
      )
      items.push({
        set text(size: 0.75em)
        text(
          fill: if current { primary } else { secondary },
          weight: if current { "bold" } else { "regular" },
          link(
            section.location(),
            if short-heading {
              // touying 0.8 removed the public `utils.short-heading`; this
              // private helper is the only way to get the short form, so the
              // `list` header styles accept the private-API risk.
              utils._short-heading(self: self, section)
            } else {
              section.body
            },
          ),
        )
      })
      if section != sections.last() {
        items.push(
          rect(
            width: 1pt,
            height: 0.7em,
            radius: 1pt,
            fill: soft(secondary, 50%),
          ),
        )
      }
    }
    let nav = block(
      inset: (x: 1em, y: 0.6em),
      grid(
        columns: (auto,) * items.len(),
        column-gutter: 0.7em,
        align: horizon,
        ..items,
      ),
    )
    place(top + left, block(width: 100%, fill: background, inset: 0pt, nav))
    if logo != none {
      place(top + right, inset: (x: 1em, y: 0.5em), text(size: 1em, logo))
    }
  }
)

#let dewfall-header(self) = {
  let style = self.store.header.style
  let filled = style.ends-with("-filled")
  if style.starts-with("dots") {
    place(top + center, block(
      height: self.store.header.height,
      width: 100%,
      inset: 0pt,
      fill: if filled { dew-fill(self) } else { none },
      components.mini-slides(
        self: self,
        fill: if filled { self.colors.neutral-lightest } else { self.colors.primary },
        alpha: self.store.alpha,
        display-section: self.store.header.at(
          "display-section",
          default: false,
        ),
        display-subsection: self.store.header.at(
          "display-subsection",
          default: true,
        ),
        linebreaks: self.store.header.at("linebreaks", default: true),
        short-heading: self.store.header.at("short-heading", default: true),
        inline: self.store.header.at("inline", default: false),
      ),
    ))
  } else if style.starts-with("list") {
    simple-navigation(
      self: self,
      background: if filled { dew-fill(self) } else { none },
      primary: if filled { self.colors.neutral-lightest } else { self.colors.primary },
      secondary: if filled { soft(self.colors.neutral-lightest, 75%) } else { self.colors.neutral-dark },
    )
  } else if style == "simple" {
    place(top + left, block(
      height: self.store.header.height,
      width: 100%,
      inset: (x: self.store.header.x, y: 0pt),
      {
        v(2fr)
        text(
          utils.display-current-heading(
            setting: utils.fit-to-width.with(grow: false, 100%),
            level: 1,
            depth: self.slide-level,
          ),
          fill: self.colors.neutral-darkest,
          weight: "bold",
          size: 1em,
        )
        v(1fr)
      },
    ))
  } else {
    utils.call-or-display(self, style)
  }
}

#let dewfall-footer(self) = {
  set text(size: 0.72em)
  place(bottom + center, block(height: self.store.footer.height + 0.5em, width: 100%, inset: 0pt, [
    #if self.store.footer.show-progress {
      pad(x: self.store.header.x, bottom: 0.5em, progress-bar(self))
    }
    #grid(
      columns: (1fr, 1fr, 1fr),
      inset: (x: self.store.header.x, y: 0.6em),
      align: (left, center, right),
      text(fill: self.colors.neutral-dark, utils.call-or-display(
        self,
        self.store.footer.left,
      )),
      text(fill: self.colors.neutral-dark, utils.call-or-display(
        self,
        self.store.footer.mid,
      )),
      text(
        fill: self.colors.primary,
        weight: "medium",
        utils.call-or-display(self, self.store.footer.right),
      ),
    )
  ]))
}

/// Default slide function for the presentation.
///
/// - config (dictionary): The configuration of the slide. You can use `config-xxx` to set the configuration of the slide. For more several configurations, you can use `utils.merge-dicts` to merge them.
///
/// - repeat (int, auto): The number of subslides. Default is `auto`, which means touying will automatically calculate the number of subslides.
///
///   The `repeat` argument is necessary when you use `#slide(repeat: 3, self => [ .. ])` style code to create a slide. The callback-style `uncover` and `only` cannot be detected by touying automatically.
///
/// - setting (function): The setting of the slide. You can use it to add some set/show rules for the slide.
///
/// - composer (function, array): The composer of the slide. You can use it to set the layout of the slide.
///
///   For example, `#slide(composer: (1fr, 2fr, 1fr))[A][B][C]` to split the slide into three parts. The first and the last parts will take 1/4 of the slide, and the second part will take 1/2 of the slide.
///
///   If you pass a non-function value like `(1fr, 2fr, 1fr)`, it will be assumed to be the first argument of the `cols` function.
///
///   The `cols` function is a simple wrapper of the `grid` function. It means you can use the `grid.cell(colspan: 2, ..)` to make the cell take 2 columns.
///
///   For example, `#slide(composer: 2)[A][B][#grid.cell(colspan: 2)[Footer]]` will make the `Footer` cell take 2 columns.
///
///   If you want to customize the composer, you can pass a function to the `composer` argument. The function should receive the contents of the slide and return the content of the slide, like `#slide(composer: grid.with(columns: 2))[A][B]`.
///
/// - bodies (array): The contents of the slide. You can call the `slide` function with syntax like `#slide[A][B][C]` to create a slide.
#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let self = _dew-merge(
    self,
    config-page(
      header: dewfall-header,
      footer: dewfall-footer,
    ),
    config-common(subslide-preamble: self.store.subslide-preamble),
  )
  set text(fill: self.colors.neutral-darkest)
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: composer,
    ..bodies,
  )
})

/// Title slide for the presentation. You should update the information in the `config-info` function. You can also pass the information directly to the `title-slide` function.
///
/// Example:
///
/// ```typst
/// #show: dewfall-theme.with(
///   config-info(
///     title: [Title],
///     logo: emoji.city,
///   ),
/// )
///
/// #title-slide(subtitle: [Subtitle], extra: [Extra information])
/// ```
///
/// - config (dictionary): The configuration of the slide. You can use `config-xxx` to set the configuration of the slide. For more several configurations, you can use `utils.merge-dicts` to merge them.
///
/// - extra (content, none): The extra information you want to display on the title slide.
#let title-slide(
  config: (:),
  extra: none,
  ..args,
) = touying-slide-wrapper(self => {
  self = _dew-merge(
    self,
    config-common(freeze-slide-counter: true),
    config-page(margin: 0em),
    config,
  )
  let info = self.info + args.named()
  let style = self.store.title.style
  let body = {
    dew-drops(self)
    set text(fill: self.colors.neutral-darkest)
    set align(center + horizon)
    block(
      width: self.store.title.width,
      inset: 0pt,
      {
        if info.logo != none {
          block(inset: (bottom: 1.2em), text(size: 1.6em, info.logo))
        }
        framed-text(
          style: style,
          radius: self.store.title.radius,
          inset: self.store.title.inset,
          self,
          {
            text(size: 1.9em, weight: "bold", info.title)
            if info.subtitle != none {
              v(-0.8em)
              text(
                size: 1em,
                fill: if style == "filled" {
                  soft(self.colors.neutral-lightest, 90%)
                } else {
                  self.colors.neutral-dark
                },
                info.subtitle,
              )
            }
            if style == "ruled" {
              v(0.5em)
              dew-rule(self, width: 35%)
            }
          },
        )
        if style == "filled" { v(0.7em) } else { v(1.4em) }
        if info.author != none {
          block(spacing: 1em, text(size: 0.95em, weight: "medium", info.author))
        }
        set text(size: 0.8em, fill: self.colors.neutral-dark)
        v(0.5em)
        if info.institution != none {
          block(spacing: 0.8em, info.institution)
        }
        if info.contact != none {
          block(spacing: 0.8em, info.contact)
        }
        v(0.8em)
        if info.date != none {
          block(spacing: 0.8em, if self.store.title.datetime-format != none {
            info.date.display(self.store.title.datetime-format)
          } else {
            utils.display-info-date(self)
          })
        }
        if extra != none {
          block(spacing: 0.8em, extra)
        }
      },
    )
  }
  touying-slide(self: self, body)
})

/// Outline slide for the presentation.
///
/// - config (dictionary): The configuration of the slide. You can use `config-xxx` to set the configuration of the slide. For more several configurations, you can use `utils.merge-dicts` to merge them.
///
/// - title (string): The title of the slide. Default is `utils.i18n-outline-title`.
#let outline-slide(
  config: (:),
  title: utils.i18n-outline-title,
  ..args,
) = touying-slide-wrapper(self => {
  self = _dew-merge(
    self,
    config-page(
      footer: dewfall-footer,
    ),
  )
  touying-slide(
    self: self,
    config: config,
    place(hide(heading(
      //place invisible heading so that the title is discoverable via get-current-heading
      level: self.slide-level,
      utils.call-or-display(self, title),
      bookmarked: false,
      outlined: false,
      numbering: none,
    )))
      + components.adaptive-columns(
        start: dew-slide-title(self, utils.call-or-display(self, title)),
        text(
          fill: self.colors.neutral-darkest,
          outline(
            title: none,
            indent: 1em,
            depth: if self.store.outline-depth == auto {
              self.slide-level
            } else {
              self.store.outline-depth
            },
            ..args,
          ),
        ),
      ),
  )
})

/// New section slide for the presentation. You can update it by updating the `new-section-slide-fn` argument for `config-common` function.
///
/// Example: `config-common(new-section-slide-fn: new-section-slide.with(numbered: false))`
///
/// - config (dictionary): The configuration of the slide. You can use `config-xxx` to set the configuration of the slide. For more several configurations, you can use `utils.merge-dicts` to merge them.
///
/// - title (content, str, function): The title shown on `outline`-style
///   section slides (other styles show the current heading instead). Default
///   is `utils.i18n-outline-title`, the localized "Outline".
///
/// - body (array): The contents of the slide.
#let new-section-slide(
  config: (:),
  title: utils.i18n-outline-title,
  ..args,
  body,
) = touying-slide-wrapper(self => {
  let style = self.store.new-section.style
  let custom = not _section-styles.contains(style)

  if custom and type(style) != function {
    panic(_style-message("New section", _section-styles, tail: "a function"))
  }
  let outlined = style == "outline"

  self = _dew-merge(
    self,
    config-page(
      header: if self.store.new-section.header { dewfall-header } else { none },
      footer: if self.store.new-section.footer { dewfall-footer } else { none },
    ),
  )
  let setting(title, args, outline, body) = {
    if outline {
      components.adaptive-columns(
        start: dew-slide-title(self, utils.call-or-display(self, title)),
        text(
          fill: self.colors.neutral-darkest,
          components.progressive-outline(
            alpha: self.store.alpha,
            title: none,
            indent: 1em,
            depth: self.slide-level,
            ..args,
          ),
        ),
      )
    }
    body
  }

  touying-slide(
    self: self,
    config: config,
    setting: setting.with(title, args, outlined),
    (
      if custom {
        utils.call-or-display(self, style)
      } else if not outlined {
        align(
          horizon + center,
          framed-text(
            style: style,
            width: self.store.new-section.width,
            inset: self.store.new-section.inset,
            radius: self.store.new-section.radius,
            self,
            {
              text(
                size: 1.8em,
                weight: "bold",
                utils.display-current-heading(
                  level: 1,
                  numbered: self.store.new-section.numbered,
                ),
              )
              if style == "ruled" {
                v(-1em)
                dew-rule(self, width: 40%)
              }
            },
          ),
        )
      }
    )
      + body,
  )
})

/// Focus on some content.
///
/// Example: `#focus-slide[Wake up!]`
///
/// - config (dictionary): The configuration of the slide. You can use `config-xxx` to set the configuration of the slide. For more several configurations, you can use `utils.merge-dicts` to merge them.
#let focus-slide(config: (:), body) = touying-slide-wrapper(self => {
  self = _dew-merge(
    self,
    config,
    config-common(freeze-slide-counter: true),
    // 3em: was 2em scaled by the focus text's own `set text(size: 1.5em)`.
    config-page(fill: self.colors.primary, margin: 3em),
  )
  touying-slide(
    self: self,
    config: config,
    setting: it => {
      dew-drops(self, color: self.colors.neutral-lightest)
      align(
        horizon + center,
        text(fill: self.colors.neutral-lightest, size: 1.6em, weight: "medium", it),
      )
    },
    body,
  )
})

/// Speaker-note panel for this theme. Only styling; `touying-notes` does the layout.
#let notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => pad(x: 32pt, y: 16pt, text(
    fill: self.colors.neutral-lightest,
    utils.display-current-heading(depth: self.slide-level),
  )),
  header-fill: self.colors.primary,
  fill: self.colors.neutral-light,
  ..args,
)

// ---------------------------------------------------------------------------
// Components
//
// Ready-made building blocks for slide content. They read the theme colors
// from the `_dew-colors` state (which `dewfall-theme` keeps up to date), so
// they follow custom and dark palettes — and still work, with the default
// palette, outside the theme.
// ---------------------------------------------------------------------------

/// A callout box with a colored bar, a soft tint and an optional title.
///
/// Example: `#dew-callout(kind: "tip", title: [Remember])[Content]`
///
/// - kind (str): One of `"note"`, `"tip"`, `"secondary"`, `"info"`,
///   `"success"`, `"warning"`, `"danger"`. Each maps to a palette color —
///   `note` is the primary color, `tip` the accent color, the rest the
///   matching semantic color.
///
/// - title (content, none): An optional bold title above the body.
#let dew-callout(kind: "note", title: none, body) = context {
  let c = _dew-colors.get()
  let base = _callout-color(c, kind, "callout")
  block(
    width: 100%,
    above: 0.4em,
    below: 0.4em,
    radius: 0.6em,
    fill: soft(base, 20%),
    clip: true,
    inset: 0pt,
  )[
    #place(top + left, rect(width: 0.3em, height: 100%, fill: base))
    #pad(x: 1.1em, y: 0.8em)[
      #if title != none [
        #text(weight: "bold", fill: base)[#title]
        #v(-0.4em)
      ]
      #body
    ]
  ]
}

/// A rounded card with a subtle border, an optional title and an accent rule
/// beneath it. Lay several out side by side with `dew-columns`.
///
/// Example: `#dew-card(title: [Pros])[Content]`
///
/// - title (content, none): An optional bold title above the body.
#let dew-card(title: none, body) = context {
  let c = _dew-colors.get()
  block(
    width: 100%,
    above: 0.4em,
    below: 0.4em,
    radius: 0.7em,
    fill: soft(c.neutral-dark, 6%),
    stroke: 0.75pt + soft(c.neutral-dark, 30%),
    inset: (x: 1.1em, y: 0.7em),
  )[
    #if title != none [
      // The rule goes into a stack: a standalone rect would reserve a full
      // font line box (leading), which reads as a huge gap.
      #stack(
        spacing: 0.6em,
        text(weight: "bold", fill: c.neutral-darkest)[#title],
        rect(
          width: 2.5em,
          height: 2.5pt,
          radius: 999pt,
          fill: c.primary,
        ),
      )
      #v(-0.4em)
    ]
    #body
  ]
}

/// A key-point box with a bold primary border — for the takeaway you do not
/// want the audience to miss.
///
/// Example: `#dew-keypoint(title: [Takeaway])[Content]`
///
/// - title (content, none): An optional bold title in the primary color.
#let dew-keypoint(title: none, body) = context {
  let c = _dew-colors.get()
  block(
    width: auto,
    above: 0.4em,
    below: 0.4em,
    radius: 0.7em,
    fill: soft(c.primary, 20%),
    stroke: 2.5pt + c.primary,
    inset: (x: 1.1em, y: 0.9em),
  )[
    #if title != none [
      #text(weight: "bold", fill: c.primary)[#title]
      #v(-0.4em)
    ]
    #body
  ]
}

/// A quote with an accent bar and an optional right-aligned author.
///
/// Example: `#dew-quote(author: [Someone])[Content]`
///
/// - author (content, none): An optional attribution line.
#let dew-quote(author: none, body) = context {
  let c = _dew-colors.get()
  block(
    width: 100%,
    above: 0.5em,
    below: 0.5em,
    clip: true,
    inset: 0pt,
  )[
    #place(
      top + left,
      rect(
        width: 0.2em,
        height: 100%,
        fill: c.primary,
      ),
    )
    #pad(x: 1em, y: 0.1em)[
      #text(style: "italic", size: 1.05em)[#body]
      #if author != none [
        #v(0.4em)
        #align(right)[
          #text(size: 0.9em, fill: c.neutral-dark)[— #author]
        ]
      ]
    ]
  ]
}

/// A small inline pill for tags or labels. Works inside text and headings.
///
/// Example: `#dew-badge(kind: "success")[Stable]`
///
/// - kind (str): One of the semantic kinds `"note"`, `"tip"`, `"secondary"`,
///   `"info"`, `"success"`, `"warning"`, `"danger"`. Default is `"note"`
///   (the theme's primary color).
///
/// - color (color, none): An explicit color; overrides `kind`.
#let dew-badge(kind: "note", color: none, body) = context {
  let c = _dew-colors.get()
  let base = if color != none {
    color
  } else {
    _callout-color(c, kind, "badge")
  }
  box(
    radius: 999pt,
    fill: soft(base, 14%),
    inset: (x: 0.5em, y: 0.18em),
  )[
    #text(
      size: 0.72em,
      weight: "bold",
      fill: base,
      tracking: 0.4pt,
    )[#body]
  ]
}

/// A centered accent divider with breathing room above and below.
///
/// Example: `#dew-divider()`
///
/// - width (length, ratio): The width of the rule.
#let dew-divider(width: 35%) = context {
  let c = _dew-colors.get()
  block(width: 100%, inset: (y: 0.6em))[
    #align(center)[
      #rect(
        width: width,
        height: 2.5pt,
        radius: 999pt,
        fill: c.primary,
      )
    ]
  ]
}

/// Split content into `count` equal columns with a gutter — handy for laying
/// cards or callouts out side by side.
///
/// Example: `#dew-columns(2)[#dew-card[..]][#dew-card[..]]`
///
/// - count (int): The number of columns. Can also be given as the first
///   positional argument: `#dew-columns(2)[..][..]`.
#let dew-columns(count: 2, ..children) = {
  let kids = children.pos()
  if kids.len() > 0 and type(kids.first()) == int {
    count = kids.first()
    kids = kids.slice(1)
  }
  grid(
    columns: (1fr,) * count,
    gutter: 1.2em,
    ..kids,
  )
}

/// Touying dewfall theme.
///
/// Example:
///
/// ```typst
/// #show: dewfall-theme.with(aspect-ratio: "16-9", colors: (primary: teal))
/// ```
///
/// The default colors:
///
/// ```typ
/// config-colors(
///   primary: rgb("#0E7490"),
///   accent: rgb("#06B6D4"),
///   secondary: rgb("#7C3AED"),
///   info: rgb("#2563EB"),
///   success: rgb("#16A34A"),
///   warning: rgb("#D97706"),
///   danger: rgb("#DC2626"),
///   neutral-darkest: rgb("#0F172A"),
///   neutral-dark: rgb("#475569"),
///   neutral-light: rgb("#F1F5F9"),
///   neutral-lightest: rgb("#FFFFFF"),
/// )
/// ```
///
/// The semantic colors (`secondary`, `info`, `success`, `warning`,
/// `danger`) are what `dew-callout` and `dew-badge` kinds map to; dark
/// palettes should override them with brighter variants.
///
/// - aspect-ratio (string): The aspect ratio of the slides. Default is `16-9`.
///
/// - font (str, array): The font (stack) of the slides. Default is `("Adwaita Sans", "Noto Sans", "DejaVu Sans")`.
///
/// - title-page (dictionary): The configuration of the title slide. Default is `(datetime-format: "[weekday], [day]. [month repr:long] [year]", style: "filled", radius: 0.6em, width: 80%, inset: 1.2em)`.
///   - style (string): One of `"simple"` (plain), `"ruled"` (with an accent
///     rule) or `"filled"` (solid box).
///   - radius (length): The radius of the filled title box.
///   - width (ratio): The width of the title block.
///   - inset (length): The inset of the filled title box.
///   - datetime-format (str, none): The format of the date. Default is `"[weekday], [day]. [month repr:long] [year]"`.
///
/// - header (dictionary): The configuration of the header. Default is `(style: "dots", height: 2em, margin: 1em, x: 2em, display-section: false, display-subsection: true, linebreaks: false, short-heading: true, inline: false)`.
///   - style (string): One of `"dots"`, `"list"`, `"simple"`, a function, or any of those with the `-filled` suffix.
///   - height (length): The height of the header.
///   - margin (length): The margin below the header.
///   - x (length): The horizontal margin of header and footer content.
///   - display-section (boolean): Whether sections are displayed in the mini-slides.
///   - display-subsection (boolean): Whether subsections are displayed in the mini-slides.
///   - linebreaks (boolean): Whether line breaks are in between links in the mini-slides.
///   - short-heading (boolean): Whether the mini-slides use short headings.
///   - inline (boolean): Whether the mini-slides are displayed inline.
///
/// - footer (dictionary): The configuration of the footer. Default is `(height: 2em, margin: 0.5em, left: self => self.info.title, mid: self => utils.display-info-date(self), right: page counter, show-progress: true)`.
///   - left/mid/right (content, function): The three cells of the footer.
///   - show-progress (boolean): Whether the progress bar is shown.
///
/// - new-section (dictionary): The configuration of the new-section slides. Default is `(style: auto, width: auto, inset: 2em, radius: 1em, numbered: true, header: false, footer: false)`.
///   - style (string): One of `"simple"` (plain), `"ruled"` (with an accent
///     rule), `"filled"` (solid box), `"outline"` (progressive outline), `none` or a function. Defaults to the title-page style.
///   - numbered (boolean): Whether section slides show the section number.
///     The number itself comes from the deck's `heading` numbering; decks
///     with `numbering: none` never show one.
///   - header/footer (boolean): Whether header and footer are shown.
///
/// - outline-depth (int): The depth of the outline slide. Default is `self.slide-level`.
///
/// - alpha (fraction, float): The alpha of transparency for progressive outlines and mini-slides. Default is `60%`.
///
/// - colors (dictionary): The colors of the theme, see above. Any subset
///   may be given; missing keys fall back to `default-colors`. Ready-made
///   light/dark palettes live in `dew-palettes` (e.g.
///   `dew-palettes.ember.dark`); `example.typ` selects one via the
///   `palette` input.
///
/// - subslide-preamble (content, function): The preamble of the subslide. Default is `dew-slide-title` — a small primary bar next to the current heading — which the outline slides reuse for their titles.
///
/// The theme also provides content components — `dew-callout`, `dew-card`,
/// `dew-keypoint`, `dew-quote`, `dew-badge`, `dew-divider` and
/// `dew-columns` — which follow the theme (and dark) palette automatically.
#let dewfall-theme(
  aspect-ratio: "16-9",
  font: default-font,
  title-page: none,
  header: none,
  footer: none,
  new-section: none,
  outline-depth: auto,
  alpha: 60%,
  subslide-preamble: self => dew-slide-title(
    self,
    utils.display-current-heading(depth: self.slide-level, style: auto),
  ),
  colors: none,
  ..args,
  body,
) = {
  title-page = _dew-merge(
    (
      datetime-format: "[weekday], [day]. [month repr:long] [year]",
      style: "filled",
      radius: 0.6em,
      width: 80%,
      inset: 1.2em,
    ),
    title-page,
  )
  header = _dew-merge(
    (
      style: "dots",
      height: 2em,
      margin: 1em,
      x: 2em,
      display-section: false,
      display-subsection: true,
      linebreaks: false,
      short-heading: true,
      inline: false,
    ),
    header,
  )
  footer = _dew-merge(
    (
      height: 2em,
      margin: 0.5em,
      left: self => self.info.title,
      mid: self => utils.display-info-date(self),
      right: context utils.slide-counter.display() + " / " + utils.last-slide-number,
      show-progress: true,
    ),
    footer,
  )
  new-section = _dew-merge(
    (
      style: auto,
      width: auto,
      inset: 2em,
      radius: 1em,
      numbered: true,
      header: false,
      footer: false,
    ),
    new-section,
  )
  colors = _dew-merge(default-colors, colors)

  if not _title-styles.contains(title-page.style) {
    panic(_style-message("Title page", _title-styles))
  }
  if new-section.style == auto {
    new-section.style = title-page.style
  }

  set text(font: font, size: 20pt)
  set par(justify: true)

  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header-ascent: 0em,
      footer-descent: 0em,
      margin: (top: header.height + header.margin, bottom: footer.height + footer.margin, x: header.x),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: notes,
      new-section-slide-fn: if new-section.style != none { new-section-slide } else { none },
    ),
    config-methods(
      init: (self: none, body) => {
        // Publish the palette for the components (they cannot see `self`).
        _dew-colors.update(self.colors)

        show heading: set text(fill: self.colors.neutral-darkest)

        // Code blocks become soft rounded panels, inline code picks up the
        // primary color.
        show raw.where(block: true): it => block(
          width: 100%,
          above: 0.4em,
          below: 0.4em,
          radius: 0.5em,
          fill: soft(self.colors.neutral-dark, 6%),
          inset: (x: 0.9em, y: 0.7em),
          it,
        )
        show raw.where(block: false): set text(fill: self.colors.primary)

        body
      },
      alert: utils.alert-with-primary-color,
    ),
    // save the variables for later use
    config-store(
      title: title-page,
      header: header,
      footer: footer,
      new-section: new-section,
      outline-depth: outline-depth,
      alpha: alpha,
      subslide-preamble: subslide-preamble,
    ),
    config-colors(..colors),
    ..args,
  )

  set page(fill: colors.neutral-lightest)

  body
}

