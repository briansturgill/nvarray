"""Check column serialization, floating assignment, integer selection and zero strides."""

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
    for rows, cols in ((1, 7), (16, 8), (17, 8), (17, 3), (17, 9), (65, 33)):
        for dtype in ("float", "int", "bool"):
            for order in ("C", "A", "F"):
                for rev in (False, True):
                    yield "bytes", rows, cols, dtype, order, rev
    for rows in (1, 3, 17):
        for cols in (1, 8, 19):
            for stride in (1, 2, -2):
                for target in ("bool", "int"):
                    for layout in ("matrix", "row", "scalar"):
                        yield "assign", rows, cols, stride, target, layout
    for n in (3, 16, 33):
        for sign in (-1, 1):
            for extra in (-1, 0, 1, 2):
                for swap in (False, True):
                    yield "mask", n, sign, extra, swap
    for shape in ((3, 7), (2, 3, 8), (2, 3, 7, 9)):
        for op in ("negative", "isfinite", "sqrt", "square", "ravel"):
            yield "zero", list(shape), op


def fixture(lib, case):
    if case[0] == "bytes":
        _, rows, cols, dtype, order, rev = case
        src = (np.arange(rows * cols).reshape(rows, cols) % 41 - 8).astype(
            {"float": float, "int": np.int64, "bool": bool}[dtype]
        )
        a = lib.array(src)
        if rev:
            a = a[::-1, ::-1]

        def run():
            data = a.tobytes(order=order)
            return [len(data), sha256(data).hexdigest(), signature(a)]

    elif case[0] == "assign":
        _, rows, cols, stride, target, layout = case
        owner = lib.array(
            np.ones(
                (rows, cols * abs(stride)), dtype=bool if target == "bool" else np.int64
            )
        )
        a = owner[:, ::stride]
        raw = (np.arange(rows * cols, dtype=float).reshape(rows, cols) % 17 - 8) * 0.75
        raw.flat[0] = 0.0
        if layout == "row":
            raw = raw[0]
        if layout == "scalar":
            raw = raw[0, :1]
        b = lib.array(raw)

        def run():
            a[...] = b
            return [signature(a), signature(owner), signature(b)]

    elif case[0] == "mask":
        _, n, sign, extra, swap = case
        mask = lib.array(np.arange(n) % 2 == 0)
        a = lib.array(np.arange(n * 17, dtype=float).reshape(17, n) + 0.25)
        b = lib.array(np.array([sign * (2**53 + extra)], dtype=np.int64))
        if swap:
            a, b = b, a

        def run():
            value = lib.where(mask, a, b)
            return [signature(value), signature(a), signature(b), signature(mask)]

    else:
        _, shape, op = case
        a = lib.broadcast_to(lib.array([4.0]), tuple(shape))

        def run():
            value = a.ravel() if op == "ravel" else getattr(lib, op)(a)
            return [signature(value), signature(a)]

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
