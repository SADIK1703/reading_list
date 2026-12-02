# ADR-0001: State management — Riverpod

- Status: accepted (decisions by the owner, 2026-11-30); "Why" still to be written by the owner
- Date: 2026-11-30

## Context
The app needs compile-safe DI, async state (Drift streams, sync status) and easy test overrides; the web showcase must inject seed-only repositories into the same `ReadingApp`.

## Decision
Riverpod for state and dependency injection, with **code generation** (`@riverpod`, `riverpod_generator`) and `riverpod_lint`.
No exceptions: the landing page uses it too (see ADR-0003 for the conventions). Replacing a dependency in tests or in an embedding app is done with **provider overrides**.

## Why
_TODO (owner): rewrite in your own words._

## Consequences
- Generated `*.g.dart` files are committed; CI regenerates them and fails on a diff.
- `riverpod_lint` runs as an analyzer plugin (`plugins:` in `analysis_options.yaml`), not as a dev dependency.
- Verified on Flutter 3.50 / Dart 3.14 in the pub workspace: `flutter_riverpod 3.5`, `riverpod_generator 4.0`, `build_runner` work.
- A Bloc comparison stays in the backlog.
