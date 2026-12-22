import { readFileSync, writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'

process.chdir(fileURLToPath(new URL('..', import.meta.url)))
const read = file => readFileSync(file, 'utf8')
const { colors, fontFamilyFallback, typography, dimensions, ratios, motionMs, projects, darkMuted } =
  JSON.parse(read('tokens.json'))
const check = process.argv.includes('--check')
const entries = Object.entries
const kebab = name => name.replace(/[A-Z]/g, c => '-' + c.toLowerCase())
const variable = name => '--wws-' + kebab(name)
const quote = value => "'" + value.replaceAll("'", "\\'") + "'"
const dartColor = hex => {
  if (!/^#[0-9a-f]{6}$/i.test(hex)) throw Error('Expected #RRGGBB, got ' + hex)
  return 'Color(0xFF' + hex.slice(1) + ')'
}
const version = JSON.parse(read('package.json')).version
if (read('pubspec.yaml').match(/^version: (.+)$/m)?.[1] !== version) {
  throw Error('package.json and pubspec.yaml must use the same version')
}

const notice = 'Generated from tokens.json by npm run generate. Do not edit.'
const dart = ['// ' + notice, '// dart format off', "import 'package:flutter/material.dart';", '']
const css = ['/* ' + notice + ' */', ':root {']
function addVar(name, value) {
  css.push(`  ${variable(name)}: ${value};`)
}

dart.push('abstract final class AppColors {')
for (const [name, hex] of entries(colors)) {
  dart.push(`  static const ${name} = ${dartColor(hex)};`)
  addVar(name, hex)
}
dart.push('}', '', 'abstract final class AppMetrics {')
for (const [values, unit] of [[dimensions, 'px'], [ratios, '']]) {
  for (const [name, value] of entries(values)) {
    if (!Number.isFinite(value)) throw Error('Invalid dimension: ' + name)
    dart.push(`  static const double ${name} = ${value};`)
    addVar(name, value + unit)
  }
}
dart.push('}', '', 'abstract final class AppMotion {')
for (const [name, ms] of entries(motionMs)) {
  dart.push(`  static const ${name} = Duration(milliseconds: ${ms});`)
  addVar(name, ms + 'ms')
}
const fonts = fontFamilyFallback.map(quote).join(', ')
addVar('fontFamily', fonts + ', sans-serif')
addVar('darkMuted', darkMuted)
css.push('}')
dart.push('}', '', 'abstract final class AppTypography {',
  `  static const fontFamilyFallback = [${fonts}];`, '  static const textTheme = TextTheme(')
for (const [name, {color, size, height, weight, spacing}] of entries(typography)) {
  if (!Object.hasOwn(colors, color)) throw Error('Unknown text color: ' + color)
  dart.push(`    ${name}: TextStyle(`, `      color: AppColors.${color},`,
    `      fontSize: ${size},`, `      height: ${height},`)
  css.push('', `.wws-${kebab(name)} {`, '  font-family: var(--wws-font-family);',
    `  color: var(${variable(color)});`, `  font-size: ${size}px;`, `  line-height: ${height};`)
  if (weight) dart.push(`      fontWeight: FontWeight.w${weight},`)
  css.push(`  font-weight: ${weight ?? 400};`)
  if (spacing != null) {
    dart.push(`      letterSpacing: ${spacing},`)
    css.push(`  letter-spacing: ${spacing}px;`)
  }
  dart.push('    ),')
  css.push('}')
}
dart.push('  );', '}', '', 'abstract final class ProjectPalette {',
  `  static const darkMuted = ${dartColor(darkMuted)};`,
  '  static const _backgrounds = <String, Color>{')
const dark = []
for (const [name, {background, dark: isDark}] of entries(projects)) {
  if (!/^[a-zA-Z0-9_-]+$/.test(name)) throw Error('Invalid theme: ' + name)
  if (isDark) dark.push(quote(name))
  dart.push(`    ${quote(name)}: ${dartColor(background)},`)
  const selector = name === 'default' ? '.wws-project' : `.wws-project[data-theme="${name}"]`
  css.push('', selector + ' {', `  background-color: ${background};`,
    `  color: var(--wws-${isDark ? 'surface' : 'ink'});`,
    `  --wws-project-muted: var(--wws-${isDark ? 'dark-muted' : 'ink-soft'});`, '}')
}
dart.push('  };', `  static const _dark = <String>{${dark.join(', ')}};`, '',
  '  static Color background(String theme) =>',
  "      _backgrounds[theme] ?? _backgrounds['default']!;",
  '  static bool isDark(String theme) => _dark.contains(theme);', '}')

dart.push('// dart format on')
for (const [file, lines] of [['lib/src/tokens.dart', dart], ['web/tokens.css', css]]) {
  const output = lines.join('\n') + '\n'
  if (check) {
    if (read(file) !== output) throw Error(file + ' is out of sync. Run npm run generate.')
  } else writeFileSync(file, output)
}
