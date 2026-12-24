"""Probe search screening, interpolation, reduction copies and output normalization."""

from hashlib import sha256
from itertools import product
import gc
import gzip
import json
import os
from pathlib import Path
import subprocess
import sys
import warnings

import numpy as np


class Mode(str):
    """An ordinary string subclass uses the general mode handling."""


def binary_search(a, v, right):
    # Deliberately disordered probes test that the batch guard declines.
    # Check the implementation's original scalar algorithm in those cases.
    low, high = 0, len(a)
    while low < high:
        i = (low + high) // 2
        if a[i] < v or (right and a[i] == v):
            low = i + 1
        else:
            high = i
    return low


def cases(nv):
    for tag, n, side in product(
        ("int", "tail", "batch", "float", "head", "end", "down", "query"),
        (64, 71),
        ("left", "right"),
    ):
        dtype = int if tag in ("int", "tail", "batch") else float
        raw = np.arange(66, dtype=dtype)
        queries = np.arange(n, dtype=dtype)[::-1].copy()
        if tag == "batch":
            raw[6] = -1
        elif tag in ("tail", "down"):
            raw[-1] = -1
        elif tag == "head":
            raw[0] = -np.inf
        elif tag == "end":
            raw[-1] = np.inf
        elif tag == "query":
            queries[6] = -np.inf
        a = nv.asarray(raw.repeat(2))[::2]
        v = nv.asarray(queries)
        if tag in ("batch", "tail", "down"):
            expected = np.array(
                [binary_search(raw, x, side == "right") for x in queries]
            )
        else:
            expected = np.searchsorted(raw, queries, side=side)
        yield (
            f"search-{tag}-{n}-{side}",
            nv.searchsorted,
            (a, v),
            dict(side=side),
            expected,
        )

    for op, kind, step, n in product(
        ("amin", "amax"), (int, bool, float), (-1, 2), (0, 7, 129)
    ):
        raw = (np.arange(2 * n).reshape(2, 1, n) % 5).astype(kind)
        data = nv.asarray(raw)[:, :, ::step]
        expected = getattr(np, op)(raw[:, :, ::step], axis=1)
        yield (
            f"identity-{op}-{kind.__name__}-{step}-{n}",
            getattr(nv, op),
            (data,),
            dict(axis=1),
            expected,
        )

    for mode, tag in product(
        ("wrap", "clip", "raise"), ("gather", "plain", "bool", "error", "bounds")
    ):
        raw = np.arange(14).reshape(2, 7)
        idx = (
            np.array([False, True, True])
            if tag == "bool"
            else np.array([-2, 8 if tag == "error" else 2, 0])
        )
        axis = 0 if tag in ("plain", "bounds") else 1
        if axis == 0:
            idx = np.array([1, 4 if tag == "bounds" else 0, 1])
        expected = (
            IndexError
            if tag in ("error", "bounds") and mode == "raise"
            else np.take(raw, idx, mode=mode, axis=axis)
        )
        yield (
            f"mode-{tag}-{mode}",
            nv.take,
            (nv.asarray(raw), nv.asarray(idx)),
            dict(axis=axis, mode=Mode(mode)),
            expected,
        )
    for i in (-5, 4):
        yield (
            f"badbool-{i}",
            nv.take,
            (nv.asarray([True, False, True, False]), nv.asarray([i])),
            {},
            IndexError,
        )

    for tag in (
        "uniform",
        "duplicate",
        "infinite",
        "flat",
        "nonfinite",
        "broken",
        "near",
        "startnan",
    ):
        points = np.arange(65, dtype=float)
        values = points + 1
        t = np.resize(np.array([64.0, 32.0, 8.5, 44.5, 0.0, 48.0]), 72)
        if tag == "duplicate":
            points[1] = 0
        if tag == "infinite":
            points[-1] = np.inf
        if tag == "nonfinite":
            values[::2] = np.inf
            values[1::2] = -np.inf
        if tag == "flat":
            values[:] = np.inf
        if tag == "broken":
            points[1] = -1
        if tag == "near":
            points -= 32
            t = np.resize(
                np.array([32.0, np.nextafter(1.0, 0.0), -7.5, np.nextafter(0.0, -1.0)]),
                72,
            )
        if tag == "startnan":
            points[0] = np.nan
            t[::3] = -10
        with np.errstate(all="ignore"):
            expected = np.interp(t, points, values)
        if tag == "startnan":
            # NaN knots violate the increasing-table precondition. Check
            # the negative interval fallback against its explicit boundary,
            # keeping NumPy's different result in the observation.
            expected = np.where(t < 1, values[0], t + 1)
        yield (
            f"interp-{tag}",
            nv.interp,
            tuple(nv.asarray(v) for v in (t, points, values)),
            {},
            expected,
        )

    for op, n, out in product(
        ("maximum", "minimum", "fmax", "fmin"),
        (64, 65, 67),
        ("none", "tuple", "bad", "valid"),
    ):
        raw = np.arange(n * 3, dtype=float)
        raw[6] = np.nan
        raw[-1] = np.nan
        base = nv.asarray(raw)
        a, b = base[::3], base[2::3]
        dst = {
            "none": None,
            "tuple": (None,),
            "bad": nv.empty(n + 1),
            "valid": nv.empty(n),
        }[out]
        expected = ValueError if out == "bad" else getattr(np, op)(raw[::3], raw[2::3])
        yield f"pairs-{op}-{n}-{out}", getattr(nv, op), (a, b), dict(out=dst), expected


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def collect(mode):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    traced = mode != "release"
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    assert traced == hasattr(_core, "_trace_start")
    rows = []
    for case, fn, args, kwargs, expected in cases(nv):
        row = {"case": case}
        if case == "interp-startnan":
            row["numpy"] = np.interp(*(np.asarray(a) for a in args)).tobytes().hex()
        saved = [(a, a.tobytes()) for a in args]
        if case.startswith("pairs-") and case.endswith("-bad"):
            kwargs["out"][:] = 44.0
            saved.append((kwargs["out"], kwargs["out"].tobytes()))
        with warnings.catch_warnings(record=True) as alerts:
            warnings.simplefilter("always")
            gc.disable()
            try:
                if traced:
                    _core._audit_reset()
                    _core._trace_start()
                try:
                    actual = fn(*args, **kwargs)
                except (IndexError, ValueError) as exc:
                    actual = type(exc)
                    row["error"] = type(exc).__name__
                    row["message"] = str(exc)
                finally:
                    if traced:
                        row["markers"] = _core._trace_end()
                        _, row["work"] = _core._audit_counts()
            finally:
                gc.enable()
        assert all(a.tobytes() == blob for a, blob in saved), case
        assert not alerts, (case, alerts)
        if isinstance(expected, type):
            assert actual is expected, (case, actual)
        else:
            if case.endswith("-valid"):
                assert actual is kwargs["out"]
            data = np.asarray(actual)
            np.testing.assert_array_equal(data, expected, strict=True, err_msg=case)
            row.update(
                shape=list(data.shape),
                dtype=data.dtype.name,
                output=data.tobytes().hex(),
            )
        rows.append(row)
    return dict(
        mode=mode, binary=digest(binary), driver=digest(Path(__file__)), records=rows
    )


if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    if len(sys.argv) == 2:
        root = Path(sys.argv[1]).resolve()
        for mode in ("release", "native", "common"):
            folder = root if mode == "release" else root / mode
            subprocess.run(
                [sys.executable, "-BP", __file__, "--collect", mode],
                check=True,
                cwd=folder,
                env=dict(
                    os.environ,
                    PYTHONPATH=str(folder),
                    OPENBLAS_NUM_THREADS="1",
                    OMP_NUM_THREADS="1",
                ),
            )
    else:
        mode = sys.argv[2]
        data = collect(mode)
        with gzip.open(here / f"routes-{mode}.json.gz", "wt") as out:
            json.dump(data, out, separators=(",", ":"))
        print(mode, len(data["records"]), flush=True)
