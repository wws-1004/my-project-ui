// Hex values preserve Tailwind 3 opacity modifiers such as text-ink/60.
const { colors, fontFamilyFallback } = require('../tokens.json')
exports.colors = colors
exports.fontFamily = [...fontFamilyFallback, 'sans-serif']
