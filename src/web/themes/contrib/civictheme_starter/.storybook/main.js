// phpcs:ignoreFile
import path from 'node:path';

// The uikit colours story imports the resolved token values through a
// repo-relative path that only exists in the uikit monorepo. Point it at the
// values this theme builds from its own tokens/color.json.
const tokensDistAlias = {
  find: /^(\.\.\/)+tokens\/dist\/(resolved\.(?:light|dark)\.json)$/,
  replacement: `${path.resolve(import.meta.dirname, '../dist/tokens')}/$2`,
};

const config = {
  stories: [
    '../components/**/*.stories.js',
  ],
  addons: [
    '@storybook/addon-links',
    '@whitespace/storybook-addon-html',
    '@storybook/addon-docs',
  ],
  framework: {
    name: '@storybook/html-vite',
    options: {},
  },
  staticDirs: [{ from: '../dist/assets', to: '/assets' }, './static'],
  async viteFinal(viteConfig) {
    viteConfig.resolve = viteConfig.resolve ?? {};
    const alias = viteConfig.resolve.alias;
    viteConfig.resolve.alias = Array.isArray(alias)
      ? [...alias, tokensDistAlias]
      : [
        ...Object.entries(alias ?? {}).map(([find, replacement]) => ({ find, replacement })),
        tokensDistAlias,
      ];
    return viteConfig;
  },
};

export default config;
