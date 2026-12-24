"""Check scalar and vector public math under controlled floating-point modes."""

import ctypes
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


OUTSIDE = dict(
    log=2048.0,
    log10=2048.0,
    log2=2048.0,
    log1p=2048.0,
    exp=33.0,
    expm1=33.0,
    arcsin=0.999,
    arcsinh=2.0,
    arctan=2048.0,
    sinh=2.0,
    sin=4096.0,
    cos=4096.0,
    tan=4096.0,
)


def fixtures():
    for op, value in OUTSIDE.items():
        for n in (32, 65, 129, 2049):
            if n > 129 and op not in (
                "log1p",
                "exp",
                "expm1",
                "arcsinh",
                "sinh",
                "arctan",
            ):
                continue
            for location in ("regular", "first", "middle", "last", "zero", "infinity"):
                if location == "infinity" and op in ("sin", "cos", "tan", "arcsin"):
                    continue
                if location == "zero" and op in ("log", "log10", "log2"):
                    continue
                raw = 0.25 + (np.arange(n) % 37) / 128.0
                if location != "regular":
                    where = {
                        "first": 0,
                        "middle": n // 2,
                        "last": n - 1,
                        "zero": n - 1,
                        "infinity": n - 1,
                    }[location]
                    raw[where] = (
                        0.0
                        if location == "zero"
                        else np.inf if location == "infinity" else value
                    )
                for flush in (0, 1):
                    yield f"{op}-{n}-{location}-{flush}", op, raw, flush


def collect(mode):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    trace = mode != "release"
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    assert trace == hasattr(_core, "_trace_start")
    records = []
    helper = Path(__file__).with_name(
        "control.dll" if os.name == "nt" else "control.so"
    )
    lib = ctypes.CDLL(str(helper))
    prior = lib.current_flush()
    for name, op, raw, flush in fixtures():
        expected = getattr(np, op)(raw)
        a = nv.asarray(raw)
        func = getattr(nv, op)
        for vector in (False, True):
            row = dict(case=name, vector=vector, flush=flush)
            with nv.vector_math(vector), warnings.catch_warnings():
                warnings.simplefilter("error")
                assert nv.get_vector_math() is vector
                if trace:
                    _core._audit_reset()
                gc.disable()
                try:
                    assert lib.enter_mode(flush) == flush
                    try:
                        if trace:
                            _core._trace_start()
                        try:
                            y = func(a)
                        finally:
                            if trace:
                                row["markers"] = _core._trace_end()
                                _, row["work"] = _core._audit_counts()
                        assert lib.current_flush() == flush
                    finally:
                        assert lib.leave_mode() == 0
                finally:
                    gc.enable()
            assert lib.current_flush() == prior and a.tobytes() == raw.tobytes()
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
        driver=digest(Path(__file__)),
        helper=digest(helper),
        binary=digest(binary),
        mode=mode,
        records=records,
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
        with gzip.open(here / f"env-{mode}.json.gz", "wt") as out:
            json.dump(data, out, separators=(",", ":"))
        print(mode, len(data["records"]), flush=True)
