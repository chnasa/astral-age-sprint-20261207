#!/usr/bin/env python3
"""Generate original 60s synth audio for Astral Age (no samples, pure synthesis).
Pad chord (Am9) + slow pentatonic arpeggio + shimmer. 48kHz stereo 16-bit WAV."""
import math, struct, wave, sys

SR = 48000
DUR = 60.0
OUT = sys.argv[1] if len(sys.argv) > 1 else "audio.wav"

def sine(phase):
    return math.sin(phase)

n = int(SR * DUR)
buf = [0.0] * n

# --- Pad: slow-evolving chord, changes every 15s: Am9 -> Fmaj7 -> Cmaj7 -> G6
chords = [
    [110.00, 164.81, 220.00, 261.63, 329.63],   # A2 E3 A3 C4 E4 (Am)
    [87.31, 174.61, 220.00, 261.63, 329.63],   # F2 F3 A3 C4 E4 (Fmaj7)
    [130.81, 196.00, 246.94, 293.66, 329.63],  # C3 G3 B3 D4 E4 (Cmaj7)
    [98.00, 196.00, 246.94, 293.66, 329.63],   # G2 G3 B3 D4 E4 (G6)
]
for ci, freqs in enumerate(chords):
    start = int(ci * 15 * SR)
    end = min(n, int((ci + 1) * 15 * SR) + int(2 * SR))  # 2s overlap into next
    for f in freqs:
        det = f * 1.003
        for i in range(start, end):
            t = (i - start) / SR
            # slow attack 3s, release 3s at chord end
            env = min(1.0, t / 3.0)
            rel = (end - i) / SR
            if rel < 3.0:
                env *= max(0.0, rel / 3.0)
            ph = 2 * math.pi * f * (i / SR)
            buf[i] += 0.045 * env * sine(ph) + 0.02 * env * sine(2 * math.pi * det * (i / SR))

# --- Arpeggio: A minor pentatonic, one note every 0.75s, exponential decay
scale = [440.00, 523.25, 587.33, 659.25, 783.99, 880.00, 1046.50]
idx = 0
t = 0.5
# gentle pseudo-random walk (deterministic LCG)
seed = 12345
while t < DUR - 1:
    seed = (1103515245 * seed + 12345) % (2 ** 31)
    step = (seed % 3) - 1
    idx = max(0, min(len(scale) - 1, idx + step))
    f = scale[idx]
    start = int(t * SR)
    length = int(1.8 * SR)
    for i in range(start, min(n, start + length)):
        dt = (i - start) / SR
        env = math.exp(-2.2 * dt)
        ph = 2 * math.pi * f * (i / SR)
        buf[i] += 0.16 * env * sine(ph) + 0.05 * env * sine(2 * ph)
    t += 0.75

# --- Shimmer: high sine with slow tremolo
for i in range(n):
    tt = i / SR
    trem = 0.5 + 0.5 * math.sin(2 * math.pi * 0.07 * tt)
    buf[i] += 0.012 * trem * sine(2 * math.pi * 1760.0 * tt)
    buf[i] += 0.008 * trem * sine(2 * math.pi * 2637.0 * tt)

# master fade in/out + soft clip
peak = max(abs(v) for v in buf) or 1.0
gain = 0.85 / peak
with wave.open(OUT, "wb") as w:
    w.setnchannels(2)
    w.setsampwidth(2)
    w.setframerate(SR)
    frames = bytearray()
    for i in range(n):
        tt = i / SR
        env = min(1.0, tt / 1.5)
        if tt > DUR - 2.0:
            env *= max(0.0, (DUR - tt) / 2.0)
        v = max(-1.0, min(1.0, buf[i] * gain * env))
        s = int(v * 32767)
        frames += struct.pack("<hh", s, s)
    w.writeframes(bytes(frames))
print("wrote", OUT)
