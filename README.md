# Notice 101

A single-screen student notice board.

Unread notices stand out. Tap a card to expand it in place and mark it read immediately. If the save fails, the UI rolls back and offers Retry — no raw errors.

## How to run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Requires a recent stable Flutter with Dart 3.

```bash
flutter analyze
dart format .
```

## Demo tips

The mock API waits **5 seconds** on every request so skeleton loading is easy to verify.

Overflow menu (⋮) on Notices:

| Action | Result |
| --- | --- |
| Fail next load once | Next fetch fails → error + Retry |
| Fail next save once | Next mark-read / mark-all fails → rollback + snackbar Retry (then open an unread notice) |
| Force empty list | Next fetch returns `[]` → empty state (tap again to clear) |
| Language / Theme | English ↔ Bangla, light / dark / system |

Read flags are kept in the mock API memory and in `SharedPreferences` (survive restart).

## Architecture

```
lib/
  core/             theme, router, dio, storage, debug flags
  features/notices/
    data/           Freezed DTOs, Dio mock interceptor, repository impl
    domain/         Notice entity + repository contract
    presentation/   Riverpod notifier, screen, widgets
```

- Screens never import `data/`.
- Dio + local mock interceptor only — no real API, no keys.
- `flutter_riverpod` + `riverpod_annotation`, Freezed, `go_router`, `easy_localization` (EN/BN).

## Key decisions

- **5s mock delay** — matches the brief’s loading verification (over the conflicting “half a second” note).
- **Category chips** — included to match the wireframe (listed as bonus in the text).
- **Debug fail-once** — shows error/rollback without relying on real network offline.
- Unread without colour alone: bold + “New” + indicator; read items fade.
- Optimistic mark-read / mark-all with rollback and double-tap guards.
- Riverpod auto-retry disabled on the notices controller so fail-once errors stay visible until Retry.

## What was cut

- Swipe to mark read/unread with undo
- Attachment chip when a notice has a link

## With more time

- Persist expanded card + selected filter
- Soft-refresh that keeps the previous list if refresh fails
- Broader widget coverage for loading / empty / error / rollback
- Accessibility pass on New badge and filters

## Screenshots & recording

On one simulator:

- [`docs/screenshots/`](docs/screenshots/) — loading, list, opened, empty, error, save failed, caught up
- [`docs/demo.mp4`](docs/demo.mp4) — short walkthrough

File list: [`docs/SCREENSHOTS.md`](docs/SCREENSHOTS.md).

## AI usage

See [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md) for the prompts used, listed one by one.
