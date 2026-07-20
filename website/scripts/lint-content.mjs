import { readFile, readdir } from 'node:fs/promises';
import { extname, join } from 'node:path';

const roots = ['src', 'public', 'index.html'];
const problems = [];

async function inspect(path) {
  const statEntries = path.includes('.') && !path.endsWith('.') ? null : await readdir(path, { withFileTypes: true }).catch(() => null);
  if (statEntries) {
    for (const entry of statEntries) await inspect(join(path, entry.name));
    return;
  }
  if (!['.tsx', '.ts', '.css', '.html', '.json', '.webmanifest', '.txt'].includes(extname(path)) && !path.endsWith('index.html')) return;
  const content = await readFile(path, 'utf8');
  if (content.includes('href="#"')) problems.push(`${path}: contains href="#"`);
  if (/fonts\.(googleapis|gstatic)\.com|googletagmanager|google-analytics|segment\.com/i.test(content)) problems.push(`${path}: external font/tracking reference`);
  if (/100% unhackable|military-grade|infinitely fast|unlimited under every circumstance/i.test(content)) problems.push(`${path}: prohibited absolute claim`);
}

for (const root of roots) await inspect(root);
if (problems.length) {
  process.stderr.write(`${problems.join('\n')}\n`);
  process.exit(1);
}
process.stdout.write('Content lint passed.\n');
