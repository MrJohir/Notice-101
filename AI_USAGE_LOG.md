# AI usage log

Prompts used while building Notice 101, listed one by one.

1. Read the assessment brief PDF and rules file, then create a full implementation plan that covers every must-have requirement with clean Flutter architecture suitable for a job application (≈3 years experience), natural code (not obviously AI-generated), matching the wireframe screenshots.

2. Implement the Notice 101 plan end-to-end: feature folders (`data` / `domain` / `presentation`), Riverpod annotation codegen, Freezed, Dio mock API with 5s delay, easy_localization EN/BN, light/dark theme, expand-in-place notices, optimistic mark-as-read with rollback snackbar, All/Unread/category filters, loading/empty/error states, SharedPreferences read persistence, debug fail-once switches, README + AI log, and at least 3 meaningful git commits.

3. Resolve package conflicts between `riverpod_generator` / `freezed` on Dart 3.13 and fix Freezed-generated `final` constructor parameter compile errors so `flutter analyze` is clean and tests pass.
