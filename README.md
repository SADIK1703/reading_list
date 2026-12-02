# Reading List

Flutter portfolio monorepo: an offline-first reading list app, a web showcase that embeds it next to its own code, and a small .NET API.

**Live:** https://sadik1703.github.io/reading_list/ (the landing page; the embedded app comes in a later phase)

```
apps/mobile         Android + iOS shell
apps/showcase_web   landing + phone frame + code panel
packages/           core, design_system, reading_app, native_bridge
data/ api/ tools/   contracts and seed, .NET API, Dart scripts (filled in later phases)
docs/adr/           architecture decisions
```

Requires Flutter 3.50+ (Dart 3.14+).

```sh
flutter pub get      # resolves the whole workspace
flutter analyze
cd packages/reading_app && flutter test   # tests run per member
```

See `CLAUDE.md` for the working agreement.
