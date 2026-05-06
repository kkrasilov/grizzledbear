/** @type {import('tailwindcss').Config} */
const colors = require('tailwindcss/colors')
const defaultTheme = require('tailwindcss/defaultTheme')

module.exports = {
  content: [
    './app/helpers/**/*.rb',
    './app/assets/stylesheets/**/*.css',
    './app/views/**/*.{html,html.erb,erb}',
    './app/frontend/components/**/*.js',
    './node_modules/preline/dist/*.js'
  ],
  safelist: [
    'border-r-blue-600',
    'border-r-black-600',
    'border-r-pink-600',
    'border-r-red-600',
    'border-r-orange-600',
  ],
  theme: {
    fontFamily: {
      'sans': ["BlinkMacSystemFont", "Avenir Next", "Avenir",
        "Nimbus Sans L", "Roboto", "Noto Sans", "Segoe UI", "Arial", "Helvetica",
        "Helvetica Neue", "sans-serif"],
      'mono': ["Consolas", "Menlo", "Monaco", "Andale Mono", "Ubuntu Mono", "monospace"],
      'system': ['system-ui', '-apple-system', 'BlinkMacSystemFont', 'sans-serif'],
      'russo': ['Russo One', 'sans-serif'],
      'oswald': ['Oswald', 'sans-serif'],
      'exo': ['"Exo 2"', 'sans-serif'],
      'inter': ['Inter', 'sans-serif'],
      'muller': ['Muller', 'sans-serif'],
      'muller-simple': ['Muller'],
      'cormorant': ['Cormorant', 'serif'],
      'montserrat-alternates': ['Montserrat Alternates', 'sans-serif'],
      'poiret-one': ['Poiret One', 'cursive'],
      'poiret-one-regular': ['Poiret One', 'cursive']
    },
    extend: {
      screens: {
        '900': '900px',
        '4k': '2560px',
      },
      backgroundImage: {
        'custom-image': "url('/images/my_star.jpg')",
      },
    },
  },
  plugins: [
    require('@tailwindcss/typography'),
    require('@tailwindcss/forms'),
    require('@tailwindcss/line-clamp'),
    require('preline/plugin'),
  ],
}
