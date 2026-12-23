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
    for name, layout in itertools.product(
        ("isclose", "array_equal", "maximum", "minimum", "fmax", "fmin", "copysign"),
        ("short", "matrix", "nan", "step", "integer", "empty"),
    ):
        yield ("same_operand", name, layout)
    for name, layout in itertools.product(
        ("fmax", "fmin", "copysign"),
        ("self", "empty", "row", "broadcast", "none", "signed-zero"),
    ):
        yield ("extreme_destination", name, layout)
    for name, layout in itertools.product(
        ("square", "add", "divide"),
        ("readonly", "subclass", "tuple", "safe", "none", "invalid", "order-type"),
    ):
        yield ("ordered_output", name, layout)
    for layout in (
        "scalar",
        "tuple",
        "length",
        "list",
        "index",
        "keep",
        "bounds",
        "integer",
        "bool",
        "none",
        "large",
    ):
        yield ("vector_axes", layout)
    for layout in (
        "short",
        "wide",
        "overflow",
        "invalid",
        "pair",
        "missing",
        "quotient",
        "remainder",
        "array",
        "casting",
        "overlap",
    ):
        yield ("quotient_pair", layout)
    for name, value, n in (
        ("ipow", 3, 65),
        ("ipow", -1, 3),
        ("ipow", 2, 0),
        ("imod", 0, 9),
    ):
        yield ("inplace_integer", name, value, n)
    for equal in (True, False):
        yield ("nonfinite_close", equal)
    for layout, storage, truth in itertools.product(
        ("direct", "backwards", "step"), ("packed", "step", "holes"), (True, False)
    ):
        yield ("uniform_truth", layout, storage, truth)
    for name, layout in itertools.product(
        ("maximum", "minimum"), ("empty", "self", "snan", "tail", "short")
    ):
        yield ("float_extreme", name, layout)
    for name, layout in itertools.product(
        ("add", "divide"), ("left", "right", "forward", "reverse")
    ):
        yield ("order_scalar", name, layout)
    for name, kinds, layout in itertools.product(
        ("add", "subtract", "multiply", "less", "greater_equal", "equal"),
        ("fi", "if", "fb", "bf", "ib", "bi", "ff", "ii"),
        ("owned", "borrowed", "row", "empty", "empty-row", "shift"),
    ):
        if layout == "shift" and (
            name in ("less", "greater_equal", "equal") or "f" not in kinds
        ):
            continue
        yield ("mixed_output", name, kinds, layout)
    for name, layout in itertools.product(
        ("divide", "add", "subtract", "multiply"),
        ("shift", "step", "reverse", "matrix", "matrix-step", "vector-step", "empty"),
    ):
        for other in ("array", "scalar", "zero"):
            yield ("overlapping_output", name, layout, other)
    for name, width, reverse in itertools.product(
        ("logical_and", "logical_or", "logical_xor"), range(2, 18), (False, True)
    ):
        yield ("logical_outer", name, width, reverse)
    for name, layout, reverse in itertools.product(
        ("remainder", "floor_divide", "power"),
        ("stepped", "column", "alias", "empty"),
        (False, True),
    ):
        yield ("integer_edges", name, layout, reverse)
    for name, dtype, layout in itertools.product(
        (
            "add",
            "subtract",
            "multiply",
            "divide",
            "floor_divide",
            "remainder",
            "power",
            "less",
            "equal",
        ),
        ("float", "int"),
        (
            "offset",
            "noncontiguous",
            "reuse",
            "zero",
            "repeat",
            "empty",
            "empty-left",
            "empty-right",
            "empty-step",
        ),
    ):
        if layout == "zero" and (name != "divide" or dtype != "float"):
            continue
        yield ("binary_layout", name, dtype, layout)
    for layout in ("holes", "partial", "singleton", "right"):
        yield ("divide_holes", layout)
    for name, kind in itertools.product(("where", "stack"), ("float", "int", "bool")):
        for rows, width in ((31, 5), (32, 5), (33, 3), (129, 9), (257, 17)):
            for option in range(4 if name == "stack" else 2):
                yield ("column_transfer", name, kind, rows, width, option)
    for name, kind, option in itertools.product(
        ("ordered", "ordered-reverse"), ("float", "int", "bool"), range(4)
    ):
        for rows, width in ((31, 5), (33, 3), (129, 9)):
            yield ("column_transfer", name, kind, rows, width, option)
    for kind, rows, axis in itertools.product(
        ("float", "int", "bool"), (31, 32, 33, 4097), range(3)
    ):
        yield ("column_transfer", "matrix", kind, rows, 3, axis)
    for size, mode, reverse in itertools.product(
        (511, 512, 4097), ("random", "repeated", "interior", "zero"), (False, True)
    ):
        yield ("integer_ratio", size, mode, reverse)
    for name, kind, layout in itertools.product(
        (
            "add",
            "subtract",
            "multiply",
            "divide",
            "less",
            "equal",
            "floor_divide",
            "remainder",
            "power",
        ),
        ("int", "float"),
        (
            "empty-vector",
            "empty-rows",
            "trailing",
            "step",
            "reverse",
            "alias",
            "in-place",
        ),
    ):
        yield ("scalar_edges", name, kind, layout)
    for name, kind, mode in itertools.product(
        ("bitwise_and", "bitwise_or", "bitwise_xor"),
        ("int", "bool"),
        ("rows", "empty", "scalar", "shift", "reuse", "pair"),
    ):
        yield ("bitwise_rows", name, kind, mode)
    for name, kind, value, reverse in itertools.product(
        ("logical_and", "logical_or", "logical_xor"),
        ("float", "int", "bool"),
        ("signaling", "wide", "odd", "zero"),
        (False, True),
    ):
        yield ("logical_edges", name, kind, value, reverse)
    for name, layout in itertools.product(
        (
            "left_shift",
            "add",
            "multiply",
            "divide",
            "less",
            "equal",
            "floor_divide",
            "remainder",
            "power",
        ),
        ("wide", "zero", "overlap", "special", "stepped", "empty"),
    ):
        if name == "left_shift" and layout not in ("wide", "empty"):
            continue
        yield ("edge_arrays", name, layout)
    for name, kind, target in itertools.product(
        (
            "add",
            "subtract",
            "multiply",
            "floor_divide",
            "remainder",
            "less",
            "equal",
            "left_shift",
            "right_shift",
        ),
        ("int", "float", "bool"),
        ("allocate", "output", "overlap"),
    ):
        if kind == "bool" and name not in ("add", "multiply", "less", "equal"):
            continue
        if kind != "int" and name in ("left_shift", "right_shift"):
            continue
        yield ("sequence_inputs", name, kind, target)
    for layout in (
        "wide",
        "empty",
        "floor",
        "divide",
        "compare",
        "int",
        "shift",
        "sign",
        "mod",
        "shifted",
        "comparison",
        "bool",
        "width",
    ):
        yield ("special_output", layout)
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


def same_operand(call, name, layout):
    import nvarray as nv

    x = np.arange(51.0, dtype=float).reshape(17, 3) - 23.0
    if layout == "short":
        x = x[0]
    elif layout == "nan":
        x[7, 1] = np.nan
    elif layout == "integer":
        x = x.astype("i8")
    elif layout == "empty":
        x = x[:0]
    a = nv.asarray(x, copy=True)
    if layout == "step":
        x, a = x[:, ::2], a[:, ::2]
    actual = call(getattr(nv, name), a, a)
    expected = getattr(np, name)(x, x)
    if name == "array_equal":
        assert actual is bool(expected)
    else:
        np.testing.assert_array_equal(actual, expected, strict=True)
        if name in ("fmax", "fmin", "copysign"):
            assert not np.shares_memory(np.asarray(actual), np.asarray(a))


def nonfinite_close(call, equal):
    import nvarray as nv

    x = np.array([np.nan, -np.inf, 0.0, np.inf, 1.0])[:, None]
    y = np.array([0.0, np.nan, np.inf, 3.0])[None, :]
    actual = call(nv.isclose, nv.asarray(x), nv.asarray(y), equal_nan=equal)
    np.testing.assert_array_equal(
        actual, np.isclose(x, y, equal_nan=equal), strict=True
    )


def extreme_destination(call, name, layout):
    import nvarray as nv

    x = np.arange(51.0, dtype=float).reshape(17, 3) - 20.0
    if layout == "empty":
        x = x[:0]
    if layout == "signed-zero":
        x = np.array([-0.0, 0.0])[:, None]
        y = np.array([0.0, -0.0])[None, :]
    elif layout in ("row", "broadcast"):
        y = x
        x = np.array([2.0])
    else:
        y = x
    a = nv.asarray(x, copy=True)
    b = a if x is y else nv.asarray(y, copy=True)
    expected = getattr(np, name)(x, y)
    target = nv.zeros(expected.shape)
    if layout == "self":
        target = a
    if layout in ("none", "broadcast"):
        target = None
    actual = call(getattr(nv, name), a, b, out=(target,))
    if target is not None:
        assert actual is target
    np.testing.assert_array_equal(actual, expected, strict=True)
    if layout == "signed-zero":
        if name != "copysign":
            # nvarray explicitly orders negative zero below positive zero.
            negative = np.logical_or if name == "fmin" else np.logical_and
            expected = np.copysign(
                expected, np.where(negative(np.signbit(x), np.signbit(y)), -1.0, 1.0)
            )
        np.testing.assert_array_equal(np.signbit(actual), np.signbit(expected))


def ordered_output(call, name, layout):
    import nvarray as nv

    x = np.arange(1.0, 52.0).reshape(3, 17)
    a = (derived(x) if layout == "subclass" else nv.asarray(x, copy=True)).T
    b = nv.asarray(x + 3, copy=True).T
    args = (a,) if name == "square" else (a, b)
    expected = getattr(np, name)(*((x.T,) if name == "square" else (x.T, (x + 3).T)))
    storage = np.full(x.shape, -21.0)
    out = nv.asarray(
        memoryview(storage).toreadonly() if layout == "readonly" else storage,
        copy=False,
    ).T
    kwargs = dict(order="K", out=(out,))
    if layout == "order-type":

        class Order(str):
            pass

        kwargs["order"] = Order("C")
    if layout == "invalid":
        kwargs["order"] = "bad"
    if layout in ("invalid", "readonly"):
        with pytest.raises((ValueError, TypeError, BufferError)):
            call(getattr(nv, name), *args, **kwargs)
        assert np.all(storage == -21.0)
        return
    if layout == "safe":
        kwargs["casting"] = "safe"
    if layout in ("none", "tuple"):
        kwargs["out"] = (None if layout == "none" else out,)
    actual = call(getattr(nv, name), *args, **kwargs)
    if layout != "none":
        assert actual is out
        np.testing.assert_array_equal(storage, expected.T, strict=True)
    np.testing.assert_array_equal(actual, expected, strict=True)


def vector_axes(call, layout):
    import nvarray as nv

    class Axes(list):
        pass

    class Index:
        def __index__(self):
            return 0

    x = np.arange(1.0, 52.0).reshape(17, 3)
    if layout in ("keep", "integer", "bool"):
        x = x[0].astype({"keep": float, "integer": "i8", "bool": bool}[layout])
    if layout == "large":
        x[9, 1] = 1e110
    a = nv.asarray(x, copy=True)
    invalid = {
        "scalar": (ValueError, {}),
        "tuple": (TypeError, dict(axes=(-1, -1))),
        "length": (ValueError, dict(axes=[-1])),
        "bounds": (ValueError, dict(axes=[-1, -1, (2,)], keepdims=True)),
    }
    if layout in invalid:
        error, kw = invalid[layout]
        with pytest.raises(error):
            call(nv.vecdot, 1.0 if layout == "scalar" else a, a, **kw)
        return
    options = {
        "list": dict(axes=Axes([(-1,), (-1,), ()])),
        "index": dict(axes=[-1, -1, Index()], keepdims=True),
        "keep": dict(axis=Index(), keepdims=True),
        "none": dict(out=(None,)),
    }
    actual = call(nv.vecdot, a, a, **options.get(layout, {}))
    expected = np.vecdot(x, x)
    if layout == "index":
        expected = expected[None, :]
    elif layout == "keep":
        expected = np.array([expected])
    np.testing.assert_array_equal(actual, expected)


def quotient_pair(call, layout):
    import nvarray as nv

    x = np.arange(-9.0, 10.0)
    y = 3.0
    kw = {}
    if layout == "short":
        x, y = np.array([1.0, 2.0, -3.0]), np.array([0.0, np.nan, 2.0])
    elif layout == "overflow":
        x, y = x.astype("i8"), 2**76
    elif layout == "wide":
        y = 2**76
    elif layout == "array":
        y = x**2 + 1.0
    elif layout == "casting":
        kw["casting"] = "safe"
    a = nv.asarray(x, copy=True)
    b = nv.asarray(y, copy=True) if isinstance(y, np.ndarray) else y
    out = nv.zeros(x.shape)
    targets = {
        "pair": (out, nv.zeros(x.shape)),
        "missing": (None, None),
        "quotient": (out, None),
        "remainder": (None, out),
        "array": (None, out),
        "invalid": (out,),
        "overlap": (out, out),
    }
    if layout == "overlap":
        out = nv.zeros((2, len(x)))
        targets["overlap"] = (out, out)
    if layout in targets:
        kw["out"] = targets[layout]
    if layout in ("overflow", "invalid", "overlap"):
        with pytest.raises(
            {"overflow": OverflowError, "invalid": TypeError, "overlap": ValueError}[
                layout
            ]
        ):
            call(nv.divmod, a, b, **kw)
        assert not np.any(out)
        return
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = np.divmod(x, float(y) if layout == "wide" else y)
        actual = call(nv.divmod, a, b, **kw)
    for result, ref, destination in zip(
        actual, expected, kw.get("out", (None, None)), strict=True
    ):
        if destination is not None:
            assert result is destination
        np.testing.assert_array_equal(result, ref, strict=True)


def inplace_integer(call, name, value, n):
    import operator
    import nvarray as nv

    x = np.arange(n, dtype="i8") - 3
    a = nv.asarray(x, copy=True)
    fn = getattr(operator, name)
    if value < 0:
        with pytest.raises(ValueError):
            call(fn, a, value)
    else:
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", RuntimeWarning)
            fn(x, value)
            assert call(fn, a, value) is a
    np.testing.assert_array_equal(a, x, strict=True)


def uniform_truth(call, layout, storage, truth):
    import nvarray as nv

    x = np.arange(129.0 if layout != "step" else 258.0).reshape(43, -1) % 7
    x[12, 0] = np.nan
    a = nv.asarray(x, copy=True)
    if layout == "backwards":
        x, a = x[::-1, ::-1], a[::-1, ::-1]
    elif layout == "step":
        x, a = x[:, ::2], a[:, ::2]
    y = np.full(3, 3 if truth else 0, dtype="i8")
    b = nv.asarray(y, copy=True)
    width = {"packed": 3, "step": 6, "holes": 7}[storage]
    owner = np.ones((43, width), dtype=bool)
    expected = owner.copy()
    parent = nv.asarray(owner, copy=False)
    out = parent if width == 3 else parent[:, :6:2]
    (expected if width == 3 else expected[:, :6:2])[...] = np.logical_xor(x, y)
    assert call(nv.logical_xor, a, b, out=out) is out
    np.testing.assert_array_equal(owner, expected, strict=True)


def float_extreme(call, name, layout):
    import nvarray as nv

    x = np.arange(17.0) - 8.0
    if layout == "empty":
        x = x[:0]
    elif layout == "short":
        x = x[:3]
    elif layout == "snan":
        x.view("u8")[10] = 0x7FF0000000000001
    a = nv.asarray(x, copy=True)
    y, b = x, a
    if layout == "empty":
        b = nv.asarray(x, copy=True)
    elif layout == "tail":
        x, a = x[::2, None], a[::2, None]
        y = b = 2.0
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(x, y)
        actual = call(getattr(nv, name), a, b)
    np.testing.assert_array_equal(actual, expected, strict=True)
    assert not np.shares_memory(np.asarray(actual), np.asarray(a))


def order_scalar(call, name, layout):
    import nvarray as nv

    x = np.arange(1.0, 52.0).reshape(3, 17)
    a = nv.asarray(x, copy=True)
    scalar_left = layout in ("left", "reverse")
    x = x.T if layout in ("left", "right") else x
    a = a.T if layout in ("left", "right") else a
    args = (2.0, a) if scalar_left else (a, 2.0)
    expected = getattr(np, name)(*((2.0, x) if scalar_left else (x, 2.0)))
    out = nv.zeros(x.shape) if layout in ("left", "right") else None
    actual = call(getattr(nv, name), *args, order="K", out=(out,))
    if out is not None:
        assert actual is out
    np.testing.assert_array_equal(actual, expected, strict=True)


def mixed_output(call, name, kinds, layout):
    """Cross exact-type, ownership, empty, and same-storage checks independently."""
    import nvarray as nv

    rows = 0 if layout.startswith("empty") else 17
    x = (np.arange(rows * 5).reshape(rows, 5) % 7 - 3).astype(
        {"b": bool, "f": float, "i": int}[kinds[0]]
    )
    y = ((np.arange(rows * 5).reshape(rows, 5) + 3) % 5).astype(
        {"b": bool, "f": float, "i": int}[kinds[1]]
    )
    if layout.endswith("row"):
        y = np.resize(y, (1, 5))
    expected = getattr(np, name)(x, y)
    a, b = (
        nv.asarray(z, copy=False) if layout == "borrowed" else derived(z)
        for z in (x, y)
    )
    out = derived(np.zeros_like(expected))
    if layout == "shift":
        index = kinds.index("f")
        source = (x, y)[index]
        parent = derived(np.append(source.ravel(), -1.0))
        if index:
            b = parent[:-1].reshape(source.shape)
        else:
            a = parent[:-1].reshape(source.shape)
        out = parent[1:].reshape(source.shape)
    assert call(getattr(nv, name), a, b, out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)
    if layout == "shift":
        assert parent[0] == source[0, 0]
    else:
        np.testing.assert_array_equal(a, x, strict=True)
        np.testing.assert_array_equal(b, y, strict=True)


def overlapping_output(call, name, layout, other):
    """Check every destination byte, including holes and both ends of overlapping views."""
    import nvarray as nv

    shape = (
        (17, 5) if layout.startswith("matrix") else (0,) if layout == "empty" else (85,)
    )
    n = int(np.prod(shape))
    raw = np.arange(1, 2 * n + 3, dtype=float)
    parent = derived(raw)
    src = (
        slice(0, 2 * n, 2)
        if layout in ("step", "matrix-step", "empty")
        else slice(0, n)
    )
    dst = (
        slice(n - 1, None, -1)
        if layout == "reverse"
        else (
            slice(1, 2 * n + 1, 2)
            if layout in ("matrix", "vector-step")
            else slice(1, n + 1)
        )
    )
    x = raw[src].copy().reshape(shape)
    a, out = parent[src], parent[dst]
    if len(shape) == 2:
        if layout == "matrix":
            a = a.reshape(shape)
            out = parent[1 : 2 * n + 1].reshape(17, 10)[:, ::2]
        else:
            a = parent[: 2 * n].reshape(17, 10)[:, ::2]
            out = out.reshape(shape)
    if n:
        assert np.shares_memory(np.asarray(out), np.asarray(parent))
        assert np.shares_memory(np.asarray(a), np.asarray(parent))
    if other == "array":
        y = np.full(shape, 2.0)
        b = derived(y)
    else:
        b = y = -0.0 if other == "zero" else 2.5
    with np.errstate(all="ignore"):
        raw[dst] = getattr(np, name)(x, y).ravel()
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        assert call(getattr(nv, name), a, b, out=out) is out
    assert [e.category for e in events] == (
        [RuntimeWarning] if name == "divide" and other == "zero" and n else []
    )
    np.testing.assert_array_equal(parent, raw, strict=True)
    np.testing.assert_array_equal(np.signbit(parent), np.signbit(raw))


def logical_outer(call, name, width, reverse):
    """Include each short-row tail and both positions of the repeated column."""
    import nvarray as nv

    x = (np.arange(2049.0) % 3).reshape(-1, 1)
    y = (np.arange(width, dtype=float) % 2).reshape(1, -1)
    x[::31] = np.nan
    if reverse:
        x, y = y, x
    a, b = (nv.asarray(z, copy=True) for z in (x, y))
    actual = call(getattr(nv, name), a, b)
    np.testing.assert_array_equal(actual, getattr(np, name)(x, y), strict=True)


def integer_edges(call, name, layout, reverse):
    import nvarray as nv

    rows = 0 if layout == "empty" else 17
    x = np.resize(np.array([-(2**63), 3, 7, 2, -5], dtype=np.int64), (rows, 5))
    y = np.resize(
        np.array(
            [-1, 0, 3, 1, 2] if name != "power" else [2, 1, 3, 0, 1], dtype=np.int64
        ),
        (rows, 5),
    )
    if reverse:
        x, y = y, x
        if name == "power":
            y = y % 4
    if layout == "column":
        x = x[:, :1].copy()
    a, b = derived(x), derived(y)
    if layout == "stepped":
        a, b, x, y = a[:, ::2], b[:, ::2], x[:, ::2], y[:, ::2]
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(x, y)
    out = a if layout == "alias" else derived(np.zeros_like(expected))
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        assert call(getattr(nv, name), a, b, out=out) is out
    assert all(e.category is RuntimeWarning for e in events)
    np.testing.assert_array_equal(out, expected, strict=True)
    np.testing.assert_array_equal(b, y, strict=True)


def binary_layout(call, name, dtype, layout):
    import nvarray as nv

    kind = int if dtype == "int" else float
    x = (np.arange(33 * 6).reshape(33, 6) % 7 + 1).astype(kind)
    y = (np.arange(33 * 6).reshape(33, 6) % 4 + 1).astype(kind)
    if layout == "repeat":
        x = x[:, :3].copy()
        x[0, 0] = -(2**63)
        y = np.array([[2, 1, 0]] if name == "power" else [[-1, 1, 0]], dtype=kind)
    if layout.startswith("empty"):
        x, y = x[:0], y[:0]
    a, b = derived(x), derived(y)
    if layout in ("noncontiguous", "empty-step"):
        a, b, x, y = a[:, ::2], b[:, ::2], x[:, ::2], y[:, ::2]
    elif layout in ("offset", "zero"):
        a, b, x, y = a.ravel()[1::2], b.ravel()[1::2], x.ravel()[1::2], y.ravel()[1::2]
    if layout == "empty-left":
        x = a = kind(2)
    elif layout == "empty-right":
        y = b = kind(2)
    elif layout == "zero":
        y = b = -0.0
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(x, y)
    kwargs = {}
    if layout == "reuse":
        parent = derived(np.zeros((33, 12), dtype=expected.dtype))
        kwargs["out"] = parent[:, ::2]
    if layout in ("zero", "repeat"):
        kwargs["out"] = derived(np.zeros_like(expected))
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        actual = call(getattr(nv, name), a, b, **kwargs)
    assert all(e.category is RuntimeWarning for e in events)
    if kwargs:
        assert actual is kwargs["out"]
    if layout == "reuse":
        np.testing.assert_array_equal(parent[:, 1::2], 0)
    np.testing.assert_array_equal(actual, expected, strict=True)


def divide_holes(call, layout):
    """Overlapping bounds alone cannot decide whether an output will clobber its source."""
    import nvarray as nv

    n = 1 if layout == "singleton" else 17
    raw = np.arange(1, (n + 1) * n + 1, dtype=float)
    parent = derived(raw)
    src = slice(
        0 if layout in ("singleton", "partial") else 1,
        n if layout in ("singleton", "partial") else n + 1,
    )
    out = parent[:: n + 1]
    a, b = parent[src], derived(np.arange(2, n + 2, dtype=float))
    x, y = raw[src], np.arange(2, n + 2, dtype=float)
    if layout == "right":
        a, b, x, y = b, a, y, x
    expected = raw.copy()
    expected[:: n + 1] = x / y
    assert np.shares_memory(parent, out)
    assert np.shares_memory(out, parent[src]) == (layout in ("singleton", "partial"))
    assert call(nv.divide, a, b, out=out) is out
    np.testing.assert_array_equal(parent, expected, strict=True)


def column_transfer(call, name, kind, rows, width, option):
    """Run a single transfer with independent source planes and stable output sentinels."""
    import nvarray as nv

    shape = (rows, width) if name == "matrix" else (rows, 3, width)
    dtype = {"int": int, "float": float, "bool": bool}[kind]
    x, y = [
        ((np.arange(np.prod(shape)) + start) % 7)
        .astype(dtype)
        .reshape(shape, order="F")
        for start in (0, 3)
    ]
    a = nv.asarray(x, copy=False)
    if name == "where":
        mask = np.arange(width) % 2 == 0
        scalar = dtype(1)
        left, right = (a, scalar) if option else (scalar, a)
        expected = np.where(mask, x, scalar) if option else np.where(mask, scalar, x)
        actual = call(nv.where, nv.asarray(mask), left, right)
    elif name in ("ordered", "ordered-reverse"):
        if name == "ordered-reverse":
            y = y[::-1]
        expected = np.stack((x, y), axis=option)
        actual = call(nv.stack, (a, nv.asarray(y, copy=False)), axis=option)
        assert actual.strides == expected.strides
    else:
        expected = np.stack((x, y), axis=option)
        out = nv.empty(expected.shape, dtype=dtype)
        actual = call(nv.stack, (a, nv.asarray(y, copy=False)), axis=option, out=out)
        assert actual is out
    np.testing.assert_array_equal(actual, expected, strict=True)
    assert actual.tobytes() == expected.tobytes()


def integer_ratio(call, size, mode, reverse):
    import nvarray as nv

    x = np.resize(np.array([2, 4, -3, 5, 7], dtype=np.int64), size)
    if mode == "random":
        x = np.random.default_rng(841).integers(1, 2**61, size=size, dtype=np.int64)
    elif mode == "interior":
        x[size // 2] = -13
    elif mode == "zero":
        x[::5] = 0
    a = nv.asarray(x, copy=True)
    scalar = 0 if mode == "zero" and not reverse else 17
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        actual = call(nv.divide, scalar, a) if reverse else call(nv.divide, a, scalar)
    with warnings.catch_warnings(record=True) as wanted, np.errstate(all="warn"):
        warnings.simplefilter("always")
        expected = scalar / x if reverse else x / scalar
    assert [m.category for m in events] == [m.category for m in wanted]
    np.testing.assert_array_equal(actual, expected, strict=True)
    np.testing.assert_array_equal(a, x, strict=True)


def scalar_edges(call, name, kind, layout):
    import nvarray as nv

    dtype = int if kind == "int" else float
    if layout == "empty-vector":
        x = np.empty((0,), dtype=dtype)
        a, b = nv.empty(0, dtype=dtype), nv.empty(0, dtype=dtype)
        y = x
    else:
        x = (np.arange(17 * 6).reshape(17, 6) % 4 + 1).astype(dtype)
        a = derived(x)
        b = y = dtype(2)
        if layout in ("empty-rows", "reverse", "trailing", "step"):
            a, x = a[::2], x[::2]
            if layout == "empty-rows":
                a, x = a[:0, ::2], x[:0, ::2]
            elif layout == "trailing":
                x = x[..., None]
                a = a[..., None]
                b = derived(x)
                y = x
            elif layout == "reverse":
                a, b, x, y = b, a, y, x
    expected = getattr(np, name)(x, y)
    kwargs = {}
    if layout == "alias":
        backing = derived(np.append(x.ravel(), 0).astype(dtype))
        a = backing[:-1].reshape(x.shape)
        if dtype == expected.dtype:
            kwargs["out"] = backing[1:].reshape(x.shape)
    if layout in ("step", "in-place"):
        kwargs["out"] = (
            a if expected.dtype == x.dtype else derived(np.zeros_like(expected))
        )
    if layout == "trailing":
        kwargs["out"] = derived(np.zeros_like(expected))
    actual = call(getattr(nv, name), a, b, **kwargs)
    if kwargs:
        assert actual is kwargs["out"]
    np.testing.assert_array_equal(actual, expected, strict=True)


def bitwise_rows(call, name, kind, mode):
    import nvarray as nv

    dtype = int if kind == "int" else bool
    x = (np.arange(33 * 6).reshape(33, 6) % 5).astype(dtype)
    a = derived(x)
    y = b = dtype(3)
    kwargs = {}
    if mode == "reuse":
        kwargs["out"] = derived(np.empty_like(x))
    elif mode == "shift":
        parent = derived(np.append(x.ravel(), 0).astype(dtype))
        a = parent[:-1].reshape(x.shape)
        kwargs["out"] = parent[1:].reshape(x.shape)
    elif mode == "pair":
        y = x.copy()
        b = derived(y)
        kwargs["out"] = derived(np.zeros_like(x))
    else:
        a, x = a[::2], x[::2]
        if mode == "empty":
            a, x = a[:, :0], x[:, :0]
        if mode == "scalar":
            a, x = a[:, ::2], x[:, ::2]
            kwargs["out"] = (derived(np.zeros_like(x)),)
    expected = getattr(np, name)(x, y)
    actual = call(getattr(nv, name), a, b, **kwargs)
    np.testing.assert_array_equal(actual, expected, strict=True)


def logical_edges(call, name, kind, value, reverse):
    import nvarray as nv
    import struct

    dtype = {"int": int, "float": float, "bool": bool}[kind]
    x = np.resize(np.array([0, 1, 0, 3], dtype=dtype), 67)
    y = {
        "signaling": struct.unpack(">d", bytes.fromhex("7ff0000000000001"))[0],
        "wide": 2**63,
        "odd": -(2**53 + 1),
        "zero": 0,
    }[value]
    a = nv.asarray(x, copy=True)
    x_truth = x != 0
    y_truth = value != "zero"
    expected = getattr(np, name)(x_truth, y_truth)
    args = (y, a) if reverse else (a, y)
    if value == "wide":
        with pytest.raises(OverflowError):
            call(getattr(nv, name), *args)
        return
    actual = call(getattr(nv, name), *args)
    np.testing.assert_array_equal(actual, expected, strict=True)


def edge_arrays(call, name, layout):
    import nvarray as nv

    x = np.resize(np.array([-(2**63), 1, 2, -3, 5], dtype=np.int64), (17, 5))
    y = np.full(
        x.shape, -1 if name not in ("power", "left_shift") else 2, dtype=np.int64
    )
    if layout == "special":
        x = x.astype(float)
        x[0, 0] = np.nan
        y = float("nan")
    if layout == "empty":
        x, y = x[:0], y[:0]
    if layout == "zero":
        y = 0
    a = derived(x)
    b = derived(y) if isinstance(y, np.ndarray) else y
    if layout == "wide":
        a = a.ravel()
        x = x.ravel()
        if name == "left_shift":
            with pytest.raises(OverflowError):
                call(nv.left_shift, 2**65, nv.asarray(np.arange(17), copy=True))
            return
        if name in ("add", "multiply", "floor_divide", "power", "remainder"):
            with pytest.raises(OverflowError):
                call(getattr(nv, name), a, 2**65)
            return
        a = derived(x.astype(float))
        x = x.astype(float)
        b = 2**65
        y = float(b)
    if layout == "stepped":
        a, x, b, y = a[:, ::2], x[:, ::2], b[:, ::2], y[:, ::2]
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(x, y)
    kwargs = {}
    if layout in ("zero", "special", "stepped", "overlap"):
        kwargs["out"] = derived(np.zeros_like(expected))
        if layout == "overlap" and expected.dtype == x.dtype:
            parent = derived(np.append(x.ravel(), 0))
            a = parent[:-1].reshape(x.shape)
            kwargs["out"] = parent[1:].reshape(x.shape)
        elif layout == "stepped":
            kwargs["out"] = derived(np.repeat(expected, 2, axis=-1))[:, ::2]
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        actual = call(getattr(nv, name), a, b, **kwargs)
    assert all(w.category is RuntimeWarning for w in events)
    if kwargs:
        assert actual is kwargs["out"]
    np.testing.assert_array_equal(actual, expected, strict=True)


def sequence_inputs(call, name, kind, target):
    """Use ordinary integer/float/bool lists, with known Python conversion costs."""
    import nvarray as nv

    dtype = {"int": int, "bool": bool, "float": float}[kind]
    left = [[dtype(7), dtype(0)], [dtype(1), dtype(2)]]
    right = [[dtype(1), dtype(2)], [dtype(2), dtype(1)]]
    if name in ("floor_divide", "remainder"):
        left[0][0] = dtype(-(2**63))
        right[0][0] = dtype(-1)
    x, y = np.array(left), np.array(right)
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(x, y)
    # Boolean nested lists require Python-level writes at ingestion.
    # Isolate the array operation from those eight writes.
    a, b = (derived(x), derived(y)) if kind == "bool" else (left, right)
    kwargs = {}
    if target != "allocate":
        a, b = derived(x), derived(y)
        out = derived(np.zeros_like(expected))
        if target == "overlap":
            if expected.dtype == x.dtype:
                raw = derived(np.append(x.ravel(), dtype(0)))
                a = raw[:-1].reshape(x.shape)
                out = raw[1:].reshape(expected.shape)
            else:
                out = derived(np.zeros((2, 4), dtype=expected.dtype))[:, ::2]
        kwargs["out"] = out
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        actual = call(getattr(nv, name), a, b, **kwargs)
    if kwargs:
        assert actual is kwargs["out"]
    assert all(e.category is RuntimeWarning for e in events)
    np.testing.assert_array_equal(actual, expected, strict=True)


def special_output(call, layout):
    import nvarray as nv

    x = np.resize(np.array([-(2**63), 0, 7, -5, 8], dtype=np.int64), (17, 5))
    if layout == "width":
        x = x.astype(float)
        actual = call(nv.logical_not, nv.asarray(x, copy=True))
        np.testing.assert_array_equal(actual, np.logical_not(x), strict=True)
        return
    if layout == "comparison":
        # A list and a sliced array bypass the two-array shortcut.
        a = derived(x)[:, ::2]
        b = [[-1, 0, 4]] * 17
        actual = call(nv.less, a, b)
        np.testing.assert_array_equal(actual, np.less(x[:, ::2], b), strict=True)
        return
    if layout == "shifted":
        parent = derived(x.ravel())
        expected = x.ravel().copy()
        expected[1:44] = expected[::2] * 3
        out = parent[1:44]
        assert call(nv.multiply, parent[::2], 3, out=out) is out
        np.testing.assert_array_equal(parent, expected, strict=True)
        return
    if layout == "wide":
        x = x.astype(float)
        name, scalar = "add", 2**67
    elif layout == "floor":
        name, scalar = "floor_divide", -1
    elif layout == "shift":
        name, scalar = "right_shift", 2
    elif layout in ("bool", "compare"):
        x = x.astype(bool)
        name, scalar = "less", True
    elif layout in ("empty", "divide"):
        x = x.astype(float)
        name, scalar = "subtract", 1.0
    elif layout in ("sign", "mod"):
        name, scalar = ("floor_divide" if layout == "sign" else "remainder"), -1
    else:
        name, scalar = "multiply", -1
    a = derived(x)
    if layout in ("int", "sign", "mod", "divide", "empty"):
        x, a = x[:, ::2], a[:, ::2]
        if layout == "empty":
            x, a = x[:0], a[:0]
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(x, float(scalar) if layout == "wide" else scalar)
    out = (
        a
        if layout in ("compare", "sign", "mod", "int")
        else derived(np.zeros_like(expected))
    )
    with warnings.catch_warnings(record=True) as events:
        warnings.simplefilter("always")
        assert call(getattr(nv, name), a, scalar, out=out) is out
    assert all(e.category is RuntimeWarning for e in events)
    np.testing.assert_array_equal(out, expected, strict=True)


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
        same_operand,
        nonfinite_close,
        extreme_destination,
        ordered_output,
        vector_axes,
        quotient_pair,
        inplace_integer,
        uniform_truth,
        float_extreme,
        order_scalar,
        binary,
        sequence_inputs,
        special_output,
        scalar_edges,
        bitwise_rows,
        logical_edges,
        edge_arrays,
        divide_holes,
        integer_ratio,
        column_transfer,
        binary_layout,
        mixed_output,
        overlapping_output,
        logical_outer,
        integer_edges,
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
