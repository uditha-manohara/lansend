# LANSend brand guide

## Identity

- Product: **LANSend**
- Marketing display name: **LANSend by Neziora**
- Developer: **Uditha Manohara Prasad**
- Publisher: **Neziora Softwares**
- Primary tagline: **Send anything. Stay local.**
- Secondary tagline: **Fast, private sharing across your local network.**
- Default received-files presentation: `Downloads/LANSend`

The names LANSend, Neziora Softwares, and Uditha Manohara Prasad are proper names and must not be translated.

## Voice and accurate claims

Use calm, direct language centered on nearby, private, local-network transfer. Prefer:

- No account required.
- No cloud upload required for core local transfers.
- Your files travel directly between participating devices.
- Works over your local Wi-Fi or wired network when devices can reach one another.
- LANSend does not impose an artificial cloud upload limit. Transfer capacity depends on your devices, storage, filesystem, and local network.

Never promise absolute security, anonymity, unlimited capacity in every circumstance, guaranteed speed, universal router compatibility, or zero data use in every network configuration.

## Color tokens

| Token | Dark | Light |
| --- | --- | --- |
| Background | `#07040D` | `#F8F7FC` |
| Secondary background | `#0D0914` | `#F1EDF7` |
| Card | `#171020` | `#FFFFFF` |
| Raised surface | `#21162D` | `#F8F5FC` |
| Primary | `#7C3AED` | `#6D28D9` |
| Bright purple | `#A855F7` | `#7C3AED` |
| Soft lavender | `#C4B5FD` | `#6D28D9` |
| Primary text | `#F8F7FC` | `#160D20` |
| Secondary text | `#AAA2B5` | `#62596C` |
| Muted text | `#746D7D` | `#746D7D` |
| Border | `#352A42` | `#DED6E7` |
| Success | `#22C55E` | `#15803D` |
| Warning | `#F59E0B` | `#B45309` |
| Error | `#EF4444` | `#B91C1C` |
| Information | `#38BDF8` | `#0369A1` |

The primary gradient runs from `#7C3AED` to `#A855F7`. Use gradients sparingly for the logo, primary calls to action, and restrained ambient glows. Flutter tokens belong in `app/lib/config/theme.dart`; website tokens belong in CSS custom properties.

## Shape, spacing, and type

- Main cards: 20 px radius.
- Dialogs: 24 px radius.
- Buttons: 14 px radius.
- Compact controls: 10 px radius.
- Inputs: 12 px radius.
- App desktop content: approximately 1440 px maximum.
- Website content: 1200 px maximum.
- Interactive targets: at least 44 logical pixels where appropriate.
- Use the platform/system font stack. Essential fonts must not come from a CDN.

Maintain generous spacing, strong text hierarchy, visible keyboard focus, accessible contrast, and responsive truncation for device/file names. Motion should be brief and purposeful and must respect reduced-motion preferences on the website.

## Logo system

The original LANSend mark is a rounded midnight squircle containing an angular `L`, two device nodes, and a violet transfer path. It represents two nearby endpoints connected by a direct movement line. It deliberately avoids the radial/ring metaphors used by competing nearby-share products.

Master assets:

- `branding/lansend-logo.svg`: full padded application tile.
- `branding/lansend-mark.svg`: transparent standalone symbol.
- `branding/lansend-wordmark.svg`: horizontal lockup.
- `branding/lansend-logo-dark.svg`: dark-surface lockup.
- `branding/lansend-logo-light.svg`: light-surface lockup.
- `branding/lansend-social-preview.svg`: 1200×630 social image.
- `branding/lansend-tray.svg`: simplified monochrome tray mark.

Do not distort, recolor individual geometry inconsistently, add effects at small sizes, or reuse the old LocalSend icon.

## Repeatable icon generation

SVG masters are hand-authored repository assets. Rasterization should use a local tool and never fetch remote art. From the repository root, a maintainer with ImageMagick may generate representative PNGs as follows:

```text
magick -background none branding/lansend-logo.svg -resize 1024x1024 branding/generated/lansend-1024.png
magick branding/generated/lansend-1024.png -define icon:auto-resize=256,128,64,48,32,24,16 app/windows/runner/resources/app_icon.ico
```

For Android, rasterize the foreground/launcher master at the density sizes already present in `app/android/app/src/main/res/mipmap-*`; keep adaptive background color in `values/ic_launcher_background.xml`. For Apple platforms, generate every existing `Contents.json` slot from the 1024 px master without changing slot metadata. For web/PWA, create local 192 px, 512 px, and maskable variants. Tray/menu-bar icons must use `lansend-tray.svg`, remain monochrome, and follow platform template-image conventions.

After generation, visually inspect 16, 32, 48, 192, 512, and 1024 px outputs, including Windows taskbar, Android themed icon, macOS dock, iOS home screen, browser tab, and dark/light tray surfaces. Generated assets are derivatives of the committed SVG masters.

## Attribution lockup

Product surfaces with legal information must include:

> LANSend is based on the open-source LocalSend project and includes modifications, branding and interface work by Neziora Softwares. LocalSend and its contributors retain attribution for their original work.

And separately:

> LANSend modifications © 2026 Neziora Softwares. Developed by Uditha Manohara Prasad.

The root Apache-2.0 license and original contributor ownership remain unchanged.
