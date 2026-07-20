# Apple build notes

macOS/iOS builds require macOS, Xcode, CocoaPods, Flutter 3.41.9 and Rust 1.93.1.

```bash
cd app
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart run slang
cd ios && pod install && cd ..
fvm flutter build ios --release --no-codesign
fvm flutter build macos --release
```

LANSend uses `com.neziora.lansend` bundle identifiers and `group.com.neziora.lansend` app groups, with matching share-extension entitlements. Before signing, create Neziora-owned App IDs, app groups, provisioning profiles and distribution certificates, then select the correct teams in Xcode.

The inherited `MyLocalSendStoreKit.storekit` filename and product identifiers are upstream development fixtures. They are not a LANSend commerce configuration. Donation UI is disabled through `LANSendBrand.donationsConfigured`; enable it only after configuring Neziora-owned products and testing them in StoreKit/App Store Connect.

Verify app and share-extension signing, sandbox file access, menu-bar behavior, open/share actions, discovery, transfers, icons, About details and a clean archive validation. Do not submit with inherited LocalSend store metadata or credentials.
