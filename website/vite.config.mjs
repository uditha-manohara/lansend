const repoName = process.env.GITHUB_REPOSITORY?.split('/')?.[1] ?? '';
const githubPagesBase = process.env.GITHUB_ACTIONS && repoName ? `/${repoName}/` : '/';

/** @type {import('vite').UserConfig} */
export default {
  base: process.env.VITE_BASE_PATH || githubPagesBase,
  server: {
    fs: {
      strict: true,
      allow: ['.'],
    },
  },
  optimizeDeps: {
    noDiscovery: true,
    include: ['react', 'react-dom', 'react-dom/client'],
  },
};
