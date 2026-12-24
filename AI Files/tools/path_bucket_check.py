"""Validate the exact stable-sort permutation, flag state and bucket work."""

from hashlib import sha256
from itertools import product
from pathlib import Path

import numpy as np

SOURCE = "nvarray/_kernels/sorting.cpp"
DIGEST = "ca99c1b757f8dc42a8134645cfa5a500a49048bfb57e61e42904a36ad7382284"
SITES = (553, 557, 563, 568, 570, 575, 589, 665)


def oracle(n, reverse, descending, fn):
    rank = (np.arange(n) * 43 + 17) % n
    base = rank + 1.0
    high, low = np.finfo(float).max, np.finfo(float).tiny
    close = 1.0 + (rank % 128) * np.spacing(1.0)
    matrix = np.column_stack((
        base,
        np.full(n, 2.0),
        np.where(base == 1, np.inf, base),
        np.where(base % 2 == 1, high, -high),
        np.where(base % 2 == 1, low, low * 2),
        np.where(base == 2, -0.0, base),
        close,
    ))
    if reverse:
        matrix = matrix[::-1, ::-1]
        close = close[::-1]
    expected = getattr(np, fn)(matrix, axis=0, descending=descending, stable=True)

    # Adjacent values in the final source column occupy separate bins.
    # The provisional key in each bin retains only the input row number.
    # A boundary inversion must reject a partial ordering of these keys.
    inversions = 0
    if fn == "argsort" and n in (128, 256):
        ids = np.argsort(close, descending=descending, stable=True).reshape(128, -1)
        inversions = int(np.count_nonzero(ids[:-1, -1] > ids[1:, 0]))
    return sha256(expected.tobytes()).hexdigest(), inversions


def check(data, binary, host, mode, points=None):
    """Reject mismatched builds, missing cases, sticky flag loss or wrong work."""
    traced = mode != "release"
    if not __debug__:
        raise RuntimeError("validation requires Python assertions")
    assert data["binary"] == binary and data["traced"] is traced
    assert data["common"] is (mode == "common")
    script = Path(__file__).with_name("path_bucket_edges.py")
    assert data["script"] == sha256(script.read_bytes()).hexdigest()
    assert (
        sha256((script.parents[2] / SOURCE).read_text().encode()).hexdigest() == DIGEST
    )
    seed = 1 if host in ("bill", "fred") else 32 if host == "george2" else 16
    if traced:
        locations = {
            line: [
                str(i)
                for i, p in enumerate(points)
                if p["source"] == SOURCE and p["line"] == line
            ]
            for line in SITES
        }
        assert all(len(pair) == 2 for pair in locations.values())
    cases = product(
        (127, 128, 256, 257),
        (False, True),
        (False, True),
        ("sort", "argsort"),
        (False, True),
    )
    for row, case in zip(data["rows"], cases, strict=True):
        n, reverse, desc, fn, sticky = case
        assert (
            tuple(row[k] for k in ("n", "reverse", "descending", "fn", "sticky"))
            == case
        )
        assert row["seed"] == row["before"] == row["after"] == (seed if sticky else 0)
        fingerprint, inversions = oracle(n, reverse, desc, fn)
        assert row["values"] == fingerprint
        if not traced:
            assert "markers" not in row and "work" not in row
            continue
        counts = {
            553: (6, 2),
            557: (4, 0),
            563: (4, 2),
            568: (2 * n, 0),
            570: (2 * n, 2 * n * int(desc)),
            575: (4, 2),
            589: (256, inversions),
            665: (7, 7),
        }
        if n in (127, 257):
            counts = dict.fromkeys(SITES, (0, 0))
            if n == 127:
                counts[665] = (7, 0)
        for line, wanted in counts.items():
            observed = tuple(row["markers"].get(k, 0) for k in locations[line])
            assert observed == wanted, (host, mode, case, line, wanted, observed)
        assert row["work"] == [0] * 30 + (
            [2, 64 * n, 0, 0] if n == 257 else [1, 56 * n, 0, 0]
        )
    return len(data["rows"])
