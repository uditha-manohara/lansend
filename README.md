<p align="center">
  <img src="branding/lansend-logo.svg" width="420" alt="LANSend by Neziora">
</p>

<p align="center"><strong>Send anything. Stay local.</strong></p>

# LANSend

LANSend is a private, cross-platform local sharing app built by <strong>Uditha Manohara Prasad</strong> and published by <strong>Neziora Softwares</strong>. It lets nearby devices send files, folders, photos, videos, documents, links, clipboard text and more directly over the same local network.

This repository contains the LANSend app, its native platform targets, the shared protocol bridge, the marketing website and the release documentation. It is designed to stay local-first, private-by-default and easy to build from source.

## What LANSend offers

- Direct device-to-device transfers on the same Wi-Fi or LAN.
- No account requirement for normal nearby sharing.
- Cross-platform support for Windows, Android, Linux, macOS and mobile/web targets.
- A branded product experience with a standalone website and release pages.
- Clear attribution and license notes for the upstream LocalSend foundation.

## Repository layout

- app/ — Flutter app and native platform runners.
- packages/ — shared Dart and Rust protocol components.
- cli/ — command-line client entry point.
- server/ — signalling server code.
- website/ — LANSend marketing and download site.
- branding/ — artwork and icon source files.
- docs/ — build, deployment, privacy and release documentation.

## Quick start

### App build

```powershell
cd app
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm flutter run
```

### Website build

```powershell
cd website
npm install
npm run lint
npm run typecheck
npm run build
npm run preview
```

## Build targets

- Windows: `fvm flutter build windows --release`
- Android APK: `fvm flutter build apk --release`
- Android app bundle: `fvm flutter build appbundle --release`
- Linux: `fvm flutter build linux --release`

See the docs folder for platform-specific setup and deployment guidance.

## Website and releases

The website is built as a static site and is intended for GitHub Pages or similar hosting. Release artifacts such as APK and EXE files can be published through GitHub Releases and linked from the downloads page.

## Privacy and networking

LANSend is built for local sharing. Ordinary transfers stay between participating devices on the network. The app preserves the inherited LocalSend-compatible protocol behaviour while presenting the product with LANSend branding, documentation and release flow.

## License and attribution

LANSend is distributed under the Apache License 2.0, with attribution preserved for the original LocalSend project and its contributors. See [LICENSE](LICENSE) and [docs/ATTRIBUTION.md](docs/ATTRIBUTION.md).
