"""Exercise uncommon public layouts, conversions, protocol fallbacks and limits."""

import gzip
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import sys
import warnings

import numpy as np


def digest(value):
    data = np.asarray(value)
    return [list(data.shape), data.dtype.str, sha256(data.tobytes()).hexdigest()]


def cases(nv):
    class Subarray(nv.nvarray):
        pass

    a = Subarray((5,), dtype=int)
    a[:] = nv.arange(5)
    yield "iter-sub", lambda: np.array(list(a)), np.arange(5)
    yield "pickle-sub", lambda: a.__reduce__()[1][1] is int, True
    yield "getitem-rank", lambda: a[:, None, None, None, None], IndexError
    for repeats, exc in (
        ([-1, 1], ValueError),
        ([sys.maxsize, 1], OverflowError),
        ([sys.maxsize], OverflowError),
    ):
        pair = nv.arange(2)
        yield f"repeat-{repeats}", lambda: nv.repeat(pair, repeats), exc
    for shape in [(7,), (7, 3)]:
        raw = np.arange(np.prod(shape)).reshape(shape)
        src = nv.array(raw)
        axes = tuple(np.int64(i) for i in reversed(range(len(shape))))
        yield f"transpose-{shape}", lambda: nv.transpose(src, axes), raw.T

    for dt, step in product((">f8", "f2", ">f2"), (1, -1, 2, -3)):
        arr = np.arange(35).astype(dt)
        if dt == ">f8":
            arr.view(">u8")[:] = 0x7FF0000000000021
            expected = np.full(35, 0x7FF0000000000021, dtype="u8").view("f8")
        else:
            arr[::2] = np.inf
            arr[1::2] = -np.inf
            expected = arr.astype(float)
        yield (
            f"import-{dt}-{step}",
            lambda: nv.asarray(arr[::step], copy=True),
            expected[::step],
        )
    for dt in ("S1", "U2", "complex64"):
        arr = np.zeros(2, dtype=dt)
        yield f"reject-{dt}", lambda: nv.asarray(arr, copy=True), TypeError

    for n in (3, 4, 5, 17, 33):
        for mixed, equal in product((False, True), repeat=2):
            left = np.resize([np.nan, np.inf, -np.inf, 0.0, 1.0, 2.0, 3.0], (5, n))
            right = (
                np.arange(5).astype(int).reshape(5, 1)
                if mixed
                else np.array([0.0, np.nan, np.inf, -np.inf, 1.0])[:, None]
            )
            x, y = nv.array(left), nv.array(right)
            ref = np.isclose(left, right, equal_nan=equal)
            yield (
                f"close-{n}-{mixed}-{equal}",
                lambda: nv.isclose(x, y, equal_nan=equal),
                ref,
            )
        for name in ("maximum", "minimum"):
            raw = np.resize([True, False], 2 * n)
            x = nv.array(raw)[::2]
            for scalar in (-1, 0, 1, 2):
                yield (
                    f"{name}-{n}-{scalar}",
                    lambda: getattr(nv, name)(x, scalar),
                    getattr(np, name)(raw[::2], scalar),
                )
        for scalar in (0.0, 2.0, float("inf")):
            raw = np.arange(n, dtype=float)
            x = nv.array(raw)
            yield (
                f"inner-{n}-{scalar}",
                lambda: nv.inner(x, scalar),
                np.inner(raw, scalar),
            )
        for dt in (int, bool):
            raw = np.arange(n) % 2
            raw = raw.astype(dt)
            x = nv.array(raw)
            yield (
                f"vecdot-{n}-{dt.__name__}",
                lambda: nv.vecdot(x, x),
                np.vecdot(raw, raw),
            )
        for special in ("nan", "zero", "inf", "subnormal", "clean"):
            raw = np.arange(n, dtype=float)
            raw[-1] = dict(
                nan=np.nan, zero=-0.0, inf=np.inf, subnormal=5e-324, clean=2.0
            )[special]
            x = nv.array(raw)
            output = nv.zeros(n)
            low = 0.0 if special == "zero" else -1.0
            yield (
                f"clip-{n}-{special}",
                lambda: nv.clip(x, low, 4.0, out=output),
                np.clip(raw, low, 4.0),
            )
            np.testing.assert_array_equal(
                np.asarray(output), np.clip(raw, low, 4.0), strict=True
            )

    for shape in [(4, 33), (4, 33, 1), (3, 4, 33, 1)]:
        for dt in (int, float):
            raw = (np.arange(np.prod(shape)).reshape(shape) - 17).astype(dt)
            for step in (-1, 2, -2):
                index = tuple(slice(None, None, step) for _ in shape)
                x = nv.array(raw)[index]
                ops = (
                    ("signbit",)
                    if dt is int
                    else ("isfinite", "signbit", "isnan", "isinf")
                )
                for name in ops:
                    yield (
                        f"predicate-{shape}-{dt.__name__}-{step}-{name}",
                        lambda: getattr(nv, name)(x),
                        getattr(np, name)(raw[index]),
                    )
    for cols, step, op in product((16, 33), (-1, 2), ("cumsum", "cumprod")):
        raw = np.ones((cols, 32))
        raw[2, 3] = np.nan
        index = slice(None, None, step), slice(None, None, -1)
        x = nv.array(raw)[index].T
        ref = getattr(np, op)(raw[index].T, axis=0)
        yield f"{op}-{cols}-{step}", lambda: getattr(nv, op)(x, axis=0), ref


def collect():
    import nvarray as nv
    from nvarray import _core

    extension = Path(_core.__file__).resolve()
    assert __debug__ and extension.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    records = []
    for case, call, expected in cases(nv):
        row = dict(case=case)
        if traced:
            _core._audit_reset()
            _core._trace_start()
        try:
            result = call()
        except (TypeError, ValueError, IndexError, OverflowError) as error:
            assert type(error) is expected, (case, error)
            row["error"] = [type(error).__name__, str(error)]
        else:
            assert not isinstance(expected, type), case
        finally:
            if traced:
                row["markers"] = _core._trace_end()
                _, row["work"] = _core._audit_counts()
        if "error" not in row:
            actual = np.asarray(result)
            np.testing.assert_array_equal(
                actual, np.asarray(expected), strict=True, err_msg=case
            )
            if case.startswith("import->f8"):
                assert actual.tobytes() == expected.tobytes(), case
            row["result"] = digest(actual)
        records.append(row)
    return dict(
        binary=sha256(extension.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        records=records,
    )


if __name__ == "__main__":
    with np.errstate(invalid="ignore"), warnings.catch_warnings():
        warnings.filterwarnings(
            "ignore", "invalid value encountered in multiply", RuntimeWarning
        )
        data = collect()
    Path(sys.argv[1]).write_bytes(gzip.compress(json.dumps(data).encode(), mtime=0))
    print(data["binary"], len(data["records"]), "layout and boundary controls")
