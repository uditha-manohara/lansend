# LANSend rebrand implementation report

Date: 2026-07-19  
Workspace: `C:\Users\Uditha\Downloads\localsend-main\localsend-main`

## Outcome

The downloaded LocalSend source has been transformed into the LANSend by Neziora source tree at the branding, interface, platform-metadata, packaging, artwork, website and documentation layers. LocalSend protocol/security source was not renamed or behaviorally changed. The official website builds successfully as static assets. Native application compilation and transfer testing remain blocked in this machine because the Flutter, Dart, FVM, Rust, Java and CMake toolchains are not installed.

## Initial repository state and Git safety

- The directory arrived without `.git`; the initial audit found 967 source files and no pre-existing user modifications.
- A local repository was initialized without a remote.
- The untouched baseline is commit `38ecdc5` (`chore: baseline LocalSend source`).
- Work is on branch `rebrand/lansend`.
- No pull, push, remote creation, reset or destructive history rewrite was performed.
- The root Apache-2.0 `LICENSE` has no diff from the baseline.

## Structure discovered

- `app/`: Flutter client, localization, embedded web assets and Android/Windows/Linux/iOS/macOS/web runners.
- `packages/core/`: Rust protocol engine and embedded LANSend Web resources.
- `packages/localsend_isolates/`: Dart isolates, Rust FFI/plugin packaging and generated bindings.
- `cli/`: Rust command-line placeholder.
- `server/`: inherited signalling service.
- `support/`: installers, distribution recipes, translated upstream readmes and helper scripts.
- `fastlane/`: Android store text/artwork.
- `website/`: new official React/TypeScript/Vite static site.
- `branding/`: new logo masters, generated rasters and repeatable generator.
- `docs/`: new brand, build, privacy, attribution, deployment, validation and release material.

## Main implementation changes

### Public branding and visual system

- Added centralized application identity in `app/lib/config/brand.dart` and website identity/download configuration in `website/src/config/product.ts`.
- Added the product name LANSend, display name LANSend by Neziora, tagline “Send anything. Stay local.”, developer Uditha Manohara Prasad and publisher Neziora Softwares.
- Replaced visible product-name strings in all existing localization sources and generated Slang output while preserving translations and language coverage.
- Replaced the Flutter theme with centralized midnight-purple dark/light tokens, shared radii and consistent controls. New installs default to the brand dark theme.
- Reworked the root navigation into Receive, Send, History and Settings on mobile and desktop; History reuses the existing receive-history implementation.
- Added a reusable LANSend logo widget, new Receive branding, an in-app privacy summary, and accessible attribution/license entry points.
- Redesigned About to show product/developer/publisher/version/platform plus the original LocalSend author, contributors, translators, packagers, upstream source and runtime dependency notices.

### Artwork and icons

- Created original source artwork: `lansend-logo.svg`, mark, wordmark, dark/light variants, tray mark and social preview.
- Created `branding/generate-icons.ps1`, which produces deterministic application, Android launcher/Play Store, iOS, macOS, Windows ICO, Linux-source, tray and PWA raster assets from the same geometry.
- Reran the generator successfully after implementation and visually inspected the representative 1024 px output.
- Replaced the Fastlane store icon. Twelve inherited LocalSend screenshots were removed from active upload folders to prevent misleading publication; they remain recoverable from baseline commit `38ecdc5`. Fresh LANSend build captures are required.

### Internal identifiers and platform metadata

- Flutter package: `lansend_app`; Dart imports updated consistently.
- Android: `com.neziora.lansend` namespace/application ID, moved Kotlin package, matching main/isolate method channel, LANSend labels and launcher/adaptive/monochrome/quick-tile assets.
- Windows: `lansend_app.exe`, LANSend CMake project/title/version resources/icon, Neziora publisher text, installer/shortcut/context-menu/firewall presentation, and `LANSend-Setup-Windows-x64` output.
- Linux: `lansend_app`, `com.neziora.lansend`, LANSend DEB/RPM/AppImage metadata and tray icon name.
- Apple: `com.neziora.lansend` bundle IDs, matching share-extension IDs and `group.com.neziora.lansend` iOS app group, LANSend products/display names/icons and share labels.
- Flutter web target: LANSend title, metadata, manifest, colors, favicons and PWA icons.
- New receive destination presentation: `Downloads/LANSend`, with safe fallback where scoped storage prevents creating a child folder.
- Windows preferences use `%APPDATA%\LANSend\settings.json` and copy an existing LocalSend settings file on first migration.
- CLI crate/public text is LANSend-branded but explicitly reports that transfer commands are not implemented.

### Packaging safety

- Updated Windows EXE/ZIP, Linux AppImage, Android APK and macOS DMG/App Store scripts to current LANSend paths and release commands.
- Removed inherited hardcoded Apple identity/example credentials from the DMG workflow; it now requires Neziora-owned environment values.
- Disabled signed/Store MSIX scripts until Neziora configures its own certificate and Store identity.
- The Windows external-location MSIX helper retains its inherited package name, publisher and application ID for compatibility, but its visible labels and executable target are LANSend. A fully Neziora-owned helper identity remains a release migration task.

### Protocol and legal preservation

- `git diff` shows no changed files under `packages/core/src`, `packages/localsend_isolates/lib/src`, `packages/localsend_isolates/rust` or `server`.
- Ports, DTOs, discovery fields, `/api/localsend/v2`, HTTPS/TLS/fingerprint/PIN/trusted-device/path-validation behavior and multicast/signalling defaults were not renamed.
- The Apache-2.0 license is unchanged.
- App, README, website and attribution documentation acknowledge LocalSend and retain original author/contributor/translator/packager credit.
- No LANSend domain, repository, support email, store URL, social account, user count, download count, benchmark or testimonial was fabricated.

## Official website

Technology: React 19.1.1, React DOM 19.1.1, TypeScript 5.9.3 and Vite 7.3.6 with handwritten responsive CSS and system fonts. There is no UI framework, runtime CDN, analytics, advertising or tracking script.

Routes/components created:

- Home
- Download
- How It Works
- Security
- Documentation
- Licences
- About
- Privacy
- Changelog
- In-application 404 plus static-host `404.html`

The site includes the required hero, labelled development mockup, feature grid, three-step explanation, direct-LAN diagram, security/privacy content, configuration-driven platform cards, FAQ, product/legal footer, SEO/Open Graph/Twitter/SoftwareApplication metadata, manifest, robots file, host fallback and optional sitemap generation. Unknown release URLs are `null` and render as disabled controls; no unavailable action uses `href="#"`.

The router and brand assets support a Vite base path. Both default and `/lansend/` production builds passed. The final default build produced:

- `dist/index.html`: 2.81 kB (1.10 kB gzip)
- `dist/assets/index-CL37Sw-t.css`: 22.02 kB (5.31 kB gzip)
- `dist/assets/index-_hkQpy00.js`: 219.31 kB (68.00 kB gzip)

The sitemap correctly stayed absent because no real canonical domain has been assigned.

## Documentation created

- `AGENTS.md`
- `README.md`
- `docs/LANSEND_REBRAND_PLAN.md`
- `docs/LANSEND_BRAND_GUIDE.md`
- `docs/LANSEND_SCREENSHOT_PLAN.md`
- `docs/BUILD_WINDOWS.md`
- `docs/BUILD_ANDROID.md`
- `docs/BUILD_LINUX.md`
- `docs/APPLE_BUILD_NOTES.md`
- `docs/WEB_TRANSFER_INTERFACE.md`
- `docs/DEPLOY_WEBSITE.md`
- `docs/ATTRIBUTION.md`
- `docs/PRIVACY.md`
- `docs/RELEASE_CHECKLIST.md`
- `docs/REBRAND_REPORT.md`
- `website/README.md`

## Commands and validation evidence

### Passed

- `powershell -NoProfile -ExecutionPolicy Bypass -File .\branding\generate-icons.ps1` — generated the full icon set.
- JSON parsing — 109 application/website localization and metadata JSON files parsed successfully.
- XML parsing — Android manifests, Windows manifests and seven SVG masters parsed successfully.
- Identifier searches — no `package:localsend_app/` imports, stale Android `org.localsend...` app identifiers or old visible embedded-web titles remain in the active surfaces checked.
- Protocol diff — no implementation files changed in the protocol/security source directories listed above.
- License diff — unchanged.
- `npm.cmd install` — completed; lockfile generated/updated.
- `npm.cmd run lint` — passed, including content guards.
- `npm.cmd run typecheck` — passed with no TypeScript errors.
- `npm.cmd run build` — passed and generated `website/dist/`.
- `npm.cmd run build -- --base=/lansend/` — passed; generated asset/metadata paths use `/lansend/`.
- `npm.cmd audit --audit-level=high` — initially found one Vite high-severity advisory at 7.1.7; Vite was upgraded to 7.3.6 and the subsequent install/audit reported zero vulnerabilities.
- `npm.cmd run preview -- --host 127.0.0.1 --port 4173` — preview served the production build; an HTTP request returned 200.

### Website visual checks performed

- Desktop production preview was visually inspected: header, hero, original logo, development mockup, feature content and spacing rendered coherently.
- At a 375 × 812 emulated viewport, `innerWidth` was 375 and document scroll width was 360, so no horizontal overflow was present.
- Desktop navigation hid and the mobile-menu trigger appeared; the modal mobile navigation opened with all expected links and a close control.
- The explicit Escape close/focus-return handler was added after that pass and the production build passed. A fresh in-app browser retest could not attach after its prior localhost error page and URL policy rejected reusing that error page; the handler still needs a normal-browser runtime confirmation.

### Failed or environment-blocked

`npm.cmd run dev -- --host 127.0.0.1 --port 5173` reached Vite “ready” but its development-only esbuild dependency optimizer was blocked by the managed Windows filesystem sandbox:

```text
Cannot read directory "../../../..": Access is denied.
Could not resolve "./cjs/react.development.js"
Could not resolve "./cjs/react-dom-client.development.js"
```

The same installed dependencies produce a successful production build and preview. Retest the development server outside this managed sandbox.

The following commands were attempted and blocked because `fvm` is not installed:

```text
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm dart format --output=none --set-exit-if-changed lib test
fvm flutter analyze
fvm flutter test
fvm flutter build windows --release
fvm flutter build apk --release
```

The following were attempted and blocked because Cargo is not installed:

```text
cargo fmt --check
cargo test --workspace
```

Android Gradle task validation could not start: the source archive contains no `gradlew.bat`, and Java is not installed. Windows native build tools (`cmake`) are also absent. Therefore no Flutter dependency resolution, code generation, Dart formatting, analyzer, unit test, Windows build, Android build, Rust format/test, native application launch or transfer test is reported as passed. Apple/Linux builds were not attempted on Windows.

Available versions used for the website were Node 24.16.0, npm 12.0.0 and Git 2.55.0.windows.2. Repository-declared native versions are Flutter 3.41.9, Dart 3.11+ and Rust 1.93.1.

## Installing the missing toolchains

1. Install the Flutter 3.41.9 SDK and add its `bin` directory to `PATH`.
2. Run `dart pub global activate fvm`, add the Dart pub-cache `bin` directory to `PATH`, then run `fvm install 3.41.9` and `fvm use 3.41.9` at the repository root.
3. Install rustup from the official Rust installer, then run `rustup toolchain install 1.93.1` and `rustup override set 1.93.1` in this repository.
4. For Windows, install Visual Studio 2022 with Desktop development with C++, MSVC, CMake/Ninja and a Windows SDK.
5. For Android, install Android Studio, JDK 17 and the SDK/NDK versions requested by Gradle/Flutter. Generate or obtain a compatible Gradle wrapper before running wrapper-only checks; `fvm flutter build apk` can bootstrap through Flutter once the Android toolchain is healthy.
6. Run `fvm flutter doctor -v`, `rustc --version`, `cargo --version`, `java -version` and `cmake --version` before repeating the commands above.

## Remaining LocalSend reference categories

- **Required attribution/legal:** About page, README, website licenses, docs, changelog history, copyright, contributor/translator/packager lists and upstream links.
- **Protocol compatibility:** LocalSend protocol names/routes, TLS certificate common name, discovery comments, test fixtures and public signalling/STUN defaults.
- **Dependency/generated identity:** `localsend_isolates`, Rust crate/plugin `rust_lib_localsend_app`, generated registrants, Cargo/Pod locks and dependency hierarchy diagrams.
- **Migration/compatibility:** old Windows settings paths, stored `ColorMode.localsend` enum name, Windows helper package/application/task identity.
- **Historical documentation:** `support/readme/` translations and upstream changelog entries. They are retained for history and are not the current LANSend README/store listing.
- **Store fixture:** `MyLocalSendStoreKit.storekit` filename/product IDs and upstream donation links. Donation UI is compile-time gated off and these are explicitly unapproved LANSend funding destinations.

All remaining categories are documented in `docs/ATTRIBUTION.md`. The post-change search found no remaining item classified as an unaddressed public-brand defect in the active app, website, installer or current store copy.

## Known limitations and manual tests still required

- Build and launch the Flutter app; run formatting, generation, analyzer and tests.
- Perform real two-device discovery and bidirectional file/folder/photo/video/archive/text/link/clipboard transfers, including one current LocalSend-compatible peer.
- Exercise accept/decline, PIN, HTTPS, trusted devices, Quick Save, cancellation, retry, duplicate names, large files, history and destination persistence.
- Verify Windows firewall, tray, autostart, context menu, share target, signed installer/uninstall and the legacy helper migration.
- Verify Android clean install/upgrade, permissions, share sheet, quick tile, notifications, background receiving, storage behavior and adaptive/monochrome icons.
- Build/package/test Linux DEB/RPM/AppImage on X11 and Wayland.
- Build/sign/archive iOS/macOS on macOS; verify app groups, extensions, local-network descriptions, menu bar, sandbox and notarization.
- Configure Neziora-owned signing/store identities. Donation UI is currently disabled; configure Neziora-owned Apple products or funding links before enabling it.
- Capture fresh application/store screenshots using the screenshot plan.
- Retest all website direct routes, Escape/focus return, console/network logs, FAQ keyboard behavior, reduced motion, light/system themes, screen readers and the static-host 404 on the chosen production host.
- Configure real website, repository, release, privacy and support URLs only after those resources exist; then enable downloads, canonical metadata and sitemap.

## Exact build commands and outputs

```text
# Windows
cd app
fvm flutter build windows --release
# output: app/build/windows/x64/runner/Release/

# Android
cd app
fvm flutter build apk --release
# output: app/build/app/outputs/flutter-apk/app-release.apk

# Linux (run on Linux)
cd app
fvm flutter build linux --release
# output: app/build/linux/x64/release/bundle/

# Website development
cd website
npm install
npm run dev
# default URL: http://localhost:5173/

# Website production
cd website
npm run lint
npm run typecheck
npm run build
# output: website/dist/
```

## Recommended release sequence

1. Install the declared native toolchains and rerun every blocked command.
2. Fix any generator/analyzer/test/build issue before changing protocol code.
3. Complete multi-device interoperability and platform integration QA.
4. Capture real screenshots and replace the intentionally empty Fastlane screenshot folders.
5. Establish Neziora-owned identifiers, certificates, store records, repository/domain/support/privacy endpoints and release artifacts.
6. Resolve or formally migrate the inherited Windows helper identity and Apple StoreKit fixture.
7. Re-run dependency audits, notices, hashes/signatures, package inspection and the full release checklist.
