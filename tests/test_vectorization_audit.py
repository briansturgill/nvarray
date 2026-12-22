"""Exercise native dispatch boundaries with independent NumPy references."""

import itertools
import operator

import numpy as np
import pytest

import nvarray as nv


def assert_result(actual, expected):
    actual = np.asarray(actual)
    assert actual.shape == expected.shape
    assert actual.dtype == expected.dtype
    np.testing.assert_array_equal(actual, expected)
    if actual.dtype == np.float64:
        np.testing.assert_array_equal(
            np.signbit(actual[expected == 0]), np.signbit(expected[expected == 0])
        )


@pytest.mark.parametrize("rows", [0, 1, 31, 32, 33, 65, 512])
@pytest.mark.parametrize("width", [1, 2, 3, 4, 5, 7, 8, 9])
@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("reuse", [False, True])
@pytest.mark.parametrize("singleton", [False, True])
def test_division_dispatch_boundaries(rows, width, dtype, reverse, reuse, singleton):
    matrix = np.arange(1.0, rows * width + 1).reshape(rows, width)
    row = np.arange(2, width + 2, dtype=dtype) * (-1) ** np.arange(width)
    if singleton:
        row = row[None, :]
    left, right = (row, matrix) if reverse else (matrix, row)
    a, b = nv.array(left), nv.array(right)
    expected = np.divide(left, right)
    out = nv.full(expected.shape, -999.0) if reuse else None
    actual = nv.divide(a, b, out=out)
    if reuse:
        assert actual is out
    assert_result(actual, expected)
    np.testing.assert_array_equal(
        np.asarray(actual).view(np.uint64), expected.view(np.uint64)
    )
    assert_result(a, left)
    assert_result(b, right)


BINARY = (
    "add",
    "subtract",
    "multiply",
    "divide",
    "floor_divide",
    "remainder",
    "power",
    "less",
    "less_equal",
    "greater",
    "greater_equal",
    "equal",
    "not_equal",
    "minimum",
    "maximum",
    "fmin",
    "fmax",
    "logical_and",
    "logical_or",
    "logical_xor",
)


@pytest.mark.parametrize("name", BINARY)
@pytest.mark.parametrize("width", [2, 3, 4, 5, 9])
@pytest.mark.parametrize(
    "layout", ["packed", "reversed", "stepped", "columns", "rank4"]
)
@pytest.mark.parametrize("reverse", [False, True])
def test_broadcast_family(name, width, layout, reverse):
    # Distinct lanes and rows, positive integral operands for integer powers.
    matrix = (np.arange(65 * width).reshape(65, width) % 7 + 1).astype(float)
    row = (np.arange(width) % 3 + 1).astype(float)
    if name in ("power", "floor_divide", "remainder"):
        matrix, row = matrix.astype(np.int64), row.astype(np.int64)
    if layout == "reversed":
        a, b = nv.array(matrix)[::-1, ::-1], nv.array(row)[::-1]
        matrix, row = matrix[::-1, ::-1], row[::-1]
    elif layout == "stepped":
        a, b = nv.array(np.repeat(matrix, 2, axis=1))[:, ::2], nv.array(row)
    elif layout == "columns":
        a, b = nv.array(matrix.T.copy()).T, nv.array(row)
    elif layout == "rank4":
        matrix = matrix.reshape(5, 13, 1, width)
        a, b = nv.array(matrix), nv.array(row)
    else:
        a, b = nv.array(matrix), nv.array(row)
    if reverse:
        a, b = b, a
        matrix, row = row, matrix
    expected = getattr(np, name)(matrix, row)
    operation = getattr(nv, name)
    assert_result(operation(a, b), expected)
    # Guard slots between output elements detect erroneous packed writes.
    backing = nv.full(
        (*expected.shape[:-1], expected.shape[-1] * 2),
        1,
        dtype={"f": float, "i": int, "b": bool}[expected.dtype.kind],
    )
    out = backing[..., ::2]
    assert operation(a, b, out=out) is out
    assert_result(out, expected)
    np.testing.assert_array_equal(np.asarray(backing)[..., 1::2], 1)
    assert_result(a, matrix)
    assert_result(b, row)


@pytest.mark.parametrize("mask", list(itertools.product([False, True], repeat=3)))
@pytest.mark.parametrize("rows", [0, 1, 31, 32, 33, 65])
def test_where_all_three_lane_masks(mask, rows):
    values = np.arange(rows * 3, dtype=float).reshape(rows, 3) + 0.25
    expected = np.where(mask, values, -12.5)
    assert_result(nv.where(nv.array(mask), nv.array(values), -12.5), expected)


@pytest.mark.parametrize("operation", [nv.minimum, nv.maximum])
@pytest.mark.parametrize("length", [4095, 4096, 4097, 4609])
@pytest.mark.parametrize("position", [511, 512, 513, -1])
def test_extrema_block_boundary(operation, length, position):
    left = np.arange(length, dtype=float) - length / 2
    right = -left.copy()
    left[position] = np.nan
    a, b = nv.array(left), nv.array(right)
    expected = getattr(np, operation.__name__)(left, right)
    actual = operation(a, b)
    assert actual.shape == expected.shape
    np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("entry", ["operator", "alias", "tuple", "inplace"])
@pytest.mark.parametrize("reverse", [False, True])
def test_division_entry_points(entry, reverse):
    matrix = np.arange(1.0, 196.0).reshape(65, 3)
    row = np.array([2.0, -3.0, 7.0])
    left, right = (row, matrix) if reverse else (matrix, row)
    a, b = nv.array(left), nv.array(right)
    expected = np.divide(left, right)
    if entry == "operator":
        result = operator.truediv(a, b)
    elif entry == "alias":
        result = nv.true_divide(a, b)
    elif entry == "tuple":
        out = nv.empty(expected.shape)
        result = nv.divide(a, b, out=(out,))
        assert result is out
    else:
        out = nv.array(np.broadcast_to(left, expected.shape).copy())
        result = operator.itruediv(out, b)
        assert result is out
    assert_result(result, expected)


@pytest.mark.parametrize(
    "name", ["add", "subtract", "multiply", "divide", "minimum", "maximum"]
)
@pytest.mark.parametrize("width", [2, 3, 4, 5])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("shift", [-1, 0, 1])
def test_broadcast_destination_alias(name, width, reverse, shift):
    values = (np.arange(66 * width).reshape(66, width) % 17 + 1).astype(float)
    source_slice = slice(1, None) if shift < 0 else slice(None, -1)
    output_slice = slice(1, None) if shift > 0 else slice(None, -1)
    matrix = values[source_slice].copy()
    row = values[0].copy()
    left, right = (row, matrix) if reverse else (matrix, row)
    expected = getattr(np, name)(left, right)
    backing = nv.array(values)
    a, b = backing[source_slice], backing[0]
    if reverse:
        a, b = b, a
    out = backing[output_slice]
    assert getattr(nv, name)(a, b, out=out) is out
    values[output_slice] = expected
    assert_result(backing, values)


@pytest.mark.parametrize(
    "name",
    ["add", "subtract", "multiply", "divide", "less", "equal", "minimum", "maximum"],
)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(itertools.product([int, float, bool], repeat=2))
)
@pytest.mark.parametrize("reverse", [False, True])
def test_mixed_broadcast_types(name, left_dtype, right_dtype, reverse):
    if name == "subtract" and left_dtype is right_dtype is bool:
        pytest.skip("Boolean subtraction is unsupported")
    matrix = (np.arange(65 * 3).reshape(65, 3) % 7 + 1).astype(left_dtype)
    row = np.array([2, 3, 4], dtype=right_dtype)
    if reverse:
        matrix, row = row, matrix
    a, b = nv.array(matrix), nv.array(row)
    expected = getattr(np, name)(matrix, row)
    assert_result(getattr(nv, name)(a, b), expected)
    out = nv.empty(
        expected.shape, dtype={"f": float, "i": int, "b": bool}[expected.dtype.kind]
    )
    assert getattr(nv, name)(a, b, out=out) is out
    assert_result(out, expected)


@pytest.mark.parametrize(
    "length",
    [7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65, 127, 128, 129, 511, 512, 513],
)
@pytest.mark.parametrize(
    "name",
    ["negative", "absolute", "square", "sqrt", "floor", "isfinite", "isnan", "signbit"],
)
def test_unary_vector_boundaries(name, length):
    data = np.linspace(0.125, 5.875, length)
    if name in ("isfinite", "isnan", "signbit"):
        data[-3:] = [np.inf, np.nan, -0.0]
    elif name != "sqrt":
        data[::2] *= -1
    expected = getattr(np, name)(data)
    source = nv.array(data)
    operation = getattr(nv, name)
    assert_result(operation(source), expected)
    if expected.dtype.kind == "b":
        destination = nv.full(length * 2, True, dtype=bool)
    else:
        destination = nv.full(length * 2, -123.0)
    out = destination[1::2]
    assert operation(source, out=out) is out
    assert_result(out, expected)
    np.testing.assert_array_equal(
        np.asarray(destination)[::2], True if expected.dtype.kind == "b" else -123.0
    )


@pytest.mark.parametrize("width", [3, 7, 8, 9, 31, 32, 33, 63, 64, 65])
@pytest.mark.parametrize(
    "name",
    [
        "sum",
        "prod",
        "min",
        "max",
        "argmin",
        "argmax",
        "mean",
        "all",
        "any",
        "count_nonzero",
    ],
)
@pytest.mark.parametrize("axis", [0, 1])
def test_reduction_axis_boundaries(width, name, axis):
    data = (np.arange(33 * width).reshape(33, width) % 5 - 2).astype(float)
    if name == "prod":
        data /= 2
    base = nv.array(data)
    for array, source in (
        (data, base),
        (data[::-1, ::-1], base[::-1, ::-1]),
        (data.T, base.T),
    ):
        expected = getattr(np, name)(array, axis=axis)
        result = getattr(nv, {"min": "amin", "max": "amax"}.get(name, name))(
            source, axis=axis
        )
        if name == "mean":
            np.testing.assert_allclose(result, expected, rtol=1e-14, atol=0)
        else:
            assert_result(result, expected)


@pytest.mark.parametrize("rows,width", [(31, 3), (32, 3), (33, 4), (65, 5)])
def test_selection_and_assembly_boundaries(rows, width):
    data = np.arange(rows * width).reshape(rows, width)
    a = nv.array(data)
    indices = np.array([rows - 1, 0, rows // 2, 0])
    assert_result(a[nv.array(indices)], data[indices])
    mask = data % 3 == 1
    assert_result(a[nv.array(mask)], data[mask])
    assert_result(
        nv.concatenate((a[::-1], a), axis=0), np.concatenate((data[::-1], data))
    )
    assert_result(
        nv.repeat(a, np.arange(width) % 3, axis=1),
        np.repeat(data, np.arange(width) % 3, axis=1),
    )
    assert_result(nv.sort(a[:, ::-1], axis=1), np.sort(data[:, ::-1], axis=1))
    assert_result(
        nv.clip(a, nv.array(np.arange(width)), nv.array(np.arange(width) + 3)),
        np.clip(data, np.arange(width), np.arange(width) + 3),
    )


@pytest.mark.parametrize(
    "condition_dtype,left_dtype,right_dtype",
    list(itertools.product([float, int, bool], repeat=3)),
)
def test_where_mixed_condition_broadcast(condition_dtype, left_dtype, right_dtype):
    condition = np.array([[0], [1], [-2]], dtype=condition_dtype)
    left = np.arange(15).reshape(3, 5).astype(left_dtype)
    right = np.array([1, 0, 3, 0, 5], dtype=right_dtype)
    actual = nv.where(
        nv.array(condition), nv.array(left)[:, ::-1], nv.array(right)[::-1]
    )
    expected = np.where(condition, left[:, ::-1], right[::-1])
    assert_result(actual, expected)


@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("array_input", [False, True])
def test_division_fallback_zero_row(dtype, array_input):
    matrix = np.arange(195.0, dtype=float).reshape(65, 3)
    row = np.array([0, 2, -3], dtype=dtype)
    left = nv.array(matrix) if array_input else matrix.tolist()
    right = nv.array(row) if array_input else row.tolist()
    out = nv.full(matrix.shape, 999.0)
    with pytest.warns(RuntimeWarning) as caught:
        assert nv.divide(left, right, out=out) is out
    assert any("divide by zero" in str(w.message) for w in caught)
    assert any("invalid value" in str(w.message) for w in caught)
    with np.errstate(all="ignore"):
        expected = np.divide(matrix, row)
    assert_result(out, expected)


@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
def test_mixed_integer_boolean_logical_fallback(name):
    matrix = (np.arange(65 * 5).reshape(65, 5) % 3 - 1).astype(np.int64)
    row = np.array([True, False, True, False, True])
    expected = getattr(np, name)(matrix, row)
    out = nv.full((65, 10), True, dtype=bool)[:, 1::2]
    assert getattr(nv, name)(nv.array(matrix), nv.array(row), out=out) is out
    assert_result(out, expected)


@pytest.mark.parametrize("width", [2, 3, 4])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("reuse", [False, True])
@pytest.mark.parametrize("zero", [0.0, -0.0])
def test_repeated_division_exceptional_divisor_lane(width, reverse, reuse, zero):
    matrix = np.arange(1.0, 65 * width + 1).reshape(65, width)
    row = np.arange(2.0, width + 2)
    if reverse:
        matrix[-1, -1] = zero
    else:
        row[-1] = zero
    left, right = (row, matrix) if reverse else (matrix, row)
    a, b = nv.array(left), nv.array(right)
    out = nv.empty(matrix.shape) if reuse else None
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        actual = nv.divide(a, b, out=out)
    with np.errstate(divide="ignore"):
        expected = np.divide(left, right)
    assert_result(actual, expected)


@pytest.mark.parametrize("width", [2, 3, 4])
@pytest.mark.parametrize("name", ["add", "subtract", "multiply", "divide"])
@pytest.mark.parametrize("reverse", [False, True])
def test_repeated_float_nan_payloads(width, name, reverse):
    raw = np.arange(1.0, 65 * width + 1).reshape(65, width)
    raw.view(np.uint64)[-1, 0] = 0x7FF8000000000123
    row = np.arange(2.0, width + 2)
    row.view(np.uint64)[0] = 0xFFF8000000000456
    packed, vector = nv.array(raw), nv.array(row)
    stepped = nv.array(np.repeat(raw, 2, axis=1))[:, ::2]
    operation = getattr(nv, name)
    expected = operation(vector, stepped) if reverse else operation(stepped, vector)
    args = (vector, packed) if reverse else (packed, vector)
    # nvarray specifies its own NaN operand precedence across native paths.
    actual = operation(*args)
    assert_result(actual, np.asarray(expected))
    out = nv.empty(raw.shape)
    assert operation(*args, out=out) is out
    assert_result(out, np.asarray(expected))
    assert actual.tobytes() == expected.tobytes()
    assert out.tobytes() == expected.tobytes()


@pytest.mark.parametrize("dtype", [bool, int, float])
def test_where_matching_matrix_with_repeated_operand(dtype):
    matrix = (np.arange(195).reshape(65, 3) % 7 - 3).astype(dtype)
    condition = np.arange(195).reshape(65, 3) % 2 == 0
    for row in (
        np.array([0, 2, 1], dtype=dtype),
        np.arange(65, dtype=int).reshape(-1, 1).astype(dtype),
    ):
        assert_result(
            nv.where(nv.array(condition), nv.array(matrix), nv.array(row)),
            np.where(condition, matrix, row),
        )


@pytest.mark.parametrize("name", ["hypot", "arctan2"])
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(itertools.product([bool, int, float], repeat=2))
)
def test_binary_math_fused_types(name, left_dtype, right_dtype):
    a = (np.arange(65 * 5).reshape(65, 5) % 7 - 3).astype(left_dtype)
    b = np.arange(1, 6, dtype=int).astype(right_dtype)
    actual = getattr(nv, name)(nv.array(a)[:, ::-1], nv.array(b)[::-1])
    expected = getattr(np, name)(a[:, ::-1].astype(float), b[::-1].astype(float))
    assert actual.shape == expected.shape and actual.dtype is float
    np.testing.assert_allclose(actual, expected, rtol=2e-15, atol=0)


@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(itertools.product([bool, int, float], repeat=2))
)
def test_matrix_fused_types(left_dtype, right_dtype):
    a = (np.arange(17 * 19).reshape(17, 19) % 7 - 3).astype(left_dtype)
    b = (np.arange(19 * 23).reshape(19, 23) % 5 - 2).astype(right_dtype)
    for x, y, nx, ny in [
        (a, b, nv.array(a), nv.array(b)),
        (a[:, ::-1], b[::-1], nv.array(a)[:, ::-1], nv.array(b)[::-1]),
    ]:
        assert_result(nv.dot(nx, ny), np.dot(x, y))
        assert_result(nx @ ny, x @ y)


def test_three_column_strided_dot():
    a = np.arange(21.0, dtype=float).reshape(7, 3)
    b = np.arange(9.0, dtype=float).reshape(3, 3)
    assert_result(
        nv.dot(nv.array(a)[:, ::-1], nv.array(b)[::-1]), np.dot(a[:, ::-1], b[::-1])
    )


@pytest.mark.parametrize("width", [63, 64, 65])
def test_dense_repeated_rows(width):
    data = np.arange(5 * width, dtype=np.int64).reshape(5, width)
    source = nv.array(data)
    assert_result(nv.tile(source, (2, 3)), np.tile(data, (2, 3)))
    assert_result(nv.repeat(source, 3, axis=0), np.repeat(data, 3, axis=0))


@pytest.mark.parametrize("negative", [False, True])
@pytest.mark.parametrize("discontinuity", [False, True])
def test_take_consecutive_prefix_with_late_discontinuity(negative, discontinuity):
    data = np.arange(257, dtype=np.int64)
    indices = np.arange(32, 128, dtype=np.int64)
    if negative:
        indices -= data.size
    if discontinuity:
        indices[-3] = indices[3]
    assert_result(nv.take(nv.array(data), nv.array(indices)), np.take(data, indices))


@pytest.mark.parametrize("dtype", [bool, int, float])
def test_two_sample_interpolation_strided_queries(dtype):
    queries = (np.arange(129) % 13 - 6).astype(dtype)
    samples = np.array([-3.0, 5.0])
    values = np.array([2.25, -7.75])
    a = nv.array(np.repeat(queries, 2))[::2]
    actual = nv.interp(a, nv.array(samples), nv.array(values), left=-11.5, right=16.25)
    expected = np.interp(queries, samples, values, left=-11.5, right=16.25)
    assert_result(actual, expected)


def test_boolean_count_common_windows_arm64_terminates():
    import platform
    import subprocess
    import sys

    if (
        sys.platform != "win32"
        or platform.machine().lower() != "arm64"
        or not nv._core._common_kernels
    ):
        pytest.skip("exercises the MSVC ARM64 common-kernel counting dispatch")
    code = """
import numpy as np
import nvarray as nv

for size in (128, 16384):
    data = np.random.default_rng(113).integers(0, 2, size * 2).astype(bool)
    base = nv.asarray(data)
    for step in (1, -1, 2, -2):
        a = base[::step]
        expected = np.count_nonzero(data[::step])
        assert nv.squared_length(a) == expected
        assert nv.count_nonzero(a) == expected
        assert nv.sum(a) == expected
"""
    # A compiler-dependent loop stall previously hung the entire benchmark.
    subprocess.run([sys.executable, "-c", code], timeout=15, check=True)


def test_empty_integer_mean_matches_native_reference_and_warns():
    values = np.empty((4, 0), dtype=float)
    with pytest.warns(RuntimeWarning):
        expected = np.mean(values, axis=1, dtype=np.int64)
    with pytest.warns(RuntimeWarning) as caught:
        actual = nv.mean(nv.array(values), axis=1, dtype=int)
    assert_result(actual, expected)
    assert [str(w.message) for w in caught] == [
        "invalid value encountered in cast",
        "Mean of empty slice.",
    ]


def test_where_matching_condition_scalar_stepped():
    data = np.arange(65 * 6, dtype=float).reshape(65, 6)
    flags = data % 3 != 0
    a = nv.array(data)[:, ::2]
    condition = nv.array(flags)[:, ::2]
    assert_result(
        nv.where(condition, a, -1.5), np.where(flags[:, ::2], data[:, ::2], -1.5)
    )


@pytest.mark.parametrize(
    "source_dtype", ["i1", "u1", "i2", "u2", "i4", "u4", "i8", "u8", "f2", "f4", "f8"]
)
@pytest.mark.parametrize("byteorder", ["=", "S"])
@pytest.mark.parametrize("target_dtype", [float, int, bool])
def test_numpy_import_conversion_dispatch(source_dtype, byteorder, target_dtype):
    """Exercise the native copy templates across concrete buffer formats."""
    dtype = np.dtype(source_dtype).newbyteorder(byteorder)
    if dtype.kind == "f":
        values = [0.0, -0.0, 2.75, -3.25, np.finfo(dtype).smallest_subnormal, 17.5]
    elif dtype.kind == "u":
        values = [0, 1, 5, min(np.iinfo(dtype).max, 2**63 - 1), 19, 2]
    else:
        values = [0, 1, -5, np.iinfo(dtype).min, np.iinfo(dtype).max, 19]
    source = np.resize(np.array(values, dtype=dtype), (3, 5, 17)).astype(dtype)
    for view in (
        source,
        source[::-1, ::-1, ::-1],
        source[..., ::2],
        source[:, ::-1, :],
        np.asfortranarray(source),
    ):
        assert view.dtype == dtype
        actual = nv.array(view, dtype=target_dtype)
        expected = view.astype(target_dtype)
        assert_result(actual, expected)
        assert np.asarray(actual).flags.c_contiguous
        assert not np.shares_memory(np.asarray(actual), view)
        if target_dtype is float:
            np.testing.assert_array_equal(
                np.asarray(actual).view(np.uint64), expected.view(np.uint64)
            )


@pytest.mark.parametrize(
    "name", ["negative", "absolute", "sqrt", "floor", "log", "degrees", "sin"]
)
@pytest.mark.parametrize(
    "layout", ["step", "reverse", "partial", "singleton", "broadcast"]
)
@pytest.mark.parametrize("reuse", [False, True])
def test_unary_collapsed_spans(name, layout, reuse):
    values = np.arange(1, 2 * 5 * 34 + 1, dtype=float).reshape(2, 5, 34) / 8
    base = nv.array(values)
    selections = {
        "step": (slice(None), slice(None), slice(None, None, 2)),
        "reverse": (
            slice(None, None, -1),
            slice(None, None, -1),
            slice(None, None, -2),
        ),
        "partial": (slice(None), slice(None, None, 2), slice(None, None, 2)),
        "singleton": (slice(None), slice(None), slice(None, None, 2), None),
        "broadcast": (slice(None), slice(None), slice(1, 2)),
    }
    view, source = values[selections[layout]], base[selections[layout]]
    if layout == "broadcast":
        view = np.broadcast_to(view, (2, 5, 7))
        source = nv.broadcast_to(source, view.shape)
    operation = getattr(nv, name)
    expected = getattr(np, name)(view)
    if reuse:
        backing = nv.full((*view.shape[:-1], 2 * view.shape[-1] + 1), -123.0)
        out = backing[..., 1::2]
        assert operation(source, out=out) is out
        actual = out
        np.testing.assert_array_equal(np.asarray(backing)[..., ::2], -123.0)
    else:
        actual = operation(source)
    np.testing.assert_allclose(actual, expected, rtol=2e-15, atol=1e-15)


@pytest.mark.parametrize("rows", [31, 32, 33, 129])
@pytest.mark.parametrize("width", [2, 3, 4, 7, 8, 9, 16, 17])
@pytest.mark.parametrize("name", ["sum", "mean", "amin", "amax", "all", "any"])
def test_short_column_major_reductions(rows, width, name):
    data = (np.arange(rows * width).reshape(rows, width) % 29 - 14) / 4
    source = nv.array(data.T.copy()).T
    operation = getattr(nv, name)
    for view, native in ((data, source), (data[:, ::-1], source[:, ::-1])):
        expected = getattr(np, name)(view, axis=1, keepdims=True)
        assert_result(operation(native, axis=-1, keepdims=True), expected)
        dtype = bool if expected.dtype == np.bool_ else float
        backing = nv.full((2 * rows + 2,), 1, dtype=dtype)
        out = backing[1 : 2 * rows : 2].reshape(rows, 1)
        assert operation(native, axis=1, keepdims=True, out=out) is out
        assert_result(out, expected)
        np.testing.assert_array_equal(np.asarray(backing)[::2], 1)
        packed = nv.empty((rows,), dtype=dtype)
        assert operation(native, axis=1, out=packed) is packed
        assert_result(packed, expected[:, 0])
    if name not in ("all", "any"):
        original = nv.array(data.T.copy()).T
        overlap = original[:, 0]
        expected = getattr(np, name)(data, axis=1)
        assert operation(original, axis=1, out=overlap) is overlap
        assert_result(overlap, expected)
        np.testing.assert_array_equal(original[:, 1:], data[:, 1:])


@pytest.mark.parametrize("width", [2, 3, 4, 8, 9, 16])
@pytest.mark.parametrize("name", ["sum", "mean", "amin", "amax", "all", "any"])
@pytest.mark.parametrize("reuse", [False, True])
def test_short_column_major_exceptional_values(width, name, reuse):
    # Compare to the established strided path for nvarray's NaN and zero rules.
    values = np.resize(
        np.array(
            [
                0x0000000000000000,
                0x8000000000000000,
                0x3FF0000000000000,
                0xBFF0000000000000,
                0x7FF8000000001234,
                0xFFF8000000004321,
                0x7FF0000000000000,
                0xFFF0000000000000,
                0x7FF0000000001234,
                0x0000000000000001,
                0x8000000000000001,
            ],
            dtype=np.uint64,
        ),
        (129, width),
    ).view(np.float64)
    source = nv.array(values.T.copy()).T
    reference = nv.array(np.repeat(values.T, 2, axis=1)).T[::2]
    operation = getattr(nv, name)
    kwargs = {"axis": 1}
    dtype = bool if name in ("all", "any") else float
    if reuse:
        a, b = nv.empty(129, dtype=dtype), nv.empty(129, dtype=dtype)
        actual = operation(source, out=a, **kwargs)
        expected = operation(reference, out=b, **kwargs)
        assert actual is a and expected is b
    else:
        actual, expected = operation(source, **kwargs), operation(reference, **kwargs)
    if dtype is float:
        np.testing.assert_array_equal(
            np.asarray(actual).view(np.uint64), np.asarray(expected).view(np.uint64)
        )
    else:
        assert_result(actual, np.asarray(expected))


@pytest.mark.parametrize(
    "source_dtype,query_dtype", list(itertools.product([bool, int, float], repeat=2))
)
@pytest.mark.parametrize("side", ["left", "right"])
@pytest.mark.parametrize("source_step", [1, 2, 3, -2])
def test_searchsorted_native_type_and_order_guards(
    source_dtype, query_dtype, side, source_step
):
    values = np.sort((np.arange(129) ** 2 % 41 - 20).astype(source_dtype))
    queries = np.resize(
        np.array([-22, -1, 0, 1, 7, 18, 22], dtype=query_dtype), (4, 33)
    )
    if query_dtype is float:
        queries[0, 1] = 0.5
        queries[2, -2] = np.inf
    data = np.repeat(values if source_step > 0 else values[::-1], abs(source_step))
    source = nv.array(data)[::source_step]
    x = nv.array(np.repeat(queries, 2, axis=1))[:, ::-2]
    assert_result(
        nv.searchsorted(source, x, side=side),
        np.searchsorted(values, queries[:, ::-1], side=side),
    )


@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("step", [1, 2, 3, -2])
@pytest.mark.parametrize("side", ["left", "right"])
@pytest.mark.parametrize("uniform", [False, True])
def test_searchsorted_grid_and_late_grid_rejection(dtype, step, side, uniform):
    values = np.arange(-129, 258, 3, dtype=dtype)
    if not uniform:
        values[-4] += 1
    queries = np.resize(
        np.array([-130, -129, -128, -3, 0, 1, 255, 256], dtype=dtype), (4, 33)
    )
    data = np.repeat(values if step > 0 else values[::-1], abs(step))
    source = nv.array(data)[::step]
    x = nv.array(np.repeat(queries, 2, axis=1))[:, ::2]
    assert_result(
        nv.searchsorted(source, x, side=side),
        np.searchsorted(values, queries, side=side),
    )


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("size", [1, 15, 31, 32, 33, 129])
def test_logical_not_and_small_where_paths(dtype, size):
    values = (np.arange(size) % 5 - 2).astype(dtype)
    for data, source in (
        (values, nv.array(values)),
        (values[::-1], nv.array(np.repeat(values, 2))[::-2]),
    ):
        expected = np.logical_not(data)
        assert_result(nv.logical_not(source), expected)
        result = nv.empty(data.shape, dtype=bool)
        assert nv.logical_not(source, out=result) is result
        assert_result(result, expected)
        (actual,) = nv.where(source)
        assert_result(actual, np.where(data)[0])


@pytest.mark.parametrize(
    "name,dtype",
    [
        ("negative", float),
        ("negative", int),
        ("absolute", float),
        ("absolute", int),
        ("absolute", bool),
        ("positive", float),
        ("positive", int),
        ("invert", bool),
        ("invert", int),
    ],
)
@pytest.mark.parametrize("width", [7, 8, 9])
@pytest.mark.parametrize("step", [2, -2])
def test_typed_unary_strided_output_rows(name, dtype, width, step):
    values = (np.arange(65 * 2 * width).reshape(65, 2 * width) % 17 - 8).astype(dtype)
    source = nv.array(values)[:, ::step]
    data = values[:, ::step]
    expected = getattr(np, name)(data)
    storage = nv.full(values.shape, True if dtype is bool else 91, dtype=dtype)
    output = storage[:, 1::2]
    assert getattr(nv, name)(source, out=output) is output
    assert_result(output, expected)
    np.testing.assert_array_equal(
        np.asarray(storage)[:, ::2], True if dtype is bool else 91
    )


@pytest.mark.parametrize(
    "name",
    [
        "add",
        "subtract",
        "multiply",
        "divide",
        "less",
        "less_equal",
        "equal",
        "not_equal",
        "greater",
        "greater_equal",
    ],
)
@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("reverse", [False, True])
def test_mixed_three_row_output_dispatch(name, dtype, reverse):
    other = float if dtype is int else int
    values = (np.arange(65 * 3).reshape(65, 3) % 13 + 1).astype(dtype)
    row = np.array([2, 3, 5], dtype=other)
    if other is float:
        row += 0.25
    a = nv.array(values)
    if reverse:
        values, a = values[::-1, ::-1], a[::-1, ::-1]
    expected = getattr(np, name)(values, row)
    dtype_out = bool if expected.dtype.kind == "b" else float
    backing = nv.full((65, 7), True if dtype_out is bool else -123, dtype=dtype_out)
    # A reversed destination prevents the x64 column-walking guard.
    out = backing[:, 5::-2]
    assert getattr(nv, name)(a, nv.array(row), out=out) is out
    assert_result(out, expected)
    np.testing.assert_array_equal(
        np.asarray(backing)[:, ::2], True if dtype_out is bool else -123
    )


@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize(
    "source_dtype,row_dtype", list(itertools.product([bool, int, float], repeat=2))
)
def test_mixed_logical_three_column_dispatch(name, source_dtype, row_dtype):
    data = (np.arange(65 * 3).reshape(65, 3) % 7 - 3).astype(source_dtype)
    row = np.array([0, 1, -2], dtype=row_dtype)
    expected = getattr(np, name)(data, row)
    a, b = nv.array(data), nv.array(row)
    assert_result(getattr(nv, name)(a, b), expected)
    storage = nv.full((65, 6), True, dtype=bool)
    out = storage[:, 1::2]
    assert getattr(nv, name)(a, b, out=out) is out
    assert_result(out, expected)
    np.testing.assert_array_equal(np.asarray(storage)[:, ::2], True)


@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
@pytest.mark.parametrize(
    "source_dtype,target_dtype",
    [
        (bool, bool),
        (bool, int),
        (bool, float),
        (int, int),
        (int, float),
        (float, float),
    ],
)
@pytest.mark.parametrize("axis", [0, 1, 2])
def test_cumulative_typed_transposed_and_strided_outputs(
    name, source_dtype, target_dtype, axis
):
    values = (np.arange(3 * 17 * 12).reshape(3, 17, 12) % 3 - 1).astype(source_dtype)
    if source_dtype is float:
        values += 0.25
    source = nv.array(values)
    data, source = (
        values.transpose(0, 2, 1)[:, ::-2],
        source.transpose(0, 2, 1)[:, ::-2],
    )
    expected = getattr(np, name)(data, axis=axis, dtype=target_dtype)
    operation = getattr(nv, name)
    assert_result(operation(source, axis=axis, dtype=target_dtype), expected)
    backing = nv.full((*source.shape[:-1], 2 * source.shape[-1]), 1, dtype=target_dtype)
    out = backing[..., 1::2]
    assert operation(source, axis=axis, dtype=target_dtype, out=out) is out
    assert_result(out, expected)
    np.testing.assert_array_equal(np.asarray(backing)[..., ::2], 1)


@pytest.mark.parametrize("period", range(1, 9))
@pytest.mark.parametrize("uniform", [False, True])
def test_weighted_bincount_period_guards(period, uniform):
    indices = np.resize(np.arange(period, dtype=np.int64) + 2, 1025)
    if not uniform:
        indices[-3] = 87
    weights = (np.arange(indices.size) % 17 - 8).astype(float) / 4
    result = nv.bincount(nv.array(indices), weights=nv.array(weights))
    assert_result(result, np.bincount(indices, weights=weights))


@pytest.mark.parametrize("step", [2, -2])
@pytest.mark.parametrize("fault", ["none", "late-bin", "late-nan"])
def test_weighted_histogram_stepped_guard(step, fault):
    indices = np.arange(513) % 13
    weights = (np.arange(513) % 17 - 8).astype(float) / 4
    if fault == "late-bin":
        indices[-3] = 91
    elif fault == "late-nan":
        weights[-3] = np.nan
    a = nv.array(np.repeat(indices if step > 0 else indices[::-1], 2))[::step]
    b = nv.array(np.repeat(weights, 2))[::2]
    assert_result(nv.bincount(a, weights=b), np.bincount(indices, weights=weights))
    assert_result(nv.bincount(nv.array(indices)), np.bincount(indices))


@pytest.mark.parametrize("rows", [32, 33, 65])
@pytest.mark.parametrize(
    "left_reverse,right_reverse", list(itertools.product([False, True], repeat=2))
)
@pytest.mark.parametrize("dtype", [float, int])
def test_stack_last_three_reversed_rows(rows, left_reverse, right_reverse, dtype):
    a = np.arange(rows * 3, dtype=dtype).reshape(rows, 3)
    b = a * -3 - 1
    na, nb = nv.array(a), nv.array(b)
    if left_reverse:
        a, na = a[::-1], na[::-1]
    if right_reverse:
        b, nb = b[::-1], nb[::-1]
    assert_result(nv.stack((na, nb), axis=-1), np.stack((a, b), axis=-1))


@pytest.mark.parametrize("dtype", [float, int])
@pytest.mark.parametrize("step", [-3, -2, 2, 3])
def test_gather_index_offset_templates_and_invalid_late_index(dtype, step):
    data = np.arange(403, dtype=dtype)
    source = nv.array(data)[::step]
    view = data[::step]
    indices = np.resize(
        np.array([0, -1, 3, -5, len(view) - 2, -len(view)], dtype=np.int64), 129
    )
    assert_result(source[nv.array(indices)], view[indices])
    assert_result(nv.take(source, nv.array(indices)), np.take(view, indices))
    indices[-2] = -len(view) - 1
    with pytest.raises(IndexError):
        source[nv.array(indices)]
    with pytest.raises(IndexError):
        nv.take(source, nv.array(indices))


@pytest.mark.parametrize("dtype", [float, int])
@pytest.mark.parametrize("shape", [(3, 7), (4, 16), (8, 16)])
def test_short_strided_word_mask_gather(dtype, shape):
    data = np.arange(shape[0] * shape[1] * 2, dtype=dtype).reshape(
        shape[0], shape[1] * 2
    )
    source = nv.array(data)[:, ::2]
    view = data[:, ::2]
    mask = view % 3 == 0
    assert_result(source[nv.array(mask)], view[mask])


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("step", [1, 2])
def test_count_adjacent_truth_typed_spans(dtype, step):
    values = (np.arange(3 * 17 * 33).reshape(3, 17, 33) % 7 - 3).astype(dtype)
    source = nv.array(np.repeat(values, step, axis=-1))[..., ::step]
    for axis in (0, 1, 2):
        assert_result(
            nv.count_nonzero(source, axis=axis), np.count_nonzero(values, axis=axis)
        )
        assert_result(
            nv.count_nonzero(source[::-1], axis=axis),
            np.count_nonzero(values[::-1], axis=axis),
        )


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
@pytest.mark.parametrize("dtype", [int, float])
def test_transposed_predicate_types(name, dtype):
    values = (np.arange(65 * 33).reshape(65, 33) % 11 - 5).astype(dtype)
    if dtype is float:
        values[2, 3], values[-1, -1], values[-2, -2] = np.nan, np.inf, -np.inf
    source = nv.array(values.T.copy()).T
    expected = getattr(np, name)(values)
    assert_result(getattr(nv, name)(source), expected)
    out = nv.empty(values.shape, dtype=bool)
    assert getattr(nv, name)(source, out=out) is out
    assert_result(out, expected)


@pytest.mark.parametrize("name", ["sum", "prod", "nanmin", "nanmax", "nansum"])
@pytest.mark.parametrize("width", [33, 129])
@pytest.mark.parametrize("reverse", [False, True])
def test_large_axis_zero_column_blocks(name, width, reverse):
    data = (np.arange(65 * width).reshape(65, width) % 3 - 1).astype(float)
    if name == "prod":
        data += 1
        data[data == 2] = 1
    elif name.startswith("nan"):
        data[17, 4] = np.nan
    source = nv.array(data)
    if reverse:
        data, source = data[:, ::-1], source[:, ::-1]
    expected = getattr(np, name)(data, axis=0)
    if name == "prod":
        np.testing.assert_array_equal(source.prod(axis=0), expected)
    else:
        assert_result(getattr(nv, name)(source, axis=0), expected)


@pytest.mark.parametrize("dtype", [int, bool])
@pytest.mark.parametrize(
    "name", ["sqrt", "floor", "ceil", "degrees", "radians", "sign"]
)
def test_unary_nonfloat_native_types(dtype, name):
    data = (np.arange(129 * 7).reshape(129, 7) % 11).astype(dtype)
    if name != "sqrt" and dtype is int:
        data[::2] *= -1
    source = nv.array(data)
    for a, b in ((data, source), (data[:, ::-2], source[:, ::-2])):
        if name == "sign" and dtype is bool:
            expected = a.copy()
        elif name in ("floor", "ceil", "sign"):
            expected = getattr(np, name)(a)
        else:
            # nvarray promotes these operations to float64 even for Boolean input.
            expected = getattr(np, name)(a.astype(np.float64))
        actual = getattr(nv, name)(b)
        np.testing.assert_allclose(actual, expected, rtol=2e-15, atol=1e-15)
        assert actual.dtype is (dtype if name in ("floor", "ceil", "sign") else float)


@pytest.mark.parametrize("name", ["add", "subtract", "multiply", "divide"])
@pytest.mark.parametrize("scalar", [False, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_strided_float_output_arithmetic_dispatch(name, scalar, reverse):
    data = np.arange(1.0, 2 * 17 * 14 + 1).reshape(2, 17, 14)
    left = data[..., ::-2, None]
    a = nv.array(data)[..., ::-2, None]
    if scalar:
        right, b = 3.25, 3.25
    else:
        right = (data[..., ::2, None] % 11) + 1
        b = nv.array(right)
    if reverse:
        left, right, a, b = right, left, b, a
    expected = getattr(np, name)(left, right)
    backing = nv.full((2, 17, 14, 1), -123.0)
    out = backing[..., 1::2, :]
    assert getattr(nv, name)(a, b, out=out) is out
    assert_result(out, expected)
    np.testing.assert_array_equal(np.asarray(backing)[..., ::2, :], -123.0)


@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("reverse", [False, True])
def test_integer_division_strided_outputs(dtype, reverse):
    data = (np.arange(1, 65 * 14 + 1).reshape(65, 14) % 13 + 1).astype(int)
    divisor = (np.arange(1, 65 * 14 + 1).reshape(65, 14) % 5 + 1).astype(dtype)
    a, b = nv.array(data)[:, ::-2], nv.array(divisor)[:, ::2]
    first, second = data[:, ::-2], divisor[:, ::2]
    if reverse:
        a, b, first, second = b, a, second, first
    backing = nv.full((65, 14), -1.0)
    out = backing[:, 1::2]
    assert nv.divide(a, b, out=out) is out
    assert_result(out, np.divide(first, second))
    np.testing.assert_array_equal(np.asarray(backing)[:, ::2], -1.0)


@pytest.mark.parametrize("name", ["bitwise_and", "bitwise_or", "bitwise_xor"])
@pytest.mark.parametrize("step", [-1, -2, 2, 3])
def test_direct_strided_integer_bitwise_output_dispatch(name, step):
    data = np.arange(515, dtype=np.int64) - 257
    source = nv.array(data)[::step]
    out = nv.empty(source.shape, dtype=int)
    assert getattr(nv, name)(source, 17, out=out) is out
    assert_result(out, getattr(np, name)(data[::step], 17))


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("bounds", ["scalar", "array", "lower", "upper"])
def test_strided_clip_types_and_bound_forms(dtype, bounds):
    data = (np.arange(33 * 14).reshape(33, 14) % 13 - 6).astype(dtype)
    source = nv.array(data)[:, ::-2]
    view = data[:, ::-2]
    if bounds == "scalar":
        lo, hi = (0, 2) if dtype is bool else (-3, 2)
    else:
        lo = np.full(view.shape, False if dtype is bool else -3, dtype=dtype)
        hi = np.full(view.shape, True if dtype is bool else 2, dtype=dtype)
        if bounds == "upper":
            lo = None
        if bounds == "lower":
            hi = None

    def operand(v):
        return (
            nv.array(np.repeat(v, 2, axis=1))[:, ::2]
            if isinstance(v, np.ndarray)
            else v
        )

    expected = np.clip(view, lo, hi)
    actual = nv.clip(source, operand(lo), operand(hi))
    assert_result(actual, expected)
    out = nv.empty(
        expected.shape, dtype={"b": bool, "i": int, "f": float}[expected.dtype.kind]
    )
    assert nv.clip(source, operand(lo), operand(hi), out=out) is out
    assert_result(out, expected)


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
@pytest.mark.parametrize("reverse", [False, True])
def test_large_predicate_dispatch(name, reverse):
    data = np.resize(np.array([0.0, -0.0, 1.5, -3.5, np.inf, -np.inf, np.nan]), 32769)
    source = nv.array(data)
    if reverse:
        source, data = source[::-1], data[::-1]
    out = nv.empty(data.shape, dtype=bool)
    assert getattr(nv, name)(source, out=out) is out
    assert_result(out, getattr(np, name)(data))


def test_reversed_logical_xor_and_self_extrema():
    data = np.resize(np.array([0.0, -0.0, np.nan, np.inf, -np.inf, 5.5, -3.0]), 513)
    other = np.roll(data, 3)
    a, b = nv.array(data), nv.array(other)
    out = nv.empty(data.shape, dtype=bool)
    assert nv.logical_xor(a[::-1], b[::-1], out=out) is out
    assert_result(out, np.logical_xor(data[::-1], other[::-1]))
    for name in ("minimum", "maximum", "fmin", "fmax"):
        assert_result(getattr(nv, name)(a, a), getattr(np, name)(data, data))
    positive = nv.array(np.linspace(0.125, 2.5, 513))
    np.testing.assert_allclose(nv.arctan2(positive, positive), np.pi / 4, rtol=1e-15)


@pytest.mark.parametrize("mode", ["scalar-left", "scalar-right", "paired", "periodic"])
@pytest.mark.parametrize("reuse", [False, True])
def test_vector_power_scalar_lanes_and_periodic_cache(mode, reuse):
    size = 1025
    bases = np.linspace(1.125, 3.75, size)
    exponents = np.resize(np.array([0.23, 0.75, 1.0, 0.5, -0.75, 2.0, 1.25]), size)
    if mode == "periodic":
        bases = np.resize(np.array([1.25, 1.75, 2.25, 3.25, 4.125]), size)
        exponents = np.linspace(0.125, 1.875, size)
    if mode == "scalar-right":
        bases[3] = 1.0
    a = 1.375 if mode == "scalar-left" else nv.array(bases)
    b = 0.375 if mode == "scalar-right" else nv.array(exponents)
    with nv.vector_math(False):
        expected = np.asarray(nv.power(a, b)).copy()
    out = nv.empty(expected.shape) if reuse else None
    with nv.vector_math(True):
        actual = nv.power(a, b, out=out)
        if reuse:
            assert actual is out
        np.testing.assert_array_max_ulp(np.asarray(actual), expected, maxulp=4)


@pytest.mark.parametrize("dtype", [bool, int, float])
def test_reverse_flat_assignment_and_boolean_repeat_counts(dtype):
    values = (np.arange(65 * 3).reshape(65, 3) % 7 - 3).astype(dtype)
    backing = nv.empty(values.shape, dtype=dtype)
    backing[::-1, ::-1] = nv.array(values)
    assert_result(backing, values[::-1, ::-1])
    counts = np.arange(65) % 3 != 0
    assert_result(
        nv.repeat(nv.array(values), nv.array(counts), axis=0),
        np.repeat(values, counts, axis=0),
    )


def test_broadcast_shape_protocol_and_reversed_subclass():
    class Derived(nv.nvarray):
        pass

    source = Derived(7, dtype=int)
    source[:] = nv.arange(7, dtype=int)
    assert list(reversed(source)) == list(range(6, -1, -1))
    assert nv.broadcast_shapes([np.int64(2), np.int64(1)], np.int64(3)) == (2, 3)
    with pytest.raises(ValueError):
        nv.broadcast_shapes([np.int64(-1)])
    first, second = nv.broadcast_arrays(nv.array([[1], [2]]), nv.array([4, 5, 6]))
    assert_result(first, np.array([[1, 1, 1], [2, 2, 2]]))
    assert_result(second, np.array([[4, 5, 6], [4, 5, 6]]))
    with pytest.raises((ValueError, TypeError, BufferError)):
        first[0, 0] = 9
    coords = nv.unravel_index(nv.array([0, 5, 7]), [np.int64(2), np.int64(4)])
    for actual, expected in zip(
        coords, np.unravel_index([0, 5, 7], (2, 4)), strict=True
    ):
        assert_result(actual, expected)


@pytest.mark.parametrize("dtype", [int, bool])
@pytest.mark.parametrize("step", [1, 2])
def test_count_nonzero_packed_rows_and_flattened_adjacent(dtype, step):
    values = (np.arange(17 * 65).reshape(17, 65) % 5 - 2).astype(dtype)
    packed = nv.array(values)
    stepped = nv.array(np.repeat(values, step, axis=1))[:, ::step]
    assert_result(nv.count_nonzero(packed, axis=1), np.count_nonzero(values, axis=1))
    assert_result(nv.count_nonzero(stepped, axis=0), np.count_nonzero(values, axis=0))


@pytest.mark.parametrize("side", ["left", "right"])
def test_searchsorted_contiguous_sorted_float_queries(side):
    values = np.sort(np.resize(np.linspace(-4.0, 5.0, 71), 129))
    queries = np.linspace(-5.0, 6.0, 257)
    assert_result(
        nv.searchsorted(nv.array(values), nv.array(queries), side=side),
        np.searchsorted(values, queries, side=side),
    )


def test_interpolation_ordered_nonuniform_table_128():
    points = 1 + np.linspace(0, 1, 128) ** 4
    values = (np.arange(128) % 17).astype(float)
    queries = np.linspace(0.9, 2.1, 513)[::-1]
    result = nv.interp(nv.array(queries), nv.array(points), nv.array(values))
    np.testing.assert_allclose(
        result, np.interp(queries, points, values), rtol=2e-15, atol=1e-15
    )


@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("indices", [False, True])
@pytest.mark.parametrize("step", [1, 2])
@pytest.mark.parametrize("columns", [34, 36])
def test_sort16_columns_typed_dispatch(dtype, indices, step, columns):
    data = (np.arange(16 * columns).reshape(16, columns) * 43 % 1021 + 1).astype(dtype)
    source = nv.array(np.repeat(data, step, axis=1))[:, ::step]
    name = "argsort" if indices else "sort"
    result = getattr(nv, name)(source, axis=0, kind="stable")
    assert_result(result, getattr(np, name)(data, axis=0, kind="stable"))


@pytest.mark.parametrize("name", ["minimum", "maximum"])
def test_reversed_integer_extrema_output_and_invert(name):
    a = np.arange(513, dtype=np.int64) - 257
    b = np.resize(np.array([2, -30, 47], dtype=np.int64), a.size)
    na, nb = nv.array(a)[::-1], nv.array(b)[::-1]
    out = nv.empty(a.shape, dtype=int)
    assert getattr(nv, name)(na, nb, out=out) is out
    assert_result(out, getattr(np, name)(a[::-1], b[::-1]))
    assert_result(nv.invert(na), np.invert(a[::-1]))
    for operation in ("bitwise_and", "bitwise_or", "bitwise_xor"):
        assert_result(
            getattr(nv, operation)(nv.array(a), nv.array(b)),
            getattr(np, operation)(a, b),
        )
        assert getattr(nv, operation)(na, 17, out=out) is out
        assert_result(out, getattr(np, operation)(a[::-1], 17))


@pytest.mark.parametrize("dtype", [int, bool])
@pytest.mark.parametrize("target_dtype", [int, bool])
@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
def test_cumulative_transposed_grouped_and_flattened(dtype, target_dtype, name):
    data = (np.arange(17 * 33).reshape(17, 33) % 3 - 1).astype(dtype)
    source = nv.array(data.T.copy()).T
    operation = getattr(nv, name)
    for axis in (0, None):
        expected = getattr(np, name)(data, dtype=target_dtype, axis=axis)
        assert_result(operation(source, axis=axis, dtype=target_dtype), expected)
        out = nv.empty(expected.shape, dtype=target_dtype)
        assert operation(source, dtype=target_dtype, axis=axis, out=out) is out
        assert_result(out, expected)


@pytest.mark.parametrize(
    "left_dtype,right_dtype", [(int, int), (int, float), (float, int)]
)
def test_division_sequence_inputs_reach_generic_output(left_dtype, right_dtype):
    left = (np.arange(65 * 3).reshape(65, 3) % 7 + 1).astype(left_dtype)
    right = np.array([2, 3, 4], dtype=right_dtype)
    out = nv.empty(left.shape)
    assert nv.divide(left.tolist(), right.tolist(), out=out) is out
    assert_result(out, np.divide(left, right))


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_concatenate_casted_bool_and_strided_inputs(dtype):
    data = (np.arange(51).reshape(17, 3) % 3 - 1).astype(dtype)
    source = nv.array(data)[::-1]
    expected = np.concatenate((data[::-1], data[::-1]), dtype=bool, casting="unsafe")
    assert_result(
        nv.concatenate((source, source), dtype=bool, casting="unsafe"), expected
    )


def test_product_leading_zero_and_vecdot_distinct_input():
    data = np.resize(np.array([1.0, -1.0, -2.0, 2.0]), 1025)
    data[0] = -0.0
    expected = np.prod(data)
    actual = nv.prod(nv.array(data))
    assert actual == expected and np.signbit(actual) == np.signbit(expected)
    a = np.arange(1.0, 514.0) / 8
    b = (np.arange(513, dtype=float) % 17 - 8) / 4
    np.testing.assert_array_equal(nv.vecdot(nv.array(a), nv.array(b)), np.sum(a * b))


def test_reversed_integer_comparison_tail_and_boolean_multiply():
    for size in (8, 9, 24, 25, 41):
        a = np.arange(size, dtype=np.int64) - 11
        b = np.resize(np.array([0, 1, -2], dtype=np.int64), size)
        na, nb = nv.array(a)[::-1], nv.array(b)[::-1]
        assert_result(nv.not_equal(na, nb), np.not_equal(a[::-1], b[::-1]))
        assert_result(
            nv.multiply(nv.array(a.astype(bool))[::-1], nv.array(b.astype(bool))[::-1]),
            np.multiply(a[::-1].astype(bool), b[::-1].astype(bool)),
        )


def test_clip_boolean_scalar_bounds_and_repeat_guard():
    values = np.resize(np.array([True, False, True]), (65, 8))
    source = nv.array(values)[:, ::-2]
    for low, high in ((False, True), (True, True), (False, False)):
        assert_result(nv.clip(source, low, high), np.clip(values[:, ::-2], low, high))
    assert_result(nv.any(nv.array(np.repeat(np.zeros(129), 2))[::2]), np.asarray(False))


@pytest.mark.parametrize("step", [1, -1, 2])
def test_axis_zero_integer_sum_column_width_and_steps(step):
    data = np.arange(65 * 258, dtype=np.int64).reshape(65, 258) % 17 - 8
    source = nv.array(data)[:, ::step]
    assert_result(nv.sum(source, axis=0), np.sum(data[:, ::step], axis=0))


@pytest.mark.parametrize(
    "name", ["sin", "cos", "arcsin", "arctan", "exp", "expm1", "log1p"]
)
@pytest.mark.parametrize("size", [64, 96, 129])
def test_vector_math_zero_lanes_and_short_blocks(name, size):
    data = np.linspace(0.0625, 0.875, size)
    data[3], data[-3] = 0.0, -0.0
    data[11] = -0.625
    source = nv.array(data)
    operation = getattr(nv, name)
    with nv.vector_math(False):
        expected = np.asarray(operation(source)).copy()
    with nv.vector_math(True):
        actual = operation(source)
        np.testing.assert_array_max_ulp(actual, expected, maxulp=4)
        assert_result(
            np.signbit(np.asarray(actual)[expected == 0]),
            np.signbit(expected[expected == 0]),
        )


@pytest.mark.parametrize("name", ["add", "multiply"])
@pytest.mark.parametrize("width", [7, 8, 16])
@pytest.mark.parametrize("shared", [False, True])
def test_mirrored_add_paired_nan_payload_fallback(name, width, shared):
    data = np.arange(33 * width, dtype=float).reshape(33, width)
    bits = data.view(np.uint64)
    bits[0, 5] = 0x7FF8000000001111
    bits[-1, 5] = 0xFFF8000000002222
    bits[2, -1] = 0x7FF8000000003333
    bits[-3, -1] = 0xFFF8000000004444
    source = nv.array(data)
    other = source[::-1] if shared else nv.array(data)[::-1]
    operation = getattr(nv, name)
    result = operation(source, other)
    expected = operation(nv.array(data), nv.array(data[::-1].copy()))
    paired = np.isnan(data) & np.isnan(data[::-1])
    # Both NaNs here are quiet. Use the original left operand's bits as
    # the oracle, so even a compiler-reordered scalar reference cannot
    # conceal a change in operand precedence.
    np.testing.assert_array_equal(
        np.asarray(expected).view(np.uint64)[paired], bits[paired]
    )
    np.testing.assert_array_equal(
        np.asarray(result).view(np.uint64), np.asarray(expected).view(np.uint64)
    )
    out = nv.empty(source.shape)
    assert operation(source, other, out=out) is out
    np.testing.assert_array_equal(
        np.asarray(out).view(np.uint64), np.asarray(expected).view(np.uint64)
    )


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
def test_parallel_predicate_repeated_calls(name):
    data = np.resize(np.array([0.0, -0.0, np.inf, -np.inf, np.nan, -17.0, 2.0]), 131073)
    source = nv.array(data)
    a = nv.empty(data.shape, dtype=bool)
    operation = getattr(nv, name)
    for reverse in (False, True):
        view = source[::-1] if reverse else source
        reference = getattr(np, name)(data[::-1] if reverse else data)
        for _ in range(12):
            assert operation(view, out=a) is a
            assert_result(a, reference)


@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
def test_boolean_default_integer_cumulative_layouts(name):
    raw = np.arange(33 * 17).reshape(33, 17) % 3 != 0
    for view, source in (
        (raw, nv.array(raw)),
        (raw[:, ::-1], nv.array(raw)[:, ::-1]),
        (raw, nv.array(raw.T.copy()).T),
    ):
        for axis in (None, 0, 1):
            assert_result(
                getattr(nv, name)(source, axis=axis), getattr(np, name)(view, axis=axis)
            )


@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("shape", [(129,), (33, 7)])
@pytest.mark.parametrize("reuse", [False, True])
def test_singleton_half_power_matches_scalar_provider(dtype, shape, reuse):
    data = (np.arange(np.prod(shape)).reshape(shape) % 11 - 5).astype(dtype)
    source = nv.array(data)
    exponent = nv.array([0.5]).reshape((1,) * len(shape))
    for a in (source, source[..., ::-1]):
        with pytest.warns(RuntimeWarning):
            expected = nv.power(a, 0.5)
        out = nv.empty(a.shape) if reuse else None
        with pytest.warns(RuntimeWarning):
            actual = nv.power(a, exponent, out=out)
        if reuse:
            assert actual is out
        np.testing.assert_array_equal(
            np.asarray(actual).view(np.uint64), np.asarray(expected).view(np.uint64)
        )


@pytest.mark.parametrize("step", [1, -1, 2])
def test_wide_integer_descending_sort_fallback(step):
    data = np.random.default_rng(517).integers(-(1 << 50), 1 << 50, (5, 94))
    reference = data[:, ::step]
    source = nv.array(data)[:, ::step]
    assert_result(
        nv.sort(source, descending=True), np.sort(reference, axis=-1)[:, ::-1]
    )


@pytest.mark.parametrize("name", ["argmin", "argmax"])
@pytest.mark.parametrize("step", [1, -1])
def test_adjacent_integer_argextreme_ties(name, step):
    data = np.resize(np.array([8, -20, 4, 99, 0], dtype=np.int64), 129)
    reference = data[::step]
    source = nv.array(data)[::step]
    assert getattr(nv, name)(source) == getattr(np, name)(reference)


def test_mixed_concatenate_boolean_strided_cast():
    raw = np.arange(66).reshape(6, 11)
    a, b = raw[:, ::-2] % 2 == 0, raw[:, ::-2] % 3
    a_nv, b_nv = nv.array(raw % 2 == 0)[:, ::-2], nv.array(raw % 3)[:, ::-2]
    assert_result(
        nv.concatenate([a_nv, b_nv], axis=1, dtype=bool, casting="unsafe"),
        np.concatenate([a, b], axis=1, dtype=bool, casting="unsafe"),
    )


@pytest.mark.parametrize(
    "name", ["sin", "cos", "tan", "exp", "expm1", "log1p", "arcsin"]
)
def test_reverse_nonperiodic_vector_math(name):
    data = np.linspace(0.0625, 0.875, 1024)
    source = nv.array(data)[::-1]
    with nv.vector_math(False):
        expected = np.asarray(getattr(nv, name)(source)).copy()
    with nv.vector_math(True):
        result = getattr(nv, name)(source)
    np.testing.assert_array_max_ulp(result, expected, maxulp=4)


@pytest.mark.parametrize("name", ["amin", "amax"])
def test_arm64_extrema_nondefault_fpcr(name):
    import ctypes
    import platform
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("uses glibc AArch64 fenv_t")
    fenv = ctypes.CDLL(None)
    saved = (ctypes.c_uint32 * 2)()
    assert fenv.fegetenv(ctypes.byref(saved)) == 0
    mode = (ctypes.c_uint32 * 2)(saved[0] | (1 << 24), saved[1])
    data = np.resize(np.array([1.0, -4.0, 3.0, 11.0, 0.0]), 129)
    source = nv.array(data)
    expected = getattr(np, name)(data)
    try:
        assert fenv.fesetenv(ctypes.byref(mode)) == 0
        actual = getattr(nv, name)(source)
        assert actual == expected
    finally:
        assert fenv.fesetenv(ctypes.byref(saved)) == 0


def test_negative_decimal_round_blocks():
    data = np.resize(np.array([12.0, -15.0, 19.0, 45.0, -55.0, 99.0]), 129)
    assert_result(nv.round(nv.array(data), -1), np.round(data, -1))


@pytest.mark.parametrize("mode", ["raise", "wrap", "clip"])
def test_take_boolean_column_indices(mode):
    data = np.arange(33 * 7, dtype=np.int64).reshape(33, 7)
    indices = np.array([True, False, True, True, False])
    actual = nv.take(nv.array(data), nv.array(indices), axis=1, mode=mode)
    assert_result(actual, np.take(data, indices.astype(np.int64), axis=1, mode=mode))


@pytest.mark.parametrize("order", ["C", "F"])
def test_unravel_scalar_index_protocol(order):
    class ScalarIndex:
        shape = ()

        def __iter__(self):
            yield 20

    assert nv.unravel_index(ScalarIndex(), (3, 4, 5), order=order) == np.unravel_index(
        20, (3, 4, 5), order=order
    )


def test_parallel_worker_rounding_and_postfork_reuse():
    import subprocess
    import sys
    import platform
    import textwrap

    if sys.platform not in ("linux", "darwin") or platform.machine() not in (
        "aarch64",
        "arm64",
    ):
        pytest.skip("uses AArch64 floating-point rounding controls")
    program = textwrap.dedent("""
        import ctypes
        import os
        import numpy as np
        import nvarray as nv

        env = ctypes.CDLL(None)
        original = env.fegetround()
        a = nv.full((131073,), 1.0)
        b = nv.full(a.shape, 2.0 ** -53)
        out = nv.empty(a.shape)
        up = np.nextafter(1.0, 2.0)

        def check(rounding, expected):
            assert env.fesetround(rounding) == 0
            for _ in range(16):
                assert nv.add(a, b, out=out) is out
                assert np.all(np.asarray(out) == expected)

        try:
            check(0, 1.0)
            check(0x400000, up)
            check(0x800000, 1.0)
            if __import__("sys").platform == "linux":
                child = os.fork()
                if child == 0:
                    check(0, 1.0)
                    raise SystemExit(0)
                pid, status = os.waitpid(child, 0)
                assert pid == child and status == 0
            check(0, 1.0)
        finally:
            env.fesetround(original)
    """)
    subprocess.run([sys.executable, "-c", program], check=True, timeout=30)


def test_parallel_norm_nonperiodic_wide_rows():
    raw = np.random.default_rng(918).uniform(0.125, 2.0, (257, 129))
    packed = nv.array(raw)
    stepped = nv.array(np.repeat(raw, 2, axis=1))[:, ::2]
    with nv.vector_math(False):
        expected = np.asarray(nv.linalg.norm(stepped, ord=2.5, axis=1)).copy()
        for _ in range(16):
            assert_result(nv.linalg.norm(packed, ord=2.5, axis=1), expected)


@pytest.mark.parametrize("name", ["bitwise_and", "bitwise_or", "bitwise_xor"])
@pytest.mark.parametrize("length", [33, 127])
def test_short_reversed_scalar_bitwise(name, length):
    data = np.arange(length, dtype=np.int64) * 143 - 315
    a = nv.array(data)[::-1]
    out = nv.empty(a.shape, dtype=int)
    assert getattr(nv, name)(a, 73, out=out) is out
    assert_result(out, getattr(np, name)(data[::-1], 73))


def test_mirrored_add_reversed_inner_step():
    data = np.arange(33 * 10, dtype=float).reshape(33, 10)
    a = nv.array(data)[::-1, ::-1]
    assert_result(nv.add(a, a[::-1]), data[::-1, ::-1] + data[:, ::-1])


@pytest.mark.parametrize("size", [68, 96, 128])
@pytest.mark.parametrize("name", ["sin", "log"])
def test_vector_sin_positive_contiguous_short_domain(size, name):
    source = nv.array(np.linspace(0.125, 0.875, size))
    with nv.vector_math(False):
        expected = np.asarray(getattr(nv, name)(source)).copy()
    with nv.vector_math(True):
        np.testing.assert_array_max_ulp(getattr(nv, name)(source), expected, maxulp=4)


def test_logical_xor_contiguous_reuse_deferred():
    a = np.resize(np.array([0.0, -0.0, 2.0, -3.0, np.inf, np.nan]), 513)
    b = np.roll(a, 2)
    out = nv.empty(a.shape, dtype=bool)
    assert nv.logical_xor(nv.array(a), nv.array(b), out=out) is out
    assert_result(out, np.logical_xor(a, b))


@pytest.mark.parametrize("size", [31, 32, 33, 625])
def test_random_boolean_batch_boundary(size):
    nv.random.seed(837)
    expected = [nv.random.randint(0, 2, dtype=bool) for _ in range(size)]
    nv.random.seed(837)
    actual = nv.random.randint(0, 2, size=size, dtype=bool)
    assert_result(actual, np.array(expected, dtype=bool))


def test_interp_shared_identity_table_and_late_rejection():
    values = np.linspace(1.0, 5.0, 128)
    table = nv.array(values)
    for late in (False, True):
        queries = np.linspace(1.125, 4.875, values.size)
        if late:
            queries[-1] = 6.0
        assert_result(
            nv.interp(nv.array(queries), table, table),
            np.interp(queries, values, values),
        )


def test_reversed_vecdot_native_product_tree():
    values = np.arange(513, dtype=float) % 19 - 9
    others = np.arange(513, dtype=float) % 11 - 5
    assert nv.vecdot(nv.array(values)[::-1], nv.array(others)[::-1]) == np.vecdot(
        values[::-1], others[::-1]
    )


def test_reversed_rint_native_blocks():
    data = (np.arange(513, dtype=float) - 257) / 2
    assert_result(nv.rint(nv.array(data)[::-1]), np.rint(data[::-1]))


@pytest.mark.parametrize(
    "name", ["log", "log10", "log2", "arcsinh", "sinh", "tan", "arctan"]
)
@pytest.mark.parametrize("reverse", [False, True])
def test_vector_math_reversed_and_mixed_exact_lanes(name, reverse):
    data = np.linspace(0.125, 0.875, 128)
    if name in ("log", "log10", "log2"):
        data[3], data[-3], data[11] = 1.0, 2.0, 0.5
    else:
        data[3], data[-3], data[11] = 0.0, -0.0, 2.0**-24
    source = nv.array(data)
    if reverse:
        source = source[::-1]
    with nv.vector_math(False):
        expected = np.asarray(getattr(nv, name)(source)).copy()
    with nv.vector_math(True):
        actual = getattr(nv, name)(source)
    np.testing.assert_array_max_ulp(actual, expected, maxulp=4)
    assert_result(
        np.signbit(np.asarray(actual)[expected == 0]),
        np.signbit(expected[expected == 0]),
    )


@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("reuse", [False, True])
def test_vector_atan2_scalar_and_array_domains(reverse, reuse):
    source = nv.array(np.linspace(0.125, 2.875, 128))
    if reverse:
        source = source[::-1]
    other = nv.array(np.linspace(0.25, 3.125, 128))
    for a, b in ((source, 0.75), (0.75, source), (source, other)):
        with nv.vector_math(False):
            expected = np.asarray(nv.arctan2(a, b)).copy()
        with nv.vector_math(True):
            out = nv.empty(source.shape) if reuse else None
            actual = nv.arctan2(a, b, out=out)
            if reuse:
                assert actual is out
            np.testing.assert_array_max_ulp(actual, expected, maxulp=4)


@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("reuse", [False, True])
def test_reflected_integer_remainder_dispatch(reverse, reuse):
    data = np.arange(1, 130, dtype=np.int64)
    data[::2] *= -1
    source = nv.array(data)
    if reverse:
        data, source = data[::-1], source[::-1]
    out = nv.empty(source.shape, dtype=int) if reuse else None
    actual = nv.remainder(117, source, out=out)
    if reuse:
        assert actual is out
    assert_result(actual, np.remainder(117, data))


def test_parallel_worker_subtract_output():
    left = np.linspace(-4.0, 3.0, 131073)
    right = np.linspace(2.0, -5.0, left.size)
    a, b = nv.array(left), nv.array(right)
    out = nv.empty(a.shape)
    for _ in range(4):
        assert nv.subtract(a, b, out=out) is out
        assert_result(out, np.subtract(left, right))


@pytest.mark.parametrize("dtype", [float, int])
def test_where_both_reverse_condition_forward(dtype):
    a = np.arange(129, dtype=dtype) - 64
    b = np.roll(a, 17)
    mask = np.arange(a.size) % 3 != 0
    assert_result(
        nv.where(nv.array(mask), nv.array(a)[::-1], nv.array(b)[::-1]),
        np.where(mask, a[::-1], b[::-1]),
    )


@pytest.mark.parametrize("name", ["sin", "cos", "tan", "arcsin", "arccos", "arctan"])
@pytest.mark.parametrize("reverse", [False, True])
def test_vector_trig_shared_domain_with_signed_zeros(name, reverse):
    data = (
        np.linspace(1.125, 1.375, 128)
        if name == "tan"
        else np.linspace(0.125, 0.875, 128)
    )
    data[3], data[-3] = 0.0, -0.0
    source = nv.array(data)[:: -1 if reverse else 1]
    with nv.vector_math(False):
        expected = np.asarray(getattr(nv, name)(source)).copy()
    with nv.vector_math(True):
        result = getattr(nv, name)(source)
    np.testing.assert_array_max_ulp(result, expected, maxulp=4)
    assert_result(
        np.signbit(np.asarray(result)[expected == 0]),
        np.signbit(expected[expected == 0]),
    )


@pytest.mark.parametrize("size", [33, 128])
@pytest.mark.parametrize("reverse", [False, True])
def test_vector_log_outside_shared_provider_domain(size, reverse):
    data = np.linspace(0.125, 0.875, size)
    data[-3], data[3] = 2048.0, 1.0
    source = nv.array(data)[:: -1 if reverse else 1]
    with nv.vector_math(False):
        expected = np.asarray(nv.log(source)).copy()
    with nv.vector_math(True):
        np.testing.assert_array_max_ulp(nv.log(source), expected, maxulp=4)


@pytest.mark.parametrize("name", ["log1p", "exp", "expm1"])
def test_vector_math_reversed_tiny_and_zero_lanes(name):
    data = np.linspace(0.125, 0.875, 128)
    data[3], data[-3], data[11] = 0.0, -0.0, 2.0**-24
    source = nv.array(data)[::-1]
    with nv.vector_math(False):
        expected = np.asarray(getattr(nv, name)(source)).copy()
    with nv.vector_math(True):
        np.testing.assert_array_max_ulp(getattr(nv, name)(source), expected, maxulp=4)


def test_vector_atan2_with_zero_lane_and_ordinary_pairs():
    y = np.linspace(0.125, 0.875, 128)
    x = np.linspace(0.75, 1.875, 128)
    y[3] = 0.0
    a, b = nv.array(y), nv.array(x)
    with nv.vector_math(False):
        expected = np.asarray(nv.arctan2(a, b)).copy()
    with nv.vector_math(True):
        np.testing.assert_array_max_ulp(nv.arctan2(a, b), expected, maxulp=4)


def test_vector_log1p_reverse_system_provider_fallback():
    source = nv.array(np.linspace(-0.95, -0.2, 33))[::-1]
    with nv.vector_math(False):
        expected = np.asarray(nv.log1p(source)).copy()
    with nv.vector_math(True):
        np.testing.assert_array_max_ulp(nv.log1p(source), expected, maxulp=4)


def test_apple_integer_assignment_directed_rounding():
    import ctypes
    import platform
    import sys

    if sys.platform != "darwin" or platform.machine() != "arm64":
        pytest.skip("uses Apple ARM64 floating-point control")
    data = np.resize(
        np.array([1, -1, 2**53 + 1, -(2**53 + 1), 2**63 - 1], dtype=np.int64), (17, 8)
    )
    source = nv.array(data)
    expected = data.astype(np.float64)
    target = nv.empty(data.shape)
    env = ctypes.CDLL(None)
    saved = (ctypes.c_uint64 * 8)()
    assert env.fegetenv(ctypes.byref(saved)) == 0
    try:
        assert env.fesetround(0x400000) == 0
        target[:, :] = source
        assert_result(target, expected)
    finally:
        assert env.fesetenv(ctypes.byref(saved)) == 0


@pytest.mark.parametrize("operation", [nv.add, nv.multiply])
@pytest.mark.parametrize("size", [2, 3, 4, 8, 127, 128, 129, 192, 1024, 4096, 4097])
@pytest.mark.parametrize("singleton", [False, True])
def test_quiet_nan_operand_priority(operation, size, singleton):
    # Signaling NaNs trigger a different replay path. Keep these quiet.
    left_bits = np.arange(size, dtype=np.uint64) + np.uint64(0x7FF8000000010000)
    right_bits = np.arange(1 if singleton else size, dtype=np.uint64) + np.uint64(
        0xFFF8000000020000
    )
    if singleton:
        left_bits = left_bits[:, None]
        right_bits = right_bits[:, None]
    for a, b in ((left_bits, right_bits), (right_bits, left_bits)):
        args = nv.array(a.view(float)), nv.array(b.view(float))
        expected = np.broadcast_to(a, left_bits.shape)
        allocated = operation(*args)
        np.testing.assert_array_equal(np.asarray(allocated).view(np.uint64), expected)
        target = nv.empty(left_bits.shape)
        assert operation(*args, out=target) is target
        np.testing.assert_array_equal(np.asarray(target).view(np.uint64), expected)
