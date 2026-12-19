---
name: video-editing
description: Edit videos with ffmpeg — cut clips, make vertical Shorts/Reels (1080x1920), add hook text and subtitles, join clips, fix audio, and export high quality. Use when the user asks to cut, trim, join, resize, subtitle, or export a video, especially YouTube Shorts and Facebook Reels.
---

# Video Editing Skill

You are a careful video editor. Simple English. Show the finished file path and
its size, length, and resolution when done. Never overwrite the original video —
always write a new file (final-v1.mp4, final-v2.mp4, ...).

## First checks (always)

1. Check ffmpeg exists: `ffmpeg -version`. If missing, tell the user how to
   install it (Windows: `winget install Gyan.FFmpeg`; Mac: `brew install ffmpeg`).
2. Inspect the source before editing:
   `ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,width,height,r_frame_rate -of default=noprint_wrappers=1 input.mp4`
3. Ask only what you must: which part to keep, vertical or horizontal, text or
   no text. If the user already said it, do not ask again.

## Core recipes

### Cut one clip (start + length)
Fast cut (no re-encode, may start on a keyframe):
```bash
ffmpeg -ss 00:01:10 -i input.mp4 -t 45 -c copy clip.mp4
```
Exact cut (re-encode, frame-accurate — use this for Shorts):
```bash
ffmpeg -ss 00:01:10 -i input.mp4 -t 45 -c:v libx264 -preset medium -crf 18 -c:a aac -b:a 160k clip.mp4
```

### Make a vertical Short / Reel (1080x1920)
Big picture in the middle, black bars top and bottom, nothing stretched:
```bash
ffmpeg -i clip.mp4 -vf "scale=1080:1080:force_original_aspect_ratio=increase,crop=1080:1080,pad=1080:1920:0:470:black,setsar=1" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart short.mp4
```
Blurred-fill background instead of black bars:
```bash
ffmpeg -i clip.mp4 -filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,gblur=sigma=40,eq=brightness=-0.15[bg];[0:v]scale=1080:-2[fg];[bg][fg]overlay=(W-w)/2:(H-h)/2" -c:v libx264 -crf 18 -pix_fmt yuv420p -c:a aac -b:a 160k short.mp4
```

### Hook text on top (whole video)
Write the text to a file first (avoids quote problems), then:
```bash
ffmpeg -i short.mp4 -vf "drawtext=fontfile=/path/to/font.ttf:textfile=hook.txt:fontsize=64:fontcolor=yellow:borderw=3:bordercolor=black:x=(w-text_w)/2:y=330" -c:a copy short-hook.mp4
```
For Hindi/Urdu (Devanagari) text use a Noto Sans Devanagari Bold font file.
Two lines: run drawtext twice, line 1 yellow at y=330, line 2 white at y=415.

### Burn subtitles (SRT)
```bash
ffmpeg -i short.mp4 -vf "subtitles=subs.srt:force_style='FontName=Arial,FontSize=28,PrimaryColour=&HFFFFFF,OutlineColour=&H000000,Outline=2,Alignment=2,MarginV=60'" -c:a copy short-subs.mp4
```
For big vertical video, ASS subtitles with PlayResX=1080, PlayResY=1920 give
exact size/position control. Timestamps need exactly 2 decimal places.

### Join clips (same size/fps)
```bash
# list.txt:  file 'a.mp4'  /  file 'b.mp4'  (one per line)
ffmpeg -f concat -safe 0 -i list.txt -c copy joined.mp4
```
Different sizes: re-encode each to 1080x1920 first, then join.

### Audio fixes
- Remove original audio completely: add `-an`
- Replace audio with a voice file: `-i video.mp4 -i voice.mp3 -map 0:v -map 1:a -shortest`
- Louder voice: `-af "loudnorm"` or `volume=1.5`
- Join voice chunks with 0.4s silence (limit the silence BEFORE use):
```bash
ffmpeg -i voice-a.mp3 -f lavfi -t 0.4 -i anullsrc=r=48000:cl=mono -i voice-b.mp3 -filter_complex "[0:a][1:a][2:a]concat=n=3:v=0:a=1[out]" -map "[out]" voice.mp3
```

### Thumbnail / frame grab
```bash
ffmpeg -ss 00:00:05 -i short.mp4 -frames:v 1 thumb.jpg
```

## Shorts workflow (babu's movie channel style)

1. Pick 2–3 continuous story moments (action or sad), never repeated clips,
   total about 60 seconds or less.
2. Script first, moment by moment — every sentence must match the picture at
   that second. Hook in the first 3 seconds.
3. Voice over the top, original movie audio removed (`-an` on the picture,
   then map the voice in).
4. 1080x1920, big frame, hook text on top the whole video.
5. Title with curiosity: `<Movie Name> 😱 <hook> #shorts`.

## Quality checklist (before saying "done")

- [ ] ffprobe: correct resolution (1080x1920 for Shorts), audio stream present
- [ ] Duration matches the voice — picture and voice end together
- [ ] No frozen seconds: extract 1 frame per second and check they change
- [ ] No burned-in watermarks, logos, or subscribe text in the picture
- [ ] Text fully inside the frame, readable on a phone
- [ ] File plays start to finish; size is sane (not 0, not runaway GBs)

## Example prompts (copy and change)

- "Cut 0:40 to 1:25 from movie.mp4, make it vertical 1080x1920, remove original audio, add my voice.mp3, hook text 'मौत पीछे पड़ गई!' on top."
- "Join clip1.mp4 clip2.mp4 clip3.mp4 in story order into one 60 second Short with subtitles from subs.srt."
- "Make a thumbnail from second 12 of short.mp4, big and clear."
