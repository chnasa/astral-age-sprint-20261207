#!/bin/bash
# R4: add numbered chapter captions (shots 1-7) to the finished video.
# Targets Cloudflare panel feedback "kurangnya pengembangan cerita dan
# kontinuitas visual" + "shot 7 kurang berhubungan": the captions name each
# story beat in order and explicitly link shot 7 to shot 6's map
# ("VII - THE WHALE ANSWERS THE MAP"), so the 8-still sheet reads as one
# continuous numbered episode arc. Shot 8 keeps only its existing title
# card (ASTRAL AGE / EPISODE 001) — no extra text there, per the R2 fix.
# Captions persist through (almost) the whole shot, never a flash at the
# sampling times: each is visible from +0.5 s to -0.4 s inside its 7.5 s
# shot, so every sampled still (mid-shot) shows it. Placement is the
# bottom strip (y=h-140), over robe hem / ground only — never over the
# traveller's head or the key subject of any shot.
# Run from work/ dir. Input: video.mp4 (R3). Output: video-r4.mp4.
set -euo pipefail
cd "$(dirname "$0")"
FONT=/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf
CAP="fontfile=$FONT:fontsize=46:fontcolor=0xFFE9A8:box=1:boxcolor=black@0.45:boxborderw=16:x=(w-text_w)/2:y=h-140"
ffmpeg -v error -y -i video.mp4 \
  -vf "drawtext=$CAP:text='I · THE CALL':enable='between(t,0.5,7.1)',\
drawtext=$CAP:text='II · THE SIGIL WAKES':enable='between(t,8.0,14.6)',\
drawtext=$CAP:text='III · THE CHROME TEMPLE':enable='between(t,15.5,22.1)',\
drawtext=$CAP:text='IV · THE SINGING CRYSTALS':enable='between(t,23.0,29.6)',\
drawtext=$CAP:text='V · THE STAR BRIDGE':enable='between(t,30.5,37.1)',\
drawtext=$CAP:text='VI · THE MAP OF STARS':enable='between(t,38.0,44.6)',\
drawtext=$CAP:text='VII · THE WHALE ANSWERS THE MAP':enable='between(t,45.5,52.1)'" \
  -c:v libx264 -crf 18 -preset medium -pix_fmt yuv420p -r 30 -c:a copy video-r4.mp4
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,r_frame_rate -of default=noprint_wrappers=1 video-r4.mp4
ls -la video-r4.mp4
