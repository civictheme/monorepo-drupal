import { defineConfig } from 'vite';
import { basename, resolve } from 'path';
import { globSync, watch } from 'node:fs';
import twig from 'vite-plugin-twig-drupal';
import sdcPlugin from './.storybook/sdc-plugin.js';

const componentDir = resolve(import.meta.dirname, './components');
const distDir = resolve(import.meta.dirname, './dist');
// The SDC namespace is the theme machine name: the uikit-install rewrite
// stamps it over the component import, so resolve it the same way (from the
// info.yml filename) instead of hardcoding the current theme name.
const infoFile = globSync('*.info.yml', { cwd: import.meta.dirname }).sort().shift();
const machineName = infoFile ? basename(infoFile, '.info.yml') : basename(import.meta.dirname);

export default defineConfig(({ mode }) => ({
  plugins: [
    twig({
      namespaces: {
        [machineName]: componentDir,
      },
    }),
    sdcPlugin({ path: componentDir, namespaces: [machineName] }),
    // Vite's dev server ignores ./dist, its default output directory. The
    // build script writes the stylesheets Storybook imports there, so this
    // plugin watches the directory and reports each change to the dev server.
    {
      name: 'watch-dist',
      configureServer: (server) => {
        const timers = new Map();
        const watcher = watch(distDir, (event, filename) => {
          if (!filename) {
            return;
          }
          clearTimeout(timers.get(filename));
          timers.set(filename, setTimeout(() => {
            server.watcher.emit('change', resolve(distDir, filename));
          }, 50));
        });
        if (server.httpServer) {
          server.httpServer.on('close', () => watcher.close());
        }
      },
    },
  ],
}));
