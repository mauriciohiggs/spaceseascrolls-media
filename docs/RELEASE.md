# Release checklist: spaceseascrolls-media

Verdict: **ready to release** once the owner merges and turns on GitHub Pages (both steps below are owner-only).

## Go / no-go

| # | Item | Status |
|---|------|--------|
| 1 | Library page (`index.html`) renders at 1280, 720 and 390 px with no sideways scroll | Done |
| 2 | No browser console errors; every file path in the page and README resolves | Done |
| 3 | Play-in-place, copy link and the series filter all work (tested in Chromium) | Done |
| 4 | Every button and link is at least 44 px; visible focus outline; light and dark; reduced motion respected | Done |
| 5 | Video files unchanged: same paths, same bytes, so existing links keep working | Done |
| 6 | No secrets, private data or invented numbers in the repo. Lengths and sizes are measured from the files. | Done |
| 7 | `.nojekyll` added so GitHub Pages serves files as-is (no Jekyll build) | Done |
| 8 | Share preview (`og:image`, `og:url`) points at the Pages address below | Done (works only once Pages is on) |
| 9 | Merge the `claude/pro-polish` pull request into `main` | **OWNER** |
| 10 | Turn on GitHub Pages | **OWNER** |
| 11 | Check the live page once on a phone and in Safari (only Chromium was tested) | **OWNER** |

## OWNER steps

### Merge
1. Open the pull request "Pro polish + release prep" on GitHub.
2. Review the before/after screenshots, then click **Merge pull request** → **Confirm merge**.

### Turn on GitHub Pages
1. Go to the repository on GitHub → **Settings** (top tab).
2. In the left sidebar, click **Pages**.
3. Under **Build and deployment** → **Source**, choose **Deploy from a branch**.
4. Under **Branch**, pick **main** and folder **/ (root)**, then click **Save**.
5. Wait 1–2 minutes and refresh. The page shows "Your site is live at"
   **https://mauriciohiggs.github.io/spaceseascrolls-media/**

**Note:** the repository is already public, so the video files can already be reached through GitHub. Turning on Pages adds a public, search-indexable web page that lists them all with previews and direct links. Anyone can view it.

To undo: Settings → Pages → Branch → **None** → Save.

## Cost

Free. GitHub Pages costs nothing for public repositories. GitHub's soft limits are a 1 GB site and about 100 GB of traffic per month. The repo is about 92 MB, and each video play transfers 7–21 MB. GitHub may email you if traffic goes far over that limit, but it never bills you for it.
