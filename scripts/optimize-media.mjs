// Builds public/media from a source folder of original images and clips.
// Every raster becomes WebP (max 2000px wide) plus a 900px "-sm" version for cards and previews.
// Small clips are copied; films and GIFs are re-encoded separately with scripts/transcode.swift.
// usage: node scripts/optimize-media.mjs <source-img-folder>
import sharp from 'sharp';
import fs from 'node:fs/promises';
import path from 'node:path';

const SRC = process.argv[2];
if (!SRC) { console.error('usage: node scripts/optimize-media.mjs <source-img-folder>'); process.exit(1); }
const ROOT = path.resolve(import.meta.dirname, '..');
const OUT = path.join(ROOT, 'public/media');
const SIZES = path.join(ROOT, 'src/data/media-sizes.json');
const RASTER = ['.jpg', '.jpeg', '.JPG', '.JPEG', '.png', '.PNG', '.webp'];

// every /media/... path the site uses
const refs = new Set();
for (const dir of ['src/content/projects', 'src/content/pages']) {
  for (const f of await fs.readdir(path.join(ROOT, dir))) {
    const txt = await fs.readFile(path.join(ROOT, dir, f), 'utf8');
    for (const m of txt.matchAll(/\/media\/[^"'\s)]+/g)) refs.add(m[0]);
  }
}
const sizes = {};
let inBytes = 0, outBytes = 0, n = 0;
const missing = [];
for (const ref of [...refs].sort()) {
  const rel = ref.slice('/media/'.length);
  const out = path.join(OUT, rel);
  await fs.mkdir(path.dirname(out), { recursive: true });
  if (rel.endsWith('.mp4')) {
    const src = path.join(SRC, rel);
    try {
      const st = await fs.stat(src);
      if (st.size < 8e6) await fs.copyFile(src, out);
    } catch { /* produced by transcode.swift */ }
    continue;
  }
  const stem = rel.replace(/\.webp$/, '');
  let src = null;
  for (const ext of RASTER) {
    try { await fs.access(path.join(SRC, stem + ext)); src = path.join(SRC, stem + ext); break; } catch {}
  }
  if (!src) { missing.push(ref); continue; }
  inBytes += (await fs.stat(src)).size;
  const img = sharp(src, { animated: false }).rotate();
  const meta = await img.metadata();
  const big = await img.clone().resize({ width: 2000, withoutEnlargement: true }).webp({ quality: 80, effort: 5 }).toFile(out);
  const sm = await img.clone().resize({ width: 900, withoutEnlargement: true }).webp({ quality: 74, effort: 5 }).toFile(out.replace(/\.webp$/, '-sm.webp'));
  sizes[ref] = [big.width, big.height];
  outBytes += big.size + sm.size; n++;
}
await fs.mkdir(path.dirname(SIZES), { recursive: true });
await fs.writeFile(SIZES, JSON.stringify(sizes, null, 0));
console.log(`${n} images: ${(inBytes / 1e6).toFixed(1)} MB -> ${(outBytes / 1e6).toFixed(1)} MB (incl. small versions)`);
if (missing.length) console.log('MISSING', missing);
