import adapter from "@sveltejs/adapter-static";
import { sveltekit } from "@sveltejs/kit/vite";
import { vitePreprocess } from "@sveltejs/vite-plugin-svelte";
import tailwindcss from "@tailwindcss/vite";
import { defineConfig } from "vite";

export default defineConfig({
  plugins: [
    tailwindcss(),
    sveltekit({
      adapter: adapter({
        fallback: "index.html",
      }),
      preprocess: vitePreprocess(),
    }),
  ],
  server: {
    proxy: {
      "/api": "http://localhost:6801",
      "/healthz": "http://localhost:6801",
      "/readyz": "http://localhost:6801",
    },
  },
});
