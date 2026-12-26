"""Rebuild the six Enhanced mosquito loops from the two Freesound previews."""
from pathlib import Path
import re
import subprocess
import wave

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
RATE, FRAME, HOP = 44100, 4096, 512
WINDOW = np.hanning(FRAME)
FREQ = np.fft.rfftfreq(FRAME, 1 / RATE)


def smooth(values, radius):
    padded = np.pad(values, ((radius + 1, radius), (0, 0)), mode="edge").cumsum(axis=0)
    width = 2 * radius + 1
    return (padded[width:] - padded[:-width]) / width


def isolate(source, low):
    data = subprocess.check_output(["ffmpeg", "-loglevel", "error", "-i", source, "-f", "f32le", "-"])
    samples = np.frombuffer(data, "<f4")
    frames = np.lib.stride_tricks.sliding_window_view(np.pad(samples, FRAME), FRAME)[::HOP]
    spectrum = np.fft.rfft(frames * WINDOW)
    amplitude = abs(spectrum)
    ratio = amplitude / (np.quantile(amplitude, .25, axis=0) + 1e-9)
    confidence = ratio**2 / (ratio**2 + 10)

    # Estimate wing frequency from six harmonics, rejecting brief pitch jumps.
    candidates = np.arange(low, 461, 2)
    score = sum(np.log1p(amplitude[:, np.round(candidates * k * FRAME / RATE).astype(int)] * 30)
                / k**.4 for k in range(1, 7))
    pitch = candidates[smooth(score, 4).argmax(axis=1)]
    pitch = np.median(np.lib.stride_tricks.sliding_window_view(np.pad(pitch, 5, mode="edge"), 11), axis=1)[:, None]
    harmonic = np.maximum(1, np.round(FREQ / pitch))
    distance = abs(FREQ - harmonic * pitch) / (20 + 6 * harmonic)
    band = (1 + (250 / (FREQ + .001))**12)**-.5 * (1 + (FREQ / 4200)**12)**-.5
    mask = band * np.exp(-.65 * distance**2) * (.10 + .90 * confidence)

    def render(weights):
        result = np.zeros(len(samples) + 2 * FRAME)
        for i, frame in enumerate(np.fft.irfft(spectrum * smooth(weights, 2))):
            result[i*HOP:i*HOP+FRAME] += frame * WINDOW
        return result[FRAME:-FRAME] / 3  # Sum of overlapping squared Hann windows.

    return render(mask), render(mask * (harmonic == 1))


def enhanced(base, fundamental):
    analytic = np.fft.fft(fundamental)
    analytic[len(analytic)//2:] = 0
    analytic = np.fft.ifft(analytic) * 2
    phase = np.angle(analytic)
    extra = abs(analytic) * sum(gain * np.cos(k * phase) for k, gain in
                                [(3, .25), (4, .17), (5, .12), (7, .07)])
    signal = base + extra * (.23 * np.mean(base**2)**.5 / np.mean(extra**2)**.5)
    length = round(.38 * RATE)
    t = np.linspace(0, np.pi / 2, length)
    loop = np.r_[signal[length:-length], signal[-length:] * np.cos(t) + signal[:length] * np.sin(t)]
    stats = subprocess.run(["ffmpeg", "-hide_banner", "-f", "f32le", "-ar", str(RATE), "-ac", "1",
                            "-i", "-", "-af", "ebur128", "-f", "null", "-"],
                           input=loop.astype("<f4").tobytes(), stderr=subprocess.PIPE, check=True)
    loudness = float(re.findall(rb"I:\s+(-?[\d.]+) LUFS", stats.stderr)[-1])
    loop *= 10**((-25 - loudness) / 20)
    if max(abs(loop)) >= 1:
        raise ValueError("Loop would clip")
    return np.rint(loop * 32767).astype("<i2").tobytes()


def build(group, number, low, regions):
    base, fundamental = isolate(ROOT / "source-assets/audio" / f"{number}_4287394-lq.mp3", low)
    for i, (start, end) in enumerate(regions, 1):
        region = slice(round(start * RATE), round(end * RATE))
        pcm = enhanced(base[region], fundamental[region])
        with wave.open(str(ROOT / "assets/audio" / f"{group}{i}-Enhanced.wav"), "wb") as out:
            out.setparams((1, 2, RATE, 0, "NONE", ""))
            out.writeframes(pcm)


if __name__ == "__main__":
    build("A", 662969, 275, [(8.1, 11.95), (25.1, 28.5), (28.9, 32.6)])
    build("B", 662970, 340, [(.25, 3.85), (6.12, 9.55), (10.03, 14.6)])
