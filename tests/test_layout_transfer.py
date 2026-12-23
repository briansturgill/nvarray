"""Exercise storage order, selection, and scalar integer true division."""

import warnings

import numpy as np
import pytest

import nvarray as nv


def columns(shape, dtype, start):
    values = np.arange(start, start + np.prod(shape), dtype=np.int64)
    if dtype is bool:
        values = np.resize(
            np.array([0, 1, 127, 128, 255], dtype=np.uint8), values.size + start
        )[start:].view(bool)
    elif dtype is float:
        values = (values - 11) / 7.0
        values.view(np.uint64)[::13] = 0x8000000000000000
        values.view(np.uint64)[1::19] = 0x7FF80000000000AB
    else:
        values[::17] = -(2**63)
        values[2::13] = 2**63 - 1
    return values.reshape(shape, order="F")


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("rows", [31, 32, 33, 127, 128, 129, 257])
@pytest.mark.parametrize("width", [2, 3, 4, 5, 8, 9, 15, 16, 17])
def test_repeated_mask_columns(dtype, rows, width):
    # A reversed, stepped mask with padding ensures that byte truth and
    # negative condition strides are independent of the data layout.
    raw = columns((rows, 3, width), dtype, 2)
    before = raw.tobytes()
    src = nv.asarray(raw, copy=False)
    mask = np.resize(np.array([2, 0, 128, 1, 0], dtype=np.uint8), 2 * width).view(bool)
    bits = nv.asarray(mask, copy=False)[::-2]
    other = {bool: True, int: -14, float: -0.0}[dtype]
    for first in (False, True):
        operands = (src, other) if first else (other, src)
        expected = (
            np.where(mask[::-2], raw, other)
            if first
            else np.where(mask[::-2], other, raw)
        )
        actual = nv.where(bits, *operands)
        np.testing.assert_array_equal(actual, expected, strict=True)
        assert actual.tobytes() == expected.tobytes()
        assert actual.strides == np.ascontiguousarray(expected).strides
    assert src.tobytes() == before


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("rows", [31, 32, 33, 129])
@pytest.mark.parametrize(
    "trailing",
    [(1,), (2,), (3,), (7,), (1, 3), (3, 1), (3, 5), (2, 8), (2, 9), (5, 17)],
)
def test_stack_two_column_sources(dtype, rows, trailing):
    shape = (rows, *trailing)
    arrays = [columns(shape, dtype, i) for i in (2, 7)]
    originals = [a.tobytes() for a in arrays]
    items = [nv.asarray(a, copy=False) for a in arrays]
    values = [a.view(np.uint8) != 0 for a in arrays] if dtype is bool else arrays
    for axis in range(len(shape) + 1):
        expected = np.stack(values, axis=axis)
        actual = nv.stack(items, axis=axis)
        assert actual.strides == expected.strides
        assert actual.tobytes() == expected.tobytes()
        parent = nv.full(expected.size + 2, 1, dtype=dtype)
        out = parent[1:-1].reshape(expected.shape)
        assert nv.stack(items, axis=axis - len(shape) - 1, out=out) is out
        assert out.tobytes() == expected.tobytes()
        assert parent[0] == parent[-1] == 1
    assert [a.tobytes() for a in arrays] == originals


@pytest.mark.parametrize("axis", range(4))
@pytest.mark.parametrize("dtype", [bool, int, float])
def test_stack_columns_alias(dtype, axis):
    shape = (33, 3, 5)
    a, b = [columns(shape, dtype, i) for i in (1, 3)]
    raw = np.concatenate([a.ravel(order="F"), b.ravel(order="F")])
    backing = nv.asarray(raw, copy=True)
    parts = [
        backing[start : start + a.size].reshape(shape[::-1]).T for start in (0, a.size)
    ]
    expected = np.stack((a, b), axis=axis)
    out = backing.reshape(expected.shape)
    assert nv.stack(parts, axis=axis, out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)


@pytest.mark.parametrize("size", [0, 1, 3, 17, 31, 32, 33, 513, 3072])
@pytest.mark.parametrize(
    "scalar", [17, True, -5.5, 0, -0.0, float("inf"), float("nan")]
)
@pytest.mark.parametrize("zero", [False, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_integer_scalar_divide(size, scalar, zero, reverse):
    x = np.resize(
        np.array([1, -1, 3, -(2**63), 2**63 - 1, 2**53 + 1, 7], dtype=np.int64), size
    )
    if zero and size:
        x[-1] = 0
    if size == 3072:
        x = x.reshape(48, 64)
    a = nv.asarray(x, copy=True)
    expected_args = (scalar, x) if reverse else (x, scalar)
    actual_args = (scalar, a) if reverse else (a, scalar)
    with warnings.catch_warnings(record=True) as messages, np.errstate(all="warn"):
        warnings.simplefilter("always")
        expected = np.divide(*expected_args)
        expected_warnings = [m.category for m in messages]
        for op in (nv.divide, lambda l, r: l / r):
            messages.clear()
            actual = op(*actual_args)
            assert [m.category for m in messages] == expected_warnings
            np.testing.assert_array_equal(actual, expected, strict=True)
            finite = ~np.isnan(expected)
            np.testing.assert_array_equal(
                np.signbit(np.asarray(actual)[finite]), np.signbit(expected[finite])
            )
    assert a.tobytes() == x.tobytes()


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("width", range(1, 35))
def test_stack_plane_boundaries(dtype, width):
    # Include the short-row switch, partially overlapping byte tiles,
    # and the first two widths above the column plan's capacity.
    arrays = [columns((47, width), dtype, start) for start in (1, 4)]
    items = tuple(nv.asarray(a, copy=False) for a in arrays)
    expected_inputs = (
        [a.view(np.uint8) != 0 for a in arrays] if dtype is bool else arrays
    )
    for axis in (0, 1, 2):
        expected = np.stack(expected_inputs, axis=axis)
        guard = nv.full(expected.size + 2, 1, dtype=dtype)
        out = guard[1:-1].reshape(expected.shape)
        assert nv.stack(items, axis=axis, out=out) is out
        assert out.tobytes() == expected.tobytes()
        assert guard[0] == guard[-1] == 1


@pytest.mark.parametrize("size", [511, 512, 513, 4097])
@pytest.mark.parametrize("period", [1, 5, 13, 63, 64, 65])
@pytest.mark.parametrize("change", ["exact", "middle", "zero", "random"])
def test_division_checks_entire_period(size, period, change):
    rng = np.random.default_rng(431)
    raw = rng.integers(-(2**63), 2**63 - 1, size=size + 1, dtype=np.int64)
    x = raw[1:]
    if change != "random":
        x[:] = np.resize(x[:period], size)
    if change == "middle":
        x[size // 2] = 7
    if change == "zero":
        x[period - 1 :: period] = 0
    source = nv.asarray(raw, copy=True)[1:]
    for reverse in (False, True):
        args = (17, source) if reverse else (source, 17)
        with warnings.catch_warnings(record=True) as messages:
            warnings.simplefilter("always")
            actual = nv.divide(*args)
        want = [RuntimeWarning] if reverse and change == "zero" else []
        assert [m.category for m in messages] == want
        with np.errstate(all="ignore"):
            expected = 17 / x if reverse else x / 17
        assert actual.tobytes() == expected.tobytes()
    assert source.tobytes() == x.tobytes()


@pytest.mark.parametrize("reverse", [True, False])
def test_borrowed_divisor_mutation_between_calls(reverse):
    raw = np.resize(np.array([4, 3, -7], dtype=np.int64), 3072)
    a = nv.asarray(raw, copy=False)
    for value in (4, -11, 4):
        raw[1536] = value
        actual = 17 / a if reverse else a / 17
        expected = 17 / raw if reverse else raw / 17
        np.testing.assert_array_equal(actual, expected, strict=True)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("count", [1, 2, 3, 4])
@pytest.mark.parametrize(
    "shape",
    [(0,), (0, 3), (3, 4, 0), (2, 3), (1, 3, 4), (4, 1, 3), (4, 3, 1), (4, 3, 5)],
)
def test_stack_allocated_order(shape, count, dtype):
    sources = [
        np.asfortranarray((np.arange(np.prod(shape)).reshape(shape) + i).astype(dtype))
        for i in range(count)
    ]
    items = tuple(nv.asarray(x, copy=False) for x in sources)
    for axis in range(len(shape) + 1):
        expected = np.stack(sources, axis=axis)
        actual = nv.stack(items, axis=axis)
        assert actual.strides == expected.strides
        np.testing.assert_array_equal(actual, expected, strict=True)
        assert actual.tobytes() == expected.tobytes()
        for src in sources:
            assert not np.shares_memory(np.asarray(actual), src)
        if expected.size:
            assert np.asarray(actual).flags.c_contiguous == expected.flags.c_contiguous
            if not expected.flags.c_contiguous:
                with pytest.raises(ValueError):
                    actual.reshape((-1,), copy=False)
        out = nv.empty(expected.shape, dtype=dtype)
        before = out.strides
        assert nv.stack(items, axis=axis, out=out) is out
        assert out.strides == before
        np.testing.assert_array_equal(out, expected, strict=True)


@pytest.mark.parametrize(
    "layout", ["transpose", "step", "reverse", "zero", "mixed", "tie"]
)
@pytest.mark.parametrize("axis", range(4))
@pytest.mark.parametrize("convert", [None, float, "float64"])
def test_stack_layout_consensus(layout, axis, convert):
    a = np.arange(120, dtype=np.int64).reshape(3, 8, 5).transpose(2, 0, 1)
    b = a.copy(order="K")
    if layout == "step":
        a, b = a[::2], b[::2]
    elif layout == "reverse":
        b = b[::-1, ::-1]
    elif layout == "zero":
        b = np.broadcast_to(b[:1], a.shape)
    elif layout == "mixed":
        b = b.copy(order="C")
    elif layout == "tie":
        base = np.arange(sum(a.shape), dtype=np.int64)
        b = np.lib.stride_tricks.as_strided(
            base, shape=a.shape, strides=(8, 8, 8), writeable=False
        )
    x, y = nv.asarray(a, copy=False), nv.asarray(b, copy=False)
    for src, items in [((a, b), [x, y]), ((b, a), [y, x])]:
        expected = np.stack(src, axis=axis, dtype=convert)
        actual = nv.stack(items, axis=axis - 4, dtype=convert)
        assert actual.strides == expected.strides
        np.testing.assert_array_equal(actual, expected, strict=True)
        actual = nv.stack(iter(items), axis=axis, dtype=convert)
        assert actual.strides == expected.strides
        np.testing.assert_array_equal(actual, expected, strict=True)


@pytest.mark.parametrize("axis", range(4))
@pytest.mark.parametrize("layout", ["both", "reverse", "mixed"])
def test_stack_layout_inferred_dtype(axis, layout):
    a = np.asfortranarray(np.arange(60).reshape(4, 3, 5))
    b = a.astype(float) + 0.125
    if layout == "reverse":
        b = b[::-1]
    elif layout == "mixed":
        b = b.copy(order="C")
    expected = np.stack((a, b), axis=axis)
    actual = nv.stack((nv.asarray(a), nv.asarray(b)), axis=axis)
    assert actual.strides == expected.strides
    np.testing.assert_array_equal(actual, expected, strict=True)
