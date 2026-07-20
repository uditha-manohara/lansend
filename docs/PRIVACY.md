# LANSend privacy notes

LANSend is designed for direct sharing between devices. Ordinary local transfers do not require an account, cloud upload or product analytics.

## Data involved in a transfer

To discover and connect, compatible peers may see device names/types, IP addresses, ports, protocol version and availability. A proposed transfer includes the file names, sizes, types and text/link content needed for the recipient to review it. Accepted file bytes then travel directly between the participating devices using the inherited HTTPS-based LocalSend protocol.

Transfer history and settings are stored locally on the device. Received content is written to the selected destination, by default `Downloads/LANSend` where the operating system permits. Clearing app data, cache or history is controlled locally and does not recall files already saved elsewhere.

## Network services

LAN discovery uses the local network. Optional internet-assisted/WebRTC discovery can contact configured WebSocket signalling and STUN servers. The inherited defaults currently reference LocalSend-operated endpoints. Those services can observe connection metadata such as public IP address, timing and signalling messages; they do not act as cloud file storage and are not intended to relay transfer content. Users can review or change the configured servers in Settings.

The standalone marketing website contains no analytics or advertising code. It does not provide transfers, accounts or cloud storage. A future host may still create ordinary web-server/CDN access logs; the operator must disclose its actual retention and subprocessors before launch.

## User responsibilities

- Use LANSend on trusted networks and verify the receiving device/alias.
- Review incoming file names and senders before accepting; scan untrusted files after receipt.
- Be cautious with quick save, browser sharing, broad storage access and firewall exposure.
- Organizations should assess local logging, retention, endpoint security and regulatory duties for the content they transfer.

This document describes the source as configured on 2026-07-19. It is not a promise about an unconfigured future distribution or hosting provider.
