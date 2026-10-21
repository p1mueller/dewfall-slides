// This theme is inspired by Dewdrop written by https://github.com/OrangeX4
// https://github.com/touying-typ/touying/blob/main/themes/dewdrop.typ

// TODO: Clean up


#import "@preview/touying:0.7.4": *

#let cell = block.with(
  width: 100%,
  height: 100%,
  above: 0pt,
  below: 0pt,
  outset: 0pt,
  breakable: false,
)

#let framed-text(width: auto, radius: 1em, inset: 1em, style: "filled", self, body) = {
  let (bg_color, fg_color) = if style == "filled" {
    (self.colors.primary, self.colors.neutral-lightest)
  } else {
    (self.colors.neutral-lightest, self.colors.primary)
  }
  // Title & subtitle
  block(
    fill: bg_color,
    width: width,
    radius: radius,
    block(
      inset: inset,
      text(fill: fg_color, body)
        + (
          if style == "ruled" {
            align(center, line(length: 100%, stroke: fg_color))
          }
        ),
    ),
  )
}


#let simple-navigation(
  self: none,
  short-heading: true,
  primary: white,
  secondary: gray,
  background: black,
  logo: none,
) = (
  context {
    let body() = {
      let sections = query(heading.where(level: 1, outlined: true))
      if sections.len() == 0 {
        return
      }
      let current-page = here().page()
      set text(size: 0.8em)
      let items = ()
      for (section, next-section) in sections.zip(sections.slice(1) + (none,)) {
        items.push({
          set text(fill: if section.location().page() <= current-page
            and (
              next-section == none or current-page < next-section.location().page()
            ) {
            primary
          } else {
            secondary
          })
          box(inset: 0.0em)[#link(
            section.location(),
            if short-heading {
              utils.short-heading(self: self, section)
            } else {
              section.body
            },
          )<touying-link>]
        })
        items.push([])
      }

      let columns = if items.len() >= 2 { (auto,) + (int(items.len() / 2) - 1) * (1fr, auto) } else { auto }
      grid(
        columns: columns,
        ..items,
      )
    }
    block(
      fill: background,
      inset: 0pt,
      outset: 0pt,
      grid(
        align: center + horizon,
        columns: (self.store.header.x, 1fr, self.store.header.x),
        rows: 1.8em,
        gutter: 0em,
        none,
        cell(
          fill: background,
          body(),
        ),
        block(fill: background, inset: 4pt, height: 100%, text(
          fill: primary,
          logo,
        )),
      ),
    )
  }
)



#let dewfall-header(self) = {
  let filled = self.store.header.style.ends-with("-filled")
  if self.store.header.style.starts-with("dots") {
    place(top + center, block(
      height: self.store.header.height,
      width: 100%,
      inset: 0pt,
      fill: if filled { self.colors.primary } else { none },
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
  } else if self.store.header.style.starts-with("list") {
    place(top + center, simple-navigation(
      self: self,
      background: if filled { self.colors.primary } else { none },
      primary: if filled { self.colors.neutral-lightest } else { self.colors.primary },
      secondary: if filled { self.colors.neutral-lightest.darken(25%) } else { self.colors.neutral-darkest },
    ))
  } else if self.store.header.style == "simple" {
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
          size: 20pt,
        )
        v(1fr)
      },
    ))
  } else {
    utils.call-or-display(self.store.header.style)
  }
}

#let dewfall-footer(self) = {
  set text(size: 0.8em)
  place(bottom + center, block(height: self.store.footer.height + 0.5em, width: 100%, inset: 0pt, [
    #if self.store.footer.show-progress {
      components.progress-bar(self.colors.primary, self.colors.primary.lighten(60%))
    }
    #grid(
      columns: (1fr, 1fr, 1fr),
      inset: (x: 1em, y: 0.8em),
      align: (left, center, right),
      text(fill: self.colors.neutral-darkest, utils.call-or-display(
        self,
        self.store.footer.left,
      )),
      text(fill: self.colors.neutral-darkest, utils.call-or-display(
        self,
        self.store.footer.mid,
      )),
      text(fill: self.colors.neutral-darkest, utils.call-or-display(
        self,
        self.store.footer.right,
      )),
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
  let self = utils.merge-dicts(
    self,
    config-page(
      header: dewfall-header,
      footer: dewfall-footer,
    ),
    config-common(subslide-preamble: self.store.subslide-preamble),
  )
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
/// - extra (string, none): The extra information you want to display on the title slide.
#let title-slide(
  config: (:),
  extra: none,
  ..args,
) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(margin: 0em),
    config,
  )
  let info = self.info + args.named()
  let body = {
    set text(fill: self.colors.neutral-darkest)
    set align(center + horizon)
    block(
      width: self.store.title.width,
      inset: 3em,
      {
        // Title & subtitle
        framed-text(
          style: self.store.title.style,
          radius: self.store.title.radius,
          inset: self.store.title.inset,
          self,
          text(size: 1.3em, weight: "bold", info.title)
            + (
              if info.subtitle != none {
                parbreak()
                text(size: 0.9em, info.subtitle)
              }
            ),
        )
        set text(size: .8em)
        if info.author != none {
          block(spacing: 1em, info.author)
        }
        // Institution & contact
        v(1em)
        {
          set text(size: .8em)
          if info.institution != none {
            block(spacing: 1em, info.institution)
          }
          if info.contact != none {
            block(spacing: 1em, info.contact)
          }
        }
        // Date
        v(1em)
        if info.date != none {
          block(spacing: 1em, if self.store.title.datetime-format != none {
            info.date.display(self.store.title.datetime-format)
          } else {
            utils.display-info-date(self)
          })
        }
        // extras
        set text(size: .8em)
        if extra != none {
          block(spacing: 1em, extra)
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
  self = utils.merge-dicts(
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
        start: text(
          1.2em,
          fill: self.colors.primary,
          weight: "bold",
          utils.call-or-display(self, title),
        ),
        text(
          fill: self.colors.neutral-darkest,
          outline(title: none, indent: 1em, depth: self.store.outline-depth, ..args),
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
/// - title (string): The title of the slide. Default is `utils.i18n-outline-title`.
///
/// - body (array): The contents of the slide.
#let new-section-slide(
  config: (:),
  title: utils.i18n-outline-title,
  ..args,
  body,
) = touying-slide-wrapper(self => {
  let outlined = self.store.new-section.style == "outline"
  let ruled = self.store.new-section.style == "ruled"
  self = utils.merge-dicts(
    self,
    config-page(
      header: if self.store.new-section.header { dewfall-header } else { none },
      footer: if self.store.new-section.footer { dewfall-footer } else { none },
    ),
  )
  let setting(title, args, outline, body) = {
    if outline {
      components.adaptive-columns(
        start: text(
          1.2em,
          fill: self.colors.primary,
          weight: "bold",
          utils.call-or-display(self, title),
        ),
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
      if not outlined {
        let style = if ruled { "simple" } else { self.store.new-section.style }
        align(
          horizon + center,
          framed-text(
            style: style,
            width: self.store.new-section.width,
            inset: self.store.new-section.inset,
            radius: self.store.new-section.radius,
            self,
            text(size: 1.3em, text(
              weight: "bold",
              utils.display-current-heading(level: 1, numbered: false),
            ))
              + (
                if ruled {
                  components.progress-bar(
                    height: self.store.new-section.height,
                    self.colors.primary,
                    self.colors.primary.lighten(60%),
                  )
                }
              ),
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
  self = utils.merge-dicts(
    self,
    config,
    config-common(freeze-slide-counter: true),
    // 3em: was 2em scaled by the focus text's own `set text(size: 1.5em)`.
    config-page(fill: self.colors.primary, margin: 3em),
  )
  touying-slide(
    self: self,
    config: config,
    setting: it => align(
      horizon + center,
      text(fill: self.colors.neutral-lightest, size: 1.5em, it),
    ),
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




/// Touying dewfall theme.
///
/// Example:
///
/// ```typst
/// #show: dewfall-theme.with(aspect-ratio: "16-9", config-colors(primary: blue))
/// ```
///
/// The default colors:
///
/// ```typ
/// config-colors(
///   neutral-darkest: rgb("#000000"),
///   neutral-dark: rgb("#202020"),
///   neutral-light: rgb("#f3f3f3"),
///   neutral-lightest: rgb("#ffffff"),
///   primary: rgb("#0c4842"),
/// )
/// ```
///
/// - aspect-ratio (string): The aspect ratio of the slides. Default is `16-9`.
///
/// - navigation (string): The navigation of the slides. You can choose from `"sidebar"`, `"mini-slides"`, and `none`. Default is `"sidebar"`.
///
/// - sidebar (dictionary): The configuration of the sidebar. You can set the width, filled, numbered, indent, and short-heading of the sidebar. Default is `(width: 10em, filled: false, numbered: false, indent: .5em, short-heading: true)`.
///   - width (string): The width of the sidebar.
///   - filled (boolean): Whether the outline in the sidebar is filled.
///   - numbered (boolean): Whether the outline in the sidebar is numbered.
///   - indent (length): The indent of the outline in the sidebar.
///   - short-heading (boolean): Whether the outline in the sidebar is short.
///
/// - mini-slides (dictionary): The configuration of the mini-slides. You can set the height, x, display-section, display-subsection, and short-heading of the mini-slides. Default is `(height: 4em, x: 2em, display-section: false, display-subsection: true, linebreaks: true, short-heading: true)`.
///   - height (length): The height of the mini-slides.
///   - x (length): The x position of the mini-slides.
///   - display-section (boolean): Whether the slides of sections are displayed in the mini-slides.
///   - display-subsection (boolean): Whether the slides of subsections are displayed in the mini-slides.
///   - linebreaks (boolean): Whether line breaks are in between links for sections and subsections in the mini-slides.
///   - short-heading (boolean): Whether the mini-slides are short. Default is `true`.
///   - inline (boolean): Whether the mini-slides are displayed right after the section or subsection link, or on a new line. Default is `false`.
///
/// - footer (content, function): The footer of the slides. Default is `none`.
///
/// - footer-right (content, function): The right part of the footer. Default is `context utils.slide-counter.display() + " / " + utils.last-slide-number`.
///
/// - primary (color): The primary color of the slides. Default is `rgb("#0c4842")`.
///
/// - alpha (fraction, float): The alpha of transparency. Default is `60%`.
///
/// - subslide-preamble (content, function): The preamble of the subslide. Default is `self => block(text(1.2em, weight: "bold", fill: self.colors.primary, utils.display-current-heading(depth: self.slide-level)))`.
#let dewfall-theme(
  aspect-ratio: "16-9",
  title-page: (
    datetime-format: "[weekday], [day]. [month repr:long] [year]",
    style: "filled",
    radius: 1em,
    width: 80%,
    inset: 1em,
  ),
  header: (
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
  footer: (
    height: 2em,
    margin: 1em,
    left: self => self.info.title,
    mid: self => utils.display-info-date(self),
    right: self => self.info.author,
    show-progress: true,
  ),
  new-section: (
    style: auto,
    width: auto,
    height: 4pt,
    inset: 2em,
    radius: 1em,
    header: false,
    footer: false,
  ),
  primary: rgb("#0c4842"),
  outline-depth: auto,
  alpha: 60%,
  subslide-preamble: self => block(
    text(
      1.2em,
      weight: "bold",
      fill: self.colors.primary,
      utils.display-current-heading(depth: self.slide-level, style: auto),
    ),
  ),
  ..args,
  body,
) = {
  title-page = utils.merge-dicts(
    (
      datetime-format: "[weekday], [day]. [month repr:long] [year]",
      style: "filled",
      radius: 1em,
      width: 80%,
      inset: 1em,
    ),
    title-page,
  )
  header = utils.merge-dicts(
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
  footer = utils.merge-dicts(
    (
      height: 2em,
      margin: 0.5em,
      left: self => self.info.title,
      mid: self => utils.display-info-date(self),
      right: self => self.info.author,
      show-progress: true,
    ),
    footer,
  )
  new-section = utils.merge-dicts(
    (
      style: auto,
      width: auto,
      height: 4pt,
      inset: 2em,
      radius: 1em,
      header: false,
      footer: false,
    ),
    new-section,
  )

  if not ("simple", "ruled", "filled").contains(title-page.style) {
    panic([Title page style must be either "simple", "ruled" or "filled"])
  }
  if new-section.style == auto {
    new-section.style = title-page.style
  } else if not ("simple", "ruled", "filled", "outline").contains(new-section.style) {
    panic("Outline style must be either 'simple', 'ruled', 'filled', 'outline'")

  if outline-depth == auto {
    outline-depth = self.slide-level
  }

  set text(size: 20pt)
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
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(
      init: (self: none, body) => {
        show heading: set text(self.colors.primary)

        body
      },
      alert: utils.alert-with-primary-color,
    ),
    config-colors(
      neutral-darkest: rgb("#000000"),
      neutral-dark: rgb("#202020"),
      neutral-light: rgb("#f3f3f3"),
      neutral-lightest: rgb("#ffffff"),
      primary: primary,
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
    ..args,
  )

  body
}
