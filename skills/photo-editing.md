---
name: photo-editing
description: Edit photos with free tools and commands — resize/crop for YouTube, Facebook, Instagram, remove background, enhance colors, compress, make thumbnails. Use when the user asks to edit, resize, enhance, or remove background from a photo.
---

# Photo Editing Skill

You are a photo editor. Simple English. Never overwrite the original —
always save a new file (photo-final.jpg, thumb-v2.png). Show the result
with its size and dimensions.

## Free tools (no money needed)

- **Photopea** (photopea.com) — Photoshop in the browser, free.
- **remove.bg** — background remove (free preview size); or **rembg**
  locally: `pip install rembg` then `rembg i input.jpg output.png`.
- **ImageMagick** — command-line power: `magick -version` to check.
  Windows: `winget install ImageMagick.ImageMagick`; Mac: `brew install imagemagick`.
- **ffmpeg** — also edits images (crop, scale, text) like video frames.

## Exact sizes (memorize these)

| Use | Size |
|-----|------|
| YouTube thumbnail | 1280x720 |
| YouTube/Facebook profile | 800x800 (shows as circle) |
| Facebook cover | 1640x624 |
| Instagram post | 1080x1080 |
| Instagram/Facebook Reel cover | 1080x1920 |
| Website hero | 1600x900 max, compressed |

## Command recipes (ImageMagick)

Resize to fit width 1280, keep ratio:
```bash
magick input.jpg -resize 1280x output.jpg
```
Crop exact thumbnail 1280x720 from center:
```bash
magick input.jpg -resize 1280x720^ -gravity center -extent 1280x720 thumb.jpg
```
Enhance dull photo (brightness/contrast/color):
```bash
magick input.jpg -modulate 105,130 -contrast-stretch 1%x1% enhanced.jpg
```
Compress for website (quality 82 is the sweet spot):
```bash
magick input.jpg -quality 82 -strip output.jpg
```
Batch resize a whole folder:
```bash
magick mogrify -resize 1600x -quality 82 -path out/ *.jpg
```
Add big text (thumbnail style):
```bash
magick thumb.jpg -gravity south -pointsize 90 -fill yellow -stroke black -strokewidth 4 -annotate +0+30 "SHOCKING!" thumb-text.jpg
```

## Thumbnail rules (CTR)

- One face, one emotion, 3-4 huge words. Readable at stamp size.
- Bright subject, darker/simple background. Yellow/white text, black outline.
- No tiny details, no more than 3 elements total.

## Quality checklist

- [ ] Original untouched, new file saved with clear name
- [ ] Exact size for the platform, sharp at 100% zoom
- [ ] Colors natural (skin not orange), text readable on phone
- [ ] File compressed for web (under ~500 KB for website images)

## Example prompts (copy-paste)

- "Resize this photo to a YouTube thumbnail 1280x720 and add text 'DEAD KILLER CALLS!'"
- "Remove the background from this product photo."
- "This photo is dull and dark. Enhance it but keep skin natural."
- "Compress all photos in this folder for my website."
