# ET campaign motion references

Five first-party ET campaign motion creatives. They are **primary references** for how ET campaigns look and move. Use them to extract design principles and motion techniques for **original** ETPrime campaigns. **Never treat them as templates**: do not reproduce their compositions, objects, layouts or copy.

## Files (paths relative to the project folder — never move, rename or overwrite)

These videos are **not stored in GitHub** (ET brand material). They come in the ET reference pack, placed in the project's `references/` folder (see `README.md`). If they're missing, say so; don't guess their content beyond this analysis.

| Video | Path | Length | Size |
|---|---|---|---|
| et | `references/ET-Campaign-Framework/et.mp4` | 4.03 s | 1080 × 1920 |
| ends soon | `references/ET-Campaign-Framework/ends soon.mp4` | 4.03 s | 2160 × 3840 |
| INAPP | `references/ET-Campaign-Framework/INAPP.mp4` | 8.03 s | 2160 × 3840 |
| inapp (1) | `references/ET-Campaign-Framework/inapp (1).mp4` | 8.03 s | 2160 × 3840 |
| inapp (2) | `references/ET-Campaign-Framework/inapp (2).mp4` | 8.03 s | 2160 × 3840 |

The originally uploaded copies were verified **byte-identical** to these files (matching SHA-256 hashes, checked 30 Nov 2026).

Contact sheets (16 frames evenly sampled across each video) live in `contact-sheets/` next to this file. They are also **not stored in GitHub** and come with the reference pack; if they're missing, open the videos instead. Files: `et_contact-sheet.png`, `ends-soon_contact-sheet.png`, `INAPP_contact-sheet.png`, `inapp-1_contact-sheet.png`, `inapp-2_contact-sheet.png`. Look at a sheet first; open the video itself when the motion detail matters.

## How the analysis was made — and its limits

- 16 frames evenly spaced across each video (every ~0.26 s for 4 s videos, ~0.53 s for 8 s videos), plus frames every **0.1 s** across the first and last second of each video, to read openings, stagger and loop points.
- Frames were viewed at reduced resolution. Only motion **visible** in those frames is recorded. Easing is **estimated** from how far elements move between equal time steps; exact curves, very fast movements between samples, fine texture motion and sound could not be verified.

---

## 1. `ends soon.mp4` — retro CRT screen (Black Friday, 4 s)

**Visual direction**
- Concept: a vintage CRT monitor glowing with the offer. Market meaning comes from a chart drawn on the screen.
- Composition: split canvas. Top ~55%: monitor on a dark green grid, masthead above. Bottom: calm Paper panel with headline, CTA and support line.
- Colour: phosphor green on near-black; lime CTA with dark outline; Paper bottom; "Ending Soon" in ET Red.
- Typography: offer in a pixel/monospace display face with green glow; headline and CTA in bold sans.

**Animation techniques (observed)**
- **Opening (0–0.3 s):** screen shows only the offer; no chart. Nothing enters — the creative opens on its static layout.
- **Main movement:** a candlestick/line chart **draws itself left to right** across the bottom of the screen, starting ~0.3 s and continuing to ~3.6 s. Points appear at a steady rate — **roughly linear** progress.
- **Secondary:** the screen's central glow varies slightly in brightness (subtle flicker/pulse).
- **Text:** the offer text, monitor body and bottom panel stay **static** the whole time — the copy never moves.
- **Closing / loop (3.7–4.0 s):** the chart **fades out** quickly (mostly gone by ~3.8 s, cleared at ~3.9 s), returning to the opening state. **Seamless loop.**
- **Transitions:** none between scenes — one continuous scene.

**What makes it effective:** one meaningful motion (the market moving) connects ETPrime's value to the sale; the offer is always readable; clean reset makes a smooth loop.

**Could improve or explore:** a switch-on or scan-line reveal of the offer at the start; a more pointed "ending" beat (screen powering down, chart spiking) to sharpen urgency; bottom panel is entirely static.

## 2. `INAPP.mp4` — dramatic editorial offer (Black Friday, 8 s)

**Visual direction**
- Concept: a theatrical, spot-lit offer — a red ticket/coupon floating against a dark red brick wall.
- Composition: centred stack — masthead, headline, ticket (hero), sticker on the ticket's right edge, yellow CTA pill, support line.
- Colour: deep reds and near-black with warm light; yellow headline, sticker and CTA.
- Typography: oversized white serif "FREE" as the hero word; condensed caps headline; small sans support.

**Animation techniques (observed)**
- **Opening (0 s):** full layout already in place; no entry animation.
- **Main movement:** the **"+10% extra off" sticker** changes rotation and scale over time — a gentle **wobble/pulse** (tilt differs between 0.1 s steps; larger and more tilted around 6.9 s than at 7.9 s). Smooth back-and-forth suggests **ease-in-out** oscillation.
- **Secondary:** **lighting animates** — the spotlight/glow on the wall and ticket shifts in brightness and position (e.g. brighter on the right around 2.1–2.6 s).
- **Text:** ticket copy, headline and CTA stay **static**.
- **Closing / loop:** last frame ≈ first frame. **Seamless loop**, no exit.
- **Transitions:** none.

**What makes it effective:** premium, cinematic mood; one hero word carries the offer; light adds drama without clutter; the moving sticker draws the eye to the extra discount.

**Could improve or explore:** a genuine offer reveal (ticket slides in, "FREE" scales up, sticker slaps on) in the first second — currently the offer is never "revealed"; the ambient light alone gives little urgency.

## 3. `inapp (1).mp4` — split-flap / pixel display (Cyber Monday, 8 s)

**Visual direction**
- Concept: a departures-board style display that "announces" the offer.
- Composition: centred — masthead, headline, display panel (three lines: "BUY 1 YEAR / GET 1 YEAR / +10% OFF"), white CTA pill, support line; small gold coin icons and sparkles around.
- Colour: dark maroon/black; warm white and gold characters; yellow highlight in headline and support line; thin red light on the panel border.
- Typography: segmented / split-flap display characters for the offer; bold sans for headline, CTA and support.

**Animation techniques (observed)**
- **Opening text reveal (0–~2 s):** all three lines start **scrambled** (0–0.4 s). Line 1 resolves **character by character, left to right**, from ~0.5 s ("BU…") to ~1.0 s ("BUY 1 YEAR"); lines 2 and 3 are still scrambled at 1.0 s and are fully resolved by ~1.6–2.1 s. → **Sequential, staggered character flip**, line by line.
- **Border light:** a short glowing red segment **travels around the panel's edge** — seen at top-right (~0.1 s), right side (~0.4–0.6 s), bottom-left (~7.4 s), left and top-left (~7.6–7.9 s). Continuous **orbit**, roughly constant speed (**linear**).
- **Floating elements:** the gold coin icons change position/orientation across the loop (drift/rotate).
- **Late re-flip:** around ~6.9 s the last line ("+10% OFF") briefly flips again before settling.
- **Closing / loop:** the final frames are fully resolved, but frame 0 is scrambled → the loop **cuts** from resolved back to scrambled (a hard reset that restarts the reveal).
- **Hold:** ~2–6.8 s the offer holds fully legible.

**What makes it effective:** kinetic typography **is** the offer reveal — scramble creates anticipation, the resolve rewards with a clean read; a long hold keeps it legible; the orbiting border light adds energy without touching the copy.

**Could improve or explore:** fewer floating decorations; tie the display to market language (tickers, prices) for ETPrime relevance; smooth the loop reset (e.g. flip out before flipping in). No keyboard or terminal cursor appears in this video.

## 4. `inapp (2).mp4` — browser / UI (Cyber Monday, 8 s)

**Visual direction**
- Concept: the offer presented inside a browser window and UI cards — "an action you can take now".
- Composition: browser window (title bar with three dots) holding the headline; two offer cards (sky blue and white) joined by a yellow plus; yellow CTA pill with a pointer cursor; support line.
- Colour: purple gradient background with small sparkles; sky blue, white and yellow UI.
- Typography: bold sans throughout; purple highlight on "Cyber"; large "10% OFF".

**Animation techniques (observed)**
- **Opening (0 s):** full layout in place; no entry animation.
- **Card motion:** the two offer cards **bob** gently and slightly out of phase (one sits higher while the other sits lower in some frames) — small vertical shifts, smooth, suggesting **ease-in-out** oscillation.
- **Cursor:** the pointer **moves in small steps** around the CTA (position shifts between 0.1 s frames) — a hover/nudge, no click observed.
- **Sparkles:** small sparkles change across frames (twinkle).
- **Text:** all copy static.
- **Closing / loop:** last frame ≈ first frame — **seamless loop**.
- **Transitions:** none.

**What makes it effective:** familiar interface language reads as clickable; the cursor guides the eye straight to the CTA; gentle motion keeps it alive without hurting readability.

**Could improve or explore:** a true sequential build — window opens, headline types in, cards pop in one by one, cursor travels to the CTA and clicks. Current motion is too subtle to add urgency.

## 5. `et.mp4` — bold graphic pop-up (Cyber Monday, 4 s)

**Visual direction**
- Concept: a bold pop-up window shouting the offer, in a loud graphic poster style.
- Composition: lime-and-white pop-up ("ETPrime" title bar, close X) with "Cyber Monday is on. Make your move today."; two chunky offer blocks (navy and lime); lime CTA "Grab the deal" with pointer cursor; navy footer with support line; spiky starbursts at corners; oversized repeated "CYBER MONDAY" type in the background.
- Colour: bright royal blue, lime, navy, white; black outlines with hard offset shadows.
- Typography: heavy condensed sans in caps; small caps labels.

**Animation techniques (observed)**
- **Opening (0 s):** full layout in place; no entry animation.
- **Cursor:** moves in small steps near the CTA across the loop.
- **Starbursts:** the corner starburst shapes change shape/orientation between frames — a slow **rotation or pulse**.
- **Background type:** faint changes in the oversized "CYBER MONDAY" type are possible but **too subtle to confirm** at the sampled resolution.
- **Text and cards:** static.
- **Closing / loop:** last frame ≈ first frame — **seamless loop**.

**What makes it effective:** extremely bold, high-contrast and instantly legible; the cursor says "click now".

**Could improve or explore:** the loud graphic language invites stronger motion — a marquee of the background type, the pop-up opening with an overshoot, blocks snapping in with a stagger.

---

## Patterns across the set (observed)

- Masthead (The Economic Times) fixed at top centre in every video.
- Centred stack: headline → offer hero → CTA → one support line.
- **Offer copy stays still and legible** for most or all of the loop; motion happens around it, or reveals it once and then holds (inapp (1)).
- Usually **one primary motion idea** per creative (chart draws, characters flip, sticker wobbles, light moves, cursor hovers) plus small ambient motion.
- Most loops are **seamless** (end state = start state); inapp (1) uses a hard reset to replay its reveal.
- Entry animations are rare: four of five open on the finished layout.
- Durations are short: 4 s or 8 s loops.

## Gaps and opportunities

- Stronger **opening reveals** in the first ~1 s (most references have none).
- A clear **closing beat** before the loop for urgency.
- Fuller **interface sequences** (open → populate → cursor travels → click).
- More motion tied to **market meaning** (charts, tickers) — `ends soon.mp4` shows how well it works.

## Brand exceptions for motion (decided by the user, 30 Nov 2026)

These references use things the brand system normally restricts: pixel/split-flap and serif display faces beyond Montserrat/Faustina, heavy ALL CAPS beyond the offer line, and purple, lime and royal-blue palettes outside the brand and ET Markets colours.

**Rule:** for motion creatives these are **allowed when they genuinely fit the concept**, but **ask the user every time** before using one — say which exception (display face, all-caps headline or off-palette colours) and why the concept needs it. Include the question in the moodboard/direction approval when possible, so it costs no extra stop. Otherwise default to the brand typefaces and palette.
