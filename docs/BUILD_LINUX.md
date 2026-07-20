# Build LANSend for Linux

Build Linux artifacts on Linux; cross-building from Windows is not supported by Flutter.

## Requirements

- Flutter 3.41.9 through FVM and Rust 1.93.1.
- Clang, CMake, Ninja, pkg-config and GTK 3 development headers.
- Common Debian/Ubuntu setup:

```bash
sudo apt-get update
sudo apt-get install -y clang cmake ninja-build pkg-config libgtk-3-dev libayatana-appindicator3-dev
```

Distribution package names vary. Run `fvm flutter doctor -v` after installation.

## Build and test

```bash
cd app
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm flutter analyze
fvm flutter test
fvm flutter build linux --release
```

The bundle is `app/build/linux/x64/release/bundle/` and the binary is `lansend_app`. Debian/RPM/AppImage recipes under `app/linux/packaging` and `support/build/appimage` use the LANSend name and `com.neziora.lansend` application ID.

## Manual checks

- Confirm the desktop entry, window title, launcher/tray icons and About details.
- Package an icon named `com.neziora.lansend-tray` for Flatpak-like environments.
- Verify Wayland and X11 launch, tray behavior, firewall/discovery, send/receive and `Downloads/LANSend`.
- Inspect package contents and dependencies before publishing. No repository/package URL is declared until a real LANSend endpoint exists.
