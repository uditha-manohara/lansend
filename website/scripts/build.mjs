import { spawnSync } from 'node:child_process';

function runNode(script, args = []) {
  const result = spawnSync(process.execPath, [script, ...args], {
    cwd: process.cwd(),
    stdio: 'inherit',
  });
  if (result.status !== 0) process.exit(result.status ?? 1);
}

runNode('node_modules/typescript/bin/tsc', ['-b']);
runNode('node_modules/vite/bin/vite.js', ['build', '--configLoader', 'runner', ...process.argv.slice(2)]);
await import('./generate-sitemap.mjs');
