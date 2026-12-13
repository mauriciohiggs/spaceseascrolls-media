# Audit — spaceseascrolls-media (before polish)

What the repo is: a public file host for finished vertical Shorts (four MP4s, 1080×1920, 52–77 s) plus a three-line README. Three of the four videos are BreachVeil episodes (per the commit history), one is SpaceSeaScrolls. There is no web page, no build and no tests.

Before screenshots (`before/desktop.png`, `before/phone.png`) show what a visitor gets when the repo is served as static files: a bare browser directory listing.

## What makes it look amateur

1. **There is nothing to look at.** Serving the repo gives a raw directory listing. A media library with no front door reads as a dumping ground, not a studio.
2. **The README says almost nothing.** One line. It doesn't list the videos, which channel each belongs to, their length, or how to link to a file. The fact that the repo also hosts BreachVeil videos isn't mentioned at all.
3. **No naming convention written down.** The files follow a good pattern (`NNN-short-slug.mp4`), but only by habit. Nothing tells a future contributor (or automation) that the numbers are per-series episode numbers or that paths must never change.
4. **No previews.** You can't tell what a video is without downloading 7–21 MB.

## Broken

- Nothing is functionally broken. All four files decode cleanly (H.264 + AAC, 30 fps, 48 kHz) and are already "fast start" (moov atom before mdat), so they stream from a URL without a full download.

## Already good, and must be kept

- **File paths.** `videos/<NNN>-<slug>.mp4` is clean and is almost certainly what posting tools link to. These paths and the bytes of the files must not change. This polish does not rename, move or re-encode any video.
- **The videos themselves.** Encoding is sensible for Shorts (≈1–2.8 Mbps, faststart), and the on-screen look is strong: firelit parchment for SpaceSeaScrolls; deep navy with gold titles for BreachVeil. The page should borrow from that, not fight it.
- **Small, focused commits** with clear messages.

## Plan

- Add a single static `index.html` library page: dark "ink" field, parchment text, signal-gold accent taken from the videos' own title cards; a large hero still on the first screen; every video with a lightweight poster, real duration/size/resolution, play, open and copy-link.
- Poster frames as small WebP files (generated from the videos by a script in the repo) so the page loads fast and never downloads a video until asked.
- Rewrite the README: what's here, the catalogue, the naming rule, and how to regenerate posters.
