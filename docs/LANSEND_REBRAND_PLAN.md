# LANSend rebrand plan

Last updated: 2026-07-19

## Repository findings

- [x] Source arrived without Git metadata; initialized a local repository, committed the untouched 967-file baseline as `38ecdc5`, and created `rebrand/lansend`.
- [x] No remote is configured and no pre-existing uncommitted user work was present.
- [x] Flutter app source is under `app/`; native targets cover Android, Windows, Linux, macOS, iOS, and web.
- [x] Local browser sharing is served from assets/routes within the Flutter application and is distinct from the new public website.
- [x] Rust code exists in `packages/core`, `packages/localsend_isolates/rust`, `cli`, and `server`.
- [x] Existing discovery, REST/HTTPS transfer, WebRTC/signalling, PIN, trusted-device, persistence, history, tray, drag/drop, and localization systems must remain intact.
- [x] Declared toolchains are Flutter 3.41.9, Dart 3.11+, and Rust 1.93.1; FVM is configured.
- [x] The environment initially exposes Node/npm but not Flutter/FVM/Dart/Rust/Java/CMake.
- [x] The root Apache-2.0 `LICENSE`, contributor lists, translators, packagers, upstream URLs, protocol references, package dependencies, and LocalSend public signalling/STUN endpoints require legal/compatibility-aware treatment.
- [x] Existing app colors and LocalSend labels are spread across theme, generated localizations, native metadata, installers, store metadata, and assets.

## Affected areas

- Flutter identity constants, theme, main navigation, receive/send/history/settings/about/legal surfaces.
- English localization sources and regenerated Slang output without deleting other languages.
- Android namespace/application ID, authorities, channels, labels, icons, adaptive icon, and splash resources.
- Windows runner metadata, title, icon, binary/installer integration, tray/context-menu labels, and firewall/product text.
- Linux application metadata, desktop/AppStream/packaging labels, icons, and application ID.
- Apple display/bundle/share-extension metadata and icons, with builds deferred to macOS.
- Web app manifest/title/icons and local browser-transfer presentation.
- Rust CLI public presentation while preserving protocol crate/API compatibility.
- Root/release/build/privacy/attribution documentation.
- New public website in `website/`, independent of the browser-transfer client.

## Implementation phases

- [x] Phase 1 — audit repository, Git state, toolchains, app architecture, legal surfaces, and protocol-sensitive identifiers.
- [x] Phase 2 — create repository guidance, rebrand plan, brand guide, and screenshot plan.
- [x] Phase 3 — add original logo masters, centralized brand configuration, and generated platform icon set.
- [x] Phase 4 — implement centralized dark/light visual system and rebrand core Flutter navigation/screens/about/legal UI.
- [x] Phase 5 — update safe platform metadata and user-facing integrations without changing wire compatibility.
- [x] Phase 6 — build the responsive React/TypeScript/Vite official website and all required routes/content.
- [x] Phase 7 — update README and build/privacy/attribution/release/deployment documentation.
- [x] Phase 8 — run post-implementation repository searches; classify or fix every remaining LocalSend occurrence.
- [x] Phase 9 — format, analyze, test, and build with every available toolchain; record evidence and blockers.
- [x] Phase 10 — complete `docs/REBRAND_REPORT.md` and release/manual-test handoff.

## Risks and mitigations

| Risk | Mitigation |
| --- | --- |
| Breaking LocalSend interoperability | Preserve ports, API routes, DTOs, certificates, fingerprints, service endpoints, and protocol package names. Review diffs in networking/core files. |
| Losing legal attribution | Keep `LICENSE` unchanged; preserve contributor history and add visible LocalSend acknowledgements in app, README, website, and attribution docs. |
| Package-ID migration breaks Android/iOS integrations | Search all authorities, package paths, channels, app groups, extensions, entitlements, and tests; migrate as an atomic set only where safe. |
| Users lose settings/download paths after upgrade | Keep documented legacy migration paths where needed; change presented/default new-receive folder conservatively. |
| Generated localization drift | Replace only the immutable product proper noun across locale sources/generated output, preserve every translation, and rerun Slang/build_runner when Flutter is available. |
| Branding asset inconsistency | Maintain SVG masters and a documented repeatable raster generation process; visually inspect representative outputs. |
| False release claims | Drive download actions from configuration and disable unknown links; distinguish source support from published availability. |
| Windows-only environment | Do not claim Apple/Linux builds; document exact commands and required manual checks. |

## Dependencies

- Flutter 3.41.9 (prefer FVM) with bundled Dart 3.11+.
- Rust 1.93.1 and Cargo for Rust/FFI crates.
- Visual Studio 2022 Desktop development with C++, Windows SDK, CMake/Ninja for Windows builds.
- JDK 17 and the repository-compatible Android SDK/NDK for Android builds.
- Node.js/npm for the official website.
- macOS/Xcode for iOS/macOS validation and signing.
- A local SVG rasterizer for generated PNG/ICO/ICNS assets where available.

## Validation commands

```text
cd app
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm dart format --output=none --set-exit-if-changed lib test
fvm flutter analyze
fvm flutter test
fvm flutter build windows --release
fvm flutter build apk --release

cd website
npm install
npm run lint
npm run typecheck
npm run build

cd packages/core
cargo fmt --check
cargo check
```

## Manual testing still required

- [ ] Real two-device discovery and bidirectional file/folder/text/link transfers with one upstream-compatible LocalSend peer.
- [ ] PIN, Quick Save, trusted-device, accept/decline, cancellation, retry, and history flows.
- [ ] Windows installer/uninstaller, firewall rule, tray, startup, context-menu, notifications, and upgrade from an upstream installation.
- [ ] Android fresh install/upgrade, storage picker, share sheet, quick tile, notifications, background receive, adaptive/monochrome icon, and hotspot behavior.
- [ ] Linux desktop/AppImage/DEB/RPM integration and tray behavior on GNOME/KDE.
- [ ] iOS/macOS bundle/entitlement/share-extension/local-network permission review and device builds on macOS.
- [ ] Responsive app widths: 320, 375, 430, 768, 1024, 1366, 1440, and 1920 logical pixels.
- [ ] Website keyboard/mobile navigation, reduced motion, screen reader landmarks, browser console, and Lighthouse targets.
- [ ] Guest Wi-Fi/client-isolation behavior and public-network security messaging.
