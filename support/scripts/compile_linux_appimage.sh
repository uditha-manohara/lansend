#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$repo_root/app"

fvm flutter clean
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter build linux --release

rm -rf AppDir appimage-build
mkdir AppDir
cp -r build/linux/x64/release/bundle/. AppDir/
cp assets/img/logo-512.png AppDir/lansend.png
appimage-builder --recipe ../support/build/appimage/AppImageBuilder_x86_64.yml
chmod +x LANSend-latest-x86_64.AppImage
mv LANSend-latest-x86_64.AppImage "$repo_root/"
