# Deploy the LANSend website

The website is a standalone React/TypeScript/Vite static site. It has no backend, analytics, advertising SDK or external runtime CDN.

## Validate and build

```powershell
cd website
npm install
npm run lint
npm run typecheck
npm run build
npm run preview
```

Output is `website/dist/`. `npm run build` also runs the content guard and sitemap generator. The generator skips `sitemap.xml` until `LANSEND_SITE_URL` contains a real HTTPS origin:

```powershell
$env:LANSEND_SITE_URL='https://real-lansend-domain.example'
npm run build
```

Replace that example with an owned production domain; do not commit it as if it were live. Configure real release URLs in `website/src/config/product.ts` before enabling downloads.

## Hosts

- **Cloudflare Pages:** project root `website`, build command `npm run build`, output `dist`.
- **Vercel:** project root `website`, framework Vite, build command `npm run build`, output `dist`. Add an SPA rewrite from `/(.*)` to `/index.html`.
- **Netlify:** project root `website`, build command `npm run build`, publish `dist`. `public/_redirects` already provides the SPA fallback.
- **GitHub Pages:** deploy `dist` with Actions. A root/user site works with the default base. For a project site, build with `npm run build -- --base=/repository-name/` and verify every direct route after deployment.

The router and public brand assets honor Vite's base path after the base-path preparation described below. Direct-route fallback behavior is host-specific; GitHub Pages needs a 404 redirect/fallback action or hash routing for project sites.

## Production checklist

- Set the real site origin and regenerate `sitemap.xml`.
- Add the real canonical URL to `index.html` only after the domain is live.
- Verify `/`, `/download`, `/how-it-works`, `/security`, `/docs`, `/licenses`, `/about`, `/privacy`, `/changelog` and a 404 path by direct navigation.
- Check 320 px, 375 px, tablet and desktop layouts; keyboard navigation; focus rings; reduced motion; light/dark/system themes; titles and metadata.
- Confirm release URLs, hashes/signatures and platform availability. Disabled cards are correct when no verified artifact exists.
- Serve HTTPS with sensible CSP, `X-Content-Type-Options`, `Referrer-Policy` and frame restrictions at the host.

No deployment, domain purchase or external account change is performed by this repository.
