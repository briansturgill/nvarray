"""Inspect overlapping scalar outputs, packed empty calls and strided bitwise options."""

import gc
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

import numpy as np


def sha(path):
    return sha256(path.read_bytes()).hexdigest()


def signature(value):
    a = np.asarray(value)
    return [list(a.shape), a.dtype.str, sha256(a.tobytes()).hexdigest()]


def cases():
    for op in ("fmax", "fmin", "copysign"):
        for n in (0, 1, 3, 17, 129):
            for reverse in (True, False):
                for mode in ("missing", "overlap", "backward", "reuse"):
                    yield "special", op, n, reverse, mode
    for op in ("maximum", "minimum", "copysign", "arctan2", "hypot"):
        for shape in ("vector", "matrix", "scalar", "row"):
            yield "empty", op, shape
    for op in ("bitwise_or", "bitwise_xor", "bitwise_and"):
        for n in (0, 1, 7, 8, 15, 16, 17, 129):
            for step in (-1, 2, -2):
                for out in ("tuple", "none", "array"):
                    yield "bits", op, n, step, out
    for dtype in ("bool", "int", "float"):
        for scalar in (0, 1.5):
            for n in (0, 3, 64):
                for reverse in (False, True):
                    yield "unsafe", dtype, scalar, n, reverse
    for tag in ("rank", "axis", "subtract", "overflow"):
        yield "error", tag


def fixture(lib, case):
    if case[0] == "special":
        _, op, n, reverse, mode = case
        base = lib.array(np.arange(n + 1, dtype=float) * 0.5 - 4.25)
        a = base[1:] if mode == "backward" else base[:n]
        target = {
            "missing": (None,),
            "overlap": base[1:],
            "backward": base[:n],
            "reuse": a,
        }[mode]
        left, right = (-2.25, a) if reverse else (a, -2.25)

        def run():
            value = getattr(lib, op)(left, right, out=target)
            return [value is target, signature(value), signature(base)]

    elif case[0] == "empty":
        _, op, shape = case
        a = lib.array(np.empty((0, 3) if shape in ("matrix", "row") else (0,)))
        b = (
            lib.array(np.empty(a.shape))
            if shape in ("matrix", "vector")
            else 1.5 if shape == "scalar" else lib.array([1.0, 2.0, 3.0])
        )

        def run():
            value = getattr(lib, op)(a, b)
            return [signature(value), signature(a)]

    elif case[0] == "bits":
        _, op, n, step, out = case
        a = lib.array(np.arange(n * abs(step), dtype=np.int64))[::step]
        target = lib.array(np.full(n, -91, dtype=np.int64))
        destination = {"tuple": (target,), "none": (None,), "array": target}[out]

        def run():
            value = getattr(lib, op)(a, 7, out=destination)
            return [value is target, signature(value), signature(a), signature(target)]

    elif case[0] == "unsafe":
        _, kind, scalar, n, reverse = case
        a = lib.array(
            (np.arange(n) % 7).astype(
                {"bool": bool, "int": np.int64, "float": float}[kind]
            )
        )
        target = lib.array(np.ones(n, dtype=np.int64))
        left, right = (scalar, a) if reverse else (a, scalar)

        def run():
            value = lib.add(left, right, out=target, casting="unsafe")
            return [value is target, signature(value), signature(target), signature(a)]

    else:
        tag = case[1]
        a = lib.array([True, False, True])
        b = lib.array([True, True, False])
        x = lib.array([1.0, float("nan"), 2.0])
        y = lib.array(np.array([1, 2, 3], dtype=np.int64))[::-1]
        t = lib.array(np.ones(3, dtype=np.int64))

        def run():
            if tag == "rank" and lib is np:
                assert len(np.broadcast_shapes([1] * 5)) > 4
                return ["above nvarray rank limit"]
            expected = {
                "rank": ValueError,
                "axis": NotImplementedError if lib is not np else IndexError,
                "subtract": TypeError,
                "overflow": OverflowError,
            }[tag]
            try:
                if tag == "rank":
                    lib.broadcast_shapes([1] * 5)
                elif tag == "axis":
                    lib.unique(x, axis=1)
                elif tag == "subtract":
                    lib.subtract(a, b, out=b)
                else:
                    lib.bitwise_or(y, 2**70, out=t)
            except expected:
                if tag == "rank":
                    return ["above nvarray rank limit"]
                return ["unsupported axis" if tag == "axis" else expected.__name__]
            raise AssertionError(case)

    return run


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    rows = []
    gc.disable()
    try:
        for case in cases():
            perform = fixture(nv, case)
            if traced:
                _core._audit_reset()
                _core._trace_start()
            try:
                result = perform()
            finally:
                if traced:
                    markers = _core._trace_end()
                    _, work = _core._audit_counts()
            assert result == fixture(np, case)(), case
            row = dict(case=case, result=result)
            if traced:
                row.update(markers=markers, work=work)
            rows.append(row)
    finally:
        gc.enable()
    return dict(binary=sha(binary), driver=sha(Path(__file__)), records=rows)


if __name__ == "__main__":
    payload = collect()
    Path(sys.argv[1]).write_bytes(
        gzip.compress(json.dumps(payload, separators=(",", ":")).encode(), mtime=0)
    )
    print(payload["binary"], len(payload["records"]))
