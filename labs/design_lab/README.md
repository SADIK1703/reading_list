# design_lab

Archive of the landing-page designs explored before choosing one for `apps/showcase_web`
(state of 2026-11-30, before the Riverpod migration). It is a runnable web app of its own.

```sh
cd labs/design_lab
flutter run -d web-server --web-port 8081
```

- The pill at the bottom switches designs; `?design=<id>&theme=dark&lang=en` presets one
  (ids: `brutal`, `quiet`, `bento`, `terminal`, `quietBento`, `quietTerminal`, `terminalSans`, `mix`).
- `compare.html` shows several side by side (serve a release build: `flutter build web`, then any static server).
- A design is a palette + a `Look` in `lib/theme/landing_theme.dart`; to adopt one, copy those
  two definitions and the widget branches that read `look.*` into the real app.
- `mix` is the design that was chosen; the real app has it as its only design.

Not maintained: the content and widgets here will drift from `apps/showcase_web`.
Screenshots of every design: `docs/design-explorations/screenshots/`.
