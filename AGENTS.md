# LANSend repository guidance

## Product and scope

This repository is the LANSend fork of LocalSend. LANSend is developed by Uditha Manohara Prasad and published by Neziora Softwares. Public product branding should use **LANSend** or **LANSend by Neziora** and the tagline **Send anything. Stay local.**

Preserve LocalSend protocol compatibility, transfer/security behavior, source attribution, contributor credit, Apache-2.0 licensing, and third-party notices. Never apply an unclassified repository-wide replacement of `LocalSend`/`localsend`.

## Repository layout

- `app/`: Flutter application and Android, Windows, Linux, macOS, iOS, and browser-transfer targets.
- `packages/core/`: shared Rust protocol/core code.
- `packages/localsend_isolates/`: Rust/Dart FFI bridge. Its historical package name is compatibility-sensitive.
- `packages/typed_isolates/`: Dart isolate helper package.
- `cli/`: Rust command-line client.
- `server/`: Rust WebRTC signalling server inherited from LocalSend.
- `branding/`: LANSend SVG masters and repeatable branding inputs.
- `website/`: separate public React/TypeScript/Vite marketing and documentation site.
- `docs/`: LANSend product, build, legal, privacy, release, and deployment documentation.
- `support/`: upstream build scripts, installer assets, translated README history, and release helpers.
- `fastlane/`: inherited store metadata; update cautiously and do not imply that LANSend is already published.

## Toolchains

- Flutter: `3.41.9` from `.fvmrc`.
- Dart: `^3.11.0` from `app/pubspec.yaml` (bundled with the matching Flutter SDK).
- Rust: `1.93.1` from `packages/localsend_isolates/rust-toolchain.toml`.
- Node.js: current supported LTS; website package manager is npm.
- Android: use the Gradle/JDK/SDK versions declared by `app/android`; JDK 17 is the safe default when the project metadata does not override it.

FVM is recommended and is the canonical command form below. It is not strictly required when system Flutter is exactly 3.41.9; replace `fvm flutter`/`fvm dart` with `flutter`/`dart` in that case.

## Setup and generation

From `app/`:

```text
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter pub run slang
```

The build runner generates Flutter assets/models; Slang generates localization code. Preserve every existing locale. Add authoritative English source strings and use the repository's `_missing_translations_<locale>.json` process instead of guessing translations.

The Rust bridge build also requires dependencies in `packages/localsend_isolates/rust_builder/cargokit/build_tool/`:

```text
fvm flutter pub get
```

## Formatting, analysis, and tests

```text
cd app
fvm dart format lib test
fvm flutter analyze
fvm flutter test

cd packages/core
cargo fmt --check
cargo check

cd website
npm ci
npm run lint
npm run typecheck
npm run build
```

Run `cargo fmt --check`/`cargo check` for each Rust crate that changes (`packages/core`, `cli`, `server`, and `packages/localsend_isolates/rust`). Do not weaken lints to hide failures.

## Builds

Run from `app/` after generation:

```text
fvm flutter build windows
fvm flutter build apk --debug
fvm flutter build linux
fvm flutter build web
```

Apple release builds require macOS/Xcode and must not be reported as completed from Windows. Never create, replace, or commit production signing material.

Website commands, run from `website/`:

```text
npm install
npm run dev
npm run lint
npm run typecheck
npm run build
```

## Branding and design

- Central Flutter identity constants live in `app/lib/config/brand.dart`.
- Central Flutter colors and component styling live in `app/lib/config/theme.dart`.
- Website identity/download state lives in `website/src/config/product.ts`.
- Website colors are CSS custom properties in `website/src/styles.css`.
- SVG masters live in `branding/`; generated platform raster assets must be reproducible from them.
- Default appearance is midnight-purple dark mode; maintain the defined accessible light mode.
- Do not invent URLs, email addresses, store availability, performance claims, or download links.

## Legal classification rule

Classify every `LocalSend` occurrence before editing:

1. Public branding: change to LANSend.
2. Safe internal product identifier: change only with all dependent references.
3. Protocol identifier/API route/wire value: preserve.
4. Legal attribution/copyright/contributor history: preserve or contextually acknowledge.
5. Dependency/package/upstream service reference: preserve unless deliberately migrated.
6. Historical documentation: retain with clear fork context.

Keep `LICENSE` intact. LANSend acknowledgement text must state that it is based on the open-source LocalSend project and that LocalSend contributors retain attribution for their work.

## Protocol and security guardrails

Do not alter discovery port `53317`, API routes, wire DTOs, multicast messages, session formats, certificate/fingerprint behavior, HTTPS/encryption, PIN verification, trusted-device validation, file/path validation, streaming, integrity checks, cancellation, or interoperability unless a separately documented compatibility change requires it. Do not add telemetry, tracking, ads, cloud relays, remote logging, hidden uploads, or mandatory accounts.

## Safety

- Preserve unrelated work and inspect `git status` before edits.
- Never run `git reset --hard`, `git clean -fd[x]`, force push, or recursively delete the repository.
- Do not change files outside this repository.
- Do not rename the outer repository directory.
- Do not push, publish, deploy, or create production signing keys.
- Do not claim multi-device transfer, native build, store release, or device testing without evidence.

## Definition of done

A change is done when visible identity is consistent, central tokens/configuration are used, protocol/security behavior remains compatible, LocalSend and dependency attribution is accessible, generated sources are current, relevant formats/analyzers/tests/builds are attempted, the static website builds, unavailable release actions are honestly disabled, remaining upstream references are classified, and manual platform/transfer checks are documented.
