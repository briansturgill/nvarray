"""Trace repeated and nonrepeating inputs with both public vector math settings."""

import gc
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
import warnings

import numpy as np


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def fixtures():
    for n in (511, 512, 513, 1027, 2048):
        for label, lp, rp in (
            ("equal", 5, 5),
            ("different", 3, 7),
            ("multiple", 6, 3),
            ("long", 61, 59),
            ("irregular", 3, 65),
            ("left", 65, 3),
            ("not-left", 3, 5),
            ("not-right", 3, 5),
            ("small", 3, 7),
            ("large", 3, 7),
            ("zero", 4, 5),
            ("tiny", 4, 5),
        ):
            x = np.resize(1.0 + np.arange(lp) / 128.0, n)
            y = np.resize(1.0 - np.arange(rp) / 64.0, n)
            if label == "not-left":
                x[n // 2] = 1.5
            elif label == "not-right":
                y[n // 2] = 1.5
            elif label == "small":
                x[2::lp] = 2.0**-9
            elif label == "large":
                y[2::rp] = 9.0
            elif label == "zero":
                y[2::rp] = 0.0
            elif label == "tiny":
                y[2::rp] = 2.0**-272
            for reuse in (False, True):
                yield f"power-{n}-{label}-{int(reuse)}", "power", (x, y), 1, reuse
    for op in ("sin", "tan", "exp", "log", "log1p", "arctan"):
        for n in (16, 31, 64, 511, 512, 513, 2049):
            for step in (1, -1):
                raw = np.resize(np.array([0.25, 0.375, 0.125, 0.5, 0.75]), n)
                if n == 513:
                    raw[n // 2] = 0.625
                for reuse in (False, True):
                    yield f"{op}-{n}-{step}-{int(reuse)}", op, (raw,), step, reuse
    for n in (127, 128, 129, 257, 1024):
        for step in (-2, 2):
            for mix in ("clean", "combined", "nonfinite"):
                x = np.arange(2 * n, dtype=float) + 1
                if mix != "clean":
                    x[::step][0] = 0.5
                    x[::step][1] = np.inf if mix == "nonfinite" else 3.5
                yield f"sqrt-{n}-{step}-{mix}", "sqrt", (x,), step, True


def collect(mode):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    trace = mode != "release"
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    assert trace == hasattr(_core, "_trace_start")
    records = []
    for name, op, values, step, reuse in fixtures():
        expected = getattr(np, op)(*(v[::step] for v in values))
        args = tuple(nv.array(v)[::step] for v in values)
        func = getattr(nv, op)
        for vector in (False, True):
            kw = {"out": nv.empty(expected.shape)} if reuse else {}
            row = dict(case=name, vector=vector)
            with nv.vector_math(vector), warnings.catch_warnings():
                warnings.simplefilter("error")
                assert nv.get_vector_math() is vector
                if trace:
                    _core._audit_reset()
                gc.disable()
                try:
                    if trace:
                        _core._trace_start()
                    try:
                        y = func(*args, **kw)
                    finally:
                        if trace:
                            row["markers"] = _core._trace_end()
                            _, row["work"] = _core._audit_counts()
                finally:
                    gc.enable()
            assert not reuse or y is kw["out"]
            assert all(
                a.tobytes() == v[::step].tobytes()
                for a, v in zip(args, values, strict=True)
            )
            got = np.asarray(y)
            assert got.dtype == expected.dtype and got.shape == expected.shape
            if not vector:
                scalar = got.copy()
            try:
                np.testing.assert_array_max_ulp(
                    got, scalar if vector else expected, maxulp=4
                )
                np.testing.assert_array_equal(np.signbit(got), np.signbit(expected))
            except AssertionError:
                print(name, vector, flush=True)
                raise
            row["values"] = got.tobytes().hex()
            records.append(row)
    return dict(
        driver=digest(Path(__file__)), binary=digest(binary), mode=mode, records=records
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
        with gzip.open(here / f"math-{mode}.json.gz", "wt") as out:
            json.dump(data, out, separators=(",", ":"))
        print(mode, len(data["records"]), flush=True)
