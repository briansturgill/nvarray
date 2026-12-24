"""Check NaN predicates, signs and reductions across prefix and tile boundaries."""

import warnings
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
    for n in (7, 63, 64, 65, 96, 127, 128, 129, 256, 257, 513):
        for pos in ("none", "first", "last", "middle"):
            for op in ("isnan", "isfinite", "signbit", "sign"):
                yield "reverse", n, pos, op
    for step in (1, 2, -2):
        for n in (7, 15, 17, 33, 65, 129, 257):
            for op in ("sign", "nansum", "argmax", "argmin"):
                yield "tail", n, step, op
    for rows, cols in (
        (2, 3),
        (7, 9),
        (9, 8),
        (32, 8),
        (33, 9),
        (64, 32),
        (65, 33),
        (128, 16),
    ):
        for step in (1, -1, 2, -2):
            for axis in (0, 1):
                for op in ("nanmin", "nanmax", "nansum"):
                    yield "matrix", rows, cols, step, axis, op
    for rows in (1, 8, 12):
        for cols in (0, 9, 33, 128):
            for op in ("nansum", "nanmin", "nanmax"):
                if cols or op == "nansum":
                    yield "flat", rows, cols, op


def fixture(lib, case):
    family, *args, op = case
    kwargs = {}
    if family == "reverse":
        n, pos = args
        raw = np.full(n, 2.0)
        if pos != "none":
            raw[{"first": -1, "last": 0, "middle": n // 2}[pos]] = np.nan
        x = lib.array(raw)[::-1]
    elif family == "tail":
        n, step = args
        raw = np.full(n * abs(step), -2.0)
        raw[::step][-1] = np.nan
        x = lib.array(raw)[::step]
    elif family == "matrix":
        rows, cols, step, axis = args
        raw = (
            np.arange(rows * cols * abs(step), dtype=float).reshape(rows, -1) % 11 + 1.0
        )
        view = raw[:, ::step]
        view[0, :] = np.nan
        view[:, 0] = np.nan
        view[1:, 1] = 0.0
        view[1, 1:] = 0.0
        view[-1, -1] = -4.0
        x = lib.array(raw)[:, ::step]
        kwargs["axis"] = axis
    else:
        rows, cols = args
        raw = np.full((rows, cols), np.nan)
        x = lib.array(raw)[::-1, ::-1]
        if not cols:
            kwargs["axis"] = 1
    before = signature(x)

    def run():
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = getattr(lib, op)(x, **kwargs)
        assert signature(x) == before
        return [
            signature(result),
            before,
            [[e.category.__name__, str(e.message)] for e in caught],
        ]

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
