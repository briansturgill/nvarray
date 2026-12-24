"""Capture iterator state, interleaved destinations, unary buffers and predicates."""

import gc
import gzip
from hashlib import sha256
import json
from pathlib import Path
import pickle
import sys

import numpy as np


def sha(path):
    return sha256(path.read_bytes()).hexdigest()


def signature(value):
    a = np.asarray(value)
    return [list(a.shape), a.dtype.str, sha256(a.tobytes()).hexdigest()]


def cases():
    for reverse in (False, True):
        for child in (False, True):
            for consumed in (0, 2):
                for protocol in (4, 5):
                    yield "iterator", reverse, child, consumed, protocol
    for n in (2, 7, 8, 9, 16, 33, 128):
        for step in (2, 3, 4):
            for reverse in (False, True):
                yield "divmod", n, step, reverse
        for op in ("negative", "abs", "positive"):
            for arg in ("memory", "inplace", "subclass", "view"):
                yield "unary", n, op, arg
    for n in (1, 7, 8, 9, 15, 16, 17, 31, 32, 33, 64, 65, 511):
        for op in (
            "isnan",
            "isinf",
            "isfinite",
            "isposinf",
            "isneginf",
            "signbit",
            "logical_not",
        ):
            for step in (2, -2):
                yield "predicate", n, op, step
    for op in ("cumsum", "cumprod"):
        for kind in ("float", "int", "bool"):
            for rows, cols in ((8, 32), (16, 17), (16, 32), (32, 33)):
                for layout in ("transpose", "gap", "reverse"):
                    yield "cumulative", op, kind, rows, cols, layout


def iterator(nv, case):
    _, reverse, child, consumed, protocol = case
    if child:

        class Child(nv.nvarray):
            pass

        owner = Child(6, dtype=int)
        owner[:] = nv.arange(6)
    else:
        owner = nv.arange(6)
    cursor = reversed(owner) if reverse else iter(owner)
    expect = tuple(range(5, -1, -1) if reverse else range(6))
    for i in range(consumed):
        assert cursor.__next__() == expect[i]
    data = pickle.dumps(cursor, protocol=protocol)
    assert tuple(cursor) == expect[consumed:]

    def run():
        try:
            restored = pickle.loads(data)
        except TypeError as exc:
            if not (child and not reverse and str(exc) == "Expected tuple, got int"):
                raise
            return dict(error=type(exc).__name__, message=str(exc))
        values = tuple(restored)
        assert values == expect[consumed:]
        return dict(values=values)

    return run


def fixture(lib, case, reference=False):
    name = case[0]
    if name == "iterator":
        return iterator(lib, case)
    if name == "divmod":
        _, n, step, reverse = case
        source = lib.array(np.arange(n, dtype=np.int64) - 3)
        store = lib.array(np.full(n * step + 2, 77, dtype=np.int64))
        lo = store[: step * n : step]
        hi = store[1 : step * n + 1 : step] if step != 3 else store[1 : 2 * n + 1 : 2]
        outputs = (hi, lo) if reverse else (lo, hi)

        def run():
            if step == 3:
                # The first collision is index 3. NumPy permits overlapping
                # outputs, whereas nvarray requires disjoint destinations.
                if not reference:
                    try:
                        lib.divmod(source, 3, out=outputs)
                    except ValueError as exc:
                        assert str(exc) == "out arrays must not overlap"
                    else:
                        raise AssertionError("overlapping outputs accepted")
                return dict(error="ValueError", storage=signature(store))
            y = lib.divmod(source, 3, out=outputs)
            assert y[0] is outputs[0] and y[1] is outputs[1]
            return dict(storage=signature(store))

    elif name == "unary":
        _, n, op, arg = case
        source = np.arange(2 * n, dtype=float) - n
        store = lib.array(np.full(2 * n, -99.0))
        target = store[::2]
        if arg == "memory":
            x = memoryview(source)[::-2]
        elif arg == "inplace":
            x = target
            target[:] = lib.array(source[::2])
        elif arg == "subclass" and not reference:

            class Child(lib.nvarray):
                pass

            x = Child(n, dtype=float)
            x[:] = lib.array(source[::-2])
        else:
            x = lib.array(source)[::-2]

        def run():
            result = getattr(lib, op)(x, out=target)
            assert result is target
            return dict(storage=signature(store))

    elif name == "predicate":
        _, n, op, step = case
        raw = np.resize(
            np.array([0.0, 1.0, -0.0, -1.0, np.inf, -np.inf, np.nan, -3.0, 2.0]), n * 2
        )
        x = lib.array(raw)[::step]

        def run():
            return dict(result=signature(getattr(lib, op)(x)))

    else:
        _, op, kind, rows, cols, layout = case
        data = np.arange(rows * cols).reshape(cols, rows)
        data = (data % 2).astype(dict(float=float, int=np.int64, bool=bool)[kind])
        if layout == "gap":
            source = lib.array(np.repeat(data, 2, axis=0))[::2].T
        else:
            source = lib.array(data).T
            if layout == "reverse":
                source = source[::-1]

        def run():
            return dict(result=signature(getattr(lib, op)(source, axis=0)))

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
            if case[0] != "iterator":
                assert result == fixture(np, case, True)(), case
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
