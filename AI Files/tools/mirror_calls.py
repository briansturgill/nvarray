"""Exercise mirrored views, empty reductions, short extrema and gaps in frequency tables."""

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
    for rows, cols in ((15, 17), (16, 16), (17, 16), (17, 17), (17, 31), (33, 33)):
        for step in (2, -2):
            for kind in ("bool", "int", "float"):
                for op in ("less", "greater", "where", "add", "multiply"):
                    yield "mirror", rows, cols, step, kind, op
    for rows, cols in ((0, 0), (0, 17), (17, 0), (17, 17)):
        for axis in (0, 1):
            for keep in (False, True):
                for op in ("all", "any"):
                    yield "empty", rows, cols, axis, keep, op
    for op in ("amin", "amax"):
        for length in (1, 2, 7, 8, 9, 17, 33):
            for step in (1, -1, 2, -2):
                for special in ("finite", "zero", "nan"):
                    yield "extreme", op, length, step, special
    for size in (63, 64, 65, 127, 128, 255, 256, 257, 512, 4096):
        for kind in ("gaps", "float", "nan", "inf"):
            for counts, inverse in ((True, False), (False, True), (False, False)):
                yield "unique", size, kind, counts, inverse
    for rows in (1, 7, 65):
        for columns in (3, 4):
            for keep in (False, True):
                yield "truth", rows, columns, keep


def fixture(lib, case):
    family = case[0]
    if family == "mirror":
        _, rows, cols, step, kind, op = case
        base = np.arange(rows * cols * 2, dtype=np.int64).reshape(rows, cols * 2)
        source = (base * 7 % 19) - 9
        if kind == "bool":
            source = source > 0
        elif kind == "float":
            source = source.astype(float)
        owner = lib.array(source)
        x = owner[:, ::step]
        y = x[::-1]
        mask = lib.array((base[:, :cols] % 5) < 2)

        def run():
            value = lib.where(mask, x, y) if op == "where" else getattr(lib, op)(x, y)
            return [signature(value), signature(owner)]

    elif family == "empty":
        _, rows, cols, axis, keep, op = case
        x = lib.array(np.ones((rows, cols), dtype=bool))

        def run():
            return [signature(getattr(lib, op)(x, axis=axis, keepdims=keep))]

    elif family == "extreme":
        _, op, n, step, special = case
        raw = np.arange(n * abs(step), dtype=float) + 1
        if op == "amax":
            raw = -raw
        if special == "zero":
            raw[::step][-1] = -0.0
        if special == "nan":
            raw[::step][n // 2] = np.nan
        x = lib.array(raw)[::step]

        def run():
            result = getattr(lib, op)(x)
            return [signature(np.nan if np.isnan(result) else result)]

    elif family == "unique":
        _, size, kind, counts, inverse = case
        seed = {
            "gaps": [0, 5, 2, 5],
            "float": [1.0, 5.0, 2.0, 5.0],
            "nan": [1.0, np.nan, 2.0, np.nan],
            "inf": [1.0, np.inf, 2.0, np.inf],
        }[kind]
        x = lib.array(np.resize(np.array(seed), size))

        def run():
            value = lib.unique(x, return_counts=counts, return_inverse=inverse)
            parts = value if counts or inverse else (value,)
            values = np.asarray(parts[0]).copy()
            # NumPy sorting backends can replace quiet NaN payloads.
            if kind == "nan" and values.dtype.kind == "f":
                values[np.isnan(values)] = np.nan
            return [signature(values), *(signature(v) for v in parts[1:])]

    else:
        _, rows, columns, keep = case
        data = np.arange(2 * rows * columns, dtype=float).reshape(2, rows, columns) % 7
        data[:, :, 1] = 0.0
        x = lib.array(data)

        def run():
            return [signature(lib.sum(x, axis=1, dtype=bool, keepdims=keep))]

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
