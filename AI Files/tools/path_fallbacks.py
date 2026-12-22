"""Exercise dispatch fallbacks in isolation, including exact-type fast paths.

A plain subclass is a way to vary a type guard during inspection. No
overrides or third-party arrays participate in the measured calls.
"""

import argparse
import gzip
import hashlib
import itertools
import json
import warnings
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder, case_id


def cases():
    for name, shape, kinds, subclass, step in itertools.product(
        ("add", "subtract", "multiply", "less"),
        ((3, 3), (16, 4), (17, 4), (16, 5)),
        ("ii", "fi", "if"),
        (False, True),
        (1, 2),
    ):
        yield ("small_matrix", name, *shape, kinds, subclass, step)
    for name, subclass, step, scalar in itertools.product(
        ("left_shift", "right_shift", "add", "subtract", "multiply"),
        (False, True),
        (1, 2),
        (4, True),
    ):
        yield ("scalar_left", name, subclass, step, scalar)
    for name, reverse, high, target in itertools.product(
        ("less", "less_equal", "equal", "not_equal", "greater", "greater_equal"),
        (False, True),
        (False, True),
        ("allocate", "reuse", "step"),
    ):
        yield ("wide_integer", name, reverse, high, target)
    for name, layout, zero, target in itertools.product(
        ("floor_divide", "remainder"),
        ("same", "column", "row"),
        (False, True),
        ("allocate", "reuse", "step"),
    ):
        yield ("integer_division", name, layout, zero, target)
    arithmetic = (
        "add",
        "subtract",
        "multiply",
        "divide",
        "floor_divide",
        "remainder",
        "power",
        "minimum",
        "maximum",
        "equal",
        "less",
        "greater_equal",
        "hypot",
        "arctan2",
    )
    for name, kind, layout in itertools.product(
        arithmetic,
        ("float", "int"),
        (
            "empty",
            "column",
            "row",
            "reverse",
            "step",
            "allocate",
            "left",
            "right",
            "inplace",
            "matrix",
            "scalar",
            "scalar-step",
            "strided",
            "offset",
        ),
    ):
        if name in ("hypot", "arctan2") and kind == "int":
            continue
        if layout == "inplace" and (
            name in ("equal", "less", "greater_equal")
            or (kind == "int" and name == "divide")
        ):
            continue
        for size in (
            (1, 17, 4097)
            if layout in ("right", "scalar", "scalar-step")
            and name == "divide"
            and kind == "int"
            else (17,)
        ):
            yield ("binary", name, kind, layout, size)
    for op, axis, layout in itertools.product(
        ("stack", "concatenate"),
        (0, 1, -1),
        ("mixed", "derived", "alias", "step", "cast", "invalid", "empty"),
    ):
        yield ("assemble", op, axis, layout)
    for order, layout in itertools.product(
        ("C", "F"),
        (
            "vector",
            "strided",
            "empty",
            "scalar",
            "late",
            "high",
            "low",
            "zero",
            "zero-empty",
            "length",
            "bad-mode",
            "mode",
            "mixed-mode",
            "late-mode",
            "float",
            "bool",
        ),
    ):
        for size in (
            (2, 17, 4097)
            if layout in ("strided", "mode", "mixed-mode", "late-mode", "bool", "zero")
            else (17,)
        ):
            yield ("coordinate", order, layout, size)
    for size, grid, values in itertools.product(
        (1, 2, 63, 64, 65, 129), ("uniform", "jagged", "duplicate"), ("finite", "inf")
    ):
        if grid == "duplicate" and size < 3:
            continue
        yield ("interpolate", size, grid, values)


def derived(data):
    import nvarray as nv

    class Plain(nv.nvarray):
        pass

    result = Plain(data.shape, dtype={"f": float, "i": int, "b": bool}[data.dtype.kind])
    result[...] = nv.asarray(data, copy=True)
    return result


def small_matrix(call, name, rows, cols, kinds, subclass, step):
    """Cross both limits on the small output path with disjoint operands."""
    import nvarray as nv

    x = np.arange(rows * cols).reshape(rows, cols).astype(kinds[0] + "8")
    y = (np.arange(cols) + 2).astype(kinds[1] + "8").reshape(1, cols)
    expected = getattr(np, name)(x, y)
    a, b = (derived(z) if subclass else nv.asarray(z, copy=True) for z in (x, y))
    dtype = {"i": int, "f": float, "b": bool}[expected.dtype.kind]
    parent = nv.full((rows, cols * step), 0, dtype=dtype)
    out = parent[:, ::step]
    assert call(getattr(nv, name), a, b, out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)
    if step == 2:
        np.testing.assert_array_equal(parent[:, 1::2], 0)
    np.testing.assert_array_equal(a, x, strict=True)
    np.testing.assert_array_equal(b, y, strict=True)


def scalar_left(call, name, subclass, step, scalar):
    """Trace the public wrapper's choice for a scalar on the left with out."""
    import nvarray as nv

    x = np.arange(9, dtype=np.int64)
    a = derived(x) if subclass else nv.asarray(x, copy=True)
    expected = getattr(np, name)(scalar, x)
    parent = nv.full(9 * step, -1, dtype=int)
    out = parent[::step]
    assert call(getattr(nv, name), scalar, a, out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)
    if step == 2:
        np.testing.assert_array_equal(parent[1::2], -1)
    np.testing.assert_array_equal(a, x, strict=True)


def wide_integer(call, name, reverse, high, target):
    import nvarray as nv

    # Values just inside int64 must compare exactly against a Python
    # integer beyond either end. Converting both to float can erase a bit.
    values = np.resize(np.array([-(2**63), -1, 0, 1, 2**63 - 1], dtype=np.int64), 17)
    limit = 2**63 if high else -(2**63) - 1
    inputs = (nv.asarray(values), limit)
    expected_inputs = (values, limit)
    if reverse:
        inputs = inputs[::-1]
        expected_inputs = expected_inputs[::-1]
    expected = getattr(np, name)(*expected_inputs)
    relation = {
        "less": int.__lt__,
        "less_equal": int.__le__,
        "equal": int.__eq__,
        "not_equal": int.__ne__,
        "greater": int.__gt__,
        "greater_equal": int.__ge__,
    }[name]
    reference = [
        relation(limit, int(x)) if reverse else relation(int(x), limit) for x in values
    ]
    np.testing.assert_array_equal(expected, reference)
    dest = nv.asarray(np.repeat(~expected, 2), copy=True)
    out = dest[::2] if target == "step" else nv.asarray(~expected, copy=True)
    kwargs = {} if target == "allocate" else {"out": out}
    actual = call(getattr(nv, name), *inputs, **kwargs)
    if kwargs:
        assert actual is out
    np.testing.assert_array_equal(actual, expected, strict=True)
    if target == "step":
        np.testing.assert_array_equal(dest[1::2], ~expected, strict=True)


def integer_division(call, name, layout, zero, target):
    import nvarray as nv

    a = np.arange(51, dtype=np.int64).reshape(3, 17) - 22
    b = np.full_like(a, 3)
    if layout == "column":
        b = b[:, :1].copy()
    if layout == "row":
        b = b[:1, :].copy()
    a[-1, -1] = -(2**63)
    b[-1, -1] = 0 if zero else -1
    with warnings.catch_warnings(record=True) as recorded:
        warnings.simplefilter("always")
        with np.errstate(all="warn"):
            expected = getattr(np, name)(a, b)
        expected_warnings = [(w.category, str(w.message)) for w in recorded]
        x, y = derived(a), derived(b)
        dest = derived(np.full((3, 34), -101, dtype=np.int64))
        out = dest[:, ::2] if target == "step" else derived(np.full_like(a, -101))
        kwargs = {} if target == "allocate" else {"out": out}
        recorded.clear()
        actual = call(getattr(nv, name), x, y, **kwargs)
        assert [(w.category, str(w.message)) for w in recorded] == expected_warnings
    if kwargs:
        assert actual is out
    np.testing.assert_array_equal(actual, expected, strict=True)
    if target == "step":
        np.testing.assert_array_equal(dest[:, 1::2], -101)


def binary(call, name, kind, layout, size):
    import nvarray as nv

    dtype = float if kind == "float" else int
    shape = (
        (0,)
        if layout == "empty"
        else (3, 17) if layout in ("row", "column", "matrix") else (size,)
    )
    a = (np.arange(np.prod(shape)).reshape(shape) % 7 + 1).astype(dtype)
    b = (np.arange(a.size).reshape(shape) % 3 + 1).astype(dtype)
    if kind == "float":
        a[...] = a * 0.5
    if layout == "row":
        b = b[0]
    if layout == "column":
        a = a[:, :1].copy()
    x, y = derived(a), derived(b)
    if layout in ("step", "reverse", "offset"):
        index = {
            "step": slice(None, None, 2),
            "reverse": slice(None, None, -1),
            "offset": slice(1, None),
        }[layout]
        a, x = a[index], x[index]
        b, y = b[index], y[index]
    if layout == "left":
        a = x = dtype(2)
    if layout in ("right", "scalar", "scalar-step"):
        b = y = dtype(2)
    if layout == "right":
        x = nv.asarray(a, copy=True)
    expected = getattr(np, name)(a, b)
    output = np.full_like(expected, True if expected.dtype.kind == "b" else -101)
    dst = derived(output)
    if layout == "inplace":
        dst = x
    if layout in ("strided", "scalar-step"):
        backing = derived(np.repeat(output, 2))
        dst = backing[::2]
    if layout == "allocate":
        actual = call(getattr(nv, name), x, y)
    else:
        actual = call(getattr(nv, name), x, y, out=dst)
        assert actual is dst
    actual = np.asarray(actual)
    assert actual.shape == expected.shape and actual.dtype == expected.dtype
    if name in ("hypot", "arctan2", "power"):
        np.testing.assert_allclose(actual, expected, rtol=2e-15, atol=0)
    else:
        np.testing.assert_array_equal(actual, expected, strict=True)
    if layout in ("strided", "scalar-step"):
        np.testing.assert_array_equal(backing[1::2], output, strict=True)
    if layout != "inplace" and not isinstance(x, (int, float)):
        np.testing.assert_array_equal(x, a, strict=True)
    if not isinstance(y, (int, float)):
        np.testing.assert_array_equal(y, b, strict=True)


def assemble(call, name, axis, layout):
    import nvarray as nv

    shape = (0, 7) if layout == "empty" else (3, 7)
    a = np.arange(np.prod(shape)).reshape(shape)
    b = a + 37
    expected = getattr(np, name)((a, b), axis=axis)
    inputs = (derived(a), b.tolist() if layout == "mixed" else derived(b))
    kwargs = {}
    if layout == "alias":
        backing = nv.arange(expected.size + 2)
        backing[1 : 1 + a.size] = nv.asarray(a.ravel())
        inputs = (backing[1 : 1 + a.size].reshape(shape), nv.asarray(b))
        kwargs["out"] = backing[2:].reshape(expected.shape)
    if layout == "step":
        storage = nv.full(expected.shape[:-1] + (expected.shape[-1] * 2,), -101)
        kwargs["out"] = storage[..., ::2]
    if layout in ("cast", "invalid"):
        kwargs["dtype"] = float
        expected = expected.astype(float)
        if layout == "invalid":
            out = derived(np.full_like(expected, -101.0))
            with pytest.raises(TypeError):
                call(getattr(nv, name), inputs, axis=axis, out=out, **kwargs)
            np.testing.assert_array_equal(out, -101.0)
            return
    actual = call(getattr(nv, name), inputs, axis=axis, **kwargs)
    if "out" in kwargs:
        assert actual is kwargs["out"]
    np.testing.assert_array_equal(actual, expected, strict=True)
    if layout == "step":
        np.testing.assert_array_equal(storage[..., 1::2], -101)
    if layout == "alias":
        np.testing.assert_array_equal(backing[:2], [0, 0])


def coordinate(call, order, layout, size):
    import nvarray as nv

    class Mode(str):
        pass

    a = np.arange(size) % 4
    dims = [4, 5]
    mode = "raise"
    b = 3
    if layout in ("empty", "zero-empty"):
        a = a[:0]
    if layout == "strided":
        a = a[::-1]
    if layout in ("late", "late-mode"):
        a[-1] = 4
    if layout in ("zero", "zero-empty"):
        dims = [0, 5]
        mode = ("raise", "raise")
    if layout == "float":
        a = a.astype(float)
    if layout == "bool":
        a = a.astype(bool)
    if layout == "length":
        mode = ("clip",)
    if layout == "bad-mode":
        mode = (None, "raise")
    if layout in ("mode", "late-mode"):
        mode = Mode("raise")
    if layout == "mixed-mode":
        a = a - 7
        mode = (Mode("wrap"), "clip")
        b = 8
    if layout == "high":
        b = 5
    if layout == "low":
        b = -1
    inp = (nv.asarray(a), b)
    index = (a, b)
    if layout == "scalar":
        dims = 4
        inp, index = inp[:1], index[:1]
    if layout in (
        "late",
        "late-mode",
        "length",
        "bad-mode",
        "high",
        "low",
        "zero",
        "float",
    ):
        error = TypeError if layout == "float" else ValueError
        with pytest.raises(error):
            call(nv.ravel_multi_index, inp, dims, mode=mode, order=order)
        return
    expected = np.ravel_multi_index(index, dims, mode=mode, order=order)
    result = call(nv.ravel_multi_index, inp, dims, mode=mode, order=order)
    np.testing.assert_array_equal(result, expected, strict=True)


def interpolate(call, size, grid, values):
    import nvarray as nv

    xp = np.arange(size) * 0.25 - 9.5
    if grid == "jagged":
        xp += np.arange(size) ** 2 / 317
    elif grid == "duplicate":
        xp[size // 2] = xp[size // 2 - 1]
    fp = np.sin(xp)
    if values == "inf":
        fp[::4] = np.inf
        fp[1::4] = -np.inf
    x = np.concatenate((
        np.nextafter(xp, -np.inf),
        xp,
        np.nextafter(xp, np.inf),
        [np.nan, -np.inf, np.inf],
    ))
    with np.errstate(all="ignore"):
        expected = np.interp(x, xp, fp)
        actual = call(nv.interp, nv.asarray(x), nv.asarray(xp), nv.asarray(fp))
    np.testing.assert_allclose(actual, expected, rtol=3e-15, atol=1e-15, equal_nan=True)


CHECKS = {
    fn.__name__: fn
    for fn in (
        binary,
        small_matrix,
        scalar_left,
        assemble,
        coordinate,
        interpolate,
        wide_integer,
        integer_division,
    )
}


@pytest.mark.parametrize("case", list(cases()), ids=case_id)
def test_fallback(request, case):
    from nvarray import _core

    def call(fn, *args, **kwargs):
        if not hasattr(_core, "_trace_start"):
            return fn(*args, **kwargs)
        _core._audit_reset()
        _core._trace_start()
        try:
            return fn(*args, **kwargs)
        finally:
            markers = _core._trace_end()
            _, work = _core._audit_counts()
            request.node.user_properties.append(
                ("dispatch", dict(case=case_id(case), markers=markers, work=work))
            )

    CHECKS[case[0]](call, *case[1:])


class Recorder:
    def __init__(self):
        self.records = []

    def pytest_runtest_logreport(self, report):
        if report.when == "call" or not report.passed:
            self.records.append(
                dict(
                    node=report.nodeid,
                    status=report.outcome,
                    **dict(report.user_properties).get("dispatch", {}),
                )
            )


def main():
    from nvarray import _core

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    assert Path(_core.__file__).resolve().parent == Path.cwd() / "nvarray"
    assert hasattr(_core, "_trace_start")
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    with gzip.open(args.output, "wt") as stream:
        json.dump(
            dict(
                binary=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
                script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                records=recorder.records,
            ),
            stream,
        )
    return status


if __name__ == "__main__":
    raise SystemExit(main())
