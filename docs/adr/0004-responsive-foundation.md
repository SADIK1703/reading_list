# ADR-0004: Responsive foundation

- Status: proposed; "Why" to be written by the owner 
- Date: 2026-12-02

## Context
The landing page used one ad-hoc breakpoint (900 px) and a few helpers inside `showcase_web`. The product (`reading_app`, PLAN P3.2/P6.4) needs the same ideas on phone, tablet and web, so the base belongs in `packages/design_system`.

## Decision
1. **Size classes by viewport width**, after Material 3: `ScreenSize.compact` (<600), `medium` (600–839), `expanded` (840–1199), `large` (≥1200). Layouts branch on the class, never on device type or platform.
2. **Text size is limited to 80–120%** of the base size (`ClampedTextScale`, `TextScaleLimits`, applied once in `MaterialApp.builder`); inside that range, larger text still counts as a narrower screen (width ÷ text scale). The limit is the owner's decision; note that WCAG 1.4.4 asks for text that can grow to 200%, so browser zoom (which changes the viewport) is the remaining way for low-vision visitors to enlarge the page.
3. **Values per size are data, not `if`s**: `ResponsiveValue<T>(compact: …, medium: …)` with fallback to the next smaller size, read with `context.responsive(value)`; `ResponsiveBuilder` / `ResponsiveLayout` for widgets.
4. **Fluid sizes** (`fluidSize`) interpolate between two sizes across a width range for type and spacing that should not jump at a breakpoint.
5. **Device-dimension helpers**: `context.metrics` (`ScreenMetrics`: width, height, shortest side, percentages) and `w()`, `h()`, `sp()` scale designed-for-390×844 values to the device, clamped to 0.85–1.3 and configurable through `ScreenScale` / `FontScaleBasis`.
6. **`BasePage` is every route's page.** It owns the device insets (descendants see none, so nothing is padded twice). Top/bottom: `rule(page padding, device inset × (1 − ignored share))` with `SafeAreaIgnore` defaulting to half of the inset ignored and `InsetRule.max` (never stacked). Left/right use the full inset. The page padding has a per-size default (`BasePage.defaultPadding`) and can be given per page. Routes are built with `basePageRoute(settings, PageBuilder)`, and `PageBuilder` returns a `BasePage`, so a route cannot be built from a bare widget (keep this contract when go_router arrives, P3.2). Full-bleed pages use `InsetsMode.provide` and read `BasePage.insetsOf`.
7. **Orientation is locked to portrait** (`lockPortrait()`; Android manifest and iOS Info.plist set to portrait, iPad full-screen). Browsers ignore it, so the web layout still has to work in landscape.
8. **Bars that get out of the way while scrolling** use `ScrollVisibilityController` + `HideOnScroll` from the base instead of ad-hoc scroll listeners.
9. App-specific tokens (`gutters`, `sectionGaps`, `roomySize`, type scale) live in the app (`showcase_web/lib/theme/layout.dart`), built from the base.
10. The size class is derived from `MediaQuery`, which is the source of truth, so it is not a provider; nothing stores it.

## Why
_TODO (owner): rewrite in your own words._

## Consequences
- Tests cover every class edge (599/600, 839/840, 1199/1200), extreme widths and 200% text, with the real fonts loaded; an overflow at 200% text at 840 px was found and fixed by decision 2.
- Phone navigation is a **bottom tab bar** (chosen by the owner from five options, archived in `docs/design-explorations/`). It hides while the page scrolls and returns once it is still: the reusable part is in the base (`ScrollVisibilityController` with `ScrollHide.whileScrolling` / `onScrollDown`, `HideOnScroll`, `BarEdge`); the app keeps the controller in a provider and feeds it from a `NotificationListener`.
- `InsetRule.max` is the default instead of `min`: with `min`, a small page padding would let content slide under the notch; `min` stays one parameter away.
- Not done yet: container-based (not viewport-based) breakpoints.
