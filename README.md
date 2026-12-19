# Sri Mokshith Sai — Portfolio

A self-contained portfolio for **Sri Mokshith Sai** (Yeluri Sri Mokshith Sai), a student and web developer based in India.

The site combines a Three.js particle field, a halftone portrait built from his photo, and a scrolling flight through the work. All branding, metadata, copy, and the contact flow belong to Sri.

## Run it

The site uses ES modules and WebGL, so it must be served over HTTP (opening `index.html` directly from disk will not work).

```powershell
cd "G:\mok webs\portfolio"
python -m http.server 8080 --bind 127.0.0.1
```

Then open <http://127.0.0.1:8080/> in Chrome or Edge.

On Windows you can also double-click `start.bat`.

## Features

- **Intro** — a halftone portrait made from 45 project images (from five projects) arranged over a 110 × 157 grid, with the name “Sri Mokshith Sai” along the bottom, the short bio on the left, and the role/location facts in the top bar.
- **Endless flight** — scroll or click “Explore the work” to fly through the projects. The centre lane shows one piece at a time while the surrounding field drifts in 3D.
- **Project view** — click a piece or choose one from Selected to open its glass panel with the full gallery, title, kind, description, and tags. “Copy link” copies that project’s live URL; “Open link” opens the same URL in a new tab. If a project has no live URL yet, “Copy link” falls back to a direct link to its panel on this site.
- **Selected / Work / About / Contact** — desktop navigation, mobile menu, About bio, and contact brief all work. The About page shows the current project/image count.
- **Contact** — the brief form validates the fields and opens the visitor’s email app addressed to `srimokshithsai2011@gmail.com`. Budget options are in INR.
- **Responsive** — desktop and phone layouts, touch scrolling, and a full-screen mobile menu.
- **Keyboard** — `Esc` closes an open panel; arrow keys, `PageUp` / `PageDown`, `Space`, and `Home` move through the flight or return to the portrait.

## Branding and assets

- `logo.png` — white “SM” monogram (744 × 640, transparent). It is also split into `logo-part1.png` (S) and `logo-part2.png` (M) for the loading animation.
- `favicon.ico`, `favicon-32.png`, `apple-touch-icon.png` — dark tiles with the white serif S / SM mark.
- `og.jpg` — 1200 × 630 social preview card with the SM monogram, name, role, and location.
- `signature.png` — clean white version of Sri’s handwritten signature; its centreline is traced into the inline SVG pen paths in `index.html`. The signature layer sits behind the portrait and is stretched wider rather than taller, with a soft hollow around the head: the left loops stay visible on the left, the middle strokes disappear behind the face, and the right loop and tail emerge on the right. It hides while flying and re-signs each time you return. On phones it stays the small signature centred at the top between the SM mark and the menu.

## Where to edit content

- **`index.html`** — page title and metadata, top-bar facts (`Currently:`, `Based in:`), mobile menu lead, intro bio, project/About CTA copy, About bio, contact fields, and the loader SVG masks. Interface labels (Close, Explore the work, Selected work, form fields, etc.) are ready to use as-is.
- **`data/cosmos.json`** — project entries live in `projects`. Each has `t` (title), `d` (description), `k` (kind), `g` (tags), `u` (live URL, used by both “Open link” and “Copy link”), and `m` (gallery images). The five current projects are:
  - **SMSW — Image Steganography** — <https://imagetexthider.vercel.app/>
  - **To-Do List** — <https://to-dolist1.vercel.app/>
  - **Hand Games** (Hand Cricket, Rock Paper Scissors, Chopsticks) — <https://handwithcricket.vercel.app/frontend/landing.html>
  - **Kaushalya Darshini** — <https://kaushalyadarshini.vercel.app/>
  - **Subscription Manager** — <https://trial-end.vercel.app/>

  The `images` list maps each gallery piece to its hi-res 4:3 tile (`hq43/`) and its tile in a sprite sheet (`atlas/atlas-0.webp`, 16 columns × 3 rows). The portrait uses only the original 35 pieces on `atlas-0.webp`; newer projects (such as Subscription Manager) get their own sheet (`atlas/atlas-1.webp`) so the portrait stays untouched. `cells` describes the halftone portrait and points at those images. The `v` value busts the atlas/image cache when the assets change.
- **`app.js`** — near the contact form:
  - `FORM_ENDPOINT = ""` — optionally set a POST endpoint to receive briefs as JSON.
  - `CONTACT_EMAIL = "srimokshithsai2011@gmail.com"` — shown in the contact panel and used for the `mailto:` fallback.
  - `SELECTED = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]` — order of projects in the Selected list (indices past the project count are skipped).
- **Portrait** — the halftone cells (`cells` in `data/cosmos.json`) hold the approved portrait map. They are frozen: adding or changing projects must never remap them. Only touch `cells` if Sri explicitly asks for a new portrait.
- **Cache busting** — bump the `?v=` query on `style.css` and `app.js` in `index.html` when those files change. The data version `v` in `data/cosmos.json` is used for atlas and image cache busting.

## Third-party notices

- **Three.js** (r169) — MIT License; the license header is retained in `vendor/three.module.min.js`.
- **Instrument Serif** and **Inter Tight** — SIL Open Font License; local font files are in `fonts/` with their `@font-face` rules in `fonts/google.css`.
