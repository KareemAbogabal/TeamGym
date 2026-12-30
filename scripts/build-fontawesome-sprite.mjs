import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const configPath = path.join(root, 'config/fontawesome-icons.php');
const spritesDir = path.join(root, 'node_modules/@fortawesome/fontawesome-free/sprites');
const outputPath = path.join(root, 'public/images/fontawesome-icons.svg');

const configSource = fs.readFileSync(configPath, 'utf8');
const entries = [...configSource.matchAll(/'((?:brands|regular|solid)-[a-z0-9-]+)'\s*=>\s*'([^']+)'/g)]
  .map((m) => ({ id: m[1], viewBox: m[2] }));

const sourceSprites = {};
for (const style of ['brands', 'regular', 'solid']) {
  sourceSprites[style] = fs.readFileSync(path.join(spritesDir, `${style}.svg`), 'utf8');
}

const lines = [
  '<?xml version="1.0" encoding="UTF-8"?>',
  '<!-- Font Awesome Free by Fonticons, Inc. (CC BY 4.0): https://fontawesome.com/license/free -->',
  '<svg xmlns="http://www.w3.org/2000/svg">',
];

const missing = [];
for (const { id, viewBox } of entries) {
  const dashIndex = id.indexOf('-');
  const style = id.slice(0, dashIndex);
  const iconName = id.slice(dashIndex + 1);
  const sprite = sourceSprites[style];
  const startPattern = new RegExp(`<symbol\\b[^>]*\\bid="${iconName.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}"[^>]*>`);
  const startMatch = startPattern.exec(sprite);
  if (!startMatch) {
    missing.push(id);
    continue;
  }
  const endIndex = sprite.indexOf('</symbol>', startMatch.index);
  const inner = sprite.slice(startMatch.index + startMatch[0].length, endIndex).trim();
  lines.push(`  <symbol id="${id}" viewBox="${viewBox}" fill="currentColor">${inner}</symbol>`);
}

if (missing.length) {
  console.error('Missing icons in Font Awesome sprites:', missing.join(', '));
  process.exit(1);
}

lines.push('</svg>', '');
fs.writeFileSync(outputPath, lines.join('\n'), 'utf8');
console.log(`Wrote ${entries.length} symbols to ${path.relative(root, outputPath)}`);
