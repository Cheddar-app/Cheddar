# Web Local Collection and Kuchie 2.6.0 Port Plan

This document tracks two independent Cheddar workstreams. Keep all implementation work on a feature branch until CI and browser testing pass.

## 1. Browser Local Collection

### Current architecture findings
- `supportsLocalCollection` currently returns true only for iOS (`!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS`).
- `local_catalog_database.dart` conditionally selects a native SQLite executor only on `dart:io`; the web stub throws `UnsupportedError`.
- `local_catalog.dart` is not just a database wrapper: it imports `dart:io`, `dart:isolate`, uses `File`/`Directory`, and performs archive, page-download, thumbnail, backup, and migration work against filesystem paths.
- `local_collection_providers.dart` uses `path_provider` and `Directory`.
- Therefore, changing the platform boolean or swapping only the Drift executor would not make the feature work in a browser. It would expose unsupported filesystem operations and risk broken downloads/imports.

### Implementation sequence
1. Inventory every Local Collection filesystem operation and define a storage boundary for catalog DB, binary page files, covers/thumbnails, temporary downloads, and backups.
2. Implement browser persistence using IndexedDB (metadata/catalog) and browser Blob storage (page/image payloads), with a stable per-origin collection namespace.
3. Replace direct `File`/`Directory` use behind platform-neutral interfaces. Preserve native iOS implementation unchanged.
4. Add browser-safe download, archive import/export, thumbnail, and cleanup implementations; explicitly handle browser storage quota and user-cleared site data.
5. Add tests for create/import/read/bookmark/progress/reopen/offline behavior and verify that iOS behavior remains unchanged.
6. Enable Local Collection on web only after all required services have web implementations.

### Acceptance criteria
- A first-time web user can enter Local mode without a server URL.
- A saved series and downloaded pages survive reloads in the same browser profile.
- Reader, history, bookmarks, progress, and covers work without a Suwayomi server.
- Unsupported operations fail with a clear explanation rather than an HTTP/API error.
- Existing iOS local data and server mode are unaffected.

## 2. Selective Kuchie 2.6.0 port

Upstream release: https://github.com/kuchie-app/Kuchie/releases/tag/v2.6.0

Release notes identify these changes:
- Reader page sharpening (Off/Auto/Low/Medium/High; GPU path and settings controls).
- Continue Reading Home Screen and Lock Screen widgets (iOS-specific).
- Tracker support in Local and Server modes, including MyAnimeList, AniList, Kitsu, MangaUpdates, Shikimori, Bangumi, MangaBaka, and Comick.
- Extensions-lib 1.6 compatibility and extension/page-loading fixes.
- Translation back-navigation, Local Updates progress, and Local History page-count fixes.

### Porting policy
- Do not merge the whole upstream branch into Cheddar's customized main.
- Port and test individual changesets by feature, preserving Cheddar name, orange/black theme, icons, bundle ID, repository links, and comic-first wording.
- Prioritize cross-platform reader/extension/history fixes and tracker work after reviewing dependencies.
- Treat iOS widgets as a separate native-only task; do not imply they work in the web app.
- Keep MPL-2.0 notices, upstream attribution, and third-party notices intact.

## Status
- Web server URL fix committed: the hosted Cheddar page is no longer auto-selected as a Suwayomi API server. An optional `CHEDDAR_SERVER_URL` build-time value can still preconfigure a real server.
- Browser Local Collection remains unimplemented. The current catalog and related services are deeply coupled to `dart:io` files/directories; enabling it with a platform flag alone would break at runtime.
- Next required work is the storage-boundary refactor and IndexedDB-backed browser implementation described above. Do not advertise Local Collection as working on web until its end-to-end tests pass.
- The feature branch is intentionally isolated from `main`.
