// Loads the project files in src/content/projects.
// Each file: YAML frontmatter (title, spec rows, card data) + an HTML body.
import { parse } from 'yaml';
import sizes from '../data/media-sizes.json';

const files = import.meta.glob('../content/projects/*.md', { query: '?raw', import: 'default', eager: true });

export const DISCIPLINES = ['Interactive', 'Experiential', 'Fabrication', 'Visual', 'Art & Research'];

/** "/media/x.webp" -> "/media/x-sm.webp" (900px version for cards and previews) */
export const small = (src) => src.replace(/\.webp$/, '-sm.webp');

/** Adds width/height (no layout jump) and lazy loading to <img> tags in a page body. */
function prepareBody(html) {
  let i = 0;
  return html.replace(/<img\b([^>]*?)\s*\/?>/g, (tag, attrs) => {
    const src = attrs.match(/src="([^"]+)"/)?.[1];
    let extra = '';
    if (src && sizes[src] && !/\bwidth=/.test(attrs)) extra += ` width="${sizes[src][0]}" height="${sizes[src][1]}"`;
    if (!/\bloading=/.test(attrs)) extra += i === 0 ? ' fetchpriority="high"' : ' loading="lazy" decoding="async"';
    i++;
    return `<img${attrs}${extra}>`;
  });
}

const all = Object.entries(files).map(([file, raw]) => {
  const m = raw.match(/^---\n([\s\S]*?)\n---\n?([\s\S]*)$/);
  if (!m) throw new Error(`No frontmatter in ${file}`);
  const data = parse(m[1]);
  const slug = file.split('/').pop().replace(/\.md$/, '');
  return { slug, ...data, body: prepareBody(m[2]) };
});

export const featured = all.filter((p) => p.kind === 'featured').sort((a, b) => a.order - b.order);
export const archive = all.filter((p) => p.kind === 'archive').sort((a, b) => a.order - b.order);
/** Archive list on the homepage shows every project, featured first. */
export const everything = [...featured, ...archive];

export function neighbours(p) {
  const list = p.kind === 'featured' ? featured : archive;
  const i = list.indexOf(p);
  return { prev: list.at(i - 1), next: list[(i + 1) % list.length], index: i + 1, total: list.length };
}
