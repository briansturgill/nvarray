"""Check agreed API additions and their argument interactions."""

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("name", ["var", "std"])
@pytest.mark.parametrize("axis", [None, 0, -1])
@pytest.mark.parametrize("correction", [0, 1, 0.5])
@pytest.mark.parametrize("keepdims", [False, True])
def test_correction(name, axis, correction, keepdims):
    values = np.arange(12.0).reshape(3, 4)[:, ::-1]
    result = getattr(nv, name)(
        nv.array(values.tolist()), axis=axis, correction=correction, keepdims=keepdims
    )
    expected = getattr(np, name)(
        values, axis=axis, correction=correction, keepdims=keepdims
    )
    np.testing.assert_allclose(result, expected)


@pytest.mark.parametrize("name", ["var", "std"])
def test_correction_errors_and_empty(name):
    function = getattr(nv, name)
    with pytest.raises(ValueError):
        function([1, 2], ddof=0, correction=1)
    with pytest.raises((TypeError, ValueError)):
        function([1, 2], correction="bad")
    with pytest.warns(RuntimeWarning):
        assert np.isnan(function([], correction=1))


@pytest.mark.parametrize("name", ["zeros_like", "ones_like", "empty_like", "full_like"])
@pytest.mark.parametrize("shape", [(2, 3), (0, 2), 5, ()])
@pytest.mark.parametrize("dtype", [None, float, int, bool])
def test_like_shape(name, shape, dtype):
    source = nv.array([1, 2], dtype=int)
    args = (source, 3) if name == "full_like" else (source,)
    result = getattr(nv, name)(*args, shape=shape, dtype=dtype)
    ref = getattr(np, name)(
        np.array([1, 2]),
        *([3] if name == "full_like" else []),
        shape=shape,
        dtype=dtype,
    )
    assert np.shape(result) == np.shape(ref)
    if name != "empty_like":
        np.testing.assert_array_equal(result, ref)
    if shape != ():
        assert result.dtype is (int if dtype is None else dtype)
        assert source.tolist() == [1, 2]


@pytest.mark.parametrize("name", ["zeros_like", "ones_like", "empty_like", "full_like"])
def test_like_shape_errors(name):
    function = getattr(nv, name)
    args = ([1], 3) if name == "full_like" else ([1],)
    for shape in [(-1,), (1, 1, 1, 1, 1), (1.5,)]:
        with pytest.raises((ValueError, TypeError)):
            function(*args, shape=shape)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("axis", [0, -1])
@pytest.mark.parametrize("n", [0, 1, 2, 5])
@pytest.mark.parametrize("boundaries", ["prepend", "append", "both", "arrays"])
def test_diff_boundaries(dtype, axis, n, boundaries):
    values = np.arange(12).reshape(3, 4).astype(dtype)[:, ::-1]
    a = nv.array(values.tolist(), dtype=dtype)
    options = {"prepend": 1} if boundaries == "prepend" else {"append": 0}
    if boundaries == "both":
        options = {"prepend": 1, "append": 0}
    if boundaries == "arrays":
        shape = list(values.shape)
        shape[axis] = 2
        options = {
            "prepend": np.ones(shape, dtype=dtype).tolist(),
            "append": np.zeros(shape, dtype=dtype).tolist(),
        }
    np.testing.assert_array_equal(
        nv.diff(a, n=n, axis=axis, **options),
        np.diff(values, n=n, axis=axis, **options),
    )
    if n == 0:
        assert nv.diff(a, n=0, **options) is a


def test_diff_invalid_boundaries():
    for options in [{"prepend": [1, 2]}, {"append": [[1, 2]]}]:
        with pytest.raises(ValueError):
            nv.diff([[1, 2], [3, 4]], axis=1, **options)


@pytest.mark.parametrize(
    "options",
    [
        {"min": 1},
        {"max": 3},
        {"min": 1, "max": 3},
        {"min": [0, 2, 4], "max": 5},
        {"min": 5, "max": 2},
    ],
)
def test_clip_aliases(options):
    source = [[-1, 2, 7], [3, 4, 0]]
    np.testing.assert_array_equal(
        nv.clip(source, **options), np.clip(source, **options)
    )


def test_clip_alias_conflicts():
    for options in [{"minimum_value": 0, "min": 0}, {"maximum_value": 1, "max": 1}]:
        with pytest.raises(TypeError):
            nv.clip([1, 2], **options)
    with pytest.raises(ValueError):
        nv.clip([1, 2])


@pytest.mark.parametrize("factory", [range, list, tuple])
def test_advanced_sequences_read_write(factory):
    values = np.arange(12).reshape(3, 4)
    source = nv.array(values.tolist())
    key = range(2) if factory is range else factory(range(2))
    # A top-level tuple supplies axes. Nest it to use a tuple as an index.
    key = (key, slice(None)) if factory is tuple else key
    expected = values[key]
    np.testing.assert_array_equal(source[key], expected)
    source[key] = -2
    values[key] = -2
    np.testing.assert_array_equal(source, values)


def test_custom_index_sequence():
    from collections import UserList

    source = nv.arange(5)
    assert source[UserList([4, 1])].tolist() == [4, 1]
    source[UserList([4, 1])] = [8, 9]
    assert source.tolist() == [0, 9, 2, 3, 8]
    with pytest.raises((TypeError, IndexError)):
        source[np.array([1, 2])]


@pytest.mark.parametrize(
    "shape,mask_shape",
    [((3, 4), (0,)), ((3, 4), (0, 4)), ((3, 4), (3, 0)), ((0, 4), (0,))],
)
def test_empty_boolean_masks(shape, mask_shape):
    source = nv.zeros(shape)
    mask = nv.zeros(mask_shape, dtype=bool)
    expected = np.zeros(shape)[np.zeros(mask_shape, dtype=bool)]
    np.testing.assert_array_equal(source[mask], expected)
    source[mask] = 9
    assert not np.any(np.asarray(source))


@pytest.mark.parametrize("name", ["cumsum", "cumprod", "prod", "nansum"])
@pytest.mark.parametrize("dtype", [None, float, int, bool])
@pytest.mark.parametrize("axis", [None, 0, -1])
@pytest.mark.parametrize("shape", [(3, 4), (0, 4)])
def test_accumulator_dtypes(name, dtype, axis, shape):
    values = (np.arange(np.prod(shape)).reshape(shape) % 3).astype(float)[:, ::-1]
    source = nv.array(values.tolist()).reshape(shape)
    expected = getattr(np, name)(values, dtype=dtype, axis=axis)
    result = getattr(nv, name)(source, dtype=dtype, axis=axis)
    np.testing.assert_array_equal(result, expected)
    assert np.asarray(result).dtype == np.asarray(expected).dtype


@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
def test_cumulative_invalid_and_overflow(name):
    source = nv.array([2**62, 4, 2], dtype=int)
    np.testing.assert_array_equal(
        getattr(nv, name)(source),
        getattr(np, name)(np.array(source.tolist(), dtype=np.int64)),
    )
    for axis in [2, (0,), 1.5]:
        with pytest.raises((TypeError, ValueError)):
            getattr(nv, name)([1, 2], axis=axis)
    with pytest.raises((TypeError, ValueError)):
        getattr(nv, name)([1, 2], dtype=complex)


def test_nansum_dtype_cleans_before_cast():
    assert nv.nansum([1.5, float("nan"), 3.5], dtype=int) == 4


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_flatten_and_serialization(dtype):
    values = np.arange(24).reshape(2, 3, 4).astype(dtype)[:, ::-1, ::-1]
    source = nv.array(values.tolist(), dtype=dtype)
    flat = source.flatten()
    np.testing.assert_array_equal(flat, values.flatten())
    flat[0] = 0
    np.testing.assert_array_equal(source, values)
    for order in ["C", "F", "A"]:
        assert source.tobytes(order=order) == values.copy().tobytes(order=order)
        assert source.transpose().tobytes(
            order=order
        ) == values.copy().transpose().tobytes(order=order)
    with pytest.raises(ValueError):
        source.tobytes(order="bad")
    assert nv.zeros((0, 3)).flatten().shape == (0,)
    assert nv.zeros((0, 3)).tobytes(order="F") == b""


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("axis", [None, 0, -1])
def test_descending_sort(dtype, axis):
    values = np.array([[2, 1, 2, 0], [0, 3, 1, 3]], dtype=dtype)[:, ::-1]
    source = nv.array(values.tolist(), dtype=dtype)
    expected = np.flip(np.sort(values, axis=axis), axis=0 if axis is None else axis)
    np.testing.assert_array_equal(nv.sort(source, axis=axis, descending=True), expected)
    # Stable indices preserve the original positions within equal-value groups.
    keys = -values.astype(int)
    positions = np.argsort(keys, axis=axis, kind="stable")
    np.testing.assert_array_equal(
        nv.argsort(source, axis=axis, descending=True), positions
    )


def test_descending_nan_stability_and_empty():
    a = [2.0, float("nan"), 2.0, float("nan"), 1.0]
    assert nv.argsort(a, descending=True).tolist() == [1, 3, 0, 2, 4]
    assert nv.sort([], descending=True).shape == (0,)
    with pytest.raises(ValueError):
        nv.sort([1], descending=True, kind="bad")


@pytest.mark.parametrize("name", ["array", "asarray"])
@pytest.mark.parametrize("copy", [None, True, False])
def test_conversion_copy_control(name, copy):
    source = nv.arange(6).reshape(2, 3)[:, ::-1]
    result = getattr(nv, name)(source, copy=copy)
    if copy is True:
        result[0, 0] = 99
        assert source[0, 0] == 2
    else:
        assert result is source
    if copy is False:
        with pytest.raises(ValueError):
            getattr(nv, name)([1, 2], copy=False)
        with pytest.raises(ValueError):
            getattr(nv, name)(source, dtype=float, copy=False)
    else:
        converted = getattr(nv, name)(source, dtype=float, copy=copy)
        assert converted.dtype is float
    with pytest.raises(TypeError):
        getattr(nv, name)(source, copy="bad")


def test_asarray_buffer_copy_policy():
    source = np.arange(6.0)[::-1]
    shared = nv.asarray(source, copy=False)
    shared[0] = 17
    assert source[0] == 17
    copied = nv.asarray(source, copy=True)
    copied[0] = 99
    assert source[0] == 17
    with pytest.raises(ValueError):
        nv.asarray(np.arange(3, dtype=np.float32), copy=False)
    with pytest.raises(ValueError):
        nv.asarray(source, dtype=int, copy=False)
    readonly = memoryview(source).toreadonly()
    assert nv.asarray(readonly, copy=False).readonly
    assert not nv.asarray(readonly, copy=True).readonly


def test_astype_copy_control():
    source = nv.arange(6)[::-1]
    assert source.astype(int, copy=False) is source
    converted = source.astype(float, copy=False)
    converted[0] = 99
    assert source[0] == 5
    assert source.astype(int) is not source
    with pytest.raises(TypeError):
        source.astype(float, copy=None)


@pytest.mark.parametrize("method", [False, True])
def test_reshape_copy_control(method):
    source = nv.arange(6).reshape(2, 3)
    reshape = (lambda a, shape, **kw: a.reshape(shape, **kw)) if method else nv.reshape
    shared = reshape(source, (3, 2), copy=False)
    shared[0, 0] = 17
    assert source[0, 0] == 17
    independent = reshape(source, (3, 2), copy=True)
    independent[0, 0] = 99
    assert source[0, 0] == 17
    with pytest.raises(ValueError):
        reshape(source.T, (6,), copy=False)
    np.testing.assert_array_equal(
        reshape(source.T, (6,), copy=None), np.asarray(source.T).reshape(6)
    )
    with pytest.raises(TypeError):
        reshape(source, (6,), copy="bad")


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_variance_dtype(dtype):
    source = [[1.0, 2.0, 4.0], [2.0, 4.0, 8.0]]
    np.testing.assert_array_equal(
        nv.var(source, axis=1, dtype=dtype), np.var(source, axis=1, dtype=dtype)
    )
    assert np.asarray(nv.var(source, axis=1, dtype=dtype)).dtype == np.dtype(dtype)
    if dtype is float:
        np.testing.assert_allclose(
            nv.std(source, axis=1, dtype=dtype), np.std(source, axis=1, dtype=dtype)
        )
    else:
        with pytest.raises(TypeError):
            nv.std(source, axis=1, dtype=dtype)


def test_method_product_dtype():
    source = nv.array([[1.5, 2.5], [3.5, 4.5]])
    np.testing.assert_array_equal(source.prod(axis=1, dtype=int), [2, 12])


@pytest.mark.parametrize("equal_nan", [False, True])
@pytest.mark.parametrize("axis", [None, 0])
@pytest.mark.parametrize("shape", [(8,), (2, 4)])
def test_unique_equal_nan_options(equal_nan, axis, shape):
    values = np.array([np.nan, 2.0, 1.0, np.nan, 2.0, 0.0, -0.0, np.nan]).reshape(shape)
    source = nv.array(values.tolist())
    actual = nv.unique(
        source,
        axis=axis,
        equal_nan=equal_nan,
        return_index=True,
        return_inverse=True,
        return_counts=True,
    )
    expected = np.unique(
        values,
        axis=axis,
        equal_nan=equal_nan,
        return_index=True,
        return_inverse=True,
        return_counts=True,
    )
    for left, right in zip(actual, expected):
        np.testing.assert_allclose(left, right, equal_nan=True)


@pytest.mark.parametrize("name", ["concatenate", "stack"])
@pytest.mark.parametrize("casting", ["no", "equiv", "safe", "same_kind", "unsafe"])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_assembly_dtype_and_output(name, casting, dtype):
    sources = (np.array([[0.2, 1.2], [2.5, -0.5]]), np.array([[0.0, 0.5], [0.7, 0.9]]))
    arrays = tuple(nv.array(a.tolist()) for a in sources)
    shape = (4, 2) if name == "concatenate" else (2, 2, 2)
    for use_out in [False, True]:
        options = {"casting": casting}
        target = nv.zeros(shape, dtype=dtype)
        numpy_target = np.zeros(shape, dtype=dtype)
        kwargs = {"out": target} if use_out else {"dtype": dtype}
        refkwargs = {"out": numpy_target} if use_out else {"dtype": dtype}
        try:
            expected = getattr(np, name)(sources, **options, **refkwargs)
        except (TypeError, ValueError):
            with pytest.raises((TypeError, ValueError)):
                getattr(nv, name)(arrays, **options, **kwargs)
        else:
            result = getattr(nv, name)(arrays, **options, **kwargs)
            if use_out:
                assert result is target
            np.testing.assert_allclose(result, expected)
    with pytest.raises(TypeError):
        getattr(nv, name)(arrays, out=nv.zeros(shape), dtype=float)


def test_take_output_invalid_indices_leave_destination_unchanged():
    output = nv.full((2, 2), -1, dtype=int)
    source = nv.arange(6).reshape(2, 3)
    assert nv.take(source, [2, 0], axis=1, out=output) is output
    assert output.tolist() == [[2, 0], [5, 3]]
    with pytest.raises(IndexError):
        nv.take(source, [0, 8], axis=1, out=output)
    assert output.tolist() == [[2, 0], [5, 3]]
    with pytest.raises(ValueError):
        nv.take(source, [0], axis=1, out=nv.zeros(2))


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_trace_dtype_and_output(dtype):
    values = np.arange(24).reshape(2, 3, 4).astype(float) / 4
    source = nv.array(values.tolist())
    expected = np.trace(values, axis1=1, axis2=2, offset=1, dtype=dtype)
    output = nv.zeros(4, dtype=dtype)[::2]
    assert (
        nv.trace(source, axis1=1, axis2=2, offset=1, dtype=dtype, out=output) is output
    )
    np.testing.assert_array_equal(output, expected)


@pytest.mark.parametrize("kind", ["bytearray", "memoryview", "array"])
def test_native_index_sequences(kind):
    import array

    keys = {
        "bytearray": bytearray([2, 0]),
        "memoryview": memoryview(array.array("q", [2, 0])),
        "array": array.array("q", [2, 0]),
    }
    key = keys[kind]
    source = nv.arange(6).reshape(3, 2)
    np.testing.assert_array_equal(source[key], np.arange(6).reshape(3, 2)[key])
    source[key] = -1
    assert source.tolist() == [[-1, -1], [2, 3], [-1, -1]]


def test_multidimensional_memoryview_index():
    values = np.array([[2, 0], [1, 2]], dtype=np.int64)
    key = memoryview(values)
    np.testing.assert_array_equal(nv.arange(4)[key], np.arange(4)[key])


@pytest.mark.parametrize("equal_nan", [False, True])
def test_unique_nan_rows_sort_by_later_columns(equal_nan):
    values = [
        [np.nan, 2.0],
        [np.nan, 1.0],
        [1.0, np.nan],
        [1.0, np.nan],
        [np.nan, 2.0],
        [0.0, 1.0],
    ]
    actual = nv.unique(
        values,
        axis=0,
        return_index=True,
        return_inverse=True,
        return_counts=True,
        equal_nan=equal_nan,
    )
    expected = np.unique(
        values,
        axis=0,
        return_index=True,
        return_inverse=True,
        return_counts=True,
        equal_nan=equal_nan,
    )
    for result, reference in zip(actual, expected):
        np.testing.assert_allclose(result, reference, equal_nan=True)


def test_conversion_copy_policy_for_unaligned_buffers():
    storage = bytearray(49)
    source = np.ndarray((3,), dtype=np.float64, buffer=storage, offset=1, strides=(16,))
    source[:] = [1.5, 2.5, 3.5]
    for name in ["array", "asarray"]:
        function = getattr(nv, name)
        result = function(source, copy=None)
        np.testing.assert_array_equal(result, source)
        result[0] = 99
        assert source[0] == 1.5
        with pytest.raises(ValueError):
            function(source, copy=False)


@pytest.mark.parametrize("shape", [(0, 2), (2, 0)])
@pytest.mark.parametrize("dtype", [int, bool, float])
def test_empty_memoryview_index_matches_sequence_rules(shape, dtype):
    values = np.empty(shape, dtype=dtype)
    key = memoryview(values)
    source = nv.arange(6).reshape(2, 3)
    expected = np.arange(6).reshape(2, 3)[key]
    result = source[key]
    np.testing.assert_array_equal(result, expected)
    assert result.shape == expected.shape


def test_four_dimension_byte_order():
    values = np.arange(24).reshape(2, 2, 2, 3)
    source = nv.array(values.tolist())[:, ::-1, :, ::-1]
    expected = values[:, ::-1, :, ::-1]
    for order in ["C", "F", "A"]:
        assert source.tobytes(order=order) == expected.tobytes(order=order)
    np.testing.assert_array_equal(source.flatten(), expected.flatten())


def test_unaligned_memoryview_index_conversion():
    storage = bytearray(33)
    values = np.ndarray((2,), dtype=np.int64, buffer=storage, offset=1, strides=(16,))
    values[:] = [2, 0]
    key = memoryview(values)
    source = nv.arange(12).reshape(3, 4)[:, ::-1]
    np.testing.assert_array_equal(
        source[key], np.arange(12).reshape(3, 4)[:, ::-1][key]
    )
