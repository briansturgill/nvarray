"""Exercise storage order, selection, division and logical output layouts."""

import operator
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
        values.view(np.uint64)[1::19] = 0x7FF8000000000000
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
    values = raw.view(np.uint8) != 0 if dtype is bool else raw
    for first in (False, True):
        operands = (src, other) if first else (other, src)
        expected = (
            np.where(mask[::-2], values, other)
            if first
            else np.where(mask[::-2], other, values)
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


@pytest.mark.parametrize("shape", [(33, 1), (257, 3), (7, 13, 3), (2, 3, 5, 7)])
@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize("dtype", [bool, int])
def test_logical_dense_output_truth_bytes(shape, name, dtype):
    count = np.prod(shape)
    raw = np.resize(np.array([0, 1, 128, 2, 255, 0, 4], np.uint8), count)
    values = raw.view(bool) if dtype is bool else raw.astype(np.int64) - 1
    left = values.reshape(shape)
    right = np.roll(values, 2).reshape(shape)
    expected = getattr(np, name)(left != 0, right != 0)
    storage = np.full(count + 2, 47, np.uint8)
    out = nv.asarray(storage[1:-1].view(bool).reshape(shape), copy=False)
    assert getattr(nv, name)(nv.asarray(left), nv.asarray(right), out=out) is out
    assert storage[0] == storage[-1] == 47
    np.testing.assert_array_equal(
        storage[1:-1].reshape(shape), expected.astype(np.uint8)
    )


@pytest.mark.parametrize("name", ["divide", "logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize("shift", [-1, 0, 1])
def test_dense_output_borrowed_overlap(name, shift):
    shape = (131, 3)
    raw = np.arange(1, 396, dtype=float)
    if name == "divide":
        rhs = np.resize([-2.5, 0.5, -1.0], shape)
    else:
        raw = raw % 5 != 0
        rhs = np.resize([True, False, True], shape)
    start = 1 + shift
    source = raw[1:-1].reshape(shape)
    target = raw[start : start + source.size].reshape(shape)
    expected = raw.copy()
    expected[start : start + source.size] = getattr(np, name)(source, rhs).ravel()
    a = nv.asarray(source, copy=False)
    out = nv.asarray(target, copy=False)
    assert getattr(nv, name)(a, nv.asarray(rhs), out=out) is out
    np.testing.assert_array_equal(raw, expected)


@pytest.mark.parametrize(
    "shape",
    [(7, 3), (65, 2), (33, 3), (257, 5), (33, 6), (33, 8), (3, 11, 3)],
)
@pytest.mark.parametrize("entry", ["inplace", "left", "right"])
@pytest.mark.parametrize("column", [False, True])
def test_division_dense_buffer_aliases(shape, entry, column):
    values = np.resize([0.0, -0.0, -2.0, 3.125, 8.0, 1e-82], shape)
    divisors = np.resize(
        [-3.0, 0.25, -1.75, 1e60], (*shape[:-1], 1) if column else shape
    )
    a, b = nv.array(values), nv.array(divisors)
    if entry == "right" and column:
        with pytest.raises(ValueError):
            nv.divide(a, b, out=b)
        assert b.tobytes() == divisors.tobytes()
        return
    target = b if entry == "right" else a
    view = memoryview(target)
    if entry == "inplace":
        a /= b
        assert a is target
    else:
        assert nv.divide(a, b, out=target) is target
    assert (values / divisors).tobytes() == target.tobytes() == view.tobytes()


@pytest.mark.parametrize("rows", [7, 8, 9, 256, 257])
@pytest.mark.parametrize(
    "numerator,divisor,message",
    [
        (1.0, -0.0, "divide by zero"),
        (0.0, 0.0, "invalid"),
        (np.inf, np.inf, "invalid"),
        (np.finfo(float).max, 0.25, "overflow"),
        (32.0, np.finfo(float).tiny, "overflow"),
    ],
)
def test_column_division_warning_before_mutation(rows, numerator, divisor, message):
    data = np.full((rows, 3), 8.0)
    data[-1] = numerator
    rhs = np.full((rows, 1), -2.0)
    rhs[-1] = divisor
    a, b = nv.array(data), nv.array(rhs)
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        with pytest.raises(RuntimeWarning, match=message):
            a /= b
    assert a.tobytes() == data.tobytes()


@pytest.mark.parametrize("entry", ["inplace", "left"])
def test_column_division_borrowed_divisors_overlap(entry):
    data = np.arange(1.0, 3 * 257 + 1).reshape(-1, 3)
    divisors = data.ravel()[1:258].reshape(-1, 1)
    expected = data / divisors
    a, b = nv.asarray(data, copy=False), nv.asarray(divisors, copy=False)
    if entry == "inplace":
        a /= b
    else:
        assert nv.divide(a, b, out=a) is a
    np.testing.assert_array_equal(data, expected)


@pytest.mark.parametrize("width", [2, 3, 4, 6, 8, 17])
def test_column_division_exponent_bounds(width):
    # The fast in-place path accepts both of these limits.
    bound = np.nextafter(2.0**513, 0.0)
    data = np.resize([bound, -bound, 1.0, -0.0], (33, width))
    divisors = np.resize([2.0**-511, -(2.0**-511)], (33, 1))
    a = nv.array(data)
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        a /= nv.array(divisors)
    assert a.tobytes() == (data / divisors).tobytes()

    # Crossing either limit can overflow, even with a finite divisor.
    for x, y in [(2.0**513, 2.0**-511), (bound, np.nextafter(2.0**-511, 0.0))]:
        data[-1, -1], divisors[-1, 0] = x, y
        a = nv.array(data)
        with warnings.catch_warnings():
            warnings.simplefilter("error", RuntimeWarning)
            with pytest.raises(RuntimeWarning, match="overflow"):
                a /= nv.array(divisors)
        assert a.tobytes() == data.tobytes()


@pytest.mark.parametrize("operation", [operator.iand, operator.ior, operator.ixor])
@pytest.mark.parametrize("dtype", [bool, int])
@pytest.mark.parametrize("layout", ["C", "F", "reversed"])
@pytest.mark.parametrize("shift", [-3, -1, 0, 1, 3, 99])
def test_inplace_bitwise_buffer_views(operation, dtype, layout, shift):
    # Independent imports can alias even when the storage objects differ.
    count = 33 * 3
    if dtype is bool:
        storage = np.resize(np.array([0, 1, 2, 255, 128, 0, 4], np.uint8), 210)
        raw = storage.view(bool)
    else:
        raw = storage = np.arange(210, dtype=np.int64) - 103
    start = 5
    stop = start + count
    left = raw[start:stop]
    right = raw[start + shift : stop + shift]
    expected = storage.copy()
    # Normalize borrowed truth bytes before applying the NumPy reference.
    a, b = (left != 0, right != 0) if dtype is bool else (left.copy(), right.copy())
    expected[start:stop] = operation(a, b)
    order = "F" if layout == "F" else "C"
    step = -1 if layout == "reversed" else 1
    x = nv.asarray(left.reshape((33, 3), order=order), copy=False)[::step]
    y = nv.asarray(right.reshape((33, 3), order=order), copy=False)[::step]
    strides = x.strides
    assert operation(x, y) is x
    assert x.strides == strides
    np.testing.assert_array_equal(storage, expected, strict=True)


@pytest.mark.parametrize("operation", [operator.iand, operator.ior, operator.ixor])
@pytest.mark.parametrize("length", [0, 1, 15, 16, 17, 31, 32, 33, 127, 128, 129])
def test_inplace_bitwise_same_owner_overlap(operation, length):
    values = np.arange(length + 2) % 3 == 0
    expected = values.copy()
    expected[1:-1] = operation(values[1:-1].copy(), values[:-2])
    base = nv.array(values)
    x = base[1:-1]
    assert operation(x, base[:-2]) is x
    np.testing.assert_array_equal(base, expected, strict=True)
    assert operation(x, x) is x
    np.testing.assert_array_equal(x, operation(expected[1:-1].copy(), expected[1:-1]))


@pytest.mark.parametrize("width", range(2, 11))
@pytest.mark.parametrize("rows", [1, 2, 3, 4, 5, 7, 8, 9, 32, 33, 97])
@pytest.mark.parametrize("explicit", [False, True])
def test_inplace_divide_column_groups(width, rows, explicit):
    values = np.arange(rows * width + 2, dtype=float) - 13
    data = values[1:-1].reshape(rows, width)
    data[0, 0] = -0.0
    denominators = np.resize([-3.5, 7.0, 0.125, -0.25, 1.1], (rows, 1))
    expected = values.copy()
    expected[1:-1] = (data / denominators).ravel()
    a = nv.asarray(data, copy=False)
    b = nv.array(denominators)
    if explicit:
        assert nv.divide(a, b, out=a) is a
    else:
        assert operator.itruediv(a, b) is a
    assert values.tobytes() == expected.tobytes()
    assert b.tobytes() == denominators.tobytes()


def paired_extrema_reference(name, left, right):
    """Compute the existing extrema bit policy independently of native dispatch."""
    with np.errstate(invalid="ignore"):
        if name in ("minimum", "maximum"):
            comparison = left < right if name == "minimum" else left > right
            return np.where(np.isnan(left) | comparison, left, right)
        comparison = left < right if name == "fmin" else left > right
        result = np.where(
            np.isnan(left), right, np.where(np.isnan(right) | comparison, left, right)
        )
        zeros = (left == 0) & (right == 0)
        signs = (
            np.signbit(left) | np.signbit(right)
            if name == "fmin"
            else np.signbit(left) & np.signbit(right)
        )
        result[zeros] = np.copysign(0.0, np.where(signs[zeros], -1.0, 1.0))
        return result


@pytest.mark.parametrize("name", ["minimum", "maximum", "fmin", "fmax"])
@pytest.mark.parametrize("rows", [63, 64, 127, 128, 129, 511, 512, 513, 1025])
@pytest.mark.parametrize("width", [2, 3, 5])
@pytest.mark.parametrize("layout", ["adjacent", "swapped", "mixed", "reversed"])
def test_paired_extrema_strided_prefix_and_tail(name, rows, width, layout):
    data = np.arange(rows * width, dtype=float).reshape(rows, width) / 13 - 7
    data[::2, 0] *= -1
    data[1::3, 1] *= -1
    data[0, :2] = [-0.0, 0.0]
    data[-1, :2] = [0.0, -0.0]
    data[2, :2] = [np.nextafter(0.0, 1.0), -np.nextafter(0.0, 1.0)]
    a = nv.array(data)
    x, y = a[:, 0], a[:, 1]
    left, right = data[:, 0], data[:, 1]
    if layout == "swapped":
        x, y, left, right = y, x, right, left
    elif layout == "mixed":
        y = y.copy()
    elif layout == "reversed":
        x, y, left, right = x[::-1], y[::-1], left[::-1], right[::-1]
    expected = paired_extrema_reference(name, left, right)
    operation = getattr(nv, name)
    actual = operation(x, y)
    assert actual.tobytes() == expected.tobytes()
    storage = nv.full(rows * 2 + 2, 99.0)
    output = storage[1:-1:2]
    assert operation(x, y, out=output) is output
    assert output.tobytes() == expected.tobytes()
    np.testing.assert_array_equal(storage[::2], 99.0)
    assert storage[-1] == 99.0
    assert a.tobytes() == data.tobytes()


def same_values(actual, expected) -> bool:
    """Compare bytes, except that any NaN equals any other."""
    actual, expected = np.array(actual), np.array(expected)
    actual[np.isnan(actual)] = expected[np.isnan(expected)] = np.nan
    return actual.tobytes() == expected.tobytes()


@pytest.mark.parametrize("name", ["minimum", "maximum", "fmin", "fmax"])
@pytest.mark.parametrize("position", [0, 7, 511, 512, 513, 1023, 1024])
@pytest.mark.parametrize("borrowed", [False, True])
def test_paired_extrema_replay_and_overlapping_output(name, position, borrowed):
    rows = 1025
    data = np.linspace(-3, 3, rows * 2 + 2)
    matrix = data[:-2].reshape(rows, 2)
    # A NaN in each operand, then a signed-zero tie.
    matrix.view(np.uint64)[position] = [0x7FF8000000000000, 0x7FF8000000000000]
    matrix[(position + 1) % rows] = [-0.0, 0.0]
    matrix[(position + 2) % rows, 0] = np.inf
    matrix.view(np.uint64)[(position + 3) % rows, 1] = 0x7FF8000000000000
    expected = paired_extrema_reference(name, matrix[:, 0], matrix[:, 1])
    if borrowed:
        x = nv.asarray(matrix[:, 0], copy=False)
        y = nv.asarray(matrix[:, 1], copy=False)
        output = nv.asarray(data[2::2], copy=False)
        before = data.copy()
    else:
        a = nv.array(data)
        x, y, output = a[:-2:2], a[1:-2:2], a[2::2]
        before = data.copy()
    operation = getattr(nv, name)
    assert same_values(operation(x, y), expected)
    assert operation(x, y, out=output) is output
    assert same_values(output, expected)
    before[2::2] = expected
    assert same_values(data if borrowed else a, before)


@pytest.mark.parametrize("name", ["fmin", "fmax"])
@pytest.mark.parametrize("position", [0, 127, 511, 512, 1024])
@pytest.mark.parametrize(
    "nan_left,nan_right",
    [
        (0x7FF8000000000000, 0x3FF0000000000000),
        (0x3FF0000000000000, 0x7FF8000000000000),
        (0x7FF8000000000000, 0x7FF8000000000000),
    ],
)
def test_paired_fextrema_replay_preserves_exception_flags(
    name, position, nan_left, nan_right
):
    import ctypes
    import gc
    import platform
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception masks are specific to Linux ARM64")
    fenv = ctypes.CDLL(None)
    values = np.ones((1025, 2))
    values.view(np.uint64)[position] = [nan_left, nan_right]
    a = nv.asarray(values, copy=False)
    expected = paired_extrema_reference(name, values[:, 0], values[:, 1])
    operation = getattr(nv, name)
    left, right = a[:, 0], a[:, 1]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    # Cyclic collection can set FE_INEXACT even when it collects no objects.
    gc_enabled = gc.isenabled()
    gc.disable()
    try:
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation(left, right)
        flags = fenv.fetestexcept(31)
    finally:
        if gc_enabled:
            gc.enable()
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
    assert flags == 2  # as they were: like NumPy, neither reports a NaN
    assert same_values(result, expected)
