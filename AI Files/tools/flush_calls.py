"""Exercise finite reductions, arithmetic, logical and sorting paths in both flush modes."""

import ctypes
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import warnings

import numpy as np


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def cases():
    for n in (
        7,
        8,
        9,
        15,
        16,
        17,
        31,
        32,
        33,
        64,
        127,
        256,
        511,
        512,
        513,
        1024,
        4096,
        8192,
    ):
        for op in ("logical_and", "logical_or", "logical_xor"):
            for arg in ("same", "pair", "nan"):
                yield op, n, 0, arg
        for op in (
            "sqrt",
            "floor",
            "round",
            "clip",
            "count_nonzero",
            "sort",
            "argsort",
        ):
            yield op, n, 0, "single"
        for op in (
            "add",
            "subtract",
            "multiply",
            "divide",
            "floor_divide",
            "remainder",
            "power",
        ):
            for arg in ("pair", "bound"):
                yield op, n, 0, arg
        if n >= 32:
            yield "round", n, 0, "strided"
            yield "round", n, 0, "decimal"
            yield "sort", n, 0, "nan"
            yield "argsort", n, 0, "nan"
            yield "add", n, 0, "reverse"
    for shape in (
        (4, 8),
        (16, 17),
        (32, 32),
        (33, 65),
        (64, 128),
        (1024, 8),
        (32, 512),
    ):
        for axis in (0, 1):
            for op in (
                "mean",
                "sum",
                "amin",
                "amax",
                "argmin",
                "argmax",
                "count_nonzero",
                "nanmin",
                "nanmax",
            ):
                for kind in ("float", "int"):
                    yield op, *shape, kind + str(axis)
        for op in ("add", "divide", "floor_divide", "remainder", "power"):
            for arg in ("column", "row"):
                yield op, *shape, arg


def inputs(case):
    op, m, n, kind = case
    size = m * (n or 1)
    raw = np.arange(size, dtype=np.int64)
    a = (raw % 8) + 1
    if not kind.startswith("int"):
        a = a.astype(float)
    if op in ("logical_and", "logical_or", "logical_xor", "count_nonzero"):
        a -= 1
    if op in ("sort", "argsort"):
        # Distinct sortable values avoid relying on the tie order of unstable sorts.
        a = (raw[::-1] + 1).astype(float)
        a[0], a[-1] = a[-1], a[0]
    if op == "sqrt":
        a *= a
    if op == "round":
        a += 0.25
    if kind == "nan":
        a[size // 2] = np.nan
    if n:
        a = a.reshape(m, n)
    if kind in ("pair", "nan", "row", "column") and op not in ("sort", "argsort"):
        count = {"row": n, "column": m}.get(kind, size)
        b = 1.0 + (np.arange(count) % 2)
        if kind == "column":
            b = b.reshape(m, 1)
        return a, b
    return a, None


def call(lib, case, a, b, store):
    op, m, n, kind = case
    fn = getattr(lib, op)
    if kind in ("column", "row", "pair") or b is not None:
        return fn(a, b)
    if kind == "same":
        return fn(a, a)
    if kind == "bound":
        return fn(a, 2.0)
    if kind == "reverse":
        return fn(a, a[::-1])
    if kind == "strided":
        return fn(a, out=store[::2])
    if kind == "decimal":
        return fn(a, decimals=1)
    if op == "clip":
        return fn(a, 2.0, 5.0)
    if n:
        return fn(a, axis=int(kind[-1]))
    return fn(a)


def signature(value):
    x = np.asarray(value)
    return [list(x.shape), x.dtype.str, sha256(x.tobytes()).hexdigest()]


def reference(case):
    a, b = inputs(case)
    store = np.full(2 * a.size, -32.0) if case[-1] == "strided" else None
    result = call(np, case, a, b, store)
    if case[0] == "sort" and case[-1] == "nan":
        # NumPy may canonicalize a sorted NaN. Require the original payload.
        assert np.isnan(result[-1]) and np.isfinite(result[:-1]).all()
        result[-1] = a[a.size // 2]
    return signature(result), signature(store) if store is not None else None


def capture(target, helper):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    lib = ctypes.CDLL(str(helper))
    old = lib.current_flush()
    rows = []
    for case in cases():
        expected = reference(case)
        a, b = inputs(case)
        x = nv.array(a)
        y = nv.array(b) if b is not None else None
        for flush in (0, 1):
            store = (
                nv.array(np.full(2 * a.size, -32.0)) if case[-1] == "strided" else None
            )
            row = dict(case=case, flush=flush)
            with warnings.catch_warnings():
                warnings.simplefilter("error")
                assert lib.enter_mode(flush) == flush
                try:
                    if trace:
                        _core._audit_reset()
                        _core._trace_start()
                    try:
                        result = call(nv, case, x, y, store)
                    finally:
                        if trace:
                            row["markers"] = _core._trace_end()
                            _, row["work"] = _core._audit_counts()
                    assert lib.current_flush() == flush
                finally:
                    assert lib.leave_mode() == 0 and lib.current_flush() == old
            assert a.tobytes() == x.tobytes() and (
                y is None or b.tobytes() == y.tobytes()
            ), case
            got = signature(result), signature(store) if store is not None else None
            assert got == expected, (case, flush, got, expected)
            row.update(result=got[0], storage=got[1])
            rows.append(row)
    data = dict(
        binary=digest(binary),
        driver=digest(Path(__file__)),
        helper=digest(helper),
        control=digest(helper.with_name("frontier_control.c")),
        records=rows,
    )
    target.write_bytes(
        gzip.compress(json.dumps(data, separators=(",", ":")).encode(), mtime=0)
    )
    print(data["binary"], len(rows), "checked flush calls")


if __name__ == "__main__":
    import shutil
    from contextlib import chdir

    path = Path(__file__).resolve()
    root = Path(os.environ.get("NVARRAY_AUDIT_DRIVER_DIR", path.parent)).resolve()
    sys.path.insert(0, str(root))
    if len(sys.argv) == 3:
        capture(Path(sys.argv[1]), Path(sys.argv[2]))
    else:
        from frontier_calls import compile_control

        with TemporaryDirectory() as temp:
            helper = Path(temp) / ("control.dll" if os.name == "nt" else "control.so")
            shutil.copyfile(
                root / "frontier_control.c", helper.with_name("frontier_control.c")
            )
            with chdir(temp):
                compile_control()
            subprocess.run(
                [sys.executable, "-BP", str(path), sys.argv[1], str(helper)], check=True
            )
