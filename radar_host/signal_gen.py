"""
Synthetic IQ frame generator.
Produces 256-sample complex windows matching the RDR1 protocol's
20 MHz sample model: TX reference at sample 0, optional echo at delay.
"""

import numpy as np
from dataclasses import dataclass, field

SAMPLE_RATE = 20e6   # 20 MHz fixed
NUM_SAMPLES = 256

_RNG = np.random.default_rng()
_HANNING_WIN = np.hanning(NUM_SAMPLES)
_FFT_FREQS_MHZ = (np.fft.fftshift(np.fft.fftfreq(NUM_SAMPLES, d=1.0 / SAMPLE_RATE)) / 1e6).tolist()


@dataclass
class SignalParams:
    echo_delay:    int   = 40      # samples
    echo_amp:      float = 0.42    # normalised complex amplitude
    noise_std:     float = 0.10    # Gaussian noise sigma
    pulse_width:   int   = 4       # samples (IQ domain)
    pri:           int   = 128     # samples
    threshold:     float = 0.12    # normalised amplitude threshold
    min_snr_db:    float = 2.0     # dB
    enable_echo:   bool  = True
    add_clutter:   bool  = False


def generate_frame(p: SignalParams) -> np.ndarray:
    """Return complex128 array of NUM_SAMPLES."""
    noise = (_RNG.standard_normal(NUM_SAMPLES) +
             1j * _RNG.standard_normal(NUM_SAMPLES)) * p.noise_std

    sig = noise

    # TX reference pulse at sample 0
    pw = max(1, min(p.pulse_width, NUM_SAMPLES // 2))
    sig[:pw] += complex(1.0, 0.0)

    # Echo pulse
    if p.enable_echo:
        end_idx = min(NUM_SAMPLES, p.echo_delay + pw)
        start_idx = max(0, p.echo_delay)
        if start_idx < end_idx:
            sig[start_idx:end_idx] += complex(p.echo_amp, p.echo_amp * 0.1)

    # Optional clutter: low-amplitude spread near sample 80
    if p.add_clutter:
        clutter_centre = 80
        lo = max(0, clutter_centre - 6)
        hi = min(NUM_SAMPLES, clutter_centre + 6)
        if lo < hi:
            count = hi - lo
            sig[lo:hi] += 0.15 * _RNG.random(count) + 1j * 0.10 * _RNG.random(count)

    return sig


def compute_fft(sig: np.ndarray) -> tuple[list[float], list[float]]:
    """Return (freqs_mhz, power_db) for the RF spectrum panel."""
    n = len(sig)
    win = _HANNING_WIN if n == NUM_SAMPLES else np.hanning(n)
    S = np.fft.fftshift(np.fft.fft(sig * win))
    pwr = 20.0 * np.log10(np.abs(S) / n + 1e-12)
    freqs = _FFT_FREQS_MHZ if n == NUM_SAMPLES else (
        np.fft.fftshift(np.fft.fftfreq(n, d=1.0 / SAMPLE_RATE)) / 1e6
    ).tolist()
    return freqs, np.round(pwr, 2).tolist()


def compute_magnitude_sq(sig: np.ndarray) -> np.ndarray:
    return (np.abs(sig) ** 2)


def range_from_sample(sample_idx: int) -> float:
    """Monostatic range in metres for a given echo sample index."""
    delay_s = sample_idx / SAMPLE_RATE
    return 299_792_458 * delay_s / 2


def snr_db(sig: np.ndarray, p: SignalParams) -> float:
    """Rough SNR estimate from the signal array."""
    mag2 = compute_magnitude_sq(sig)
    pw   = max(1, p.pulse_width)
    # signal power: max region
    echo_region = mag2[p.echo_delay: p.echo_delay + pw] if p.enable_echo else np.array([0.0])
    noise_region = mag2[p.pulse_width * 2: p.pulse_width * 2 + 32]
    s_pwr = float(np.mean(echo_region)) if len(echo_region) else 0.0
    n_pwr = float(np.mean(noise_region)) if len(noise_region) else 1e-12
    if n_pwr < 1e-12:
        n_pwr = 1e-12
    return 10 * np.log10(s_pwr / n_pwr + 1e-12)
