# Build LANSend for Android

## Requirements

- Flutter 3.41.9 through FVM.
- Android Studio with the SDK/build tools requested by `app/android`.
- A compatible JDK visible to Flutter (`fvm flutter doctor -v`).
- Rust 1.93.1; Android Rust targets are installed by the project's native build workflow.

## Debug and release builds

```powershell
cd app
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm flutter analyze
fvm flutter test
fvm flutter run -d <android-device-id>
fvm flutter build apk --release
fvm flutter build appbundle --release
```

The Android application ID and Kotlin namespace are `com.neziora.lansend`. Output is under `app/build/app/outputs/`.

## Signing

Create a Neziora-owned upload keystore, keep it outside Git, and configure Gradle signing through local properties or CI secrets. This repository does not contain a release key, passwords, a Play Console listing or a fabricated privacy URL. Never reuse LocalSend's application ID or signing identity for a LANSend release.

## Manual checks

- Install cleanly and verify LANSend name, launcher/adaptive/monochrome icons and splash screen.
- Grant nearby-network, notification and file/media permissions only when prompted.
- Test foreground/background discovery, send, receive, quick save, share-sheet intake and the quick-settings tile.
- Verify received content lands under `Downloads/LANSend` where Android storage rules allow it.
- Upgrade from an earlier LANSend debug build and verify settings remain intact.
- Interoperate with a current LocalSend device before release.
