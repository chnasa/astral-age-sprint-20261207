#!/bin/bash
# Assemble Astral Age 60s video from 8 stills: Ken Burns zoom + crossfade + synth audio.
# Run from work/ dir. Inputs: stills/shot-1.png ... shot-8.png (any size), audio.wav
set -euo pipefail
cd "$(dirname "$0")"
FPS=30
SHOT=7.5
W=1080
H=1920

# Build one 7.5s clip per still with slow zoom (alternate in/out)
for i in 1 2 3 4 5 6 7 8; do
  if [ $((i % 2)) -eq 1 ]; then
    Z="zoom+0.00045"
    Z0="1.0"
  else
    Z="1.12-0.00045*on"
    Z0="1.12"
  fi
  ffmpeg -v error -y -loop 1 -i "stills/shot-$i.webp" \
    -vf "scale=2160:3840:force_original_aspect_ratio=increase,crop=2160:3840,zoompan=z='$Z':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=240:s=${W}x${H}:fps=${FPS}" \
    -t 8.0 -c:v libx264 -pix_fmt yuv420p "clip-$i.mp4"
done

# Crossfade chain (0.5s fades)
ffmpeg -v error -y -i clip-1.mp4 -i clip-2.mp4 -i clip-3.mp4 -i clip-4.mp4 \
  -i clip-5.mp4 -i clip-6.mp4 -i clip-7.mp4 -i clip-8.mp4 \
  -filter_complex "\
[0:v][1:v]xfade=transition=fade:duration=0.5:offset=7.5[x1]; \
[x1][2:v]xfade=transition=fade:duration=0.5:offset=15.0[x2]; \
[x2][3:v]xfade=transition=fade:duration=0.5:offset=22.5[x3]; \
[x3][4:v]xfade=transition=fade:duration=0.5:offset=30.0[x4]; \
[x4][5:v]xfade=transition=fade:duration=0.5:offset=37.5[x5]; \
[x5][6:v]xfade=transition=fade:duration=0.5:offset=45.0[x6]; \
[x6][7:v]xfade=transition=fade:duration=0.5:offset=52.5[vout]" \
  -map "[vout]" -c:v libx264 -pix_fmt yuv420p -r $FPS -t 60 video-novoice.mp4

# Mux synth audio (60s), ensure exact 60.0s duration
ffmpeg -v error -y -i video-novoice.mp4 -i audio.wav \
  -map 0:v -map 1:a -c:v copy -c:a aac -b:a 128k -shortest -t 60 video.mp4

ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,r_frame_rate -of default=noprint_wrappers=1 video.mp4
ls -la video.mp4
