# LANSend screenshot plan

No inherited LocalSend screenshot is approved as a final LANSend product image. Until verified application builds can be captured, the official website uses clearly identified, HTML/CSS **development interface mockups**; these are design previews, not build evidence.

## Capture matrix

| Subject | Desktop | Mobile | Required state |
| --- | --- | --- | --- |
| Receive | 1440×900 | 430×932 | Ready to receive, identity/network/visibility visible |
| Nearby devices | 1440×900 | 430×932 | At least two synthetic test peers; no personal identifiers |
| File selection | 1366×768 | 375×812 | Mixed file types and selected-size summary |
| Transfer request | 1024×768 | 375×812 | Sender, item count, size, accept/decline visible |
| Transfer progress | 1440×900 | 430×932 | Multi-file transfer with percentage, speed, remaining items |
| Transfer completed | 1024×768 | 375×812 | Success state and open-destination action |
| History | 1440×900 | 430×932 | Sent/received examples with success/error status |
| Settings | 1440×900 | 430×932 | Theme, directory, security, network, and advanced sections |
| About/legal | 1024×768 | 375×812 | Developer, publisher, LocalSend attribution, licenses |
| Web transfer | 1440×900 | 430×932 | Browser limitations and connection details visible |

## Capture rules

- Use a verified LANSend build, committed logo, and midnight-purple theme.
- Use synthetic device names and files; remove IP addresses, tokens, QR payloads, and personal paths.
- Capture at 100% UI scaling plus one high-DPI pass.
- Keep language English for the core marketing set; later localized variants may be added deliberately.
- Do not imply a transfer test passed based only on a rendered screen.
- Store approved outputs under `branding/screenshots/` with descriptive filenames and optimized WebP/PNG derivatives.
- Add alt text describing the visible workflow rather than repeating the filename.

## Verification before publication

- Confirm logo, product name, destination folder, tray/title metadata, and attribution are current.
- Confirm no clipped text, overflow, debug banner, personal information, stale LocalSend public branding, or placeholder release URL appears.
- Confirm the pictured platform/state was actually built and exercised; record the build commit and command in the release checklist.
- Compare desktop at 1024/1366/1440/1920 widths and mobile at 320/375/430 widths.
- Mark mockups in source with `Development interface mockup` until replaced by verified captures.
