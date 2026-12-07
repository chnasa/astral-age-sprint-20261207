"""make.fun entry program: copy the video's keyframes sheet to /output/entry.png.

Standard library only. The video itself (video.mp4) was made on the author's
own machine by build_video.sh + make_audio.py from 8 AI-generated stills and
a purely synthesised soundtrack; this program only hands in the sheet.
"""
import os
import shutil

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "keyframes.jpg")
OUT = os.path.join(os.environ.get("MAKEFUN_OUTPUT_DIR", "/output"), "entry.png")

os.makedirs(os.path.dirname(OUT), exist_ok=True)
shutil.copyfile(SRC, OUT)
print(OUT)
