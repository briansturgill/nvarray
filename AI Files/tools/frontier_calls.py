"""Isolate public calls for packed masks, floating clip and in-place division."""

import ctypes
import gc
import gzip
from hashlib import sha256
import json
import operator
import os
from pathlib import Path
import subprocess
import sys
import warnings

import numpy as np


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def compile_control():
    from setuptools._distutils.ccompiler import new_compiler
    from setuptools._distutils.sysconfig import customize_compiler

    compiler = new_compiler()
    customize_compiler(compiler)
    objects = compiler.compile(["frontier_control.c"])
    compiler.link_shared_object(
        objects, "control.dll" if os.name == "nt" else "control.so"
    )


def masks():
    for n in (31, 32, 33, 95, 96, 127, 128, 129, 4095, 4096, 4097, 4112, 4145, 8192):
        for step in (1, -1):
            for pattern in ("none", "full", "mixed", "last"):
                yield 1, n, step, pattern
    for rows, width in ((2, 15), (2, 16), (2, 17), (128, 17), (129, 17), (257, 16)):
        for step in (2, -2):
            for pattern in ("none", "full", "mixed", "last"):
                yield rows, width, step, pattern


def mask_input(rows, width, pattern):
    size = rows * width
    raw = np.zeros(size + 1, dtype=np.uint8)[1:]
    if pattern == "full":
        raw.fill(128)
    elif pattern == "last":
        raw[-1] = 255
    elif pattern == "mixed":
        raw[::7] = 128
        raw[1::17] = 1
        raw[-1] = 255
    return raw.view(bool) if rows == 1 else raw.view(bool).reshape(rows, width)


def clips():
    for n in (1, 7, 15, 16, 17, 33, 1025):
        for direction in ("low", "high", "both"):
            for flavor in ("finite", "quiet", "signaling", "nan-bound", "tie"):
                yield n, direction, flavor


def clip_input(n, direction, flavor):
    x = np.resize(np.array([-4.0, -0.0, 0.0, 1.0, -2.0, 2.0, 4.0]), n)
    if flavor in ("quiet", "signaling", "nan-bound"):
        x.view(np.uint64)[-1] = (
            0x7FF0000000001234 if flavor == "signaling" else 0xFFF8000000004321
        )
    low, high = -2.0, 2.0
    if flavor == "nan-bound":
        low = high = float("nan")
    elif flavor == "tie":
        low, high = 0.0, -0.0
    if direction == "low":
        high = None
    if direction == "high":
        low = None
    return x, low, high


def divisions():
    for n in (1, 7, 8, 9, 15, 16, 17, 33, 65, 1025):
        for kind in (
            "scalar",
            "positive-zero",
            "negative-zero",
            "array",
            "first",
            "last",
        ):
            for flush in (
                (False, True) if kind in ("array", "first", "last") else (False,)
            ):
                for error in (
                    (False,) if kind in ("scalar", "array") else (False, True)
                ):
                    yield n, kind, flush, error


def collect(mode, control):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    trace = mode != "release"
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    assert trace == hasattr(_core, "_trace_start")
    lib = ctypes.CDLL(str(control))
    records = []

    def call(name, fn, *args, flush=False, warn=False, error=False):
        row = dict(case=name)
        with warnings.catch_warnings(record=True) as capture:
            warnings.simplefilter("error" if error else "always")
            if trace:
                _core._audit_reset()
            gc.disable()
            try:
                assert lib.enter_mode(flush) == flush
                if trace:
                    _core._trace_start()
                try:
                    result = fn(*args)
                except RuntimeWarning as warning:
                    assert (
                        error and str(warning) == "divide by zero encountered in divide"
                    )
                    result = None
                else:
                    assert not error
                finally:
                    row["invalid"] = lib.invalid_raised()
                    row["flush"] = lib.current_flush()
                    if trace:
                        row["markers"] = _core._trace_end()
                        _, row["work"] = _core._audit_counts()
            finally:
                restored = lib.leave_mode()
                gc.enable()
                assert restored == 0
            assert row["flush"] == flush
            row["warnings"] = [[w.category.__name__, str(w.message)] for w in capture]
            expected = [["RuntimeWarning", "divide by zero encountered in divide"]]
            assert row["warnings"] == (expected if warn and not error else []), (
                name,
                row["warnings"],
            )
        records.append(row)
        return result

    def check(result, expected, *bindings):
        row = records[-1]
        actual = np.asarray(result)
        assert actual.dtype == expected.dtype and actual.shape == expected.shape, row[
            "case"
        ]
        assert actual.tobytes() == expected.tobytes(), row["case"]
        for array, before in bindings:
            assert np.asarray(array).tobytes() == before, row["case"]
        row.update(
            status="passed",
            shape=list(actual.shape),
            dtype=actual.dtype.name,
            digest=sha256(actual.tobytes()).hexdigest(),
        )

    for rows, width, step, pattern in masks():
        for dtype in (bool, int, float):
            name = f"mask-{rows}-{width}-{step}-{pattern}-{dtype.__name__}"
            m = mask_input(rows, width, pattern)
            mask = nv.asarray(m, copy=False)
            raw = np.arange(rows * width * abs(step), dtype=np.int64)
            raw = (raw % 3 != 1) if dtype is bool else raw.astype(dtype)
            if rows != 1:
                raw = raw.reshape(rows, -1)
            base = nv.array(raw)
            key = (
                slice(None, None, step)
                if rows == 1
                else (slice(None), slice(None, None, step))
            )
            a = base[key]
            expected = raw[key][m]
            original = m.tobytes()
            result = call(name, operator.getitem, a, mask)
            check(result, expected, (base, raw.tobytes()), (mask, original))

    for n, direction, flavor in clips():
        x, low, high = clip_input(n, direction, flavor)
        a = nv.array(x)
        # Check positions against NumPy. The library explicitly retains
        # incoming NaN payloads and takes the bound on signed zero ties.
        with np.errstate(invalid="ignore"):
            expected = np.clip(x, low, high)
            if flavor == "tie":
                expected = x.copy()
                if low is not None:
                    expected[expected <= low] = low
                if high is not None:
                    expected[expected >= high] = high
                np.testing.assert_array_equal(expected, np.clip(x, low, high))
            if flavor in ("quiet", "signaling", "nan-bound"):
                assert np.isnan(expected[-1])
                expected.view(np.uint64)[-1] = x.view(np.uint64)[-1]
        result = call(f"clip-{n}-{direction}-{flavor}", nv.clip, a, low, high)
        check(result, expected, (a, x.tobytes()))

    for kind in (int, float):
        for lower in (True, False):
            x = np.arange(-6.0, 6.0).reshape(2, 6)
            a = nv.array(x)[:, ::-1]
            bound = np.array([[1, 2, 3, 2, 1, 4]], dtype=np.int64)
            low, high = (kind(-1), bound) if lower else (-bound, kind(1))
            bounds = [
                nv.array(v) if isinstance(v, np.ndarray) else v for v in (low, high)
            ]
            result = call(f"mixed-{kind.__name__}-{lower}", nv.clip, a, *bounds)
            check(
                result,
                np.clip(x[:, ::-1], low, high),
                (a, x[:, ::-1].tobytes()),
                (bounds[int(lower)], (bound if lower else -bound).tobytes()),
            )

    for n, kind, flush, error in divisions():
        x = np.resize(np.array([-8.0, 4.0, -2.0, 1.0]), n)
        a = nv.array(x)
        saved = ()
        if kind in ("array", "first", "last"):
            y = np.resize(np.array([-2.0, 4.0]), n)
            if kind != "array":
                y[0 if kind == "first" else -1] = -0.0
            rhs = nv.array(y)
            saved = ((rhs, y.tobytes()),)
        else:
            rhs = y = {"scalar": 2.0, "positive-zero": 0.0, "negative-zero": -0.0}[kind]
        with np.errstate(divide="ignore"):
            expected = x if error else x / y
        name = f"divide-{n}-{kind}-{flush}-{error}"
        result = call(
            name,
            operator.itruediv,
            a,
            rhs,
            flush=flush,
            warn=kind not in ("array", "scalar"),
            error=error,
        )
        assert result is (None if error else a), name
        check(a, expected, *saved)
    return dict(
        mode=mode,
        binary=digest(binary),
        driver=digest(Path(__file__)),
        control=digest(control.with_name("frontier_control.c")),
        helper=digest(control),
        records=records,
    )


if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    if len(sys.argv) == 2:
        compile_control()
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
        data = collect(
            mode, here / ("control.dll" if os.name == "nt" else "control.so")
        )
        with gzip.open(here / f"{mode}.json.gz", "wt") as out:
            json.dump(data, out, separators=(",", ":"))
        print(mode, data["binary"], len(data["records"]), flush=True)
