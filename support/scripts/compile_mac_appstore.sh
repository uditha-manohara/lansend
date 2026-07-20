#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$repo_root/app"

fvm flutter clean
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
fvm flutter build macos --release

echo "Built LANSend.app for App Store signing. Archive and sign with Neziora-owned Xcode credentials."
