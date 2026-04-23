import { defineConfig } from 'vite'
import RubyPlugin from 'vite-plugin-ruby'

export default defineConfig({
  plugins: [
    RubyPlugin(),
  ],
  assetsInclude: ['**/**/*.ttf', '**/**/*.otf', '**/**/*.woff', '**/**/*.woff2', '**/**/*.mp4', '**/**/*.jpg', '**/**/*.JPG', '**/**/*.jpeg', '**/**/*.png'],
})
