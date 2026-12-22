import {defineConfig} from 'vite';

export default defineConfig({
    server: {
        open: true,
    },
    define: {
        global: 'window'
    },
    optimizeDeps: {
        include: ['buffer']
    }
});
