# Cheddar

<p align="center">
  <img src="ios/Runner/Assets.xcassets/AppIcon.appiconset/Default.png" width="120" alt="Cheddar app icon">
</p>

<p align="center">
  **Your comics. Your library. Your iPhone.**
</p>

<p align="center">
  Cheddar is an iPhone-first reader built around your personal comic collection. Bring your comics together in one library, keep track of what you’re reading, make the reading experience your own and take your collection offline. Optional extensions and server syncing give you more ways to manage your library. Manga and webtoons are supported too. Cheddar has its own identity and iOS experience, built on the open-source foundation of [Kuchie](https://github.com/Suwayomi/Suwayomi-Tsumiru) and the projects credited below.
</p>

<p align="center">
  <a href="https://github.com/kasekruger-png/Cheddar/actions/workflows/ci.yml"><img src="https://github.com/kasekruger-png/Cheddar/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="https://github.com/kasekruger-png/Cheddar/releases/latest"><img src="https://img.shields.io/github/v/release/kasekruger-png/Cheddar" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MPL--2.0-blue" alt="License: MPL-2.0"></a>
  <img src="https://img.shields.io/badge/platform-iOS-lightgrey" alt="Platform: iOS">
</p>

---

<img width="1920" height="1080" alt="Cheddar app preview" src="https://github.com/user-attachments/assets/d2df2f42-8966-4d7b-a0a3-b2f3d2be9670" />

## The Cheddar approach

Cheddar is built around the feeling of having your comic collection in one place. Bring your comics into a personal library, keep track of what you are reading, choose the page layout and reading direction that works for each series, and save titles for offline reading. You can use Cheddar as a standalone reader or connect to a server when you want extensions and syncing. Manga and webtoons are supported too, but the main focus is creating a great home for your comics.

Cheddar continues the work of the open-source community it builds on. It is not a claim of authorship over Kuchie or its upstream components. See [Credits](#credits) and [NOTICE](NOTICE.md) for the people and projects behind the foundation.

## Features

- **A better way to read** — enjoy page-by-page reading, smooth navigation, zoom and page actions, with left-to-right, right-to-left and vertical reading options. Continuous scrolling is available for long-form and webtoon-style pages.
- **Build your collection** — organize comics with categories, filters, sorting, unread badges, search, duplicate finder, ratings, notes and tags.
- **Never lose your place** — reading history, updates and resume support.
- **Your comics, anywhere** — save chapters to your iPhone, with download progress shown in Live Activities and the Dynamic Island.
- **Expand your collection** — use Mihon-compatible stores (including Keiyoushi, Suwayomi and Yūzōnō), Cheddar repositories and imported packages. APKs are checked against their store's signing key before execution. Read [how extension packages are checked](docs/local-extensions.md#how-cheddar-checks-extension-apks).
- **Sync when you want to** — keep library, categories, progress, history, bookmarks, ratings, tags, notes and reader settings in sync with an optional Suwayomi server. Server downloads, server-based reading and trackers are supported too. See [Sync with Suwayomi](docs/sync.md).
- **Optional page translation** — translate text on supported comic and manga pages into your language, displayed over the page in its own speech bubble. Choose Apple Translation on-device (iOS 18+, processing stays on the iPhone), Google Cloud Vision and Translation, or AI Translate with Gemini, ChatGPT, Claude, DeepSeek, OpenRouter, Groq and OpenAI-compatible services. Cloud and AI providers use your own API key, stored in the keychain.
- **Make it yours** — choose from themes, pure-black appearance, Liquid Glass controls on supported iOS versions and more than 20 languages.

## Install

Cheddar is distributed as an unsigned IPA from the [Releases](https://github.com/kasekruger-png/Cheddar/releases) page.

1. Download `Cheddar-vX.Y.Z-unsigned.ipa` and verify it with the matching `.sha256` file.
2. Sign and install it with your own Apple ID or developer team using a tool such as [AltStore](https://altstore.io), [SideStore](https://sidestore.io) or Xcode.

Cheddar requires iOS 15 or later. Liquid Glass controls require iOS 26 or later; earlier versions use the standard controls.

## Get started

1. Open Cheddar and tap **Start here**. Bring comics into your library from Files, or go to **Browse → Extensions → Extension stores → +** to add a store. You can also use supported sources for manga and webtoons. See [Local extensions](docs/local-extensions.md).
2. To connect a Suwayomi server, choose **Add a server** during setup or open **More → Sync** later. Enter its address (for example `http://192.168.1.10:4567`) or use **Search my network**. No-auth, basic and UI-login servers are supported. See [Sync with Suwayomi](docs/sync.md).

Cheddar uses the bundle ID `cheddar.reader` and keeps its app settings, credentials and offline files separate.

## Build from source

Requirements: macOS with Xcode 26 or newer, the Flutter version pinned in [`.fvmrc`](.fvmrc), and an iOS simulator or device. Flutter resolves native plugins through Swift Package Manager.

```sh
tool/bootstrap                                   # pub get + code generation
flutter build ios --simulator --debug --no-codesign
flutter run -d <simulator-id>
```

For a physical iPhone, open `ios/Runner.xcworkspace`, select a signing team for **Runner** and **DownloadLiveActivity**, and use bundle IDs registered to that team (the extension uses the app's bundle ID plus `.DownloadLiveActivity`).

To run Mihon APK extensions on a device, prepare the embedded OpenJDK runtime first (requires JDK 21):

```sh
ios/MihonRuntime/prepare.sh
flutter build ios
```

Builds without the runtime still support Cheddar repositories, file imports and Suwayomi sync. See [the runtime notes](ios/MihonRuntime/README.md) before distributing a build that includes it.

### Release configuration

Release links default to this repository. A fork can point them elsewhere with `--dart-define`:

| Define | Default |
| --- | --- |
| `CHEDDAR_PROJECT_URL` | `https://github.com/kasekruger-png/Cheddar` |
| `CHEDDAR_RELEASES_URL` | `https://github.com/kasekruger-png/Cheddar/releases` |
| `CHEDDAR_RELEASE_API_URL` | `https://api.github.com/repos/kasekruger-png/Cheddar/releases/latest` |
| `CHEDDAR_PRIVACY_URL`, `CHEDDAR_TRANSLATIONS_URL` | not set (the links are hidden) |

These Cheddar-specific define names configure the app's project and release links. The update check reads GitHub's `tag_name` (`vX.Y.Z`) and `html_url` fields.

## Project layout

| Path | Responsibility |
| --- | --- |
| `lib/src/features/` | Account, Library, Reader, Browse, Downloads, Local Collection, Tracking and Settings. Feature data access and UI live in their respective folders. |
| `lib/src/graphql/` and `lib/src/routes/` | Shared server schema and app navigation. Generated Dart code is rebuilt by `tool/bootstrap`. |
| `lib/src/widgets/` | Shared UI and native platform-view adapters. |
| `ios/Runner/`, `ios/Shared/`, `ios/DownloadLiveActivity/` | iOS bridges, shared ActivityKit types and the widget extension. |
| `ios/MihonRuntime/` | Build and embedding scripts for the optional local APK runtime. |
| `assets/kuchie/`, `assets/icons/`, `ios/Runner/Assets.xcassets/` | Retained upstream artwork, in-app assets and Cheddar app artwork. |
| `design/kiri/` and `design/icons/` | Editable upstream design sources and icon assets. |
| `test/`, `ios/ReaderGestureTests/`, `tool/qa/` | Dart tests, reader touch tests and disposable QA fixtures. |
| `docs/` | User and developer documentation. |

Data, domain and controller code must not import `presentation/`; `test/architecture/layer_boundaries_test.dart` enforces this. Providers that data code reads, such as the server address, port, credentials and timeouts, live in `lib/src/features/settings/data/server_connection/`. Startup preference upgrades are listed in order in `lib/src/features/settings/data/preference_migrations.dart`.

## Testing

```sh
flutter analyze
flutter test
```

QA fixtures that need no personal accounts:

- **Server**: `python3 tool/qa/server.py --jar /path/to/Suwayomi-Server.jar`, then connect the simulator to `http://127.0.0.1:14567`.
- **Local**: `python3 tool/qa/local_source.py`, then add `http://127.0.0.1:14568/index.json` as an extension store ([details](docs/local-extensions.md#try-the-sample)).
- **APK extensions in the simulator**: `tool/qa/run_simulator_local.sh` starts the extension runtime on the Mac and launches the app connected to it.
- **Reader gestures**: see [Reader XCUITest](ios/ReaderGestureTests/README.md).

## Continuous integration and releases

- [`ci.yml`](.github/workflows/ci.yml) runs code generation, `flutter analyze` and `flutter test` on Linux, and builds the app for the simulator and for iPhone (release, unsigned) on macOS, for every push to `main` and every pull request.
- [`release.yml`](.github/workflows/release.yml) runs when a `v*` tag is pushed. It checks that the tag matches `pubspec.yaml`, builds an unsigned IPA, and attaches it with its SHA-256 to the GitHub release.

To cut a release, bump `version:` in `pubspec.yaml`, merge to `main`, then:

```sh
git tag v1.0.0 && git push origin v1.0.0
```

## Known limitations

- **Mihon APK extensions** run in an embedded JVM, not on Android. Cheddar was tested against 80 public stores and 211 random extensions, with Suwayomi-Server as a reference. Remaining failures include unavailable sites, corrupt packages and extensions built for Mihon forks. See the [compatibility report](docs/extension-compatibility.md).
- Some extensions apply a changed setting only after Cheddar restarts, as in Mihon.
- Apple Translation requires iOS 18 and does not run in the iOS Simulator. On earlier iOS versions, use Google Cloud or AI Translate.
- Android and web launch projects may be added to the shared Flutter source later; the checked-in target is iOS.

## Contributing

Issues and pull requests are welcome. Run `flutter analyze` and `flutter test` before opening a pull request; CI runs the same checks plus the iOS builds.

## Credits

Cheddar would not exist without the open-source work it builds on. Its starting point is **Kuchie**, the iOS Flutter client from [Suwayomi-Tsumiru](https://github.com/Suwayomi/Suwayomi-Tsumiru). We are grateful to Kuchie's contributors and to the communities and maintainers listed here. Cheddar-specific branding and changes do not replace or take credit for that upstream work.

- **[Suwayomi-Tsumiru](https://github.com/Suwayomi/Suwayomi-Tsumiru)** — the project behind Kuchie (MPL-2.0), and **[Suwayomi-Server](https://github.com/Suwayomi/Suwayomi-Server)**, which provides the server integration.
- **[Mihon](https://github.com/mihonapp/mihon)** and the **Tachiyomi community** — extension store formats, extension APIs and the signing-key trust model inherited through Kuchie.
- **[Keiyoushi](https://github.com/keiyoushi/extensions)**, **[Yūzōnō](https://github.com/yuzono)** and other extension store maintainers — extension sources and ongoing maintenance.
- **[M-Extension-Server](https://github.com/kodjodevf/M-Extension-Server)** by kodjodevf and **[1Selxo's iOS runtime fork](https://github.com/1Selxo/M-Extension-Server)** — the embedded extension runtime and its patches in `ios/MihonRuntime/patches/`.
- **[Mangayomi](https://github.com/kodjodevf/mangayomi)** — the origin of the remote WebView bridge for Cloudflare challenges adapted in this project (Apache-2.0).
- **[flutter_inappwebview](https://github.com/pichillilorenzo/flutter_inappwebview)** — headless WebView support.
- **[OpenJDK](https://openjdk.org)** — the Zero interpreter used by the on-device extension runtime.
- **[Flutter](https://flutter.dev)** and the open-source package authors listed in [`pubspec.yaml`](pubspec.yaml).
- The translators of Suwayomi-Tsumiru and Kuchie; their notices are included in [`assets/licenses/`](assets/licenses/).
- The creators of Kiri and the Kuchie visual identity; retained upstream artwork and its notices remain credited in [`design/`](design/) and [NOTICE](NOTICE.md).

## License

The Kuchie-derived source files and modifications covered by the Mozilla Public License are distributed under the [MPL-2.0](LICENSE). The MPL applies on a file-by-file basis; it does not automatically relicense separately licensed third-party components or assets.

Cheddar also includes third-party software and artwork under their own terms. Check [NOTICE](NOTICE.md), the license texts in [`assets/licenses/`](assets/licenses/), [`third_party/`](third_party/) and [`ios/MihonRuntime/THIRD_PARTY_NOTICES.md`](ios/MihonRuntime/THIRD_PARTY_NOTICES.md) before reusing or redistributing individual components. Preserve each component's copyright and license notices.

If you receive a Cheddar iOS release, the corresponding source for that release is available in this repository at the same version tag. See the release page's **Source code and licenses** section for direct links.
