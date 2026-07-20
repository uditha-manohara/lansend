/// Central product identity for public LANSend surfaces.
///
/// Protocol names, LocalSend compatibility identifiers, dependency names, and
/// legacy persistence keys intentionally do not live here.
abstract final class LANSendBrand {
  static const productName = 'LANSend';
  static const productDisplayName = 'LANSend by Neziora';
  static const developerName = 'Uditha Manohara Prasad';
  static const publisherName = 'Neziora Softwares';
  static const developerPortfolioUrl = 'https://udithamanohara.dev';
  static const tagline = 'Send anything. Stay local.';
  static const secondaryTagline = 'Fast, private sharing across your local network.';
  static const dropHint = 'Drop files anywhere to stage a transfer';
  static const defaultTransferPort = 53318;
  static const shortDescription =
      'Send files, folders, photos, videos, documents, links and text directly between nearby devices over the same local network.';
  static const longDescription =
      'LANSend is a private, cross-platform local sharing application developed by Uditha Manohara Prasad and published by Neziora Softwares. '
      'It enables nearby devices on the same Wi-Fi or local network to discover one another and transfer files, folders, photos, videos, '
      'documents, archives, links, clipboard content and text directly without uploading the content to cloud storage.';
  static const acknowledgement =
      'LANSend includes open-source software from the LocalSend project, available under the Apache License 2.0. '
      'Copyright for that original work remains with the LocalSend authors and contributors.';
  static const privacySummary =
      'LANSend sends files directly between devices. Local transfers do not require an account or cloud storage. '
      'Device names, IP addresses, file names and transfer metadata may be visible to peers on the same network. '
      'Optional internet-assisted discovery can contact the configured signalling and STUN servers; it does not relay file contents.';
  static const defaultDownloadFolder = 'LANSend';
  static const defaultDownloadPathPresentation = 'Downloads/LANSend';
  static const copyrightNotice = '© 2026 Neziora Softwares';
  static const currentYear = 2026;
  static const apacheLicenseUrl = 'https://www.apache.org/licenses/LICENSE-2.0';

  /// Keep donation UI unreachable until Neziora-owned store products or links
  /// exist. The inherited LocalSend products/links must not be presented as
  /// LANSend funding destinations.
  static const donationsConfigured = false;

  /// Release-owned endpoints are deliberately unset until the publisher
  /// provides real values. UI must hide or disable actions when these are null.
  static const String? websiteUrl = null;
  static const String? repositoryUrl = null;
  static const String? supportEmail = null;
  static const String? privacyUrl = null;
}
