# LANSend release checklist

## Identity and legal

- [ ] Confirm LANSend, LANSend by Neziora, developer and publisher details on every visible surface.
- [ ] Review `docs/ATTRIBUTION.md`, runtime licenses, Apache-2.0 text and upstream contributor credits.
- [ ] Classify every remaining `LocalSend`, `localsend_app` and `org.localsend` occurrence as protocol, dependency, migration, historical attribution or a defect.
- [ ] Confirm no LocalSend store listing, donation product, certificate or publisher identity is presented as Neziora-owned.
- [ ] Update changelog/version/build numbers without fabricating release URLs.

## Source validation

- [ ] Run Dart format, generated-source checks, Flutter analyze and Flutter tests.
- [ ] Run Rust format, clippy and tests for the changed crates.
- [ ] Run `npm audit`, website lint, typecheck and production build.
- [ ] Verify generated icons against `branding/lansend-logo.svg` and rerun `branding/generate-icons.ps1` when artwork changes.
- [ ] Review dependency/license notices and generated lockfile differences.

## Application QA

- [ ] Test clean install and upgrade/migration on every supported platform.
- [ ] Verify Receive, Send, History, Settings, About, privacy summary, theme modes and default folder.
- [ ] Test discovery and send/receive against another LANSend device and a current LocalSend client.
- [ ] Cover files, folders, photos/video, archives, links, clipboard/text, cancellation, rejection, duplicate names and very large files.
- [ ] Check offline LAN behavior, firewalls, IPv4/IPv6 where supported, sleep/background/tray and malformed/untrusted requests.
- [ ] Verify browser transfer UI and its 403/error path without changing `/api/localsend/v2`.
- [ ] Confirm platform icons, titles, share targets, autostart, context menus and uninstall behavior.

## Website QA

- [ ] Configure only verified download/repository/support/privacy URLs.
- [ ] Direct-load all documented routes and the 404 page on the intended host/base path.
- [ ] Test keyboard-only navigation, focus, Escape close, 200% zoom, reduced motion, light/dark/system theme and 320 px through desktop widths.
- [ ] Inspect console/network requests; confirm no analytics, runtime CDN, mixed content or placeholder links.
- [ ] Set the live `LANSEND_SITE_URL`, regenerate sitemap, add canonical metadata and verify social cards.

## Signing and distribution

- [ ] Configure Neziora-owned Android, Apple and Windows identifiers/certificates/store records.
- [ ] Resolve the inherited Windows helper identity with a signed migration or document the retained compatibility identity in the release.
- [ ] Configure or disable Apple donation products; do not ship inherited StoreKit product IDs as LANSend products.
- [ ] Sign/notarize artifacts, create hashes/signatures/SBOM where applicable and test each packaged artifact on a clean device.
- [ ] Publish downloads only after artifacts exist at the exact configured URLs.

## Evidence

- [ ] Capture real app screenshots according to `docs/LANSEND_SCREENSHOT_PLAN.md`; keep development mockups labelled.
- [ ] Record command results, tool versions, warnings, manual QA devices and known limitations in `docs/REBRAND_REPORT.md` or the release notes.
