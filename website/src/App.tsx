import { useEffect, useRef, useState, type MouseEvent, type ReactNode } from 'react';
import { downloads, navigation, product, type DownloadOption } from './config/product';

const basePath = import.meta.env.BASE_URL === '/' ? '' : import.meta.env.BASE_URL.replace(/\/$/, '');
const withBase = (href: string) => href.startsWith('/') ? `${basePath}${href}` || '/' : href;
const assetUrl = (file: string) => `${import.meta.env.BASE_URL}brand/${file}`;
const currentRoute = () => {
  const pathname = window.location.pathname;
  if (basePath && pathname.startsWith(basePath)) return pathname.slice(basePath.length) || '/';
  return pathname;
};

const routeTitles: Record<string, string> = {
  '/': 'LANSend — Send anything. Stay local.',
  '/download': 'Download LANSend — Build and release options',
  '/how-it-works': 'How LANSend works — Direct local sharing',
  '/security': 'Security and privacy — LANSend',
  '/docs': 'Getting started — LANSend documentation',
  '/licenses': 'Open-source licences — LANSend',
  '/about': 'About LANSend by Neziora',
  '/privacy': 'Privacy — LANSend',
  '/changelog': 'Changelog — LANSend',
};

function navigate(href: string) {
  const next = new URL(withBase(href), window.location.origin);
  window.history.pushState({}, '', `${next.pathname}${next.hash}`);
  window.dispatchEvent(new PopStateEvent('popstate'));
}

function SiteLink({ href, className, children, onNavigate }: { href: string; className?: string; children: ReactNode; onNavigate?: () => void }) {
  const handleClick = (event: MouseEvent<HTMLAnchorElement>) => {
    if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    if (new URL(withBase(href), window.location.origin).origin !== window.location.origin) return;
    event.preventDefault();
    onNavigate?.();
    navigate(href);
  };
  return <a href={withBase(href)} className={className} onClick={handleClick}>{children}</a>;
}

function Brand({ compact = false }: { compact?: boolean }) {
  return (
    <span className={`brand ${compact ? 'brand--compact' : ''}`}>
      <img src={assetUrl('lansend-logo.svg')} alt="" width="44" height="44" />
      <span><strong>{product.name}</strong><small>by Neziora</small></span>
    </span>
  );
}

function Header() {
  const [open, setOpen] = useState(false);
  const [theme, setTheme] = useState<'dark' | 'light'>(() => (localStorage.getItem('lansend-theme') === 'light' ? 'light' : 'dark'));
  const dialogRef = useRef<HTMLDialogElement>(null);
  const triggerRef = useRef<HTMLButtonElement>(null);

  useEffect(() => {
    document.documentElement.dataset.theme = theme;
    localStorage.setItem('lansend-theme', theme);
  }, [theme]);

  useEffect(() => {
    const dialog = dialogRef.current;
    if (!dialog) return;
    if (open && !dialog.open) {
      dialog.showModal();
      document.body.classList.add('menu-open');
      requestAnimationFrame(() => dialog.querySelector<HTMLElement>('a')?.focus());
    } else if (!open && dialog.open) {
      dialog.close();
    }
    return () => document.body.classList.remove('menu-open');
  }, [open]);

  const closeMenu = () => {
    setOpen(false);
    document.body.classList.remove('menu-open');
    requestAnimationFrame(() => triggerRef.current?.focus());
  };

  return (
    <header className="site-header">
      <div className="shell header-inner">
        <SiteLink href="/" className="brand-link"><Brand compact /></SiteLink>
        <nav className="desktop-nav" aria-label="Primary navigation">
          {navigation.map((item) => <SiteLink key={item.href} href={item.href}>{item.label}</SiteLink>)}
        </nav>
        <div className="header-actions">
          <button className="icon-button" type="button" onClick={() => setTheme(theme === 'dark' ? 'light' : 'dark')} aria-label={`Use ${theme === 'dark' ? 'light' : 'dark'} theme`}>
            {theme === 'dark' ? '☼' : '◐'}
          </button>
          <SiteLink href="/download" className="button button--small header-download">Download</SiteLink>
          <button ref={triggerRef} className="icon-button menu-trigger" type="button" onClick={() => setOpen(true)} aria-label="Open navigation menu">☰</button>
        </div>
      </div>
      <dialog
        ref={dialogRef}
        className="mobile-menu"
        onClose={() => setOpen(false)}
        onCancel={closeMenu}
        onKeyDown={(event) => {
          if (event.key === 'Escape') {
            event.preventDefault();
            closeMenu();
          }
        }}
        onClick={(event) => { if (event.target === event.currentTarget) closeMenu(); }}
      >
        <div className="mobile-menu__panel">
          <div className="mobile-menu__top"><Brand compact /><button className="icon-button" type="button" onClick={closeMenu} aria-label="Close navigation menu">×</button></div>
          <nav aria-label="Mobile navigation">
            {navigation.map((item) => <SiteLink key={item.href} href={item.href} onNavigate={closeMenu}>{item.label}</SiteLink>)}
            <SiteLink href="/licenses" onNavigate={closeMenu}>Open-source licences</SiteLink>
          </nav>
          <SiteLink href="/download" className="button" onNavigate={closeMenu}>Download LANSend</SiteLink>
        </div>
      </dialog>
    </header>
  );
}

const features = [
  ['⌁', 'Nearby discovery', 'LANSend discovers compatible devices that are reachable on the same local network.'],
  ['▤', 'Files and folders', 'Send one file, a multi-file selection, or complete folders while preserving their structure.'],
  ['◫', 'Photos and videos', 'Move media directly without first uploading it to a cloud storage service.'],
  ['T', 'Text and links', 'Share clipboard text, notes and URLs between your nearby devices.'],
  ['⌘', 'Cross-platform', `Source targets cover ${product.supportedSourcePlatforms.join(', ')}. Published availability is shown separately.`],
  ['◇', 'Private by design', 'File contents stay between participating devices instead of being stored by a LANSend cloud service.'],
  ['↯', 'Fast local transfer', 'Transfer speed depends on the connected devices, storage, and local network.'],
  ['○', 'No account', 'Normal nearby sharing does not require registration or a LANSend account.'],
  ['</>', 'Open source', 'Based on LocalSend and distributed subject to the included open-source licences and attribution.'],
] as const;

const steps = [
  ['01', 'Open LANSend', 'Connect the participating devices to the same local Wi-Fi or wired network, then open LANSend.'],
  ['02', 'Choose what to send', 'Select files, folders, media, text, links, or clipboard content and choose a nearby device.'],
  ['03', 'Accept and receive', 'The receiver reviews and approves the request. LANSend transfers the content directly over the local network.'],
] as const;

const faqs = [
  ['Does LANSend need internet access?', 'Core file transfer between devices on the same supported local network does not require uploading those files to the internet. Optional services such as release checks or WebRTC signalling may require connectivity when used.'],
  ['Does LANSend use mobile data?', 'When devices communicate correctly through the same local Wi-Fi or hotspot, file contents use that local connection. Network configuration and operating-system behaviour can vary.'],
  ['Is there a file-size limit?', 'LANSend does not impose an artificial cloud upload limit. Actual capacity depends on storage, filesystem, devices, and network reliability.'],
  ['Where are received files stored?', `Files are stored in the configured receiving directory. The new default is presented as ${product.defaultDownloadPath} where the platform permits it.`],
  ['Do I need an account?', 'No account is required for normal nearby sharing.'],
  ['Why can’t I see another device?', 'Both devices should be on the same local network with LANSend open and required firewall or local-network permissions allowed. Guest Wi-Fi and client isolation can prevent discovery.'],
  ['Is LANSend open source?', 'Yes. LANSend is based on the Apache-2.0-licensed LocalSend project, with attribution retained for its maintainers and contributors.'],
  ['Which devices are supported?', 'The source includes Windows, Android, Linux, macOS, iOS, and browser-transfer targets. A source target does not imply that a signed public release is already available.'],
] as const;

function HeroVisual() {
  return (
    <figure className="transfer-visual" aria-label="Development interface mockup showing a local transfer between a laptop and phone">
      <figcaption>Development interface mockup</figcaption>
      <div className="device device--laptop"><span className="device__bar"><i /><i /><i /></span><strong>Design archive.zip</strong><small>LANSend on Windows</small><div className="progress"><span /></div><em>68% sent</em></div>
      <div className="device device--phone"><span className="phone-notch" /><img src={assetUrl('lansend-mark.svg')} alt="" /><strong>Pixel nearby</strong><small>Ready to receive</small></div>
      <div className="transfer-line"><span className="file-chip">ZIP</span></div>
      <div className="success-chip"><span>✓</span> Direct local transfer</div>
    </figure>
  );
}

function HomePage() {
  return (
    <>
      <section className="hero shell">
        <div className="hero-copy">
          <p className="eyebrow">Local sharing, redesigned.</p>
          <h1>Send anything.<br /><span>Stay local.</span></h1>
          <p className="lede">{product.shortDescription}</p>
          <div className="button-row"><SiteLink href="/download" className="button">Download LANSend <span aria-hidden="true">→</span></SiteLink><SiteLink href="/how-it-works" className="button button--secondary">See how it works</SiteLink></div>
          <ul className="trust-list" aria-label="Product principles"><li>No account required</li><li>No cloud upload</li><li>Cross-platform source</li><li>Open source</li></ul>
        </div>
        <HeroVisual />
      </section>

      <section className="section shell" id="features">
        <SectionHeading eyebrow="Everything in reach" title="Everything you need to share locally" text="One calm workspace for nearby discovery, selection, review, and direct transfer." />
        <div className="feature-grid">{features.map(([icon, title, text]) => <article className="feature-card" key={title}><span className="feature-icon" aria-hidden="true">{icon}</span><h3>{title}</h3><p>{text}</p></article>)}</div>
      </section>

      <section className="section section--tinted" id="how-it-works"><div className="shell">
        <SectionHeading eyebrow="Three simple steps" title="Nearby sharing without the detour" text="Your file path stays simple: sender, local network, receiver." />
        <div className="steps">{steps.map(([number, title, text]) => <article key={number}><span>{number}</span><h3>{title}</h3><p>{text}</p></article>)}</div>
        <NetworkDiagram />
      </div></section>

      <section className="section shell security-preview">
        <div><p className="eyebrow">Private by design</p><h2>Your files should not need a detour</h2><p>Core transfers happen directly between participating devices. LANSend preserves the LocalSend HTTPS, certificate, PIN, and trusted-device behaviour while making the choices easier to understand.</p><SiteLink href="/security" className="text-link">Read security and privacy details <span aria-hidden="true">→</span></SiteLink></div>
        <div className="security-panel"><span>LOCAL NETWORK</span><strong>Device A <i>↔</i> Device B</strong><p>No LANSend cloud storage in the transfer path.</p><ul><li>Review incoming requests</li><li>Keep HTTPS enabled</li><li>Use trusted networks</li></ul></div>
      </section>

      <section className="section section--tinted"><div className="shell">
        <SectionHeading eyebrow="Source targets" title="One experience across your devices" text="Signed release links are intentionally disabled until Neziora Softwares configures verified publisher URLs." />
        <div className="download-grid download-grid--preview">{downloads.slice(0, 3).map((item) => <DownloadCard key={item.id} item={item} />)}</div>
        <div className="center-action"><SiteLink href="/download" className="button button--secondary">See every platform</SiteLink></div>
      </div></section>

      <section className="section shell"><SectionHeading eyebrow="Common questions" title="The local details, made clear" /><div className="faq-list">{faqs.map(([question, answer]) => <details key={question}><summary>{question}<span aria-hidden="true">+</span></summary><p>{answer}</p></details>)}</div></section>
      <Callout />
    </>
  );
}

function SectionHeading({ eyebrow, title, text }: { eyebrow: string; title: string; text?: string }) {
  return <div className="section-heading"><p className="eyebrow">{eyebrow}</p><h2>{title}</h2>{text && <p>{text}</p>}</div>;
}

function NetworkDiagram() {
  return <div className="network-diagram" role="img" aria-label="Sender device connects through the local Wi-Fi or LAN directly to the receiver device"><div><span>↑</span><strong>Sender</strong><small>LANSend</small></div><i /><div className="router"><span>⌁</span><strong>Local Wi-Fi / LAN</strong><small>No cloud relay</small></div><i /><div><span>↓</span><strong>Receiver</strong><small>LANSend</small></div></div>;
}

function DownloadCard({ item }: { item: DownloadOption }) {
  const actionLabel = item.url ? 'Download' : item.status === 'Build from source' ? 'Build from source' : 'Release link coming soon';
  return <article className="download-card"><div className="platform-symbol" aria-hidden="true">{item.symbol}</div><div className="download-card__heading"><h3>{item.platform}</h3><span>{item.status}</span></div><dl><div><dt>Target</dt><dd>{item.architectures}</dd></div><div><dt>Requirements</dt><dd>{item.requirements}</dd></div><div><dt>Format</dt><dd>{item.releaseType}</dd></div><div><dt>File size</dt><dd>{item.size ?? 'Not measured'}</dd></div></dl>{item.url ? <a href={item.url} className="button">Download</a> : <button className="button button--disabled" type="button" disabled>{actionLabel}</button>}</article>;
}

function DownloadPage() {
  return <PageLayout eyebrow="Downloads" title="Choose your LANSend platform" intro="The repository contains cross-platform source targets. Verified publisher download URLs have not been supplied, so no unsigned or invented link is presented as a release.">
    <div className="notice"><strong>Release links are configuration-driven.</strong><p>When Neziora Softwares publishes signed artifacts, maintainers can add the exact URLs and file metadata in <code>website/src/config/product.ts</code>.</p></div>
    <div className="download-grid">{downloads.map((item) => <DownloadCard key={item.id} item={item} />)}</div>
    <section className="content-section"><h2>Transfer capacity</h2><p>LANSend does not impose an artificial cloud upload limit. Transfer capacity depends on your devices, storage, filesystem, and local network.</p><h2>Browser transfer client</h2><p>LANSend Web is a browser interface exposed by a running LANSend host. It is not this public marketing website, and browser capabilities or certificate prompts can vary. Its release URL is not configured.</p></section>
  </PageLayout>;
}

function HowItWorksPage() {
  return <PageLayout eyebrow="How it works" title="A direct route across your network" intro="LANSend combines local discovery with a review-and-accept transfer flow. File contents do not need to visit a LANSend cloud storage service.">
    <div className="steps steps--page">{steps.map(([number, title, text]) => <article key={number}><span>{number}</span><h2>{title}</h2><p>{text}</p></article>)}</div><NetworkDiagram />
    <div className="notice"><strong>Local means reachable.</strong><p>Internet access is not required for file contents to travel between devices on the same supported local network. Guest Wi-Fi, VPN rules, operating-system firewalls, or client isolation can prevent peers from seeing one another.</p></div>
    <section className="content-section"><h2>What happens during a transfer</h2><ol><li>The receiver advertises the device information required for nearby discovery.</li><li>The sender selects items and prepares a transfer request.</li><li>The receiver reviews the sender, item count, names, and total size.</li><li>After acceptance, LANSend streams the selected contents over the local connection using the preserved LocalSend protocol and HTTPS behaviour.</li><li>Received files are written to the configured destination and can be reviewed in history.</li></ol></section>
  </PageLayout>;
}

function SecurityPage() {
  return <PageLayout eyebrow="Security and privacy" title="Your files should not need a detour" intro="LANSend keeps the inherited LocalSend transfer safeguards intact and explains the limits honestly. No networked application can promise absolute security.">
    <div className="principle-grid"><article><span>01</span><h2>Direct contents</h2><p>Files are transferred between participating devices. Core local transfer does not require Neziora Softwares cloud storage.</p></article><article><span>02</span><h2>Preserved safeguards</h2><p>HTTPS, certificate/fingerprint behaviour, PIN checks, trusted-device validation, request validation, and path safety remain part of the inherited engine.</p></article><article><span>03</span><h2>Human approval</h2><p>Accept requests only from devices you recognize. Quick Save and automatic rules trade interaction for convenience and should be configured carefully.</p></article></div>
    <section className="content-section"><h2>What nearby discovery reveals</h2><p>To be discoverable, a device advertises identifying network information such as its chosen device name, type, address, port, protocol version, and security fingerprint to compatible peers. Network administrators may observe connected devices and local traffic metadata.</p><h2>Permissions and networks</h2><p>Operating systems may request local-network, notification, media, or storage permissions. Public networks require extra caution. Guest networks and access-point isolation may block discovery entirely.</p><h2>Optional internet-connected behaviour</h2><p>The inherited source contains optional public WebRTC signalling and STUN defaults for internet-assisted WebRTC discovery, plus external links that a user can open. These are separate from the same-LAN file path. This rebrand adds no analytics, advertising, telemetry, crash reporting, remote logging, or tracking scripts.</p><SiteLink href="/privacy" className="text-link">Read the full privacy notice <span aria-hidden="true">→</span></SiteLink></section>
  </PageLayout>;
}

function DocsPage() {
  return <PageLayout eyebrow="Documentation" title="Get LANSend ready to share" intro="Use these steps after installing a verified build or compiling the application from source.">
    <div className="docs-layout"><aside><strong>On this page</strong><a href="#start">Getting started</a><a href="#receive">Receiving</a><a href="#troubleshooting">Troubleshooting</a><a href="#web">LANSend Web</a></aside><div>
      <section id="start" className="content-section"><h2>Getting started</h2><ol><li>Open LANSend on two devices.</li><li>Connect both devices to the same Wi-Fi, hotspot, or reachable wired local network.</li><li>Allow local-network and firewall access when the operating system asks.</li><li>On the sender, choose files, folders, media, text, or a link.</li><li>Select the nearby receiver and review the destination.</li></ol></section>
      <section id="receive" className="content-section"><h2>Receiving safely</h2><p>Review the sender name, device type, item count, filenames, and total size before accepting. The default destination is shown as <code>{product.defaultDownloadPath}</code> where supported, and can be changed in Settings.</p></section>
      <section id="troubleshooting" className="content-section"><h2>When a device is missing</h2><ul><li>Keep LANSend open on both devices.</li><li>Confirm both are on the same reachable network.</li><li>Allow LANSend through the desktop firewall on TCP and UDP port <code>53317</code>.</li><li>Disable access-point/client isolation for the local network if appropriate.</li><li>Temporarily review VPN and network-interface filters.</li><li>Do not expose the transfer port directly to the public internet.</li></ul></section>
      <section id="web" className="content-section"><h2>LANSend Web</h2><p>A running LANSend desktop/mobile host may create a local browser-sharing link. The browser can show a self-signed certificate prompt, and some file-system capabilities differ from the native app. The official website cannot discover devices simply because it is open.</p></section>
    </div></div>
  </PageLayout>;
}

function LicensesPage() {
  return <PageLayout eyebrow="Open source" title="Licences and acknowledgements" intro="LANSend retains the licence and attribution obligations of the software it builds upon.">
    <div className="legal-card"><img src={assetUrl('lansend-logo.svg')} alt="LANSend" /><div><h2>LocalSend acknowledgement</h2><p>{product.acknowledgement}</p><p>{product.modificationNotice}</p></div></div>
    <section className="content-section"><h2>Apache License 2.0</h2><p>The root <code>LICENSE</code> file remains the original Apache License 2.0 text and does not replace or conceal original copyright ownership.</p><p><a className="text-link" href={product.apacheLicenseUrl} target="_blank" rel="noreferrer">Read the Apache License 2.0 <span aria-hidden="true">↗</span></a></p><h2>Original project</h2><p>LocalSend maintainers and contributors retain attribution for their original work. Its protocol names, wire routes, compatibility identifiers, historical package names, and dependency references remain where technically or legally required.</p><p><a className="text-link" href={product.upstreamSourceUrl} target="_blank" rel="noreferrer">View the upstream LocalSend project <span aria-hidden="true">↗</span></a></p><h2>Third-party dependencies</h2><p>The native app includes an accessible runtime licence-notices screen generated from its Flutter dependencies. Rust, Dart, Flutter, and native dependencies are also listed in the repository manifests and lockfiles. Their individual licence terms continue to apply.</p></section>
  </PageLayout>;
}

function AboutPage() {
  return <PageLayout eyebrow="About" title="LANSend by Neziora" intro={product.tagline}>
    <div className="about-grid"><div className="about-mark"><img src={assetUrl('lansend-logo.svg')} alt="LANSend geometric L connection mark" /><p>{product.secondaryTagline}</p></div><dl><div><dt>Product</dt><dd>{product.name}</dd></div><div><dt>Developer</dt><dd>{product.developer}</dd></div><div><dt>Publisher</dt><dd>{product.publisher}</dd></div><div><dt>Current source baseline</dt><dd>Application version 1.17.0+58</dd></div><div><dt>Licence</dt><dd>Apache License 2.0 and included third-party terms</dd></div></dl></div>
    <section className="content-section"><h2>Built for the network already around you</h2><p>{product.shortDescription} LANSend avoids a cloud upload for core local transfer and does not require a normal sharing account.</p><h2>Open-source foundation</h2><p>{product.acknowledgement}</p><p>{product.modificationNotice}</p></section>
  </PageLayout>;
}

function PrivacyPage() {
  return <PageLayout eyebrow="Privacy" title="LANSend privacy notice" intro="Last reviewed 19 July 2026. This notice describes the source in this repository and is not an absolute security guarantee.">
    <section className="content-section legal-copy"><h2>Local-network sharing</h2><p>LANSend is designed for local-network sharing. Core file contents move directly between participating devices and are not intentionally uploaded to a Neziora Softwares cloud storage service.</p><h2>Discovery information</h2><p>Nearby discovery requires devices to advertise identifying network information to compatible peers. This can include a chosen device name, device type, IP address, port, protocol version, and certificate fingerprint. Users should accept transfers only from devices they recognize.</p><h2>Permissions and storage</h2><p>Operating systems may request local-network, multicast, notification, media, file, or storage permissions. Received contents are saved to the chosen directory; the default is presented as {product.defaultDownloadPath} where supported. LANSend history can retain transfer metadata locally when enabled.</p><h2>Existing external connections</h2><p>The inherited source includes public WebRTC signalling and STUN server defaults at LocalSend-operated domains for optional WebRTC connectivity, links to upstream websites/licences, and platform store functionality. Core same-LAN REST/HTTPS transfer does not require a cloud file relay. Review network and advanced settings before deployment in controlled environments.</p><h2>No added tracking</h2><p>This rebrand adds no analytics, telemetry, crash reporting, advertising, tracking cookies, remote logging, or silent external uploads. The official static website also contains no analytics or tracking scripts.</p><h2>Network limits</h2><p>Network administrators may observe local network traffic and connected devices. Public networks can be unsafe, and guest Wi-Fi or client isolation can prevent device discovery. No absolute security guarantee is provided.</p></section>
  </PageLayout>;
}

function ChangelogPage() {
  return <PageLayout eyebrow="Changelog" title="LANSend change history" intro="Release notes will be tied to verified LANSend tags and artifacts. No public LANSend release is claimed yet.">
    <article className="release-note"><div><span>In development</span><time dateTime="2026-07-19">19 July 2026</time></div><h2>LANSend rebrand foundation</h2><ul><li>Introduced LANSend identity, midnight-purple design tokens, and original platform artwork.</li><li>Added developer/publisher presentation and visible LocalSend attribution.</li><li>Preserved LocalSend protocol routes, security behaviour, and compatibility-sensitive dependencies.</li><li>Added the official static product/documentation website with configuration-driven downloads.</li></ul><p>Build and device validation results are recorded in the repository rebrand report rather than implied here.</p></article>
  </PageLayout>;
}

function NotFoundPage() {
  return <main id="main-content" className="not-found shell"><img src={assetUrl('lansend-logo.svg')} alt="" /><p className="eyebrow">404 • Device not found</p><h1>This page is outside the local map.</h1><p>Check the address or return to the LANSend home page. Your local transfers are not affected.</p><SiteLink href="/" className="button">Return home</SiteLink></main>;
}

function PageLayout({ eyebrow, title, intro, children }: { eyebrow: string; title: string; intro: string; children: ReactNode }) {
  return <main id="main-content"><header className="page-hero"><div className="shell"><p className="eyebrow">{eyebrow}</p><h1>{title}</h1><p>{intro}</p></div></header><div className="page-content shell">{children}</div></main>;
}

function Callout() {
  return <section className="callout shell"><img src={assetUrl('lansend-mark.svg')} alt="" /><div><p className="eyebrow">Ready when your devices are</p><h2>{product.tagline}</h2><p>No account. No mandatory cloud. Just the network already around you.</p></div><SiteLink href="/download" className="button">Explore downloads</SiteLink></section>;
}

function Footer() {
  return <footer className="site-footer"><div className="shell footer-grid"><div><Brand /><p>{product.tagline}</p><p className="muted">LANSend is a product of Neziora Softwares.<br />Developed by Uditha Manohara Prasad.</p></div><div><strong>Product</strong><SiteLink href="/#features">Features</SiteLink><SiteLink href="/download">Downloads</SiteLink><SiteLink href="/docs">Documentation</SiteLink><SiteLink href="/security">Security</SiteLink><SiteLink href="/changelog">Changelog</SiteLink></div><div><strong>Company</strong><SiteLink href="/about">About</SiteLink><SiteLink href="/about">Neziora Softwares</SiteLink><SiteLink href="/about">Developer</SiteLink></div><div><strong>Legal</strong><SiteLink href="/privacy">Privacy</SiteLink><SiteLink href="/licenses">Open-source licences</SiteLink><SiteLink href="/licenses">Acknowledgements</SiteLink></div></div><div className="shell footer-bottom"><span>© {new Date().getFullYear()} Neziora Softwares</span><span>Based on the open-source LocalSend project.</span></div></footer>;
}

function App() {
  const [path, setPath] = useState(currentRoute);
  useEffect(() => {
    const update = () => {
      setPath(currentRoute());
      window.requestAnimationFrame(() => {
        if (window.location.hash) document.getElementById(window.location.hash.slice(1))?.scrollIntoView();
        else window.scrollTo({ top: 0 });
      });
    };
    window.addEventListener('popstate', update);
    return () => window.removeEventListener('popstate', update);
  }, []);
  useEffect(() => { document.title = routeTitles[path] ?? 'Page not found — LANSend'; }, [path]);

  const page = (() => {
    switch (path) {
      case '/': return <main id="main-content"><HomePage /></main>;
      case '/download': return <DownloadPage />;
      case '/how-it-works': return <HowItWorksPage />;
      case '/security': return <SecurityPage />;
      case '/docs': return <DocsPage />;
      case '/licenses': return <LicensesPage />;
      case '/about': return <AboutPage />;
      case '/privacy': return <PrivacyPage />;
      case '/changelog': return <ChangelogPage />;
      default: return <NotFoundPage />;
    }
  })();

  return <><a className="skip-link" href="#main-content">Skip to content</a><Header />{page}<Footer /></>;
}

export default App;
