# ADR-0002: Monorepo with a Dart pub workspace

- Status: proposed
- Date: 2026-11-30

## Context
One product (`reading_app`) is shipped by two shells (mobile, web showcase) and backed by a .NET API sharing contracts in `data/`.

## Decision
Single repository, Dart pub workspace (`resolution: workspace`), thin apps under `apps/`, reusable code under `packages/`, self-contained `data/` so it can be extracted later.

## Why
_TODO (owner): rewrite in your own words._

## Consequences
One `pubspec.lock`, one CI; `api/` is outside the workspace and built separately.
