import { writeFile } from 'node:fs/promises';
import { resolve } from 'node:path';

const baseUrl = process.env.LANSEND_SITE_URL?.replace(/\/$/, '');
if (!baseUrl) {
  process.stdout.write('Sitemap skipped: set LANSEND_SITE_URL after the real canonical domain is assigned.\n');
  process.exit(0);
}

const routes = ['/', '/download', '/how-it-works', '/security', '/docs', '/licenses', '/about', '/privacy', '/changelog'];
const urls = routes.map((route) => `  <url><loc>${baseUrl}${route}</loc></url>`).join('\n');
const sitemap = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls}\n</urlset>\n`;
await writeFile(resolve('dist/sitemap.xml'), sitemap, 'utf8');
process.stdout.write(`Sitemap generated for ${baseUrl}.\n`);
