# Notice 101

A single-screen student notice board built for a Flutter take-home assessment.

Unread notices stand out, tapping a card expands it in place and marks it read optimistically, and a failed save rolls back with a friendly snackbar retry.

## How to run

```bash
flutter pub get
dart run build_runner build
flutter run
```

Requires Flutter 3.47+ / Dart 3.13+.

Optional:

```bash
flutter analyze
dart format .
flutter test
```

## Demo tips

The mock API intentionally waits **5 seconds** on every request so the skeleton loading state is easy to verify.

Use the overflow menu (⋮) on the Notices screen:

| Action | What it does |
| --- | --- |
| Fail next load once | Next fetch fails → error UI with Retry |
| Fail next save once | Next mark-read / mark-all fails → rollback + snackbar Retry |
| Force empty list | Next fetch returns no notices → empty state |
| Language / Theme | Switch EN↔BN and light/dark/system |

Read flags are kept in the mock API memory and also saved with `SharedPreferences`, so they survive an app restart.

## Architecture

```
lib/
  core/           theme, router, dio, storage, debug flags
  features/notices/
    data/         DTO (freezed), Dio mock interceptor, repository impl
    domain/       Notice entity + repository contract
    presentation/ Riverpod notifier, screen, widgets
```

- Screens depend on presentation/domain only (never import `data/`).
- Networking is Dio with a local mock interceptor (no real server / API keys).
- State uses `flutter_riverpod` + `riverpod_annotation` codegen.
- Models use `freezed` + `json_serializable`.
- Copy is localized with `easy_localization` (`assets/translations`).

## Key decisions

- **5s mock delay** matches the brief’s loading verification (preferred over the conflicting “half a second” note).
- **Category chips** (Exams / Classes) are included because they appear in the wireframe, even though they are listed as bonus in the text.
- **Debug fail-once switches** instead of toggling real network offline — the mock stack never hits the internet.
- Unread is shown with **bold title + “New” label + icon**, not color alone; read items fade with opacity.
- Optimistic updates for open + mark-all, with in-flight guards against double taps.

## What was cut

- Swipe to mark read/unread with undo
- Attachment chip for notices with links

## With more time

- Persist expanded state / filter preference
- Soft-refresh that keeps previous data visible on failure
- Widget/golden tests for loading, empty, error, and rollback
- Accessibility pass (Semantics labels for New badge and filters)

## Screenshots & recording

Capture on one phone/simulator after `flutter run`:

1. Loading skeletons (first open / pull-to-refresh)
2. Notices list (All filter)
3. Notice expanded in place
4. Empty state (Force empty list)
5. Error state (Fail next load once → Retry)
6. Save-failed snackbar (Fail next save once → open an unread notice)

Then record ~30 seconds covering load → open notice → mark-all / rollback path.

Place assets under `docs/` if submitting as files (for example `docs/screenshots/` and `docs/demo.mp4`).

## AI usage

See [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md) for prompts used while building this project.
