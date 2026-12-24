"""Probe interpolation intervals, count edges, late Boolean matches and vector products."""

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
    for dtype in ("int", "float", "bool"):
        for axis in (0, -1):
            for keep in (True, False):
                yield "empty", dtype, axis, keep
    for order in ("C", "F"):
        yield "overflow", order
    for kind in ("float", "int"):
        for n in (31, 32, 33, 127, 129, 257):
            for step in (1, -1, 2, -2):
                yield "sort", kind, n, step
    for n in (63, 64, 127, 128, 129, 257):
        for mode in ("identity", "tight", "ahead", "behind", "normal"):
            yield "interp", n, mode
    for n in (31, 32, 39, 40, 48, 55, 64, 65, 129):
        for pos in (-1, 0, 15, 16, 28, 47, 64):
            if pos >= n:
                continue
            for step in (1, 2):
                yield "boolrows", n, pos, step
    for n in (1, 3, 7, 32, 127, 128, 129, 255, 256, 257, 513):
        for step in (-1, 1):
            for dtype in ("float", "int", "bool"):
                for out in (True, False):
                    yield "vector", n, step, dtype, out
    for n in (8, 16, 17, 32, 129):
        for columns in (2, 7, 8, 9):
            for shape in ("small", "huge", "high", "self"):
                yield "tiled", n, columns, shape
    for n in (63, 64, 127, 128, 129):
        for pos in (0, n // 2, n - 1):
            yield "product", n, pos
        for op in ("maximum", "minimum"):
            yield "self", n, op
    for op in ("logical_and", "logical_or", "logical_xor"):
        for dtype in ("int", "float"):
            for layout in ("mixed", "strided", "alias"):
                for n in (0, 1, 3, 97):
                    yield "logical", op, dtype, layout, n


def fixture(lib, case):
    family = case[0]
    if family == "empty":
        _, kind, axis, keep = case
        x = lib.array(np.array([], dtype=kind))

        def run():
            return [signature(lib.count_nonzero(x, axis=axis, keepdims=keep))]

    elif family == "overflow":
        _, order = case

        def run():
            # The initial product is zero. Its suffix cannot be stored in Py_ssize_t.
            try:
                result = lib.ravel_multi_index(
                    (0, 0, 0), (0, 1 << 40, 1 << 40), order=order
                )
            except (ValueError, OverflowError) as e:
                if lib is not np:
                    assert type(e) is (OverflowError if order == "C" else ValueError)
                return ["rejected"]
            raise AssertionError(result)

    elif family == "sort":
        _, kind, n, step = case
        x = lib.array(np.arange(n * abs(step), dtype=kind))[::step]

        def run():
            return [signature(lib.sort(x)), signature(x)]

    elif family == "interp":
        _, n, mode = case
        points = np.arange(n, dtype=float)
        if mode == "tight":
            points = 1.0 + points * 2.0**-50
            points[n // 2] += 2.0**-52
        elif mode in ("ahead", "behind"):
            delta = 3.375 if mode == "ahead" else -3.375
            points[32:49] += np.minimum(np.arange(17), np.arange(16, -1, -1)) * (
                delta / 8
            )
        if mode == "identity":
            query = points.copy()
            query[0] = 1.0
        else:
            query = np.resize(points[[11, 38, 25, 42, 18, 41, 30, 39, 2, 40, 56]], 257)
        x = lib.array(points)
        y = x if mode == "identity" else lib.array(np.ones(n, dtype=float))
        q = lib.array(query)

        def run():
            return [signature(lib.interp(q, x, y))]

    elif family == "boolrows":
        _, n, pos, step = case
        a = np.zeros((3, n * step), dtype=bool)
        b = np.zeros((5, n * step), dtype=bool)
        if pos >= 0:
            a[::2, pos * step] = True
            b[1::2, pos * step] = True
        if step == 2:
            a[:, 1::2] = True
            b[:, 1::2] = True
        left = lib.array(a)[:, ::step]
        right = lib.array(b)[:, ::step]

        def run():
            return [signature(lib.inner(left, right))]

    elif family == "vector":
        _, n, step, dtype, reuse = case
        raw = np.arange(n, dtype=np.int64)
        left = lib.array((raw % 7).astype(dtype))[::step]
        right = lib.array((raw % 5).astype(dtype))[::step]
        output = lib.zeros((1,), dtype=dtype) if reuse else None

        def run():
            if reuse:
                result = lib.vecdot(left, right, out=output)
                assert result is output
            else:
                result = lib.vecdot(left, right)
            return [signature(result)]

    elif family == "tiled":
        _, n, cols, shape = case
        a = (np.arange(12 * n, dtype=float) % 11).reshape(3, 4, n)
        b = (np.arange(cols * n, dtype=float) % 5).reshape(cols, n)
        if shape == "huge":
            a[0, 0, 0] = 1e151
        if shape == "high":
            b[-1, -1] = 1e151
        left = lib.array(a)
        right = left if shape == "self" else lib.array(b)

        def run():
            return [signature(lib.inner(left, right))]

    elif family == "product":
        _, n, pos = case
        raw = np.ones(n, dtype=float)
        raw[pos] = -0.0
        raw[1::2] *= -1
        x = lib.array(raw)

        def run():
            return [signature(lib.prod(x))]

    elif family == "self":
        _, n, op = case
        x = lib.array(np.arange(n, dtype=np.int64))

        def run():
            return [signature(getattr(lib, op)(x, x))]

    elif family == "logical":
        _, op, kind, layout, n = case
        owner = lib.array(np.arange(2 * n + 1) % 3 == 1)
        source = lib.array((np.arange(n * 2) % 7).astype(kind))
        if layout == "alias":
            left = owner[:n]
            right = source[::2]
            out = owner[1 : n + 1]
        else:
            left = owner[1 : 2 * n + 1 : 2]
            right = source[::2] if layout == "strided" else source[:n]
            out = None

        def run():
            result = getattr(lib, op)(left, right, out=out)
            assert out is None or out is result
            return [signature(result), signature(owner)]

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
