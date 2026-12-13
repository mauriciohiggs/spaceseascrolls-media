# SpaceSeaScrolls media

Final, ready-to-post vertical videos for the **SpaceSeaScrolls** and **BreachVeil** Shorts, each at a fixed path you can link to.

Open `index.html` in a browser for a visual library: poster previews, in-place playback, and one-click "copy link" for every file. It is a single static file with no build step and no external requests.

![Library page, desktop](docs/polish/after/desktop.png)

## Catalogue

| # | Series | Title | Length | Size | File |
|---|--------|-------|-------:|-----:|------|
| 001 | SpaceSeaScrolls | Dead Sea Scrolls: did the Bible change? | 1:01 | 21.4 MB | [`videos/001-dead-sea-scrolls-bible-changed.mp4`](videos/001-dead-sea-scrolls-bible-changed.mp4) |
| 006 | BreachVeil | The half-second that saved Linux | 1:17 | 10.2 MB | [`videos/006-xz-backdoor-half-second.mp4`](videos/006-xz-backdoor-half-second.mp4) |
| 007 | BreachVeil | Why AI makes things up | 0:58 | 6.9 MB | [`videos/007-why-ai-hallucinates.mp4`](videos/007-why-ai-hallucinates.mp4) |
| 017 | BreachVeil | An AI hacker vs Perplexity | 0:52 | 8.8 MB | [`videos/017-ai-hacker-vs-perplexity.mp4`](videos/017-ai-hacker-vs-perplexity.mp4) |

All files: 1080 × 1920 (9:16), H.264 video + AAC audio, 30 fps, "fast start" (they begin playing before they have fully downloaded).

## Layout

```
videos/    the published MP4s (the only files posting tools link to)
posters/   small WebP stills generated from each video, used by index.html
scripts/   make-posters.sh: regenerates posters/ with ffmpeg
index.html the library page
docs/polish/  design audit and before/after screenshots
```

## Rules

1. **Naming:** `videos/NNN-short-slug.mp4`, where `NNN` is the three-digit episode number within its series.
2. **Never rename, move or overwrite a published file.** Links point at these paths. To replace a cut, add a new file.
3. **Only upload finished cuts:** 1080 × 1920, H.264 + AAC, fast start (`ffmpeg ... -movflags +faststart`).
4. **Never commit secrets.** This repository is public.

## Adding a video

```bash
cp ~/exports/018-my-new-short.mp4 videos/
scripts/make-posters.sh          # needs ffmpeg with libwebp
```

Then add a card to `index.html` (copy an existing `<li class="card">`) and a row to the table above. Get the length and size from:

```bash
ffprobe -v error -show_entries format=duration,size -of compact videos/018-my-new-short.mp4
```
