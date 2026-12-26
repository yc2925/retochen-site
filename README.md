# retochen.com

Portfolio site for Reto Chen. Static site built with [Astro](https://astro.build), hosted on Cloudflare Pages.

## Run it

```bash
npm install
npm run dev        # live-editing server at http://localhost:4321
npm run build      # builds the site into dist/
```

## Editing content

Every project is one file in `src/content/projects/`. The file name is the page address
(`chidori.md` → `/chidori/`).

The top of each file (between the `---` lines) holds the facts:

| Field | What it does |
|---|---|
| `title` | Project name on cards, lists and the page |
| `heading` | Optional: a longer page title (Hybrid Skins uses this) |
| `kind` | `featured` (Selected work) or `archive` |
| `order` | Position within its group; also drives “n of 9” and the prev/next links |
| `discipline` | Archive filter group: Interactive, Experiential, Fabrication, Visual, Art & Research |
| `label` | Specific label on the work card (e.g. “Brand activation”) |
| `line` | Small line under the card title |
| `client` | Shown in the List view |
| `thumb` | Card and preview image |
| `loop`, `loopTiles` | Optional hover clip on the card (`loopTiles: 3` stacks a vertical clip three times) |
| `summary` | Archive preview text and the page description for search and link previews |
| `lede` | Optional intro line beside the title |
| `spec` | The rows under the title, as `["Label", "Value"]` |

Below the second `---` is the page itself, in plain HTML, using the site’s building blocks:
`.bleed` (full-width image), `.sec` (titled section), `.g2` (two-up grid), `.gal` / `.gal g3`
(masonry gallery), `.fig2` (image on a panel), `.vid` (film), `.cap2` (caption), `.steps`, `.code`.

To feature or un-feature a project, change `kind` and renumber `order`.

The About page is `src/content/pages/about.html`.

## Adding images and video

1. Put originals in a source folder that mirrors `public/media/` (e.g. `~/Documents/retochen-mockup/img`).
2. Refer to them in content as `/media/<folder>/<name>.webp`, whatever the original format.
3. Run `npm run media -- <source folder>`. Every image becomes WebP (max 2000px) plus a 900px
   `-sm` version for cards, and `src/data/media-sizes.json` is updated so pages don’t jump while loading.
4. Films and GIFs: re-encode them with the Swift script (macOS), then reference the `.mp4`:

```bash
swift scripts/transcode.swift <in.mp4|in.gif> public/media/<folder>/<name>.mp4 1280 2500
```

## Launch checklist

- [ ] Remove the phone number from `public/files/Reto-Chen-CV-2026.pdf` (or replace the file).
- [x] Films moved to YouTube (unlisted), shown with a click-to-play still (nothing loads from YouTube until pressed).
- [ ] Connect this GitHub repo to Cloudflare Pages: build command `npm run build`, output folder `dist`.
      Review the `*.pages.dev` preview.
- [ ] When approved: in Cloudflare Pages, set the environment variable `PUBLIC_LAUNCHED=true` (lets search
      engines in) and redeploy.
- [ ] Domain (registered at Squarespace): add `retochen.com` to Cloudflare, turn off DNSSEC in Squarespace,
      switch Squarespace to Cloudflare’s two nameservers, then add `retochen.com` as the Pages custom domain.
      Keep any email-forwarding records. Cancel Cargo only after the new site is live on the domain.

## YouTube players

In a page body:

```html
<a class="yt" href="https://youtu.be/VIDEO_ID" data-yt="VIDEO_ID" style="aspect-ratio:16/9"
   aria-label="Play video: What the video shows"><img src="/media/…/poster.webp" alt=""><span class="yt-p"></span></a>
```

Without a poster image, use `<span class="yt-t mono">Label</span>` in place of the `<img>`.
