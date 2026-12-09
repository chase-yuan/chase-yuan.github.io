import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://chase-yuan.github.io',
  markdown: {
    shikiConfig: {
      theme: 'github-light',
    },
  },
});
