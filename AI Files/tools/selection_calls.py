"""Exercise search boundaries, repeated bins, empty truth inputs and broadcast rows."""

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
    for kind in ("bool", "float", "int"):
        for shape in ((11,), (4, 3), (3, 12), (2, 4, 5), (2, 1, 5)):
            for op in ("where", "argwhere", "count_nonzero"):
                yield "empty", kind, list(shape), op
        for shape in ((9, 65), (9, 65, 1), (2, 13, 65)):
            for step in (1, 2):
                for reverse in (True, False):
                    yield "axis", kind, list(shape), step, reverse
    for side in ("left", "right"):
        for form in ("first", "middle", "unordered", "alias", "normal"):
            for n in (63, 64, 129):
                yield "search", side, form, n
    for n in (127, 128, 129, 257):
        for order in ("C", "F"):
            for how in ("wrap", "clip", "reject", "subclass"):
                yield "ravel", n, order, how
    for n in (15, 17, 65, 67, 128, 131, 257, 513):
        for form in ("tail", "period", "nan", "large", "duplicate", "unique"):
            yield "bins", n, form
    for op in ("logical_and", "logical_or", "logical_xor"):
        for layout in ("packed", "mixed", "stride", "overlap", "list"):
            for n in (3, 33, 129):
                yield "truth", op, layout, n
    for op in (
        "equal",
        "not_equal",
        "less",
        "less_equal",
        "greater",
        "greater_equal",
        "logical_and",
        "logical_or",
        "logical_xor",
        "subtract",
        "divide",
    ):
        for width in (2, 3, 4, 5, 8, 13, 17):
            for layout in ("column", "outer", "reverse", "strided"):
                yield "rows", op, width, layout


class Mode(str):
    pass


def fixture(lib, case):
    family = case[0]
    if family == "empty":
        _, kind, shape, op = case
        x = lib.array(np.zeros(shape, dtype=kind))[::-1]

        def run():
            result = getattr(lib, op)(x)
            return (
                [signature(v) for v in result] if op == "where" else [signature(result)]
            )

    elif family == "axis":
        _, kind, shape, step, reverse = case
        raw = np.arange(np.prod(shape)).reshape(shape) % 3
        x = lib.array(raw.astype(kind))[:: (-1 if reverse else 1), ::step]

        def run():
            return [
                signature(lib.count_nonzero(x, axis=0, keepdims=True)),
                signature(lib.count_nonzero(x)),
            ]

    elif family == "search":
        _, side, form, n = case
        data = np.arange(n, dtype=float) // 2
        query = np.arange(n, dtype=float) * 0.75 - 1
        if form == "first":
            query[0] = np.nan
        if form == "middle":
            query[n // 2] = np.nan
        if form == "unordered":
            query = query[::-1].copy()
        source = lib.array(data)
        queries = source if form == "alias" else lib.array(query)

        def run():
            return [signature(lib.searchsorted(source, queries, side=side))]

    elif family == "ravel":
        _, n, order, how = case
        mode = (
            how
            if how in ("wrap", "clip")
            else Mode("raise") if how == "subclass" else "raise"
        )
        first = lib.array([[0], [2], [1]])
        second = lib.array((np.arange(n, dtype=np.int64) - n).reshape(1, n))

        def run():
            if how in ("reject", "subclass"):
                try:
                    lib.ravel_multi_index(
                        (first, second), (3, 7), mode=mode, order=order
                    )
                except ValueError:
                    return ["ValueError"]
                raise AssertionError(case)
            return [
                signature(
                    lib.ravel_multi_index(
                        (first, second), (3, 7), mode=mode, order=order
                    )
                )
            ]

    elif family == "bins":
        _, n, form = case
        pattern = {
            "period": [0, 70, 2, 3, 4],
            "duplicate": [0, 1, 0, 2],
            "large": [0, 65, 7],
            "unique": [0, 1, 2, 3, 4, 5, 6, 7],
        }.get(form, [0, 1, 2])
        raw = np.resize(np.array(pattern, dtype=np.int64), n)
        if form == "tail":
            raw[-2] = 68
        x = lib.array(raw)
        w = (np.arange(n, dtype=float) % 11) - 5
        if form == "nan":
            w[4] = np.nan
        weights = None if form in ("tail", "period") else lib.array(w)

        def run():
            return [signature(lib.bincount(x, weights=weights))]

    elif family == "truth":
        _, op, layout, n = case
        a = np.arange(2 * n, dtype=np.int64)
        owner = lib.array(a % 3 == 1)
        left = owner[:n]
        right = lib.array(a[:n] % 2 == 1)
        out = None
        if layout == "packed":
            left = lib.array((a[:n] % 3 == 1).reshape(1, n))
            right = lib.array((a[:n] % 2 == 1).reshape(1, n))
            out = lib.zeros((1, n), dtype=bool)
        elif layout == "list":
            left = [i % 2 == 0 for i in range(n)]
            out = lib.zeros((n,), dtype=bool)
        elif layout == "mixed":
            right = lib.array(a[:n].astype(float))
        elif layout == "stride":
            left = owner[::2]
            right = lib.array(a[:n])
        else:
            out = owner[1 : n + 1]
            right = lib.array(a[:n].astype(float))

        def run():
            result = getattr(lib, op)(left, right, out=out)
            assert out is None or out is result
            return [signature(result), signature(owner)]

    else:
        _, op, width, layout = case
        rows = 257
        mat = lib.array(
            np.arange(rows * width, dtype=float).reshape(rows, width) % 7 + 1
        )
        col = lib.array((np.arange(rows, dtype=float) % 5 + 1).reshape(rows, 1))
        left, right = mat, col
        if layout == "reverse":
            left, right = col, mat
        if layout == "outer":
            left, right = col, mat[:1]
        dtype = float if op in ("divide", "subtract") else bool
        dest = lib.zeros((rows, 2 * width), dtype=dtype)
        out = dest[:, ::2] if layout == "strided" else None

        def run():
            result = getattr(lib, op)(left, right, out=out)
            assert out is None or out is result
            return [signature(result), signature(dest), signature(mat), signature(col)]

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
