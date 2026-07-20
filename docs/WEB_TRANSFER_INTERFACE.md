# Web transfer interface

LANSend inherits LocalSend's lightweight browser sender. When the desktop/mobile app's receive server exposes web sharing, a browser on the same network can open the device URL and send files into LANSend.

The implementation lives in `packages/core/assets/web/`. Its appearance is LANSend-branded, while its JavaScript deliberately continues to call `/api/localsend/v2`. That route is a protocol compatibility contract, not missed branding.

## Typical flow

1. Put both devices on the same trusted local network.
2. In LANSend, open Receive and enable/use the web sharing address shown by the app.
3. Open that exact address in a modern browser.
4. Select files, review the receiving device and submit the transfer.
5. Accept the request in LANSend unless quick-save settings permit it automatically.

## Security boundaries

- Treat the displayed host/port and certificate warning as device-local information; do not publish the address on the internet.
- Browser API access is limited by the LANSend server and the current local network. The UI does not upload files to the product website.
- A self-signed, per-device certificate may produce a browser warning depending on how the interface is opened.
- The 403 page is intentional when the server rejects the client/network.
- Test the interface against at least one current LocalSend client before changing API paths, field names, discovery or TLS code.

The marketing website in `website/` is separate. It documents LANSend and does not provide a cloud transfer service.
