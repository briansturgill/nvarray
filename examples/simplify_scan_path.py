"""Simplify a sampled 3D path while bounding the distance to the input samples."""

import argparse
from importlib import import_module
from math import isfinite
from pathlib import Path

import numpy as np


def demo_scan(rows=32, width=1024, *, ripple=False):
    """Generate a serpentine scan of a curved surface."""
    x_line = np.linspace(0.0, 80.0, width)
    x = np.tile(x_line, (rows, 1))
    x[1::2] = x_line[::-1]
    y = np.broadcast_to(np.linspace(0.0, 50.0, rows)[:, None], x.shape)
    z = 2.0 * np.sin(x * 0.07) * np.cos(y * 0.10)
    if ripple:
        z += 0.04 * np.sin(x * 1.15 + y * 0.65)
    return np.stack((x, y, z), axis=-1).reshape(-1, 3)


def retained_vertices(points, tolerance, xp):
    """Mark vertices to retain using Ramer–Douglas–Peucker simplification."""
    keep = xp.zeros(len(points), dtype=bool)
    if len(points) <= 2:
        keep[:] = True
        return keep

    keep[0] = keep[-1] = True
    threshold = tolerance * tolerance
    pending = [(0, len(points) - 1)]
    while pending:
        first, last = pending.pop()
        if last - first <= 1:
            continue

        origin = points[first]
        chord = points[last] - origin
        offsets = points[first + 1 : last] - origin
        chord_squared = chord @ chord
        if chord_squared > 0:
            fraction = (offsets @ chord) / chord_squared
            xp.clip(fraction, 0.0, 1.0, out=fraction)
            offsets -= fraction[:, None] * chord
        error = xp.sum(offsets * offsets, axis=1)
        farthest = int(xp.argmax(error))
        if error[farthest] > threshold:
            split = first + 1 + farthest
            keep[split] = True
            pending.append((split, last))
            pending.append((first, split))
    return keep


def simplify_path(points, tolerance, xp):
    """Keep a subsequence whose straight segments approximate the sampled path."""
    if not isfinite(tolerance) or tolerance < 0:
        raise ValueError("tolerance must be finite and nonnegative")
    points = xp.asarray(points, dtype=float)
    if points.ndim != 2 or points.shape[1] != 3 or not xp.isfinite(points).all():
        raise ValueError("expected an N × 3 array of finite coordinates")
    return points[retained_vertices(points, tolerance, xp)]


def simplify_file(source, output, tolerance, xp):
    """Simplify a NumPy file or demo scan and save the retained vertices."""
    if source is None:
        points = demo_scan()
    else:
        points = np.load(source, mmap_mode="r", allow_pickle=False)
    simplified = np.asarray(simplify_path(points, tolerance, xp))
    np.save(output, simplified, allow_pickle=False)
    return simplified


def main():
    """Run the scan-path example with the selected backend."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="output .npy file")
    parser.add_argument("--input", type=Path, help="input N × 3 .npy file")
    parser.add_argument("--tolerance", type=float, default=0.03)
    parser.add_argument("--backend", choices=("nvarray", "numpy"), default="nvarray")
    args = parser.parse_args()
    simplified = simplify_file(args.input, args.output, args.tolerance, import_module(args.backend))
    print(f"Kept {len(simplified):,} vertices.")


if __name__ == "__main__":
    main()
