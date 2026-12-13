"""Repair runs of outliers in a sampled height profile."""

import argparse
from importlib import import_module
from pathlib import Path

import numpy as np
from scipy.ndimage import gaussian_filter1d


def demo_surface(size=65_536, spacing=128):
    """Generate a height profile with seeded noise and short spikes."""
    rng = np.random.default_rng(20261212)
    position = np.arange(size, dtype=float)
    surface = (
        0.8 * np.sin(0.014 * position)
        + 0.25 * np.cos(0.041 * position)
        + rng.normal(0.0, 0.018, size)
    )
    if spacing is not None:
        starts = np.arange(8, size - 16, spacing)
        starts += rng.integers(0, spacing // 3, len(starts))
        signs = rng.choice((-1, 1), len(starts))
        amplitudes = signs * rng.uniform(0.85, 1.65, len(starts))
        lengths = rng.integers(1, 9, len(starts))
        for start, length, amplitude in zip(starts, lengths, amplitudes):
            surface[start : start + length] += amplitude
    return surface


def repair_surface(data, xp):
    """Interpolate interior defect runs in a one-dimensional height profile."""
    data = np.asarray(data, dtype=float)
    if data.ndim != 1 or not np.isfinite(data).all():
        raise ValueError("expected a one-dimensional array of finite heights")
    if len(data) < 3:
        return data
    if not data.flags.writeable:
        data = data.copy()

    reference = gaussian_filter1d(data, sigma=2)
    height = xp.asarray(data)
    smooth = xp.asarray(reference)
    deviation = height - smooth
    defective = deviation * deviation > 0.3**2

    i = 1
    while i < len(height) - 1:
        if not defective[i]:
            i += 1
            continue

        left = i - 1
        while i < len(height) and defective[i]:
            i += 1
        if i == len(height) or defective[left]:
            continue

        right = i
        slope = (height[right] - height[left]) / (right - left)
        for j in range(left + 1, right):
            height[j] = height[left] + slope * (j - left)

    return np.asarray(height)


def repair_file(source, output, xp):
    """Repair a text file or demo profile and save the heights as a NumPy array."""
    if source is None:
        data = demo_surface()
    else:
        columns = np.loadtxt(source, ndmin=2)
        if columns.shape[1] != 1:
            raise ValueError("expected one height per line")
        data = columns[:, 0]
    repaired = repair_surface(data, xp)
    np.save(output, repaired, allow_pickle=False)
    return repaired


def main():
    """Run the surface repair example with the selected backend."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="output .npy file")
    parser.add_argument("--input", type=Path, help="input text file, one height per line")
    parser.add_argument("--backend", choices=("nvarray", "numpy"), default="nvarray")
    args = parser.parse_args()
    repaired = repair_file(args.input, args.output, import_module(args.backend))
    print(f"Saved {len(repaired):,} heights.")


if __name__ == "__main__":
    main()
