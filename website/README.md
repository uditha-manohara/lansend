# LANSend website

This is the public marketing and download website for LANSend by Neziora. It is separate from the Flutter app and the embedded browser-transfer interface.

## Commands

```powershell
npm install
npm run dev
npm run lint
npm run typecheck
npm run build
npm run preview
```

`npm run build` writes `dist/`, checks for prohibited placeholder links or tracking claims and generates a sitemap when a real HTTPS site URL is supplied.

Identity, platform availability, download cards and external URLs are centralized in `src/config/product.ts`. Release links can be enabled once verified LANSend artifacts are available.

Routes: `/`, `/download`, `/how-it-works`, `/security`, `/docs`, `/licenses`, `/about`, `/privacy`, `/changelog`, plus an in-app 404. The home-page application image remains a development mockup until a real product screenshot is captured.

See `../docs/DEPLOY_WEBSITE.md` for deployment, SPA fallback and base-path notes.
