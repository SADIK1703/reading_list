# PLAN.md — Flutter portfolio monorepo (Reading List + minimal .NET)

Legend: `[ ]` todo · `[x]` done. Tick a box in the same commit that finishes the task.
Task IDs (`P4.7`) are stable; refer to them in prompts and commits. Time estimates are indicative (part-time, ~6–8 weeks).

---

## 1. Goal

Demonstrate Flutter depth with a **real product**, not a demo gallery. A recruiter or interviewer should be able to:

1. Open the **web showcase**, use the embedded app, and see the summary and code of the screen they are on.
2. Install the **APK** from GitHub Releases and use the app offline.
3. Read the repo: clear architecture, ADRs, tests, CI.

Non-goals: a big backend, store releases, social features, anything that needs paid services.

## 2. Scope

**MVP** (must ship): guest + signed-in modes, save/list/search/tag/archive/delete-with-undo, offline-first sync, onboarding with starter pack, TR/EN, light/dark, adaptive layouts, Android share-to-save, web showcase with code panel, CI, APK release.

**Later** (only after MVP): biometric lock, home-screen widgets, iOS share extension, accessibility/performance write-ups, wasm check.

**Stretch** (see Backlog): live phone↔web pairing, link metadata fetch, state-management comparison repo.

### Execution order (differs from the phase numbers below)

1. **Website** — P0, then P8.1 (landing, personal content), P8.7 (early deploy), then P8.2–P8.4 skeleton and P7.1 (`extract_regions`) as the app grows.
2. **App** — P3.1–P3.3, P3.5, P3.6, P4.1–P4.6, P4.8 (local Drift only, no sync), P7.3, P6.4; then embed it in the website (P8.2).
3. **Data + backend** — P1.*, P2.*, P4.7 (sync engine), P4.9 (developer menu).
4. **Mobile update** — P3.4 (Supabase auth), connect to the backend, P5.* (native, Android first), P9.*.

## 3. Architecture

```
            data/ (schemas + seed + i18n + showcase manifest)
              │  tools/sync_seed
   ┌──────────┼───────────────────────────┐
   ▼          ▼                           ▼
 api (.NET)  packages/reading_app ◄── packages/{core, design_system, native_bridge}
   ▲          ▲                 ▲
   │          │                 │
 Supabase   apps/mobile     apps/showcase_web
 (Auth+PG)  (thin shell)    (landing + phone frame + code panel; seed-only, no backend)
```

Locked decisions (change only through an ADR):

| Topic | Decision |
|---|---|
| Repo | Monorepo, Dart pub workspace; `data/` is self-contained so it can be extracted later |
| Apps | `mobile` (shell) and `showcase_web`; the product lives in the `reading_app` package |
| State / routing | Riverpod, go_router (StatefulShellRoute, typed routes) |
| Local DB | Drift (works on mobile and web) |
| Network | Dio behind repository interfaces |
| Auth | Supabase Auth from Flutter; .NET only validates the JWT. Guest mode = local-only |
| Backend | .NET minimal API, EF Core + Npgsql → Supabase Postgres |
| Hosting | API: Render or Koyeb (Docker). Web: Cloudflare Pages or GitHub Pages. APK: GitHub Releases |
| Data/contracts | JSON Schema in `data/schemas`; Dart and C# models hand-written; CI validates data and deserializes every seed file in both stacks. API contract = OpenAPI from the backend |
| Tooling | Repo scripts are Dart (`tools/`), no Node dependency |
| Language | Code, docs, commits in English; UI in TR + EN |

## 4. Domain model & API

**ReadingItem** (client generates the UUID):
`id`, `url`, `title`, `summary?`, `siteName?`, `tags[]`, `status` (`unread|reading|done|archived`), `favorite`, `isPrivate`, `progress` (0..1), `createdAt`, `updatedAt`, `deletedAt?` (tombstone), `seedId?` (starter-pack dedupe). Server adds `userId`, `serverUpdatedAt` (pull cursor).

**Sync** (offline-first): all UI reads/writes hit Drift. Writes enqueue an outbox row. Push outbox → `PUT /v1/items/{id}`; pull with a `serverUpdatedAt` cursor. Conflict policy: last-write-wins on `updatedAt` (documented in an ADR). Deletes are tombstones, so no DELETE endpoint.

**Endpoints** (keep to this list):
- `GET /health`, `GET /health/db`
- `GET /v1/items?updatedSince=&limit=&cursor=` (includes tombstones)
- `PUT /v1/items/{id}` (upsert; rejects older `updatedAt` by returning the current server version)

Simulated latency/failures for loading/error demos are **client-side** (Dio interceptor / repository decorator, controlled from the Developer menu), so they also work in the backend-less web showcase.

## 5. Phases

### Phase 0 — Repo foundation (≈ 2–3 days)
- [x] **P0.1** Monorepo skeleton: pub workspace root, folder layout from `CLAUDE.md`, `.gitignore`, `.editorconfig`, LICENSE, README stub.
- [x] **P0.2** Create packages (`core`, `design_system`, `reading_app`, `native_bridge`) and apps (`mobile` with android+ios, `showcase_web` with web). Everything compiles, `ReadingApp` renders a placeholder.
- [x] **P0.3** CI workflow: format, analyze, test for the workspace.
- [ ] **P0.4** Choose strict lint set; ADR-0001 (state management: Riverpod) and ADR-0002 (monorepo structure). *Lint set done, ADR drafts exist; the "why" sections are for the owner to write.*
- **Done when:** `flutter analyze` and `flutter test` are green locally and in CI.

### Phase 1 — Data & contracts (≈ 2–3 days)
- [ ] **P1.1** JSON Schemas: `reading-item`, `starter-pack`, `screen-manifest`, `showcase-content` (projects, skills, timeline).
- [ ] **P1.2** Seed data: ~12 starter reading items (stable public docs/blog URLs on Flutter, Dart, .NET, architecture; own-words summaries), bilingual where text is shown.
- [ ] **P1.3** `tools/bin/validate_data.dart` + CI workflow `ci-data.yml`.
- [ ] **P1.4** `tools/bin/sync_seed.dart`: copies seed to `reading_app` assets, `showcase_web` assets, and `api` embedded resources. CI fails if copies drift.
- [ ] **P1.5** Dart models (`core`) and C# models, plus tests deserializing every seed file in both stacks.
- **Done when:** a bad seed file fails CI; both stacks load all seeds in tests.

### Phase 2 — Minimal .NET API (≈ 3–4 days)
- [ ] **P2.1** Solution: minimal API project + test project, `/health`, OpenAPI, ProblemDetails, multi-stage Dockerfile.
- [ ] **P2.2** EF Core + Npgsql, `Items` table, migrations, connection string from env. Check the Supabase pooler mode and set Npgsql options accordingly.
- [ ] **P2.3** Supabase JWT validation (issuer/JWKS), user id from `sub`, all queries user-scoped; enable RLS on the table as defense in depth.
- [ ] **P2.4** `GET /v1/items` (cursor) and `PUT /v1/items/{id}` (LWW), input validation, rate limiting, CORS.
- [ ] **P2.5** Tests: xUnit + `WebApplicationFactory` (Testcontainers if time allows).
- [ ] **P2.6** CI + deploy to Render/Koyeb; `/health/db` implemented; document env vars in `api/README.md`.
- **Done when:** the deployed API returns 200 on `/health` and a Supabase-token-authenticated PUT/GET round-trips.

### Phase 3 — App foundation (≈ 1 week)
- [ ] **P3.1** `design_system`: tokens, Material 3 light/dark theme, breakpoints (compact/medium/expanded) *(breakpoints and `ResponsiveValue`/`fluidSize` done, see ADR-0004)*, shared `LoadingView` (skeleton), `ErrorView` (retry), `EmptyView`.
- [ ] **P3.2** App shell: go_router `StatefulShellRoute` with Library / Search / Settings, typed routes, adaptive navigation (bottom bar → rail → side menu), 404 page.
- [ ] **P3.3** DI and state: Riverpod setup *(landing page already on Riverpod with codegen, see ADR-0003; `reading_app` still to do)*, repository interfaces, `PlatformCapabilities` interface in `native_bridge` (with no-op default).
- [ ] **P3.4** Auth: guest mode by default, Supabase sign-in/up, session restore, route guards/redirects. ADR on guest vs signed-in.
- [ ] **P3.5** Onboarding (animated) with starter-pack import (dedupe by `seedId`).
- [ ] **P3.6** l10n TR/EN wired; no hard-coded strings.
- **Done when:** navigating the shell works on phone and wide layouts; redirect/guard logic has tests.

### Phase 4 — Reading list features (≈ 1.5–2 weeks)
- [ ] **P4.1** Drift schema (items, tags, outbox), local repository, web-compatible setup.
- [ ] **P4.2** Library list: paged from Drift, skeleton while loading, pull-to-refresh (triggers sync), empty state.
- [ ] **P4.3** Item detail: Hero transition, deep link `/item/:id`, edit tags/status/favorite/progress.
- [ ] **P4.4** Add item: form + validation, URL normalization, duplicate detection.
- [ ] **P4.5** Search: debounced, cancellable, tag/status filters, local full-text search.
- [ ] **P4.6** Archive/delete with undo (optimistic update, rollback on failure).
- [ ] **P4.7** Sync engine: outbox push, cursor pull, LWW, retry with backoff, sync status indicator, offline banner. Unit tests with fakes.
- [ ] **P4.8** Consistent failure model (`core`), mapped to `ErrorView` + retry.
- [ ] **P4.9** Developer menu (Settings): simulated latency, failure rate, offline toggle; implemented as Dio interceptor / repository decorator.
- **Done when:** the full flow works in airplane mode and re-syncs afterwards; every screen is tested in loading/data/empty/error.

### Phase 5 — Native integration (≈ 1 week; Android first)
- [ ] **P5.1** Pigeon setup in `native_bridge`; define APIs (share intake, biometrics, haptics); web/no-op implementations.
- [ ] **P5.2** Android: receive `ACTION_SEND` (text/plain) from other apps → open Add flow prefilled.
- [ ] **P5.3** Biometric lock for private items (Android BiometricPrompt; iOS LocalAuthentication).
- [ ] **P5.4** Android home-screen widget ("pick of the day" from the local DB).
- [ ] **P5.5** *(needs a Mac)* iOS Share Extension (+ App Group) and WidgetKit widget.
- [ ] **P5.6** `docs/native.md`: what runs where, with a diagram; list of the native files for reviewers.
- **Done when:** sharing a URL from Chrome on Android creates an item in the app.

### Phase 6 — Craft & polish (≈ 1 week)
- [ ] **P6.1** Animations: onboarding, list transitions, reading-progress ring (CustomPainter).
- [ ] **P6.2** Accessibility pass (semantics, contrast, large text) + golden tests for `design_system`.
- [ ] **P6.3** Performance pass with DevTools; before/after notes in `docs/performance.md`.
- [ ] **P6.4** Wide layouts: list–detail two-pane on tablet/web.
- [ ] **P6.5** Integration tests for core flows; run in CI where feasible.

### Phase 7 — Showcase mechanism (≈ 3–4 days)
- [ ] **P7.1** `tools/bin/extract_regions.dart`: reads `// #region showcase:<id>` blocks → `generated/snippets.json`. CI cross-checks ids with the manifest (both directions).
- [ ] **P7.2** `data/showcase/screens.json` manifest + i18n texts (see §6).
- [ ] **P7.3** Public API on `ReadingApp`: route-change stream, injectable repositories/capabilities, showcase-mode flag.
- [ ] **P7.4** In-app "How it's built" bottom sheet (visible when showcase mode is on in Settings), fed by the same manifest and snippets.

### Phase 8 — Web showcase (≈ 1 week)
- [x] **P8.1** Landing: hero, about, skills, projects, timeline (content from `data/`), responsive, theme toggle. *Done with content in `apps/showcase_web/lib/content/content.dart` (TR + EN); moving it to `data/` is part of P1/P7.*
- [ ] **P8.2** Phone frame embedding `ReadingApp` with in-memory/seed repositories and web `PlatformCapabilities`.
- [ ] **P8.3** Code panel: screen summary, tags, syntax-highlighted snippets, GitHub links; driven by the route stream.
- [ ] **P8.4** Narrow layout: app full-screen, panel as a bottom sheet.
- [ ] **P8.5** "Native" section: GIF/video of share-to-save, widget, biometrics (these cannot run in the web embed).
- [ ] **P8.6** Performance: deferred loading, size budget, try the wasm build; record numbers in `docs/performance.md`.
- [x] **P8.7** Deploy via CI to Cloudflare Pages or GitHub Pages. *GitHub Pages: `.github/workflows/deploy-pages.yml` publishes `apps/showcase_web` to `https://sadik1703.github.io/reading_list/` after `ci` is green on `main`.*
- **Done when:** a public URL works on phone and desktop.

### Phase 9 — Release & documentation (≈ 3 days)
- [ ] **P9.1** `release-apk.yml`: tag → signed APK → GitHub Release (keystore only in repo secrets).
- [ ] **P9.2** README: pitch, GIFs, architecture diagram, live links, tech table, "where to look" guide.
- [ ] **P9.3** `docs/architecture.md` and ADRs complete; badges.
- [ ] **P9.4** Scheduled keep-alive workflow (see §7).
- [ ] **P9.5** Draft CV/LinkedIn bullets from what was actually built.

## 6. Showcase mechanism (spec)

Region markers in code:

```dart
// #region showcase:search-debounce
// ... ≤ 30 lines ...
// #endregion
```

Manifest entry in `data/showcase/screens.json`:

```json
{
  "schemaVersion": 1,
  "screens": [
    {
      "route": "search",
      "titleKey": "showcase.search.title",
      "summaryKey": "showcase.search.summary",
      "tags": ["routing", "debounce", "state"],
      "regions": ["search-debounce", "search-filters"],
      "files": ["packages/reading_app/lib/src/features/search/..."],
      "media": null
    }
  ]
}
```

Rules: every `regions` id must exist in code and every marker must be referenced; `route` values map to named go_router routes; texts live in `data/i18n`.

## 7. Operations notes (free tiers)

- Supabase free projects pause after about 7 days of inactivity; Render's free web service sleeps after about 15 minutes and cold-starts in 30+ seconds. Re-check current limits before relying on them.
- Keep-alive: a scheduled GitHub Action calls `/health/db` every few days (wakes the API and touches the DB).
- Treat cold start as a feature: the app shows a friendly "waking up the server" state.
- Secrets: Supabase URL/anon key via `--dart-define`; API connection string and JWT settings via host env vars; signing keystore via GitHub secrets.

## 8. Risks

| Risk | Mitigation |
|---|---|
| iOS parts need a Mac and Xcode | Android first; P5.5 is optional |
| Scope creep | MVP list in §2; ideas go to Backlog |
| Flutter web bundle size / first load | Deferred loading, size budget, wasm check (P8.6) |
| Free-tier policy changes | Verify before depending; keep deploy config portable (Docker) |
| Generated code the owner cannot explain | Rule 8 in `CLAUDE.md`; ADRs written in the owner's own words |
| Web embed hides native features | Native section with media (P8.5) |

## 9. Open questions

- [ ] Final app name (working name: `reading_app`)
- [x] Do you have a Mac for iOS work (P5.5)? Yes (macOS, Xcode installed)
- [ ] Native language preference for custom native code (Kotlin / Swift)
- [ ] License (default: MIT, applied) and custom domain
- [x] Public GitHub URL of this repo: https://github.com/SADIK1703/reading_list (the landing's "Reading List" project has no source link yet)

## 10. Working with Claude Code

Per session:
1. Start in plan mode for the first task of a phase; skip it for small tasks.
2. One task per session, one commit per task.
3. Ask Claude to run format, analyze and tests, tick the checkbox, and summarize what changed.
4. Read the diff. For every ADR, rewrite the "why" in your own words.

Kick-off prompts:

```text
Read CLAUDE.md and PLAN.md. Do P0.1 and P0.2 only. Propose the exact folder and
pubspec layout first, then implement it, and make sure `flutter analyze` and
`flutter test` pass.
```

```text
Read CLAUDE.md and PLAN.md. Do P4.7 (sync engine). First explain the design
(outbox states, retry/backoff, conflict handling) and list the tests you will
write. Wait for my OK before coding.
```

```text
Read CLAUDE.md and PLAN.md. Review everything in Phase 3 against the working
agreement: missing tests, hard-coded strings, UI states not covered. Report only;
do not change code.
```

## 11. Backlog (not in MVP)

- Live pairing: QR on the web showcase, phone streams route events (Supabase Realtime or SignalR)
- `GET /v1/metadata?url=` for title/site extraction, with SSRF guards (block private IPs, timeouts, size cap)
- Separate small repo comparing the same feature in Riverpod vs Bloc
- Play Store release
