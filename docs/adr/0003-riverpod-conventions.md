# ADR-0003: Riverpod conventions

- Status: accepted (decisions by the owner, 2026-11-30); "Why" still to be written by the owner
- Date: 2026-11-30

## Context
ADR-0001 picks Riverpod. The landing page (`apps/showcase_web`) was the first code to use it, so it fixes the conventions the product package (`reading_app`) will follow.

## Decision
1. **Codegen.** Providers are `@riverpod` functions or classes; no hand-written `Provider(...)`.
2. **Providers live in `lib/state/`**, one concern per file (`language.dart`, `theme_mode.dart`, `link_opener.dart`).
3. **All state is in providers**, including UI state such as the scroll controller, the section anchors and the active section (`state/page_navigation.dart`). The only thing kept inside a widget is machinery that belongs to that widget alone and that nothing else reads: animation controllers and tickers (`Reveal`, `Highlight`) and hover/focus feedback (`Pressable`). That is a rule about ownership, not an exception: if a second widget needs it, or it should survive the widget, it becomes a provider.
4. **Side effects behind an interface, exposed as a provider** (`LinkOpener`), so tests and the showcase embed replace it with `overrideWithValue`.
5. **Start values are providers too** (`initialLanguage`): the notifier reads it, tests and embedders override it.
6. **Widgets use `ConsumerWidget`/`ConsumerStatefulWidget`**; text goes through `ref.t(Localized)`.
7. No exceptions for "small" screens: everything shared or observable goes through providers.

8. **Motion goes through shared classes in `lib/motion/`**, driven by enums with defaults: `Motion` (timings and curves), `HoverSurface` + `HoverEffect` (hover feedback), `Appear` + `Entrance`/`Trigger` (entrances), `AutoScroll` + `ScrollStyle` (programmatic scrolling). No inline durations or curves in widgets; reduced-motion is handled inside these classes.
9. **Page navigation is index-based**: the page is a `ScrollablePositionedList`; sections are items, the active section comes from the visible item positions, and "go to section" is `AutoScroll.toIndex`. No `GlobalKey`s or render-box measuring.

## Why
_TODO (owner): rewrite in your own words._

## Consequences
- `scrollable_positioned_list` (index-based scrolling) was last released in 2023-05. It resolves and works on Flutter 3.50 today; if it breaks, `AutoScroll` and `ActiveSection` are the only two places to replace.
- Every test wraps the app in a `ProviderScope(overrides: …)`; there is a test for each provider and one proving a link goes through the overridden `LinkOpener`.
- `reading_app` repositories will be providers overridden by `showcase_web` (PLAN P7.3).
