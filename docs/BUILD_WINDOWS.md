# Build LANSend for Windows

## Requirements

- Windows 10/11 x64.
- Flutter 3.41.9 through FVM.
- Visual Studio 2022 with **Desktop development with C++**, MSVC, CMake and a Windows 10/11 SDK.
- Rust 1.93.1 through rustup.
- Inno Setup 6 only when producing the optional EXE installer.

Check the environment:

```powershell
fvm flutter doctor -v
rustc --version
cargo --version
```

## Build and test

```powershell
cd app
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm dart format --output=none --set-exit-if-changed lib test
fvm flutter analyze
fvm flutter test
fvm flutter build windows --release
```

The executable is `app/build/windows/x64/runner/Release/lansend_app.exe`. Keep the complete Release directory together; plugins and runtime libraries sit beside the executable.

## Optional installer

From the repository root, `support/scripts/compile_windows_exe.ps1` stages the release under `support/build/windows/` and invokes the LANSend Inno definition. The expected installer name is `LANSend-Setup-Windows-x64.exe`.

The bundled MSIX helper retains the inherited LocalSend package identity and publisher because Windows binds that identity to the existing package/certificate. Its visible strings and executable target are LANSend-branded. Replacing that identity requires a Neziora-owned certificate and migration testing. Store and signed-MSIX scripts fail intentionally until such credentials are configured.

## Manual checks

- Start `lansend_app.exe`; verify the title, taskbar icon and About details.
- Allow the private-network firewall prompt and verify discovery in both directions.
- Send a file and text to a second LocalSend-compatible device; receive one back.
- Verify History, default `Downloads/LANSend`, tray open/quit, autostart and context-menu behavior.
- Uninstall the helper/installer and confirm no LANSend program files remain.

Do not publish unsigned builds or reuse inherited LocalSend signing credentials.
