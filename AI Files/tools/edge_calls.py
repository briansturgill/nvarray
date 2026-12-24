"""Exercise indexing, broadcast and math paths through public entry points."""

import gc
import gzip
from hashlib import sha256
import json
import operator
import os
from pathlib import Path
import subprocess
import sys
import warnings

import numpy as np


def sha(path):
    return sha256(path.read_bytes()).hexdigest()


def cases(nv):
    for op in ("sin", "sqrt"):
        for size in (0, 1, 31, 32, 33, 64, 65):
            raw = np.arange(size, dtype=float) / 64
            for style in ("list", "tuple", "reverse"):
                x = list(map(float, raw)) if style == "list" else nv.array(raw)
                if style == "reverse":
                    x = x[::-1]
                dst = nv.empty(size)
                out = (dst,) if style == "tuple" else dst
                yield (
                    f"{op}-{style}-{size}",
                    getattr(nv, op),
                    (x,),
                    dict(out=out),
                    getattr(np, op)(raw[::-1] if style == "reverse" else raw),
                    dst,
                    (),
                )
    for fn, values in (
        ("log", [0.25, 4.0]),
        ("log1p", [0.0, -0.75, 2.0]),
        ("exp", [2.0]),
        ("arcsin", [-1.0, -0.25, 0.5]),
    ):
        for off in (0, 1):
            a = nv.array([0.5] * off + values)[off:]
            yield (
                f"{fn}-{off}",
                getattr(nv, fn),
                (a,),
                {},
                getattr(np, fn)(values),
                None,
                (),
            )
    for typ in ("bool", "int64", "float64"):
        x = (np.arange(35) % 3).astype(typ)
        for n in (1, 127, 128, 129, 257):
            for step in (1, -2):
                raw = np.resize(np.array([0, -1, 18, 4, -12, -35]), n * abs(step))
                indices = nv.array(raw)[::step]
                data = nv.array(x)[::-1]
                yield (
                    f"gather-{typ}-{n}-{step}",
                    operator.getitem,
                    (data, indices),
                    {},
                    x[::-1][raw[::step]],
                    None,
                    (),
                )
        for bad in (-36, 35):
            yield (
                f"bad-{typ}-{bad}",
                operator.getitem,
                (nv.array(x), nv.array([1, bad])),
                {},
                IndexError,
                None,
                (),
            )
        for n in (15, 48, 137, 513):
            for step in (1, -1, 2):
                raw = np.resize(x, n * abs(step))
                mask = np.arange(n) % 3 == 0
                values = np.resize(x[::-1], int(mask.sum()))
                for data in ("same", "other", "scalar", "mismatch"):
                    target = nv.array(raw)[::step]
                    expected = raw[::step].copy()
                    if data == "mismatch":
                        value = nv.array(values[:-1])
                        expected = ValueError
                    elif data == "scalar":
                        value = 3 if typ == "bool" else True
                        expected[mask] = value
                    else:
                        v = (
                            values
                            if data == "same"
                            else values.astype("bool" if typ != "bool" else "int64")
                        )
                        value = nv.array(v)
                        expected[mask] = v
                    yield (
                        f"scatter-{typ}-{n}-{step}-{data}",
                        operator.setitem,
                        (target, nv.array(mask), value),
                        {},
                        expected,
                        None,
                        (),
                    )
        for shape in ((7, 5), (7, 5, 1)):
            a = nv.array(x.reshape(shape))
            for step in (-1, 2):
                yield (
                    f"contains-{typ}-{len(shape)}-{step}",
                    operator.contains,
                    (a[::step, ::step], 1),
                    {},
                    np.asarray(True),
                    None,
                    (),
                )
    for n in (64, 65, 127, 128, 257):
        for direction in (1, -1):
            x = np.resize(np.array([0, -1, 2, 3, 2, 3, 0, -1]), n)
            with np.errstate(divide="ignore", over="ignore"):
                expected = np.floor_divide(-(2**63), x[::direction])
            yield (
                f"divide-{n}-{direction}",
                nv.floor_divide,
                (-(2**63), nv.array(x)[::direction]),
                {},
                expected,
                None,
                (
                    "divide by zero encountered in floor_divide",
                    "overflow encountered in floor_divide",
                ),
            )
    for order in (2, -2, "nuc"):
        for shape in ((2, 0, 3), (2, 3, 0), (2, 3, 4), (2, 1, 1)):
            x = np.zeros(shape)
            expected = ValueError if 0 in shape and order == -2 else np.zeros(2)
            yield (
                f"norm-{order}-{shape}",
                nv.linalg.norm,
                (nv.array(x),),
                dict(ord=order, axis=(1, 2)),
                expected,
                None,
                (),
            )
    for cols in (0, 1, 2, 3, 5, 17):
        for n in (0, 1, 65):
            data = np.zeros((77, cols))
            x = np.arange(n * cols, dtype=np.int64).reshape(n, cols)
            ind = np.arange(n, dtype=np.int64)[::-1]
            expected = data.copy()
            expected[ind] = x
            yield (
                f"rows-{cols}-{n}",
                operator.setitem,
                (nv.array(data), nv.array(ind), nv.array(x)),
                {},
                expected,
                None,
                (),
            )
            if n:
                expected = data.copy()
                expected[ind] = 1.0
                yield (
                    f"fill-{cols}-{n}",
                    operator.setitem,
                    (nv.array(data), nv.array(ind), 1.0),
                    {},
                    expected,
                    None,
                    (),
                )
    for cols in (1, 2, 3, 4, 5, 8, 12):
        for rows in (0, 1, 4):
            for kind in ("int64", "bool"):
                x = (np.arange(8 * 13).reshape(8, 13) % 3).astype(kind)
                ids = np.arange(cols, dtype=np.int64)[::-1]
                yield (
                    f"columns-{cols}-{rows}-{kind}",
                    operator.getitem,
                    (nv.array(x), (slice(0, rows), nv.array(ids))),
                    {},
                    x[:rows, ids],
                    None,
                    (),
                )
    for selector in (np.array([[0], [1]]), np.array([True, False, True])):
        x = np.arange(18).reshape(6, 3)
        yield (
            f"column-filter-{selector.ndim}",
            operator.getitem,
            (nv.array(x), (slice(None), nv.array(selector))),
            {},
            x[:, selector],
            None,
            (),
        )
    for axes in (([0, 1], [1]), ([[0], [1]], [1]), ([0], [1, 2])):
        x = np.arange(8 * 5).reshape(8, 5)
        a = nv.array(x)
        x[axes] = 7
        yield (
            f"assign-{axes}",
            operator.setitem,
            (a, tuple(nv.array(k) for k in axes), 7),
            {},
            x,
            None,
            (),
        )
    for shape in ((2, 3, 5), (4, 4, 3), (2, 4, 5, 3)):
        x = np.arange(np.prod(shape)).reshape(shape)
        mask = x % 3 == 0
        yield (
            f"external-mask-{shape}",
            operator.getitem,
            (nv.array(x)[::-1], nv.asarray(mask)),
            {},
            x[::-1][mask],
            None,
            (),
        )
    for step in (1, 2, -1):
        original = np.arange(8 * 8)
        target = nv.array(original)
        x = original.reshape(8, 8)[::step, ::step]
        mask = x % 2 == 0
        x[mask] = original[: int(mask.sum())].copy()
        yield (
            f"overlap-{step}",
            operator.setitem,
            (
                target.reshape((8, 8))[::step, ::step],
                nv.array(mask),
                target[: int(mask.sum())],
            ),
            {},
            x,
            None,
            (),
        )
    restore = nv.array([1, 2]).__reduce__()[0] if nv is not np else None
    for i, shape in enumerate(((-1,), [0], (sys.maxsize,))):
        expected = (ValueError, np.empty(0, dtype=np.int64), OverflowError)[i]
        yield (
            f"restore-{i}",
            restore,
            (shape, "int", b"", "little"),
            {},
            expected,
            None,
            (),
        )


def collect(mode):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    trace = mode != "release"
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    assert trace == hasattr(_core, "_trace_start")
    records = []
    for case, fn, args, kw, expected, dst, alerts in cases(nv):
        row = dict(case=case)
        writes = fn is operator.setitem
        inputs = args[int(writes) :]
        if case.startswith("overlap-"):
            inputs = inputs[:1]
        saved = [
            (v, v.tobytes())
            for arg in inputs
            for v in (arg if isinstance(arg, tuple) else (arg,))
            if isinstance(v, nv.nvarray)
        ]
        if writes:
            original = args[0].tobytes()
        with warnings.catch_warnings(record=True) as captured:
            warnings.simplefilter("always")
            if trace:
                _core._audit_reset()
            gc.disable()
            try:
                if trace:
                    _core._trace_start()
                try:
                    result = fn(*args, **kw)
                except (IndexError, ValueError, OverflowError) as exc:
                    result = type(exc)
                    row["message"] = str(exc)
                finally:
                    if trace:
                        row["markers"] = _core._trace_end()
                        _, row["work"] = _core._audit_counts()
            finally:
                gc.enable()
        row["warnings"] = [str(w.message) for w in captured]
        assert all(w.category is RuntimeWarning for w in captured)
        assert tuple(row["warnings"]) == alerts, (case, row["warnings"])
        assert all(v.tobytes() == saved_bytes for v, saved_bytes in saved), case
        if isinstance(expected, type):
            assert result is expected, (case, expected, result)
            if writes:
                assert args[0].tobytes() == original, case
            row["error"] = expected.__name__
        else:
            if writes:
                assert result is None
                result = args[0]
            if dst is not None:
                assert result is dst, case
            got = np.asarray(result)
            assert got.shape == expected.shape and got.dtype == expected.dtype, (
                case,
                got.shape,
                got.dtype,
            )
            if got.dtype == np.float64:
                np.testing.assert_allclose(
                    got, expected, rtol=2e-15, atol=0, err_msg=case
                )
            else:
                np.testing.assert_array_equal(got, expected, strict=True, err_msg=case)
            row.update(
                shape=list(got.shape), dtype=got.dtype.name, result=got.tobytes().hex()
            )
        records.append(row)
    return dict(
        binary=sha(binary), mode=mode, driver=sha(Path(__file__)), records=records
    )


if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    if len(sys.argv) == 2:
        root = Path(sys.argv[1]).resolve()
        for mode in ("release", "native", "common"):
            folder = root if mode == "release" else root / mode
            subprocess.run(
                [sys.executable, "-BP", __file__, "--collect", mode],
                check=True,
                cwd=folder,
                env=dict(
                    os.environ,
                    PYTHONPATH=str(folder),
                    OPENBLAS_NUM_THREADS="1",
                    OMP_NUM_THREADS="1",
                ),
            )
    else:
        mode = sys.argv[2]
        data = collect(mode)
        with gzip.open(here / f"edges-{mode}.json.gz", "wt") as out:
            json.dump(data, out, separators=(",", ":"))
        print(mode, len(data["records"]), flush=True)
