# Design explorations (2026-11-30)

Landing-page designs tried for `apps/showcase_web`, kept so any of them can be brought back.
These are screenshots; the code is in `labs/design_lab`.

## The designs

All of them share the same widgets and content (`lib/content/content.dart`); a design is a
palette + a `Look` (shape and layout tokens) in `lib/theme/landing_theme.dart`.
Screenshots are 1440 px wide, Turkish copy, light and dark: `screenshots/<id>-light.png`, `-dark.png`.

| id | What it is |
|---|---|
| `brutal` | Thick black borders, hard offset shadows, poster-size name, yellow highlighter. Bricolage Grotesque + Geist. |
| `quiet` | Single narrow column, hairline rules, no boxes, blue accent. Geist only. |
| `bento` | Rounded pastel cards, pill tags, coral accent, lime highlighter. |
| `terminal` | Mono headings with `$` prompts, thin borders, green accent. |
| `quietBento` | Quiet layout with the Bento palette. |
| `quietTerminal` | Quiet layout with the Terminal palette. |
| `terminalSans` | Terminal layout with the Quiet font (Geist) for headings. |
| `mix` | Latest candidate: Quiet layout + Terminal palette, Bento-style pastel project cards, Bento coral for the role titles in Experience. |

## Running them again

The runnable archive lives in `labs/design_lab` (see its README). The real app,
`apps/showcase_web`, contains only the chosen design (`mix`).

## Phone navigation options (2026-12-02)

Five styles were built and compared: full-screen menu, side drawer, bottom sheet, bottom tab bar,
chips strip. The **bottom tab bar** was chosen (hidden while scrolling). The other four are kept as
source in `phone-nav-options_2026-12-02.zip` (`lib/widgets/phone_nav/`, `lib/state/phone_nav.dart`,
`web/nav_compare.html`); they are not compiled.
