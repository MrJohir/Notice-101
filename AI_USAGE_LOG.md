# AI usage log

Prompts used while building Notice 101, listed one by one.

1. Set up `features/notices` with data / domain / presentation. Domain gets the Notice model and repository interface. Data gets Freezed DTOs, a Dio mock interceptor, and the repository implementation. Presentation gets the Riverpod notifier and screen. Keep the screen off the data layer. One route with go_router is enough.

2. Wire a Dio mock (local JSON only, no real server) with a 5 second delay so the skeleton is visible. Endpoints: GET /notices, GET /notices?filter=unread, POST /notices/{id}/read, POST /notices/read-all. Keep read flags in memory inside the mock and also save them in SharedPreferences. Seed from assets/mock/notices.json — 12 notices, English + Bangla fields.

3. Notices is a single screen, no detail page. Unread should look obvious without relying on colour alone (bold + New). Read items fade a bit. Tap expands the card in place and marks it read optimistically; unread count drops straight away. Same idea for Mark all read. If save fails, roll back and show a snackbar with Retry — no raw error text. Block double taps while a save is in flight.

4. Cover the list states properly: skeleton on load (full 5s), empty, error + Retry, pull to refresh with skeleton, and “You're all caught up” on the Unread filter when there’s nothing left. All / Unread chips with badge, plus Exams / Classes like the wireframe. Theme colours from the brief, light and dark, spacing from the theme. All copy through easy_localization (EN/BN), nothing hard-coded in the UI.

5. Add a small debug menu: fail next load once, fail next save once, force empty list. No random failures. When reloading (debug load / empty / Retry), show the skeleton immediately instead of sitting on the old screen during the delay. Turn off Riverpod’s automatic retry on the notices controller so the error state stays until Retry is tapped.

6. Fix whatever codegen / Freezed / Riverpod generator issues show up on Dart 3.13 so flutter analyze is clean and the project is formatted.
