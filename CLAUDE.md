# CLAUDE.md — working agreement

Read `PLAN.md` first. Execution order (differs from the phase numbering in PLAN.md):
**website → app (embedded in website) → data + backend → mobile update.**

## Layout
- `apps/mobile` thin shell (Android + iOS) · `apps/showcase_web` landing + phone frame + code panel
- `packages/{core,design_system,reading_app,native_bridge}` — the product lives in `reading_app`
- `data/` schemas, seed, i18n, showcase manifest · `api/` .NET minimal API · `tools/` Dart scripts · `docs/adr/` decisions
- Dart pub workspace at the root; every member has `resolution: workspace`.

## Rules
1. Code, docs and commits in English; UI strings in TR + EN via l10n — no hard-coded UI strings.
2. One task ID (e.g. `P4.7`) per commit; tick its box in `PLAN.md` in the same commit.
3. Before finishing: `dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test` all green.
4. Every screen covers loading / data / empty / error states, each tested.
5. Showcase snippets are `// #region showcase:<id>` blocks of ≤30 lines, referenced by `data/showcase/screens.json`.
6. Locked decisions (Riverpod, go_router, Drift, Dio, Supabase Auth + .NET JWT validation) change only via an ADR.
7. Repo scripts are Dart (`tools/`), no Node.
8. Don't generate code the owner can't explain; ADR "why" sections are written by the owner.

## Commands
- `flutter pub get` (workspace root), `dart format .`, `flutter analyze`.
- Tests run per member: `cd apps/showcase_web && flutter test`.
- After changing an `@riverpod` provider: `cd apps/showcase_web && dart run build_runner build --delete-conflicting-outputs` (generated `*.g.dart` are committed).
- `labs/design_lab` is a frozen archive of the explored landing designs; don't maintain it.
