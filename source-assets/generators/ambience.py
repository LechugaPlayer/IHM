"""Prepare mono bedroom cues from Freesound downloads, using FFmpeg and Python."""
from array import array
from math import cos, pi, sin, sqrt
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
SOURCE = Path(sys.argv[1]) if len(sys.argv) > 1 else Path.home() / "Downloads"
OUTPUT = ROOT / "assets/audio/room"
PRIVATE = ROOT / "build/audio-review"
RATE = 24000
OUTPUT.mkdir(exist_ok=True)


def encode(name, data, loop=False, private=False):
    if loop:
        # Equal-power overlap, leaving the next sample contiguous at wrap.
        n = RATE
        end = data[-n:]
        del data[-n:]
        for i in range(n):
            angle = pi * i / (2 * n)
            data[i] = end[i] * cos(angle) + data[i] * sin(angle)
    else:
        fade = min(len(data)//8, RATE//5)
        for i in range(fade):
            data[-1-i] *= i/fade
            if i < 120:
                data[i] *= i/120
    rms = sqrt(sum(x*x for x in data)/len(data))
    gain = min(0.60/max(map(abs, data)), 0.085/rms)
    target = (PRIVATE if private else OUTPUT) / (name + ".ogg")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-f", "f32le", "-ar", str(RATE),
                    "-ac", "1", "-i", "-", "-af", f"volume={gain}", "-c:a", "libvorbis",
                    "-q:a", "4", str(target)], input=data.tobytes(), check=True)


def cut(name, source, start, duration, filters, loop=False, private=False):
    path = next(SOURCE.glob(source + "*")) if isinstance(source, str) else source
    raw = subprocess.check_output(["ffmpeg", "-v", "error", "-ss", str(start), "-i", str(path),
                                   "-t", str(duration), "-af", filters, "-ac", "1", "-ar",
                                   str(RATE), "-f", "f32le", "-"])
    data = array("f", raw)
    if len(data) < duration*RATE*0.95:
        raise ValueError(f"Short source for {name}")
    encode(name, data, loop, private)


cut("room", "466123__", 23, 13, "highpass=f=55", True)
cut("cicadas", "527812__", 12, 23, "highpass=f=300,lowpass=f=8300", True)
cut("crickets", "645329__", 29, 19, "highpass=f=330,lowpass=f=7800", True)
cut("news", "735844__", 24, 22, "highpass=f=150,lowpass=f=1100", True)
for i, start in enumerate([20, 44, 78]):
    cut(f"voices{i}", "475647__", start, 5, "highpass=f=140,lowpass=f=1400")
for i, start in enumerate([0, .58, 1.17]):
    cut(f"bark{i}", "418108__", start, .55, "highpass=f=130,lowpass=f=2600")
for i, start in enumerate([.52, 1.01, 1.46, 2.51]):
    cut(f"foot{i}", "740294__", start, .4, "highpass=f=75")
cut("sheets", "644490__", 0, 1.55, "highpass=f=100")
cut("click", "496330__", 0, .31, "highpass=f=90")
cut("engine", "401558__", 0, 2.51, "highpass=f=75,lowpass=f=1900")
# A soft rotor hum and slowly varying filtered airflow.
fan = subprocess.check_output(["ffmpeg", "-v", "error", "-f", "lavfi", "-i",
    "anoisesrc=color=pink:sample_rate=24000:duration=9:seed=426", "-af",
    "highpass=f=100,lowpass=f=1200", "-f", "f32le", "-"])
air = array("f", fan)
for i, value in enumerate(air):
    t = 2*pi*i/RATE
    air[i] = value*(.9+.1*sin(t/4))+.019*sin(100*t)+.009*sin(150*t)
encode("fan", air, True)

# Private listening copies are never included in project exports.
if (PRIVATE / "Rural-Night-Crickets.wav").exists():
    cut("rural", PRIVATE / "Rural-Night-Crickets.wav", 10, 25, "highpass=f=150", True, True)
if any(SOURCE.glob("soundque*442774.mp3")):
    cut("passing", "soundque*442774.mp3", 0, 6.8, "highpass=f=65,lowpass=f=2400", private=True)
