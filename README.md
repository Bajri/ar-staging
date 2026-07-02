# AR Furniture Staging 🛋️

Stage any room of a property with virtual furniture through the phone camera — works on **iPhone (Safari)** and **Android (Chrome)**, no app install.

Each room gets a **printed floor marker**. Furniture placed in AR is saved to Supabase, anchored to that marker — anyone who returns to the room and points the camera at the marker sees the saved furniture in the same spots.

## One-time setup

1. **Database**: open the Supabase dashboard → SQL Editor → paste and run `schema.sql` (creates `ar_properties`, `ar_rooms`, `ar_placements`).
2. Open the site (GitHub Pages URL) on your phone.

## How to use

1. **Create a property**, then a **room** inside it — the app auto-assigns a marker number.
2. **Print the marker** (A4 for normal rooms, A3 for large rooms). Print at **100% scale** — the printed ruler bar must measure exactly **10 cm**.
3. **Tape the marker flat on the floor**, ~1 m from the wall. Don't move it afterwards — furniture is anchored to it.
4. Tap **📷 Open AR**, point the camera at the marker, and add furniture from the bottom menu.
5. Tap a piece to select it: **drag** to move, sliders to **rotate/resize**, **⇄ Swap** to change the model, **🗑** to remove.
6. Tap **Save**. Next time anyone opens this room and aims at the marker, the furniture reappears exactly where it was.

## Good to know

- **Keep the marker in view** while staging — this is web AR without world tracking; if the camera loses the marker, furniture freezes until the marker is seen again (red status pill = marker lost).
- Furniture is **true to scale** (1 unit = 1 meter) as long as the marker is printed at 100%.
- `ar.html` without a `?room=` parameter runs in **demo mode** with marker #0 and saving disabled — handy for testing.
- Add `?debug=1` to `ar.html` to get an on-screen console on the phone.

## Tech

Single-page HTML, no build step: [three.js 0.164](https://threejs.org) + [AR.js 3.4.8](https://github.com/AR-js-org/AR.js) (barcode marker tracking) + [Supabase](https://supabase.com) via CDN. Furniture models are CC0 by [Quaternius](https://quaternius.com) — see `CREDITS.md`.
