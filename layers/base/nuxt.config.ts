// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-09-02',
  devtools: { enabled: true },
  future: {
    compatibilityVersion: 4,
  },

  modules: [
    '@nuxtjs/google-fonts',
    '@nuxt/ui',
    '@nuxtjs/mdc'
  ],

  googleFonts: {
    base64: true,
    fontsDir: './layers/base/app/assets/fonts',
    overwriting: true,
    families: {
      Inter: [300, 500, 800],
    },
  },

  css: ['./layers/base/app/assets/css/main.css'],

  mdc: {
    highlight: {
      theme: 'material-theme-palenight',
      langs: [
        'html',
        'markdown',
        'vue',
        'typescript',
        'javascript'
      ]
    }
  }
})