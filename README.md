# Astral Age Sprint: One Minute of Star Magic

[![Competition](https://img.shields.io/badge/make.fun-competition-blue)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Rank](https://img.shields.io/badge/make.fun-rank-pending-lightgrey)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Reward](https://img.shields.io/badge/reward-%242%20USDC-green)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

A 60-second vertical pilot for an 80s New Age space magic fantasy series — **ASTRAL AGE, Episode 001: The First Sigil**. A hooded traveller in a violet robe follows a glowing cyan sigil through a nebula, a chrome temple, a crystal cave, a star bridge, a constellation map and a star-whale, and ends cupping a newborn star.

## Files

- `video.mp4` — 1080×1920, 30 fps, H.264 + AAC, 60.0 s, 8 shots × 7.5 s with slow Ken Burns moves and 0.5 s crossfades.
- `keyframes.jpg` — the 8-still sheet (1004×886), made from `video.mp4` with the exact ffmpeg commands in the competition rules.
- `main.py` — standard-library-only entry program: copies `keyframes.jpg` to `/output/entry.png` and prints the path.
- `build_video.sh` — assembles the video from the 8 stills (Ken Burns + crossfade + audio mux).
- `make_audio.py` — synthesises the original 60 s soundtrack from scratch (pad chords + pentatonic arpeggio, no samples).

## How the video was made

1. Eight stills were generated with an image model from one locked style brief: 1980s New Age airbrush, deep violet nebula, cyan glow, gold chrome, one hooded traveller (face hidden, cyan sigil on the palm) returning in every shot.
2. `make_audio.py` synthesises an original soundtrack (Am9 → Fmaj7 → Cmaj7 → G6 pads, pentatonic arpeggio, shimmer) — no borrowed music or samples.
3. `build_video.sh` turns each still into a 7.5 s Ken Burns clip, crossfades them, and muxes the audio into a 60.0 s vertical MP4.
4. `keyframes.jpg` is sampled from the finished video at the exact times the rules prescribe (1/16, 3/16, …, 15/16 of the duration).

All characters, visuals and audio are original. No real people, no borrowed clips, art, music, logos or characters from other properties.

## Bounty

[Astral Age Sprint: One Minute of Star Magic](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c) — make.fun, Growth, $2, 10 paid places. Entries close 11 Dec 2026 09:00 WIB.

## License

MIT — see [LICENSE](LICENSE).
