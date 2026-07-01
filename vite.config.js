import { defineConfig } from 'vite';
import { resolve } from 'path';

export default defineConfig({
  root: '.',
  build: {
    rollupOptions: {
      input: {
        main: resolve(__dirname, 'index.html'),
        dashboard: resolve(__dirname, 'dashboard.html'),
        marketplace: resolve(__dirname, 'marketplace.html'),
        inventory: resolve(__dirname, 'inventory.html'),
        orders: resolve(__dirname, 'orders.html'),
        community: resolve(__dirname, 'community.html'),
        business: resolve(__dirname, 'business.html'),
        logistics: resolve(__dirname, 'logistics.html'),
        compliance: resolve(__dirname, 'compliance.html'),
      },
    },
  },
  server: {
    port: 3000,
    open: true,
  },
});
