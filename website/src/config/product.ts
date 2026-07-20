export type DownloadStatus = 'Latest release' | 'Build from source' | 'Release link not configured' | 'Coming soon';

const githubRepository = (import.meta.env.VITE_GITHUB_REPOSITORY as string | undefined | null)?.trim();
const releaseBaseUrl = githubRepository ? `https://github.com/${githubRepository}/releases/latest/download` : null;
const releaseAssetUrl = (assetName: string) => (releaseBaseUrl ? `${releaseBaseUrl}/${assetName}` : null);

export type DownloadOption = {
  id: string;
  platform: string;
  symbol: string;
  architectures: string;
  requirements: string;
  releaseType: string;
  status: DownloadStatus;
  url: string | null;
  size: string | null;
};

export const product = {
  name: 'LANSend',
  displayName: 'LANSend by Neziora',
  developer: 'Uditha Manohara Prasad',
  publisher: 'Neziora Softwares',
  tagline: 'Send anything. Stay local.',
  secondaryTagline: 'Fast, private sharing across your local network.',
  shortDescription:
    'Send files, folders, photos, videos, documents, links and text directly between nearby devices over the same local network.',
  acknowledgement:
    'LANSend is based on the open-source LocalSend project and includes modifications, branding and interface work by Neziora Softwares. LocalSend and its contributors retain attribution for their original work.',
  modificationNotice: 'LANSend modifications © 2026 Neziora Softwares. Developed by Uditha Manohara Prasad.',
  defaultDownloadPath: 'Downloads/LANSend',
  repositoryUrl: githubRepository ? `https://github.com/${githubRepository}` : null,
  websiteUrl: githubRepository ? `https://${githubRepository.split('/')[1]}.github.io/` : null,
  supportEmail: null as string | null,
  privacyUrl: null as string | null,
  webTransferUrl: null as string | null,
  canonicalBaseUrl: null as string | null,
  upstreamSourceUrl: 'https://github.com/localsend/localsend',
  apacheLicenseUrl: 'https://www.apache.org/licenses/LICENSE-2.0',
  supportedSourcePlatforms: ['Windows', 'Android', 'Linux', 'macOS', 'iOS', 'Web transfer client'],
} as const;

export const downloads: DownloadOption[] = [
  {
    id: 'windows', platform: 'Windows', symbol: '⊞', architectures: 'x64 portable build', requirements: 'Windows 10 or later',
    releaseType: 'Portable EXE', status: githubRepository ? 'Latest release' : 'Build from source', url: releaseAssetUrl('lansend.exe'), size: null,
  },
  {
    id: 'android', platform: 'Android', symbol: 'A', architectures: 'APK', requirements: 'Android 5.0 or later',
    releaseType: 'APK', status: githubRepository ? 'Latest release' : 'Build from source', url: releaseAssetUrl('lansend.apk'), size: null,
  },
  {
    id: 'linux', platform: 'Linux', symbol: 'L', architectures: 'x64 and ARM source targets', requirements: 'Distribution dependencies vary',
    releaseType: 'AppImage, DEB, RPM, or bundle', status: 'Build from source', url: null, size: null,
  },
  {
    id: 'macos', platform: 'macOS', symbol: 'M', architectures: 'Apple Silicon and Intel source targets', requirements: 'macOS 11 or later',
    releaseType: 'macOS package', status: 'Build from source', url: null, size: null,
  },
  {
    id: 'ios', platform: 'iOS', symbol: 'i', architectures: 'iPhone and iPad source targets', requirements: 'iOS 12 or later',
    releaseType: 'App Store build', status: 'Release link not configured', url: null, size: null,
  },
  {
    id: 'web', platform: 'LANSend Web', symbol: 'W', architectures: 'Supported modern browsers', requirements: 'A LANSend host exposes the local link',
    releaseType: 'Browser transfer client', status: 'Release link not configured', url: null, size: null,
  },
];

export const navigation = [
  { label: 'Features', href: '/#features' },
  { label: 'How It Works', href: '/how-it-works' },
  { label: 'Security', href: '/security' },
  { label: 'Downloads', href: '/download' },
  { label: 'Documentation', href: '/docs' },
  { label: 'About', href: '/about' },
] as const;
