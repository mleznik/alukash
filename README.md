# Anatolii Lukash • Artist’s Atelier

Open [index.html](index.html) for English or [ru/index.html](ru/index.html) for Russian.
Both pages work directly from disk. Keep the `ru`, `assets` and `images` folders alongside the English page.
No installation, server or build step is required.

## Editing the site

- Edit the two HTML pages for the biography, opening paintings, navigation and contact details.
- Edit `assets/paintings.js` for the gallery. Each entry holds both titles, the year, dimensions in centimetres, support, category, preview dimensions and original filename. Array order sets the viewing order.
- To add a work, put the original in `images/full/` and a smaller WebP copy in `images/atelier/` named after its numeric ID. Duplicate a catalogue entry, assign an unused ID and update its fields. Use the actual preview width and height in pixels. Groups are `city`, `land`, `coast` and `people`.
- Styling lives in `assets/atelier.css`. The filters, viewer, arrow keys and touch gestures live in `assets/atelier.js`.

## Deployment

The repository root is ready for static hosting. For GitHub Pages, push the reviewed changes to `main`, then open [Pages settings](https://github.com/mleznik/alukash/settings/pages). Choose **Deploy from a branch**, select **main** and **/ (root)**, and save. The `.nojekyll` file keeps the site static.

After deployment, check [English](https://alukash.art/) and [Russian](https://alukash.art/ru/). Test the gallery filters, previous and next controls, and the Instagram link on a phone and desktop.

## Other hosts

Serve `index.html`, `ru/index.html`, the legacy redirect `index_ru.html`, the three assets above, `assets/css/images/overlay.png`, `favicon.svg`, `favicon.ico`, `apple-touch-icon.png`, the biography photo `images/misc/bg.jpg`, the previews in `images/atelier/` and the originals listed in the catalogue. Paths are relative so the site also works under a subdirectory. Preserve the original UTF-8 filenames.

The paper overlay comes from the previous [Strata template by HTML5 UP](https://html5up.net/strata) under [CC BY 3.0](https://html5up.net/license).
