"""Check optimized kernels across alias, dtype, and NaN boundaries."""

import sys
import warnings

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("size", (1024, 300_000))
def test_zero_buffer_reuse_clears_values_and_keeps_live_views(size):
    source = nv.zeros(size)
    source[:] = 17
    view = source[1:]
    exported = memoryview(view)
    del source, view

    fresh = nv.zeros(size)
    assert exported[0] == 17
    assert not nv.any(fresh)
    del fresh

    uninitialized = nv.empty(size)
    uninitialized[:] = 23
    del uninitialized

    reused = nv.zeros(size)
    assert not nv.any(reused)
    assert exported[-1] == 17


@pytest.mark.parametrize("name", ["isfinite", "isnan", "isinf", "isneginf", "isposinf"])
def test_float_predicate_normal_prefix_and_exceptional_tail(name):
    data = np.linspace(0.2, 0.8, 259)
    data.view(np.uint64)[192:199] = [
        0,
        0x8000000000000000,
        1,
        0x7FF0000000000000,
        0xFFF0000000000000,
        0x7FF8000000000000,
        0x7FF8000000000000,
    ]
    out = nv.empty(261, dtype=bool)[1:-1]
    assert getattr(nv, name)(nv.array(data), out=out) is out
    np.testing.assert_array_equal(out, getattr(np, name)(data))


@pytest.mark.parametrize("name,fill", [("min", 1.0), ("max", -1.0)])
@pytest.mark.parametrize("first", [0.0, -0.0], ids=["positive", "negative"])
def test_flat_float_extreme_preserves_first_zero(name, fill, first):
    data = np.full(259, fill)
    data[17], data[32] = first, -first
    result = getattr(nv.array(data), name)()
    assert result == 0.0
    assert np.signbit(result) == np.signbit(first)


@pytest.mark.parametrize(
    "name", ["amin", "amax", "prod", "all", "any", "ptp", "count_nonzero"]
)
def test_contiguous_row_reductions_match_strided_values(name):
    values = np.resize(
        np.array([
            0.0,
            -0.0,
            0.0,
            -0.0,
            0.0,
            -0.0,
            1.0,
            np.nan,
            -2.0,
            3.0,
            -4.0,
            5.0,
            -1.0,
            2.0,
            0.0,
        ]),
        (40, 3),
    )
    source = nv.array(values)
    padded = nv.array(np.repeat(values, 2, axis=1))[:, ::2]
    operation = getattr(nv, name)
    reference = operation(padded, axis=1, keepdims=True)
    if name == "count_nonzero":
        result = operation(source, axis=-1, keepdims=True)
    else:
        storage = nv.empty(42, dtype=reference.dtype)
        result = storage[1:-1].reshape(40, 1)
        assert operation(source, axis=-1, keepdims=True, out=result) is result
    assert result.tobytes() == reference.tobytes()


@pytest.mark.parametrize(
    "layout",
    [
        (slice(None), slice(None)),
        (slice(None, None, -1), slice(None, None, -1)),
        (slice(None, None, 2), slice(None)),
    ],
)
def test_boolean_column_counts_across_batches_and_views(layout):
    values = (np.arange(521 * 67) % 251).astype(np.uint8).reshape(521, 67)[layout]
    source = nv.asarray(values.view(np.bool_))
    expected = np.count_nonzero(values, axis=0)
    result = nv.sum(source, axis=0)
    np.testing.assert_array_equal(result, expected)
    out = nv.empty((1, 67), dtype=int)
    assert nv.sum(source, axis=(0,), dtype=int, keepdims=True, out=out) is out
    np.testing.assert_array_equal(out, expected.reshape(1, 67))


@pytest.mark.parametrize("length", [3, 31, 32, 127, 128, 129, 257, 1024])
def test_nansum_preserves_sum_order_at_kernel_boundaries(length):
    values = np.resize(
        np.array([1e20, -1.5, np.nan, -1e20, 0.5, -0.0, 3.0, 2.0, -4.0]),
        length,
    )
    sanitized = np.where(np.isnan(values), 0.0, values)
    actual = np.float64(nv.nansum(nv.asarray(values)))
    expected = np.float64(nv.sum(nv.asarray(sanitized)))
    assert actual.tobytes() == expected.tobytes()
    data = np.stack((values, values[::-1]))
    source = nv.asarray(np.repeat(data, 2, axis=1))[:, ::2]
    output = nv.empty(2)
    assert nv.nansum(source, axis=-1, out=output) is output
    assert (
        output.tobytes()
        == nv.sum(nv.asarray(np.where(np.isnan(data), 0.0, data)), axis=-1).tobytes()
    )


def test_boolean_column_counts_preserve_overlapping_input():
    values = np.arange(20 * 16, dtype=np.uint8).reshape(20, 16)
    expected = np.count_nonzero(values, axis=0)
    source = nv.asarray(values.view(np.bool_))
    out = nv.asarray(values.reshape(-1)[:128].view(np.int64))

    assert nv.sum(source, axis=0, out=out) is out
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("reverse", [False, True])
def test_boolean_row_counts_preserve_overlapping_output(reverse):
    values = (np.arange(16 * 64) % 13).astype(np.uint8).reshape(16, 64)
    view = values[::-1, ::-1] if reverse else values
    expected = np.count_nonzero(view, axis=1)
    source = nv.asarray(view.view(np.bool_))
    out = nv.asarray(values.reshape(-1)[64:192].view(np.int64))

    assert nv.sum(source, axis=(-1,), dtype=int, out=out) is out
    np.testing.assert_array_equal(out, expected)


def test_boolean_column_counts_respect_subclass_cast():
    class Custom(nv.nvarray):
        def astype(self, dtype, *, copy=True):
            return nv.full(self.shape, 4, dtype=dtype)

    source = Custom(3, 17, dtype=bool)
    np.testing.assert_array_equal(nv.sum(source, axis=0, dtype=int), np.full(17, 12))


@pytest.mark.parametrize("dtype", [int, float, bool])
def test_dense_indices_repeat_complete_planes(dtype):
    shape = (7, 5, 9)
    expected = np.indices(shape).astype(dtype)
    result = nv.indices(shape, dtype=dtype)
    assert np.dtype(result.dtype) == expected.dtype
    np.testing.assert_array_equal(result, expected)


@pytest.mark.parametrize("special", [False, True])
def test_ptp_three_columns_matches_strided_ranges(special):
    values = np.tile([[-0.0, 0.0, -0.0], [3.0, -4.0, 5.0], [-1.0, 2.0, 0.0]], (19, 1))
    if special:
        values[-2, 2] = np.nan
    native = nv.asarray(values)
    padded = nv.asarray(np.repeat(values, 2, axis=1))[:, ::2]
    out = nv.zeros((len(values) + 2, 1))[1:-1]
    assert nv.ptp(native, axis=1, keepdims=True, out=out) is out
    assert out.tobytes() == nv.ptp(padded, axis=1, keepdims=True).tobytes()


def test_ptp_three_columns_preserves_output_when_overflow_warns():
    largest = np.finfo(np.float64).max
    values = np.ones((33, 3), dtype=np.float64)
    values[-1] = [-largest, 0.0, largest]
    out = nv.full(33, 7.0)
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        with pytest.raises(RuntimeWarning, match="overflow encountered in subtract"):
            nv.ptp(nv.asarray(values), axis=1, out=out)
    assert out.tolist() == [7.0] * 33


@pytest.mark.parametrize("operation", [nv.nanmin, nv.nanmax])
@pytest.mark.parametrize("axis", [0, 1])
def test_wide_nan_extrema_match_strided_values_and_warn_before_writing(operation, axis):
    values = np.resize(np.array([-0.0, 0.0, 3.0, -2.0, np.nan]), (17, 33))
    packed = values.T.copy() if axis == 0 else values
    if axis == 0:
        values = packed.T
    values[0] = -0.0
    values[0, 1::2] = 0.0
    values[1] = np.inf if operation is nv.nanmin else -np.inf
    values[1, 0] = np.nan
    # Keep the writable source shared with values so the warning case updates it.
    source = nv.asarray(packed)
    strided = nv.asarray(np.repeat(values, 2, axis=1))[:, ::2]
    if axis == 0:
        strided = strided.T
    output = nv.full(17, 11.0)
    assert operation(source, axis=axis, out=output) is output
    assert output.tobytes() == operation(strided, axis=axis).tobytes()

    # A NaN in the same packed lane must not discard the earlier extremum.
    values[3] = 1.0
    values[3, 0] = -10.0 if operation is nv.nanmin else 10.0
    values.view(np.uint64)[3, 8] = 0x7FF8000000000000
    padded = nv.asarray(np.repeat(values, 2, axis=1))[:, ::2]
    if axis == 0:
        padded = padded.T
    assert (
        operation(source, axis=axis).tobytes() == operation(padded, axis=axis).tobytes()
    )

    values[-1] = np.nan
    expected = output.tobytes()
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        with pytest.raises(RuntimeWarning, match="All-NaN slice encountered"):
            operation(source, axis=axis, out=output)
    assert output.tobytes() == expected


@pytest.mark.parametrize("operation", [nv.nanmin, nv.nanmax])
def test_wide_nan_extrema_return_empty_strided_output(operation):
    out = nv.empty(4)[1:1:2]
    assert operation(nv.empty((0, 64)), axis=1, out=out) is out


@pytest.mark.parametrize("operation", [nv.nanmin, nv.nanmax])
@pytest.mark.parametrize("step", [-2, -1, 1, 2])
@pytest.mark.parametrize("width", [64, 65])
def test_nan_extrema_stepped_rows_preserve_ties_and_overlapping_output(
    operation, step, width
):
    rows = 12
    data = np.empty((rows, width * abs(step)), dtype=np.float64)
    data.fill(88)
    values = data[::-1, ::step]
    is_min = operation is nv.nanmin
    values[:] = 2 if is_min else -2
    values[0, :3] = (np.nan, -0.0, 0.0)
    values[1, :3] = (np.nan, 0.0, -0.0)
    values[2] = np.inf if is_min else -np.inf
    values[2, 1] = np.nan
    values[3, 0] = -17 if is_min else 17
    source = nv.asarray(data)[::-1, ::step]
    expected = operation(nv.asarray(values.copy()), axis=1)
    backing = nv.full(rows * 2, 21.0)
    out = backing[::2]
    assert operation(source, axis=1, out=out) is out
    assert out.tobytes() == expected.tobytes()
    np.testing.assert_array_equal(backing[1::2], 21)
    assert np.signbit(np.asarray(out)[0])
    assert not np.signbit(np.asarray(out)[1])

    values[-1] = np.nan
    snapshot = data.tobytes()
    aliased = nv.asarray(data)[0, :rows]
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        with pytest.raises(RuntimeWarning, match="All-NaN slice encountered"):
            operation(source, axis=1, out=aliased)
    assert data.tobytes() == snapshot

    values[-1] = 2 if is_min else -2
    values.view(np.uint64)[3, 7] = 0x7FF8000000000000
    assert operation(source, axis=1).tobytes() == expected.tobytes()


def test_ptp_three_columns_preserves_overlapping_input():
    values = np.arange(24, dtype=np.float64).reshape(8, 3)
    values[:, 2] *= 3
    expected = np.ptp(values, axis=1)
    source = nv.asarray(values)
    out = nv.asarray(values.reshape(-1)[3:11])

    assert nv.ptp(source, axis=1, out=out) is out
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("float_rows", [False, True])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("with_nan", [False, True])
def test_mixed_order_comparison_three_column_reused_output(
    float_rows, reverse, with_nan
):
    integer_values = [-(2**63), -(2**53) - 1, -1, 0, 2**53 + 1, 2**63 - 1]
    float_values = [-np.inf, -float(2**53), -0.0, float(2**53), float(2**63), np.inf]
    rows = 67
    if float_rows:
        a = np.resize(np.array(float_values), (rows, 3))
        b = np.array([integer_values[1:4]], dtype=np.int64)
        if with_nan:
            a[-2, 2] = np.nan
        reference, native = np.greater_equal, nv.greater_equal
    else:
        a = np.resize(np.array(integer_values, dtype=np.int64), (rows, 3))
        b = np.array([float_values[2:5]])
        if with_nan:
            b[0, 1] = np.nan
        reference, native = np.less_equal, nv.less_equal
    if reverse:
        a, b = a[::-1, ::-1], b[:, ::-1]
    storage = nv.ones((rows, 6), dtype=bool)
    out = storage[:, ::2] if reverse else nv.ones((rows, 3), dtype=bool)
    assert native(nv.asarray(a), nv.asarray(b), out=out) is out
    np.testing.assert_array_equal(out, reference(a, b))
    if reverse:
        assert nv.all(storage[:, 1::2])


@pytest.mark.parametrize("divisor", [0.5, -0.5, 2.0, -2.0, 2.0**256, -(2.0**-256), 0.3])
@pytest.mark.parametrize("outside_guard", [False, True])
def test_divmod_binary_scale_matches_strided_results(divisor, outside_guard):
    values = np.resize(
        np.array([
            -0.0,
            0.0,
            -3.5,
            3.5,
            -1.0,
            1.0,
            2.0**-511,
            -(2.0**-511),
            2.0**511,
            -(2.0**511),
            2.0**51 + 0.5,
        ]),
        67,
    )
    if outside_guard:
        values[-3] = 2.0**-520
    source = nv.array(values)
    strided = nv.asarray(np.repeat(values, 2))[::2]
    expected = nv.divmod(strided, divisor)
    remainder = nv.zeros(len(values) + 2)[1:-1]
    assert (
        nv.floor_divide(source, divisor).tobytes()
        == nv.floor_divide(strided, divisor).tobytes()
    )
    # A direct quotient may alias the input while the remainder stays disjoint.
    quotient, actual_remainder = nv.divmod(source, divisor, out=(source, remainder))
    assert quotient is source and actual_remainder is remainder
    assert quotient.tobytes() == expected[0].tobytes()
    assert remainder.tobytes() == expected[1].tobytes()


@pytest.mark.parametrize("scalar", [False, True])
@pytest.mark.parametrize("mixed_sign", [False, True])
def test_divmod_same_sign_matches_strided_results(scalar, mixed_sign):
    x = np.resize(np.array([0.25, 0.3, 0.6, 1.5, 5.7, 0.0, 50.0, 1e-40]), 67)
    y = 0.3 if scalar else np.resize(np.array([0.17, 0.3, 0.29, 0.37, 0.6]), 67)
    if mixed_sign:
        x[-5] = -x[-5] - 0.25
    reference_left = nv.asarray(np.repeat(x, 2))[::2]
    reference_right = y if scalar else nv.asarray(np.repeat(y, 2))[::2]
    reference = nv.divmod(reference_left, reference_right)
    a = nv.asarray(x)
    b = y if scalar else nv.asarray(y)
    result = nv.divmod(a, b)
    assert tuple(item.tobytes() for item in result) == tuple(
        item.tobytes() for item in reference
    )
    assert (
        nv.floor_divide(a, b).tobytes()
        == nv.floor_divide(reference_left, reference_right).tobytes()
    )


@pytest.mark.parametrize("divisor", [0.3, -0.3])
def test_divmod_small_quotient_boundaries(divisor):
    unit = abs(divisor)
    boundaries = np.arange(1, 4) * unit
    values = np.resize(
        np.concatenate((
            [unit / 3, 0.0],
            boundaries,
            np.nextafter(boundaries, 0),
            np.nextafter(boundaries, np.inf),
        )),
        65,
    )
    values = np.copysign(values, divisor)
    source = nv.asarray(values)
    reference = nv.divmod(nv.asarray(np.repeat(values, 2))[::2], divisor)
    remainder = nv.empty(source.shape)
    output = nv.divmod(source, divisor, out=(source, remainder))
    assert output[0] is source and output[1] is remainder
    assert tuple(item.tobytes() for item in output) == tuple(
        item.tobytes() for item in reference
    )


@pytest.mark.parametrize("name", ["divmod", "floor_divide"])
def test_windows_binary_divisor_preserves_inexact(name):
    import ctypes
    import platform

    if platform.system() != "Windows" or platform.machine().lower() != "arm64":
        pytest.skip("uses the Windows ARM64 floating-point environment")
    env = ctypes.CDLL("ucrtbase.dll")
    saved = ctypes.c_ulong()
    assert env.fegetexceptflag(ctypes.byref(saved), 31) == 0
    values = nv.full(134, 2.5)
    operation = getattr(nv, name)
    try:
        flags = []
        for source in (values[:67], values[::2]):
            assert env.feclearexcept(31) == 0
            operation(source, 2.0)
            flags.append(env.fetestexcept(31))
        assert flags[0] == flags[1]
    finally:
        assert env.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("name", ["amin", "amax", "prod"])
def test_contiguous_row_reduction_overlapping_output(name):
    values = np.arange(1.0, 121.0).reshape(40, 3)
    source = nv.array(values)
    out = source.ravel()[3:43]
    assert getattr(nv, name)(source, axis=1, out=out) is out
    np.testing.assert_array_equal(out, getattr(np, name)(values, axis=1))


@pytest.mark.parametrize("name", ["amin", "amax"])
@pytest.mark.parametrize("axis", [0, 1])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("special", ["zeros", "nan", "subnormal"])
def test_matrix_extrema_preserve_zero_ties_and_nans(name, axis, reverse, special):
    bits = np.zeros((11, 9), dtype=np.uint64)
    reduced = bits if axis == 1 else bits.T
    reduced[0, 0] = 0x8000000000000000
    if special == "nan":
        reduced[1, 1] = 0x7FF8000000000000
        reduced[1, -2] = 0x7FF8000000000000
    elif special == "subnormal":
        reduced[1, 1] = 0x8000000000000001
        reduced[1, -2] = 1
    values = bits.view(np.float64)
    array = nv.array(values)
    reference = nv.array(np.repeat(np.repeat(values, 2, axis=0), 2, axis=1))[::2, ::2]
    if reverse:
        array, reference = array[::-1, ::-1], reference[::-1, ::-1]
    operation = getattr(nv, name)
    assert (
        operation(array, axis=axis).tobytes()
        == operation(reference, axis=axis).tobytes()
    )


@pytest.mark.parametrize("bounds", [(-1.0, 2.0), (2.0, -1.0)])
def test_clip_contiguous_with_nonzero_bounds(bounds):
    values = np.resize(np.array([-np.inf, -1.0, -0.0, 0.0, 2.0, np.inf]), 65)
    source = nv.asarray(values)
    strided = nv.asarray(np.repeat(values, 2))[::2]
    assert nv.clip(source, *bounds).tobytes() == nv.clip(strided, *bounds).tobytes()


@pytest.mark.parametrize("width", (3, 9, 65, 512, 513))
@pytest.mark.parametrize("special", (False, True))
@pytest.mark.parametrize("zero_bounds", (False, True))
def test_clip_repeated_row_preserves_strided_semantics(width, special, zero_bounds):
    values = np.resize([-np.inf, -2.0, -0.0, 0.0, 3.0, np.inf], (257, width))
    lower = np.resize(
        [-1.0, -0.0, 0.0, 2.0] if zero_bounds else [-1.0, -2.0, 1.0, 2.0], width
    )
    upper = np.resize(
        [1.0, 0.0, -0.0, -2.0] if zero_bounds else [1.0, 2.0, -1.0, -2.0], width
    )
    if special:
        values[-1, -1], lower[0], upper[1] = np.nan, np.nan, np.nan
    matrix = nv.array(values)
    stepped = nv.array(np.repeat(values, 2, axis=1))[:, ::2]
    bounds = nv.array(lower), nv.array(upper)
    expected = nv.clip(stepped, *bounds)
    assert nv.clip(matrix, *bounds).tobytes() == expected.tobytes()
    out = nv.empty(matrix.shape)
    assert nv.clip(matrix, *bounds, out=out) is out
    assert out.tobytes() == expected.tobytes()


@pytest.mark.parametrize("lower_column", (False, True))
@pytest.mark.parametrize("upper_column", (False, True))
def test_clip_equal_sized_bounds_with_independent_broadcast_axes(
    lower_column, upper_column
):
    values = np.arange(33 * 33, dtype=float).reshape(33, 33) % 51 - 25
    lower = np.arange(33, dtype=float) - 20
    upper = np.arange(33, dtype=float) - 10
    if lower_column:
        lower = lower[:, None]
    if upper_column:
        upper = upper[:, None]
    expected = np.clip(values, lower, upper)
    np.testing.assert_array_equal(
        nv.clip(nv.array(values), nv.array(lower), nv.array(upper)), expected
    )


def test_batched_float_trace_with_offset_and_overlapping_outputs():
    values = np.arange(41 * 9, dtype=float).reshape(41, 3, 3)
    source = nv.array(values)[1:]
    expected = np.trace(values[1:], axis1=1, axis2=2)
    disjoint = nv.empty(42)[1:-1]
    overlapping = source.ravel()[9:49]
    for out in (disjoint, overlapping):
        assert nv.trace(source, axis1=1, axis2=2, out=out) is out
        np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("name", ["floor_divide", "remainder"])
def test_repeated_mixed_division_preserves_zero_signs_and_strided_output(name):
    values = np.resize(np.array([-2.0, -0.0, 0.0, 2.0, 3.0]), (160, 3))
    left = nv.array(values)[::-1, ::-1]
    right = nv.array([[1, -2, 4]])[:, ::-1]
    out = nv.empty((160, 6))[:, ::2]
    operation = getattr(nv, name)
    expected = operation(left, right)
    assert operation(left, right, out=out) is out
    assert out.tobytes() == expected.tobytes()


@pytest.mark.parametrize("axis", [0, 1])
@pytest.mark.parametrize("reverse", [False, True])
def test_int64_matrix_mean_matches_explicit_float_conversion(axis, reverse):
    values = np.resize(
        np.array(
            [
                2**62 + 1,
                3,
                -(2**62),
                2**53 + 1,
                -(2**53),
                -17,
                5,
            ],
            dtype=np.int64,
        ),
        (41, 65),
    )
    array = nv.array(values)
    if reverse:
        array = array[::-1, ::-1]
    expected = nv.mean(array.astype(float), axis=axis, keepdims=True)
    assert nv.mean(array, axis=axis, keepdims=True).tobytes() == expected.tobytes()


def test_repeated_int64_division_keeps_exceptional_tail():
    left = np.resize(np.array([17, -17, 17, -17, 21]), 257)
    right = np.resize(np.array([3, 3, -3, -3, 7]), 257)
    left[-2] = np.iinfo(np.int64).min
    right[-2:] = [-1, 0]
    with np.errstate(all="ignore"):
        expected = np.divmod(left, right)
    a, b = nv.array(left), nv.array(right)
    with pytest.warns(RuntimeWarning) as caught:
        actual = nv.divmod(a, b)
    assert any("divide by zero" in str(w.message) for w in caught)
    assert any("overflow" in str(w.message) for w in caught)
    for values, reference in zip(actual, expected):
        np.testing.assert_array_equal(values, reference)


@pytest.mark.parametrize("base_dtype, exponent_dtype", [(float, int), (int, float)])
@pytest.mark.parametrize("strided", [False, True])
def test_mixed_broadcast_power_repeated_and_exceptional_bases(
    base_dtype, exponent_dtype, strided
):
    base_values = np.resize(
        np.array([-2.0, -1.0, -0.0, 0.0, 2.0, 3.0]), (160, 3)
    ).astype(base_dtype)
    base_values[-1, 0] = 0
    base_values[-2, 1] = np.nan if base_dtype is float else 2**54 + 1
    exponent_values = np.array([[-2, 3, 4]], dtype=exponent_dtype)
    base = nv.array(base_values, dtype=base_dtype)
    exponent = nv.array(exponent_values, dtype=exponent_dtype)
    source = nv.full((160, 6), -123.0)
    out = source[:, ::2]
    if strided:
        base, exponent, out = base[::-1, ::-1], exponent[:, ::-1], out[::-1, :]
        exponent_values = exponent_values[:, ::-1]
    full_exponents = nv.array(
        np.repeat(exponent_values, 160, axis=0), dtype=exponent_dtype
    )
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        expected = nv.power(base, full_exponents, out=nv.empty((160, 3)))
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        assert nv.power(base, exponent, out=out) is out
    assert out.tobytes() == expected.tobytes()
    np.testing.assert_array_equal(source[:, 1::2], -123.0)


def test_linux_arm64_mixed_broadcast_power_preserves_status():
    import ctypes
    import platform

    if platform.system() != "Linux" or platform.machine() != "aarch64":
        pytest.skip("uses the Linux ARM64 floating-point environment")
    env = ctypes.CDLL(None)
    env.__errno_location.restype = ctypes.POINTER(ctypes.c_int)
    errno = env.__errno_location()
    saved_errno, saved_mode = errno[0], env.fegetround()
    saved_flags = ctypes.c_int()
    assert env.fegetexceptflag(ctypes.byref(saved_flags), 31) == 0
    base = nv.array(np.resize([-0.0, -1.25, 0.25, 0.0, 3.0, 4.25], (160, 3)).tolist())
    exponents = nv.array([[-2, 3, 5]])
    repeated = nv.array([[-2, 3, 5]] * 160)
    out = nv.zeros((160, 3))

    def run(right):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert env.feclearexcept(31) == 0
            assert env.feraiseexcept(2) == 0
            errno[0] = 33
            nv.power(base, right, out=out)
            status = env.fetestexcept(31), errno[0]
        return out.tobytes(), status, [(w.category, str(w.message)) for w in caught]

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert env.fesetround(mode) == 0
            assert run(exponents) == run(repeated)
    finally:
        assert env.fesetround(saved_mode) == 0
        assert env.fesetexceptflag(ctypes.byref(saved_flags), 31) == 0
        errno[0] = saved_errno


@pytest.mark.parametrize("side", ["left", "right"])
def test_large_ordered_searchsorted_with_ties_and_endpoints(side):
    subnormal = np.nextafter(0.0, 1.0)
    values = np.repeat(
        [-np.inf, -2.0, -subnormal, -0.0, 0.0, subnormal, 2.0, np.inf], 24
    )
    queries = np.repeat(
        [-np.inf, -3.0, -subnormal, -0.0, 0.0, subnormal, 1.0, np.inf], 16
    )
    source = nv.array(values)
    np.testing.assert_array_equal(
        nv.searchsorted(source, source, side=side),
        np.searchsorted(values, values, side=side),
    )
    np.testing.assert_array_equal(
        nv.searchsorted(source, nv.array(queries), side=side),
        np.searchsorted(values, queries, side=side),
    )
    with_nan = np.append(values, np.nan)
    np.testing.assert_array_equal(
        nv.searchsorted(nv.array(with_nan), nv.array(queries), side=side),
        np.searchsorted(with_nan, queries, side=side),
    )


@pytest.mark.parametrize("name", ["maximum", "minimum"])
@pytest.mark.parametrize("scalar_first", [False, True])
def test_scalar_extrema_vector_prefix_matches_strided_fallback(name, scalar_first):
    data = np.resize(np.array([-0.0, 0.0, -1.0, 1.0, np.inf, -np.inf]), 65)
    data.view(np.uint64)[19] = 0x7FF8000000000000
    source = nv.array(data)
    fallback = nv.array(np.repeat(data, 2))[::2]
    actual, expected = nv.empty(65), nv.empty(65)
    op = getattr(nv, name)
    for scalar in (-0.0, 0.0, 0.3):
        args = (scalar, source) if scalar_first else (source, scalar)
        reference_args = (scalar, fallback) if scalar_first else (fallback, scalar)
        assert op(*args, out=actual) is actual
        op(*reference_args, out=expected)
        assert actual.tobytes() == expected.tobytes()


@pytest.mark.parametrize("name", ["fmax", "fmin", "copysign"])
@pytest.mark.parametrize("shape", [(12,), (4, 3), (2, 2, 3)])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("right_dtype", [float, int, bool])
def test_special_binary_broadcast_output_offsets(name, shape, dtype, right_dtype):
    values = np.arange(12).reshape(shape).astype(dtype)
    right = (
        np.array([-1, 0, 1], dtype=right_dtype)
        if shape != (12,)
        else np.array([-1], dtype=right_dtype)
    )
    a = nv.array(values.tolist(), dtype=dtype)
    b = nv.array(right.tolist(), dtype=right_dtype)
    expected = getattr(np, name)(values, right)
    kind = (
        bool
        if expected.dtype.kind == "b"
        else int if expected.dtype.kind == "i" else float
    )
    storage = nv.full(expected.size + 2, 17, dtype=kind)
    destination = storage[1:-1].reshape(shape)
    result = getattr(nv, name)(a, b, out=destination)
    assert result is destination
    np.testing.assert_allclose(result, expected)
    assert storage[0] == kind(17) and storage[-1] == kind(17)


@pytest.mark.parametrize("name", ["fmax", "fmin", "copysign"])
@pytest.mark.parametrize("reverse", [False, True])
def test_special_binary_nan_zero_and_hazardous_overlap(name, reverse):
    values = np.array([np.nan, -0.0, 0.0, -np.inf, np.inf, -2.0, 1.0, np.nan, 4.0])
    other = np.array([1.0, 0.0, -0.0, np.nan, np.nan, -3.0, 2.0, np.nan])
    source = nv.array(values.tolist())
    left = source[:-1]
    destination = source[1:]
    if reverse:
        left, destination = left[::-1], destination[::-1]
    left_values = np.asarray(left).copy()
    reference = getattr(np, name)(left_values, other)
    if name in ("fmax", "fmin"):
        # nvarray resolves opposite-signed zero ties consistently across platforms.
        both_zero = (left_values == 0) & (other == 0)
        sign_op = np.logical_and if name == "fmax" else np.logical_or
        signs = sign_op(
            np.signbit(left_values[both_zero]), np.signbit(other[both_zero])
        )
        reference[both_zero] = np.copysign(0.0, np.where(signs, -1.0, 1.0))
    assert (
        getattr(nv, name)(left, nv.array(other.tolist()), out=destination)
        is destination
    )
    np.testing.assert_allclose(destination, reference, equal_nan=True)
    np.testing.assert_array_equal(
        np.signbit(np.asarray(destination))[reference == 0],
        np.signbit(reference)[reference == 0],
    )


@pytest.mark.parametrize("name", ["add", "multiply", "less"])
def test_boolean_row_operations_normalize_external_bytes(name):
    # Include vector blocks, a scalar tail, and noncanonical true bytes.
    raw = np.resize(np.array([0, 1, 2, 128, 255], dtype=np.uint8), (5, 35))
    raw[1::2, ::2] = 0
    source = nv.asarray(raw.view(np.bool_), copy=False)
    expected = getattr(np, name)(raw != 0, raw[::-1] != 0)
    result = getattr(nv, name)(source, source[::-1])
    np.testing.assert_array_equal(
        np.asarray(result).view(np.uint8), expected.astype(np.uint8)
    )


@pytest.mark.parametrize("name", ["subtract", "divide"])
def test_mixed_broadcast_into_strided_output_with_input_overlap(name):
    values = (np.arange(40 * 6).reshape(40, 6) % 13 - 6).astype(float)
    expected = values.copy()
    actual = nv.array(values)
    divisors = [2, -2, 4]
    getattr(np, name)(values[::-1, 4::-2], divisors, out=expected[:, ::2])
    out = actual[:, ::2]
    assert getattr(nv, name)(actual[::-1, 4::-2], nv.array(divisors), out=out) is out
    np.testing.assert_array_equal(np.asarray(actual), expected)


@pytest.mark.parametrize("name", ["subtract", "divide", "less", "not_equal"])
@pytest.mark.parametrize("integer_left", [False, True])
def test_mixed_repeated_three_values_with_special_floats(name, integer_left):
    if integer_left:
        left = np.resize(np.array([0, 2**53 + 1, -7], dtype=np.int64), (64, 3))
        right = np.array([[0.0, np.nan, -0.0]])
    else:
        left = np.resize(np.array([0.0, -0.0, np.inf, np.nan, -2.0]), (64, 3))
        right = np.array([[0, 2**53 + 1, -3]], dtype=np.int64)
    expected_op = getattr(np, name)
    actual_op = getattr(nv, name)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        expected = expected_op(left[::-1, ::-1], right[:, ::-1])
    backing = nv.zeros((64, 6), dtype=bool if expected.dtype.kind == "b" else float)
    out = backing[:, ::2]
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always")
        assert (
            actual_op(nv.array(left)[::-1, ::-1], nv.array(right)[:, ::-1], out=out)
            is out
        )
    assert (
        {str(w.message) for w in actual_warnings}
        == {str(w.message) for w in expected_warnings}
    )
    np.testing.assert_array_equal(out, expected)
    if expected.dtype.kind == "f":
        np.testing.assert_array_equal(
            np.signbit(out)[expected == 0], np.signbit(expected[expected == 0])
        )
    assert (np.asarray(backing)[:, 1::2] == 0).all()


@pytest.mark.parametrize("name", ["add", "subtract", "multiply", "divide"])
@pytest.mark.parametrize("dtype", [float, int])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("zero_divisor", [False, True])
def test_allocating_repeated_three_values(name, dtype, reverse, zero_divisor):
    values = np.resize(np.array([1.0, -2.0, 3.0, -0.0, np.inf, np.nan]), (65, 3))
    row = np.array([2, 0 if zero_divisor else -3, 7], dtype=dtype)
    source = nv.array(values)
    strided = nv.array(np.repeat(values, 2, axis=1))[:, ::2]
    vector = nv.array(row)
    operation = getattr(nv, name)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        expected = operation(vector, strided) if reverse else operation(strided, vector)
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always")
        actual = operation(vector, source) if reverse else operation(source, vector)
    np.testing.assert_array_equal(actual, expected)
    np.testing.assert_array_equal(np.signbit(actual), np.signbit(expected))
    assert (
        {str(w.message) for w in actual_warnings}
        == {str(w.message) for w in expected_warnings}
    )


@pytest.mark.parametrize("name", ("add", "subtract", "multiply", "divide"))
@pytest.mark.parametrize("width", (2, 3, 4, 5, 8, 9, 17, 33))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("special", (False, True))
def test_column_row_arithmetic(name, width, reverse, special):
    values = np.resize(
        [1.0, -2.0, -0.0, np.inf, np.nan] if special else [1.0, -2.0, 0.5, 3.0],
        (257, 1),
    )
    row = np.arange(2.0, width + 2)
    if special:
        row[0] = 0.0
        row[1] = np.nan
    args = (row, values) if reverse else (values, row)
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(*args)
    operation = getattr(nv, name)
    column = nv.array(values)
    vector = nv.array(row)
    strided_column = nv.array(np.repeat(values, 2, axis=0))[::2]
    for source in (column, strided_column):
        native_args = (vector, source) if reverse else (source, vector)
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", RuntimeWarning)
            actual = operation(*native_args)
            np.testing.assert_array_equal(actual, expected)
            valid = ~np.isnan(expected)
            np.testing.assert_array_equal(
                np.signbit(np.asarray(actual)[valid]), np.signbit(expected[valid])
            )
            out = nv.empty(expected.shape)
            assert operation(*native_args, out=out) is out
            np.testing.assert_array_equal(out, expected)


def test_column_row_arithmetic_overlapping_output():
    values = np.arange(257 * 3, dtype=float)
    backing = nv.array(values)
    column = backing[:257].reshape(257, 1)
    output = backing.reshape(257, 3)
    row = np.array([2.0, -3.0, 4.0])
    assert nv.multiply(column, nv.array(row), out=output) is output
    np.testing.assert_array_equal(output, values[:257, None] * row)


@pytest.mark.parametrize("name", ("floor_divide", "remainder"))
def test_repeated_float_division_with_overlapping_row(name):
    values = (np.arange(64 * 3, dtype=float).reshape(64, 3) % 7) + 1.0
    matrix = nv.array(values)
    row = matrix[1:2]
    output = matrix[1:]
    expected = getattr(np, name)(values[:-1], values[1:2])
    assert getattr(nv, name)(matrix[:-1], row, out=output) is output
    np.testing.assert_array_equal(output, expected)


@pytest.mark.parametrize("name", ("add", "subtract", "multiply", "divide"))
@pytest.mark.parametrize("width", (8, 9, 65, 513))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("special", (False, True))
def test_packed_float_row_arithmetic_blocks(name, width, reverse, special):
    values = np.resize(
        [-0.0, 0.0, np.inf, np.nan, -3.0] if special else [-0.5, 1.0, 3.0], (257, width)
    )
    bounds = np.resize([-2.0, 0.5, 4.0], width)
    if special:
        bounds[0] = np.nan
    matrix, row = nv.array(values), nv.array(bounds)
    args = (row, matrix) if reverse else (matrix, row)
    expected_args = (bounds, values) if reverse else (values, bounds)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        expected = getattr(np, name)(*expected_args)
    operation = getattr(nv, name)
    output = nv.empty(matrix.shape)
    for reuse in (False, True):
        with warnings.catch_warnings(record=True) as actual_warnings:
            warnings.simplefilter("always")
            actual = operation(*args, out=output) if reuse else operation(*args)
        if reuse:
            assert actual is output
        np.testing.assert_array_equal(actual, expected)
        zero = expected == 0
        np.testing.assert_array_equal(
            np.signbit(np.asarray(actual)[zero]), np.signbit(expected[zero])
        )
        assert (
            {str(w.message) for w in actual_warnings}
            == {str(w.message) for w in expected_warnings}
        )


@pytest.mark.parametrize(
    "name", ("add", "subtract", "multiply", "divide", "floor_divide", "remainder")
)
@pytest.mark.parametrize("width", (2, 3, 4, 5))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("special", (False, True))
def test_reversed_float_row_broadcast_into_strided_output(
    name, width, reverse, special
):
    values = np.resize(
        [0.5, -2.0, -0.0, np.inf, np.nan] if special else [0.5, -2.0, 1.0], (257, width)
    )
    row = np.arange(2.0, width + 2)
    if special:
        row[0] = np.nan
        row[1] = 0.0
    a, b = nv.array(values)[::-1, ::-1], nv.array(row)[::-1]
    expected_args = (
        (row[::-1], values[::-1, ::-1]) if reverse else (values[::-1, ::-1], row[::-1])
    )
    native_args = (b, a) if reverse else (a, b)
    storage = nv.full((257, width * 2 + 2), -99.0)
    out = storage[:, 1 : width * 2 : 2]
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        expected = getattr(np, name)(*expected_args)
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always")
        assert getattr(nv, name)(*native_args, out=out) is out
    np.testing.assert_array_equal(out, expected)
    np.testing.assert_array_equal(np.asarray(storage)[:, ::2], -99.0)
    assert (
        {str(w.message) for w in actual_warnings}
        == {str(w.message) for w in expected_warnings}
    )
    if name in ("floor_divide", "remainder"):
        with warnings.catch_warnings(record=True) as allocated_warnings:
            warnings.simplefilter("always")
            allocated = getattr(nv, name)(*native_args)
        np.testing.assert_array_equal(allocated, expected)
        zero = expected == 0
        np.testing.assert_array_equal(
            np.signbit(np.asarray(out)[zero]), np.signbit(expected[zero])
        )
        np.testing.assert_array_equal(
            np.signbit(np.asarray(allocated)[zero]), np.signbit(expected[zero])
        )
        assert (
            {str(w.message) for w in allocated_warnings}
            == {str(w.message) for w in expected_warnings}
        )


@pytest.mark.parametrize("name", ("minimum", "maximum"))
@pytest.mark.parametrize("width", (2, 3, 4, 5, 9, 17))
@pytest.mark.parametrize("reverse", (False, True))
def test_repeated_float_extreme_preserves_nans_and_ties(name, width, reverse):
    bits = np.resize(
        np.array(
            [
                0x8000000000000000,
                0,
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x3FF0000000000000,
                0xFFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        (257, width),
    )
    values = bits.view(np.float64)
    row_bits = np.resize(
        np.array([0, 0x8000000000000000, 0x7FF8000000000000], dtype=np.uint64), width
    )
    row = nv.array(row_bits.view(np.float64))
    matrix = nv.array(values)
    stepped = nv.array(np.repeat(values, 2, axis=1))[:, ::2]
    args = (row, matrix) if reverse else (matrix, row)
    reference_args = (row, stepped) if reverse else (stepped, row)
    operation = getattr(nv, name)
    expected = operation(*reference_args)
    assert operation(*args).tobytes() == expected.tobytes()
    output = nv.empty(expected.shape)
    assert operation(*args, out=output) is output
    assert output.tobytes() == expected.tobytes()
    stepped_output = nv.empty((257, width * 2))[:, ::2]
    assert operation(*args, out=stepped_output) is stepped_output
    assert stepped_output.tobytes() == expected.tobytes()


@pytest.mark.parametrize("name", ("minimum", "maximum"))
@pytest.mark.parametrize("width", (2, 3, 4, 8, 9, 65, 513))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("reversed_matrix", (False, True))
@pytest.mark.parametrize("step", (2, 3, -2))
def test_packed_row_extreme_preserves_zero_ties(
    name, width, reverse, reversed_matrix, step
):
    values = np.resize([-0.0, 0.0, -1.0, 1.0, -np.inf, np.inf], (257, width))
    bounds = nv.array(np.resize([0.0, -0.0, 2.0], width))
    matrix = nv.array(values)
    stepped = nv.array(np.repeat(values, 2, axis=1))[:, ::2]
    if reversed_matrix:
        matrix, stepped, bounds = matrix[::-1, ::-1], stepped[::-1, ::-1], bounds[::-1]
    operation = getattr(nv, name)
    args = (bounds, matrix) if reverse else (matrix, bounds)
    reference = (bounds, stepped) if reverse else (stepped, bounds)
    expected = operation(*reference)
    assert operation(*args).tobytes() == expected.tobytes()
    storage = nv.full((257, width * abs(step)), -99.0)
    output = storage[:, ::step]
    assert operation(*args, out=output) is output
    assert output.tobytes() == expected.tobytes()
    expected_storage = np.full(storage.shape, -99.0)
    expected_storage[:, ::step] = np.asarray(expected)
    np.testing.assert_array_equal(storage, expected_storage)


@pytest.mark.parametrize("name", ("minimum", "maximum"))
@pytest.mark.parametrize("width", (2, 3, 4, 5, 6, 7, 8, 9, 17, 31))
@pytest.mark.parametrize("reverse", (False, True))
def test_matrix_column_extrema_preserve_signed_ties(name, width, reverse):
    values = np.resize([-0.0, 0.0, 1.0, -1.0, np.inf, -np.inf], (257, width))
    bounds = np.resize([0.0, -0.0, -1.0, 1.0, -np.inf, np.inf], (257, 1))
    a, b = nv.array(values), nv.array(bounds)
    expected_a, expected_b = np.broadcast_arrays(values, bounds)
    expected_a, expected_b = (
        (expected_b, expected_a) if reverse else (expected_a, expected_b)
    )
    operation = getattr(nv, name)
    # A stepped full-size pair exercises the ordinary extrema path.
    left = nv.array(np.repeat(expected_a.ravel(), 2))[::2]
    right = nv.array(np.repeat(expected_b.ravel(), 2))[::2]
    expected = operation(left, right).tobytes()
    args = (b, a) if reverse else (a, b)
    assert operation(*args).tobytes() == expected
    output = nv.empty((257, width))
    assert operation(*args, out=output) is output
    assert output.tobytes() == expected


@pytest.mark.parametrize(
    "name",
    (
        "add",
        "subtract",
        "multiply",
        "divide",
        "minimum",
        "maximum",
        "floor_divide",
        "remainder",
    ),
)
@pytest.mark.parametrize("width", (2, 3, 4, 5, 6, 7, 8, 9, 16, 31, 65))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("strided", (False, True))
def test_matrix_column_arithmetic_and_extrema(name, width, reverse, strided):
    values = (np.arange(257 * width).reshape(257, width) % 11 + 0.5).astype(float)
    bounds = np.linspace(0.125, 1.125, 257).reshape(-1, 1)
    matrix, column = nv.array(values), nv.array(bounds)
    if strided:
        values, bounds = values[::-1, ::-1], bounds[::-1]
        matrix, column = matrix[::-1, ::-1], column[::-1]
        out = nv.empty((257, width * 2))[:, ::2]
    else:
        out = nv.empty((257, width))
    args = (column, matrix) if reverse else (matrix, column)
    expected_args = (bounds, values) if reverse else (values, bounds)
    expected = getattr(np, name)(*expected_args)
    operation = getattr(nv, name)
    np.testing.assert_array_equal(operation(*args), expected)
    assert operation(*args, out=out) is out
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("name", ("minimum", "maximum"))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("strided", (False, True))
@pytest.mark.parametrize("width", (17, 65))
def test_large_screened_column_extrema(name, reverse, strided, width):
    rows = 4097
    values = np.resize([-0.0, 0.0, -1.0, 2.0, np.inf, -np.inf], (rows, width))
    bounds = np.resize([0.0, -0.0, 1.0, -2.0], (rows, 1))
    values.view(np.uint64)[-3, -1] = 0x7FF8000000000000
    bounds.view(np.uint64)[-2, 0] = 0x7FF8000000000000
    a, b = nv.array(values), nv.array(bounds)
    if strided:
        a, b = a[::-1, ::-1], b[::-1]
        values, bounds = values[::-1, ::-1], bounds[::-1]
    first, second = (b, a) if reverse else (a, b)
    ref_first, ref_second = np.broadcast_arrays(values, bounds)
    if reverse:
        ref_first, ref_second = ref_second, ref_first
    left = nv.array(np.repeat(ref_first.ravel(), 2))[::2]
    right = nv.array(np.repeat(ref_second.ravel(), 2))[::2]
    operation = getattr(nv, name)
    expected = operation(left, right).tobytes()
    backing = nv.full((rows, width * (2 if strided else 1)), -999.0)
    out = backing[:, ::2] if strided else backing
    assert operation(first, second, out=out) is out
    assert out.tobytes() == expected
    if strided:
        np.testing.assert_array_equal(backing[:, 1::2], -999.0)


@pytest.mark.parametrize("name", ("minimum", "maximum"))
@pytest.mark.parametrize("width", (5, 9, 17, 33, 65))
@pytest.mark.parametrize("reverse", (False, True))
def test_irregular_row_extrema_stepped_output_guard(name, width, reverse):
    rng = np.random.default_rng(20261221)
    values = rng.integers(-3, 4, (257, width)).astype(float)
    bounds = rng.integers(-3, 4, width).astype(float)
    values[::7, ::3] = -0.0
    bounds[::3] = 0.0
    matrix, row = nv.array(values)[::-1, ::-1], nv.array(bounds)[::-1]
    left, right = (row, matrix) if reverse else (matrix, row)
    operation = getattr(nv, name)
    expected = operation(left, right)
    storage = nv.full((257, width * 2), -999.0)
    out = storage[:, ::2]
    assert operation(left, right, out=out) is out
    assert out.tobytes() == expected.tobytes()
    np.testing.assert_array_equal(storage[:, 1::2], -999.0)


@pytest.mark.parametrize("name", ("floor_divide", "remainder"))
@pytest.mark.parametrize("width", (3, 9, 17, 32, 33, 65, 511, 512, 513))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("layout", ("column", "row", "outer"))
def test_bounded_broadcast_divmod_exact_and_late_fallback(name, width, reverse, layout):
    rng = np.random.default_rng(20261221)
    rows = 257
    if layout == "column":
        divisor = rng.uniform(0.25, 2.0, (rows, 1))
        divisor[::3] *= -1
        matrix = divisor * rng.integers(-50, 51, (rows, width))
        matrix[1::3] = np.nextafter(matrix[1::3], np.inf)
        matrix[2::3] = np.nextafter(matrix[2::3], -np.inf)
    elif layout == "row":
        divisor = rng.uniform(0.25, 2.0, width)
        divisor[::3] *= -1
        matrix = divisor * rng.integers(-50, 51, (rows, width))
    else:
        divisor = rng.uniform(0.25, 2.0, width)
        divisor[::3] *= -1
        matrix = rng.uniform(-10.0, 10.0, (rows, 1))
    # Keep early blocks in the bounded domain and include a late fallback.
    matrix[0] = 1.0
    matrix[-1] = 1e200
    if layout != "outer":
        matrix[1, 0] = 0.0
        matrix[2, 0] = -0.0
    left, right = (divisor, matrix) if reverse else (matrix, divisor)
    operation = getattr(nv, name)
    with np.errstate(all="ignore"), warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        broadcast_left, broadcast_right = np.broadcast_arrays(left, right)
        ref = operation(
            nv.array(broadcast_left.ravel()), nv.array(broadcast_right.ravel())
        )
        expected = np.asarray(ref).reshape(rows, width)
        a, b = nv.array(left), nv.array(right)
        actual = operation(a, b)
        np.testing.assert_array_equal(actual, expected)
        np.testing.assert_array_equal(np.signbit(actual), np.signbit(expected))
        storage = nv.full((rows, 2 * width), -999.0)
        output = storage[::-1, ::-2]
        assert operation(a, b, out=output) is output
        np.testing.assert_array_equal(output, expected)
        np.testing.assert_array_equal(np.signbit(output), np.signbit(expected))
        np.testing.assert_array_equal(storage[:, ::2], -999.0)
        if layout != "outer":
            output = b if reverse else a
            assert operation(a, b, out=output) is output
            np.testing.assert_array_equal(output, expected)
            np.testing.assert_array_equal(np.signbit(output), np.signbit(expected))


@pytest.mark.parametrize("name", ("floor_divide", "remainder"))
@pytest.mark.parametrize(
    "case",
    (
        "exact",
        "below",
        "below_mixed",
        "near_integer",
        "large_quotient",
        "mixed",
        "late_exception",
    ),
)
@pytest.mark.parametrize("sticky", (False, True))
def test_bounded_broadcast_divmod_preserves_scalar_flags(name, case, sticky):
    import ctypes
    import platform

    if sys.platform == "win32":
        env = ctypes.CDLL("ucrtbase.dll")
        all_flags, inexact = 31, 16
    elif sys.platform in ("linux", "darwin"):
        env = ctypes.CDLL(None)
        all_flags, inexact = (61, 32) if platform.machine() == "x86_64" else (31, 16)
    else:
        pytest.skip("unsupported floating-point exception representation")
    if sys.platform == "win32":
        # Existing UCRT tests use 31 for the five floating-point flags.
        # FE_INEXACT is 1 in UCRT's public fenv.h.
        inexact = 1
    rows, width = 257, 9
    rhs = np.resize([0.125, 0.25, 0.5, 1.0], (rows, 1))
    lhs = rhs * np.resize(np.arange(1, 10, dtype=float), (rows, width))
    if case in ("below", "below_mixed"):
        rhs = np.resize([0.3, 0.7, 1.1], (rows, 1))
        lhs = rhs * np.resize([0.001, 0.75, 0.0], (rows, width))
        if case == "below_mixed":
            lhs[::3] *= -1
            rhs[::5] *= -1
            lhs[0, 0] = -0.0
    elif case in ("near_integer", "large_quotient", "mixed", "late_exception"):
        rhs = np.linspace(0.125, 1.0, rows).reshape(-1, 1)
        quotients = (
            2.0**20 - np.arange(1, 100, dtype=float)
            if case == "large_quotient"
            else np.arange(1, 100, dtype=float)
        )
        lhs = rhs * np.resize(quotients, (rows, width))
        lhs[::2] = np.nextafter(lhs[::2], 0.0)
        lhs[1::2] = np.nextafter(lhs[1::2], np.inf)
        if case == "mixed":
            lhs[::3] *= -1
            rhs[::5] *= -1
            lhs[0, 0] = -0.0
        elif case == "late_exception":
            rhs[-1, 0] = -0.0
    first, second = nv.array(lhs), nv.array(rhs)
    a, b = np.broadcast_arrays(lhs, rhs)
    scalar_a = nv.array(np.repeat(a.ravel(), 2))[::2]
    scalar_b = nv.array(np.repeat(b.ravel(), 2))[::2]
    scalar_out = nv.empty(rows * width)
    actual_out = nv.empty((rows, width))
    operation = getattr(nv, name)
    saved = (ctypes.c_uint64 * 16)()
    assert env.fegetenv(ctypes.byref(saved)) == 0
    try:
        observed = []
        for left, right, out in (
            (scalar_a, scalar_b, scalar_out),
            (first, second, actual_out),
        ):
            with warnings.catch_warnings(record=True) as caught:
                warnings.simplefilter("always", RuntimeWarning)
                assert env.feclearexcept(all_flags) == 0
                if sticky:
                    if sys.platform == "win32":
                        env.sqrt.argtypes = [ctypes.c_double]
                        env.sqrt.restype = ctypes.c_double
                        env.sqrt(2.0)
                    else:
                        assert env.feraiseexcept(inexact) == 0
                    assert env.fetestexcept(inexact) == inexact
                result = operation(left, right, out=out)
                flags = env.fetestexcept(all_flags)
            observed.append((result.tobytes(), flags, {str(w.message) for w in caught}))
        assert observed[0] == observed[1]
    finally:
        assert env.fesetenv(ctypes.byref(saved)) == 0


@pytest.mark.parametrize("name", ("floor_divide", "remainder"))
@pytest.mark.parametrize("width", (3, 9, 17))
@pytest.mark.parametrize("reverse", (False, True))
@pytest.mark.parametrize("rows", (8, 31, 32, 257))
@pytest.mark.parametrize("layout", ("column", "row"))
def test_matrix_column_divmod_special_values(name, width, reverse, rows, layout):
    values = np.resize([0.0, -0.0, 1.0, -2.0, np.inf, -np.inf, np.nan], (rows, width))
    bounds = np.resize(
        [1.5, -2.5, 0.0, -0.0, np.inf, np.nan],
        (rows, 1) if layout == "column" else (1, width),
    )
    matrix, column = nv.array(values), nv.array(bounds)
    args = (column, matrix) if reverse else (matrix, column)
    expected_args = (bounds, values) if reverse else (values, bounds)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        expected = getattr(np, name)(*expected_args)
    operation = getattr(nv, name)
    for out in (
        None,
        nv.empty(values.shape),
        nv.empty((rows, width * 2))[:, ::2],
        matrix,
    ):
        with warnings.catch_warnings(record=True) as actual_warnings:
            warnings.simplefilter("always")
            actual = operation(*args) if out is None else operation(*args, out=out)
        if out is not None:
            assert actual is out
        np.testing.assert_array_equal(actual, expected)
        valid = ~np.isnan(expected)
        np.testing.assert_array_equal(
            np.signbit(np.asarray(actual)[valid]), np.signbit(expected[valid])
        )
        assert (
            {str(w.message) for w in actual_warnings}
            == {str(w.message) for w in expected_warnings}
        )


@pytest.mark.parametrize("name", ("floor_divide", "remainder"))
@pytest.mark.parametrize("integer_matrix", (False, True))
@pytest.mark.parametrize("rows", (8, 32, 257))
@pytest.mark.parametrize("strided", (False, True))
def test_mixed_bounded_divmod_output(name, integer_matrix, rows, strided):
    values = np.arange(rows * 3).reshape(rows, 3) % 11 - 5
    bounds = np.array([[1, -2, 4]])
    if integer_matrix:
        bounds = bounds.astype(float)
        values[-1, 0] = 2**53 + 1
    else:
        values = values.astype(float)
        values[-1, 0] = 1e200
        values[0, 0] = -0.0
    a, b = nv.array(values), nv.array(bounds)
    backing = nv.full((rows, 6 if strided else 3), -123.0)
    if strided:
        a, b = a[::-1, ::-1], b[:, ::-1]
        values, bounds = values[::-1, ::-1], bounds[:, ::-1]
    out = backing[:, ::2] if strided else backing
    expected = getattr(np, name)(values, bounds)
    assert getattr(nv, name)(a, b, out=out) is out
    np.testing.assert_array_equal(out, expected)
    np.testing.assert_array_equal(np.signbit(out), np.signbit(expected))
    if strided:
        np.testing.assert_array_equal(backing[:, 1::2], -123.0)


@pytest.mark.parametrize("width", [5, 6, 7, 8, 9, 17, 31, 65])
@pytest.mark.parametrize("reverse", [False, True])
def test_wide_column_division_exception_replay(width, reverse):
    values = np.resize([0.5, 1.0, -0.0, 0.0, np.inf, -np.inf, np.nan], (257, width))
    values.view(np.uint64)[-1, -1] = 0x7FF8000000000000
    bounds = np.resize([0.25, -0.0, 0.0, 1.0, -1.0, np.nan], (257, 1))
    a, b = nv.array(values), nv.array(bounds)
    expected_a, expected_b = np.broadcast_arrays(values, bounds)
    if reverse:
        a, b = b, a
        expected_a, expected_b = expected_b, expected_a
    left = nv.array(np.repeat(expected_a.ravel(), 2))[::2]
    right = nv.array(np.repeat(expected_b.ravel(), 2))[::2]
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        expected = nv.divide(left, right).reshape(values.shape)
    for out in (None, nv.empty(values.shape), nv.empty((257, width * 2))[:, ::2]):
        with warnings.catch_warnings(record=True) as actual_warnings:
            warnings.simplefilter("always", RuntimeWarning)
            actual = nv.divide(a, b, out=out)
        np.testing.assert_array_equal(actual, expected)
        valid = ~np.isnan(np.asarray(expected))
        np.testing.assert_array_equal(
            np.signbit(np.asarray(actual)[valid]),
            np.signbit(np.asarray(expected)[valid]),
        )
        assert (
            {str(w.message) for w in actual_warnings}
            == {str(w.message) for w in expected_warnings}
        )
        if out is not None:
            assert actual is out


@pytest.mark.parametrize(
    "name",
    (
        "less",
        "less_equal",
        "equal",
        "not_equal",
        "greater",
        "greater_equal",
        "logical_and",
        "logical_or",
        "logical_xor",
    ),
)
@pytest.mark.parametrize("width", (2, 3, 4, 5, 6, 7, 8, 9, 16, 17, 31, 33))
@pytest.mark.parametrize("layout", ("matrix-row", "matrix-column", "column-row"))
@pytest.mark.parametrize("special", (False, True))
@pytest.mark.parametrize("strided", (False, True))
def test_repeated_float_comparison(name, width, layout, special, strided):
    matrix_width = 1 if layout == "column-row" else width
    matrix = (np.arange(257 * matrix_width).reshape(257, matrix_width) % 5).astype(
        float
    )
    vector = (
        np.arange(257, dtype=float).reshape(257, 1) % 5
        if layout == "matrix-column"
        else np.arange(width, dtype=float)
    )
    if special:
        matrix[0, 0] = np.nan
        matrix.view(np.uint64)[-1, -1] = 0x7FF8000000000000
    actual_matrix, actual_vector = nv.array(matrix), nv.array(vector)
    if strided:
        actual_matrix, actual_vector = actual_matrix[::-1, ::-1], actual_vector[::-1]
        matrix, vector = matrix[::-1, ::-1], vector[::-1]
    operation = getattr(nv, name)
    for reverse in (False, True):
        args = (
            (actual_vector, actual_matrix)
            if reverse
            else (actual_matrix, actual_vector)
        )
        expected_args = (vector, matrix) if reverse else (matrix, vector)
        expected = getattr(np, name)(*expected_args)
        np.testing.assert_array_equal(operation(*args), expected)
        output = (
            nv.empty((257, width * 2), dtype=bool)[:, ::2]
            if strided
            else nv.empty((257, width), dtype=bool)
        )
        assert operation(*args, out=output) is output
        np.testing.assert_array_equal(output, expected)


@pytest.mark.parametrize("mask", [[True, False, True], [True] * 3, [False] * 3])
@pytest.mark.parametrize("rows", [0, 65])
def test_where_repeated_three_mask_preserves_bits(mask, rows):
    bits = np.resize(
        np.array(
            [0x7FF8000000000000, 0x8000000000000000, 0x7FF8000000000000],
            dtype=np.uint64,
        ),
        (rows, 3),
    )
    source = nv.asarray(bits.view(np.float64))
    actual = nv.where(nv.array(mask), source, 0)
    expected = np.where(mask, bits, np.uint64(0))
    assert actual.tobytes() == expected.tobytes()


@pytest.mark.parametrize(("name", "other"), [("nanmin", 1.0), ("nanmax", -1.0)])
def test_nan_extrema_contiguous_signed_zero_and_empty_reduction(name, other):
    operation = getattr(nv, name)
    for first in (-0.0, 0.0):
        values = np.resize(np.array([np.nan, other, first, -first]), 129)
        assert operation(nv.array(values)).hex() == first.hex()
    with pytest.warns(RuntimeWarning, match="All-NaN slice"):
        assert np.isnan(operation(nv.full(129, np.nan)))


@pytest.mark.parametrize("shape", [(12,), (3, 4), (2, 2, 3), (2, 1, 2, 3)])
@pytest.mark.parametrize("axis", [None, 0])
@pytest.mark.parametrize("equal_nan", [False, True])
@pytest.mark.parametrize(
    "options",
    [
        dict(),
        dict(return_inverse=True),
        dict(return_counts=True),
        dict(return_index=True, return_inverse=True, return_counts=True),
    ],
)
def test_unique_nan_native_grouping(shape, axis, equal_nan, options):
    values = np.resize(np.array([np.nan, -0.0, 0.0, 2.0, np.nan, -3.0]), 12).reshape(
        shape
    )
    values = values[..., ::-1]
    actual = nv.unique(nv.asarray(values), axis=axis, equal_nan=equal_nan, **options)
    expected = np.unique(values, axis=axis, equal_nan=equal_nan, **options)
    actual = actual if isinstance(actual, tuple) else (actual,)
    expected = expected if isinstance(expected, tuple) else (expected,)
    inverse_position = 1 + bool(options.get("return_index"))
    for position, (result, reference) in enumerate(zip(actual, expected)):
        if (
            options.get("return_inverse")
            and not options.get("return_index")
            and position == inverse_position
        ):
            # Distinct NaNs can occupy equivalent sorted positions. Check the
            # reconstruction contract rather than NumPy's unstable tie order.
            unique_values = np.asarray(actual[0])
            inverse = np.asarray(result)
            reconstructed = (
                unique_values[inverse]
                if axis is None
                else np.take(unique_values, inverse, axis=axis)
            )
            np.testing.assert_allclose(reconstructed, values, equal_nan=True)
        else:
            np.testing.assert_allclose(result, reference, equal_nan=True)


@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("outside_bucket", [None, np.inf, np.nextafter(0.0, 1.0)])
def test_unique_float_pairs_preserve_representations_and_indices(
    reverse, outside_bucket
):
    values = np.tile(
        [
            [-0.0, 1.0],
            [0.0, 1.0],
            [-127.0, 3.0],
            [127.0, -2.0],
            [np.nan, 1.0],
            [np.nan, 2.0],
            [-6.0, np.nan],
        ],
        (17, 1),
    )
    values.view(np.uint64)[4, 0] = 0x7FF8000000000000
    values.view(np.uint64)[5, 0] = 0x7FF8000000000000
    if outside_bucket is not None:
        values[-1, 1] = outside_bucket
    source = nv.asarray(values)
    if reverse:
        source, values = source[::-1, ::-1], values[::-1, ::-1]
    options = dict(axis=0, return_index=True, return_inverse=True, return_counts=True)
    actual = nv.unique(source, **options)
    expected = np.unique(values, **options)
    for result, reference in zip(actual, expected):
        np.testing.assert_array_equal(result, reference)
    first = np.asarray(actual[1])
    np.testing.assert_array_equal(
        np.asarray(actual[0]).view(np.uint64), values[first].view(np.uint64)
    )


@pytest.mark.parametrize("name", ["abs", "positive"])
@pytest.mark.parametrize("dtype", [float, int])
def test_unary_output_typed_rows_preserve_integer_limits_and_bits(name, dtype):
    values = (
        np.array([-0.0, 0.0, -np.inf, np.inf, np.nan, -3.0])
        if dtype is float
        else np.array([-(2**63), 2**63 - 1, -3, 0, 1, 7], dtype=np.int64)
    )
    a = nv.array(values.reshape(2, 3).tolist(), dtype=dtype)[:, ::-1]
    storage = nv.zeros(8, dtype=dtype)
    destination = storage[1:-1].reshape(2, 3)
    assert getattr(nv, name)(a, out=destination) is destination
    expected = getattr(np, name)(values.reshape(2, 3)[:, ::-1])
    np.testing.assert_array_equal(destination, expected)
    if dtype is float:
        assert destination.tobytes() == expected.tobytes()


@pytest.mark.parametrize("name", ["left_shift", "right_shift"])
@pytest.mark.parametrize("count", [-1, 0, 1, 63, 64, 65])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("repeat", [1, 8])
def test_multidimensional_scalar_shift_output(name, count, reverse, repeat):
    values = np.tile(
        np.array(
            [-(2**63), 2**63 - 1, -2, -1, 0, 1, 2, 63, 64, 65, -64, 7], dtype=np.int64
        ),
        repeat,
    ).reshape(2, 2, 3 * repeat)
    storage = nv.array(np.r_[99, values.ravel(), 99].tolist(), dtype=int)
    source = storage[1:-1].reshape(values.shape)
    args = (count, source) if reverse else (source, count)
    ref_args = (count, values) if reverse else (values, count)
    expected = getattr(np, name)(*ref_args)
    assert getattr(nv, name)(*args, out=source) is source
    np.testing.assert_array_equal(source, expected)
    assert storage[0] == 99 and storage[-1] == 99


@pytest.mark.parametrize("length", [12, 33])
def test_scalar_shift_output_hazardous_alias(length):
    values = np.arange(length + 1, dtype=np.int64)
    source = nv.array(values.tolist(), dtype=int)
    left, output = source[:-1].reshape(-1, 3), source[1:].reshape(-1, 3)
    assert nv.left_shift(left, 2, out=output) is output
    np.testing.assert_array_equal(output, (values[:-1] << 2).reshape(-1, 3))


@pytest.mark.parametrize("name", ["fmax", "fmin", "copysign"])
def test_special_binary_identical_inplace(name):
    source = nv.array([[1.0, -0.0, 3.0], [-4.0, 5.0, -6.0]])
    expected = getattr(np, name)(np.asarray(source).copy(), np.asarray(source).copy())
    assert getattr(nv, name)(source, source, out=source) is source
    assert source.tobytes() == expected.tobytes()


@pytest.mark.parametrize("length", [0, 1, 2, 3, 4, 5, 32])
@pytest.mark.parametrize("keepdims", [False, True])
@pytest.mark.parametrize("layout", ["contiguous", "reverse", "transpose"])
def test_fused_vecdot_matches_product_reduction(length, keepdims, layout):
    values = (np.arange(8 * length).reshape(8, length) % 7 - 3).astype(float) / 7
    a = nv.array(values.tolist()).reshape(values.shape)
    b = nv.array((values * 0.75).tolist()).reshape(values.shape)
    options = {"axis": -1, "keepdims": keepdims}
    if layout == "reverse":
        a, b = a[:, ::-1], b[:, ::-1]
    elif layout == "transpose":
        b = b.T
        options = {"axes": [(1,), (0,), (0,) if keepdims else ()], "keepdims": keepdims}
    product = np.asarray(a) * (
        np.asarray(b).T if layout == "transpose" else np.asarray(b)
    )
    # The old implementation rounds products separately before summing.
    expected = nv.sum(
        nv.array(product.tolist()).reshape(product.shape), axis=1, keepdims=keepdims
    )
    if keepdims and layout == "transpose":
        expected = expected.T
    actual = nv.vecdot(a, b, **options)
    assert actual.tobytes() == expected.tobytes()
    storage = nv.zeros(actual.size + 2)
    destination = storage[1:-1].reshape(actual.shape)
    assert nv.vecdot(a, b, out=destination, **options) is destination
    assert destination.tobytes() == expected.tobytes()


@pytest.mark.parametrize("special", [np.nan, np.inf, -np.inf, 1e200])
def test_fused_vecdot_nonfinite_fallback(special):
    import warnings

    a = nv.array([[1.0, special, -0.0], [2.0, 3.0, 4.0]])
    b = nv.array([[2.0, 0.0, 1.0], [1.0, 2.0, 3.0]])
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = nv.sum(nv.multiply(a, b), axis=-1)
        actual = nv.vecdot(a, b)
    np.testing.assert_allclose(actual, expected, equal_nan=True)


def test_fused_vecdot_output_alias_and_broadcast():
    values = np.arange(24.0).reshape(8, 3) / 7
    a = nv.array(values.tolist())
    expected = np.vecdot(values, [1.0, 2.0, 3.0])
    output = a.reshape(24)[:8]
    assert nv.vecdot(a, nv.array([1.0, 2.0, 3.0]), out=output) is output
    np.testing.assert_allclose(output, expected)
    a = nv.array(values.tolist())
    expanded = nv.zeros((2, 8))
    assert nv.vecdot(a, a, out=expanded) is expanded
    np.testing.assert_allclose(
        expanded, np.broadcast_to(np.vecdot(values, values), expanded.shape)
    )


@pytest.mark.parametrize("equal_nan", [False, True])
@pytest.mark.parametrize("return_counts", [False, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_nan_unique_values_keep_nans_and_first_zero(equal_nan, return_counts, reverse):
    bits = np.array(
        [
            0x7FF8000000000000,
            0x8000000000000000,
            0,
            0x7FF8000000000000,
            0x4000000000000000,
            0x7FF8000000000000,
        ],
        dtype=np.uint64,
    )
    values = bits.view(np.float64)
    if reverse:
        values = values[::-1]
    actual = nv.unique(
        nv.asarray(values), equal_nan=equal_nan, return_counts=return_counts
    )
    result, counts = actual if return_counts else (actual, None)
    ref = np.unique(values, equal_nan=equal_nan, return_counts=return_counts)
    np.testing.assert_array_equal(result, ref[0] if return_counts else ref)
    if return_counts:
        np.testing.assert_array_equal(counts, ref[1])
    output_bits = np.asarray(result).view(np.uint64)
    first_zero = values.view(np.uint64)[values == 0][0]
    assert output_bits[0] == first_zero
    nan_bits = values.view(np.uint64)[np.isnan(values)]
    np.testing.assert_array_equal(
        output_bits[2:], nan_bits[:1] if equal_nan else nan_bits
    )


@pytest.mark.parametrize("length", [0, 1, 2, 3, 4, 8, 15, 16, 17])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("descending", [False, True])
def test_small_axis_sort_stability_and_dispatch_boundary(length, dtype, descending):
    values = (np.arange(5 * length).reshape(5, length) % 7 - 3).astype(dtype)
    if length >= 2:
        if dtype is float:
            values[:, 0], values[:, -1] = np.nan, -0.0
        elif dtype is int:
            values[:, 0], values[:, -1] = -(2**63), 2**63 - 1
    values = values[:, ::-1]
    source = nv.asarray(values)
    if descending:
        positions = (
            length - 1 - np.argsort(values[:, ::-1], axis=-1, kind="stable")[:, ::-1]
        )
    else:
        positions = np.argsort(values, axis=-1, kind="stable")
    np.testing.assert_array_equal(nv.argsort(source, descending=descending), positions)
    expected = np.take_along_axis(values, positions, axis=-1)
    np.testing.assert_array_equal(nv.sort(source, descending=descending), expected)


@pytest.mark.parametrize("length", [1, 2, 3, 4])
def test_fused_vecdot_preserves_zero_product_rounding(length):
    a = nv.array(np.full((3, length), -0.0).tolist())
    b = nv.ones((3, length))
    expected = nv.sum(nv.multiply(a, b), axis=-1)
    assert nv.vecdot(a, b).tobytes() == expected.tobytes()


@pytest.mark.parametrize("name", ["fmax", "fmin", "copysign"])
@pytest.mark.parametrize("scalar", [-np.inf, -0.0, 0.0, 1.0, np.inf, np.nan])
@pytest.mark.parametrize("reverse", [False, True])
def test_special_scalar_direct_output_preserves_nan_and_zero_bits(
    name, scalar, reverse
):
    bits = np.array(
        [
            0x7FF8000000000000,
            0xFFF8000000000000,
            0x8000000000000000,
            0,
            0x7FF0000000000000,
            0xFFF0000000000000,
            0x4000000000000000,
            0xC000000000000000,
        ],
        dtype=np.uint64,
    )
    source = nv.asarray(bits.view(np.float64).reshape(2, 4))
    args = (float(scalar), source) if reverse else (source, float(scalar))
    expected = getattr(nv, name)(*args)
    storage = nv.zeros(10)
    destination = storage[1:-1].reshape(2, 4)
    assert getattr(nv, name)(*args, out=destination) is destination
    assert destination.tobytes() == expected.tobytes()
    assert storage[0] == 0 and storage[-1] == 0


@pytest.mark.parametrize("name", ["fmax", "fmin"])
@pytest.mark.parametrize("scalar", [-0.0, 0.0, -1.0, 1.0])
@pytest.mark.parametrize("reverse", [False, True])
def test_vectorized_scalar_extrema_zero_policy(name, scalar, reverse):
    values = np.tile(
        np.array([
            -0.0,
            0.0,
            -2.0,
            2.0,
            -np.inf,
            np.inf,
            np.nextafter(0.0, 1.0),
            -np.nextafter(0.0, 1.0),
        ]),
        8,
    )
    source = nv.array(values.reshape(8, 8).tolist())
    args = (scalar, source) if reverse else (source, scalar)
    reference_args = (scalar, values) if reverse else (values, scalar)
    expected = getattr(np, name)(*reference_args)
    output = nv.zeros((8, 8))
    assert getattr(nv, name)(*args, out=output) is output
    np.testing.assert_array_equal(np.asarray(output).ravel(), expected)
    if scalar == 0:
        zeros = np.asarray(output).ravel() == 0
        signs = np.signbit(values)
        expected_signs = (
            signs & np.signbit(scalar) if name == "fmax" else signs | np.signbit(scalar)
        )
        np.testing.assert_array_equal(
            np.signbit(np.asarray(output).ravel())[zeros], expected_signs[zeros]
        )


@pytest.mark.parametrize("name", ["fmax", "fmin"])
@pytest.mark.parametrize("position", [7, 127, 128, 129])
def test_vectorized_scalar_extrema_nan_fallback_output(name, position):
    data = np.resize(np.array([-0.0, 0.0, -1.0, 1.0]), 259)
    data.view(np.uint64)[position] = 0x7FF8000000000000
    data.view(np.uint64)[257] = 0x8000000000000001
    source = nv.array(data)
    reversed_output = nv.empty(data.size)
    operation = getattr(nv, name)
    operation(source[::-1], -0.0, out=reversed_output)
    assert operation(source, -0.0, out=source) is source
    assert source.tobytes() == reversed_output[::-1].tobytes()


@pytest.mark.parametrize("name", ["maximum", "minimum", "fmax", "fmin"])
@pytest.mark.parametrize("length", [65, 259, 4225])
def test_pair_extrema_nans_with_inplace_output(name, length):
    left = np.linspace(-1.0, 1.0, length)
    right = -left
    position = length - 5
    left.view(np.uint64)[position : position + 2] = [
        0x7FF8000000000000,
        0x7FF8000000000000,
    ]
    right.view(np.uint64)[position : position + 2] = [
        0x7FF8000000000000,
        0x7FF8000000000000,
    ]
    left[-1] = -0.0
    right[-1] = 0.0
    operation = getattr(nv, name)
    reference_left = nv.array(np.repeat(left, 2))[::2]
    reference_right = nv.array(np.repeat(right, 2))[::2]
    expected = operation(reference_left, reference_right).tobytes()
    for out_side in (None, 0, 1):
        operands = nv.array(left), nv.array(right)
        output = None if out_side is None else operands[out_side]
        assert operation(*operands, out=output).tobytes() == expected


@pytest.mark.parametrize("position", [0, 127, 128, 255, 256, 512, 1024])
def test_contiguous_division_keeps_negative_zero_at_block_boundaries(position):
    numerator = np.arange(1, 1026, dtype=np.float64)
    denominator = np.full(numerator.shape, -2.0)
    denominator[position] = -0.0
    with np.errstate(divide="ignore"):
        reference = np.divide(numerator, denominator)
    left, right = nv.array(numerator), nv.array(denominator)
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        assert nv.divide(left, right, out=right) is right
    assert np.asarray(right).tobytes() == reference.tobytes()


@pytest.mark.parametrize("inplace", [False, True])
def test_windows_contiguous_sqrt_matches_strided_crt_results(inplace):
    import ctypes

    from nvarray import _core

    if sys.platform != "win32" or not _core._common_kernels:
        pytest.skip("uses the common Windows CRT square-root path")
    crt = ctypes.CDLL("ucrtbase.dll")
    crt._errno.restype = ctypes.POINTER(ctypes.c_int)
    errno = crt._errno()
    old_errno = errno[0]
    old_flags = ctypes.c_uint()
    assert crt.fegetexceptflag(ctypes.byref(old_flags), 31) == 0
    bits = np.linspace(0.01, 3.0, 521).view(np.uint64)
    bits[[0, 31, 63, 127, 385, 511, 512, 520]] = [
        0,
        1,
        0x7FF8000000000000,
        0x7FF8000000000000,
        0xBFF0000000000000,
        0xFFF0000000000000,
        0x8000000000000000,
        0x8000000000000001,
    ]
    data = bits.view(np.float64)
    reference = nv.array(np.repeat(data, 2))[::2]
    source = nv.array(data)
    try:
        with warnings.catch_warnings(record=True) as expected:
            warnings.simplefilter("always", RuntimeWarning)
            errno[0] = 0
            assert crt.feclearexcept(31) == 0
            want = nv.sqrt(reference)
            expected_errno = errno[0]
            expected_flags = crt.fetestexcept(31)
        with warnings.catch_warnings(record=True) as actual:
            warnings.simplefilter("always", RuntimeWarning)
            errno[0] = 0
            assert crt.feclearexcept(31) == 0
            got = nv.sqrt(source, out=source if inplace else None)
            actual_errno = errno[0]
            actual_flags = crt.fetestexcept(31)
    finally:
        crt.fesetexceptflag(ctypes.byref(old_flags), 31)
        errno[0] = old_errno
    assert actual_errno == expected_errno
    assert actual_flags == expected_flags
    assert [str(w.message) for w in actual] == [str(w.message) for w in expected]
    assert got.tobytes() == want.tobytes()


@pytest.mark.parametrize("inplace", [False, True])
def test_contiguous_integer_negation_preserves_signed_limits(inplace):
    info = np.iinfo(np.int64)
    values = np.resize(np.array([info.min, info.max, -1, 0, 1], dtype=np.int64), 129)
    source = nv.array(values)
    result = nv.negative(source, out=source if inplace else None)
    np.testing.assert_array_equal(np.asarray(result), np.negative(values))


def test_dense_float_nonzero_keeps_order_across_blocks():
    values = np.full(259, 2.5)
    values[[0, 31, 32, 127, 128, 256, 258]] = -0.0
    values[[33, 129, 257]] = np.nan
    (indices,) = nv.nonzero(nv.array(values))
    np.testing.assert_array_equal(np.asarray(indices), np.flatnonzero(values))


def test_large_sort_preserves_values_and_tie_order():
    exceptional_bits = np.resize(
        np.array(
            [
                0x3FF0000000000000,
                0x8000000000000000,
                0x7FF8000000000000,
                0xBFF0000000000000,
                0,
                0x7FF8000000000000,
            ],
            dtype=np.uint64,
        ),
        167,
    )
    bounded = np.resize(np.array([127.0, -127.0, 0.0, 1.0, -3.0]), 167)
    fractional = bounded.copy()
    fractional[-1] = 0.25
    for values in (bounded, fractional, exceptional_bits.view(np.float64)):
        order = np.argsort(values, kind="stable")
        assert nv.sort(nv.array(values)).tobytes() == values[order].tobytes()
        np.testing.assert_array_equal(nv.argsort(nv.array(values)), order)
    np.testing.assert_array_equal(
        nv.argsort(nv.array(bounded), descending=True),
        np.argsort(-bounded, kind="stable"),
    )


@pytest.mark.parametrize(
    "case", ["normal", "mixed", "subnormal", "zero", "infinity", "nan"]
)
def test_windows_arm64_contiguous_remainder_matches_scalar_status(case):
    import ctypes
    import platform

    if platform.system() != "Windows" or platform.machine().lower() != "arm64":
        pytest.skip("uses the Windows ARM64 floating-point environment")
    env = ctypes.CDLL("ucrtbase.dll")
    env._errno.restype = ctypes.POINTER(ctypes.c_int)
    errno = env._errno()
    original_errno = errno[0]
    original_round = env.fegetround()
    original_flags = ctypes.c_ulong()
    assert env.fegetexceptflag(ctypes.byref(original_flags), 31) == 0

    tiny = np.finfo(np.float64).tiny
    left = np.resize([2.0, -2.0, 0.75, -0.75, np.nextafter(tiny, np.inf)], 65)
    right = np.resize([1.0, -1.0, 0.5, -0.5, tiny], 65)
    special = {
        "mixed": -1.0,
        "subnormal": np.nextafter(0.0, 1.0),
        "zero": -0.0,
        "infinity": np.inf,
    }
    if case == "nan":
        right.view(np.uint64)[-1] = 0x7FF8000000000000
    elif case != "normal":
        right[-1] = special[case]
    contiguous = tuple(nv.frombuffer(values.tobytes()) for values in (left, right))
    strided = tuple(
        nv.frombuffer(np.repeat(values, 2).tobytes())[::2] for values in (left, right)
    )
    preset = ctypes.c_ulong(4)

    def run(args):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert env.feclearexcept(31) == 0
            assert env.fesetexceptflag(ctypes.byref(preset), 31) == 0
            errno[0] = 33
            result = nv.remainder(*args)
            state = env.fetestexcept(31), errno[0]
        return result.tobytes(), state, [(w.category, str(w.message)) for w in caught]

    try:
        for mode in (0, 256, 512, 768):
            assert env.fesetround(mode) == 0
            assert run(contiguous) == run(strided)
    finally:
        assert env.fesetround(original_round) == 0
        assert env.fesetexceptflag(ctypes.byref(original_flags), 31) == 0
        errno[0] = original_errno


@pytest.mark.parametrize("name", ["fmax", "fmin"])
@pytest.mark.parametrize("position", [0, 7, 8, 31, 63])
def test_vectorized_scalar_extrema_nan_fallback_flags(name, position):
    import ctypes
    import gc
    import platform
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("processor exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    saved = ctypes.c_int()
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    data = np.linspace(-2.0, 2.0, 64)
    data.view(np.uint64)[position] = 0x7FF8000000000000
    a = nv.asarray(data)
    was_enabled = gc.isenabled()
    gc.disable()
    try:
        results = []
        for source in (a, a[::-1]):
            output = nv.zeros(64)
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            getattr(nv, name)(source, 0.3, out=output)
            flags = fenv.fetestexcept(31)
            results.append(
                (output.tobytes() if source is a else output[::-1].tobytes(), flags)
            )
        assert results[0] == results[1]
    finally:
        fenv.fesetexceptflag(ctypes.byref(saved), 31)
        if was_enabled:
            gc.enable()


@pytest.mark.parametrize("dtype", [int, bool])
@pytest.mark.parametrize(
    "query", [False, True, -1, 0, 1, 7, 2**63 - 1, -(2**63), 2**100, -(2**100)]
)
def test_native_membership_matches_numpy(dtype, query):
    values = (
        np.array([-(2**63), 2**63 - 1, -3, 0, 1, 7], dtype=np.int64)
        .astype(dtype)
        .reshape(2, 3)
    )
    a = nv.array(values.tolist(), dtype=dtype)
    for source, expected in [
        (a, values),
        (a[:, ::-1], values[:, ::-1]),
        (a.T, values.T),
        (a[:0], values[:0]),
    ]:
        try:
            reference = bool(np.any(expected == query))
        except OverflowError:
            with pytest.raises(OverflowError):
                query in source
        else:
            assert (query in source) == reference
    # Floating queries still use the generic cross-type comparison rules.
    assert (1.0 in a) == bool(np.any(values == 1.0))


@pytest.mark.parametrize("indices", [(2, 0), [], [[2, 0]], [True, False, True]])
def test_tuple_row_gather_full_slice_preserves_general_cases(indices):
    values = np.arange(12).reshape(3, 4)[:, ::-1]
    source = nv.asarray(values)
    key = (indices, slice(None))
    np.testing.assert_array_equal(source[key], values[key])
    with pytest.raises(TypeError):
        source[indices, slice(None, None, 1.0)]
    with pytest.raises(IndexError):
        source[nv.ones((3, 4), dtype=bool), slice(None)]


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("protocol", list(range(6)))
@pytest.mark.parametrize("shape", [(2, 3, 4), (2, 2, 2, 3)])
def test_native_byte_pickle_protocols(dtype, protocol, shape):
    import pickle

    values = np.arange(24).astype(dtype).reshape(shape)[:, ::-1, ::-1]
    source = nv.asarray(memoryview(values).toreadonly())
    restored = pickle.loads(pickle.dumps(source, protocol=protocol))
    assert restored.shape == source.shape and restored.dtype is dtype
    assert not restored.readonly
    np.testing.assert_array_equal(restored, values)
    index = (0,) * restored.ndim
    restored[index] = not restored[index]
    np.testing.assert_array_equal(source, values)


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_native_byte_pickle_opposite_endian_and_validation(dtype):
    import sys
    from nvarray._core import _restore_pickled_buffer, _restore_pickled_array

    values = (
        [1.5, -0.0, float("inf"), float("nan")]
        if dtype is float
        else [-(2**63), 2**63 - 1, 0, 1] if dtype is int else [True, False, True, False]
    )
    source = nv.array(values, dtype=dtype).reshape(2, 2)
    data = source.tobytes()
    width = 1 if dtype is bool else 8
    opposite_data = b"".join(
        data[i : i + width][::-1] for i in range(0, len(data), width)
    )
    opposite = "big" if sys.byteorder == "little" else "little"
    restored = _restore_pickled_buffer(source.shape, dtype, opposite_data, opposite)
    assert restored.tobytes() == source.tobytes()
    with pytest.raises(ValueError):
        _restore_pickled_buffer(source.shape, dtype, data[:-1], sys.byteorder)
    with pytest.raises(ValueError):
        _restore_pickled_buffer(source.shape, dtype, data, "invalid")
    with pytest.raises(TypeError):
        _restore_pickled_buffer(source.shape, dtype, data.hex(), sys.byteorder)
    kept = _restore_pickled_buffer(source.shape, dtype, bytearray(data), sys.byteorder)
    np.testing.assert_array_equal(kept, source)
    legacy = _restore_pickled_array(source.shape, dtype, source.tolist())
    np.testing.assert_array_equal(legacy, source)


def test_native_byte_pickle_normalizes_boolean_storage():
    import pickle

    data = np.array([0, 2, 255], dtype=np.uint8)
    source = nv.asarray(data.view(np.bool_))
    restored = pickle.loads(pickle.dumps(source))
    assert restored.tobytes() == bytes([0, 1, 1])
    assert source.tobytes() == bytes([0, 2, 255])


@pytest.mark.parametrize(
    "name",
    [
        "log",
        "log10",
        "log2",
        "log1p",
        "exp",
        "expm1",
        "arcsin",
        "arcsinh",
        "arctan",
        "sinh",
        "trunc",
        "cos",
        "tan",
        "arccos",
        "floor",
        "ceil",
        "rint",
        "sign",
        "isnan",
        "isinf",
        "isfinite",
        "signbit",
    ],
)
@pytest.mark.parametrize("size", [0, 1, 3, 8, 33])
def test_direct_unary_output_offset_and_overlap(name, size):
    values = np.linspace(0.1, 0.9, size * 3).reshape(size, 3)
    a = nv.array(values.tolist()).reshape(size, 3)
    operation = getattr(nv, name)
    reference = getattr(np, name)(values)
    kind = bool if reference.dtype.kind == "b" else float
    storage = nv.full((size + 2, 3), True if kind is bool else -19.0, dtype=kind)
    out = storage[1:-1]
    assert operation(a, out=out) is out
    np.testing.assert_allclose(np.asarray(out), reference, rtol=1e-13, atol=1e-15)
    assert storage[0].tolist() == [True if kind is bool else -19.0] * 3
    assert storage[-1].tolist() == [True if kind is bool else -19.0] * 3
    if kind is float:
        overlapping = nv.array(
            np.linspace(0.1, 0.9, (size + 1) * 3).reshape(size + 1, 3).tolist()
        )
        expected = getattr(np, name)(np.asarray(overlapping[:-1]).copy())
        operation(overlapping[:-1], out=overlapping[1:])
        np.testing.assert_allclose(
            np.asarray(overlapping[1:]), expected, rtol=1e-13, atol=1e-15
        )


@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize("scalar", [False, True, 0, 1, 0.3, float("nan")])
@pytest.mark.parametrize("dtype", [bool, int, float])
def test_direct_scalar_logical_output(name, scalar, dtype):
    values = np.array([[0, 1, -1], [2, 0, 3]], dtype=dtype)
    a = nv.array(values.tolist(), dtype=dtype)
    backing = nv.zeros((4, 3), dtype=bool)
    out = backing[1:3]
    expected = getattr(np, name)(values, scalar)
    assert getattr(nv, name)(a, scalar, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected)
    assert getattr(nv, name)(scalar, a, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize(
    "name",
    ["sum", "mean", "argmin", "argmax", "nanmin", "nanmax", "nansum", "var", "std"],
)
@pytest.mark.parametrize(
    "shape", [(0, 3), (8, 1), (8, 3), (8, 16), (8, 17), (2, 4, 3), (2, 1, 4, 3)]
)
@pytest.mark.parametrize("keepdims", [False, True])
def test_short_row_reduction_and_output(name, shape, keepdims):
    values = np.linspace(-0.8, 0.9, np.prod(shape)).reshape(shape)
    if values.size and name.startswith("nan"):
        values.flat[::5] = np.nan
    operation = getattr(nv, name)
    a = nv.array(values.tolist()).reshape(shape)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values, axis=-1, keepdims=keepdims)
        actual = operation(a, axis=-1, keepdims=keepdims)
        np.testing.assert_allclose(np.asarray(actual), expected, rtol=1e-13, atol=1e-15)
        kind = int if name in ("argmin", "argmax") else float
        backing = nv.zeros((expected.size + 2,), dtype=kind)
        out = backing[1:-1].reshape(expected.shape)
        assert operation(a, axis=-1, keepdims=keepdims, out=out) is out
        np.testing.assert_allclose(np.asarray(out), expected, rtol=1e-13, atol=1e-15)


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("shape", [(3,), (0, 3), (4, 3), (2, 3, 4)])
def test_native_stack_axes_dtype_and_strided_output(dtype, shape):
    raw = (np.arange(np.prod(shape)).reshape(shape) % 5).astype(dtype)
    a = nv.array(raw.tolist(), dtype=dtype).reshape(shape)
    b = a[::-1]
    for axis in range(-len(shape) - 1, len(shape) + 1):
        expected = np.stack((raw, raw[::-1]), axis=axis)
        result = nv.stack((a, b), axis=axis)
        np.testing.assert_array_equal(np.asarray(result), expected)
        backing = nv.zeros(expected.size + 2, dtype=dtype)
        out = backing[1:-1].reshape(expected.shape)
        assert nv.stack((a, b), axis=axis, out=out) is out
        np.testing.assert_array_equal(np.asarray(out), expected)
        np.testing.assert_array_equal(
            np.asarray(nv.stack((a, b), axis=axis, dtype=dtype)), expected
        )


@pytest.mark.parametrize("dtype", [bool, int, float])
def test_empty_stack_reversed_columns(dtype):
    empty = nv.empty((0, 3), dtype=dtype)[:, ::-1]
    result = nv.stack((empty, empty), axis=0)
    assert result.shape == (2, 0, 3)
    assert result.dtype is dtype
    assert result.tobytes() == b""
    assert nv.stack((empty, empty), axis=0, out=result) is result


@pytest.mark.parametrize("dtype", (float, int))
@pytest.mark.parametrize("count", (2, 3))
@pytest.mark.parametrize("third_step", (1, 3))
def test_large_stack_vector_words_reuse(dtype, count, third_step):
    length = 513
    raw = np.arange(length * 3, dtype=np.uint64) + 2**53
    if dtype is float:
        raw[1] = 0x7FF8000000000000
        raw[2] = 0x8000000000000000
        raw = raw.view(np.float64)
    else:
        raw = raw.view(np.int64)
    arrays = (raw[:length], raw[length : 2 * length], raw[::third_step][:length])[
        :count
    ]
    native = tuple(nv.asarray(a) for a in arrays)
    expected = np.stack(arrays, axis=-1)
    assert nv.stack(native, axis=-1).tobytes() == expected.tobytes()
    backing = nv.full((length + 2, count), -123, dtype=dtype)
    out = backing[1:-1]
    assert nv.stack(native, axis=-1, out=out) is out
    assert out.tobytes() == expected.tobytes()
    np.testing.assert_array_equal(backing[0], -123)
    np.testing.assert_array_equal(backing[-1], -123)


@pytest.mark.parametrize("name", ["log", "exp", "log1p", "expm1"])
def test_libm_inplace_exceptional_replay(name):
    values = np.resize(
        np.array([-np.inf, -1000.0, -1.0, 0.0, 1.0, 1000.0, np.inf, np.nan]), 40
    )
    a = nv.array(values.tolist())
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(nv, name)(a).tolist()
        assert getattr(nv, name)(a, out=a) is a
    np.testing.assert_allclose(np.asarray(a), expected, equal_nan=True)


@pytest.mark.parametrize("reverse", [False, True])
def test_trunc_block_boundaries_and_signed_zero(reverse):
    values = np.concatenate((
        np.linspace(-0.49, -0.26, 64),
        np.linspace(4.01, 7.99, 64),
        np.array([-0.0, np.nextafter(0.0, 1.0), -np.inf, 1.75]),
    ))
    source = nv.array(values)
    if reverse:
        source = source[::-1]
        values = values[::-1]
    out = nv.empty(source.shape)
    assert nv.trunc(source, out=out) is out
    np.testing.assert_array_equal(
        np.asarray(out).view(np.uint64), np.trunc(values).view(np.uint64)
    )


def test_rint_subunit_blocks_preserve_ties_and_signs():
    values = np.concatenate((
        np.resize([0.5, -0.5], 64),
        np.resize([np.nextafter(0.5, 1.0), np.nextafter(-0.5, -1.0)], 64),
        np.array([1.5, -2.5, -0.0, np.inf]),
    ))
    source = nv.array(values)
    out = nv.empty(source.shape)
    assert nv.rint(source, out=out) is out
    np.testing.assert_array_equal(
        np.asarray(out).view(np.uint64), np.rint(values).view(np.uint64)
    )


@pytest.mark.parametrize("name", ["floor", "ceil"])
@pytest.mark.parametrize("reverse", [False, True])
def test_directed_round_blocks_preserve_signed_zero_and_fallback(name, reverse):
    fractions = np.linspace(0.25, 0.75, 64)
    values = np.concatenate((
        fractions,
        -fractions,
        np.where(np.arange(64) % 2, fractions, -fractions),
        np.array([-0.0, np.nextafter(0.0, 1.0), np.inf, -1.75]),
    ))
    source = nv.array(values[::-1].copy())[::-1] if reverse else nv.array(values)
    operation = getattr(nv, name)
    expected = getattr(np, name)(values).view(np.uint64)
    np.testing.assert_array_equal(
        np.asarray(operation(source)).view(np.uint64), expected
    )
    output = nv.empty(source.shape)
    assert operation(source, out=output) is output
    np.testing.assert_array_equal(np.asarray(output).view(np.uint64), expected)


@pytest.mark.parametrize("name", ["sum", "mean", "cumsum", "cumprod", "nansum"])
@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("shape", [(0, 3), (4, 0), (4, 3), (2, 4, 3)])
def test_native_last_axis_dtype_accumulation(name, dtype, shape):
    values = np.linspace(-2.8, 3.2, np.prod(shape)).reshape(shape)
    a = nv.array(values.tolist()).reshape(shape)
    options = {"axis": -1, "dtype": dtype}
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values, **options)
        actual = getattr(nv, name)(a, **options)
        np.testing.assert_allclose(np.asarray(actual), expected, rtol=1e-13, atol=1e-15)


@pytest.mark.parametrize(
    "name",
    [
        "add",
        "subtract",
        "multiply",
        "divide",
        "floor_divide",
        "remainder",
        "power",
        "equal",
        "not_equal",
        "less",
        "less_equal",
        "greater",
        "greater_equal",
    ],
)
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("scalar", [0.3, -0.0, float("inf"), float("nan")])
def test_direct_float_scalar_arithmetic_values_and_offset(name, reverse, scalar):
    values = np.resize(np.array([-0.8, -0.0, 0.2, 0.8, np.inf, np.nan]), 33).reshape(
        11, 3
    )
    a = nv.array(values.tolist())
    left, right = (scalar, a) if reverse else (a, scalar)
    np_left, np_right = (scalar, values) if reverse else (values, scalar)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(nv, name)(left, right)
        kind = expected.dtype
        backing = nv.zeros((13, 3), dtype=kind)
        out = backing[1:-1]
        assert getattr(nv, name)(left, right, out=out) is out
        np.testing.assert_allclose(
            np.asarray(out), np.asarray(expected), rtol=1e-13, atol=1e-15
        )


@pytest.mark.parametrize("name", ["floor_divide", "remainder", "power"])
@pytest.mark.parametrize("strided", [False, True])
def test_direct_native_integer_output_edges(name, strided):
    values = np.array([[-(2**63), -9, 0], [2**63 - 1, 4, -5]], dtype=np.int64)
    divisors = np.array([[-1, 3, 0], [2, -3, 2]], dtype=np.int64)
    if name == "power":
        divisors = np.abs(divisors)
    a, b = nv.array(values.tolist()), nv.array(divisors.tolist())
    storage = nv.zeros((4, 6), dtype=int)
    out = storage[1:3, ::2] if strided else nv.zeros((2, 3), dtype=int)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values, divisors)
        assert getattr(nv, name)(a, b, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize("name", ["dot", "matmul"])
@pytest.mark.parametrize("core", [0, 1, 3, 5])
@pytest.mark.parametrize("columns", [1, 3])
@pytest.mark.parametrize("reverse", [False, True])
def test_native_matrix_output_offsets_and_strides(name, core, columns, reverse):
    values = np.arange(4 * core, dtype=float).reshape(4, core) / 7
    right = np.arange(core * columns, dtype=float).reshape(core, columns) / 5
    if reverse:
        values = values[::-1, ::-1]
        right = right[::-1, ::-1]
    a = nv.array(values.tolist()).reshape(values.shape)
    b = nv.array(right.tolist()).reshape(right.shape)
    storage = nv.full((6, columns), -19.0)
    out = storage[1:-1]
    expected = getattr(np, name)(values, right)
    assert getattr(nv, name)(a, b, out=out) is out
    np.testing.assert_allclose(np.asarray(out), expected, rtol=1e-13, atol=1e-15)
    assert storage[0].tolist() == [-19.0] * columns
    assert storage[-1].tolist() == [-19.0] * columns


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("source_dtype", [bool, int, float])
@pytest.mark.parametrize("axis", [0, 1, -1, -2])
@pytest.mark.parametrize("shape", [(0, 3), (3, 0), (4, 3)])
def test_native_concatenate_casts_and_offsets(dtype, source_dtype, axis, shape):
    values = np.linspace(-2.8, 3.9, np.prod(shape)).reshape(shape).astype(source_dtype)
    a = nv.array(values.tolist(), dtype=source_dtype).reshape(shape)
    b = a[::-1, ::-1]
    expected = np.concatenate(
        (values, values[::-1, ::-1]), axis=axis, dtype=dtype, casting="unsafe"
    )
    actual = nv.concatenate((a, b), axis=axis, dtype=dtype, casting="unsafe")
    np.testing.assert_array_equal(np.asarray(actual), expected)
    backing = nv.zeros(expected.size + 2, dtype=dtype)
    out = backing[1:-1].reshape(expected.shape)
    assert nv.concatenate((a, b), axis=axis, out=out, casting="unsafe") is out
    np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize(
    "values",
    [
        [],
        [0],
        [1, -1, 99, -100],
        [-(2**63), 2**63 - 1],
        list(range(-100, 100)),
        [10**n for n in range(19)],
    ],
)
@pytest.mark.parametrize("step", [1, -1, 2, -2])
def test_native_integer_repr_is_exact(values, step):
    a = nv.array(values, dtype=int)[::step]
    assert repr(a) == f"nvarray({values[::step]!r}, dtype=int)"


@pytest.mark.parametrize("format_code", ["q", "l", "n", "i", "B", "?", "d"])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("dtype", [bool, int, float])
def test_memoryview_row_index_formats(format_code, reverse, dtype):
    import array as python_array

    if format_code == "?":
        indices = memoryview(bytes([1, 0, 1, 0])).cast("?")
        expected_indices = np.array([True, False, True, False])
    elif format_code == "n":
        indices = memoryview(python_array.array("q", [3, 0, -1])).cast("B").cast("n")
        expected_indices = np.array([3, 0, -1])
    elif format_code == "d":
        indices = memoryview(python_array.array("d", [1.0, 0.0]))
        a = nv.arange(12).reshape(4, 3)
        with pytest.raises((IndexError, TypeError)):
            a[nv.asarray(indices)]
        return
    else:
        values = [3, 0, 1] if format_code == "B" else [3, 0, -1]
        indices = memoryview(python_array.array(format_code, values))
        expected_indices = np.array(values)
    if reverse:
        indices = indices[::-1]
        expected_indices = expected_indices[::-1]
    raw = np.arange(12).reshape(4, 3).astype(dtype)
    a = nv.array(raw.tolist(), dtype=dtype)
    np.testing.assert_array_equal(
        np.asarray(a[nv.asarray(indices)]), raw[expected_indices]
    )
    np.testing.assert_array_equal(
        np.asarray(a[::-1, ::-1][nv.asarray(indices)]),
        raw[::-1, ::-1][expected_indices],
    )


def test_memoryview_row_index_unaligned_empty_and_invalid():
    import array as python_array

    payload = bytearray(b"x" + python_array.array("q", [2, 0]).tobytes())
    indices = nv.asarray(memoryview(payload)[1:].cast("q"))
    a = nv.arange(12).reshape(4, 3)
    assert a[indices].tolist() == [[6, 7, 8], [0, 1, 2]]
    assert a[indices[:0]].shape == (0, 3)
    assert nv.zeros((4, 0))[indices].shape == (2, 0)
    with pytest.raises(IndexError):
        a[nv.asarray(python_array.array("q", [4]))]


@pytest.mark.parametrize(
    "name", ["isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf"]
)
@pytest.mark.parametrize("length", [0, 1, 7, 8, 9, 15, 16, 31, 32, 33, 129, 257])
def test_predicate_vector_bits_and_tail(name, length):
    bits = np.resize(
        np.array(
            [
                0,
                2**63,
                1,
                2**63 + 1,
                0x7FF0000000000000,
                0xFFF0000000000000,
                0x7FF8000000000000,
                0x7FF8000000000000,
                0xFFF8000000000000,
                0x3FF0000000000000,
            ],
            dtype=np.uint64,
        ),
        length,
    )
    values = bits.view(np.float64)
    a = nv.frombuffer(values.tobytes(), dtype=float)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values)
        actual = getattr(nv, name)(a)
        np.testing.assert_array_equal(np.asarray(actual), expected)
        reversed_result = getattr(nv, name)(a[::-1])
        np.testing.assert_array_equal(np.asarray(reversed_result), expected[::-1])
        storage = nv.zeros(length + 2, dtype=bool)
        out = storage[1:-1]
        assert getattr(nv, name)(a, out=out) is out
        np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize("scalar", [0.5, -1e15, 1e15, float("nan"), float("inf")])
@pytest.mark.parametrize("reverse", [False, True])
def test_unsafe_add_fused_range_and_fallback(scalar, reverse):
    values = np.array([-2.8, 1.9, 1e15, -1e15, 1e15 + 1, 2.0**63, np.inf, np.nan])
    for subset in (values[:4], values):
        a = nv.array(subset.tolist())
        args = (scalar, a) if reverse else (a, scalar)
        out = nv.zeros(len(subset), dtype=int)
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", RuntimeWarning)
            expected = nv.add(*args).astype(int)
            assert nv.add(*args, out=out, casting="unsafe") is out
        np.testing.assert_array_equal(np.asarray(out), np.asarray(expected))


@pytest.mark.parametrize(
    "shape", [(3,), (0, 3), (3, 0), (2, 3), (2, 0, 3), (2, 3, 4), (2, 1, 3, 4)]
)
def test_cached_native_size_views_and_reshape(shape):
    a = nv.zeros(shape, dtype=int)
    expected = np.zeros(shape, dtype=np.int64)
    views = [(a, expected), (a[::-1], expected[::-1]), (a.T, expected.T)]
    for actual, reference in views:
        assert actual.size == reference.size
        assert len(actual.tobytes()) == reference.nbytes
        assert nv.positive(actual).size == reference.size
        assert actual.flatten().size == reference.size
        if reference.size:
            assert actual.reshape((reference.size,), copy=True).size == reference.size


@pytest.mark.parametrize(
    "name", ["add", "subtract", "multiply", "divide", "power", "equal", "less"]
)
@pytest.mark.parametrize("prefix", [0, 2])
def test_scalar_output_expanded_prefix_and_empty_destination(name, prefix):
    values = np.arange(6, dtype=float).reshape(2, 3) / 7 + 0.2
    a = nv.array(values.tolist())
    kind = bool if name in ("equal", "less") else float
    backing = nv.full((2, 3), True if kind is bool else -19.0, dtype=kind)
    if prefix == 0:
        out = backing[:0].reshape((0, 2, 3))
    else:
        out = nv.zeros((prefix, 2, 3), dtype=kind)
    expected = np.empty((prefix, 2, 3), dtype=kind)
    getattr(np, name)(values, 0.3, out=expected)
    assert getattr(nv, name)(a, 0.3, out=out) is out
    np.testing.assert_allclose(np.asarray(out), expected, rtol=1e-13, atol=1e-15)
    if prefix == 0:
        assert backing.tolist() == [[True if kind is bool else -19.0] * 3] * 2


@pytest.mark.parametrize("condition", [1.0, 1e3, 1e6, 1e12])
@pytest.mark.parametrize("order", [2, -2, "nuc"])
def test_guarded_jacobi_random_spectra(condition, order):
    rng = np.random.default_rng(741)
    for size in (2, 3, 8, 16):
        left, _ = np.linalg.qr(rng.normal(size=(size, size)))
        right, _ = np.linalg.qr(rng.normal(size=(size, size)))
        singular = np.geomspace(1.0, 1.0 / condition, size)
        matrix = (left * singular) @ right.T
        actual = nv.linalg.norm(nv.array(matrix.tolist()), ord=order)
        expected = np.linalg.norm(matrix, ord=order)
        np.testing.assert_allclose(
            actual,
            expected,
            rtol=3e-5 if condition == 1e12 and order == -2 else 1e-9,
            atol=1e-14,
        )


@pytest.mark.parametrize("indexing", ["xy", "ij"])
@pytest.mark.parametrize("copy", [False, True])
@pytest.mark.parametrize("strided", [False, True])
def test_sparse_meshgrid_storage_and_strides(indexing, copy, strided):
    raw = [np.arange(8, dtype=float), np.arange(6, dtype=int), np.array([False, True])]
    arrays = [
        nv.array(
            a.tolist(),
            dtype=(
                bool if a.dtype.kind == "b" else int if a.dtype.kind == "i" else float
            ),
        )
        for a in raw
    ]
    if strided:
        raw = [a[::-2] for a in raw]
        arrays = [a[::-2] for a in arrays]
    expected = np.meshgrid(*raw, sparse=True, copy=copy, indexing=indexing)
    actual = nv.meshgrid(*arrays, sparse=True, copy=copy, indexing=indexing)
    for a, reference in zip(actual, expected):
        np.testing.assert_array_equal(np.asarray(a), reference)
        if copy or not strided:
            assert a.strides == reference.strides


@pytest.mark.parametrize("indexing", ["xy", "ij"])
@pytest.mark.parametrize("width", [0, 2])
def test_sparse_meshgrid_two_contiguous_views(indexing, width):
    backing = nv.arange(8, dtype=float)
    first = backing[2:5]
    exported = np.arange(width, dtype=np.int64)
    exported.flags.writeable = False
    second = nv.asarray(exported, copy=False)
    a, b = nv.meshgrid(first, second, indexing=indexing, sparse=True, copy=False)

    expected = np.meshgrid(
        np.arange(2.0, 5.0), exported, indexing=indexing, sparse=True
    )
    np.testing.assert_array_equal(np.asarray(a), expected[0])
    np.testing.assert_array_equal(np.asarray(b), expected[1])
    assert a.strides == ((24, 8) if indexing == "xy" else (8, 8))
    assert b.strides == ((8, 8) if indexing == "xy" else (width * 8, 8))
    a[0, 0] = -1
    assert backing[:4].tolist() == [0, 1, -1, 3]
    if width:
        assert not np.asarray(b).flags.writeable


@pytest.mark.parametrize("strided", [False, True])
@pytest.mark.parametrize("name", ["divide", "true_divide"])
def test_integer_true_divide_output_boundaries(name, strided):
    values = np.array([[-(2**63), 0, 1], [2**63 - 1, -1, 0]], dtype=np.int64)
    divisors = np.array([[-1, 0, 0]], dtype=np.int64)
    a, b = nv.array(values.tolist()), nv.array(divisors.tolist())
    backing = nv.zeros((2, 6))
    out = backing[:, ::2] if strided else nv.zeros((2, 3))
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values, divisors)
        assert getattr(nv, name)(a, b, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize(
    "shape",
    [
        (2**63 - 1, 2**63 - 1, 0),
        (0, 2**63 - 1, 2**63 - 1),
        (2**63 - 1, 2**63 - 1, 0, 0),
        (0, 0, 2**63 - 1, 2**63 - 1),
    ],
)
def test_new_array_metadata_overflow_with_zero_dimensions(shape):
    with pytest.raises(OverflowError):
        nv.zeros(shape)


@pytest.mark.parametrize(
    "shape", [(2**63 - 1, 0, 2**63 - 1), (2**63 - 1, 0, 0, 2**63 - 1)]
)
def test_new_array_metadata_large_empty_shape(shape):
    a = nv.zeros(shape)
    assert a.shape == shape
    assert a.size == 0


def test_native_single_axis_index_objects_and_invalid_axes():
    class Axis:
        def __index__(self):
            return -1

    a = nv.arange(12).reshape(4, 3)
    assert nv.diff(a, axis=Axis()).tolist() == [[1, 1]] * 4
    assert nv.take(a, [2, 0], axis=Axis()).tolist() == [[2, 0], [5, 3], [8, 6], [11, 9]]
    np.testing.assert_array_equal(
        np.asarray(nv.vecdot(a, a, axis=Axis())),
        np.vecdot(np.arange(12).reshape(4, 3), np.arange(12).reshape(4, 3)),
    )
    for axis in (2**100, -(2**100)):
        with pytest.raises(ValueError):
            nv.diff(a, axis=axis)
    with pytest.raises(TypeError):
        nv.diff(a, axis=1.0)


def test_native_repr_formats_strided_float_values():
    a = nv.array([[1.0, -0.0], [2.5, 3.0]])[:, ::-1]
    assert repr(a) == "nvarray([[-0.0, 1.0], [3.0, 2.5]], dtype=float)"


@pytest.mark.parametrize("name", ["argmin", "argmax"])
@pytest.mark.parametrize("rows", [0, 1, 2, 3, 31, 32, 33])
@pytest.mark.parametrize("special", [False, True])
def test_three_component_arg_extrema_vector_and_nan_tail(name, rows, special):
    values = np.resize(np.array([-0.5, 0.0, 0.5, -0.0, 0.0, -0.0]), rows * 3).reshape(
        rows, 3
    )
    if special and rows:
        values[-1, 1] = np.nan
    a = nv.array(values.tolist()).reshape(values.shape)
    storage = nv.zeros(rows + 2, dtype=int)
    out = storage[1:-1]
    expected = getattr(np, name)(values, axis=1)
    assert getattr(nv, name)(a, axis=1, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize("name,other", [("argmin", 3.0), ("argmax", -3.0)])
def test_contiguous_arg_extrema_keep_first_zero_and_nan(name, other):
    values = np.full(193, other)
    values[31] = -0.0
    values[64] = +0.0
    values[-1] = -0.0
    operation = getattr(nv, name)
    assert operation(nv.asarray(values)) == 31

    values[63] = np.nan
    values[128] = np.nan
    assert operation(nv.asarray(values)) == 63


def test_interp_identity_values_preserve_flags_after_query_jump():
    import ctypes
    import gc
    import platform

    if platform.system() != "Linux" or platform.machine() != "aarch64":
        pytest.skip("uses the Linux ARM64 floating-point exception mask")
    env = ctypes.CDLL(None)
    previous_flags = ctypes.c_uint()
    assert env.fegetexceptflag(ctypes.byref(previous_flags), 31) == 0
    samples = nv.asarray(np.arange(128, dtype=float))
    separate_values = samples.copy()
    query = nv.asarray(np.arange(128, dtype=float) + 0.25)
    was_enabled = gc.isenabled()
    gc.disable()
    try:
        for position in (None, 64):
            if position is not None:
                query[position] = 0.0
            results = []
            for values in (samples, separate_values):
                assert env.feclearexcept(31) == 0
                result = nv.interp(query, samples, values)
                flags = env.fetestexcept(31)
                results.append((result.tobytes(), flags))
            assert results[0] == results[1]
    finally:
        assert env.fesetexceptflag(ctypes.byref(previous_flags), 31) == 0
        if was_enabled:
            gc.enable()


@pytest.mark.parametrize("name", ["floor_divide", "remainder", "power"])
@pytest.mark.parametrize("reverse", [False, True])
def test_repeated_integer_output_retains_specialized_kernels(name, reverse):
    values = np.resize(
        np.array([-(2**63), 2**63 - 1, -7, 0, 3, 17], dtype=np.int64), 64 * 3
    ).reshape(64, 3)
    right = np.array([[1, 2, 4]], dtype=np.int64)
    a, b = nv.array(values.tolist()), nv.array(right.tolist())
    if reverse:
        a, b, values, right = (
            a[::-1, ::-1],
            b[:, ::-1],
            values[::-1, ::-1],
            right[:, ::-1],
        )
    storage = nv.zeros((64, 6), dtype=int)
    out = storage[:, ::2]
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values, right)
        assert getattr(nv, name)(a, b, out=out) is out
        np.testing.assert_array_equal(getattr(nv, name)(a, b), expected)
    np.testing.assert_array_equal(np.asarray(out), expected)


@pytest.mark.parametrize("defect", [None, 513, 1007])
def test_periodic_integer_floor_divide_checks_entire_input(defect):
    numerators = np.resize(np.array([-9, -1, 0, 1, 13], dtype=np.int64), 1024)
    divisors = np.resize(np.array([3, 1, -2], dtype=np.int64), 1024)
    if defect is not None:
        divisors[defect] = 0
    with np.errstate(divide="ignore"):
        expected = np.floor_divide(numerators, divisors)
    left, right = nv.asarray(numerators), nv.asarray(divisors)
    with warnings.catch_warnings(record=True) as seen:
        warnings.simplefilter("always")
        assert nv.floor_divide(left, right, out=left) is left
    assert len(seen) == (0 if defect is None else 1)
    if seen:
        assert "divide by zero" in str(seen[0].message)
    np.testing.assert_array_equal(left, expected)


@pytest.mark.parametrize("length", [0, 15, 16, 63, 64, 65, 127, 128, 129])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("special", [None, float("nan"), float("inf"), 0.0])
def test_scalar_atan2_vector_blocks_and_fallback(length, reverse, special):
    values = np.linspace(0.2, 0.8, length)
    if special is not None and length:
        values[-1] = special
    a = nv.array(values.tolist())
    storage = nv.zeros(length + 2)
    out = storage[1:-1]
    args = (0.3, a) if reverse else (a, 0.3)
    expected = np.arctan2(0.3, values) if reverse else np.arctan2(values, 0.3)
    assert nv.arctan2(*args, out=out) is out
    np.testing.assert_allclose(np.asarray(out), expected, rtol=2e-14, atol=1e-15)


@pytest.mark.parametrize("length", [0, 1, 15, 16, 17, 31, 32, 129])
@pytest.mark.parametrize("scalar_side", [None, "left", "right"])
@pytest.mark.parametrize("special", [None, -1.0, 0.0, np.inf, np.nan, 1e-100])
def test_float_power_boundaries(length, scalar_side, special):
    values = np.linspace(0.1, 0.9, length)
    exponents = np.linspace(0.15, 1.4, length)
    if special is not None and length:
        values[-1] = special
    a, b = nv.array(values.tolist()), nv.array(exponents.tolist())
    args = (
        (0.3, b)
        if scalar_side == "left"
        else (a, 0.3) if scalar_side == "right" else (a, b)
    )
    np_args = (
        (0.3, exponents)
        if scalar_side == "left"
        else (values, 0.3) if scalar_side == "right" else (values, exponents)
    )
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = np.power(*np_args)
        actual = nv.power(*args)
        np.testing.assert_allclose(
            np.asarray(actual), expected, rtol=2e-14, atol=0, equal_nan=True
        )
        out = nv.zeros(length)
        assert nv.power(*args, out=out) is out
        np.testing.assert_allclose(
            np.asarray(out), expected, rtol=2e-14, atol=0, equal_nan=True
        )


@pytest.mark.parametrize(
    ("name", "values", "other", "exact"),
    [
        ("log", [1.0], None, True),
        ("log", [0.5, 2.0, 4.0, 16.0], None, False),
        ("log", [0.5, 1.0, 0.0, -1.0], None, True),
        ("log10", [1.0], None, True),
        ("log10", [0.5, 2.0, 4.0, 16.0], None, False),
        ("log10", [0.001, 0.01, 0.1, 1.0, 10.0, 100.0, 1000.0], None, False),
        ("log10", [0.5, 1.0, 0.0, -1.0], None, True),
        ("log2", [0.125, 0.5, 1.0, 2.0, 16.0], None, True),
        ("log2", [0.3, 0.99, 1.01, 2.3], None, False),
        ("log2", [0.8, 0.0, -1.0, np.inf], None, True),
        ("log1p", [-0.0, 0.0, 2.0**-40, -(2.0**-40)], None, True),
        ("log1p", [-0.875, -0.5, 0.25, 32.0], None, False),
        ("log1p", [-1.5, -1.0, 0.0, np.nan], None, True),
        ("exp", [0.0, -0.0], None, True),
        ("exp", [-0.75, 0.0, 0.25, 32.0], None, False),
        ("exp", [-32.0, 0.0, 40.0, np.inf], None, True),
        ("expm1", [-0.0, 0.0, 2.0**-40, -(2.0**-40)], None, True),
        ("expm1", [-32.0, -0.75, 0.5, 32.0], None, False),
        ("expm1", [np.inf, -np.inf, 1000.0, np.nan], None, True),
        ("arcsinh", [-0.0, 0.0, 2.0**-40, -(2.0**-40)], None, True),
        ("arcsinh", [-32.0, -1.0, -0.9, 0.5, 1.0, 32.0], None, False),
        ("arcsinh", [-np.inf, -0.5, 64.0, np.nan], None, True),
        ("sinh", [0.0, -0.0, 2.0**-30, 2.0**-26], None, True),
        ("sinh", [-32.0, -0.75, -0.0, 0.25, 32.0], None, False),
        ("sinh", [-0.5, np.inf, -1000.0, np.nan], None, True),
        ("power", [0.25, 0.8, 1.0, 2.0], 0.3, False),
        ("power", [0.25, 0.8, 1.0, 2.0], [0.3, -0.8, 0.5, -2.0], False),
        ("power", [0.25, 0.8, 1.0, 2.0], -2.0, True),
        ("power", [0.25, 0.8, 0.0, -2.0], 0.3, True),
        ("arctan2", [0.25, -0.8, 1.0, -2.0], [1.0, 0.3, -2.0, -0.5], False),
        ("arctan2", [0.25, -0.8, 1.0, -2.0], -0.3, False),
        ("arctan2", [0.5, -0.5, 1.0, -1.0], [0.5, -0.5, -1.0, 1.0], False),
        ("arctan2", [-0.0, 0.5, np.inf, np.nan], [-1.0, -0.0, -np.inf, 0.5], True),
    ],
)
def test_arm64_vector_libm_values_and_status(name, values, other, exact):
    import ctypes
    import gc
    import platform

    machine, system = platform.machine().lower(), platform.system()
    if machine == "arm64" and system == "Windows":
        env = ctypes.CDLL("ucrtbase.dll")
        get_errno = env._errno
        modes = (0, 256, 512, 768)
    elif machine == "arm64" and system == "Darwin":
        env = ctypes.CDLL(None)
        get_errno = env.__error
        modes = (0, 0x400000, 0x800000, 0xC00000)
    elif machine == "aarch64" and system == "Linux" and name == "power":
        env = ctypes.CDLL(None)
        get_errno = env.__errno_location
        modes = (0, 0x400000, 0x800000, 0xC00000)
    else:
        pytest.skip(
            "uses the floating-point environment of an ARM64 vector math backend"
        )
    get_errno.restype = ctypes.POINTER(ctypes.c_int)
    errno = get_errno()
    original_errno = errno[0]
    original_round = env.fegetround()
    original_flags = ctypes.c_ulong()
    assert env.fegetexceptflag(ctypes.byref(original_flags), 31) == 0

    values = np.resize(np.asarray(values, dtype=np.float64), 65)
    source = nv.frombuffer(values.tobytes())
    scalar = nv.frombuffer(np.repeat(values, 2).tobytes())[::2]
    sources = (
        (source, nv.frombuffer(values[::-1].tobytes())[::-1])
        if other is None
        else (source,)
    )
    operation = getattr(nv, name)
    if isinstance(other, list):
        other = nv.frombuffer(
            np.resize(np.asarray(other, dtype=np.float64), values.size).tobytes()
        )
    options = () if other is None else (other,)
    preset = ctypes.c_ulong(4)
    output = nv.zeros(values.size) if name == "arctan2" else None
    operand_orders = (
        (False, True) if name == "arctan2" and isinstance(other, float) else (False,)
    )

    def run(arg, reverse):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert env.feclearexcept(31) == 0
            assert env.fesetexceptflag(ctypes.byref(preset), 31) == 0
            errno[0] = 33
            args = (other, arg) if reverse else (arg, *options)
            result = operation(*args, out=output)
            state = env.fetestexcept(31), errno[0]
        return result.tobytes(), state, [(w.category, str(w.message)) for w in caught]

    # Collecting Python objects can change the floating-point status.
    gc_enabled = gc.isenabled()
    gc.disable()
    try:
        for mode in modes:
            assert env.fesetround(mode) == 0
            for reverse in operand_orders:
                reference = run(scalar, reverse)
                for source in sources:
                    actual = run(source, reverse)
                    assert actual[1:] == reference[1:]
                    if exact or mode:
                        assert actual[0] == reference[0]
                    else:
                        np.testing.assert_array_max_ulp(
                            np.frombuffer(actual[0]),
                            np.frombuffer(reference[0]),
                            maxulp=4,
                        )
    finally:
        if gc_enabled:
            gc.enable()
        assert env.fesetround(original_round) == 0
        assert env.fesetexceptflag(ctypes.byref(original_flags), 31) == 0
        errno[0] = original_errno


@pytest.mark.parametrize("step", [-1, 2, -2])
def test_float_power_strided_rows(step):
    raw = np.linspace(0.1, 0.9, 160).reshape(2, 80)
    a = nv.array(raw.tolist())[:, ::step]
    expected = np.power(raw[:, ::step], 0.3)
    np.testing.assert_allclose(
        np.asarray(nv.power(a, 0.3)), expected, rtol=2e-14, atol=0
    )


@pytest.mark.parametrize("name", ["add", "subtract", "multiply"])
@pytest.mark.parametrize("length", [0, 1, 3, 8, 33, 1024])
def test_contiguous_integer_arithmetic_modular_overflow(name, length):
    left = np.resize(
        np.array([-(2**63), 2**63 - 1, -1, 0, 1, 2**32 + 1], dtype=np.int64), length
    )
    right = np.resize(
        np.array([-1, 2, -(2**63), 2**63 - 1, 7, 2**32 - 1], dtype=np.int64), length
    )
    a, b = nv.array(left.tolist(), dtype=int), nv.array(right.tolist(), dtype=int)
    expected = getattr(np, name)(left, right)
    np.testing.assert_array_equal(np.asarray(getattr(nv, name)(a, b)), expected)


@pytest.mark.parametrize("name", ["array", "asarray", "ascontiguousarray"])
def test_native_conversion_signature_and_doc_metadata(name):
    import inspect

    operation = getattr(nv, name)
    signature = inspect.signature(operation)
    assert tuple(signature.parameters)[:2] == ("value", "dtype")
    assert signature.parameters["dtype"].default is None
    assert 0 < len(inspect.getdoc(operation).splitlines()[0]) <= 50
    assert not inspect.getdoc(operation).startswith(name + "(")


@pytest.mark.parametrize(
    "name",
    [
        "reshape",
        "astype",
        "ravel",
        "flatten",
        "copy",
        "tolist",
        "tolistoftuples",
        "totuples",
        "transpose",
        "tobytes",
        "__reversed__",
    ],
)
def test_native_method_signature_and_doc_metadata(name):
    import inspect

    a = nv.arange(3)
    unbound = inspect.signature(getattr(nv.nvarray, name))
    bound = inspect.signature(getattr(a, name))
    assert "self" in unbound.parameters
    assert unbound.parameters["self"].kind is inspect.Parameter.POSITIONAL_ONLY
    assert "self" not in bound.parameters
    assert 0 < len(inspect.getdoc(getattr(a, name)).splitlines()[0]) <= 50


def test_native_conversions_do_not_bind_python_class_instances():
    class Holder:
        convert = nv.asarray

    a = nv.arange(3)
    assert Holder().convert(a) is a


@pytest.mark.parametrize("coupling", [0.0, 1e-100, 1e-12, 1e-8, 0.01, 0.5, 1.0])
@pytest.mark.parametrize("order", [2, -2, "nuc"])
def test_jacobi_bounded_rotation_normalizer(coupling, order):
    values = np.array(
        [[1.0, coupling, 0.0], [0.0, 1.0 + coupling, coupling], [0.0, 0.0, 2.0]]
    )
    expected = np.linalg.norm(values, ord=order)
    actual = nv.linalg.norm(nv.array(values.tolist()), ord=order)
    np.testing.assert_allclose(actual, expected, rtol=1e-13, atol=1e-14)


@pytest.mark.parametrize("name", ["add", "subtract", "multiply"])
@pytest.mark.parametrize("layout", ["transpose", "reversed", "column_stride", "empty"])
def test_shape_matched_strided_float_arithmetic(name, layout):
    values = np.arange(48 * 64, dtype=float).reshape(48, 64) / 51
    a = nv.array(values.tolist())
    if layout == "transpose":
        a, values = a.T[::2], values.T[::2]
    elif layout == "reversed":
        a, values = a[::-1, ::-1], values[::-1, ::-1]
    elif layout == "column_stride":
        a, values = a[:, ::3], values[:, ::3]
    else:
        a, values = a[:0, ::2], values[:0, ::2]
    expected = getattr(np, name)(values, values[::-1])
    result = getattr(nv, name)(a, a[::-1])
    np.testing.assert_allclose(np.asarray(result), expected, rtol=1e-14, atol=0)


@pytest.mark.parametrize("shape", [(0,), (3,), (7,), (3, 2), (2, 2, 3)])
@pytest.mark.parametrize("reverse", [False, True])
def test_native_iterator_factory_exhaustion_and_lifetime(shape, reverse):
    import operator

    values = np.arange(np.prod(shape)).reshape(shape)
    a = nv.array(values.tolist(), dtype=int).reshape(shape)
    iterator = reversed(a) if reverse else iter(a)
    assert operator.length_hint(iterator) == shape[0]
    expected = list(reversed(values)) if reverse else list(values)
    del a
    actual = list(iterator)
    assert operator.length_hint(iterator) == 0
    for result, reference in zip(actual, expected):
        np.testing.assert_array_equal(np.asarray(result), reference)
    assert list(iterator) == []
    with pytest.raises(StopIteration):
        next(iterator)


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("axis", [None, 0, 1, -1])
@pytest.mark.parametrize("keepdims", [False, True])
def test_direct_product_method_defaults_and_options(dtype, axis, keepdims):
    values = np.array([[1, 2, 0], [-1, 1, 2]], dtype=dtype)
    a = nv.array(values.tolist(), dtype=dtype)
    expected = np.prod(values, axis=axis, keepdims=keepdims)
    actual = a.prod(axis=axis, keepdims=keepdims)
    np.testing.assert_array_equal(np.asarray(actual), expected)
    explicit = a.prod(axis=axis, keepdims=keepdims, dtype=float)
    np.testing.assert_array_equal(
        np.asarray(explicit), np.prod(values, axis=axis, keepdims=keepdims, dtype=float)
    )


@pytest.mark.parametrize("name", ["left_shift", "right_shift"])
@pytest.mark.parametrize("count", [-(2**63), -1, 0, 1, 62, 63, 64, 2**63 - 1])
@pytest.mark.parametrize("length", [15, 16, 17, 31, 32, 129])
def test_forward_scalar_vector_shift_limits_and_tail(name, count, length):
    values = np.resize(
        np.array([-(2**63), 2**63 - 1, -7, 0, 1, 17], dtype=np.int64), length
    )
    a = nv.array(values.tolist())
    backing = nv.zeros(length + 2, dtype=int)
    out = backing[1:-1]
    assert getattr(nv, name)(a, count, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), getattr(np, name)(values, count))
    assert getattr(nv, name)(a, count, out=a) is a
    np.testing.assert_array_equal(np.asarray(a), getattr(np, name)(values, count))


@pytest.mark.parametrize("name", ["left_shift", "right_shift"])
def test_variable_shift_limits_and_reflected_reversed_tail(name):
    counts = np.resize(np.array([-1, 0, 1, 63, 64, 2**63 - 1], dtype=np.int64), 35)
    values = np.resize(np.array([17, -17, -(2**63), 2**63 - 1], dtype=np.int64), 35)
    values_array, counts_array = nv.array(values), nv.array(counts)
    operation, reference = getattr(nv, name), getattr(np, name)
    assert operation(values_array, counts_array, out=values_array) is values_array
    np.testing.assert_array_equal(values_array, reference(values, counts))
    np.testing.assert_array_equal(
        operation(-17, counts_array[::-1]), reference(-17, counts[::-1])
    )


@pytest.mark.parametrize("name", ["sin", "cos"])
@pytest.mark.parametrize("special", [None, -0.0, np.inf, np.nan])
def test_expanded_vector_trig_range_and_fallback(name, special):
    values = np.linspace(-2.0, 2.0, 1025)
    if special is not None:
        values[-1] = special
    a = nv.array(values.tolist())
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, name)(values)
        actual = getattr(nv, name)(a)
        np.testing.assert_allclose(np.asarray(actual), expected, rtol=2e-14, atol=2e-16)
        out = nv.zeros(len(values))
        assert getattr(nv, name)(a, out=out) is out
        np.testing.assert_allclose(np.asarray(out), expected, rtol=2e-14, atol=2e-16)


def test_cos_near_half_pi_with_signed_zeros_and_reversed_input():
    half_pi = np.pi / 2
    values = np.resize(
        np.array(
            [-0.0, 0.0, half_pi, np.nextafter(half_pi, 0), np.nextafter(half_pi, 2)]
        ),
        131,
    )
    source = nv.array(values[::-1].copy())[::-1]
    scalar = nv.array(np.repeat(values, 2))[::2]
    actual = np.asarray(nv.cos(source))
    reference = np.asarray(nv.cos(scalar))
    np.testing.assert_array_max_ulp(actual, reference, maxulp=4)
    np.testing.assert_array_equal(actual[values == 0], 1.0)


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("shape", [(8, 12), (1, 12), (12, 1), (2, 3, 4)])
@pytest.mark.parametrize("scalar", [False, True])
def test_reversed_contiguous_mask_assignment(dtype, shape, scalar):
    base = np.arange(np.prod(shape)).reshape(shape)
    values = (base % 3 != 0).astype(dtype) if dtype is bool else base.astype(dtype)
    a = nv.array(values.tolist(), dtype=dtype)
    reverse = (slice(None, None, -1),) * len(shape)
    actual = a[reverse]
    expected = values[reverse]
    mask = base % 3 == 0
    fill = dtype(1) if scalar else np.arange(np.count_nonzero(mask)).astype(dtype)
    actual[nv.array(mask.tolist())] = (
        fill if scalar else nv.array(fill.tolist(), dtype=dtype)
    )
    expected[mask] = fill
    np.testing.assert_array_equal(np.asarray(a), values)


@pytest.mark.parametrize("rows", [48, 71])
def test_boolean_gather_buffer_mask_preserves_selected_bytes(rows):
    shape = (rows, 65)
    bits = np.resize(
        np.array(
            [0, 0x8000000000000000, 1, 0x7FF8000000000000, 0x7FF8000000000000],
            dtype=np.uint64,
        ),
        shape,
    )
    source = nv.frombuffer(bits.tobytes()).reshape(shape)
    mask_bytes = np.resize(np.array([0, 2, 128, 0, 255, 0, 1], dtype=np.uint8), shape)
    mask = nv.frombuffer(mask_bytes.tobytes(), dtype=bool).reshape(shape)
    selected = source[::-1, ::-1][mask]
    assert selected.tobytes() == bits[::-1, ::-1][mask_bytes != 0].tobytes()


@pytest.mark.parametrize("shape", [(0,), (3,), (2, 3), (2, 0, 3), (2, 2, 2, 3)])
@pytest.mark.parametrize("dtype", [bool, int, float])
def test_flatten_reuses_independent_copy_header(shape, dtype):
    values = np.arange(np.prod(shape)).reshape(shape).astype(dtype)
    a = nv.array(values.tolist(), dtype=dtype).reshape(shape)
    key = (slice(None, None, -1),) * len(shape)
    actual = a[key].flatten()
    np.testing.assert_array_equal(np.asarray(actual), values[key].flatten())
    assert actual.shape == (values.size,)
    if values.size:
        original = a.copy()
        actual[0] = dtype(0)
        np.testing.assert_array_equal(np.asarray(a), np.asarray(original))


@pytest.mark.parametrize("name", ["array", "asarray"])
@pytest.mark.parametrize("flag", [0, 1, "no", [], object()])
def test_copy_conversion_fastpath_rejects_non_boolean_flags(name, flag):
    with pytest.raises(TypeError):
        getattr(nv, name)(nv.arange(3), copy=flag)


@pytest.mark.parametrize("shape", [(0,), (3,), (0, 3), (3, 0), (2, 3)])
def test_transpose_small_rank_validated_layout_views(shape):
    values = np.arange(np.prod(shape)).reshape(shape)
    a = nv.array(values.tolist(), dtype=int).reshape(shape)
    for axes in [
        tuple(range(len(shape))),
        tuple(reversed(range(len(shape)))),
        tuple(range(-len(shape), 0)),
    ]:
        result = nv.transpose(a, axes)
        expected = np.transpose(values, axes)
        np.testing.assert_array_equal(np.asarray(result), expected)
        assert result.shape == expected.shape
        if values.size:
            result[(0,) * len(shape)] = 71
            assert a[(0,) * len(shape)] == 71
            values[(0,) * len(shape)] = 71
    with pytest.raises(ValueError):
        nv.transpose(a, (0,) * (len(shape) + 1))


def test_explicit_transpose_axes_preserve_subclass_property_behavior():
    class Custom(nv.nvarray):
        @property
        def T(self):
            return "custom transpose"

    a = Custom(2, 3)
    assert nv.transpose(a) == "custom transpose"
    explicit = nv.transpose(a, (1, 0))
    assert explicit.shape == (3, 2)
    np.testing.assert_array_equal(np.asarray(explicit), np.zeros((3, 2)))


@pytest.mark.parametrize("length", [15, 16, 17, 31, 32, 129])
@pytest.mark.parametrize("name", ["negative", "absolute", "invert"])
def test_integer_unary_neon_extrema_offsets_and_tail(name, length):
    values = np.resize(
        np.array([-(2**63), 2**63 - 1, -1, 0, 1, 17], dtype=np.int64), length
    )
    backing = nv.zeros(length + 2, dtype=int)
    a = backing[1:-1]
    a[:] = nv.array(values.tolist())
    expected = getattr(np, name)(values)
    np.testing.assert_array_equal(np.asarray(getattr(nv, name)(a)), expected)
    assert getattr(nv, name)(a, out=a) is a
    np.testing.assert_array_equal(np.asarray(a), expected)
    assert backing[0] == backing[-1] == 0


@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("columns", [8, 9, 12, 63, 64, 65])
def test_integer_matrix_column_direction_modular_overflow(reverse, columns):
    rng = np.random.default_rng(981)
    left = rng.integers(-(2**63), 2**63 - 1, size=(3, 48), dtype=np.int64)
    right = rng.integers(-(2**63), 2**63 - 1, size=(48, columns), dtype=np.int64)
    a, b = nv.array(left.tolist()), nv.array(right.tolist())
    if reverse:
        right, b = right[::-1, ::-1], b[::-1, ::-1]
    np.testing.assert_array_equal(np.asarray(a @ b), left @ right)


@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("outside_bound", [False, True])
def test_integer_matrix_bounded_rows_and_interior_overflow(reverse, outside_bound):
    left = np.full((3, 128), 4095, dtype=np.int64)
    left[1] *= -1
    left[2, 1::2] *= -1
    right = np.full((128, 64), 4095, dtype=np.int64)
    right[:, ::2] *= -1
    if outside_bound:
        right[63, 32] = -(2**63)
    a, b = nv.array(left), nv.array(right)
    if reverse:
        right, b = right[::-1, ::-1], b[::-1, ::-1]
    np.testing.assert_array_equal(np.asarray(a @ b), left @ right)


@pytest.mark.parametrize("length", [15, 16, 17, 31, 32, 129])
@pytest.mark.parametrize("name", ["negative", "absolute", "fabs"])
def test_float_sign_unary_neon_preserves_nans_and_tails(name, length):
    bits = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                0x7FF8000000000000,
                0xFFF8000000000000,
                0x7FF0000000000000,
                0xFFF0000000000000,
                1,
                0x8000000000000001,
            ],
            dtype=np.uint64,
        ),
        length,
    )
    backing = nv.zeros(length + 2)
    view = np.asarray(backing)
    view[1:-1].view(np.uint64)[:] = bits
    a = backing[1:-1]
    expected = (
        bits ^ np.uint64(0x8000000000000000)
        if name == "negative"
        else bits & np.uint64(0x7FFFFFFFFFFFFFFF)
    )
    actual = getattr(nv, name)(a)
    np.testing.assert_array_equal(np.asarray(actual).view(np.uint64), expected)
    assert getattr(nv, name)(a, out=a) is a
    np.testing.assert_array_equal(np.asarray(a).view(np.uint64), expected)
    assert backing[0] == backing[-1] == 0.0


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("axis", [0, 1, -1, -2])
@pytest.mark.parametrize("reverse", [False, True])
def test_matching_concatenate_native_output_offset(dtype, axis, reverse):
    values = (np.arange(6 * 5).reshape(6, 5) % 7).astype(dtype)
    a = nv.array(values.tolist(), dtype=dtype)
    if reverse:
        values, a = values[::-1, ::-1], a[::-1, ::-1]
    expected = np.concatenate((values, values), axis=axis)
    backing = nv.zeros(expected.size + 2, dtype=dtype)
    out = backing[1:-1].reshape(expected.shape)
    assert nv.concatenate((a, a), axis=axis, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected)
    np.testing.assert_array_equal(
        np.asarray(nv.concatenate((a, a), axis=axis, dtype=dtype)), expected
    )
    assert backing[0] == backing[-1] == dtype(0)


def test_darwin_periodic_power_preserves_inexact_for_unit_exponents():
    import ctypes
    import platform

    if sys.platform != "darwin" or platform.machine() != "arm64":
        pytest.skip("uses the Apple Silicon floating-point environment")

    math = ctypes.CDLL(None)
    saved = (ctypes.c_uint64 * 8)()
    inexact = 0x10
    assert math.fegetenv(ctypes.byref(saved)) == 0
    values = np.resize(np.arange(1, 20, dtype=np.float64) / 20, 1024)
    source = nv.array(values)
    strided = nv.array(np.repeat(values, 2))[::2]
    exponents = nv.ones(values.shape)
    try:
        assert math.fesetround(0) == 0
        for preset in (False, True):
            observed = []
            for base in (strided, source):
                assert math.feclearexcept(inexact) == 0
                if preset:
                    assert math.feraiseexcept(inexact) == 0
                result = nv.power(base, exponents)
                observed.append((result.tobytes(), math.fetestexcept(inexact)))
            assert observed[0] == observed[1]
    finally:
        assert math.fesetenv(ctypes.byref(saved)) == 0


def test_darwin_absolute_norm_of_zeros_preserves_status_when_flushing_denormals():
    import ctypes
    import platform

    if sys.platform != "darwin" or platform.machine() != "arm64":
        pytest.skip("uses the Apple Silicon floating-point environment")

    math = ctypes.CDLL(None)
    env_type = ctypes.c_uint64 * 8
    saved = env_type()
    try:
        flush = env_type.in_dll(math, "_FE_DFL_DISABLE_DENORMS_ENV")
    except ValueError:
        pytest.skip("flush-denormals environment is unavailable")
    input_denormal = 0x80
    zeros = nv.zeros(65)
    assert math.fegetenv(ctypes.byref(saved)) == 0
    try:
        assert math.fesetenv(ctypes.byref(flush)) == 0
        assert math.feclearexcept(input_denormal) == 0
        result = nv.linalg.norm(zeros, ord=1, axis=0)
        assert math.fetestexcept(input_denormal) == 0
        assert result == 0.0
        assert not np.signbit(result)
    finally:
        assert math.fesetenv(ctypes.byref(saved)) == 0


@pytest.mark.parametrize("name,step", [("minimum", 1), ("maximum", -1)])
def test_paired_integer_extrema_preserve_shifted_external_output_aliases(name, step):
    data = step * np.arange(66, dtype=np.int64)
    expected = data[:-1].copy()
    source = nv.frombuffer(memoryview(data[:-1]), dtype=int)
    output = nv.frombuffer(memoryview(data[1:]), dtype=int)
    assert getattr(nv, name)(source, output, out=output) is output
    np.testing.assert_array_equal(np.asarray(output), expected)


@pytest.mark.parametrize("name", ["minimum", "maximum"])
def test_paired_integer_extrema_follow_opposite_compact_directions(name):
    data = np.arange(3 * 5 * 7, dtype=np.int64).reshape(3, 5, 7)
    values = nv.array(data)
    reverse = np.s_[::-1, ::-1, ::-1]
    reversed_values = values[reverse]
    expected = getattr(np, name)(data, data[reverse])
    output = nv.zeros(data.shape, dtype=int)[reverse]
    operation = getattr(nv, name)
    assert operation(values, reversed_values, out=output) is output
    np.testing.assert_array_equal(np.asarray(output), expected)
    assert operation(values, reversed_values, out=reversed_values) is reversed_values
    np.testing.assert_array_equal(np.asarray(reversed_values), expected)


@pytest.mark.parametrize("axis", [0, 1, 2])
@pytest.mark.parametrize("dtype", [np.int64, np.bool_])
def test_take_multidimensional_indices_on_each_strided_axis(axis, dtype):
    source = np.arange(180, dtype=np.int64).reshape(5, 6, 6)
    index = np.array([[1, 0, -1, 1], [0, 0, -2, 1]], dtype=dtype)
    selection = np.s_[::-1, ::2, ::-2]
    value = nv.asarray(source)[selection]
    indices = nv.asarray(index)[::-1, ::2]
    expected = np.take(source[selection], index[::-1, ::2].astype(np.int64), axis=axis)
    backing = nv.empty(expected.shape[:-1] + (2 * expected.shape[-1],), dtype=int)
    output = backing[..., ::2]
    assert nv.take(value, indices, axis=axis, out=output) is output
    np.testing.assert_array_equal(output, expected)


def test_take_single_source_vector_validates_before_writing_aliased_output():
    data = np.arange(96, dtype=np.int64).reshape(1, 96, 1)
    raw = np.repeat(np.arange(-96, 0, dtype=np.int64)[::-1].reshape(8, 12), 2, axis=1)
    source = nv.asarray(data)
    indices = nv.asarray(raw)[::-1, ::2]
    out = source.reshape(1, 8, 12, 1)
    expected = np.take(data, raw[::-1, ::2], axis=1)
    snapshot = source.tobytes()
    last = raw[0, -2]
    raw[0, -2] = np.iinfo(np.int64).min
    with pytest.raises(IndexError, match="index out of bounds"):
        nv.take(source, indices, axis=1, out=out)
    assert source.tobytes() == snapshot
    raw[0, -2] = last
    assert nv.take(source, indices, axis=1, out=out) is out
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("operation,fill", [("argmax", -1.0), ("argmin", 1.0)])
def test_arg_extreme_adjacent_rows_preserve_first_zero_and_nan(operation, fill):
    data = np.full((3, 65), fill)
    data[0, [6, 39]] = [-0.0, 0.0]
    data[1, [13, 47]] = [np.nan, np.nan]
    data[2, [4, 60]] = [-fill, -fill]
    source = nv.asarray(data)
    f = getattr(nv, operation)
    np.testing.assert_array_equal(f(source, axis=1), [6, 13, 4])
    np.testing.assert_array_equal(f(source[:, ::-1], axis=1), [25, 17, 4])


@pytest.mark.parametrize("operation,fill", [("argmax", -1.0), ("argmin", 1.0)])
def test_arg_extrema_wide_rows_preserve_first_tie_during_replay(operation, fill):
    values = np.full((2, 8, 65), fill)
    values[..., 6] = -0.0
    values[..., 39] = 0.0
    arg_extreme = getattr(nv, operation)
    source = nv.asarray(values)
    np.testing.assert_array_equal(arg_extreme(source, axis=-1), 6)

    values[0, 4, 13] = np.nan
    values[0, 4, 47] = np.nan
    expected = np.full((2, 8), 6)
    expected[0, 4] = 13
    np.testing.assert_array_equal(arg_extreme(source, axis=-1), expected)


@pytest.mark.filterwarnings("ignore:invalid value encountered:RuntimeWarning")
def test_stepped_integer_sqrt_writes_only_the_output_lanes():
    values = np.arange(1, 2 * 4 * 16 + 1, dtype=np.int64).reshape(2, 4, 16)
    values[0, 1, 10] = -1
    values[1, 2, 4] = (1 << 54) + 5
    source = nv.asarray(values)[::-1, :, ::2]
    storage = nv.full(values.shape, -3.0)
    output = storage[:, :, ::2]
    with np.errstate(invalid="ignore"):
        expected = np.sqrt(values[::-1, :, ::2].astype(np.float64))
    assert nv.sqrt(source, out=output) is output
    np.testing.assert_array_equal(output, expected)
    np.testing.assert_array_equal(storage[:, :, 1::2], -3.0)


@pytest.mark.parametrize("operation", ["sin", "sqrt"])
def test_transcendental_strided_output_with_borrowed_boolean_bytes(operation):
    raw = np.arange(120, dtype=np.uint8).reshape(2, 3, 4, 5)
    raw[..., ::3] = 0
    layout = np.s_[::-1, :, ::2, ::-2]
    source = nv.asarray(raw.view(np.bool_))[layout]
    target = nv.full(raw.shape, -1.0)
    output = target[layout]
    expected = getattr(np, operation)((raw[layout] != 0).astype(np.float64))
    assert getattr(nv, operation)(source, out=output) is output
    np.testing.assert_allclose(output, expected, rtol=1e-14)
    np.testing.assert_array_equal(np.asarray(target)[..., 1::2], -1.0)


@pytest.mark.parametrize("size", [113, 1023, 1024, 2057])
def test_boolean_counts_normalize_borrowed_bytes(size):
    raw = np.resize(np.array([0, 1, 45, 0, 255], dtype=np.uint8), size)
    source = nv.asarray(raw.view(np.bool_))
    for step in (1, -1, 2, -3):
        expected = np.count_nonzero(raw[::step])
        view = source[::step]
        assert nv.squared_length(view) == expected
        assert nv.count_nonzero(view) == expected
        assert nv.sum(view) == expected
    assert nv.squared_length(source[:0]) == 0


@pytest.mark.parametrize("axes", [(0, 2), (1, 3)])
@pytest.mark.parametrize(
    "operation,dtype",
    [
        ("sum", int),
        ("sum", bool),
        ("sum", float),
        ("mean", float),
    ],
)
def test_typed_reductions_on_strided_four_dimensional_views(axes, operation, dtype):
    values = (np.arange(420) % 19).reshape(3, 4, 5, 7).astype(dtype)
    selection = np.s_[::-1, ::2, :, ::-2]
    source = nv.asarray(values)[selection]
    f, g = getattr(nv, operation), getattr(np, operation)
    expected = g(values[selection], axis=axes, dtype=dtype)
    target = nv.empty((expected.shape[0], expected.shape[1] * 2), dtype=dtype)[:, ::2]
    assert f(source, axis=axes, dtype=dtype, out=target) is target
    np.testing.assert_array_equal(target, expected)


@pytest.mark.parametrize("operation", ["dot", "inner"])
def test_typed_batched_contractions_keep_int64_wraparound(operation):
    values = np.resize(np.array([2**63 - 1, 2, -3, 7], dtype=np.int64), (2, 4, 34))
    other = np.resize(np.array([3, -1, 17, -2], dtype=np.int64), (3, 3, 34))
    left = nv.asarray(values)[::-1, :, ::-2]
    right = nv.asarray(other)[::-1, :, ::2]
    expected_left, expected_right = values[::-1, :, ::-2], other[::-1, :, ::2]
    if operation == "dot":
        right = nv.transpose(right, (0, 2, 1))
        expected_right = expected_right.transpose(0, 2, 1)
    np.testing.assert_array_equal(
        getattr(nv, operation)(left, right),
        getattr(np, operation)(expected_left, expected_right),
    )


@pytest.mark.parametrize("shape", [(1, 1, 2), (8, 9, 17)])
def test_batched_inner_rounds_each_float_product_before_accumulating(shape):
    offset = 2.0**-27
    rows, columns, width = shape
    left = np.zeros((rows, width))
    right = np.zeros((columns, width))
    left[:, :2] = (-1.0, 1.0 + offset)
    right[:, :2] = (1.0, 1.0 - offset)
    np.testing.assert_array_equal(nv.inner(nv.asarray(left), nv.asarray(right)), 0.0)


@pytest.mark.parametrize("operation", ["dot", "inner"])
def test_tiled_float_contraction_writes_partial_tile_to_strided_output(operation):
    values = np.arange(3 * 4 * 36).reshape(3, 4, 36).astype(np.float64) % 19
    other = np.arange(3 * 5 * 36).reshape(3, 5, 36).astype(np.float64) % 17
    left, right = values[::-1, :, ::-2], other[:, ::-1, ::2]
    if operation == "dot":
        right = right.transpose(0, 2, 1)
    expected = getattr(np, operation)(left, right)
    a, b = nv.asarray(left), nv.asarray(right)
    if operation == "dot":
        backing = nv.full(expected.shape[:-1] + (expected.shape[-1] * 2,), -1.0)
        out = backing[..., ::2]
        assert nv.dot(a, b, out=out) is out
        np.testing.assert_array_equal(backing[..., 1::2], -1.0)
    else:
        out = nv.inner(a, b)
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("dtype", [np.int64, np.float64, np.bool_])
def test_broadcast_assignment_snapshots_a_borrowed_source(dtype):
    data = (np.arange(120).reshape(2, 3, 4, 5) % 7).astype(dtype)
    expected = data.copy()
    source = nv.asarray(data[0, ::-1, 1:2, ::-1])
    target = nv.asarray(data)
    expected[:, :, ::2, :] = expected[0, ::-1, 1:2, ::-1].copy()
    target[:, :, ::2, :] = source
    np.testing.assert_array_equal(target, expected)


@pytest.mark.parametrize("axis", [None, 0])
def test_multidimensional_unique_preserves_first_zero_and_result_shapes(axis):
    values = np.array([-0.0, 0.0, 7.0, -2.0, 1.0, -0.0]).reshape(1, 2, 3)
    data = np.repeat(values, 5, axis=0)
    data[2, 0, 0] = 0.0
    data[3, 0, 2] = 8.0
    source = nv.asarray(data)[::2, :, ::-1]
    options = dict(
        axis=axis, return_index=True, return_inverse=True, return_counts=True
    )
    actual = nv.unique(source, **options)
    expected = np.unique(data[::2, :, ::-1], **options)
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
    np.testing.assert_array_equal(
        np.signbit(np.asarray(actual[0])), np.signbit(expected[0])
    )


@pytest.mark.parametrize(
    "name,dtype",
    [
        ("negative", np.float64),
        ("positive", np.float64),
        ("absolute", np.int64),
        ("invert", np.int64),
        ("invert", np.bool_),
    ],
)
def test_typed_unary_writes_strided_output(name, dtype):
    data = (np.arange(168, dtype=np.int64) % 19 - 9).reshape(2, 3, 4, 7).astype(dtype)
    if dtype is np.int64:
        data.flat[0] = np.iinfo(np.int64).min
    expected = data.copy()
    source_slice = np.s_[::-1, :, ::-1, ::-2]
    output_slice = np.s_[:, ::-1, :, ::2]
    getattr(np, name)(expected[source_slice].copy(), out=expected[output_slice])
    array = nv.asarray(data)
    separate = nv.asarray(data.copy())
    output = separate[output_slice]
    assert getattr(nv, name)(array[source_slice], out=output) is output
    np.testing.assert_array_equal(separate, expected)

    output = array[output_slice]
    assert getattr(nv, name)(array[source_slice], out=output) is output
    np.testing.assert_array_equal(array, expected)


@pytest.mark.parametrize("length", [16, 256])
@pytest.mark.parametrize("domain", ["wide", "adjacent", "float", "zeros"])
def test_strided_column_sort_preserves_exact_stable_order(length, domain):
    rng = np.random.default_rng(42)
    shape = (length, 127)
    if domain == "wide":
        raw = rng.integers(-(2**60), 2**60, shape, dtype=np.int64)
    elif domain == "adjacent":
        raw = (2**62) + rng.integers(0, 16, shape, dtype=np.int64)
    else:
        raw = rng.standard_normal(shape)
        if domain == "zeros":
            raw[::3, ::2] = -0.0
            raw[1::3, ::2] = +0.0
            raw[-1, 0] = np.nan
    values = raw[::-1, ::2]
    source = nv.asarray(raw)[::-1, ::2]
    expected_positions = np.argsort(values, axis=0, kind="stable")
    expected_values = np.take_along_axis(values, expected_positions, axis=0)
    for _ in range(12 if length == 256 else 1):
        positions = nv.argsort(source, axis=0, kind="stable")
        sorted_values = nv.sort(source, axis=0, kind="stable")
    np.testing.assert_array_equal(positions, expected_positions)
    assert sorted_values.tobytes() == expected_values.tobytes()


@pytest.mark.parametrize("right", [False, True])
@pytest.mark.parametrize("altered", [False, True])
def test_strided_integral_float_search_grid_checks_interior_and_queries(right, altered):
    points = np.arange(-64.0, 192.0, 2.0)
    if altered:
        points[63] += 0.25
    backing = np.empty(points.size * 2 - 1)
    backing[::2] = points
    queries = np.resize(
        np.array([-65.0, -64.0, -1.5, -0.0, 0.5, 190.0, 192.0, np.nan]), (16, 16)
    )
    queries[0, 0] = 1.0
    side = "right" if right else "left"
    expected = np.searchsorted(points, queries, side=side)
    actual = nv.searchsorted(nv.asarray(backing)[::2], nv.asarray(queries), side=side)
    np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("altered", [False, True])
def test_periodic_weighted_bins_keep_sequential_accumulation(altered):
    indices = np.arange(513, dtype=np.int64) % 7
    if altered:
        indices[257] = 13
    weights = np.resize(np.array([1e16, 1.0, -1e16, 0.25, -0.0]), indices.size)
    expected = np.bincount(indices, weights=weights, minlength=17)
    actual = nv.bincount(nv.asarray(indices), weights=nv.asarray(weights), minlength=17)
    assert actual.tobytes() == expected.tobytes()


@pytest.mark.parametrize("name,extreme", [("argmin", -2.0), ("argmax", 2.0)])
def test_wide_arg_extrema_preserve_first_match_across_blocks(name, extreme):
    values = np.zeros((16, 128))
    values[:, 31] = extreme
    values[:, 64] = extreme
    values[1::4, 17] = np.nan
    values[1::4, 109] = np.nan
    values[2::4] = -0.0
    values[2::4, 0] = 0.0
    expected = getattr(np, name)(values, axis=1)
    actual = getattr(nv, name)(nv.asarray(values), axis=1)
    np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("reverse", [False, True])
def test_integer_row_mean_retains_float_conversion_and_sum_tree(reverse):
    values = np.resize(
        np.array([2**63 - 1, -(2**63), 2**53 + 1, -(2**53), 7, -5], dtype=np.int64),
        (12, 65),
    )
    source = nv.asarray(values)
    if reverse:
        source = source[::-1, ::-1]
    expected = nv.mean(source.astype(float), axis=1)
    assert nv.mean(source, axis=1).tobytes() == expected.tobytes()


@pytest.mark.parametrize("correction", [0, 0.5, 1])
def test_three_column_variance_rounds_products_before_sum(correction):
    values = np.random.default_rng(921).uniform(-10, 10, (64, 3))
    source = nv.asarray(values)
    differences = source - nv.mean(source, axis=1, keepdims=True)
    variance = nv.sum(nv.multiply(differences, differences), axis=1) / (3 - correction)
    assert nv.var(source, axis=1, correction=correction).tobytes() == variance.tobytes()
    assert (
        nv.std(source, axis=1, correction=correction).tobytes()
        == nv.sqrt(variance).tobytes()
    )


def test_boolean_inner_prefix_and_tail_with_noncanonical_truth_bytes():
    left = np.zeros((8, 128), dtype=np.uint8)
    right = np.zeros((8, 128), dtype=np.uint8)
    left[::2, 4] = 2
    right[::2, 4] = 4
    left[1::2, 100] = 8
    right[1::2, 100] = 16
    left, right = left.view(np.bool_)[:, ::2], right.view(np.bool_)[:, ::2]
    np.testing.assert_array_equal(
        nv.inner(nv.asarray(left), nv.asarray(right)), np.inner(left != 0, right != 0)
    )


def test_bounded_power_norm_rows_preserve_serial_order():
    raw = np.random.default_rng(33).uniform(0.3, 2.0, (32, 128))
    view = nv.asarray(raw)[:, ::2]
    packed = nv.asarray(raw[:, ::2].copy())
    expected = nv.linalg.norm(view, axis=1, ord=2.5).tobytes()
    for _ in range(24):
        assert nv.linalg.norm(packed, axis=1, ord=2.5).tobytes() == expected


@pytest.mark.parametrize("order", [-2, 3])
def test_bounded_vector_power_norm_keeps_scalar_power_and_sum_order(order):
    raw = np.random.default_rng(29).uniform(0.125, 2.0, 1024)
    view = nv.asarray(raw)[::2]
    packed = nv.asarray(raw[::2].copy())
    expected = nv.linalg.norm(view, ord=order, axis=0)
    for _ in range(24):
        assert nv.linalg.norm(packed, ord=order, axis=0) == expected


@pytest.mark.parametrize("domain", ["inexact_terms", "exact_terms"])
def test_exact_bounded_norm_abs_preserves_compensated_sum_and_flags(domain):
    import ctypes
    import gc
    import platform

    if platform.system() != "Linux" or platform.machine() != "aarch64":
        pytest.skip("uses the Linux ARM64 floating-point exception mask")
    env = ctypes.CDLL(None)
    previous_flags = ctypes.c_uint()
    assert env.fegetexceptflag(ctypes.byref(previous_flags), 31) == 0
    values = (
        np.linspace(0.125, 2.0, 512)
        if domain == "inexact_terms"
        else np.resize(np.array([0.125, 0.25, -0.5, 1.0, 2.0]), 512)
    )
    backing = np.empty(values.size * 2)
    backing[::2] = values
    packed, stepped = nv.asarray(values), nv.asarray(backing)[::2]
    # A generation-zero collection alone can set FE_INEXACT on glibc.
    # Keep collections outside both clear/compute/read intervals.
    enabled = gc.isenabled()
    gc.disable()
    try:
        results = []
        for source in (stepped, packed):
            assert env.feclearexcept(31) == 0
            result = nv.linalg.norm(source, ord=1, axis=0)
            flags = env.fetestexcept(31)
            results.append((result, flags))
        assert results[0] == results[1]
    finally:
        if enabled:
            gc.enable()
        assert env.fesetexceptflag(ctypes.byref(previous_flags), 31) == 0


@pytest.mark.parametrize("reuse", [False, True])
@pytest.mark.parametrize("exceptional", [False, True])
def test_large_column_major_floor_preserves_serial_flags(reuse, exceptional):
    import ctypes
    import gc
    import platform

    machine = platform.machine().lower()
    if machine not in ("arm64", "aarch64", "amd64", "x86_64") or sys.platform not in (
        "win32",
        "darwin",
        "linux",
    ):
        pytest.skip("requires an established floating-point exception mask")
    env = ctypes.CDLL("ucrtbase.dll" if sys.platform == "win32" else None)
    flags = 61 if sys.platform == "linux" and machine == "x86_64" else 31
    previous = (ctypes.c_uint64 * 8)()
    assert env.fegetenv(ctypes.byref(previous)) == 0
    values = np.linspace(-3.0, 3.0, 32768).reshape(128, 256)
    if exceptional:
        values.view(np.uint64)[17, 19] = 0x7FF8000000000000
        values.view(np.uint64)[32, 21] = 0x7FF8000000000000
    packed = nv.array(values)
    source = packed.T
    destination = nv.empty(values.shape).T if reuse else None
    was_enabled = gc.isenabled()
    gc.collect()
    gc.disable()
    try:
        assert env.feclearexcept(flags) == 0
        expected = nv.floor(packed)
        expected_flags = env.fetestexcept(flags)
        expected_bytes = expected.T.tobytes()
        for _ in range(24):
            assert env.feclearexcept(flags) == 0
            actual = nv.floor(source, out=destination)
            assert env.fetestexcept(flags) == expected_flags
            assert actual.tobytes() == expected_bytes
            if reuse:
                assert actual is destination
    finally:
        assert env.fesetenv(ctypes.byref(previous)) == 0
        if was_enabled:
            gc.enable()


@pytest.mark.parametrize("equal_nan", [False, True])
@pytest.mark.parametrize("size", [8, 576, 4097])
def test_packed_close_distinct_arrays(equal_nan, size):
    values = np.linspace(-3.0, 4.0, size)
    values[-2:] = [np.nan, np.inf]
    other = values.copy()
    a, b = nv.array(values), nv.array(other)
    kwargs = dict(rtol=1e-6, atol=1e-8, equal_nan=equal_nan)
    np.testing.assert_array_equal(
        nv.isclose(a, b, **kwargs), np.isclose(values, other, **kwargs)
    )
    assert nv.allclose(a, b, **kwargs) == np.allclose(values, other, **kwargs)
    b[0] = other[0] = 7.0
    np.testing.assert_array_equal(
        nv.isclose(a, b, **kwargs), np.isclose(values, other, **kwargs)
    )
    assert nv.allclose(a, b, **kwargs) == np.allclose(values, other, **kwargs)
