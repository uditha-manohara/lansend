#!/usr/bin/env bash
set -euo pipefail

: "${LANSEND_SIGN_ID:?Set LANSEND_SIGN_ID to a Neziora-owned Developer ID Application identity}"
: "${LANSEND_APPLE_ID:?Set LANSEND_APPLE_ID for notarization}"
: "${LANSEND_APP_PASSWORD:?Set LANSEND_APP_PASSWORD to an app-specific password}"
: "${LANSEND_TEAM_ID:?Set LANSEND_TEAM_ID to the Neziora Apple team ID}"

repo_root="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$repo_root/app"

fvm flutter clean
fvm flutter pub get
fvm flutter build macos --release

app_path="build/macos/Build/Products/Release/LANSend.app"
codesign --deep --force --verbose --options runtime \
  --entitlements macos/Runner/Release.entitlements \
  --sign "$LANSEND_SIGN_ID" "$app_path"

rm -f LANSend.dmg
create-dmg \
  --volname "LANSend" \
  --window-size 500 300 \
  --background "../support/build/dmg/background.png" \
  --icon LANSend.app 130 110 \
  --app-drop-link 360 110 \
  LANSend.dmg \
  "$app_path"

codesign --force --verbose --sign "$LANSEND_SIGN_ID" LANSend.dmg
xcrun notarytool submit LANSend.dmg --wait \
  --apple-id "$LANSEND_APPLE_ID" \
  --password "$LANSEND_APP_PASSWORD" \
  --team-id "$LANSEND_TEAM_ID"
xcrun stapler staple LANSend.dmg
