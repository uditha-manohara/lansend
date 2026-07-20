# Attribution and retained upstream references

LANSend is based on the open-source [LocalSend](https://github.com/localsend/localsend) project. Original LocalSend copyright holders and contributors retain attribution for their work. LANSend modifications, branding and interface work are © 2026 Neziora Softwares; development credit is Uditha Manohara Prasad.

The repository's [Apache License 2.0](../LICENSE) is unchanged. The in-app About and license views retain upstream author, contributor, translator, packager and dependency notices.

## Why some LocalSend names remain

These references are intentional and must be reviewed as compatibility or attribution, not blindly replaced:

- `/api/localsend/v2`, discovery fields, multicast defaults, TLS certificate common name and related protocol vocabulary.
- Dart/Rust packages such as `localsend_isolates`, `localsend`, `rust_lib_localsend_app` and generated plugin registrants.
- Migration paths and stored preference enum values used to import existing settings safely.
- Public signalling/STUN defaults at `public.localsend.org` and `stun.localsend.org`; these are inherited optional network services, not LANSend-owned endpoints.
- The Windows MSIX helper identity/publisher, which is bound to the inherited integration package; visible helper strings target LANSend, while a clean Neziora identity remains a release task.
- `MyLocalSendStoreKit.storekit`, StoreKit product identifiers and upstream donation links, retained as fixtures in disabled donation code but not approved LANSend funding destinations.
- `support/readme/` translations and Fastlane/store material, retained as historical upstream documentation. They must not be published as LANSend store listings.
- Upstream issue/repository links in code comments, tests, contributor lists, protocol documentation and dependency metadata.

## Third parties

Flutter/Dart, Rust crates, Java/Kotlin/Gradle components, CocoaPods, npm packages and fonts/icons distributed by dependencies keep their own licenses. Generate and inspect platform dependency notices before every release; the app's license view is the primary runtime inventory. The website uses system fonts and repository-owned artwork, so it makes no third-party font or image request at runtime.

Do not imply that the LocalSend project endorses LANSend. Do not remove upstream notices from copied or modified files.
