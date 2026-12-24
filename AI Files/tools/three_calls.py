"""Verify mixed three-column outputs, odd range tails and integer column broadcasts."""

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
    for rows in (31, 32, 33, 257):
        for rev in (False, True):
            for stride in (1, 2, -2):
                for layout in ("row", "matrix", "column", "step"):
                    for op in (
                        "add",
                        "subtract",
                        "multiply",
                        "divide",
                        "greater_equal",
                    ):
                        yield "mixed", rows, rev, stride, layout, op
    for rows in (9, 33, 257):
        for index in (-1, 0, 1):
            for out in (False, True):
                yield "range", rows, index, out
    for rows in (3, 33):
        for width in (3, 17, 65):
            for side in ("left", "right"):
                for rank in (2, 3):
                    for op in ("left_shift", "right_shift"):
                        yield "shift", rows, width, side, rank, op


def fixture(lib, case):
    family = case[0]
    if family == "mixed":
        _, rows, rev, stride, layout, op = case
        raw = (np.arange(rows * 3, dtype=float).reshape(rows, 3) % 29 - 9.5) / 2
        a = lib.array(raw)
        if rev:
            a = a[::-1, ::-1]
        b = lib.array(np.array([2, 4, 8], dtype=np.int64))
        if layout == "matrix":
            b = b.reshape((1, 3))
        elif layout == "column":
            b = lib.array(np.full((rows, 1), 4, dtype=np.int64))
        elif layout == "step":
            b = lib.array(np.array([2, 1, 4, 1, 8, 1], dtype=np.int64))[::2]
        backing = lib.array(
            np.full((rows, 3 * abs(stride)), True if op == "greater_equal" else -91.5)
        )
        target = backing[:, ::stride]

        def run():
            value = getattr(lib, op)(a, b, out=target)
            return [
                value is target,
                signature(value),
                signature(backing),
                signature(a),
                signature(b),
            ]

    elif family == "range":
        _, rows, index, out = case
        raw = np.arange(rows * 3, dtype=float).reshape(rows, 3) + 1.0
        if index:
            raw.flat[index] = np.finfo(float).max
        a = lib.array(raw)
        target = lib.array(np.full(rows, -1.0)) if out else None

        def run():
            value = lib.ptp(a, axis=1, out=target)
            return [value is target, signature(value), signature(a)]

    else:
        _, rows, width, side, rank, op = case
        shape = (rows, width) if rank == 2 else (2, rows, width)
        a = lib.array(np.arange(np.prod(shape), dtype=np.int64).reshape(shape) % 5)
        b = lib.array(np.arange(rows, dtype=np.int64).reshape(rows, 1) % 3)
        if side == "left":
            a, b = b, a

        def run():
            return [signature(getattr(lib, op)(a, b)), signature(a), signature(b)]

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
