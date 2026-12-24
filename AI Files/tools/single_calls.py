"""Exercise single-element broadcasting, overlapping outputs and empty scalar shifts."""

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
    for n in (31, 32, 33, 128):
        for shape in ("one", "unit", "row", "repeat"):
            for out in ("alias", "reversed", "strided", "plain"):
                for op in ("add", "subtract", "multiply", "divide"):
                    yield "single", n, shape, out, op
    for shape in ("zero", "matrix", "packed"):
        for reverse in (True, False):
            for casting in ("same_kind", "safe"):
                for op in ("left_shift", "right_shift"):
                    yield "shift", shape, reverse, casting, op


def fixture(lib, case):
    if case[0] == "single":
        _, n, shape, out, op = case
        a = lib.array((np.arange(n * 3, dtype=float).reshape(n, 3) % 31 - 4.5) * 0.5)
        if out == "reversed":
            a = a[::-1, ::-1]
        raw = np.array([2, 4, 8], dtype=np.int64)
        if shape in ("one", "unit"):
            raw = raw[:1]
        if shape in ("unit", "repeat"):
            raw = raw.reshape(1, -1)
        b = lib.array(raw)
        if out in ("alias", "reversed"):
            owner = target = a
        elif out == "strided":
            owner = lib.array(np.full((n, 6), -11.25))
            target = owner[:, ::-2]
        else:
            owner = target = lib.array(np.full((n, 3), -11.25))

        def run():
            value = getattr(lib, op)(a, b, out=target)
            return [
                value is target,
                signature(value),
                signature(owner),
                signature(a),
                signature(b),
            ]

    else:
        _, shape, reverse, casting, op = case
        source = np.arange(17 if shape == "packed" else 0, dtype=np.int64) % 5
        if shape == "matrix":
            source = source.reshape((0, 2))
        a = lib.array(source)
        target = lib.array(np.zeros_like(source))

        def run():
            left, right = (2, a) if reverse else (a, 2)
            value = getattr(lib, op)(left, right, out=target, casting=casting)
            return [value is target, signature(value), signature(target), signature(a)]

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
