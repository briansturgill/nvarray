import copy
import ctypes
import math
import operator
import pickle
import sys
import warnings
import weakref

import numpy as np
import pytest
from manifold3d import Manifold

import nvarray as qa
from nvarray._core import _restore_pickled_buffer, _typed_buffer_view


def test_reused_large_storage_preserves_live_views_and_zero_initialization():
    sizes = (9801, 35937, 3 * 35937)
    owners = [qa.full(size, i + 1.0) for i, size in enumerate(sizes)]
    views = [np.asarray(owner[::2]) for owner in owners]
    del owners
    for _ in range(3):
        # Several same-size temporaries coexist in an expression, and
        # subsequently released float storage can also back integer zeros.
        for size, count in zip(sizes, (36, 4, 20), strict=True):
            # Exceed the cache's block count with small blocks and its byte
            # limit with large blocks, while the exported views stay live.
            blocks = [qa.full(size, i + 10.0) for i in range(count)]
            for i, block in enumerate(blocks):
                assert np.all(np.asarray(block) == i + 10.0)
            del block, blocks
            assert np.all(np.asarray(qa.zeros(size, dtype=int)) == 0)
    for i, view in enumerate(views):
        assert np.all(view == i + 1.0)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("protocol", [0, pickle.HIGHEST_PROTOCOL])
def test_pickle_array_round_trip(dtype, protocol):
    contiguous = qa.array([[0, 1, 0], [1, 0, 1]], dtype=dtype)
    for source in (contiguous, contiguous[:, ::-2], qa.zeros((2, 0, 3), dtype=dtype)):
        expected = source.tolist()
        restored = pickle.loads(pickle.dumps(source, protocol=protocol))
        assert isinstance(restored, qa.nvarray)
        assert restored.shape == source.shape
        assert restored.dtype is dtype
        assert restored.tolist() == expected

        if restored.size:
            restored[0, 0] = not restored[0, 0]
            assert source.tolist() == expected


class PickledArray(qa.nvarray):
    """An array subclass with an ordinary attribute."""


class SlottedArray(qa.nvarray):
    """An array subclass whose constructor needs a name."""

    __slots__ = ("name",)

    def __init__(self, name, *dimensions, dtype=float):
        super().__init__(*dimensions, dtype=dtype)
        self.name = name


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("shape", [(3,), (2, 3), (2, 0, 3), (2, 1, 2, 2)])
@pytest.mark.parametrize("protocol", range(pickle.HIGHEST_PROTOCOL + 1))
def test_pickle_keeps_subclass_and_attributes(dtype, shape, protocol):
    plain = PickledArray(*shape, dtype=dtype)
    slotted = SlottedArray("kept", *shape, dtype=dtype)
    plain.name = "kept"
    for source in (plain, slotted):
        source[...] = 1
        restored = pickle.loads(pickle.dumps(source, protocol=protocol))
        assert type(restored) is type(source)
        assert restored.name == "kept"
        assert restored.shape == shape
        assert restored.dtype is dtype
        assert restored.tolist() == source.tolist()
        assert not restored.readonly


def test_pickle_subclass_that_refers_to_itself():
    source = PickledArray(3)
    source.itself = source
    restored = pickle.loads(pickle.dumps(source))
    assert restored.itself is restored


@pytest.mark.parametrize("duplicate", [copy.copy, copy.deepcopy])
def test_copy_module_keeps_subclass_and_copies_values(duplicate):
    source = PickledArray(3)
    source.names = ["a"]
    result = duplicate(source)
    assert type(result) is PickledArray
    assert result.names == ["a"]
    assert (result.names is source.names) is (duplicate is copy.copy)
    result[0] = 5
    assert source.tolist() == [0.0, 0.0, 0.0]


@pytest.mark.parametrize("direction", [iter, reversed])
def test_pickle_subclass_iterator(direction):
    source = PickledArray(3)
    source[:] = (1, 2, 3)
    iterator = direction(source)
    next(iterator)
    expected = [2.0, 3.0] if direction is iter else [2.0, 1.0]
    assert list(pickle.loads(pickle.dumps(iterator))) == expected


def test_pickle_subclass_rejects_other_classes():
    restore, args, _ = PickledArray(3).__reduce__()
    with pytest.raises(TypeError, match="subclass of nvarray"):
        restore(list, *args[1:])


def test_pickle_buffer_accepts_legacy_builtin_dtype():
    data = np.array([1, -2, 3], dtype=np.int64)
    result = _restore_pickled_buffer(data.shape, int, data.tobytes(), sys.byteorder)
    assert result.dtype is int
    np.testing.assert_array_equal(result, data)


@pytest.mark.parametrize("shape", [(0, 3), (3, 0), (1, 3), (4, 5)])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_new_2d_results_preserve_layout(shape, dtype):
    source = qa.zeros(shape, dtype=dtype)
    result = qa.empty_like(source)
    result[:] = source
    width = 1 if dtype is bool else 8
    assert result.shape == shape
    assert result.strides == (shape[1] * width, width)
    assert memoryview(result).shape == shape
    assert result.tolist() == source.tolist()


def test_new_2d_result_size_overflow_and_empty_dimension():
    with pytest.raises(OverflowError, match="array is too large"):
        qa.empty((sys.maxsize // 2 + 1, 2), dtype=bool)
    result = qa.empty((0, sys.maxsize), dtype=bool)
    assert result.shape == (0, sys.maxsize)
    assert result.strides == (sys.maxsize, 1)


@pytest.mark.parametrize("stop", [-7, 0, 1, 3, 1024])
@pytest.mark.parametrize("dtype", [None, int])
def test_arange_single_integer_stop(stop, dtype):
    result = qa.arange(stop, dtype=dtype)
    assert result.dtype is int
    np.testing.assert_array_equal(result.tolist(), np.arange(stop, dtype=int))


@pytest.mark.parametrize(
    ("source_dtype", "target_dtype"),
    [
        (int, float),
        (float, int),
        (int, bool),
        (float, bool),
        (bool, float),
        (bool, int),
    ],
)
def test_astype_2d_strided_rows(source_dtype, target_dtype):
    values = (np.arange(30).reshape(5, 6) % 7 - 3).astype(source_dtype)
    actual = qa.array(values).T[::-1, ::2]
    expected = values.T[::-1, ::2].astype(target_dtype)
    result = actual.astype(target_dtype)
    assert result.dtype is target_dtype
    np.testing.assert_array_equal(result.tolist(), expected)


def test_astype_integer_fallback_preserves_rounding_and_flags():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    values = [[1, -(2**53), 2**53 + 1], [2**63 - 1, -(2**63), 17]]
    vector = qa.array(values)[:, ::-1]
    expected_values = [row[::-1] for row in values]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(lambda: vector.astype(float)) == run(
                lambda: qa.array([[float(x) for x in row] for row in expected_values])
            )
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    ("dtype", "value"),
    [(float, 2.5), (int, 7), (bool, True)],
)
def test_native_storage_and_three_dimensional_indexing(dtype, value):
    a = qa.nvarray(2, 3, 4, dtype=dtype)
    a[1, 2, 3] = value
    assert a.shape == (2, 3, 4)
    element = a[1, 2, 3]
    assert type(element) is dtype
    assert element == value


def test_four_dimensional_arrays_and_operations():
    data = np.arange(120, dtype=np.float64).reshape(2, 3, 4, 5)
    a = qa.array(data.tolist())
    assert a.shape == data.shape
    assert a[1, 2, 3, 4] == data[1, 2, 3, 4]
    np.testing.assert_array_equal(a.T.tolist(), data.T)
    np.testing.assert_array_equal(a[:, ::-1, :, 1:].tolist(), data[:, ::-1, :, 1:])
    np.testing.assert_array_equal((a + 3).tolist(), data + 3)
    np.testing.assert_array_equal(
        (a + qa.array([1, 2, 3, 4, 5])).tolist(), data + [1, 2, 3, 4, 5]
    )
    np.testing.assert_array_equal(a.sum(axis=2).tolist(), data.sum(axis=2))
    np.testing.assert_array_equal(
        a.reshape(5, 4, 3, 2).tolist(), data.reshape(5, 4, 3, 2)
    )
    np.testing.assert_array_equal(
        qa.dot(a, qa.ones(5)).tolist(), np.dot(data, np.ones(5))
    )
    np.testing.assert_array_equal(
        qa.dot(a, qa.ones((5, 2))).tolist(), np.dot(data, np.ones((5, 2)))
    )
    with pytest.raises(ValueError, match="four dimensions"):
        qa.dot(a, qa.ones((2, 5, 2)))
    indices = qa.ix_([0, 1], [1], [2], [3, 4])
    expected_indices = np.ix_([0, 1], [1], [2], [3, 4])
    np.testing.assert_array_equal(a[indices].tolist(), data[expected_indices])
    a[1, 1, :, 1:3] = 9
    data[1, 1, :, 1:3] = 9
    np.testing.assert_array_equal(a.tolist(), data)
    empty = qa.zeros((2, 0, 3, 4))
    assert empty.shape == (2, 0, 3, 4)
    assert empty[:, :, ::-1].tolist() == [[], []]
    with pytest.raises(IndexError, match="four dimensions"):
        _ = a[None]
    with pytest.raises(ValueError, match="four dimensions"):
        qa.stack([a])


def test_slices_and_transpose_share_storage():
    a = qa.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    a[:, ::-1][0, 0] = 9.0
    assert a[0, 2] == 9.0
    a.T[1, 1] = 8.0
    assert a.tolist() == [[1.0, 2.0, 9.0], [4.0, 8.0, 6.0]]


def test_overlapping_assignment_and_copy():
    a = qa.array([1, 2, 3, 4])
    a[1:] = a[:-1]
    copy = a.copy()
    a[0] = 9
    assert a.tolist() == [9, 1, 2, 3]
    assert copy.tolist() == [1, 1, 2, 3]
    assert copy.tobytes() == np.array([1, 1, 2, 3], dtype=np.int64).tobytes()


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_copy_contiguous_and_strided_four_dimensional_views(dtype):
    source = np.arange(2 * 3 * 4 * 8, dtype=np.int64).astype(dtype).reshape(2, 3, 4, 8)
    actual = qa.array(source, dtype=dtype)
    for selection in (
        (slice(None), slice(None), slice(None), slice(None)),
        (
            slice(None, None, -1),
            slice(None),
            slice(None, None, 2),
            slice(None, None, 2),
        ),
        (slice(None), slice(None, None, -1), slice(None), slice(None, None, -1)),
        (slice(None, None, -1),) * 4,
        (slice(None), slice(None, None, 2), slice(None), slice(None, None, 3)),
        (slice(0, 0), slice(None), slice(None), slice(None)),
    ):
        view = actual[selection]
        result = view.copy()
        assert result.shape == source[selection].shape
        assert result.dtype is dtype
        assert result.tobytes() == source[selection].tobytes()
        assert view.tobytes() == result.tobytes()
        assert qa.array(source[selection], dtype=dtype).tobytes() == result.tobytes()
        if result.size:
            snapshot = view.tobytes()
            first = result[0, 0, 0, 0]
            result[0, 0, 0, 0] = dtype(0 if first != 0 else 1)
            assert view.tobytes() == snapshot


def test_copy_readonly_buffer_preserves_bits_and_is_independent():
    bits = np.resize(
        np.array(
            [0x8000000000000000, 0x7FF8000000000000, 0x7FF8000000000000],
            dtype=np.uint64,
        ),
        35,
    )
    view = _typed_buffer_view(bits.view(np.float64))[::-1]
    copy = view.copy()
    assert not copy.readonly
    assert copy.tobytes() == bits[::-1].tobytes()
    assert view.astype(float).tobytes() == copy.tobytes()
    bits[:] = 0
    assert copy.tobytes() != bits[::-1].tobytes()


def test_ravel_preserves_canonical_view_and_noncanonical_copy_semantics():
    source = qa.array([[1, 2, 3], [4, 5, 6]])
    contiguous = source[1:].ravel()
    contiguous[0] = 9
    assert source[1, 0] == 9
    noncontiguous = source[:, ::-1].ravel()
    noncontiguous[0] = 7
    assert source[0, 2] == 3
    assert source[:0].ravel().shape == (0,)

    original = np.arange(6.0).reshape(2, 1, 3)
    readonly = _typed_buffer_view(original)
    canonical = readonly.ravel()
    singleton_reversed = readonly[:, ::-1, :].ravel()
    assert canonical.readonly
    assert not singleton_reversed.readonly
    original[0, 0, 0] = 17
    assert canonical[0] == 17
    assert singleton_reversed[0] == 0


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_ravel_one_dimensional_views_and_strided_copies(dtype):
    source = qa.array([0, 1, 0, 1, 0, 1], dtype=dtype)
    contiguous = source[1:5].ravel()
    assert contiguous is not source
    assert contiguous.shape == (4,)
    assert contiguous.strides == (1 if dtype is bool else 8,)
    contiguous[0] = dtype(0)
    assert source[1] == dtype(0)
    strided = source[::2].ravel()
    assert strided.shape == (3,)
    strided[0] = dtype(1)
    assert source[0] == dtype(0)
    assert source[0:0:2].ravel().shape == (0,)


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_tobytes_matches_numpy_for_contiguous_and_strided_views(dtype):
    source = np.arange(24, dtype=np.int64).astype(dtype).reshape(4, 6)
    actual = qa.array(source, dtype=dtype)
    for key in (
        (slice(None), slice(None)),
        (slice(1, 3), slice(None)),
        (slice(None), slice(1, 5)),
        (slice(None, None, -1), slice(None, None, 2)),
        (slice(2, 2), slice(None)),
        (slice(1, 2), slice(None, None, -1)),
    ):
        result = actual[key].tobytes()
        assert type(result) is bytes
        assert result == source[key].tobytes()
    assert actual.T.tobytes() == source.T.tobytes()
    assert qa.zeros(0, dtype=dtype)[::-1].tobytes() == b""


def test_tobytes_readonly_buffer_preserves_bits_and_returns_copy():
    bits = np.array(
        [0x8000000000000000, 0x7FF8000000000000, 0x3FF0000000000000], dtype=np.uint64
    )
    source = bits.view(np.float64)
    view = _typed_buffer_view(source)
    for selection in (slice(None), slice(1, None), slice(None, None, -1), slice(0, 0)):
        assert view[selection].tobytes() == source[selection].tobytes()
    result = view.tobytes()
    bits[0] = 0
    assert result != source.tobytes()


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_tobytes_strided_four_dimensional_views(dtype):
    source = np.arange(2 * 3 * 4 * 8, dtype=np.int64).astype(dtype).reshape(2, 3, 4, 8)
    actual = qa.array(source, dtype=dtype)
    for selection in (
        (
            slice(None, None, -1),
            slice(None),
            slice(None, None, 2),
            slice(None, None, 2),
        ),
        (slice(None), slice(None, None, -1), slice(None), slice(None, None, -1)),
        (slice(None), slice(None, None, 2), slice(None), slice(None, None, 3)),
        (slice(None, None, -1), slice(None), slice(None), slice(None)),
    ):
        assert actual[selection].tobytes() == source[selection].tobytes()
        assert actual[selection].T.tobytes() == source[selection].T.tobytes()


def test_tobytes_broadcast_readonly_buffer_preserves_bits_and_snapshot():
    bits = np.array([0x8000000000000000, 0x7FF8000000000000], dtype=np.uint64)
    source = np.broadcast_to(bits.view(np.float64), (3, 2))
    actual = _typed_buffer_view(source)
    result = actual[::-1, ::-1].tobytes()
    assert result == source[::-1, ::-1].tobytes()
    bits[:] = 0
    assert result != source[::-1, ::-1].tobytes()


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("size", [0, 1, 2, 3, 4])
def test_small_storage_view_lifetime_and_copy(dtype, size):
    values = [dtype(x) for x in (-4, 0, 2, 7)[:size]]
    source = qa.zeros((1, size), dtype=dtype)
    assert source.tolist() == [[dtype(0)] * size]
    if size:
        source[0] = values
    view = source[0][::-1]
    copy = source.copy()
    del source
    assert view.tolist() == values[::-1]
    assert copy.tolist() == [values]
    if size:
        view[0] = dtype(0)
        assert view[0] == dtype(0)
        assert copy[0].tolist() == values


@pytest.mark.parametrize("size", [0, 3, 1024])
def test_views_and_exports_keep_backing_when_owner_is_reinitialized(size):
    source = qa.zeros(size)
    view = source[::-1]
    export = memoryview(source)
    numpy_export = np.asarray(source)

    with pytest.raises(OverflowError, match="array is too large"):
        source.__init__(sys.maxsize)
    assert source.shape == (size,)

    source.__init__(2)
    second_view = source[:]
    source.__init__(4)
    assert source.shape == (4,)
    assert second_view.tolist() == [0.0, 0.0]
    del source

    assert view.shape == (size,)
    assert len(export) == len(numpy_export) == size
    if size:
        view[0] = 17.0
        assert export[-1] == numpy_export[-1] == 17.0
    export.release()
    del view
    if size:
        assert numpy_export[-1] == 17.0


@pytest.mark.parametrize("size", [0, 3, 1024])
def test_frombuffer_bytes_pins_readonly_storage_across_reinitialization(size):
    expected = np.arange(size, dtype=np.float64)
    source = qa.frombuffer(expected.tobytes())
    view = source[::-1]
    export = memoryview(source)
    numpy_export = np.asarray(view)

    source.__init__(2)
    del source

    assert export.readonly
    assert export.tobytes() == expected.tobytes()
    assert view.tolist() == expected[::-1].tolist()
    export.release()
    del view
    np.testing.assert_array_equal(numpy_export, expected[::-1])
    assert not numpy_export.flags.writeable


@pytest.mark.parametrize("size", [0, 3, 1024])
@pytest.mark.parametrize("offset", [0, 8])
def test_frombuffer_bytearray_retains_export_across_reinitialization(size, offset):
    values = np.arange(size + offset // 8, dtype=np.float64)
    data = bytearray(values.tobytes())
    source = (
        qa.frombuffer(data, count=size, offset=offset)
        if offset
        else qa.frombuffer(data)
    )
    assert source.tobytes() == values[offset // 8 :].tobytes()
    view = source[::-1]
    export = memoryview(source)
    numpy_export = np.asarray(view)

    source.__init__(2)
    del source

    assert not export.readonly
    if size:
        view[0] = 47.25
        assert export[-1] == numpy_export[0] == 47.25
    with pytest.raises(BufferError):
        data.extend(b"x")
    export.release()
    del view
    with pytest.raises(BufferError):
        data.extend(b"x")
    del numpy_export
    data.extend(b"x")
    assert data[-1:] == b"x"


@pytest.mark.parametrize(
    "options, message",
    [
        ({}, "multiple of element size"),
        ({"offset": 10}, "offset must be non-negative"),
        ({"count": 2}, "smaller than requested size"),
        ({"count": 1, "offset": 1}, "must be aligned"),
    ],
)
def test_frombuffer_bytearray_releases_invalid_export(options, message):
    data = bytearray(9)
    with pytest.raises(ValueError, match=message):
        qa.frombuffer(data, **options)
    data.extend(b"x")


@pytest.mark.parametrize("foreign", [False, True])
@pytest.mark.parametrize("shape", [(4, 5), (4, 2, 3), (4, 1, 2, 3)])
@pytest.mark.parametrize("step", [1, -1])
def test_indexed_sibling_layout_survives_parent_reinitialization(shape, foreign, step):
    size = math.prod(shape)
    selection = (slice(None),) * (len(shape) - 1) + (slice(None, None, step),)
    expected = np.arange(size, dtype=float).reshape(shape)[selection]
    expected_strides = expected.strides
    expected_values = expected.tolist()
    exporter = weakref.ref(expected)
    if foreign:
        parent = _typed_buffer_view(expected)
    else:
        parent = qa.arange(size, dtype=float).reshape(shape)[selection]

    first, last = parent[0], parent[-1]
    export = memoryview(parent)
    parent.__init__(4, 7)
    del expected

    assert parent[-1].shape == (7,)
    assert first.tolist() == expected_values[0]
    assert last.tolist() == expected_values[-1]
    assert first.strides == last.strides == expected_strides[1:]
    assert export.shape == shape
    assert export.strides == expected_strides
    assert export.tolist() == expected_values
    if foreign:
        assert exporter() is not None
        del first, last
        assert exporter() is not None
        export.release()
        assert exporter() is None


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("size", [3, 4])
def test_small_storage_overlapping_assignment(dtype, size):
    values = [dtype(x) for x in (1, 0, 1, 0)[:size]]
    source = qa.array(values, dtype=dtype)
    source[1:] = source[:-1]
    assert source.tolist() == values[:1] + values[:-1]


@pytest.mark.parametrize("size", [0, 1, 2, 3, 4])
def test_small_external_buffer_and_copy_have_independent_lifetimes(size):
    source = np.arange(size, dtype=np.float64)
    reference = weakref.ref(source)
    imported = _typed_buffer_view(source)
    view = imported[::-1]
    copy = imported.copy()
    del source, imported
    assert reference() is not None
    assert view.readonly
    assert view.tolist() == list(reversed(copy.tolist()))
    del view
    assert reference() is None
    if size:
        copy[0] = 42.0
        assert copy[0] == 42.0


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("size", [1, 2, 3, 4])
@pytest.mark.parametrize("readonly", [False, True])
def test_asarray_small_numpy_buffer_indexing_and_lifetime(dtype, size, readonly):
    source = np.array([0, 1, 0, 1][:size], dtype=dtype)
    if readonly:
        source.flags.writeable = False
    reference = weakref.ref(source)
    imported = qa.asarray(source)
    view = imported[::-1]
    expected = source.tolist()[::-1]

    assert view.readonly == readonly
    assert [view[i] for i in range(size)] == expected
    assert view[-1] == expected[-1]
    for index in (size, -size - 1):
        with pytest.raises(IndexError):
            _ = view[index]

    if readonly:
        with pytest.raises(ValueError, match="read-only"):
            view[0] = dtype(1)
    else:
        replacement = dtype(0 if expected[0] else 1)
        view[0] = replacement
        expected[0] = replacement
        assert source[-1] == replacement

    del source, imported
    assert reference() is not None
    assert [view[i] for i in range(size)] == expected
    if not readonly:
        view[-1] = dtype(1)
        assert reference()[0] == dtype(1)
    del view
    assert reference() is None


def test_asarray_misaligned_typed_buffer_sharing_and_copy_fallback():
    source = np.ndarray((4, 3), dtype=np.float64, buffer=bytearray(97), offset=1)
    source[:] = np.arange(12).reshape(4, 3)
    view = memoryview(source[::-1, ::-1])
    with pytest.raises(ValueError, match="requires a copy"):
        qa.asarray(view, copy=False)
    result = qa.asarray(view)
    np.testing.assert_array_equal(result.tolist(), source[::-1, ::-1])
    result[0, 0] = -1
    assert source[-1, -1] == 11


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_inline_storage_survives_numpy_buffer_round_trip(dtype):
    source = qa.array([0, 1, 0], dtype=dtype)
    exported = np.asarray(source)
    imported = qa.asarray(exported[::-1])
    del source, exported

    assert [imported[i] for i in range(3)] == [dtype(0), dtype(1), dtype(0)]
    imported[-1] = dtype(1)
    assert imported.tolist() == [dtype(0), dtype(1), dtype(1)]
    surviving_export = np.asarray(imported)
    del imported
    assert surviving_export.tolist() == [dtype(0), dtype(1), dtype(1)]
    surviving_export[0] = dtype(1)
    assert surviving_export.tolist() == [dtype(1), dtype(1), dtype(1)]


@pytest.mark.parametrize("shape", [(7,), (5, 7), (4, 5, 7), (3, 4, 5, 7)])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("layout", ["C", "strided", "read-only", "broadcast", "empty"])
def test_numpy_ndarray_interchange_all_dimensions(shape, dtype, layout):
    values = np.arange(math.prod(shape)).reshape(shape)
    source = (values % 3 != 0) if dtype is bool else values.astype(dtype)
    if layout == "strided":
        source = source.T[(slice(None, None, -2),) * source.ndim]
    elif layout == "read-only":
        source.setflags(write=False)
    elif layout == "broadcast":
        source = np.broadcast_to(source[:1], shape)
    elif layout == "empty":
        source = source[:0]

    shared = qa.asarray(source, copy=False)
    assert shared.shape == source.shape
    assert shared.strides == source.strides
    assert shared.readonly == (not source.flags.writeable)
    copied = qa.array(source)
    forced = qa.asarray(source, copy=True)
    assert not copied.readonly
    assert not forced.readonly
    assert copied.dtype is dtype
    assert forced.dtype is dtype
    assert np.asarray(copied).flags.c_contiguous
    assert np.asarray(forced).flags.c_contiguous
    exported = np.asarray(shared, copy=False)
    np.testing.assert_array_equal(exported, source)
    np.testing.assert_array_equal(np.asarray(copied), source)
    np.testing.assert_array_equal(np.asarray(forced), source)
    if source.size:
        assert np.shares_memory(exported, source)
        assert not np.shares_memory(np.asarray(copied), source)
        assert not np.shares_memory(np.asarray(forced), source)
        if source.flags.writeable:
            exported.flat[0] = dtype(0)
            assert source.flat[0] == dtype(0)
            key = (0,) * source.ndim
            shared[key] = dtype(1)
            assert source.flat[0] == exported.flat[0] == dtype(1)


@pytest.mark.parametrize("shape", [(79,), (9, 11), (3, 5, 7), (2, 3, 5, 7)])
@pytest.mark.parametrize(
    "source_dtype,target_dtype",
    [
        (float, int),
        (int, float),
        (int, bool),
        (bool, int),
        (bool, float),
    ],
)
def test_numpy_dtype_changing_import_remains_independent(
    shape, source_dtype, target_dtype
):
    values = np.arange(math.prod(shape)).reshape(shape) - 4
    if source_dtype is float:
        values = values + 0.25
    values = values.astype(source_dtype)
    reversed_axes = (slice(None, None, -1),) * values.ndim
    for source in (values, values[reversed_axes], np.asfortranarray(values)):
        actual = qa.asarray(source, dtype=target_dtype, copy=True)
        expected = np.array(source, dtype=target_dtype, order="C")
        np.testing.assert_array_equal(actual, expected)
        assert actual.dtype is target_dtype
        assert np.asarray(actual).flags.c_contiguous
        assert not np.shares_memory(np.asarray(actual), source)


@pytest.mark.parametrize("source_dtype", ["f4", "i4", "u2", ">f4", ">f8", ">i8"])
def test_numpy_narrow_and_byteswapped_import(source_dtype):
    if source_dtype.startswith(">"):
        source_dtype = np.dtype(source_dtype[1:]).newbyteorder("S")
    source = np.arange(120, dtype=source_dtype).reshape(2, 3, 4, 5)
    dtype = float if source.dtype.kind == "f" else int
    for view in (source, np.asfortranarray(source), source[::-1, :, ::2, ::-1]):
        result = qa.asarray(view)
        actual = np.asarray(result)
        np.testing.assert_array_equal(actual, view)
        assert result.dtype is dtype
        assert actual.flags.c_contiguous
        assert not np.shares_memory(actual, view)
        with pytest.raises(ValueError, match="copy"):
            qa.asarray(view, copy=False)
        np.testing.assert_array_equal(
            qa.asarray(view, dtype=int), view.astype(np.int64)
        )


def test_numpy_wide_integer_import_rounds_like_python():
    signed = np.array([2**53 + 1, 2**53 + 3, 2**63 - 1, -(2**63)], dtype=np.int64)
    unsigned = np.array([2**53 + 1, 2**63 + 1, 2**64 - 1], dtype=np.uint64)
    for source in (signed, signed[::-1], qa.asarray(signed), unsigned, unsigned[::-1]):
        result = qa.asarray(source, dtype=float)
        assert result.tolist() == [float(value) for value in source.tolist()]
    with pytest.raises(OverflowError):
        qa.asarray(unsigned, dtype=int)


@pytest.mark.parametrize(
    "value,error",
    [
        (np.nan, ValueError),
        (np.inf, OverflowError),
        (-np.inf, OverflowError),
        (float(1 << 63), OverflowError),
    ],
)
def test_numpy_float_to_integer_import_preserves_conversion_errors(value, error):
    with pytest.raises(error):
        qa.array(np.array([1.25, value]), dtype=int)
    values = np.full((9, 11), 1.25)
    values[0, 0] = value
    for source in (values[::-1, ::-1], np.asfortranarray(values)):
        with pytest.raises(error):
            qa.array(source, dtype=int)


def test_numpy_copy_handles_misalignment_and_noncanonical_booleans():
    source = np.ndarray((3, 4, 5), dtype=np.float64, buffer=bytearray(481), offset=1)
    source[:] = np.arange(60).reshape(source.shape)
    with pytest.raises(ValueError, match="requires a copy"):
        qa.asarray(source, copy=False)
    np.testing.assert_array_equal(np.asarray(qa.array(source[::-1])), source[::-1])
    raw = np.array([0, 2, 255, 1], dtype=np.uint8)
    np.testing.assert_array_equal(
        np.asarray(qa.array(raw.view(np.bool_)[::-1])).view(np.uint8), [1, 1, 1, 0]
    )


def test_copy_numeric_memoryview_and_shaped_scalar():
    source = np.arange(24, dtype=np.float32).reshape(2, 3, 4)[:, :, ::-1]
    copied = qa.asarray(memoryview(source), dtype=float, copy=True)
    np.testing.assert_array_equal(copied, source)
    assert not np.shares_memory(np.asarray(copied), source)
    assert qa.array(np.array(3, dtype=np.int32)) == 3
    assert qa.array(np.array(3, dtype=np.int32)).__class__ is int


def test_copy_half_precision_buffer_preserves_signed_zero_and_subnormal_values():
    source = np.array([0x8000, 0x0001, 0x3C00, 0xBE00], dtype=np.uint16).view(
        np.float16
    )
    for view in (source, source[::-1], source.astype(source.dtype.newbyteorder("S"))):
        copied = np.asarray(qa.array(memoryview(view)))
        np.testing.assert_array_equal(
            copied.view(np.uint64), view.astype(np.float64).view(np.uint64)
        )


def test_repeat_reads_strided_integer_counts():
    counts = np.array([2, -9, 1, -9, 0], dtype=np.int64)[::-2]
    swapped = counts.astype(counts.dtype.newbyteorder("S"))
    unaligned = np.ndarray(
        counts.shape,
        dtype=counts.dtype,
        buffer=bytearray(counts.nbytes + 1),
        offset=1,
    )
    unaligned[:] = counts
    for source in (counts, qa.asarray(counts), memoryview(counts), swapped, unaligned):
        np.testing.assert_array_equal(qa.repeat([3, 5, 7], source), [5, 7, 7])
    with pytest.raises(ValueError, match="repeats may not be negative"):
        qa.repeat([3, 5, 7], np.array([0, -1, 2], dtype=np.int64))


@pytest.mark.parametrize("shape", [(13, 15), (5, 4, 9), (3, 4, 5, 7)])
def test_fortran_word_copy_preserves_unaligned_bits_and_odd_tails(shape):
    width = np.dtype(np.uint64).itemsize
    raw = np.ndarray(
        shape,
        dtype=np.uint64,
        buffer=bytearray(math.prod(shape) * width + 1),
        offset=1,
        order="F",
    )
    raw.flat[:] = np.arange(raw.size, dtype=np.uint64) ^ np.uint64(0x3FF0000000000123)
    copied = qa.array(raw.view(np.float64))
    assert copied.shape == shape
    assert np.asarray(copied).flags.c_contiguous
    np.testing.assert_array_equal(np.asarray(copied).view(np.uint64), raw)
    native = qa.asarray(np.array(raw, order="F").view(np.float64), copy=False)
    assert native.tobytes() == raw.tobytes(order="C")


def test_reused_storage_releases_exporters_and_resets_owned_state():
    for _ in range(24):
        source = np.array([1.0, 2.0, 3.0])
        reference = weakref.ref(source)
        imported = _typed_buffer_view(source)
        view = imported[::-1]
        del source, imported
        assert reference() is not None
        assert view.tolist() == [3.0, 2.0, 1.0]
        del view
        assert reference() is None

        owned = qa.zeros(3)
        assert not owned.readonly
        assert owned.tolist() == [0.0, 0.0, 0.0]
        owned[0] = 4.0
        assert owned[0] == 4.0
        del owned


def test_nvarray_subclass_cycle_can_be_collected():
    import gc

    class Derived(qa.nvarray):
        pass

    value = Derived(3)
    value.cycle = value
    reference = weakref.ref(value)
    del value
    gc.collect()
    assert reference() is None
    assert qa.zeros(3).tolist() == [0.0, 0.0, 0.0]


def test_typed_buffer_view_views_properties_and_copies_positions():
    source = np.arange(20, dtype=np.float64).reshape(4, 5)
    properties = _typed_buffer_view(source)
    positions = properties[:, :3]
    assert properties.readonly and positions.readonly
    assert positions.shape == (4, 3)
    assert positions.strides == (40, 8)
    source[1, 1] = 100
    assert positions[1, 1] == 100
    compact = positions.copy()
    assert not compact.readonly
    assert compact.strides == (24, 8)
    source[1, 1] = 200
    compact[0, 0] = -1
    assert compact[1, 1] == 100
    assert source[0, 0] == 0


def test_typed_buffer_view_manifold_mesh_positions():
    mesh = Manifold.cube().set_properties(2, lambda pos, old: [11.0, 22.0]).to_mesh64()
    expected = mesh.vert_properties[:, :3].copy()
    view = _typed_buffer_view(mesh.vert_properties)
    assert view.shape == (len(expected), 5)
    assert view.readonly
    del mesh
    positions = view[:, :3].copy()
    assert positions.shape == expected.shape
    assert positions.strides == (24, 8)
    assert not positions.readonly
    np.testing.assert_array_equal(positions.tolist(), expected)


def test_typed_buffer_view_accepts_native_ctypes_double():
    source = (ctypes.c_double * 2)(1.0, 2.0)
    view = _typed_buffer_view(source)
    source[1] = 3.0
    assert view.tolist() == [1.0, 3.0]


@pytest.mark.parametrize(
    "selection",
    [
        lambda a: a[:, :3],
        lambda a: a[::-1, ::-2],
        lambda a: a.T,
        lambda a: np.broadcast_to(a[:1, :1], (3, 5)),
        lambda a: a[:0],
    ],
)
def test_typed_buffer_view_preserves_strides_and_lifetime(selection):
    source = np.arange(20, dtype=np.float64).reshape(4, 5)
    selected = selection(source)
    reference = selected.copy()
    source_ref = weakref.ref(selected)
    view = _typed_buffer_view(selected)
    expected_strides = selected.strides
    del selected, source
    assert source_ref() is not None
    assert view.shape == reference.shape
    assert view.strides == expected_strides
    assert view.tolist() == reference.tolist()
    assert view.copy().tolist() == reference.tolist()
    derived = view[:]
    del view
    assert source_ref() is not None
    assert derived.tolist() == reference.tolist()
    del derived
    assert source_ref() is None


def test_typed_buffer_view_rejects_all_writes():
    source = np.arange(10, dtype=np.float64).reshape(2, 5)
    source.flags.writeable = False
    view = _typed_buffer_view(source)
    with pytest.raises(ValueError, match="read-only"):
        view[0, 0] = 2
    with pytest.raises(ValueError, match="read-only"):
        view[:, :] = 2
    with pytest.raises(ValueError, match="read-only"):
        view[[0]] = 2
    with pytest.raises(ValueError, match="read-only"):
        view.T[0] = 2
    with pytest.raises(ValueError, match="read-only"):
        view += 1
    with pytest.raises(ValueError, match="read-only"):
        view -= 1
    with pytest.raises(ValueError, match="read-only"):
        view *= 2
    with pytest.raises(ValueError, match="read-only"):
        view /= 2
    with pytest.raises(ValueError, match="read-only"):
        qa.add(view, 1, out=view)
    with pytest.raises(ValueError, match="read-only"):
        qa.negative(view, out=view)
    with pytest.raises(ValueError, match="read-only"):
        qa.divide(view, 1, out=view)


def test_typed_buffer_view_rejects_incompatible_buffers():
    nonnative = ">f8" if sys.byteorder == "little" else "<f8"
    for data in (np.arange(4, dtype=np.int64), np.arange(4, dtype=nonnative)):
        with pytest.raises(TypeError, match="native float64"):
            _typed_buffer_view(data)
    with pytest.raises(ValueError, match="one to four dimensions"):
        _typed_buffer_view(np.array(1.0))
    with pytest.raises(ValueError, match="aligned"):
        _typed_buffer_view(
            np.ndarray((2,), dtype=np.float64, buffer=bytearray(17), offset=1)
        )
    with pytest.raises(ValueError, match="strides"):
        _typed_buffer_view(
            np.ndarray((2,), dtype=np.float64, buffer=bytearray(17), strides=(9,))
        )
    data = bytearray(8)
    with pytest.raises(TypeError, match="native float64"):
        _typed_buffer_view(data)
    data.extend(b"x")


def test_reject_invalid_shapes_and_indices():
    with pytest.raises(ValueError):
        qa.nvarray(2, 3, 4, 5, 6)
    with pytest.raises(ValueError):
        qa.array([[1], [2, 3]])
    a = qa.nvarray(2, 3)
    with pytest.raises(IndexError):
        _ = a[2, 0]
    with pytest.raises(IndexError):
        _ = a[0, 0, 0]


def test_empty_and_reversed_slices():
    a = qa.array([1.0, 2.0, 3.0])
    assert a[0:0].tolist() == []
    assert a[::-1].tolist() == [3.0, 2.0, 1.0]
    empty = qa.array(np.empty((0, 3), dtype=np.int64))
    assert empty.shape == (0, 3)
    assert empty.dtype is int


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("advanced", [False, True])
@pytest.mark.parametrize("case", range(7))
def test_multidimensional_index_get_and_set_match_numpy(dtype, advanced, case):
    values = np.arange(60).reshape(3, 4, 5)
    values = values % 3 == 0 if dtype is bool else (values - 17).astype(dtype)
    expected_base = values.copy()
    actual_base = qa.array(values.tolist(), dtype=dtype)
    expected = expected_base[::-1, ::-1, ::2]
    actual = actual_base[::-1, ::-1, ::2]
    basic = [
        (slice(None, None, -1), slice(3, None, -2), slice(None, None, -1)),
        (None, Ellipsis, 1),
        (1, Ellipsis, slice(None, None, -1)),
        (slice(2, 0), slice(None), slice(None)),
        (slice(None), 1, slice(None, None, 2)),
        (Ellipsis,),
        (-1, slice(None, None, -1), None),
    ]
    fancy = [
        ([0, 2], slice(1, None, 2), [2, 0]),
        (slice(None), [0, 2], Ellipsis, [1, 0]),
        ([[-1], [0]], [[0, 2]], slice(None)),
        ([True, False, True], slice(None, None, -1), 1),
        (slice(None), [3, 0, 3], slice(None, None, -1)),
        ([], slice(None), slice(None)),
        (qa.array([2, 0]), qa.array([1, 3]), slice(None)),
    ]
    key = (fancy if advanced else basic)[case]
    numpy_key = tuple(
        np.array(part.tolist()) if isinstance(part, qa.nvarray) else part
        for part in key
    )
    result = actual[key]
    reference = expected[numpy_key]
    assert result.shape == reference.shape
    assert result.dtype is dtype
    np.testing.assert_array_equal(result.tolist(), reference.tolist())

    replacement = np.arange(reference.size).reshape(reference.shape)
    replacement = (
        replacement % 2 == 0 if dtype is bool else (replacement + 71).astype(dtype)
    )
    actual[key] = qa.array(replacement, dtype=dtype)
    expected[numpy_key] = replacement
    np.testing.assert_array_equal(actual_base.tolist(), expected_base)

    if result.size:
        result[(0,) * result.ndim] = dtype(0 if result[(0,) * result.ndim] else 1)
        if advanced:
            np.testing.assert_array_equal(actual_base.tolist(), expected_base)
        else:
            assert actual[key][(0,) * result.ndim] == result[(0,) * result.ndim]


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_multidimensional_boolean_masks_and_repeated_scatter(dtype):
    values = np.arange(24).reshape(2, 3, 4)
    values = values % 3 == 0 if dtype is bool else (values - 9).astype(dtype)
    actual = qa.array(values.tolist(), dtype=dtype)[:, ::-1, :]
    expected = values.copy()[:, ::-1, :]
    mask = np.array([
        [
            [True, False, True, False],
            [False, True, False, True],
            [True, False, False, False],
        ],
        [
            [False, True, False, False],
            [True, False, True, False],
            [False, False, True, True],
        ],
    ])
    qmask = qa.array(mask.tolist())
    selected = actual[qmask]
    assert selected.shape == expected[mask].shape
    np.testing.assert_array_equal(selected.tolist(), expected[mask])
    selected[0] = dtype(0 if selected[0] else 1)
    np.testing.assert_array_equal(actual.tolist(), expected)

    replacements = np.arange(mask.sum())
    replacements = (
        replacements % 2 == 0 if dtype is bool else (replacements + 21).astype(dtype)
    )
    actual[qmask] = qa.array(replacements.tolist(), dtype=dtype)
    expected[mask] = replacements
    np.testing.assert_array_equal(actual.tolist(), expected)

    actual[[0, 0, 1], [1, 1, 2], [2, 2, 3]] = [0, 1, 0]
    expected[[0, 0, 1], [1, 1, 2], [2, 2, 3]] = [0, 1, 0]
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_four_dimensional_mixed_advanced_indexing(dtype):
    values = np.arange(360).reshape(3, 4, 5, 6)
    values = values % 5 == 0 if dtype is bool else (values - 73).astype(dtype)
    expected = values.copy()[::-1, :, ::-1, ::2]
    actual = qa.array(values.tolist(), dtype=dtype)[::-1, :, ::-1, ::2]
    keys = [
        ([0, 2], slice(None), [1, 3], slice(None, None, -1)),
        (slice(None), [0, 2], Ellipsis, 1, [2, 0]),
        (slice(None), [0, 2], Ellipsis, [2, 0]),
    ]
    for key in keys:
        selected, reference = actual[key], expected[key]
        assert selected.shape == reference.shape
        np.testing.assert_array_equal(selected.tolist(), reference)
        actual[key] = dtype(1)
        expected[key] = dtype(1)
        np.testing.assert_array_equal(actual.tolist(), expected)

    mask = np.array([
        [True, False, False, True],
        [False, True, False, False],
        [True, False, True, False],
    ])
    result = actual[qa.array(mask.tolist()), :, ::-1]
    reference = expected[mask, :, ::-1]
    assert result.shape == reference.shape
    np.testing.assert_array_equal(result.tolist(), reference)


@pytest.mark.parametrize(
    "key",
    [
        (3, slice(None)),
        (-4, slice(None)),
        (slice(None, None, 0),),
        (Ellipsis, Ellipsis),
        (0, 0, 0, 0),
        ([0, 3],),
        ([True, False],),
        ([0.0, 1.0],),
    ],
)
def test_invalid_indices_rejected_for_reads_and_writes(key):
    array = qa.array(np.arange(24).reshape(3, 4, 2))
    for action in (operator.getitem, lambda a, k: operator.setitem(a, k, 1)):
        with pytest.raises((IndexError, ValueError)):
            action(array, key)


@pytest.mark.parametrize("shape", [(7,), (5, 7), (4, 5, 7), (3, 4, 5, 7)])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_basic_and_integer_indexing_on_reversed_transposed_imports(shape, dtype):
    raw = np.arange(math.prod(shape)).reshape(shape)
    raw = (raw % 3 == 0) if dtype is bool else raw.astype(dtype)
    reference = raw.copy().T[(slice(None, None, -1),) * raw.ndim]
    source = qa.asarray(raw.T[(slice(None, None, -1),) * raw.ndim], copy=False)
    size = source.ndim
    marker = dtype(1 if dtype is bool else -17)
    for key in [
        (0,) * size,
        (-1,) * size,
        (slice(1, 5, 2),) * size,
        (-1, Ellipsis, None) if size > 1 else (None, slice(None, None, -1)),
        (slice(-2, -1), Ellipsis, slice(None, None, -1)) if size > 1 else Ellipsis,
    ]:
        given = source[key]
        expected = reference[key]
        if isinstance(expected, np.ndarray):
            assert given.strides == expected.strides
        else:
            assert type(given) is dtype
        np.testing.assert_array_equal(np.asarray(given), expected)
        source[key] = marker
        reference[key] = marker
        np.testing.assert_array_equal(np.asarray(source), reference)

    for reference_key in [
        (np.array([0, -1, 0]),) + (slice(None),) * (size - 1),
        (np.array([0, -1, 0]),) * size,
    ]:
        key = tuple(
            qa.asarray(k) if isinstance(k, np.ndarray) else k for k in reference_key
        )
        selection = source[key]
        np.testing.assert_array_equal(np.asarray(selection), reference[reference_key])
        assert not np.shares_memory(np.asarray(selection), np.asarray(source))
        source[key] = dtype(0)
        reference[reference_key] = dtype(0)
        np.testing.assert_array_equal(np.asarray(source), reference)


def test_integer_scatter_validates_before_writing_and_snapshots_aliased_indices():
    reference = np.tile(np.arange(6), (40, 1))
    reference[:8, 0] = np.arange(8)[::-1]
    expected = reference.copy()
    target = qa.asarray(reference)
    indices = target[:, 0]
    expected[expected[:, 0].copy()] = 4
    target[indices] = 4
    np.testing.assert_array_equal(reference, expected)

    before = reference.copy()
    with pytest.raises(IndexError):
        target[qa.array([0, 1, 2]), qa.array([0, 1, 6])] = 9
    np.testing.assert_array_equal(reference, before)


@pytest.mark.parametrize("stride", [1, -1, 2])
def test_bulk_integer_index_preserves_order_and_checks_all_destinations(stride):
    data = np.arange(1024, dtype=np.int64)[::stride]
    source = qa.asarray(data.copy()[::1], copy=False)
    if stride != 1:
        storage = np.zeros(data.size * abs(stride), dtype=np.int64)
        owned_view = storage[::stride]
        owned_view[:] = data
        source = qa.asarray(storage, copy=False)[::stride]
    indices = np.resize(np.array([-1, 0, -data.size, 17], dtype=np.int64), 259)
    np.testing.assert_array_equal(
        np.asarray(source[qa.asarray(indices)]), data[indices]
    )
    before = source.tobytes()
    invalid = indices.copy()
    invalid[-1] = np.iinfo(np.int64).min
    with pytest.raises(IndexError):
        _ = source[qa.asarray(invalid)]
    with pytest.raises(IndexError):
        source[qa.asarray(invalid)] = -23
    assert source.tobytes() == before
    expected = data.copy()
    expected[indices] = -23
    source[qa.asarray(indices)] = -23
    np.testing.assert_array_equal(np.asarray(source), expected)


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_broadcast_mixed_scatter_keeps_order_and_snapshots_values(dtype):
    source = np.arange(120).reshape(4, 5, 6)
    source = source % 4 == 0 if dtype is bool else source.astype(dtype)
    expected = source.copy()
    actual = qa.asarray(source, copy=False)
    first = np.array([[0], [-1], [0]], dtype=np.int64)
    last = np.array([[1, 3, -1]], dtype=np.int64)
    key = first, slice(None, None, -2), last
    nvkey = qa.asarray(first), key[1], qa.asarray(last)
    values = expected[:3, :3, :3]
    selected = actual[nvkey]
    np.testing.assert_array_equal(np.asarray(selected), expected[key])
    actual[nvkey] = actual[:3, :3, :3]
    expected[key] = values.copy()
    np.testing.assert_array_equal(source, expected)


@pytest.mark.parametrize("advanced", [False, True])
def test_cross_dtype_assignment_snapshots_overlapping_buffer(advanced):
    storage = np.arange(1, 11, dtype=np.int64)
    source = qa.asarray(storage[:-1], copy=False)
    target = qa.asarray(storage[1:].view(np.float64), copy=False)
    expected = storage[:-1].astype(np.float64)

    if advanced:
        indices = qa.asarray(np.arange(expected.size)[::-1])
        target[indices] = source
        expected = expected[::-1]
    else:
        target[:] = source

    np.testing.assert_array_equal(target, expected)
    assert storage[0] == 1


def test_large_integer_row_scatter_preserves_last_duplicate():
    shape = (64, 32, 8)
    raw = (np.arange(math.prod(shape), dtype=np.int64) + 2**53 - 3).reshape(shape)
    source = qa.asarray(raw)
    for duplicate in (False, True):
        indices = np.arange(shape[0] - 1, -1, -1, dtype=np.int64)
        if duplicate:
            indices[-1] = indices[0]
        destination = qa.zeros(shape, dtype=float)
        expected = np.zeros(shape, dtype=np.float64)
        expected[indices] = raw
        keys = qa.asarray(indices)
        for _ in range(12):
            destination[keys] = source
        np.testing.assert_array_equal(destination, expected)
        np.testing.assert_array_equal(source, raw)


def test_full_reversed_mixed_assignment_snapshots_borrowed_alias():
    shape = (4, 4, 8)
    raw = (np.arange(math.prod(shape), dtype=np.int64) + 2**53 - 3).reshape(shape)
    expected = raw.astype(np.float64)[::-1, ::-1, :]
    source = qa.asarray(raw, copy=False)
    destination = qa.asarray(raw.view(np.float64), copy=False)
    destination[::-1, ::-1, :] = source
    np.testing.assert_array_equal(destination, expected)


def test_mixed_dtype_row_scatter_preserves_rounding_order_and_validates_indices():
    data = np.arange(36, dtype=np.int64).reshape(9, 4) + (2**53 - 8)
    source = qa.asarray(data[:-1], copy=False)
    target = qa.asarray(data[1:].view(np.float64), copy=False)
    indices = np.array([7, 6, 6, 4, 3, 2, 1, 0])
    before = target.tobytes()
    invalid = qa.asarray(indices.copy())
    invalid[-1] = len(target)
    with pytest.raises(IndexError):
        target[invalid] = source
    assert target.tobytes() == before

    expected = np.asarray(target).copy()
    expected[indices] = np.asarray(source).copy()
    target[qa.asarray(indices)] = source
    np.testing.assert_array_equal(target, expected)


@pytest.mark.parametrize("empty", [False, True])
def test_mixed_boolean_index_uses_strided_mask_coordinates(empty):
    values = np.arange(60).reshape(3, 4, 5)
    mask = (np.arange(12).reshape(3, 4) % 5 == 1)[::-1, ::-1]
    if empty:
        mask = mask[:0]
    columns = np.arange(np.count_nonzero(mask))
    source = qa.asarray(values.copy())
    key = qa.asarray(mask), qa.asarray(columns)
    np.testing.assert_array_equal(source[key], values[mask, columns])

    source[key] = -2
    values[mask, columns] = -2
    np.testing.assert_array_equal(source, values)


def test_unsupported_numpy_index_forms_are_rejected():
    actual = qa.array(np.arange(12).reshape(3, 4))
    for key in (True, False, np.array([0, 2])):
        with pytest.raises((IndexError, TypeError)):
            _ = actual[key]
        with pytest.raises((IndexError, TypeError)):
            actual[key] = 1


def test_released_memoryview_cannot_index_an_array():
    source = qa.zeros((2, 3))
    key = memoryview(np.array([0, 1], dtype=np.int64))
    key.release()
    with pytest.raises(ValueError, match="released memoryview"):
        _ = source[key]


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_iteration_length_and_reversal(dtype):
    a = qa.array([1, 0, 1, 0], dtype=dtype)
    assert len(a) == 4
    assert list(a) == a.tolist()
    assert list(reversed(a)) == a.tolist()[::-1]
    assert list(a[::2]) == a.tolist()[::2]
    assert list(qa.array([], dtype=dtype)) == []
    assert bool(a[:1])
    assert not bool(a[1:2])
    with pytest.raises(ValueError):
        bool(a)

    rows = qa.array([[1, 2], [3, 4]], dtype=dtype)
    assert len(rows) == 2
    first = next(iter(rows))
    first[0] = 0
    assert rows[0, 0] == 0


@pytest.mark.parametrize("reverse", [False, True])
def test_multidimensional_iteration_preserves_strided_views(reverse):
    data = np.arange(48.0).reshape(4, 3, 2, 2)[::-1, ::2, ::-1, :]
    a = qa.array(np.arange(48.0).reshape(4, 3, 2, 2))[::-1, ::2, ::-1, :]
    actual = list(reversed(a) if reverse else iter(a))
    expected = list(reversed(data) if reverse else iter(data))
    for row, reference in zip(actual, expected):
        assert row.shape == reference.shape
        assert row.strides == reference.strides
        np.testing.assert_array_equal(row.tolist(), reference)
    actual[0][0, 0, 0] = -9
    assert a[-1 if reverse else 0, 0, 0, 0] == -9

    empty_rows = qa.zeros((2, 0, 3))
    assert [row.shape for row in reversed(empty_rows)] == [(0, 3), (0, 3)]
    reversed_empty = qa.zeros((2, 0))[:, ::-1]
    assert [
        row.shape
        for row in (reversed(reversed_empty) if reverse else iter(reversed_empty))
    ] == [(0,), (0,)]
    assert list(iter(qa.zeros((0, 3)))) == []
    assert list(reversed(qa.zeros((0, 3)))) == []


@pytest.mark.parametrize("reverse", [False, True])
def test_vector_iterator_reads_rows_after_source_reinitialization(reverse):
    source = qa.asarray([1, 2, 3])
    iterator = reversed(source) if reverse else iter(source)
    assert next(iterator) == (3 if reverse else 1)

    source.__init__(3, 2, dtype=int)
    source[:] = [[10, 11], [20, 21], [30, 31]]
    rows = [[20, 21], [10, 11]] if reverse else [[20, 21], [30, 31]]
    assert [row.tolist() for row in iterator] == rows


def test_first_axis_integer_index_matches_tuple_index():
    a = qa.array(np.arange(24.0).reshape(2, 3, 4))[:, ::-1, ::2]
    for index in (0, 1, -1, -2):
        row, reference = a[index], a[index,]
        assert row.shape == reference.shape
        assert row.strides == reference.strides
        assert row.tobytes() == reference.tobytes()
        row[0, 0] = index
        assert reference[0, 0] == index
    for index in (2, -3, 2**100, -(2**100)):
        with pytest.raises((IndexError, OverflowError)) as direct:
            _ = a[index]
        with pytest.raises(type(direct.value), match=str(direct.value)):
            _ = a[index,]
    with pytest.raises(IndexError):
        _ = a[True]


@pytest.mark.parametrize("as_array", [False, True])
@pytest.mark.parametrize("indices", [[2, 0, -1], [], [True, False, True]])
def test_direct_advanced_index_matches_tuple(as_array, indices):
    source = qa.array([[1, 2], [3, 4], [5, 6]])
    key = (
        qa.array(
            indices, dtype=bool if indices and isinstance(indices[0], bool) else int
        )
        if as_array
        else indices
    )
    direct, wrapped = source[key], source[key,]
    assert direct.shape == wrapped.shape
    assert direct.tolist() == wrapped.tolist()
    direct_target = source.copy()
    wrapped_target = source.copy()
    direct_target[key] = 9
    wrapped_target[key,] = 9
    assert direct_target.tolist() == wrapped_target.tolist()


@pytest.mark.parametrize("as_array", [False, True])
def test_direct_advanced_index_rejects_out_of_bounds(as_array):
    source = qa.array([[1, 2], [3, 4]])
    key = qa.array([0, 2], dtype=int) if as_array else [0, 2]
    with pytest.raises(IndexError):
        _ = source[key]
    with pytest.raises(IndexError):
        source[key] = 9
    assert source.tolist() == [[1, 2], [3, 4]]


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "transposed"])
def test_take_axis_one_checked_integer_indices(dtype, layout):
    data = np.arange(24).reshape(4, 6).astype(dtype)
    source = qa.array(data.tolist(), dtype=dtype)
    if layout == "reversed":
        source, data = source[::-1, ::-1], data[::-1, ::-1]
    elif layout == "transposed":
        source, data = source.T, data.T
    indices = qa.array([1, -2, 0, 1, -1], dtype=int)[::-2]
    expected_indices = np.array([1, -2, 0, 1, -1])[::-2]
    result = qa.take(source, indices, axis=1)
    np.testing.assert_array_equal(
        result.tolist(), np.take(data, expected_indices, axis=1)
    )
    result[0, 0] = 0
    np.testing.assert_array_equal(source.tolist(), data)

    for bad in (-data.shape[1] - 1, data.shape[1], -(2**63)):
        with pytest.raises(IndexError, match="index out of bounds"):
            qa.take(source, qa.array([0, bad], dtype=int), axis=1)


def test_take_axis_one_empty_indices_and_modes():
    source = qa.array([[1, 2, 3], [4, 5, 6]])
    empty = qa.array([], dtype=int)
    assert qa.take(source, empty, axis=1).shape == (2, 0)
    assert qa.take(qa.zeros((2, 0), dtype=int), empty, axis=1).shape == (2, 0)
    assert qa.take(
        qa.zeros((0, 3), dtype=int), qa.array([0], dtype=int), axis=1
    ).shape == (0, 1)
    with pytest.raises(IndexError, match="cannot take from an empty axis"):
        qa.take(qa.zeros((2, 0), dtype=int), qa.array([0], dtype=int), axis=1)
    for mode in ("wrap", "clip"):
        result = qa.take(source, qa.array([-4, 3], dtype=int), axis=1, mode=mode)
        expected = np.take(np.array([[1, 2, 3], [4, 5, 6]]), [-4, 3], axis=1, mode=mode)
        np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("layout", ["reversed", "transposed", "strided"])
@pytest.mark.parametrize("kind", ["bool", "float"])
def test_strided_boolean_selection_preserves_bits(layout, kind):
    if kind == "bool":
        bits = np.resize(np.array([0, 1, 2, 128, 255], dtype=np.uint8), 48).reshape(
            6, 8
        )
        values = bits.view(np.bool_)
        source = _typed_buffer_view(values, dtype=bool)
    else:
        bits = np.resize(
            np.array(
                [0, 0x8000000000000000, 0x7FF8000000000000, 0x7FF8000000000000],
                dtype=np.uint64,
            ),
            48,
        ).reshape(6, 8)
        values = bits.view(np.float64)
        source = _typed_buffer_view(values)
    mask_bits = np.resize(np.array([0, 1, 2, 0, 128], dtype=np.uint8), 48).reshape(6, 8)
    mask = _typed_buffer_view(mask_bits.view(np.bool_), dtype=bool)
    if layout == "reversed":
        source, bits = source[::-1, ::-1], bits[::-1, ::-1]
        mask, mask_bits = mask[::-1, ::-1], mask_bits[::-1, ::-1]
    elif layout == "transposed":
        source, bits = source.T, bits.T
        mask, mask_bits = mask.T, mask_bits.T
    else:
        source, bits = source[::2, ::-2], bits[::2, ::-2]
        mask, mask_bits = mask[::2, ::-2], mask_bits[::2, ::-2]
    # Any byte but 0 is true. In an array of our own, true is always 1.
    chosen = bits[mask_bits != 0]
    expected = chosen != 0 if kind == "bool" else chosen
    assert source[mask].tobytes() == expected.tobytes()
    assert source[qa.zeros(source.shape, dtype=bool)].shape == (0,)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "transposed", "strided"])
def test_scalar_boolean_assignment_layouts(dtype, layout):
    data = (np.arange(48).reshape(6, 8) % 3).astype(dtype)
    target = qa.array(data.tolist(), dtype=dtype)
    mask_data = (np.arange(48).reshape(6, 8) % 4) == 0
    mask = qa.array(mask_data.tolist(), dtype=bool)
    if layout == "reversed":
        target, data = target[::-1, ::-1], data[::-1, ::-1]
        mask, mask_data = mask[::-1, ::-1], mask_data[::-1, ::-1]
    elif layout == "transposed":
        target, data = target.T, data.T
        mask, mask_data = mask.T, mask_data.T
    elif layout == "strided":
        target, data = target[::2, ::-2], data[::2, ::-2]
        mask, mask_data = mask[::2, ::-2], mask_data[::2, ::-2]
    target[mask] = dtype(1)
    data[mask_data] = dtype(1)
    np.testing.assert_array_equal(target.tolist(), data)


def test_scalar_boolean_assignment_copies_aliased_mask():
    values = np.array([[True, False, False], [False, True, True]])
    target = qa.array(values.tolist(), dtype=bool)
    mask = target[::-1, ::-1]
    expected = values.copy()[::-1, ::-1]
    expected[values.copy()] = False
    mask[target] = False
    np.testing.assert_array_equal(mask.tolist(), expected)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("wrappers", ["both_external", "target_owned", "values_owned"])
def test_boolean_assignment_copies_overlapping_external_values(dtype, wrappers):
    data = [1, 0, 1, 0]
    if wrappers == "both_external":
        base = np.array(data, dtype=dtype)
        target, values = qa.asarray(base[1:]), qa.asarray(base[:-1])
    else:
        base = qa.array(data, dtype=dtype)
        external = np.asarray(base)
        if wrappers == "target_owned":
            target, values = base[1:], qa.asarray(external[:-1])
        else:
            target, values = qa.asarray(external[1:]), base[:-1]
    target[qa.array([True, True, True])] = values
    assert base.tolist() == [dtype(1), dtype(1), dtype(0), dtype(1)]


@pytest.mark.parametrize("wrappers", ["both_external", "target_owned", "mask_owned"])
def test_boolean_assignment_copies_overlapping_external_mask(wrappers):
    if wrappers == "both_external":
        base = np.ones(5, dtype=bool)
        target, mask = qa.asarray(base[1:]), qa.asarray(base[:-1])
    else:
        base = qa.ones(5, dtype=bool)
        external = np.asarray(base)
        if wrappers == "target_owned":
            target, mask = base[1:], qa.asarray(external[:-1])
        else:
            target, mask = qa.asarray(external[1:]), base[:-1]
    target[mask] = False
    assert base.tolist() == [True, False, False, False, False]


@pytest.mark.parametrize(
    "operation",
    ["less", "less_equal", "equal", "not_equal", "greater", "greater_equal"],
)
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_two_dimensional_strided_comparisons(operation, dtype):
    values = np.resize(np.array([-3, -1, 0, 1, 2, 3]), 48).reshape(6, 8).astype(dtype)
    if dtype is float:
        values[0, 0] = np.nan
        values[1, 1] = -np.inf
    actual = qa.array(values.tolist(), dtype=dtype)
    left, right = actual.T[::2, ::-1], actual.T[::2, :]
    expected_left, expected_right = values.T[::2, ::-1], values.T[::2, :]
    result = getattr(qa, operation)(left, right)
    expected = getattr(np, operation)(expected_left, expected_right)
    np.testing.assert_array_equal(result.tolist(), expected)
    assert getattr(qa, operation)(left[:0], right[:0]).shape == (0, 6)
    assert getattr(qa, operation)(left[:, :0], right[:, :0]).shape == (4, 0)


@pytest.mark.parametrize(
    "operation",
    ["less", "less_equal", "equal", "not_equal", "greater", "greater_equal"],
)
def test_two_dimensional_reversed_int64_comparison_vector_tail(operation):
    values = np.resize(
        np.array([-(2**63), 2**63 - 1, -3, 0, 5], dtype=np.int64), (3, 17)
    )
    actual = qa.array(values.tolist(), dtype=int)
    left, right = actual[::-1, ::-1], actual[:, ::-1]
    expected = getattr(np, operation)(values[::-1, ::-1], values[:, ::-1])
    compare = getattr(qa, operation)

    assert compare(left, right).tobytes() == expected.tobytes()
    output = qa.empty(values.shape, dtype=bool)
    assert compare(left, right, out=output) is output
    assert output.tobytes() == expected.tobytes()


@pytest.mark.parametrize("operation", ["add", "subtract", "multiply"])
def test_two_dimensional_strided_integer_arithmetic_wraps(operation):
    values = np.resize(
        np.array([-(2**63), 2**63 - 1, -3, 0, 5], dtype=np.int64), 48
    ).reshape(6, 8)
    actual = qa.array(values.tolist(), dtype=int)
    left, right = actual.T[::2, ::-1], actual.T[::2, :]
    expected = getattr(np, operation)(values.T[::2, ::-1], values.T[::2, :])
    np.testing.assert_array_equal(
        getattr(qa, operation)(left, right).tolist(), expected
    )
    assert getattr(qa, operation)(left[:, :0], right[:, :0]).shape == (4, 0)


@pytest.mark.parametrize("operation", ["add", "multiply"])
def test_two_dimensional_strided_boolean_arithmetic_normalizes(operation):
    bits = np.resize(np.array([0, 1, 2, 128, 255], dtype=np.uint8), 48).reshape(6, 8)
    actual = _typed_buffer_view(bits.view(np.bool_), dtype=bool)
    left, right = actual.T[::2, ::-1], actual.T[::2, :]
    expected = getattr(np, operation)(bits.T[::2, ::-1] != 0, bits.T[::2, :] != 0)
    assert getattr(qa, operation)(left, right).tobytes() == expected.tobytes()


@pytest.mark.parametrize("operation", ["add", "multiply"])
@pytest.mark.parametrize("transpose", [False, True])
def test_mirrored_boolean_arithmetic_normalizes_odd_middle_row(operation, transpose):
    raw = np.resize(np.array([0, 2, 0, 128, 255], dtype=np.uint8), (17, 17))
    values = _typed_buffer_view(raw.view(np.bool_), dtype=bool)
    if transpose:
        raw, values = raw.T, values.T
    expected = getattr(np, operation)(raw != 0, raw[::-1] != 0)
    assert getattr(qa, operation)(values, values[::-1]).tobytes() == expected.tobytes()


@pytest.mark.parametrize("operation", [qa.less, qa.greater])
@pytest.mark.parametrize("nan_bits", [0x7FF8000000000000])
def test_mirrored_float_comparison_preserves_odd_row_flags(operation, nan_bits):
    import gc
    import platform

    if sys.platform not in ("darwin", "linux") or platform.machine() not in (
        "arm64",
        "aarch64",
    ):
        pytest.skip("floating-point exception flags are specific to ARM64")
    bits = np.full((17, 17), 0x3FF0000000000000, dtype=np.uint64)
    bits[8, 6] = nan_bits
    values = bits.view(np.float64)
    left = qa.array(values)[:, ::-1]
    independent = qa.array(values)[::-1, ::-1]
    fenv = ctypes.CDLL(None)
    saved = (ctypes.c_uint64 * 8)()
    assert fenv.fegetenv(ctypes.byref(saved)) == 0
    gc_was_enabled = gc.isenabled()
    gc.disable()

    def run(right):
        assert fenv.feclearexcept(0x1F) == 0
        assert fenv.feraiseexcept(0x2) == 0
        result = operation(left, right)
        flags = fenv.fetestexcept(0x1F)
        return result.tobytes(), flags

    try:
        # The vector comparison raises invalid for both NaN encodings.
        assert run(left[::-1]) == run(independent) == (bytes(values.size), 0x3)
    finally:
        assert fenv.fesetenv(ctypes.byref(saved)) == 0
        if gc_was_enabled:
            gc.enable()


def test_two_dimensional_strided_comparison_nan_flags():
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point flags are specific to Linux aarch64")
    bits = np.resize(
        np.array(
            [0x7FF8000000000000, 0x7FF8000000000000, 0x3FF0000000000000, 0],
            dtype=np.uint64,
        ),
        64,
    ).reshape(2, 32)
    source = _typed_buffer_view(bits.view(np.float64))
    left, right = source[:, ::-1], source
    left_general = _typed_buffer_view(bits.reshape(1, 2, 32).view(np.float64))[
        :, :, ::-1
    ]
    right_general = _typed_buffer_view(bits.reshape(1, 2, 32).view(np.float64))
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    gc_enabled = gc.isenabled()
    gc.disable()
    try:
        assert fenv.feclearexcept(31) == 0
        actual = qa.less(left, right)
        actual_flags = fenv.fetestexcept(31)
        assert fenv.feclearexcept(31) == 0
        expected = qa.less(left_general, right_general)
        expected_flags = fenv.fetestexcept(31)
        assert actual.tobytes() == expected.tobytes()
        assert actual_flags == expected_flags
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize("width", [0, 1, 2, 3, 4])
@pytest.mark.parametrize("step", [1, -1, 2])
def test_two_dimensional_row_view_matches_general_index(width, step):
    a = qa.array([[float(i) for i in range(width * 2)] for _ in range(2)])[:, ::step]
    for index in (0, -1):
        row, reference = a[index], a[index,]
        assert row.shape == reference.shape
        assert row.strides == reference.strides
        assert row.tobytes() == reference.tobytes()
        if row.size:
            row[0] = 123.0
            assert reference[0] == 123.0
    with pytest.raises(IndexError):
        _ = a[2]
    readonly = _typed_buffer_view(np.zeros((2, width)))
    assert readonly[0].readonly
    if width:
        with pytest.raises(ValueError, match="read-only"):
            readonly[0][0] = 1.0


@pytest.mark.parametrize(
    ("dtype", "value"),
    [(float, 2.5), (int, 7), (bool, True)],
)
def test_scalar_construction_returns_native_values(dtype, value):
    assert type(qa.array(value, dtype=dtype)) is dtype
    assert type(qa.array(np.array(value))) is dtype
    assert type(qa.zeros((), dtype=dtype)) is dtype
    assert type(qa.ones((), dtype=dtype)) is dtype
    assert type(qa.zeros_like(value)) is dtype
    assert qa.array(value, dtype=dtype) == value
    with pytest.raises(ValueError, match="one to four dimensions"):
        qa.nvarray(())


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_scalar_indexing_and_iteration_return_native_values(dtype):
    a = qa.array([1, 0, 1], dtype=dtype)
    for element in (a[0], a[-1], a[::-1][0], a[0,], a[qa.array(0)]):
        assert type(element) is dtype
        assert element == dtype(1)
    assert [type(item) for item in a] == [dtype, dtype, dtype]
    assert list(a) == a.tolist()
    a[0] = 0
    assert a.tolist()[0] == dtype(0)
    reconstructed = qa.array(list(a))
    assert reconstructed.dtype is dtype
    assert reconstructed.tolist() == a.tolist()


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_scalar_tuple_indexing_on_reversed_external_buffer(dtype):
    source = (np.arange(12) % 2).astype(dtype).reshape(3, 4)
    reversed_source = source[::-1, ::-1]
    a = qa.asarray(reversed_source, copy=False)

    # Column 1 is at storage offset -1 because the exporter starts at column 3.
    assert type(a[0, 1]) is dtype
    assert a[0, 1] == source[-1, -2]
    a[0, 1] = dtype(1)
    assert source[-1, -2] == dtype(1)
    a[-1, -1] = dtype(1)
    assert a[-1, -1] == source[0, 0] == dtype(1)

    for key in ((3, 0), (0, -5), (0, 4), (-4, 0)):
        with pytest.raises(IndexError, match="out of range"):
            a[key]
        with pytest.raises(IndexError, match="out of range"):
            a[key] = dtype(0)
    with pytest.raises(OverflowError):
        a[0, sys.maxsize + 1]


def test_scalar_float_assignment_preserves_conversion_protocol():
    class ConvertedFloat:
        def __float__(self):
            return 2.5

    class InvalidFloat:
        def __float__(self):
            raise TypeError("cannot convert to float")

    a = qa.zeros(3)
    view = a[::-1]
    view[-1] = ConvertedFloat()
    assert a[0] == 2.5
    view[-1] = np.float64(3.5)
    assert a[0] == 3.5
    with pytest.raises(TypeError, match="cannot convert to float"):
        view[-1] = InvalidFloat()
    assert a[0] == 3.5


def test_scalar_int_assignment_checks_int64_bounds():
    a = qa.zeros(3, dtype=int)
    view = a[::-1]
    for value in (-(2**63), -1, 2**63 - 1):
        view[-1] = value
        assert type(a[0]) is int
        assert a[0] == value
    for value in (-(2**63) - 1, 2**63):
        with pytest.raises(OverflowError):
            view[-1] = value
        assert a[0] == 2**63 - 1
    view[-1] = np.int64(-3)
    assert a[0] == -3


def test_scalar_bool_assignment_preserves_truth_conversion():
    class FalseValue:
        def __bool__(self):
            return False

    class InvalidBool:
        def __bool__(self):
            raise TypeError("cannot convert to bool")

    a = qa.zeros(3, dtype=bool)
    view = a[::-1]
    view[-1] = True
    assert a[0] is True
    view[-1] = FalseValue()
    assert a[0] is False
    with pytest.raises(TypeError, match="cannot convert to bool"):
        view[-1] = InvalidBool()
    assert a[0] is False


def test_scalar_operations_return_native_values():
    a = qa.array(4.0)
    operations = [
        (a + 2, 6.0),
        (-a, -4.0),
        (qa.sqrt(a), 2.0),
        (qa.maximum(a, 2), 4.0),
        (qa.where(True, a, 2), 4.0),
        (qa.divide(a, 2), 2.0),
        (qa.sum(a), 4.0),
        (qa.dot(qa.array([1, 2]), qa.array([3, 4])), 11),
    ]
    for result, expected in operations:
        assert not isinstance(result, qa.nvarray)
        assert type(result) is type(expected)
        assert result == expected
    assert float(a) == 4.0
    assert int(a) == 4
    assert operator.index(qa.array(2)) == 2
    assert qa.array([4.0]).reshape(()) == 4.0
    assert qa.dot(2, 3) == 6
    with pytest.raises(TypeError):
        operator.index(a)
    with pytest.raises(TypeError):
        float(qa.array([4.0]))


@pytest.mark.parametrize(
    "operation",
    [
        lambda a, b: a + b,
        lambda a, b: b - a,
        lambda a, b: a * b,
        lambda a, b: a / b,
        lambda a, b: a % b,
        lambda a, b: a**2,
        lambda a, b: 2**a,
        lambda a, b: a > b,
    ],
)
def test_broadcast_operators_match_numpy(operation):
    a = [[1.0, -2.0, 3.0], [4.0, 5.0, -6.0]]
    b = [2.0, 3.0, 4.0]
    actual = operation(qa.array(a)[:, ::-1], qa.array(b))
    expected = operation(np.array(a)[:, ::-1], np.array(b))
    np.testing.assert_allclose(actual.tolist(), expected)


@pytest.mark.parametrize(
    "operation",
    [
        lambda a, b: a + b,
        lambda a, b: a - b,
        lambda a, b: b - a,
        lambda a, b: a * b,
    ],
)
def test_contiguous_and_strided_float_arithmetic(operation):
    data = np.array([99.0, -0.0, np.nan, -2.0, np.inf, 4.0])
    other = np.array([1.0, 3.0, 2.0, -4.0, 0.0, 5.0])
    for selection in (slice(1, None), slice(None, None, -1), slice(None, None, 2)):
        a = qa.array(data.tolist())[selection]
        b = qa.array(other.tolist())[selection]
        with warnings.catch_warnings(), np.errstate(invalid="ignore"):
            warnings.simplefilter("ignore", RuntimeWarning)
            for value, expected_value in ((b, other[selection]), (2, 2)):
                actual = np.array(operation(a, value).tolist())
                expected = operation(data[selection], expected_value)
                np.testing.assert_array_equal(actual, expected)
                zeros = expected == 0
                np.testing.assert_array_equal(
                    np.signbit(actual[zeros]), np.signbit(expected[zeros])
                )
    empty = qa.zeros((0, 3))
    assert operation(empty, 2).shape == (0, 3)


@pytest.mark.parametrize(
    "operation", [qa.add, qa.subtract, qa.multiply, qa.remainder, qa.power]
)
def test_contiguous_float_binary_matches_strided_flags_and_bits(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits_a = np.array(
        [
            0x7FF8000000000000,
            0x7FF8000000000000,
            0x8000000000000000,
            0x7FF0000000000000,
            0x3FF0000000000000,
            0xFFEFFFFFFFFFFFFF,
        ],
        dtype=np.uint64,
    )
    bits_b = np.array(
        [
            0x3FF0000000000000,
            0,
            0xBFF0000000000000,
            0,
            0x7FF8000000000000,
            0x4000000000000000,
        ],
        dtype=np.uint64,
    )
    left = _typed_buffer_view(bits_a.view(np.float64))
    right = _typed_buffer_view(bits_b.view(np.float64))
    left_strided = _typed_buffer_view(np.repeat(bits_a, 2).view(np.float64))[::2]
    right_strided = _typed_buffer_view(np.repeat(bits_b, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(a, b):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = operation(a, b)
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    try:
        assert run(left, right) == run(left_strided, right_strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("operation", [qa.add, qa.subtract, qa.multiply, qa.divide])
@pytest.mark.parametrize("both_nan", [False, True])
def test_reversed_float_rows_match_strided_flags_and_bits(operation, both_nan):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits_a = np.array(
        [
            0x7FF8000000000000,
            0x7FF8000000000000,
            0x8000000000000000,
            0x7FF0000000000000,
            0x3FF0000000000000,
            0xFFEFFFFFFFFFFFFF,
        ],
        dtype=np.uint64,
    )
    bits_b = np.array(
        [
            0x3FF0000000000000,
            0,
            0xBFF0000000000000,
            0x4000000000000000,
            0x4008000000000000,
        ],
        dtype=np.uint64,
    )
    left = np.resize(bits_a, (3, 11))
    right = np.resize(bits_b, (3, 11))
    if both_nan:
        right[0, 0] = 0x7FF8000000000000
    fast_a = _typed_buffer_view(left.view(np.float64))[:, ::-1]
    fast_b = _typed_buffer_view(right.view(np.float64))[:, ::-1]
    slow_a = _typed_buffer_view(np.repeat(left, 2, axis=1).view(np.float64))[:, ::-2]
    slow_b = _typed_buffer_view(np.repeat(right, 2, axis=1).view(np.float64))[:, ::-2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    was_enabled = gc.isenabled()
    gc.disable()

    def run(a, b):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = operation(a, b)
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(fast_a, fast_b) == run(slow_a, slow_b)
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if was_enabled:
            gc.enable()


@pytest.mark.filterwarnings("ignore:invalid value encountered:RuntimeWarning")
@pytest.mark.parametrize("operation", [qa.sin, qa.cos, qa.tan, qa.arccos])
def test_contiguous_float_math_matches_strided(operation):
    data = np.array([-np.inf, -1.0, -0.0, 0.5, 1.0, np.inf, np.nan])
    contiguous = _typed_buffer_view(data)
    strided = _typed_buffer_view(np.repeat(data, 2))[::2]
    assert operation(contiguous).tobytes() == operation(strided).tobytes()


@pytest.mark.parametrize("operation", [qa.hypot, qa.arctan2])
def test_contiguous_float_binary_math_matches_strided(operation):
    left = np.array([-np.inf, -1.0, -0.0, 0.5, 1.0, np.inf, np.nan])
    right = left[::-1].copy()
    a, b = _typed_buffer_view(left), _typed_buffer_view(right)
    sa, sb = (
        _typed_buffer_view(np.repeat(left, 2))[::2],
        _typed_buffer_view(np.repeat(right, 2))[::2],
    )
    assert operation(a, b).tobytes() == operation(sa, sb).tobytes()


@pytest.mark.parametrize(
    ("operation", "right_operand"),
    [
        (qa.sin, False),
        (qa.cos, False),
        (qa.tan, False),
        (qa.arccos, False),
        (qa.arcsin, False),
        (qa.arctan, False),
        (qa.arctan2, False),
        (qa.arctan2, True),
    ],
)
@pytest.mark.parametrize("position", [0, 127, 128, 255, 264])
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "reversed_1d"])
def test_trig_guard_rejects_ineligible_values_across_blocks(
    operation, position, right_operand, layout
):
    left = np.linspace(0.01, 0.8, 265)
    right = np.linspace(0.02, 0.9, 265)
    left[1] = -0.0
    (right if right_operand else left)[position] = 2048.0
    inputs = (left, right) if operation is qa.arctan2 else (left,)
    contiguous = tuple(_typed_buffer_view(value) for value in inputs)
    strided = tuple(_typed_buffer_view(np.repeat(value, 2))[::2] for value in inputs)
    if layout == "reversed":
        contiguous = tuple(
            _typed_buffer_view(value[::-1].copy().reshape(1, -1))[:, ::-1]
            for value in inputs
        )
    elif layout == "reversed_1d":
        contiguous = tuple(
            _typed_buffer_view(value[::-1].copy())[::-1] for value in inputs
        )

    def run(values):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation(*values)
        return result.tobytes(), [(item.category, str(item.message)) for item in caught]

    assert run(contiguous) == run(strided)


@pytest.mark.parametrize("position", [0, 7, 8, 127, 264])
@pytest.mark.parametrize(
    "bits",
    [
        1,
        0x3F4FFFFFFFFFFFFF,
        0x4090000000000001,
        0x7FF0000000000000,
        0x7FF8000000000000,
    ],
)
def test_arctan_zero_guard_rejects_small_and_out_of_range_values(position, bits):
    values = np.full(265, 0.5)
    values[1] = -0.0
    values.view(np.uint64)[position] = bits
    source = _typed_buffer_view(values)
    fallback = _typed_buffer_view(np.repeat(values, 2))[::2]

    def run(value):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = qa.arctan(value)
        return result.tobytes(), [(item.category, str(item.message)) for item in caught]

    assert run(source) == run(fallback)


@pytest.mark.parametrize(
    "operation", [qa.sin, qa.cos, qa.tan, qa.arcsin, qa.arccos, qa.arctan]
)
@pytest.mark.parametrize("position", [None, 0, 1, 127, 128, 264])
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "reversed_1d"])
def test_trig_with_zeros_preserves_special_results_and_flags(
    operation, position, layout
):
    import gc
    import platform

    machine = platform.machine().lower()
    if sys.platform == "win32" and machine == "arm64":
        fenv = ctypes.CDLL("ucrtbase.dll")
        modes = (0, 256, 512, 768)
    elif sys.platform == "linux" and machine == "aarch64":
        fenv = ctypes.CDLL(None)
        modes = (0, 0x400000, 0x800000, 0xC00000)
    else:
        pytest.skip(
            "floating-point rounding modes are specific to ARM64 Windows and Linux"
        )
    values = np.linspace(0.01, 0.8, 265)
    values[1::2] *= -1
    if position is None:
        values[::2] = 0.0
        values[1::2] = -0.0
    else:
        values[position] = -0.0
        values[(position + 31) % len(values)] = 0.0
    contiguous = _typed_buffer_view(values)
    if layout == "reversed":
        contiguous = _typed_buffer_view(values[::-1].copy().reshape(1, -1))[:, ::-1]
    elif layout == "reversed_1d":
        contiguous = _typed_buffer_view(values[::-1].copy())[::-1]
    strided = _typed_buffer_view(np.repeat(values, 2))[::2]
    zero_indices = np.flatnonzero(values == 0)
    saved = ctypes.c_uint32()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(value):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            result = operation(value)
            flags = fenv.fetestexcept(31)
        return result, flags, [(item.category, str(item.message)) for item in caught]

    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            actual, actual_flags, actual_warnings = run(contiguous)
            expected, expected_flags, expected_warnings = run(strided)
            assert (
                (actual_flags, actual_warnings)
                == (expected_flags, expected_warnings)
            )
            if mode:
                assert actual.tobytes() == expected.tobytes()
            else:
                actual_values = np.frombuffer(actual.tobytes(), dtype=np.float64)
                expected_values = np.frombuffer(expected.tobytes(), dtype=np.float64)
                np.testing.assert_array_max_ulp(
                    actual_values, expected_values, maxulp=4
                )
                np.testing.assert_array_equal(
                    actual_values[zero_indices].view(np.uint64),
                    expected_values[zero_indices].view(np.uint64),
                )
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize(
    "operation", [qa.sin, qa.cos, qa.tan, qa.arcsin, qa.arccos, qa.arctan]
)
@pytest.mark.parametrize("size", [15, 16, 17, 128, 129])
@pytest.mark.parametrize("multidimensional", [False, True])
def test_reversed_trig_matches_contiguous_on_ordinary_values(
    operation, size, multidimensional
):
    values = np.linspace(0.01, 0.8, size)
    values[1::2] *= -1
    reversed_input = _typed_buffer_view(values[::-1].copy())[::-1]
    contiguous = _typed_buffer_view(values)
    if multidimensional:
        reversed_input = _typed_buffer_view(values[::-1].copy().reshape(1, -1))[:, ::-1]
        contiguous = _typed_buffer_view(values.reshape(1, -1))
    assert operation(reversed_input).tobytes() == operation(contiguous).tobytes()


@pytest.mark.parametrize(
    ("operation", "right_operand"),
    [
        (qa.sin, False),
        (qa.cos, False),
        (qa.tan, False),
        (qa.arccos, False),
        (qa.arcsin, False),
        (qa.arctan, False),
        (qa.arctan2, False),
        (qa.arctan2, True),
    ],
)
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "reversed_1d"])
def test_trig_guard_rejection_preserves_nan_and_flags(operation, right_operand, layout):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    left = np.linspace(0.01, 0.8, 265)
    right = np.linspace(0.02, 0.9, 265)
    left[1] = -0.0
    (right if right_operand else left).view(np.uint64)[127] = 0x7FF8000000000000
    inputs = (left, right) if operation is qa.arctan2 else (left,)
    contiguous = tuple(_typed_buffer_view(value) for value in inputs)
    strided = tuple(_typed_buffer_view(np.repeat(value, 2))[::2] for value in inputs)
    if layout == "reversed":
        contiguous = tuple(
            _typed_buffer_view(value[::-1].copy().reshape(1, -1))[:, ::-1]
            for value in inputs
        )
    elif layout == "reversed_1d":
        contiguous = tuple(
            _typed_buffer_view(value[::-1].copy())[::-1] for value in inputs
        )
    fenv = ctypes.CDLL(None)
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(values):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            result = operation(*values)
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        assert fenv.fesetround(0) == 0
        assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize("operation", [qa.degrees, lambda value: value.astype(int)])
@pytest.mark.parametrize("size", [2, 3])
@pytest.mark.parametrize(
    "bits",
    [
        [0x8000000000000000, 0x3FF8000000000000, 0xBFFCCCCCCCCCCCCD],
        [0x43DFFFFFFFFFFFFF, 0xC3E0000000000000, 0x43E0000000000000],
        [0x7FF8000000000000, 0x7FF8000000000000, 0x7FEFFFFFFFFFFFFF],
        [0x0000000000000001, 0x8000000000000001, 0x3FD5555555555555],
    ],
)
def test_small_degrees_and_cast_match_batched_flags_and_bits(operation, bits, size):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    data = np.array(bits[:size], dtype=np.uint64).view(np.float64)
    value = _typed_buffer_view(np.repeat(data, 2))[::2]
    batched = _typed_buffer_view(data.reshape(1, -1))
    saved_rounding = fenv.fegetround()
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(array):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(5) == 0
            result = operation(array)
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(value) == run(batched)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_triangular_determinant_matches_general_path():
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    rng = np.random.default_rng(42)
    small = np.triu(rng.uniform(-2.0, 2.0, (15, 15)))
    small[np.diag_indices(15)] += np.where(np.diag(small) < 0, -2.0, 2.0)
    large = np.zeros((16, 16))
    large[:15, :15] = small
    large[15, 15] = 1.0
    a, b = _typed_buffer_view(small), _typed_buffer_view(large)
    saved_rounding = fenv.fegetround()
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(value):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.determinant(value)
        flags = fenv.fetestexcept(31)
        return struct.pack("d", result), flags

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(a) == run(b)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("operation", [qa.minimum, qa.maximum])
def test_contiguous_extrema_match_strided_nan_and_flags(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits = np.array(
        [
            0,
            0x8000000000000000,
            0x3FF0000000000000,
            0xBFF0000000000000,
            0x7FF0000000000000,
            0xFFF0000000000000,
            0x7FF8000000000000,
            0x7FF8000000000000,
            0x7FF8000000000000,
            0x7FF8000000000000,
        ],
        dtype=np.uint64,
    )
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(a, b):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation(a, b)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        for size in (10, 40, 41):
            right = np.resize(bits, size)
            for bit in bits:
                left = np.full(size, bit, dtype=np.uint64)
                a, b = _typed_buffer_view(left.view(np.float64)), _typed_buffer_view(
                    right.view(np.float64)
                )
                sa = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
                sb = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[::2]
                assert run(a, b) == run(sa, sb)
        for size in (4095, 4096, 4097, 4609):
            for index in (0, 511, 512, 513, 1024, size - 1):
                left = np.resize(bits[:6], size)
                right = np.resize(bits[:6][::-1], size)
                for special_left, special_right in (
                    (bits[8], bits[7]),
                    (bits[6], bits[7]),
                    (bits[8], bits[9]),
                ):
                    left[index], right[index] = special_left, special_right
                    a = _typed_buffer_view(left.view(np.float64))
                    b = _typed_buffer_view(right.view(np.float64))
                    sa = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
                    sb = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[::2]
                    assert run(a, b) == run(sa, sb)
                    # A disjoint prefix may replay a block. Exact aliasing must
                    # use a path that preserves the original operand values.
                    alias = _typed_buffer_view(left.view(np.float64)).copy()
                    expected, flags = run(sa, sb)
                    assert fenv.feclearexcept(31) == 0
                    assert fenv.feraiseexcept(2) == 0
                    assert operation(alias, b, out=alias) is alias
                    actual_flags = fenv.fetestexcept(31)
                    assert alias.tobytes() == expected
                    assert actual_flags == flags
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("operation", [operator.neg, qa.abs])
@pytest.mark.parametrize("dimension", [2, 3])
def test_small_float_unary_matches_batched_path(operation, dimension):
    bits = np.array(
        [
            0x8000000000000000,
            0xFFF8000000000000,
            0x7FF8000000000000,
        ],
        dtype=np.uint64,
    )[:dimension]
    data = np.repeat(bits, 2).view(np.float64)
    vector = _typed_buffer_view(data)[::-2]
    reference = _typed_buffer_view(
        np.copy(bits[::-1]).view(np.float64).reshape(1, dimension)
    )
    result = operation(vector)
    assert result.dtype is float and result.shape == (dimension,)
    assert result.tobytes() == operation(reference).tobytes()
    result[0] = 42.0
    assert vector.readonly


@pytest.mark.parametrize(
    "operation", [operator.add, operator.sub, operator.mul, operator.truediv]
)
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("dimension", [2, 3])
@pytest.mark.parametrize(
    ("left", "right"),
    [
        ([0.0, -0.0, 1e-200], [1.0, -2.0, 1e-150]),
        ([1e308, float("inf"), float("nan")], [1e-308, 0.0, -2.0]),
    ],
)
def test_small_float_arithmetic_matches_batched_path(
    operation, reverse, dimension, left, right
):
    left = left[:dimension]
    right = right[:dimension]
    vector = _typed_buffer_view(np.repeat(left, 2))[::2]
    other = _typed_buffer_view(np.repeat(right, 2))[::2]
    batched_vector = qa.array([left])

    def run(a, b):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation(b, a) if reverse else operation(a, b)
        return result.tobytes(), [(w.category, str(w.message)) for w in caught]

    for operand, reference in (
        (other, qa.array([right])),
        (tuple(right), qa.array([right])),
        (2.0, 2.0),
    ):
        assert run(vector, operand) == run(batched_vector, reference)


@pytest.mark.parametrize(
    "operation", [operator.add, operator.sub, operator.mul, operator.truediv]
)
def test_small_float_arithmetic_preserves_float_flags(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    a = qa.array([1e-250, -0.0, 3.0])
    b = qa.array([1e-150, 2.0, 3.0])
    batched_a = qa.array([[1e-250, -0.0, 3.0]])
    batched_b = qa.array([[1e-150, 2.0, 3.0]])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(left, right):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(3) == 0
        result = operation(left, right)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(a, b) == run(batched_a, batched_b)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    "operation", [operator.add, operator.sub, operator.mul, operator.truediv]
)
@pytest.mark.parametrize("nan_bits", [0x7FF8000000000000])
def test_small_float_arithmetic_nan_flags_match_batched_path(operation, nan_bits):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array([nan_bits, 0x3FF0000000000000], dtype=np.uint64).view(np.float64)
    a = _typed_buffer_view(bits)
    batched_a = _typed_buffer_view(bits.reshape(1, 2))
    b = qa.array([2.0, 3.0])
    batched_b = qa.array([[2.0, 3.0]])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(left, right):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = operation(left, right)
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    gc_enabled = gc.isenabled()
    # Automatic finalizers can set FE_INEXACT inside the measured window.
    gc.disable()
    try:
        assert run(a, b) == run(batched_a, batched_b)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize(
    "operation",
    [
        lambda a, b: a + b,
        lambda a, b: b + a,
        lambda a, b: a - b,
        lambda a, b: b - a,
        lambda a, b: a * b,
        lambda a, b: b * a,
    ],
)
def test_float_scalar_fast_path_matches_general_path(operation):
    data = [99.0, -0.0, 0.0, -2.0, float("inf"), float("nan")]
    for selection in (slice(1, None), slice(None, None, -1), slice(0, 0)):
        a = qa.array(data)[selection]
        for scalar in (3, True, -0.0, float("inf"), float("nan"), 2**63 - 1):
            with warnings.catch_warnings():
                warnings.simplefilter("ignore", RuntimeWarning)
                actual = operation(a, scalar)
                expected = operation(a, qa.array([scalar]))
            np.testing.assert_array_equal(actual.tolist(), expected.tolist())
            np.testing.assert_array_equal(
                np.signbit(actual.tolist()), np.signbit(expected.tolist())
            )
            assert actual is not a
        actual = operation(a, 2**63)
        expected = operation(np.array(data)[selection], 2**63)
        np.testing.assert_array_equal(actual.tolist(), expected)
    a = qa.array([1.0, 2.0])
    result = operation(a, 3)
    result[0] = 123.0
    assert a.tolist() == [1.0, 2.0]


@pytest.mark.parametrize(
    "operation",
    [
        operator.add,
        operator.sub,
        operator.mul,
        operator.truediv,
        operator.mod,
        operator.pow,
        operator.and_,
        operator.or_,
        operator.lt,
        operator.le,
        operator.eq,
        operator.ne,
        operator.gt,
        operator.ge,
    ],
)
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_python_scalar_operators_match_scalar_array(operation, reverse, dtype):
    values = [True, False, True] if dtype is bool else [-2, 0, 3]
    arrays = [
        qa.array(values, dtype=dtype),
        qa.array(values, dtype=dtype)[::-1],
        qa.array(values, dtype=dtype)[:0],
        qa.array([values, values], dtype=dtype).T,
        qa.array([values, values], dtype=dtype)[:, ::-1],
        qa.array([[values]], dtype=dtype),
        qa.zeros((2, 0), dtype=dtype),
    ]
    for array in arrays:
        for scalar in (0, 3, -1, True, 0.0, -0.0, 0.5, float("inf"), float("nan")):
            outcomes = []
            for operand in (scalar, qa.array([scalar])):
                args = (operand, array) if reverse else (array, operand)
                with warnings.catch_warnings(record=True) as caught:
                    warnings.simplefilter("always")
                    try:
                        result = operation(*args)
                        error = None
                    except (ArithmeticError, ValueError, TypeError) as exc:
                        result = None
                        error = (type(exc), str(exc))
                outcomes.append(
                    (result, error, [(w.category, str(w.message)) for w in caught])
                )
            actual, expected = outcomes
            assert actual[1:] == expected[1:]
            if actual[1] is not None:
                continue
            result, reference = actual[0], expected[0]
            assert type(result) is type(reference)
            if isinstance(result, qa.nvarray):
                assert result.shape == reference.shape
                assert result.dtype is reference.dtype
                result, reference = result.tolist(), reference.tolist()
            np.testing.assert_array_equal(result, reference)
            if operation is operator.truediv:
                # Software-generated NaNs and hardware invalid results can
                # carry different sign bits. Check every non-NaN sign.
                valid = ~np.isnan(reference)
                np.testing.assert_array_equal(
                    np.signbit(result)[valid], np.signbit(reference)[valid]
                )
            else:
                np.testing.assert_array_equal(np.signbit(result), np.signbit(reference))


@pytest.mark.parametrize(
    "operation",
    [
        operator.add,
        operator.sub,
        operator.mul,
        operator.truediv,
        operator.floordiv,
        operator.mod,
        operator.pow,
        operator.and_,
        operator.or_,
        operator.xor,
        operator.lshift,
        operator.rshift,
        operator.lt,
        operator.le,
        operator.eq,
        operator.ne,
        operator.gt,
        operator.ge,
        divmod,
    ],
)
@pytest.mark.parametrize("left_dtype", [float, int, bool])
@pytest.mark.parametrize("right_dtype", [float, int, bool])
@pytest.mark.parametrize("reverse", [False, True])
def test_binary_operators_broadcast_mixed_dtypes_against_numpy(
    operation, left_dtype, right_dtype, reverse
):
    left = np.array([[1, 0, 3], [4, 2, 1]], dtype=left_dtype)[:, ::-1]
    right = np.array([1, 2, 1], dtype=right_dtype)
    if operation in (operator.truediv, operator.floordiv, operator.mod, divmod):
        if reverse:
            left = np.where(left == 0, 1, left).astype(left_dtype)
        else:
            right = np.where(right == 0, 1, right).astype(right_dtype)
    actual_left = qa.array(left[:, ::-1].tolist(), dtype=left_dtype)[:, ::-1]
    actual_right = qa.array(right.tolist(), dtype=right_dtype)
    args = (actual_right, actual_left) if reverse else (actual_left, actual_right)
    expected_args = (right, left) if reverse else (left, right)
    with np.errstate(all="ignore"):
        try:
            expected = operation(*expected_args)
        except TypeError:
            with pytest.raises(TypeError):
                operation(*args)
            return
        actual = operation(*args)
    actual_parts = actual if isinstance(actual, tuple) else (actual,)
    expected_parts = expected if isinstance(expected, tuple) else (expected,)
    assert len(actual_parts) == len(expected_parts)
    for result, reference in zip(actual_parts, expected_parts):
        assert result.shape == reference.shape
        result_dtype = np.dtype(result.dtype)
        if reference.dtype.kind == "i" and reference.dtype.itemsize < 8:
            assert result_dtype == np.dtype(np.int64)
        else:
            assert result_dtype == reference.dtype
        np.testing.assert_allclose(result.tolist(), reference, rtol=1e-14, atol=0)


@pytest.mark.parametrize(
    "operation",
    [
        operator.add,
        operator.sub,
        operator.mul,
        operator.truediv,
        operator.floordiv,
        operator.mod,
        operator.pow,
        operator.and_,
        operator.or_,
        operator.xor,
        operator.lshift,
        operator.rshift,
        operator.lt,
        operator.le,
        operator.eq,
        operator.ne,
        operator.gt,
        operator.ge,
        divmod,
    ],
)
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("scalar", [2.0, 2, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_binary_operators_scalar_sides_against_numpy(operation, dtype, scalar, reverse):
    values = np.array(
        (
            [1, 1, 1]
            if reverse
            and operation in (operator.truediv, operator.floordiv, operator.mod, divmod)
            else [1, 0, 3]
        ),
        dtype=dtype,
    )
    actual = qa.array(values.tolist(), dtype=dtype)
    args = (scalar, actual) if reverse else (actual, scalar)
    expected_args = (scalar, values) if reverse else (values, scalar)
    with np.errstate(all="ignore"):
        try:
            expected = operation(*expected_args)
        except TypeError:
            with pytest.raises(TypeError):
                operation(*args)
            return
        result = operation(*args)
    actual_parts = result if isinstance(result, tuple) else (result,)
    expected_parts = expected if isinstance(expected, tuple) else (expected,)
    assert len(actual_parts) == len(expected_parts)
    for actual_part, expected_part in zip(actual_parts, expected_parts):
        assert actual_part.shape == expected_part.shape
        if expected_part.dtype.kind == "i" and expected_part.dtype.itemsize < 8:
            assert np.dtype(actual_part.dtype) == np.dtype(np.int64)
        else:
            assert np.dtype(actual_part.dtype) == expected_part.dtype
        np.testing.assert_allclose(
            actual_part.tolist(), expected_part, rtol=1e-14, atol=0
        )


@pytest.mark.parametrize(
    "operation",
    [
        operator.iadd,
        operator.isub,
        operator.imul,
        operator.itruediv,
        operator.ifloordiv,
        operator.imod,
        operator.ipow,
        operator.iand,
        operator.ior,
        operator.ixor,
        operator.ilshift,
        operator.irshift,
    ],
)
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("operand_dtype", [float, int, bool])
def test_inplace_operator_dtype_pairs_against_numpy(operation, dtype, operand_dtype):
    values = np.array([[1, 0, 3], [4, 2, 1]], dtype=dtype)
    operand = np.array([1, 2, 1], dtype=operand_dtype)
    expected_base = values.copy()
    actual_base = qa.array(values.tolist(), dtype=dtype)
    expected = expected_base[:, ::-1]
    actual = actual_base[:, ::-1]
    other = qa.array(operand.tolist(), dtype=operand_dtype)
    with np.errstate(all="ignore"):
        try:
            operation(expected, operand)
        except TypeError:
            with pytest.raises(TypeError):
                operation(actual, other)
            np.testing.assert_array_equal(actual_base.tolist(), values)
            return
        assert operation(actual, other) is actual
    np.testing.assert_array_equal(actual_base.tolist(), expected_base)
    assert actual.dtype is dtype


@pytest.mark.parametrize(
    "operation", [operator.neg, operator.pos, operator.abs, operator.invert]
)
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_unary_operator_dtypes_against_numpy(operation, dtype):
    values = np.array([0, 2, -3, 5], dtype=dtype)[::-1]
    actual = qa.array(values[::-1].tolist(), dtype=dtype)[::-1]
    try:
        expected = operation(values)
    except TypeError:
        with pytest.raises(TypeError):
            operation(actual)
        return
    result = operation(actual)
    assert np.dtype(result.dtype) == expected.dtype
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("operation", [operator.add, operator.truediv, operator.eq])
@pytest.mark.parametrize("reverse", [False, True])
def test_float_scalar_operator_accepts_large_integer(operation, reverse):
    array = qa.array([1.0, 2.0])
    expected_array = np.array([1.0, 2.0])
    args = (2**63, array) if reverse else (array, 2**63)
    expected_args = (2**63, expected_array) if reverse else (expected_array, 2**63)
    np.testing.assert_array_equal(operation(*args).tolist(), operation(*expected_args))


def test_large_integer_comparisons_match_numpy():
    actual = qa.array([-2, 0, 2])
    expected = np.array([-2, 0, 2], dtype=np.int64)
    for name in (
        "less",
        "less_equal",
        "equal",
        "not_equal",
        "greater",
        "greater_equal",
    ):
        for scalar in (2**63, -(2**63) - 1):
            for reverse in (False, True):
                args = (scalar, actual) if reverse else (actual, scalar)
                expected_args = (scalar, expected) if reverse else (expected, scalar)
                result = getattr(qa, name)(*args)
                assert result.dtype is bool
                np.testing.assert_array_equal(
                    result.tolist(), getattr(np, name)(*expected_args)
                )


def test_large_integer_division_matches_numpy():
    actual = qa.array([0, 1])
    expected = np.array([0, 1])
    for scalar in (2**63, -(2**63) - 1):
        for reverse in (False, True):
            args = (scalar, actual) if reverse else (actual, scalar)
            expected_args = (scalar, expected) if reverse else (expected, scalar)
            with warnings.catch_warnings(record=True) as actual_warnings:
                warnings.simplefilter("always")
                result = qa.divide(*args)
            with warnings.catch_warnings(record=True) as expected_warnings:
                warnings.simplefilter("always")
                reference = np.divide(*expected_args)
            np.testing.assert_array_equal(result.tolist(), reference)
            assert (
                [str(w.message) for w in actual_warnings]
                == [str(w.message) for w in expected_warnings]
            )


@pytest.mark.parametrize("with_zero", [False, True])
@pytest.mark.parametrize("repeats", [1, 5])
def test_contiguous_division_matches_strided_fallback(with_zero, repeats):
    numerators = [float("nan"), -0.0, 0.0, 1.0, -1.0, float("inf"), 1e308] * repeats
    denominators = [2.0, -2.0, float("inf"), 1e-308, float("nan"), -1.0, 0.5] * repeats
    if with_zero:
        denominators[1] = -0.0
    a = qa.array([99.0] + numerators)[1:]
    b = qa.array(denominators)
    a_strided = qa.array([x for value in numerators for x in (value, 1.0)])[::2]
    b_strided = qa.array([x for value in denominators for x in (value, 1.0)])[::2]

    def run(left, right):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = qa.divide(left, right)
        return (
            result.shape,
            result.dtype,
            result.tobytes(),
            [(item.category, str(item.message)) for item in caught],
        )

    assert run(a, b) == run(a_strided, b_strided)
    for scalar in (2, -0.0, float("inf"), float("nan"), qa.array(2.0)):
        assert run(a, scalar) == run(a_strided, scalar)
        assert run(scalar, b) == run(scalar, b_strided)
    assert qa.divide(qa.zeros((0, 3)), 2).shape == (0, 3)


def test_contiguous_division_preserves_nan_and_float_flags():
    import ctypes
    import platform
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    left = np.array(
        [
            0x7FF8000000000000,
            0x7FF8000000000000,
            0x8000000000000000,
            0x7FF0000000000000,
            0x7FEFFFFFFFFFFFFF,
        ],
        dtype=np.uint64,
    )
    right = np.array(
        [
            0x3FF0000000000000,
            0x7FF8000000000000,
            0xBFF0000000000000,
            0x7FF0000000000000,
            0x3FE0000000000000,
        ],
        dtype=np.uint64,
    )
    a = qa.array(left.view(np.float64))
    b = qa.array(right.view(np.float64))
    a_strided = qa.array(np.repeat(left, 2).view(np.float64))[::2]
    b_strided = qa.array(np.repeat(right, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(numerator, denominator):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = qa.divide(numerator, denominator)
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        assert run(a, b) == run(a_strided, b_strided)
        assert run(a, 2.0) == run(a_strided, 2.0)
        assert run(2.0, b) == run(2.0, b_strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("zero_index", [0, 1, 2, 3, 4, 8])
def test_contiguous_division_checks_each_divisor_lane(zero_index):
    numerator = qa.full(9, 2.0)
    denominator = qa.full(9, 4.0)
    denominator[zero_index] = -0.0
    expected = [0.5] * 9
    expected[zero_index] = -float("inf")
    with pytest.warns(RuntimeWarning, match="divide by zero encountered in divide"):
        assert qa.divide(numerator, denominator).tolist() == expected


@pytest.mark.parametrize("size", [7, 8, 9, 16, 17, 33])
@pytest.mark.parametrize("zero_index", [None, 0, -1])
def test_vector_division_matches_strided_flags_and_warnings(size, zero_index):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    left = np.resize(
        np.array(
            [
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x8000000000000000,
                0x7FF0000000000000,
                0x7FEFFFFFFFFFFFFF,
                0x3FF0000000000000,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    right = np.resize(
        np.array(
            [
                0x3FF0000000000000,
                0x7FF8000000000000,
                0xBFF0000000000000,
                0x7FF0000000000000,
                0x3FE0000000000000,
                1,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    if zero_index is not None:
        right[zero_index] = 0x8000000000000000
    a = _typed_buffer_view(left.view(np.float64))
    b = _typed_buffer_view(right.view(np.float64))
    a_strided = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
    b_strided = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(x, y):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = qa.true_divide(x, y)
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        assert run(a, b) == run(a_strided, b_strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_named_operator_functions_match_numpy():
    actual = qa.array([[1, 2, 3], [4, 5, 6]])[:, ::-1]
    expected = np.array([[1, 2, 3], [4, 5, 6]])[:, ::-1]
    for name in (
        "add",
        "subtract",
        "multiply",
        "divide",
        "true_divide",
        "remainder",
        "mod",
        "power",
        "pow",
        "bitwise_and",
        "bitwise_or",
        "less",
        "less_equal",
        "equal",
        "not_equal",
        "greater",
        "greater_equal",
    ):
        for reverse in (False, True):
            args = (2, actual) if reverse else (actual, 2)
            expected_args = (2, expected) if reverse else (expected, 2)
            result = getattr(qa, name)(*args)
            reference = getattr(np, name)(*expected_args)
            assert result.shape == reference.shape
            np.testing.assert_array_equal(result.tolist(), reference)
    for name in (
        "abs",
        "absolute",
        "negative",
        "invert",
        "bitwise_not",
        "bitwise_invert",
    ):
        result = getattr(qa, name)(actual)
        reference = getattr(np, name)(expected)
        assert result.shape == reference.shape
        np.testing.assert_array_equal(result.tolist(), reference)
    assert qa.absolute is qa.abs
    assert qa.mod is qa.remainder
    assert qa.pow is qa.power
    assert qa.true_divide is qa.divide
    assert qa.bitwise_not is qa.invert
    assert qa.bitwise_invert is qa.invert


def _as_numpy_result(value):
    if isinstance(value, tuple):
        return tuple(_as_numpy_result(item) for item in value)
    if isinstance(value, qa.nvarray):
        return value.tolist()
    return value


@pytest.mark.parametrize(
    ("name", "left", "right", "dtype"),
    [
        ("floor_divide", [[-9, 7], [18, -17]], [2, -3], int),
        ("divmod", [[-9, 7], [18, -17]], [2, -3], int),
        ("bitwise_xor", [[-9, 7], [18, -17]], [2, -3], int),
        ("left_shift", [[-9, 7], [18, -17]], [2, 3], int),
        ("right_shift", [[-9, 7], [18, -17]], [2, 3], int),
        ("bitwise_xor", [[True, False], [False, True]], [False, True], bool),
        ("floor_divide", [[True, False], [False, True]], [True, True], bool),
        ("left_shift", [[True, False], [False, True]], [1, 2], bool),
        ("right_shift", [[True, False], [False, True]], [1, 2], bool),
    ],
)
def test_added_binary_functions_match_numpy(name, left, right, dtype):
    actual_left = qa.array(left, dtype=dtype)[:, ::-1]
    actual_right = qa.array(right, dtype=dtype)
    expected_left = np.array(left, dtype=dtype)[:, ::-1]
    expected_right = np.array(right, dtype=dtype)
    actual = getattr(qa, name)(actual_left, actual_right)
    expected = getattr(np, name)(expected_left, expected_right)
    np.testing.assert_array_equal(_as_numpy_result(actual), _as_numpy_result(expected))
    actual_parts = actual if isinstance(actual, tuple) else (actual,)
    expected_parts = expected if isinstance(expected, tuple) else (expected,)
    for actual_part, expected_part in zip(actual_parts, expected_parts):
        actual_dtype = np.dtype(actual_part.dtype)
        if dtype is bool and name in ("floor_divide", "left_shift", "right_shift"):
            assert actual_dtype.kind == expected_part.dtype.kind == "i"
        else:
            assert actual_dtype == expected_part.dtype


@pytest.mark.parametrize(
    ("operation", "numpy_operation", "values", "dtype", "scalar"),
    [
        (operator.floordiv, np.floor_divide, [-9, 7, 18], int, 3),
        (operator.xor, np.bitwise_xor, [-9, 7, 18], int, 3),
        (operator.lshift, np.left_shift, [1, 2, 3], int, 2),
        (operator.rshift, np.right_shift, [-9, 7, 18], int, 2),
        (divmod, np.divmod, [-9, 7, 18], int, 3),
    ],
)
def test_added_operators_and_reflected_operators_match_numpy(
    operation, numpy_operation, values, dtype, scalar
):
    actual = qa.array(values, dtype=dtype)
    expected = np.array(values, dtype=dtype)
    result = operation(actual, scalar)
    reference = numpy_operation(expected, scalar)
    np.testing.assert_array_equal(_as_numpy_result(result), _as_numpy_result(reference))
    result = operation(scalar, actual)
    reference = numpy_operation(scalar, expected)
    np.testing.assert_array_equal(_as_numpy_result(result), _as_numpy_result(reference))


@pytest.mark.parametrize(
    ("name", "numpy_name", "values"),
    [
        ("logical_not", "logical_not", [[0.0], [1.0], [float("nan")]]),
        ("logical_and", "logical_and", [[0.0], [1.0], [float("nan")]]),
        ("logical_or", "logical_or", [[0.0], [1.0], [float("nan")]]),
        ("logical_xor", "logical_xor", [[0.0], [1.0], [float("nan")]]),
    ],
)
def test_added_logical_functions_match_numpy(name, numpy_name, values):
    actual = qa.array(values)
    expected = np.array(values)
    if name == "logical_not":
        args, expected_args = (actual,), (expected,)
    else:
        args, expected_args = (actual, qa.array([0.0, 1.0])), (
            expected,
            np.array([0.0, 1.0]),
        )
    result = getattr(qa, name)(*args)
    reference = getattr(np, numpy_name)(*expected_args)
    np.testing.assert_array_equal(result.tolist(), reference)
    assert result.dtype is bool


def test_added_ufunc_out_matches_numpy():
    actual_out = qa.array([False, True, False])
    expected_out = np.array([False, True, False])
    result = qa.logical_xor([0, 1, 2], 1, out=actual_out)
    reference = np.logical_xor([0, 1, 2], 1, out=expected_out)
    assert result is actual_out
    np.testing.assert_array_equal(actual_out.tolist(), reference)

    quotient_out = qa.array([0, 0, 0])
    remainder_out = qa.array([0, 0, 0])
    quotient_reference = np.array([0, 0, 0])
    remainder_reference = np.array([0, 0, 0])
    result = qa.divmod([-7, 7, 8], 3, out=(quotient_out, remainder_out))
    reference = np.divmod([-7, 7, 8], 3, out=(quotient_reference, remainder_reference))
    assert result[0] is quotient_out
    assert result[1] is remainder_out
    np.testing.assert_array_equal(quotient_out.tolist(), reference[0])
    np.testing.assert_array_equal(remainder_out.tolist(), reference[1])


@pytest.mark.parametrize(
    ("operation", "numpy_operation", "values", "divisor"),
    [
        (qa.floor_divide, np.floor_divide, [7, 9], 0),
        (qa.floor_divide, np.floor_divide, [-(2**63)], -1),
        (qa.floor_divide, np.floor_divide, [0.0, 1.0], 0.0),
    ],
)
def test_floor_divide_warnings_match_numpy(operation, numpy_operation, values, divisor):
    actual = qa.array(values)
    expected = np.array(values)
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always")
        result = operation(actual, divisor)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        reference = numpy_operation(expected, divisor)
    np.testing.assert_array_equal(result.tolist(), reference)
    assert (
        [str(item.message) for item in actual_warnings]
        == [str(item.message) for item in expected_warnings]
    )


@pytest.mark.parametrize("numerator", [17, -17, -(2**63), 2**63 - 1])
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "reversed-rows"])
@pytest.mark.parametrize("exceptional", [False, True])
@pytest.mark.parametrize("paired", [False, True])
def test_reflected_floor_divide_repeated_divisors(
    numerator, layout, exceptional, paired
):
    values = np.array(list(range(-8, 0)) + list(range(1, 9)), dtype=np.int64)
    values = np.tile(values, 8)
    if exceptional:
        values[60:64] = [0, 33, -33, -(2**63)]
    if layout == "reversed-rows":
        values = values.reshape(2, 64)
    actual = qa.array(values.tolist(), dtype=int)
    if layout == "reversed":
        values, actual = values[::-1], actual[::-1]
    elif layout == "reversed-rows":
        values, actual = values[::-1, ::-1], actual[::-1, ::-1]
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always")
        result = divmod(numerator, actual) if paired else (numerator // actual,)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        reference = divmod(numerator, values) if paired else (numerator // values,)
    for output, expected in zip(result, reference):
        np.testing.assert_array_equal(output.tolist(), expected)
    assert (
        [str(item.message) for item in actual_warnings]
        == [str(item.message) for item in expected_warnings]
    )


def test_reflected_divmod_with_repeated_divisors_in_output():
    values = np.resize(np.array([-8, -1, 1, 3, 8], dtype=np.int64), 129)
    source = qa.array(values.tolist(), dtype=int)
    remainder = qa.empty(129, dtype=int)
    quotient, actual_remainder = qa.divmod(-17, source, out=(source, remainder))
    assert quotient is source and actual_remainder is remainder
    expected_quotient, expected_remainder = np.divmod(-17, values)
    np.testing.assert_array_equal(quotient, expected_quotient)
    np.testing.assert_array_equal(remainder, expected_remainder)


@pytest.mark.parametrize("changed_tail", [False, True])
def test_integer_divmod_repeated_operands_with_aliased_outputs(changed_tail):
    values = np.resize([np.iinfo(np.int64).min, 17, -19, 5, 3, 1, -9], 1024)
    divisors = np.resize(np.array([-1, 0, 3], dtype=np.int64), 1024)
    if changed_tail:
        divisors[-1] = 5
    left = qa.array(values.tolist(), dtype=int)
    right = qa.array(divisors.tolist(), dtype=int)

    with pytest.warns(RuntimeWarning) as expected_warnings:
        expected = np.divmod(values, divisors)
    with pytest.warns(RuntimeWarning) as actual_warnings:
        result = qa.divmod(left, right, out=(right, left))

    assert result[0] is right and result[1] is left
    np.testing.assert_array_equal(right, expected[0])
    np.testing.assert_array_equal(left, expected[1])
    assert (
        [str(item.message) for item in actual_warnings]
        == [str(item.message) for item in expected_warnings]
    )


@pytest.mark.parametrize(
    ("operation", "numpy_operation", "values", "scalar", "dtype"),
    [
        (operator.ifloordiv, operator.ifloordiv, [9, -9, 18], 3, int),
        (operator.imod, operator.imod, [9, -9, 18], 4, int),
        (operator.ipow, operator.ipow, [2, 3, 4], 2, int),
        (operator.iand, operator.iand, [3, 5, 6], 3, int),
        (operator.ior, operator.ior, [3, 5, 6], 3, int),
        (operator.ixor, operator.ixor, [3, 5, 6], 3, int),
        (operator.ilshift, operator.ilshift, [3, 5, 6], 2, int),
        (operator.irshift, operator.irshift, [3, 5, 6], 1, int),
    ],
)
def test_added_inplace_operators_match_numpy(
    operation, numpy_operation, values, scalar, dtype
):
    actual = qa.array(values, dtype=dtype)
    expected = np.array(values, dtype=dtype)
    result = operation(actual, scalar)
    reference = numpy_operation(expected, scalar)
    assert result is actual
    np.testing.assert_array_equal(actual.tolist(), reference)


@pytest.mark.parametrize(
    "name",
    [
        "add",
        "subtract",
        "multiply",
        "remainder",
        "mod",
        "power",
        "pow",
        "bitwise_and",
        "bitwise_or",
        "less",
        "less_equal",
        "equal",
        "not_equal",
        "greater",
        "greater_equal",
    ],
)
def test_named_binary_output(name):
    values = [[1, 2, 3], [4, 5, 6]]
    reference = getattr(np, name)(np.array(values), 2)
    actual = qa.zeros(
        reference.shape, dtype=bool if reference.dtype.kind == "b" else int
    )
    result = getattr(qa, name)(qa.array(values), 2, out=actual)
    assert result is actual
    np.testing.assert_array_equal(result.tolist(), reference)


@pytest.mark.parametrize(
    "name", ["abs", "absolute", "negative", "invert", "bitwise_not", "bitwise_invert"]
)
def test_named_unary_output(name):
    values = [-1, 2, -3]
    actual = qa.zeros(3, dtype=int)
    result = getattr(qa, name)(qa.array(values), out=actual)
    reference = getattr(np, name)(np.array(values))
    assert result is actual
    np.testing.assert_array_equal(result.tolist(), reference)


def test_output_overlap_and_validation():
    actual = qa.array([1, 2, 3, 4])
    expected = np.array([1, 2, 3, 4])
    qa.add(actual[:-1], 10, out=actual[1:])
    np.add(expected[:-1], 10, out=expected[1:])
    np.testing.assert_array_equal(actual.tolist(), expected)

    output = qa.array([False, False])
    assert qa.less(qa.array([1, 2]), 2**64, out=output) is output
    assert output.tolist() == [True, True]
    assert qa.add([], 1, out=qa.array([], dtype=float)).tolist() == []
    tuple_output = qa.zeros(2, dtype=int)
    assert qa.add([1, 2], 3, out=(tuple_output,)) is tuple_output
    assert tuple_output.tolist() == [4, 5]
    with pytest.raises(TypeError, match="result dtype"):
        qa.add([1.5], 2, out=qa.array([0]))
    widened = qa.zeros(1)
    assert qa.add([1], 2, out=widened) is widened
    assert widened.tolist() == [3.0]
    with pytest.raises(ValueError, match="incompatible shape"):
        qa.add([1, 2], 2, out=qa.array([0]))
    scalar_output = qa.zeros(1, dtype=int)
    assert qa.add(1, 2, out=scalar_output) is scalar_output
    assert scalar_output.tolist() == [3]
    empty = qa.zeros((3, 0, 2))[::-1, :, ::-1]
    assert qa.add(empty, 1, out=empty) is empty


@pytest.mark.parametrize("name", ["add", "less", "divide"])
def test_output_can_expand_broadcast_result(name):
    a = qa.array([[1.0], [2.0]])
    b = qa.array([[1.0, 2.0]])
    dtype = bool if name == "less" else float
    output = qa.zeros((3, 2, 2), dtype=dtype)
    assert getattr(qa, name)(a, b, out=output) is output
    np.testing.assert_allclose(
        output,
        np.broadcast_to(getattr(np, name)(np.asarray(a), np.asarray(b)), output.shape),
    )


def test_output_rejects_repeated_elements_and_overlapping_divmod_destinations():
    buffer = np.arange(6, dtype=np.int64)
    view = np.lib.stride_tricks.as_strided(buffer, shape=(2, 2), strides=(8, 8))
    with pytest.raises(ValueError, match="out elements must not overlap"):
        qa.add(qa.ones((2, 2), dtype=int), 1, out=qa.asarray(view))
    target = qa.zeros(6, dtype=int)
    with pytest.raises(ValueError, match="out arrays must not overlap"):
        qa.divmod([3, 7, 11], 2, out=(target[:3], target[1:4]))
    q, r = target[::2], target[1::2]
    result = qa.divmod([3, 7, 11], 2, out=(q, r))
    assert result[0] is q and result[1] is r
    assert target.tolist() == [1, 1, 3, 1, 5, 1]


def test_divmod_output_views_and_input_overlap():
    values = [3, 7, 11]
    q_target = qa.array([0, *values, 0])
    r_target = qa.zeros(5, dtype=int)
    q, r = q_target[1:-1], r_target[1:-1]
    result = qa.divmod(q, 2, out=(q, r))
    assert result[0] is q and result[1] is r
    assert q_target.tolist() == [0, 1, 3, 5, 0]
    assert r_target.tolist() == [0, 1, 1, 1, 0]


@pytest.mark.parametrize("missing", [0, 1])
def test_partial_float_divmod_shares_requested_shifted_output(missing):
    data = np.linspace(0.2, 0.8, 25)
    source = qa.frombuffer(data[:-1]).reshape(8, 3)
    destination = qa.frombuffer(data[1:]).reshape(8, 3)
    expected = qa.divmod(source.copy(), 0.3)
    out = (None, destination) if missing == 0 else (destination, None)

    result = qa.divmod(source, 0.3, out=out)

    assert result[1 - missing] is destination
    assert result[missing] is not source and result[missing] is not destination
    assert tuple(value.tobytes() for value in result) == tuple(
        value.tobytes() for value in expected
    )


@pytest.mark.parametrize("operation", [qa.divmod, qa.floor_divide])
@pytest.mark.parametrize("divisor", [2.0, 2.0**-240, -(2.0**-240)])
@pytest.mark.parametrize("incoming", [0, 0x2, 0x12])
def test_apple_binary_division_flags_match_scalar(operation, divisor, incoming):
    import gc
    import platform

    if sys.platform != "darwin" or platform.machine() != "arm64":
        pytest.skip("requires Apple ARM64 scalar fmod")
    values = np.linspace(0.2, 0.8, 64)
    contiguous = qa.array(values)
    strided = qa.array(np.repeat(values, 2))[::2]
    fenv = ctypes.CDLL(None)
    saved = (ctypes.c_uint64 * 8)()
    exceptions = 0x9F
    assert fenv.fegetenv(ctypes.byref(saved)) == 0
    gc_was_enabled = gc.isenabled()
    gc.disable()

    def run(source):
        assert fenv.feclearexcept(exceptions) == 0
        if incoming:
            assert fenv.feraiseexcept(incoming) == 0
        result = operation(source, divisor)
        flags = fenv.fetestexcept(exceptions)
        assert flags & incoming == incoming
        outputs = result if isinstance(result, tuple) else (result,)
        return tuple(output.tobytes() for output in outputs), flags

    try:
        assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetenv(ctypes.byref(saved)) == 0
        if gc_was_enabled:
            gc.enable()


@pytest.mark.parametrize("dtype, decimals", [(int, -1), (bool, 0), (float, 1)])
def test_round_output_matches_result_dtype(dtype, decimals):
    source = qa.array([4, 18, 29], dtype=dtype)
    expected = qa.round(source, decimals)
    output = qa.zeros(source.shape, dtype=dtype)
    assert qa.round(source, decimals, out=output) is output
    assert output.tolist() == expected.tolist()


def test_where_keyword_removed_and_selection_retained():
    for operation, args in (
        (qa.add, ([1], 1)),
        (qa.negative, ([1],)),
        (qa.sum, ([1],)),
        (qa.array([1]).mean, ()),
    ):
        with pytest.raises(TypeError, match="where"):
            operation(*args, where=True)
    assert qa.where([True, False], [1, 2], 0).tolist() == [1, 0]


@pytest.mark.parametrize("name", ["add", "subtract", "multiply"])
@pytest.mark.parametrize("layout", ["contiguous", "strided", "reversed"])
def test_integer_arithmetic_broadcast_strided_output(name, layout):
    values = np.arange(24, dtype=np.int64).reshape(3, 2, 4) - 7
    values[0, 0, :2] = [2**63 - 1, -(2**63)]
    right = np.array([3, -2, 2**63 - 1, -(2**63)], dtype=np.int64)
    storage_shape = (3, 2, 4 if layout == "contiguous" else 8)
    actual_storage = qa.full(storage_shape, 37, dtype=int)
    expected_storage = np.full(storage_shape, 37, dtype=np.int64)
    selection = {
        "contiguous": (slice(None), slice(None), slice(0, 4)),
        "strided": (slice(None), slice(None), slice(None, None, 2)),
        "reversed": (slice(None, None, -1), slice(None), slice(None, None, -2)),
    }[layout]
    actual, expected = actual_storage[selection], expected_storage[selection]
    a = qa.array(values)[:, ::-1, ::-1]
    b = qa.array(right)[::-1]
    result = getattr(qa, name)(a, b, out=actual)
    getattr(np, name)(values[:, ::-1, ::-1], right[::-1], out=expected)
    assert result is actual
    np.testing.assert_array_equal(actual_storage.tolist(), expected_storage)


@pytest.mark.parametrize("name", ["add", "subtract", "multiply"])
@pytest.mark.parametrize("external", [False, True])
def test_integer_arithmetic_overlapping_output(name, external):
    source = np.array([1, -2, 3, 2**63 - 1, -5, 6, 7], dtype=np.int64)
    expected = source.copy()
    actual = (
        _typed_buffer_view(source, dtype=int, writable=True)
        if external
        else qa.array(source)
    )
    other = qa.array([3, 4, 5, 6, 7, 8])
    getattr(qa, name)(actual[:-1], other, out=actual[1:])
    getattr(np, name)(expected[:-1], [3, 4, 5, 6, 7, 8], out=expected[1:])
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("operation", [qa.add, qa.multiply])
@pytest.mark.parametrize("layout", ["separate", "same", "shifted"])
def test_packed_float_vector_arithmetic_output(operation, layout):
    values = np.linspace(-1.0, 1.0, 130)
    other = np.linspace(0.125, 1.0, 129)
    storage = qa.array(values)
    left, right = storage[:-1], qa.array(other)
    if layout == "separate":
        output = qa.empty(129)
    elif layout == "same":
        output = left
    else:
        output = storage[1:]
    expected = getattr(np, operation.__name__)(values[:-1], other)
    assert operation(left, right, out=(output,)) is output
    np.testing.assert_array_equal(output, expected)


@pytest.mark.parametrize("operation", [qa.add, qa.multiply])
@pytest.mark.parametrize("size", [128, 129, 9801])
@pytest.mark.parametrize("layout", ["separate", "same", "shifted"])
def test_packed_float_arithmetic_output_preserves_nan_and_warnings(
    operation, size, layout
):
    values = np.linspace(-1.0, 1.0, size + 1)
    other = np.linspace(0.125, 1.0, size)
    values.view(np.uint64)[size - 1] = 0x7FF8000000000000
    other.view(np.uint64)[size - 1] = 0x7FF8000000000000
    values.view(np.uint64)[size // 2] = 0x7FF8000000000000
    other.view(np.uint64)[size // 3] = 0x7FF8000000000000
    storage = qa.array(values)
    left, right = storage[:-1], qa.array(other)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        expected = operation(left, right).tobytes()
    output = (
        qa.empty(size)
        if layout == "separate"
        else left if layout == "same" else storage[1:]
    )
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        assert operation(left, right, out=output) is output
    assert output.tobytes() == expected
    assert (
        {str(w.message) for w in actual_warnings}
        == {str(w.message) for w in expected_warnings}
    )


@pytest.mark.parametrize("shape", [(32767,), (32768,), (128, 256), (129, 256)])
@pytest.mark.parametrize("column_major", [False, True])
def test_dense_divide_reused_output_exception_replay(shape, column_major):
    if len(shape) == 1 and column_major:
        pytest.skip("one-dimensional layout has no column-major distinction")
    size = math.prod(shape)
    values = np.linspace(-1.0, 1.0, size).reshape(shape)
    divisors = np.linspace(0.125, 2.0, size).reshape(shape)
    if column_major:
        values, divisors = values.T.copy().T, divisors.T.copy().T
    a, b = qa.asarray(values.copy(order="K")), qa.asarray(divisors.copy(order="K"))
    out = qa.asarray(np.empty_like(values, order="K"))
    for _ in range(12):
        assert qa.divide(a, b, out=out) is out
    np.testing.assert_array_equal(out, values / divisors)
    values.flat[17] = 0.0
    divisors.flat[17] = 0.0
    divisors.flat[29] = -0.0
    values.flat[size // 2] = np.array([0x7FF8000000000000], dtype=np.uint64).view(
        float
    )[0]
    divisors.flat[size // 2] = np.array([0x7FF8000000000000], dtype=np.uint64).view(
        float
    )[0]
    a = qa.asarray(values.copy(order="K"))
    b = qa.asarray(divisors.copy(order="K"))
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        expected = qa.divide(a, b)
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        assert qa.divide(a, b, out=out) is out
    assert out.tobytes() == expected.tobytes()
    assert (
        {str(w.message) for w in actual_warnings}
        == {str(w.message) for w in expected_warnings}
    )


@pytest.mark.parametrize("name", ["add", "subtract", "multiply", "divide"])
@pytest.mark.parametrize("column_major", [False, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_packed_matrix_scalar_arithmetic_reuses_output(name, column_major, reverse):
    values = np.linspace(-1.0, 1.01, 513 * 3).reshape(513, 3)
    if column_major:
        values = np.asfortranarray(values)
        output = qa.empty((3, 513)).T
    else:
        output = qa.empty((513, 3))
    source = qa.asarray(values)
    args = (0.3, source) if reverse else (source, 0.3)
    reference = (0.3, values) if reverse else (values, 0.3)
    assert getattr(qa, name)(*args, out=output) is output
    np.testing.assert_array_equal(output, getattr(np, name)(*reference))


@pytest.mark.parametrize("name", ["floor_divide", "remainder"])
@pytest.mark.parametrize("divisor", [0.3, -0.3])
def test_bounded_scalar_division_reuses_output_at_quotient_boundaries(name, divisor):
    unit = abs(divisor)
    boundaries = np.arange(1, 4) * unit
    magnitude = np.concatenate([
        np.nextafter(boundaries, 0.0),
        boundaries,
        np.nextafter(boundaries, np.inf),
    ])
    values = np.copysign(np.resize(magnitude, (129, 3)), divisor)
    out = qa.empty(values.shape)
    assert getattr(qa, name)(qa.asarray(values), divisor, out=out) is out
    expected = getattr(np, name)(values, divisor)
    np.testing.assert_array_equal(
        np.asarray(out).view(np.uint64), expected.view(np.uint64)
    )


def test_mixed_power_overlapping_output():
    values = np.arange(40, dtype=float).reshape(8, 5) % 5 - 2
    expected = values.copy()
    actual = qa.array(values)
    qa.power(actual[:, :-1], qa.array([0, 1, 2, 4]), out=actual[:, 1:])
    np.power(expected[:, :-1], [0, 1, 2, 4], out=expected[:, 1:])
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize(
    "name",
    [
        "sin",
        "cos",
        "tan",
        "arccos",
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
    ],
)
def test_reversed_contiguous_unary_matches_strided_state(name):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    bits = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                0x3FE0000000000000,
                0xBFF0000000000000,
                0x7FF0000000000000,
                0x7FF8000000000000,
                0x7FF8000000000000,
            ],
            dtype=np.uint64,
        ),
        (4, 7),
    )
    fast = _typed_buffer_view(bits.view(np.float64))[::-1, ::-1]
    general = _typed_buffer_view(np.repeat(bits, 2, axis=1).view(np.float64))[:, ::2][
        ::-1, ::-1
    ]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    was_enabled = gc.isenabled()
    gc.disable()

    def run(source):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            result = getattr(qa, name)(source)
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(fast) == run(general)
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if was_enabled:
            gc.enable()


@pytest.mark.parametrize("name", ["sin", "arccos", "arctan", "exp"])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("shape", [(2, 1, 7), (2, 1, 3, 7)])
def test_reversed_contiguous_unary_multidimensional_inputs(name, dtype, shape):
    values = (np.arange(np.prod(shape)).reshape(shape) % 3 - 1).astype(dtype)
    fast = qa.array(values, dtype=dtype)[..., ::-1]
    general = qa.array(np.repeat(values, 2, axis=-1), dtype=dtype)[..., ::2][..., ::-1]
    for axis in range(len(shape) - 1):
        selection = (slice(None),) * axis + (slice(None, None, -1),)
        fast, general = fast[selection], general[selection]
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        actual = getattr(qa, name)(fast).tobytes()
        expected = getattr(qa, name)(general).tobytes()
    if dtype is float and name in ("sin", "arccos", "arctan", "exp"):
        actual_values = np.frombuffer(actual, dtype=np.float64)
        expected_values = np.frombuffer(expected, dtype=np.float64)
        np.testing.assert_array_max_ulp(actual_values, expected_values, maxulp=4)
        zeros = expected_values == 0
        np.testing.assert_array_equal(
            actual_values[zeros].view(np.uint64), expected_values[zeros].view(np.uint64)
        )
    else:
        assert actual == expected


@pytest.mark.parametrize(
    ("name", "mixed"),
    [
        ("add", False),
        ("floor_divide", False),
        ("equal", False),
        ("not_equal", False),
        ("add", True),
        ("equal", True),
    ],
)
def test_broadcast_transposed_reversed_output(name, mixed):
    values = np.arange(12, dtype=np.int64).reshape(4, 3) - 5
    right = np.array([2, 3, 5], dtype=float if mixed else int)
    dtype = bool if name in ("equal", "not_equal") else float if mixed else int
    storage = qa.full((3, 8), 1, dtype=dtype)
    expected_storage = np.full((3, 8), 1, dtype=dtype)
    out = storage.T[::-2, ::-1]
    expected = expected_storage.T[::-2, ::-1]
    result = getattr(qa, name)(qa.array(values), qa.array(right), out=out)
    getattr(np, name)(values, right, out=expected)
    assert result is out
    np.testing.assert_array_equal(storage.tolist(), expected_storage)


@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize("dtype", [int, bool])
@pytest.mark.parametrize("ndim", [2, 3])
def test_integer_logical_broadcast_strided_output(name, dtype, ndim):
    shape = (4, 3) if ndim == 2 else (2, 4, 3)
    values = (np.arange(np.prod(shape)).reshape(shape) % 5 - 2).astype(dtype)
    right = np.array([0, 1, 2], dtype=dtype)
    storage_shape = shape[:-1] + (6,)
    storage = qa.full(storage_shape, True, dtype=bool)
    expected_storage = np.full(storage_shape, True, dtype=bool)
    out, expected = storage[::-1, ..., ::-2], expected_storage[::-1, ..., ::-2]
    a = qa.array(values)[::-1, ..., ::-1]
    b = qa.array(right)[::-1]
    assert getattr(qa, name)(a, b, out=out) is out
    getattr(np, name)(values[::-1, ..., ::-1], right[::-1], out=expected)
    np.testing.assert_array_equal(storage.tolist(), expected_storage)


@pytest.mark.parametrize("size", [0, 7, 8, 9, 17, 33])
@pytest.mark.parametrize("nan_position", [0, -1])
def test_logical_xor_float_simd_matches_strided_flags(size, nan_position):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    left = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                0x3FF0000000000000,
                0x7FF8000000000000,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    right = np.resize(
        np.array(
            [
                0x3FF0000000000000,
                0,
                0x7FF0000000000000,
                0x7FF8000000000000,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    if size:
        right[nan_position] = 0x7FF8000000000000
    fast_a = _typed_buffer_view(left.view(np.float64))
    fast_b = _typed_buffer_view(right.view(np.float64))
    slow_a = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
    slow_b = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(a, b):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.logical_xor(a, b)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(fast_a, fast_b) == run(slow_a, slow_b)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("name", ["remainder", "mod", "floor_divide"])
def test_float_remainder_overlapping_output(name):
    values = (np.arange(48 * 4).reshape(48, 4) % 17 - 8).astype(float)
    expected = values.copy()
    actual = qa.array(values)
    getattr(qa, name)(actual[:, :-1], qa.array([1, -3, 5]), out=actual[:, 1:])
    getattr(np, name)(expected[:, :-1], [1, -3, 5], out=expected[:, 1:])
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("name", ["power", "remainder", "floor_divide"])
@pytest.mark.parametrize("external", [False, True])
def test_integer_broadcast_overlapping_output(name, external):
    values = np.array([3, -2, 4, 5, 6, 7, 8], dtype=np.int64)
    expected = values.copy()
    actual = (
        _typed_buffer_view(values, dtype=int, writable=True)
        if external
        else qa.array(values)
    )
    right = qa.array([2])
    getattr(qa, name)(actual[:-1], right, out=actual[1:])
    getattr(np, name)(expected[:-1], [2], out=expected[1:])
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_remainder_zero_and_sign_match_numpy(dtype):
    values = [0, 1, 2] if dtype is not float else [-4, -0.0, 0.0, 4]
    actual = qa.array(values, dtype=dtype)
    expected = np.array(values, dtype=dtype)
    for divisor in (0, 2, -2):
        with warnings.catch_warnings(record=True) as actual_warnings:
            warnings.simplefilter("always")
            result = qa.remainder(actual, divisor)
        with warnings.catch_warnings(record=True) as expected_warnings:
            warnings.simplefilter("always")
            reference = np.remainder(expected, divisor)
        np.testing.assert_array_equal(result.tolist(), reference)
        if dtype is float:
            np.testing.assert_array_equal(
                np.signbit(result.tolist()), np.signbit(reference)
            )
        assert (
            [str(w.message) for w in actual_warnings]
            == [str(w.message) for w in expected_warnings]
        )


def test_small_float_remainder_exact_result_owns_storage():
    left = qa.array([-0.25, 0.5, 0.75])
    right = qa.array([-1.0, 1.0, 2.0])
    result = qa.remainder(left, right)
    assert result.tobytes() == left.tobytes()
    result[0] = 0.0
    assert left[0] == -0.25


@pytest.mark.parametrize("change_tail", [False, True])
def test_float_floor_divide_periodic_pairs_check_tail(change_tail):
    left = np.resize(np.arange(1, 20, dtype=float) / 20, 1025)
    right = np.resize(np.arange(3, 26, dtype=float) / 17, 1025)
    if change_tail:
        right[-1] = 0.03125
    result = qa.floor_divide(qa.asarray(left), qa.asarray(right))
    np.testing.assert_array_equal(result, np.floor_divide(left, right))


def test_float_operator_warnings_match_numpy():
    values = [float("nan"), float("inf"), -float("inf"), -1.0, -0.0, 0.0, 1.0]
    actual = qa.array(values)
    expected = np.array(values)
    for name, scalar in (
        ("add", float("inf")),
        ("multiply", 0.0),
        ("divide", 0.0),
        ("remainder", 0.0),
        ("power", 0.5),
    ):
        with warnings.catch_warnings(record=True) as actual_warnings:
            warnings.simplefilter("always")
            result = getattr(qa, name)(actual, scalar)
        with warnings.catch_warnings(record=True) as expected_warnings:
            warnings.simplefilter("always")
            reference = getattr(np, name)(expected, scalar)
        np.testing.assert_array_equal(result.tolist(), reference)
        mask = ~np.isnan(reference)
        np.testing.assert_array_equal(
            np.signbit(np.array(result.tolist())[mask]), np.signbit(reference[mask])
        )
        assert (
            [str(w.message) for w in actual_warnings]
            == [str(w.message) for w in expected_warnings]
        )
    exponents = [0.5] * len(values)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        result = qa.power(actual, exponents)
        reference = np.power(expected, exponents)
    np.testing.assert_array_equal(result.tolist(), reference)
    np.testing.assert_array_equal(np.signbit(result.tolist()), np.signbit(reference))


@pytest.mark.parametrize(
    "exponents",
    [
        0.5,
        qa.array(0.5),
        [0.5, 0.5, 0.5, 0.5],
        [[0.5], [1.5]],
        [[0.5], [0.5], [0.5]],
    ],
)
@pytest.mark.parametrize("reverse", [False, True])
def test_float_power_is_consistent_across_broadcast_layouts(exponents, reverse):
    values = [[float("-inf"), -0.0, -4.0, 4.0]]
    actual = qa.array(values)
    expected = np.array(values)
    if reverse:
        actual = actual[:, ::-1]
        expected = expected[:, ::-1]
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always")
        result = qa.power(actual, exponents)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always")
        operand = exponents.tolist() if isinstance(exponents, qa.nvarray) else exponents
        if np.isscalar(operand):
            reference = np.power(expected, operand)
        else:
            bases, powers = np.broadcast_arrays(expected, operand)
            reference = np.power(bases.copy(), powers.copy())
    np.testing.assert_array_equal(result.tolist(), reference)
    mask = ~np.isnan(reference)
    np.testing.assert_array_equal(
        np.signbit(np.array(result.tolist())[mask]), np.signbit(reference[mask])
    )
    assert (
        [str(w.message) for w in actual_warnings]
        == [str(w.message) for w in expected_warnings]
    )


def test_named_matmul_matches_operator():
    for left, right in (
        ([1, 2], [3, 4]),
        ([[1, 2], [3, 4]], [3, 4]),
        ([[1, 2], [3, 4]], [[5, 6], [7, 8]]),
    ):
        result = qa.matmul(left, right)
        reference = np.matmul(left, right)
        if isinstance(result, qa.nvarray):
            assert result.shape == reference.shape
            np.testing.assert_array_equal(result.tolist(), reference)
        else:
            assert reference.shape == ()
            np.testing.assert_array_equal(result, reference)
    with pytest.raises(ValueError):
        qa.matmul(1, [1])
    with pytest.raises(NotImplementedError):
        qa.matmul([[[1]]], [[[1]]])


@pytest.mark.parametrize(
    "left_slice", [slice(None), slice(None, None, -1), slice(None, None, 2)]
)
@pytest.mark.parametrize("right_slice", [slice(None), slice(None, None, -1)])
@pytest.mark.parametrize("columns", [11, 12])
def test_integer_matrix_product_strided_columns_wraparound(
    left_slice, right_slice, columns
):
    left_data = np.array(
        [
            [2**62, -3, 5, -(2**63), 7, 9, -11, 13, 17, -19],
            [-5, 2**62, 3, 7, 11, -13, 17, 19, -23, 29],
            [2, 3, 5, 7, 11, 13, -(2**63), 19, 23, 29],
            [29, 23, 19, 17, -13, 11, 7, 5, 3, -2],
            [0, 3, -5, 7, -11, 2**62, 17, 19, 23, -29],
        ],
        dtype=np.int64,
    )
    right_data = np.arange(10 * columns, dtype=np.int64).reshape(10, columns) - 60
    right_data[3, 4] = 2**62
    left = qa.array(left_data.tolist())[:, left_slice]
    right = qa.array(right_data.tolist())[left_slice, right_slice]
    expected = left_data[:, left_slice] @ right_data[left_slice, right_slice]
    np.testing.assert_array_equal((left @ right).tolist(), expected)


@pytest.mark.parametrize(
    "operation",
    [
        operator.add,
        operator.sub,
        operator.mul,
        operator.truediv,
        operator.mod,
        operator.pow,
        operator.and_,
        operator.or_,
        operator.lt,
        operator.le,
        operator.eq,
        operator.ne,
        operator.gt,
        operator.ge,
    ],
)
def test_python_scalar_operator_does_not_construct_scalar_array(monkeypatch, operation):
    arrays = [qa.array([1, 2, 3]), qa.array([1, 2, 3])[::-1], qa.array(1)]

    def reject_array_construction(*args, **kwargs):
        raise AssertionError("scalar operand was converted to an array")

    monkeypatch.setattr(qa, "array", reject_array_construction)
    for array in arrays:
        operation(array, 2)
        operation(2, array)


@pytest.mark.parametrize(
    "operation", [operator.iadd, operator.isub, operator.imul, operator.itruediv]
)
def test_inplace_float_operations_and_views(operation):
    data = np.array([1.0, -0.0, 3.0, -4.0, np.inf, np.nan])
    for selection in (
        slice(None),
        slice(1, 5),
        slice(None, None, -1),
        slice(None, None, 2),
    ):
        for array_operand in (False, True):
            expected = data.copy()
            actual = qa.array(data.tolist())
            expected_view, actual_view = expected[selection], actual[selection]
            rhs = np.full(expected_view.shape, 3.0) if array_operand else 3
            actual_rhs = qa.array(rhs.tolist()) if array_operand else rhs
            result = operation(actual_view, actual_rhs)
            operation(expected_view, rhs)
            assert result is actual_view
            np.testing.assert_array_equal(actual.tolist(), expected)
            np.testing.assert_array_equal(
                np.signbit(actual.tolist()), np.signbit(expected)
            )

    original = qa.array([1.0, 2.0, 3.0, 4.0])
    actual_view = original[1:]
    operation(actual_view, original[:-1])
    expected = np.array([1.0, 2.0, 3.0, 4.0])
    operation(expected[1:], expected[:-1])
    np.testing.assert_array_equal(original.tolist(), expected)

    empty = qa.array([1.0])[0:0]
    assert operation(empty, 3).tolist() == []
    # An int too big for int64 meets a float array as a float64.
    single = qa.array([1.0])
    assert operation(single, 2**63) is single
    assert single.tolist() == [operation(1.0, 2.0**63)]


@pytest.mark.parametrize(
    "operation", [operator.add, operator.sub, operator.mul, operator.truediv]
)
@pytest.mark.parametrize("values", [(1.0, 2.0), (1.0, 2.0, 3.0)])
def test_tuple_operands_with_rows(operation, values):
    a = qa.array((tuple(value + 3 for value in values),))
    row = a[0]
    reference = np.array(tuple(row))
    for left, right, expected_left, expected_right in (
        (row, values, reference, values),
        (values, row, values, reference),
    ):
        result = operation(left, right)
        assert isinstance(result, qa.nvarray)
        np.testing.assert_allclose(
            result.tolist(), operation(expected_left, expected_right)
        )
    np.testing.assert_array_equal(a[0].tolist(), reference)
    with pytest.raises(ValueError):
        operation(row, (1.0, 2.0, 3.0, 4.0))


@pytest.mark.parametrize(
    "operation", [operator.add, operator.sub, operator.mul, operator.truediv]
)
def test_tuple_float_subclass_and_mixed_types_use_general_conversion(operation):
    class FloatSubclass(float):
        pass

    row = qa.array([4.0, 6.0, 8.0])
    for values in ((FloatSubclass(2.0), 3.0, 4.0), (2.0, 3, 4.0)):
        converted = qa.array(values)
        assert operation(row, values).tobytes() == operation(row, converted).tobytes()
        assert operation(values, row).tobytes() == operation(converted, row).tobytes()


@pytest.mark.parametrize(
    "operation", [operator.iadd, operator.isub, operator.imul, operator.itruediv]
)
def test_inplace_tuple_operand_updates_row(operation):
    a = qa.array(((4.0, 6.0, 8.0), (1.0, 2.0, 3.0)))
    expected = operation(np.array([4.0, 6.0, 8.0]), (1.0, 2.0, 4.0))
    row = a[0]
    assert operation(row, (1.0, 2.0, 4.0)) is row
    np.testing.assert_array_equal(a[0].tolist(), expected)
    assert a[1].tolist() == [1.0, 2.0, 3.0]


def test_tuple_operand_row_augmented_assignment_and_chain():
    a = qa.array(((4.0, 5.0, 6.0),))
    result = ((1, 2, 3) + a[0] - (1, 1, 1)) * 2
    assert tuple(result) == (8.0, 12.0, 16.0)
    a[0] += (1, 2, 3)
    assert a[0].tolist() == [5.0, 7.0, 9.0]
    readonly = _typed_buffer_view(np.array([[4.0, 5.0, 6.0]]))
    with pytest.raises(ValueError, match="read-only"):
        readonly[0] += (1, 2, 3)


@pytest.mark.filterwarnings("ignore:invalid value encountered:RuntimeWarning")
@pytest.mark.parametrize(
    "operation", [operator.iadd, operator.isub, operator.imul, operator.itruediv]
)
def test_inplace_float_special_values_and_self_operand(operation):
    data = np.array([1.0, -0.0, np.inf, np.nan])
    for scalar in (-2.0, float("inf"), float("nan")):
        actual = qa.array(data.tolist())
        with np.errstate(invalid="ignore"):
            expected = operation(data.copy(), scalar)
        operation(actual, scalar)
        np.testing.assert_array_equal(actual.tolist(), expected)
        np.testing.assert_array_equal(np.signbit(actual.tolist()), np.signbit(expected))

    expected = np.array([1.0, 2.0, 3.0])
    actual = qa.array(expected.tolist())
    operation(actual, actual)
    operation(expected, expected)
    np.testing.assert_array_equal(actual.tolist(), expected)


def test_inplace_division_zero_warns_before_mutation_if_warning_is_error():
    a = qa.array([1.0, 0.0, 3.0])
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        with pytest.raises(RuntimeWarning, match="divide by zero"):
            a /= qa.array([1.0, 0.0, 0.0])
    assert a.tolist() == [1.0, 0.0, 3.0]


def test_distinct_array_assignment_handles_strides_and_dtypes():
    target = qa.zeros(6)
    target[::-2] = qa.array([1.0, 2.0, 3.0])
    assert target.tolist() == [0.0, 3.0, 0.0, 2.0, 0.0, 1.0]
    target[::2] = qa.array([4, 5, 6])
    assert target.tolist() == [4.0, 3.0, 5.0, 2.0, 6.0, 1.0]


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_distinct_2d_strided_assignment_preserves_bits(dtype):
    if dtype is bool:
        raw = np.resize(np.array([0, 1, 2, 128, 255], dtype=np.uint8), 12).reshape(4, 3)
        values = raw.view(np.bool_)
    else:
        raw = np.resize(
            np.array(
                [
                    0,
                    0x8000000000000000,
                    0x7FF8000000000000,
                    0x7FF8000000000000,
                ],
                dtype=np.uint64,
            ),
            12,
        ).reshape(4, 3)
        values = raw.view(np.float64 if dtype is float else np.int64)
    source = _typed_buffer_view(values, dtype=dtype).copy()
    target = qa.zeros((8, 6), dtype=dtype)
    target[::2, ::-2] = source[::-1, ::-1]
    expected = np.zeros((8, 6), dtype=raw.dtype)
    expected[::2, ::-2] = raw[::-1, ::-1] != 0 if dtype is bool else raw[::-1, ::-1]
    assert target.tobytes() == expected.tobytes()


def test_distinct_2d_strided_float_assignment_does_not_raise_invalid():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits = np.array([0x7FF8000000000000, 0x7FF8000000000000] * 6, dtype=np.uint64)
    source = _typed_buffer_view(bits.view(np.float64).reshape(4, 3)).copy()
    target = qa.zeros((8, 6))
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    try:
        assert fenv.feclearexcept(31) == 0
        target[::2, ::-2] = source[::-1, ::-1]
        assert fenv.fetestexcept(31) == 0
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(
    "selection",
    [
        (slice(None), slice(None)),
        (slice(None, None, -2), slice(1, None, 2)),
        (slice(1, 2), slice(None, None, -1)),
        (slice(0, 0), slice(None)),
    ],
)
def test_distinct_2d_sliced_assignment(dtype, selection):
    source = (np.arange(48).reshape(6, 8) % 3).astype(dtype)
    expected = source.copy()
    actual = qa.array(source.tolist(), dtype=dtype)
    rhs = np.ones(expected[selection].shape, dtype=dtype)
    actual_rhs = qa.array(rhs.tolist(), dtype=dtype).reshape(rhs.shape)
    expected[selection] = rhs[::-1, ::-1]
    actual[selection] = actual_rhs[::-1, ::-1]
    np.testing.assert_array_equal(actual.tolist(), expected)


def test_2d_assignment_custom_slice_bound_evaluated_once():
    class Index:
        def __init__(self):
            self.calls = 0

        def __index__(self):
            self.calls += 1
            return 1

    start = Index()
    target = qa.zeros((3, 3))
    target[start:, :] = qa.ones((2, 3))
    assert start.calls == 1
    assert target.tolist() == [[0, 0, 0], [1, 1, 1], [1, 1, 1]]


def test_overlapping_assignment_in_both_directions_and_strided():
    for dest, source in [
        (slice(1, None), slice(None, -1)),
        (slice(None, -1), slice(1, None)),
        (slice(None, None, -1), slice(None)),
    ]:
        expected = np.arange(6.0)
        actual = qa.array(expected.tolist())
        actual[dest] = actual[source]
        expected[dest] = expected[source]
        np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("dtype", [np.int64, np.float64])
@pytest.mark.parametrize("rows, columns", [(0, 2), (1, 0), (1, 2), (0, 1)])
def test_translated_overlap_across_rows_and_columns(reverse, dtype, rows, columns):
    expected = np.arange(60, dtype=dtype).reshape(6, 10)
    actual = qa.array(expected)
    origin = (slice(0, 6 - rows), slice(0, 10 - columns, 2))
    destination = (slice(rows, None), slice(columns, None, 2))
    if reverse:
        origin, destination = destination, origin
    expected[destination] = expected[origin].copy()
    actual[destination] = actual[origin]
    np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("operation", [operator.iadd, operator.isub, operator.imul])
def test_inplace_integer_overflow_aliases_and_fallbacks(operation):
    data = np.array([-(2**63), -1, 0, 1, 2**63 - 1], dtype=np.int64)
    for selection in (slice(None), slice(1, None), slice(None, None, -1)):
        for array_operand in (False, True):
            expected = data.copy()
            actual = qa.array(data.tolist())
            expected_view, actual_view = expected[selection], actual[selection]
            rhs = (
                np.full(expected_view.shape, -3, dtype=np.int64)
                if array_operand
                else -3
            )
            actual_rhs = qa.array(rhs.tolist()) if array_operand else rhs
            operation(actual_view, actual_rhs)
            operation(expected_view, rhs)
            np.testing.assert_array_equal(actual.tolist(), expected)

    expected = data.copy()
    actual = qa.array(data.tolist())
    operation(actual[1:], actual[:-1])
    operation(expected[1:], expected[:-1])
    np.testing.assert_array_equal(actual.tolist(), expected)

    actual = qa.array([1, 2])
    with pytest.raises(TypeError):
        operation(actual, 1.5)
    assert actual.tolist() == [1, 2]
    with pytest.raises(OverflowError):
        operation(actual, 2**63)
    assert actual.tolist() == [1, 2]


@pytest.mark.parametrize("operation", [operator.iadd, operator.imul])
def test_inplace_boolean_operations(operation):
    for rhs in (True, False, [True, False, True]):
        data = np.array([True, False, True])
        actual = qa.array(data.tolist())
        actual_rhs = qa.array(rhs) if isinstance(rhs, list) else rhs
        expected_rhs = np.array(rhs) if isinstance(rhs, list) else rhs
        operation(actual, actual_rhs)
        operation(data, expected_rhs)
        np.testing.assert_array_equal(actual.tolist(), data)
    actual = qa.array([True, False])
    with pytest.raises(TypeError):
        operation(actual, 1)
    assert actual.tolist() == [True, False]


def test_integer_power_and_boolean_operators():
    a = qa.array([3, -3, 5])
    assert (a**13).tolist() == (np.array([3, -3, 5]) ** 13).tolist()
    b = qa.array([True, False])
    assert (b + b).tolist() == [True, False]
    assert (~b).tolist() == [False, True]
    assert ((b & ~b) | b).tolist() == [True, False]
    assert (True & b).tolist() == [True, False]
    assert (False | b).tolist() == [True, False]
    with pytest.raises(TypeError):
        _ = b - b


def test_reshape_dtype_and_broadcast_assignment():
    a = qa.array([[1.1, 2.2, 3.3], [4.4, 5.5, 6.6]])
    assert a.T.reshape(3, 2).tolist() == np.array(a.tolist()).T.reshape(3, 2).tolist()
    a[:] = [7, 8, 9]
    a[0, 0] = qa.array(7)
    assert a.tolist() == [[7.0, 8.0, 9.0], [7.0, 8.0, 9.0]]
    assert qa.array([1.9, -1.9], dtype=int).tolist() == [1, -1]
    assert qa.array(a, dtype=int).tolist() == [[7, 8, 9], [7, 8, 9]]
    with pytest.raises(ValueError):
        a.reshape(4, -1)


def test_gather_and_scatter():
    data = np.arange(24).reshape(4, 3, 2)
    a = qa.array(data.tolist())
    assert a[:, [2, 0]].tolist() == data[:, [2, 0]].tolist()
    faces = [[0, 2], [3, 1]]
    assert a[:, 0][faces].tolist() == data[:, 0][faces].tolist()
    assert a[faces].tolist() == data[faces].tolist()
    with pytest.raises(IndexError, match="four dimensions"):
        _ = a[[[[0]]]]
    mask = qa.array([True, False, True, False])
    a[mask] = [[-1, -2], [-3, -4], [-5, -6]]
    data[[True, False, True, False]] = [[-1, -2], [-3, -4], [-5, -6]]
    assert a.tolist() == data.tolist()
    rows = qa.array([0, 2])
    cols = qa.array([1, 0])
    assert a[rows, cols].tolist() == data[[0, 2], [1, 0]].tolist()
    assert a[1, :, [0, 1]].tolist() == data[1, :, [0, 1]].tolist()
    assert a[[]].shape == (0, 3, 2)
    with pytest.raises(IndexError):
        _ = a[qa.array([True, False])]


@pytest.mark.parametrize("axis", [None, 0, 1, -1])
def test_reductions_and_norm(axis):
    data = np.array([[1.0, -2.0, 3.0], [4.0, 5.0, 6.0]])
    a = qa.array(data.tolist())
    for actual, expected in [
        (qa.sum(a, axis=axis), np.sum(data, axis=axis)),
        (qa.amax(a, axis=axis), np.amax(data, axis=axis)),
        (qa.all(a > 0, axis=axis), np.all(data > 0, axis=axis)),
        (qa.linalg.norm(a, axis=axis), np.linalg.norm(data, axis=axis)),
    ]:
        np.testing.assert_allclose(
            actual.tolist() if isinstance(actual, qa.nvarray) else actual, expected
        )


@pytest.mark.parametrize("left_dtype", [float, int, bool])
@pytest.mark.parametrize("right_dtype", [float, int, bool])
@pytest.mark.parametrize("size", [0, 1, 2, 3, 7])
def test_vector_dot_matches_batched_path(left_dtype, right_dtype, size):
    left_values = [1, -2, 3, 0, 5, -6, 7][:size]
    right_values = [2, 3, -4, 1, 0, 2, -3][:size]
    left = qa.array([x for value in left_values for x in (value, 0)], dtype=left_dtype)[
        ::2
    ]
    right = qa.array(
        [x for value in right_values for x in (0, value)], dtype=right_dtype
    )[1::2]
    batched_left = qa.zeros((1, size), dtype=left_dtype)
    if size:
        batched_left[0] = left
    actual = qa.dot(left, right)
    expected = qa.dot(batched_left, right)[0]
    assert type(actual) is type(expected)
    assert actual == expected


@pytest.mark.parametrize("size", [32, 33, 1024])
def test_contiguous_integer_vector_dot_wraps(size):
    limits = np.iinfo(np.int64)
    left = np.resize([limits.min, limits.max, -3, 2**32, -7], size)
    right = np.resize([-1, 2, limits.max, limits.min, -(2**48), 6], size)
    a = qa.array([0, *left, 0], dtype=int)[1:-1]
    b = qa.array([0, *right, 0], dtype=int)[1:-1]

    expected = np.dot(left, right)
    assert qa.dot(a, b) == expected
    assert a @ b == expected


def test_vector_dot_matches_batched_float_rounding_and_nan():
    import struct

    for left, right in (
        ([1.0000000000000002, 1.0, -1e-32], [0.9999999999999998, -1.0, 1.0]),
        ([-0.0, 0.0, 0.0], [1.0, -1.0, -0.0]),
        ([float("nan"), 1.0], [2.0, 3.0]),
    ):
        vector = qa.array(left)
        other = qa.array(right)
        actual = qa.dot(vector, other)
        expected = qa.dot(qa.array([left]), other)[0]
        assert struct.pack("=d", actual) == struct.pack("=d", expected)
    with pytest.raises(ValueError, match="shapes are not aligned"):
        qa.dot(qa.array([1.0, 2.0]), qa.array([1.0]))


def test_vector_dot_with_empty_reversed_view():
    vector = qa.zeros(0)[::-1]
    assert qa.dot(vector, vector) == 0.0


@pytest.mark.parametrize(
    "selection",
    [
        slice(None),
        slice(1, -1),
        slice(None, None, -1),
        slice(None, None, 2),
        slice(0, 0),
    ],
)
def test_integer_vector_fast_paths_match_numpy(selection):
    left = np.array([-(2**63), 2**63 - 1, -3, 0, 1, 7, 2**53 + 1], dtype=np.int64)
    right = np.array([-1, 3, -(2**63), 2, 5, -4, 7], dtype=np.int64)
    a = qa.array(left)[selection]
    b = qa.array(right)[selection]
    expected_left, expected_right = left[selection], right[selection]
    for operation in (operator.add, operator.sub, operator.mul, qa.minimum, qa.maximum):
        reference = (
            getattr(np, operation.__name__)
            if operation in (qa.minimum, qa.maximum)
            else operation
        )
        result = operation(a, b)
        assert result.dtype is int
        np.testing.assert_array_equal(
            result.tolist(), reference(expected_left, expected_right)
        )
    np.testing.assert_array_equal((a / b).tolist(), expected_left / expected_right)
    assert a @ b == int(expected_left @ expected_right)


@pytest.mark.parametrize("size", [0, 1, 7, 8, 9, 15, 16, 17, 1023, 1024, 1025])
def test_integer_add_contiguous_vector_tails_wrap(size):
    left = np.resize(np.array([2**63 - 1, -(2**63), -7, 0], dtype=np.int64), size)
    right = np.resize(np.array([1, -1, 2**63 - 1, -(2**63)], dtype=np.int64), size)
    actual = qa.array(left) + qa.array(right)
    np.testing.assert_array_equal(actual.tolist(), left + right)


@pytest.mark.parametrize("size", [3, 1024])
def test_integer_vector_power_and_remainder_edges(size):
    left = np.resize(np.array([-(2**63), 2**63 - 1, -3, 0, 7], dtype=np.int64), size)
    powers = np.resize(np.array([0, 1, 2, 3, 7], dtype=np.int64), size)
    divisors = np.resize(np.array([-1, 3, -2, 1, 5], dtype=np.int64), size)
    np.testing.assert_array_equal(
        qa.power(qa.array(left), qa.array(powers)).tolist(), np.power(left, powers)
    )
    np.testing.assert_array_equal(
        qa.remainder(qa.array(left), qa.array(divisors)).tolist(),
        np.remainder(left, divisors),
    )
    powers[-1] = -1
    with pytest.raises(ValueError, match="negative powers"):
        qa.power(qa.array(left), qa.array(powers))
    divisors[-1] = 0
    with pytest.warns(RuntimeWarning, match="divide by zero encountered in remainder"):
        result = qa.remainder(qa.array(left), qa.array(divisors))
    with np.errstate(divide="ignore"):
        expected = np.remainder(left, divisors)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("prefix", [0, 65])
def test_integer_vector_floor_divide_unit_and_exceptional_divisors(prefix):
    left = np.array([-(2**63), -(2**63), 2**63 - 1, 7, 0, -7, 5], dtype=np.int64)
    right = np.array([1, -1, 1, 0, 1, 2, -3], dtype=np.int64)
    left = np.concatenate((np.arange(prefix, dtype=np.int64) - 32, left))
    right = np.concatenate((np.full(prefix, -3, dtype=np.int64), right))
    with warnings.catch_warnings(record=True) as caught:
        warnings.simplefilter("always")
        result = qa.array(left) // qa.array(right)
    with np.errstate(divide="ignore", over="ignore"):
        expected = left // right
    np.testing.assert_array_equal(result.tolist(), expected)
    assert [str(w.message) for w in caught] == [
        "divide by zero encountered in floor_divide",
        "overflow encountered in floor_divide",
    ]


def test_integer_vector_divide_zero_warnings():
    a = qa.array([0, 7, -9, 8])
    b = qa.array([0, 0, 0, -2])
    with warnings.catch_warnings(record=True) as caught:
        warnings.simplefilter("always")
        result = a / b
    with np.errstate(divide="ignore", invalid="ignore"):
        expected = np.array([0, 7, -9, 8]) / np.array([0, 0, 0, -2])
    np.testing.assert_array_equal(result.tolist(), expected)
    assert [str(w.message) for w in caught] == [
        "divide by zero encountered in divide",
        "invalid value encountered in divide",
    ]


@pytest.mark.parametrize("with_zero", [False, True])
def test_integer_vector_divide_preserves_rounding_and_flags(with_zero):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    values = np.resize(
        np.array([2**63 - 1, -(2**63), 2**53 + 1, -3, 0, 7], dtype=np.int64), 96
    )
    divisors = np.resize(np.array([3, -3, 7, -2, 1, 9], dtype=np.int64), 96)
    if with_zero:
        divisors[1] = divisors[4] = 0
    a, b = qa.array(values), qa.array(divisors)
    strided_a = qa.array(np.repeat(values, 2))[::2]
    strided_b = qa.array(np.repeat(divisors, 2))[::2]
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()

    def run(left, right):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = left / right
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [str(w.message) for w in caught]

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(a, b) == run(strided_a, strided_b)
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("dtype", [float, int])
def test_positive_copies_and_supports_output_options(dtype):
    a = qa.array([1, -2, 3], dtype=dtype)[::-1]
    for result in (qa.positive(a), +a):
        assert result.tolist() == a.tolist()
        result[0] = 9
        assert a[0] == dtype(3)
    out = qa.array([8, 8, 8], dtype=dtype)
    assert qa.positive(a, out=out) is out
    assert out.tolist() == [dtype(3), dtype(-2), dtype(1)]
    with pytest.raises(TypeError, match="Boolean"):
        qa.positive(qa.array([True]))


@pytest.mark.parametrize("dtype", [float, int])
def test_positive_strided_multidimensional_view_is_independent(dtype):
    source = np.arange(120, dtype=np.int64).astype(dtype).reshape(3, 4, 10)
    actual = qa.array(source, dtype=dtype)[:, ::-1, ::2]
    result = qa.positive(actual)
    assert result.dtype is dtype
    assert result.tobytes() == source[:, ::-1, ::2].tobytes()
    result[0, 0, 0] = dtype(77)
    assert actual[0, 0, 0] == dtype(source[0, -1, 0])


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_absolute_strided_multidimensional_views(dtype):
    source = (np.arange(120, dtype=np.int64) - 60).astype(dtype).reshape(3, 4, 10)
    actual = qa.array(source, dtype=dtype)
    for selection in (
        (slice(None), slice(None, None, -1), slice(None, None, 2)),
        (slice(None, None, -1), slice(None), slice(None, None, -1)),
        (slice(None), slice(None, None, 2), slice(None, None, 3)),
        (slice(0, 0), slice(None), slice(None)),
    ):
        for value, reference in (
            (actual[selection], source[selection]),
            (actual[selection].T, source[selection].T),
        ):
            for result in (qa.abs(value), abs(value)):
                assert result.dtype is dtype
                assert result.tobytes() == np.abs(reference).tobytes()


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("size", [0, 1, 2, 3, 4, 5, 6, 7])
def test_absolute_step_two_small_and_tail_lengths(dtype, size):
    source = (np.arange(size * 2, dtype=np.int64) - 5).astype(dtype)
    actual = qa.array(source, dtype=dtype)[::2]
    assert qa.abs(actual).tobytes() == np.abs(source[::2]).tobytes()


@pytest.mark.parametrize("size", [8, 9, 15, 16, 17, 31, 1023, 1024, 1025])
@pytest.mark.parametrize("offset", [0, 1])
def test_absolute_step_two_float_vector_tails_preserve_bits(size, offset):
    patterns = np.array(
        [
            0x7FF8000000000000,
            0xFFF8000000000000,
            0x8000000000000000,
            0xFFF0000000000000,
            0xBFF8000000000000,
        ],
        dtype=np.uint64,
    )
    bits = np.full(size * 2 + offset, 0x7FF8000000000000, dtype=np.uint64)
    bits[offset::2] = np.resize(patterns, size)
    actual = _typed_buffer_view(bits.view(np.float64))[offset::2]
    expected = bits[offset::2] & np.uint64(0x7FFFFFFFFFFFFFFF)
    assert qa.abs(actual).tobytes() == expected.tobytes()


def test_absolute_step_two_float_multidimensional_vector_rows():
    source = np.arange(2 * 3 * 34, dtype=np.float64).reshape(2, 3, 34) - 50
    actual = _typed_buffer_view(source)[:, ::-1, 1::2]
    assert qa.abs(actual).tobytes() == np.abs(source[:, ::-1, 1::2]).tobytes()


@pytest.mark.parametrize(
    ("values", "length"),
    [
        ([3.0, 4.0], 5.0),
        ([2, -3, 6], 7.0),
        ([0.0, 0.0, 0.0], 0.0),
        ([], 0.0),
    ],
)
def test_vector_distance_length_and_normalize(values, length):
    vector = qa.array(values)
    zero = qa.zeros(len(values))
    assert qa.distance(vector, zero) == pytest.approx(length)
    assert qa.squared_length(vector) == pytest.approx(length * length)
    if values and length == 0:
        with pytest.warns(RuntimeWarning, match="invalid value"):
            normalized = qa.normalize(vector)
    else:
        normalized = qa.normalize(vector)
    assert normalized.dtype is float
    if values and length == 0:
        assert all(np.isnan(x) for x in normalized)
    else:
        assert normalized.tolist() == pytest.approx(
            [v / length for v in values] if length else []
        )
    assert vector.tolist() == values
    if values:
        normalized[0] = 99
        assert vector.tolist() == values


def test_vector_helpers_edge_cases():
    assert qa.squared_length([True, True, False]) == 2
    assert qa.distance(
        qa.array([2**63 - 1], dtype=int), qa.array([-(2**63)], dtype=int)
    ) == pytest.approx(2**64)
    assert all(np.isnan(x) for x in qa.normalize([float("nan"), 1.0]))
    with pytest.raises(ValueError, match="equal length"):
        qa.distance([1.0, 2.0], [1.0])
    for operation in (qa.squared_length, qa.normalize):
        with pytest.raises(ValueError, match="one-dimensional"):
            operation([[1.0, 2.0]])
        with pytest.raises(ValueError, match="one-dimensional"):
            operation(1.0)


def test_normalize_extreme_values_follow_direct_length():
    with pytest.warns(RuntimeWarning) as caught:
        tiny = qa.normalize([1e-250, 0.0]).tolist()
    assert np.isposinf(tiny[0]) and np.isnan(tiny[1])
    assert any("divide by zero" in str(w.message) for w in caught)
    assert any("invalid value" in str(w.message) for w in caught)

    with pytest.warns(RuntimeWarning, match="overflow"):
        large = qa.normalize([1e200, 0.0]).tolist()
    assert large == [0.0, 0.0]


@pytest.mark.parametrize(
    "values",
    [
        [3.0, 4.0],
        [1.0000000000000002, -0.5, -0.0],
        [0.0, 0.0, 0.0],
        [1e-250, -0.0],
        [float("inf"), 1.0],
    ],
)
def test_small_normalize_matches_norm_and_divide(values):
    source = qa.array([x for value in values for x in (value, 0.0)])[::2]

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation()
        return result.tobytes(), [(w.category, str(w.message)) for w in caught]

    assert run(lambda: qa.normalize(source)) == run(
        lambda: qa.divide(source, qa.linalg.norm(source))
    )


def test_small_normalize_float_flags_match_norm_and_divide():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    vectors = [
        qa.array([1.0000000000000002, -0.5, 1e-250]),
        qa.array([1e-250, -0.0, 0.0]),
        _typed_buffer_view(
            np.array([0x7FF8000000000000, 0x3FF0000000000000], dtype=np.uint64).view(
                np.float64
            )
        ),
    ]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = operation()
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    try:
        for vector in vectors:
            assert run(lambda: qa.normalize(vector)) == run(
                lambda: qa.divide(vector, qa.linalg.norm(vector))
            )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_coplanar_matches_lin_math_and_strided_buffers():
    assert qa.coplanar([])
    assert qa.coplanar([(0, 0, 0)] * 3)
    points = np.array(
        [[0, 0, 0, 9], [1, 0, 0, 9], [0, 1, 0, 9], [1, 1, 0, 9], [1, 1, 1, 9]],
        dtype=np.float64,
    )
    view = _typed_buffer_view(points)[:, :3]
    assert qa.coplanar(view[:4])
    assert not qa.coplanar(view)
    assert qa.coplanar([(0, 0, 0), (1, 0, 0), (2, 0, 0), (0, 0, 1)])
    assert qa.coplanar([(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1e-12)])
    assert not qa.coplanar([(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 2e-12)])
    base = 2**60
    assert not qa.coplanar([(base, 0, 0), (base + 1, 0, 0), (base, 1, 0), (base, 0, 1)])


def test_coplanar_float_rounds_cross_products_before_subtracting():
    step = 2.0**-27
    # The first two products for the normal's z component both round to one.
    # A fused multiply-subtract can yield a nonzero normal and reject the fourth point.
    data = np.array([
        (0.0, 0.0, 0.0),
        (1.0 + step, 1.0, 0.0),
        (1.0, 1.0 - step, 0.0),
        (0.0, 0.0, 1e6),
    ])
    assert qa.coplanar(qa.asarray(data))
    assert qa.coplanar(qa.asarray(data[:, ::-1]))


@pytest.mark.parametrize(
    "matrix",
    [
        [[2]],
        [[0.0, 2.0], [3.0, 4.0]],
        [[1, 2, 3], [0, 1, 4], [5, 6, 0]],
        [[1, 2, 3], [2, 4, 6], [3, 6, 9]],
        [[3, 1, 2, 0], [1, 4, 0, 2], [2, 0, 5, 1], [0, 2, 1, 6]],
    ],
)
def test_determinant_matches_numpy(matrix):
    expected = float(np.linalg.det(matrix))
    assert qa.determinant(matrix) == pytest.approx(expected, abs=1e-12)
    assert qa.linalg.det(matrix) == pytest.approx(expected, abs=1e-12)


def test_determinant_batched_strided_and_empty_matrices():
    rng = np.random.default_rng(42)
    matrices = rng.normal(size=(2, 3, 3, 3))
    source = _typed_buffer_view(matrices)
    view = source[::-1, :, ::-1, ::-1]
    actual = qa.linalg.det(view)
    assert actual.shape == (2, 3)
    np.testing.assert_allclose(
        actual.tolist(), np.linalg.det(matrices[::-1, :, ::-1, ::-1])
    )
    assert qa.linalg.det(qa.zeros((0, 0))) == 1.0
    assert qa.linalg.det(a=[[2.0]]) == 2.0
    assert qa.linalg.det(qa.zeros((2, 0, 0))).tolist() == [1.0, 1.0]
    assert qa.linalg.det(qa.zeros((0, 2, 2))).shape == (0,)
    with pytest.raises(ValueError, match="square"):
        qa.linalg.det([1, 2, 3])
    with pytest.raises(ValueError, match="square"):
        qa.linalg.det([[1, 2, 3], [4, 5, 6]])


def test_determinant_extreme_values_and_invalid_input():
    scaled = np.diag([1e200, 1e200, 1e-200, 1e-200])
    assert qa.linalg.det(_typed_buffer_view(scaled)) == pytest.approx(1.0)
    tiny = [[1e-320, 0.0], [1e-320, 1.0]]
    assert qa.linalg.det(tiny) == pytest.approx(1e-320, abs=0)
    with pytest.warns(RuntimeWarning, match="overflow encountered in det"):
        assert qa.linalg.det([[1e200, 0.0], [0.0, 1e200]]) == float("inf")
    with pytest.warns(RuntimeWarning, match="invalid value encountered in det"):
        assert np.isnan(qa.linalg.det([[float("nan")]]))


def test_determinant_preserves_float_flags():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    matrix = qa.array([[1e200, 0.0], [0.0, 1e200]])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    try:
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        with pytest.warns(RuntimeWarning, match="overflow encountered in det"):
            result = qa.linalg.det(matrix)
        assert fenv.fetestexcept(7) == 2
        assert result == float("inf")
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("size", [0, 1, 2, 3, 5])
def test_squared_distance_matches_subtraction_and_dot(dtype, size):
    a = qa.array([1, 0, -2, 3, 4][:size], dtype=dtype)[::-1]
    b = qa.array([0, 2, 3, 1, -1][:size], dtype=dtype)[::-1]
    if dtype is bool:
        with pytest.raises(TypeError, match="Boolean subtraction"):
            qa.squared_distance(a, b)
    else:
        difference = b - a
        expected = qa.dot(difference, difference)
        actual = qa.squared_distance(a, b)
        assert type(actual) is type(expected)
        assert actual == expected


@pytest.mark.parametrize(
    ("left", "right"),
    [
        ([1.0000000000000002, -1.0], [0.9999999999999998, 1.0]),
        ([1e-250, -0.0, 3.0], [0.0, 0.0, -3.0]),
        ([1e308, -1e308], [-1e308, 1e308]),
        ([float("inf"), 0.0], [float("inf"), 1.0]),
        ([float("nan"), 1.0], [2.0, 3.0]),
    ],
)
def test_squared_distance_float_results_and_warnings(left, right):
    import struct

    a = _typed_buffer_view(np.repeat(left, 2))[::2]
    b = _typed_buffer_view(np.repeat(right, 2))[::2]

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation()
        return struct.pack("=d", result), [(w.category, str(w.message)) for w in caught]

    def original():
        difference = b - a
        return qa.dot(difference, difference)

    assert run(lambda: qa.squared_distance(a, b)) == run(original)


def test_squared_distance_validates_vectors():
    assert qa.squared_distance([1, 2], (4, 6)) == 25
    assert qa.squared_distance(qa.array([1, 2]), qa.array([4.0, 6.0])) == 25.0
    with pytest.raises(ValueError, match="equal length"):
        qa.squared_distance([1, 2], [1])
    with pytest.raises(ValueError, match="one-dimensional"):
        qa.squared_distance([[1, 2]], [[3, 4]])
    with pytest.raises(ValueError, match="one-dimensional"):
        qa.squared_distance(1, [1])


@pytest.mark.parametrize("value_bits", [1, 0x7FF8000000000000])
def test_squared_distance_preserves_float_flags(value_bits):
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array([value_bits, 0x8000000000000000], dtype=np.uint64).view(np.float64)
    left = _typed_buffer_view(bits)
    right = qa.array([0.0, -2.0])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        return struct.pack("=d", result), flags

    def original():
        difference = right - left
        return qa.dot(difference, difference)

    try:
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", RuntimeWarning)
            assert run(lambda: qa.squared_distance(left, right)) == run(original)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("nan_bits", [0x7FF8000000000000])
def test_small_vector_unary_and_dot_preserve_float_flags(nan_bits):
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array([nan_bits, 0x8000000000000000], dtype=np.uint64).view(np.float64)
    vector = _typed_buffer_view(bits)
    batched = _typed_buffer_view(bits.reshape(1, 2))
    other = qa.array([1.0, -2.0])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        if isinstance(result, qa.nvarray):
            return result.tobytes(), flags
        return struct.pack("=d", result), flags

    try:
        for operation in (operator.neg, qa.abs):
            assert run(lambda: operation(vector)) == run(lambda: operation(batched))
        assert run(lambda: qa.dot(vector, other)) == run(
            lambda: qa.dot(batched, other)[0]
        )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    "values",
    [
        [1.0000000000000002, 0.9999999999999998],
        [1e-250, -0.0, 3.0],
        [1e154, 1e154, 0.0],
        [float("nan"), 1.0],
        [float("inf"), 1.0],
    ],
)
def test_small_float_norm_matches_original_operations(values):
    import struct

    vector = _typed_buffer_view(np.repeat(values, 2))[::2]

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation()
        return struct.pack("=d", result), [(w.category, str(w.message)) for w in caught]

    assert run(lambda: qa.linalg.norm(vector)) == run(
        lambda: qa.sqrt(qa.sum(qa.multiply(vector, vector)))
    )
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = qa.linalg.norm(vector, axis=0)
        kept = qa.linalg.norm(vector, keepdims=True)
    assert kept.shape == (1,)
    np.testing.assert_array_equal(kept.tolist(), [expected])


def test_small_float_norm_preserves_float_flags():
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    vector = qa.array([1e-250, -0.0, 3.0])
    batched = qa.array([[1e-250, -0.0, 3.0]])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(3) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        return struct.pack("=d", result), flags

    try:
        assert run(lambda: qa.linalg.norm(vector)) == run(
            lambda: qa.sqrt(qa.sum(qa.multiply(batched, batched)))
        )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("size", [4, 32, 129, 1024])
def test_contiguous_float_norm_matches_composed_operations(size):
    import struct

    values = ([1.0000000000000002, -0.5, 1e-250, 1.0] * ((size + 3) // 4))[:size]
    vector = qa.array(values)
    expected = qa.sqrt(qa.sum(qa.multiply(vector, vector)))
    assert struct.pack("=d", qa.linalg.norm(vector)) == struct.pack("=d", expected)


def test_contiguous_float_norm_flags_and_exceptional_fallback():
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    safe = qa.array([1e-160, -1e-250, 3.0] * 43)
    exceptional = _typed_buffer_view(
        np.array(
            [0x7FF8000000000000, 0x7FEFFFFFFFFFFFFF] + [0] * 127, dtype=np.uint64
        ).view(np.float64)
    )
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = operation()
            # Only these become warnings.
            flags = fenv.fetestexcept(7)
        return (
            struct.pack("=d", result),
            flags,
            [(w.category, str(w.message)) for w in caught],
        )

    try:
        for vector in (safe, exceptional):
            assert run(lambda: qa.linalg.norm(vector)) == run(
                lambda: qa.sqrt(qa.sum(qa.multiply(vector, vector)))
            )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("cols", [1, 2, 3, 4])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_short_row_norm_strided_matches_composed_operations(cols, dtype):
    source = qa.array(np.arange(6 * 8).reshape(6, 8), dtype=dtype)
    for vector in (
        source[:, :cols].copy(),
        source[::-1, :cols],
        source[::2, : 2 * cols : 2],
        source[:0, :cols],
        source[:, :cols][:, ::-1],
    ):
        converted = vector if dtype is float else vector.astype(float)
        expected = qa.sqrt(qa.sum(qa.multiply(converted, converted), axis=1))
        for axis in (1, -1):
            actual = qa.linalg.norm(vector, axis=axis)
            assert actual.shape == expected.shape
            assert actual.tobytes() == expected.tobytes()


def test_short_row_norm_noncanonical_boolean_buffer():
    raw = np.array([0, 2, 128, 255, 0, 1, 3, 0, 7, 0, 2, 1], dtype=np.uint8)
    vector = _typed_buffer_view(raw.view(np.bool_).reshape(4, 3), dtype=bool)[
        ::-1, ::-1
    ]
    converted = vector.astype(float)
    expected = qa.sqrt(qa.sum(qa.multiply(converted, converted), axis=1))
    assert qa.linalg.norm(vector, axis=1).tobytes() == expected.tobytes()


@pytest.mark.parametrize("cols", [1, 2, 3, 4])
def test_short_row_norm_preserves_float_state_and_warnings(cols):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    bits = np.resize(
        np.array(
            [
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x7FEFFFFFFFFFFFFF,
                0x0000000000000001,
                0x8000000000000000,
                0x7FF0000000000000,
                0x3FF0000000000001,
            ],
            dtype=np.uint64,
        ),
        5 * 8,
    )
    floats = _typed_buffer_view(bits.view(np.float64).reshape(5, 8))[
        ::-1, : 2 * cols : 2
    ]
    ints = qa.array(
        np.resize(
            np.array(
                [
                    -(2**63),
                    2**63 - 1,
                    2**53 + 1,
                    -(2**53 + 1),
                    0,
                ],
                dtype=np.int64,
            ),
            (5, 8),
        )
    )[::-1, : 2 * cols : 2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation()
            # Only these become warnings.
            flags = fenv.fetestexcept(7)
        return np.array(result), flags, [(w.category, str(w.message)) for w in caught]

    def composed(vector):
        converted = vector if vector.dtype is float else vector.astype(float)
        return qa.sqrt(qa.sum(qa.multiply(converted, converted), axis=1))

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            for vector in (floats, ints):
                actual = run(lambda: qa.linalg.norm(vector, axis=1))
                expected = run(lambda: composed(vector))
                # norm() keeps what rounding loses, so it is a little closer.
                np.testing.assert_allclose(actual[0], expected[0], rtol=2e-15)
                assert actual[1] == expected[1]
        with warnings.catch_warnings():
            warnings.simplefilter("error", RuntimeWarning)
            with pytest.raises(RuntimeWarning):
                composed(floats)
            with pytest.raises(RuntimeWarning):
                qa.linalg.norm(floats, axis=1)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_short_row_norm_overflow_preserves_flags_after_warning():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    bits = np.array(
        [
            0x3FF0000000000001,
            0x7FF8000000000000,
            1,
            0x7FEFFFFFFFFFFFFF,
            0x7FF0000000000000,
            1,
            0,
            0x7FF8000000000000,
            0x7FEFFFFFFFFFFFFF,
            0x7FEFFFFFFFFFFFFF,
        ],
        dtype=np.uint64,
    ).reshape(5, 2)
    vector = _typed_buffer_view(bits.view(np.float64))[::-1, ::-1]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation()
            flags = fenv.fetestexcept(31)
        return result.tobytes(), flags, [(w.category, str(w.message)) for w in caught]

    try:
        assert fenv.fesetround(0x800000) == 0
        assert run(lambda: qa.linalg.norm(vector, axis=1)) == run(
            lambda: qa.sqrt(qa.sum(qa.multiply(vector, vector), axis=1))
        )
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    "selection", [slice(None), slice(None, None, 2), slice(None, None, -1)]
)
@pytest.mark.parametrize("axis", [None, 0, 1, -1])
@pytest.mark.parametrize("keepdims", [False, True])
def test_nansum_float_layouts(selection, axis, keepdims):
    source = np.array(
        [[1.0, np.nan, -3.0, -0.0, 5.0, np.inf], [np.nan, 2.0, 4.0, -5.0, np.nan, 6.0]]
    )
    actual = qa.array(source)[:, selection]
    np.testing.assert_equal(
        (
            qa.nansum(actual, axis=axis, keepdims=keepdims).tolist()
            if axis is not None or keepdims
            else qa.nansum(actual)
        ),
        np.nansum(source[:, selection], axis=axis, keepdims=keepdims),
    )


def test_nansum_cleaning_preserves_float_state():
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    bits = np.resize(
        np.array(
            [
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x8000000000000000,
                0x0000000000000001,
                0x3FF0000000000001,
                0xBFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        74,
    )
    contiguous = _typed_buffer_view(bits.view(np.float64).copy())
    backing = np.repeat(bits, 2).view(np.float64)
    one_dimensional = _typed_buffer_view(backing)[::2]
    two_dimensional = _typed_buffer_view(backing.reshape(2, -1))[:, ::2]
    generic = _typed_buffer_view(backing.reshape(1, 2, -1))[:, :, ::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()

    def run(vector):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = qa.nansum(vector)
            flags = fenv.fetestexcept(31)
        return (
            struct.pack("=d", result),
            flags,
            [(w.category, str(w.message)) for w in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(contiguous) == run(generic)
            assert run(one_dimensional) == run(generic)
            assert run(two_dimensional) == run(generic)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("cols", [2, 3, 8])
@pytest.mark.parametrize("reverse_rows", [False, True])
@pytest.mark.parametrize("name", ["sum", "prod"])
def test_axis0_reduction_preserves_scalar_order_and_float_state(
    cols, reverse_rows, name
):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    bits = np.resize(
        np.array(
            [
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x7FEFFFFFFFFFFFFF,
                0x0000000000000001,
                0x8000000000000000,
                0x7FF0000000000000,
                0xFFF0000000000000,
                0x3FF0000000000001,
                0xBFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        7 * cols,
    ).reshape(7, cols)
    vector = _typed_buffer_view(bits.view(np.float64).copy())
    fallback = _typed_buffer_view(np.repeat(bits, 2, axis=1).view(np.float64))[:, ::2]
    if reverse_rows:
        vector, fallback = vector[::-1, :], fallback[::-1, :]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()
    was_enabled = gc.isenabled()
    gc.disable()

    def run(value, keepdims):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = getattr(qa, name)(value, axis=0, keepdims=keepdims)
            flags = fenv.fetestexcept(31)
        # Any NaN will do.
        values = np.array(result)
        values[np.isnan(values)] = np.nan
        return (
            values.tobytes(),
            result.shape,
            flags,
            [(w.category, str(w.message)) for w in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            for keepdims in (False, True):
                assert run(vector, keepdims) == run(fallback, keepdims)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if was_enabled:
            gc.enable()


def test_reduction_empty_and_nan():
    assert qa.all(qa.zeros((0, 3)), axis=0).tolist() == [True, True, True]
    assert qa.sum(qa.zeros((0, 3)), axis=0).tolist() == [0.0, 0.0, 0.0]
    assert np.isnan(qa.amax([1.0, float("nan"), 2.0]))
    with pytest.raises(ValueError):
        qa.amax([])


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_all_strided_and_axis_reductions(dtype):
    values = np.array([[1, 0, 1, 1], [1, 1, 1, 1], [0, 1, 1, 1]], dtype=dtype)
    view = qa.array(values, dtype=dtype)[::-1, ::-1]
    reference = values[::-1, ::-1]
    assert type(view[0, ::2].all()) is bool
    assert view[0, ::2].all() == bool(np.all(reference[0, ::2]))
    assert view.all(axis=1).tolist() == np.all(reference, axis=1).tolist()
    assert (
        view.T.all(axis=0, keepdims=True).tolist()
        == np.all(reference.T, axis=0, keepdims=True).tolist()
    )
    assert qa.zeros((2, 0, 3), dtype=dtype).all(axis=1).tolist() == [[True] * 3] * 2
    assert qa.all(qa.zeros(0, dtype=dtype)) is True


@pytest.mark.parametrize(
    "bits",
    [
        [0, 0x7FF8000000000000],
        [0x7FF8000000000000, 0],
        [0x7FF8000000000000, 0x3FF0000000000000],
        [0x8000000000000000, 0x7FF8000000000000],
    ],
)
def test_all_preserves_float_short_circuit_flags(bits):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    raw = np.array(bits, dtype=np.uint64)
    contiguous = _typed_buffer_view(raw.view(np.float64))
    general = _typed_buffer_view(np.repeat(raw, 2).reshape(1, -1).view(np.float64))[
        :, ::2
    ]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        return result, flags

    # GC callbacks can set floating-point flags during the measurement.
    was_enabled = gc.isenabled()
    gc.disable()
    try:
        expected = run(lambda: qa.all(general))
        assert run(lambda: qa.all(contiguous)) == expected
        assert run(lambda: qa.all(general[0])) == expected
        assert run(lambda: qa.all(general, axis=1)[0]) == expected
    finally:
        if was_enabled:
            gc.enable()
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_sum_strided_and_axis_reductions(dtype):
    values = [[1, 0, 1, 1], [1, 1, 0, 1], [0, 1, 1, 1]]
    source = qa.array(values, dtype=dtype)
    view = source[::-1, ::-1]
    assert view[0, ::2].sum() == sum(values[-1][::-1][::2])
    assert type(view[0, ::2].sum()) is (float if dtype is float else int)
    assert view.sum(axis=1).tolist() == [sum(row) for row in values[::-1]]
    assert view.T.sum(axis=0, keepdims=True).tolist() == [
        [sum(row) for row in values[::-1]]
    ]
    assert qa.zeros((2, 0, 3), dtype=dtype).sum(axis=1).tolist() == [
        [0, 0, 0],
        [0, 0, 0],
    ]
    if dtype is int:
        assert qa.array([2**63 - 1, 0, 1], dtype=int)[::2].sum() == -(2**63)


@pytest.mark.parametrize("size", [0, 1, 3, 4, 5, 15, 16, 17, 31, 32, 33, 65])
@pytest.mark.parametrize("dtype", [int, bool])
def test_integer_row_sum_vector_boundaries_and_strides(size, dtype):
    if dtype is int:
        raw = np.resize(
            np.array([2**63 - 1, 1, -(2**63), -7, 9], dtype=np.int64), 3 * size
        ).reshape(3, size)
        expected = raw
    else:
        raw = np.resize(
            np.array([0, 1, 2, 128, 255], dtype=np.uint8), 3 * size
        ).reshape(3, size)
        expected = raw != 0
    source = _typed_buffer_view(
        raw if dtype is int else raw.view(np.bool_), dtype=dtype
    )
    for selection in (
        (slice(None), slice(None)),
        (slice(None, None, -1), slice(None, None, -1)),
        (slice(None), slice(None, None, 2)),
    ):
        for keepdims in (False, True):
            actual = source[selection].sum(axis=-1, keepdims=keepdims)
            assert (
                actual.tolist()
                == expected[selection].sum(axis=-1, keepdims=keepdims).tolist()
            )
    assert source[:0].sum(axis=1).shape == (0,)


def test_sum_axis_preserves_sequential_rounding():
    rows = [[1e16, 1.0, -1e16, 1.0], [-1e16, -1.0, 1e16, -1.0]]
    source = qa.array(rows)
    assert source.sum(axis=1).tolist() == [1.0, -1.0]
    assert source.T.sum(axis=0).tolist() == [1.0, -1.0]
    assert source[:, ::-1].sum(axis=1).tolist() == [0.0, 0.0]


@pytest.mark.parametrize("size", [32, 129, 1024])
def test_contiguous_sum_uses_balanced_accumulation(size):
    import math

    values = [1e16] + [1.0] * (size - 1)
    expected = math.fsum(values)
    sequential = 0.0
    for value in values:
        sequential += value
    source = qa.array(values)
    result = source.sum()
    assert abs(result - expected) < abs(sequential - expected)
    rows = qa.array([values, values])
    assert rows.sum(axis=1).tolist() == [result, result]
    assert rows.T.sum(axis=0, keepdims=True).tolist() == [[result, result]]
    strided = qa.array([x for value in values for x in (value, 0.0)])[::2]
    assert strided.sum() == result
    assert math.copysign(1.0, qa.array([-0.0] * size).sum()) == 1.0


def test_contiguous_sum_exception_flags():
    import math
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    cases = [
        (qa.array([float("inf"), float("-inf")] + [0.0] * 127), math.isnan, 1),
        (qa.array([1e308] * 129), math.isinf, 4),
    ]
    try:
        for array, check, flag in cases:
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = array.sum()
            flags = fenv.fetestexcept(31)
            assert check(result)
            assert flags & flag
            assert flags & 2
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_sum_strided_and_axis_nan_and_flags():
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    raw = np.array(
        [
            [0x7FF8000000000000, 0x3FF0000000000000, 0x7FF8000000000000, 0],
            [
                0x7FEFFFFFFFFFFFFF,
                0x7FEFFFFFFFFFFFFF,
                0xFFF0000000000000,
                0x8000000000000000,
            ],
        ],
        dtype=np.uint64,
    )
    base = _typed_buffer_view(np.repeat(raw, 2, axis=1).view(np.float64))[:, ::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        bits = (
            result.tobytes()
            if isinstance(result, qa.nvarray)
            else struct.pack("=d", result)
        )
        return bits, flags

    try:
        expected = [run(lambda i=i: qa.sum(base[i : i + 1])) for i in range(2)]
        assert run(lambda: qa.sum(base[0])) == expected[0]
        assert run(lambda: qa.sum(base, axis=1)) == (
            b"".join(bits for bits, flags in expected),
            expected[0][1] | expected[1][1],
        )
        assert run(lambda: qa.sum(base.T, axis=0)) == (
            b"".join(bits for bits, flags in expected),
            expected[0][1] | expected[1][1],
        )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("name", ["amin", "amax"])
@pytest.mark.parametrize(
    "values",
    [
        [0.0, -0.0, 0.0, -0.0],
        [-0.0, 0.0, -0.0, 0.0],
        [4.5, -2.0, 7.0, -3.0, 9.0, -1.0, 8.0],
        [float("inf"), float("-inf"), 0.0],
    ],
)
def test_contiguous_extreme_reduction_matches_strided(name, values):
    source = qa.array(values)
    strided = qa.array([x for value in values for x in (value, value)])[::2]
    operation = getattr(qa, name)
    import struct

    expected = struct.pack("=d", operation(strided))
    assert struct.pack("=d", operation(source)) == expected
    assert struct.pack("=d", getattr(source, name[1:])()) == expected
    assert operation(source, axis=0, keepdims=True).tobytes() == expected
    assert (
        operation(source.reshape(1, len(values)), keepdims=True).tobytes() == expected
    )


@pytest.mark.parametrize("operation", [qa.amin, qa.amax])
@pytest.mark.parametrize(
    "bits",
    [
        [0x7FF8000000000000],
        [0x7FF8000000000000, 0x3FF0000000000000],
        [0x3FF0000000000000, 0x7FF8000000000000, 0x7FF8000000000000],
        [0x8000000000000000, 0, 0x8000000000000000],
    ],
)
def test_small_extreme_matches_general_nan_and_flags(operation, bits):
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    raw = np.array(bits, dtype=np.uint64)
    contiguous = _typed_buffer_view(raw.view(np.float64))
    general = _typed_buffer_view(np.repeat(raw, 2).reshape(1, -1).view(np.float64))[
        :, ::2
    ]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(value):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation(value)
        flags = fenv.fetestexcept(31)
        return struct.pack("=d", result), flags

    try:
        assert run(contiguous) == run(general)
        assert run(general[0]) == run(general)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("dtype", [int, bool])
@pytest.mark.parametrize("name", ["amin", "amax"])
def test_contiguous_integer_and_bool_extreme_reductions(name, dtype):
    values = (
        [-(2**63), 2**63 - 1, -3, 0, 1]
        if dtype is int
        else [True, False, False, True, True]
    ) * 21
    actual = qa.array(values, dtype=dtype)
    expected = getattr(np, name)(np.array(values, dtype=dtype))
    result = getattr(qa, name)(actual)
    assert type(result) is dtype
    assert result == expected
    assert getattr(qa, name)(actual, axis=0, keepdims=True).tolist() == [expected]


@pytest.mark.parametrize("operation", [qa.amin, qa.amax])
def test_single_row_boolean_column_extrema_read_any_true_byte(operation):
    raw = bytes((2, 255, 0, 1))
    source = qa.frombuffer(bytearray(raw), dtype=bool).reshape((1, 4))
    assert operation(source, axis=0).tolist() == [True, True, False, True]
    reverse = operation(source[:, ::-1], axis=-2, keepdims=True)
    assert reverse.tolist() == [[True, False, True, True]]


@pytest.mark.parametrize("operation", [qa.amin, qa.amax])
@pytest.mark.parametrize(
    "bits",
    [
        [0x7FF8000000000000, 0x7FF8000000000000, 0x3FF0000000000000],
        [0x7FF8000000000000, 0x3FF0000000000000, 0x7FF8000000000000],
    ],
)
def test_extreme_reduction_nan_and_flags_match_strided(operation, bits):
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    raw = np.array(bits * 8, dtype=np.uint64)
    contiguous = _typed_buffer_view(raw.view(np.float64))
    strided = _typed_buffer_view(np.repeat(raw, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(value):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation(value)
        flags = fenv.fetestexcept(31)
        return struct.pack("=d", result), flags

    try:
        assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    "name",
    [
        "abs",
        "sin",
        "cos",
        "tan",
        "arccos",
        "sqrt",
        "floor",
        "ceil",
        "radians",
        "round",
        "sign",
    ],
)
def test_unary_functions(name):
    data = [-0.5, 0.0, 0.5, 1.0] if name != "sqrt" else [0.0, 0.25, 1.0, 4.0]
    actual = getattr(qa, name)(qa.array(data))
    expected = getattr(np, name)(np.array(data))
    np.testing.assert_allclose(actual.tolist(), expected)


@pytest.mark.parametrize(
    "shape",
    [
        (15,),
        (16,),
        (17,),
        (31,),
        (32,),
        (33,),
        (2, 1, 17),
        (2, 3, 16),
        (2, 2, 2, 17),
    ],
)
def test_sqrt_reversed_simd_boundaries_and_dimensions(shape):
    source = (np.arange(np.prod(shape), dtype=np.float64) + 0.25).reshape(shape)
    reverse = (slice(None, None, -1),) * len(shape)
    actual = qa.sqrt(qa.array(source)[reverse])
    expected = np.sqrt(source[reverse])
    assert actual.shape == shape
    np.testing.assert_array_equal(actual.tolist(), expected)

    output = qa.empty(shape)
    assert qa.sqrt(qa.array(source)[reverse], out=output) is output
    np.testing.assert_array_equal(output.tolist(), expected)


@pytest.mark.filterwarnings("ignore:invalid value encountered:RuntimeWarning")
def test_large_stepped_integer_sqrt_preserves_output_gaps():
    shape = (4, 512, 16)
    raw = (np.arange(math.prod(shape), dtype=np.int64) % 127 + 1).reshape(shape)
    source = qa.asarray(raw)[::-1, :, ::2]
    backing = qa.full(shape, 19.0)
    destination = backing[:, :, ::2]
    for negative in (False, True):
        if negative:
            raw[0, 0, 0] = -1
        with np.errstate(invalid="ignore"):
            expected = np.sqrt(raw[::-1, :, ::2])
        for _ in range(12):
            assert qa.sqrt(source, out=destination) is destination
        np.testing.assert_array_equal(destination, expected)
        np.testing.assert_array_equal(np.asarray(backing)[:, :, 1::2], 19.0)


def test_sqrt_reversed_output_preserves_overlapping_source():
    source = (np.arange(64, dtype=np.float64) + 0.25).reshape(4, 16)
    storage = qa.array(source)
    assert qa.sqrt(storage[::-1, ::-1], out=storage) is storage
    np.testing.assert_array_equal(storage.tolist(), np.sqrt(source[::-1, ::-1]))


def test_sqrt_reversed_inner_rows_and_other_strides():
    source = (np.arange(4 * 3 * 33, dtype=np.float64) + 0.25).reshape(4, 3, 33)
    array = qa.array(source)
    for selection in (
        (slice(None), slice(None), slice(None, None, -1)),
        (slice(None, None, -1), slice(None), slice(None, None, -1)),
        (slice(None), slice(None), slice(None, None, -2)),
        (slice(0, 0), slice(None), slice(None, None, -1)),
    ):
        actual = qa.sqrt(array[selection])
        expected = np.sqrt(source[selection])
        assert actual.shape == expected.shape
        np.testing.assert_array_equal(actual.tolist(), expected.tolist())


def _linux_binary64_fenv():
    import platform

    architecture = platform.machine()
    if sys.platform != "linux" or architecture not in ("aarch64", "x86_64"):
        pytest.skip("floating-point constants are specific to Linux ARM64 and x86-64")
    if architecture == "aarch64":
        flag_type = ctypes.c_int
        exceptions = 0x1F
        divide_by_zero = 0x02
        modes = (0, 0x400000, 0x800000, 0xC00000)
    else:
        flag_type = ctypes.c_ushort
        exceptions = 0x3D
        divide_by_zero = 0x04
        modes = (0, 0x400, 0x800, 0xC00)
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(flag_type), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(flag_type), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    return fenv, flag_type, exceptions, modes, divide_by_zero


def test_integer_assignment_to_float_uses_nearest_under_directed_rounding():
    fenv, flag_type, exceptions, modes, divide_by_zero = _linux_binary64_fenv()
    values = np.resize(
        np.array(
            [0, 1, -1, 2**53 + 1, -(2**53 + 1), 2**63 - 1, -(2**63)], dtype=np.int64
        ),
        (17, 8),
    )
    source = qa.array(values)
    expected = np.array([float(value) for value in values.ravel()]).reshape(
        values.shape
    )
    target = qa.empty(values.shape)
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    saved_rounding = fenv.fegetround()
    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            assert fenv.feclearexcept(exceptions) == 0
            assert fenv.feraiseexcept(divide_by_zero) == 0
            target[:, :] = source
            flags = fenv.fetestexcept(exceptions)
            assert flags == divide_by_zero
            assert target.tobytes() == expected.tobytes()
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0


@pytest.mark.parametrize("name", ["sum", "mean", "amin", "amax", "all", "any"])
@pytest.mark.parametrize("reuse", [False, True])
def test_column_major_reduction_bits_and_flags(name, reuse):
    fenv, flag_type, exceptions, modes, divide_by_zero = _linux_binary64_fenv()
    values = np.resize(
        np.array(
            [
                0,
                0x7FF8000000000000,
                0x8000000000000000,
                0x3FF0000000000000,
                0x7FF8000000000000,
                0x7FF0000000000000,
                0xFFF0000000000000,
                0x0000000000000001,
                0xBFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        (129, 3),
    ).view(np.float64)
    source = _typed_buffer_view(values.T.copy()).T
    fallback = _typed_buffer_view(np.repeat(values.T, 2, axis=1)).T[::2]
    dtype = bool if name in ("all", "any") else float
    output = qa.empty(129, dtype=dtype) if reuse else None
    operation = getattr(qa, name)
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    saved_rounding = fenv.fegetround()

    def run(value):
        assert fenv.feclearexcept(exceptions) == 0
        assert fenv.feraiseexcept(divide_by_zero) == 0
        result = operation(value, axis=1, out=output)
        flags = fenv.fetestexcept(exceptions)
        return result.tobytes(), flags

    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            assert run(source) == run(fallback)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0


def test_sign_in_place_keeps_nan_and_flags_across_blocks():
    fenv, flag_type, exceptions, _, divide_by_zero = _linux_binary64_fenv()
    values = np.ones(259)
    bits = values.view(np.uint64)
    bits[1] = 0x8000000000000000
    bits[127] = 0x7FF8000000000000
    bits[128] = 0x7FF8000000000000
    bits[-1] = 0x8000000000000001
    source = qa.empty(values.shape)
    np.asarray(source).view(np.uint64)[:] = bits
    bits[1] = 0
    bits[-1] = 0xBFF0000000000000
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    try:
        assert fenv.feclearexcept(exceptions) == 0
        assert fenv.feraiseexcept(divide_by_zero) == 0
        assert qa.sign(source, out=source) is source
        assert fenv.fetestexcept(exceptions) == divide_by_zero
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0
    assert source.tobytes() == values.tobytes()


def test_sign_disjoint_output_preserves_nan_after_packed_prefix():
    inputs = np.full(1024, 0x4004000000000000, dtype=np.uint64)
    inputs[643] = 0x7FF8000000000000
    inputs[644] = 0x8000000000000000
    source = qa.array(inputs.view(np.float64))
    out = qa.empty_like(source)
    expected = np.full(1024, 0x3FF0000000000000, dtype=np.uint64)
    expected[643] = inputs[643]
    expected[644] = 0
    assert qa.sign(source, out=out) is out
    assert out.tobytes() == expected.tobytes()
    assert source.tobytes() == inputs.tobytes()


@pytest.mark.parametrize("reuse_output", [False, True])
@pytest.mark.parametrize(
    ("size", "position"),
    [
        (35, 0),
        (35, 15),
        (35, 16),
        (35, 31),
        (35, 32),
        (133, 128),
        (2049, 511),
        (2049, 1535),
    ],
)
def test_sqrt_reversed_exceptional_bits_flags_and_rounding(
    size, position, reuse_output
):
    fenv, flag_type, exceptions, modes, _ = _linux_binary64_fenv()
    values = np.resize(
        np.array(
            [
                0x0000000000000000,
                0x8000000000000000,
                0x4000000000000000,
                0x0000000000000001,
                0x7FF0000000000000,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    if size >= 128:
        values[:128] = np.resize(
            np.array([0x4000000000000000, 0x0000000000000001], dtype=np.uint64), 128
        )
    values[position] = 0xBFF0000000000000
    values[(position + 1) % len(values)] = 0x7FF8000000000000
    values[(position + 2) % len(values)] = 0x7FF8000000000000
    source = _typed_buffer_view(values[::-1].copy().view(np.float64))[::-1]
    fallback = _typed_buffer_view(np.repeat(values, 3).view(np.float64))[::3]
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    saved_rounding = fenv.fegetround()

    output = qa.empty(values.shape) if reuse_output else None

    def run(value):
        assert fenv.feclearexcept(exceptions) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = qa.sqrt(value, out=output)
            flags = fenv.fetestexcept(exceptions)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            assert run(source) == run(fallback)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0


@pytest.mark.parametrize("position", [0, 127, 128, 255, 256, 386])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("reuse", [False, True])
def test_sqrt_step_two_exceptional_bits_flags_and_rounding(position, reverse, reuse):
    fenv, flag_type, exceptions, modes, divide_by_zero = _linux_binary64_fenv()
    bits = np.resize(
        np.array([0x4000000000000000, 0x0000000000000001], dtype=np.uint64), 387
    )
    bits[position] = 0xBFF0000000000000
    bits[(position + 1) % len(bits)] = 0x7FF8000000000000
    bits[(position + 2) % len(bits)] = 0x7FF8000000000000
    bits[(position + 3) % len(bits)] = 0x8000000000000000
    if reverse:
        physical = np.repeat(bits[::-1], 2).reshape(129, 6).copy()
        source = _typed_buffer_view(physical.view(np.float64))[::-1, ::-2]
    else:
        physical = np.repeat(bits, 2).reshape(129, 6)
        source = _typed_buffer_view(physical.view(np.float64))[:, ::2]
    fallback = _typed_buffer_view(np.repeat(bits, 3).reshape(129, 9).view(np.float64))[
        :, ::3
    ]
    output = qa.empty(source.shape) if reuse else None
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    saved_rounding = fenv.fegetround()

    def run(value):
        assert fenv.feclearexcept(exceptions) == 0
        assert fenv.feraiseexcept(divide_by_zero) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = qa.sqrt(value, out=output)
            flags = fenv.fetestexcept(exceptions)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            assert run(source) == run(fallback)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0


@pytest.mark.parametrize("reuse", [False, True])
def test_apple_trunc_ignores_a_nan(reuse):
    import gc
    import platform

    if sys.platform != "darwin" or platform.machine() != "arm64":
        pytest.skip("requires the Apple ARM64 truncation path")
    bits = np.full(64, 0xBFD0000000000000, dtype=np.uint64)
    bits[57] = 0x7FF8000000000000
    source = qa.array(bits.view(np.float64))
    out = qa.empty_like(source) if reuse else None
    fenv = ctypes.CDLL(None)
    saved = (ctypes.c_uint64 * 8)()
    assert fenv.fegetenv(ctypes.byref(saved)) == 0
    gc_was_enabled = gc.isenabled()
    gc.disable()
    try:
        # As in floor, ceil and rint, no NaN is an error.
        with warnings.catch_warnings():
            warnings.simplefilter("error")
            assert fenv.feclearexcept(0x9F) == 0
            assert fenv.feraiseexcept(0x2) == 0
            result = qa.trunc(source, out=out)
            assert fenv.fetestexcept(0x9F) == 0x2
    finally:
        assert fenv.fesetenv(ctypes.byref(saved)) == 0
        if gc_was_enabled:
            gc.enable()
    expected = np.full(64, 0x8000000000000000, dtype=np.uint64)
    expected[57] = 0x7FF8000000000000
    assert result.tobytes() == expected.tobytes()
    if reuse:
        assert result is out


@pytest.mark.parametrize("name", ["floor", "ceil", "trunc"])
@pytest.mark.parametrize("size", [3, 4, 5, 17])
@pytest.mark.parametrize("layout", ["contiguous", "reversed"])
def test_directed_round_matches_strided_bits_flags_and_warnings(name, size, layout):
    import gc

    fenv, flag_type, exceptions, modes, _ = _linux_binary64_fenv()
    values = np.resize(
        np.array(
            [
                0x8000000000000000,
                0x0000000000000001,
                0xBFF8000000000000,
                0x3FF8000000000000,
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x7FF0000000000000,
                0xFFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    if layout == "reversed":
        source = _typed_buffer_view(values[::-1].copy().view(np.float64))[::-1]
    else:
        source = _typed_buffer_view(values.view(np.float64))
    fallback = _typed_buffer_view(np.repeat(values, 2).view(np.float64))[::2]
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    saved_rounding = fenv.fegetround()
    operation = getattr(qa, name)
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(value):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(exceptions) == 0
            result = operation(value)
            flags = fenv.fetestexcept(exceptions)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            assert run(source) == run(fallback)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize("name", ["floor", "ceil", "trunc"])
def test_directed_round_reversed_rows_and_other_strides(name):
    source = (np.arange(5 * 13, dtype=np.float64) - 30.5).reshape(5, 13)
    array = qa.array(source)
    for selection in (
        (slice(None), slice(None, None, -1)),
        (slice(None, None, -1), slice(None, None, -1)),
        (slice(None), slice(None, None, -2)),
    ):
        np.testing.assert_array_equal(
            getattr(qa, name)(array[selection]).tolist(),
            getattr(np, name)(source[selection]).tolist(),
        )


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
    ],
)
def test_strided_libm_matches_scalar_bits_flags_and_warnings(name):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    bits = np.array(
        [
            0x7FF8000000000000,
            0x7FF8000000000000,
            0,
            0x8000000000000000,
            1,
            0xBFF8000000000000,
            0x3FE0000000000000,
            0x7FF0000000000000,
            0xFFF0000000000000,
            0x408F400000000000,
        ],
        dtype=np.uint64,
    )
    source = _typed_buffer_view(bits[::-1].copy().view(np.float64))[::-1]
    fallback = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()

    def run(value):
        assert fenv.feclearexcept(31) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = getattr(qa, name)(value)
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(source) == run(fallback)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    "name", ["log", "log2", "log10", "log1p", "expm1", "arcsinh", "sinh"]
)
@pytest.mark.parametrize("layout", ["contiguous", "reversed"])
@pytest.mark.parametrize("special", [None, "subnormal", "nan", "out_of_range"])
@pytest.mark.parametrize("initial_errno", [0, 33])
@pytest.mark.parametrize("initial_flags", [2, 24])
def test_repeated_scalar_libm_matches_strided_state(
    name, layout, special, initial_errno, initial_flags
):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point state checks are specific to Linux aarch64")
    values = ((np.arange(3073) % 161) - 80).astype(np.float64) / 100
    if name in ("log", "log2", "log10"):
        values = np.abs(values) + 0.125
        if layout == "contiguous":
            values[0] = 0.0
    if special == "subnormal":
        values.view(np.uint64)[2000] = 1
    elif special == "nan":
        values.view(np.uint64)[2000] = 0x7FF8000000000000
    elif special == "out_of_range":
        values[2000] = -1.0 if name.startswith("log") else 2.0
    if layout == "reversed":
        source = _typed_buffer_view(values[::-1].copy())[::-1]
    else:
        source = _typed_buffer_view(values)
    fallback = _typed_buffer_view(np.repeat(values, 2))[::2]
    fenv = ctypes.CDLL(None)
    fenv.__errno_location.restype = ctypes.POINTER(ctypes.c_int)
    errno = fenv.__errno_location()
    saved_errno = errno[0]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(value):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(initial_flags) == 0
            errno[0] = initial_errno
            result = getattr(qa, name)(value)
            actual_errno = errno[0]
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            actual_errno,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            actual, expected = run(source), run(fallback)
            assert actual[1:] == expected[1:]
            if mode == 0 and (
                (name == "sinh" and special is None)
                or (name == "expm1" and special in (None, "out_of_range"))
            ):
                np.testing.assert_array_max_ulp(
                    np.frombuffer(actual[0], dtype=np.float64),
                    np.frombuffer(expected[0], dtype=np.float64),
                    maxulp=4,
                )
            else:
                assert actual[0] == expected[0]
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        errno[0] = saved_errno
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize(
    "name",
    [
        "log",
        "log2",
        "log10",
        "log1p",
        "exp",
        "expm1",
        "arcsin",
        "arcsinh",
        "arctan",
        "sinh",
    ],
)
def test_repeated_scalar_libm_cache_collisions(name):
    import platform

    rng = np.random.default_rng(42)
    common = np.linspace(-0.8, 0.8, 128)
    values = np.concatenate((
        np.resize(common, 384),
        rng.uniform(-0.8, 0.8, 3000),
        np.resize(common, 384),
    ))
    values[np.abs(values) < 0.0001] = -0.0
    if name in ("log", "log2", "log10"):
        values = np.abs(values) + 0.125
        source = _typed_buffer_view(values[::-1].copy())[::-1]
    else:
        values[100] = -0.0
        source = _typed_buffer_view(values)
    fallback = _typed_buffer_view(np.repeat(values, 2))[::2]
    actual = getattr(qa, name)(source).tobytes()
    expected = getattr(qa, name)(fallback).tobytes()
    windows_arm64_vector = (
        sys.platform == "win32" and platform.machine().lower() == "arm64"
    )
    if windows_arm64_vector or (
        sys.platform != "win32" and name in ("sinh", "expm1", "exp", "arcsin", "arctan")
    ):
        np.testing.assert_array_max_ulp(
            np.frombuffer(actual, dtype=np.float64),
            np.frombuffer(expected, dtype=np.float64),
            maxulp=4,
        )
    else:
        assert actual == expected


@pytest.mark.parametrize("name", ["arcsinh", "sinh"])
@pytest.mark.parametrize("position", [0, 7, 8, 94, 95])
@pytest.mark.parametrize("zero", [0.0, -0.0])
@pytest.mark.parametrize("reversed_view", [False, True])
def test_hyperbolic_vector_with_signed_zero(name, position, zero, reversed_view):
    values = np.linspace(-0.8, 0.8, 96)

    def source(data):
        return (
            _typed_buffer_view(data[::-1].copy())[::-1]
            if reversed_view
            else _typed_buffer_view(data)
        )

    control = getattr(qa, name)(source(values)).tobytes()
    values[position] = zero
    result = getattr(qa, name)(source(values)).tobytes()
    actual = np.frombuffer(result, dtype=np.float64)
    reference = getattr(np, name)(values)
    np.testing.assert_array_max_ulp(actual, reference, maxulp=4)
    assert np.signbit(actual[position]) == np.signbit(zero)
    pair = position // 2 * 2
    assert result[: pair * 8] == control[: pair * 8]
    assert result[(pair + 2) * 8 :] == control[(pair + 2) * 8 :]


@pytest.mark.parametrize("name", ["arcsinh", "sinh"])
@pytest.mark.parametrize("position", [0, 7, 8, 127, 128, 264])
@pytest.mark.parametrize(
    "bits",
    [
        0,
        0x8000000000000000,
        1,
        0x3F1A36E2EB1C432C,
        0x3FF0000000000001,
        0x7FF8000000000000,
        0x7FF8000000000000,
    ],
)
def test_hyperbolic_vector_guard_matches_scalar_fallback(name, position, bits):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point state checks are specific to Linux aarch64")
    values = np.full(265, 0.5)
    values.view(np.uint64)[position] = bits
    source = _typed_buffer_view(values)
    fallback = _typed_buffer_view(np.repeat(values, 2))[::2]
    fenv = ctypes.CDLL(None)
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(value):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            result = getattr(qa, name)(value)
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            assert run(source) == run(fallback)
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize("name", ["exp", "expm1", "log1p"])
def test_exponential_vector_screen_preserves_eligible_results(name):
    samples = (
        [-0.5, -0.25, 0.125, 0.5, 1024.0]
        if name == "log1p"
        else [-32.0, -0.5, -0.25, 0.125, 0.5, 32.0]
    )
    values = np.resize(np.array(samples), 265)
    with_subnormal = values.copy()
    with_subnormal.view(np.uint64)[-1] = 1
    result = getattr(qa, name)(_typed_buffer_view(values))
    reference = getattr(qa, name)(_typed_buffer_view(with_subnormal))
    assert result.tobytes()[:-8] == reference.tobytes()[:-8]


@pytest.mark.parametrize(
    ("name", "outside"),
    [
        ("exp", np.nextafter(-32.0, -np.inf)),
        ("exp", np.nextafter(32.0, np.inf)),
        ("expm1", np.nextafter(-32.0, -np.inf)),
        ("expm1", np.nextafter(32.0, np.inf)),
        ("log1p", -1.0),
        ("log1p", np.nextafter(1024.0, np.inf)),
    ],
)
@pytest.mark.parametrize("position", [0, 7, 8, 264])
def test_exponential_vector_screen_rejects_outside_bounds(name, outside, position):
    values = np.resize(np.array([-0.49, -0.42, -0.39, 0.25, 0.5]), 265)
    values[position] = outside
    source = _typed_buffer_view(values)
    fallback = _typed_buffer_view(np.repeat(values, 2))[::2]
    with warnings.catch_warnings(record=True) as caught:
        warnings.simplefilter("always")
        result = getattr(qa, name)(source).tobytes()
    with warnings.catch_warnings(record=True) as reference_warnings:
        warnings.simplefilter("always")
        reference = getattr(qa, name)(fallback).tobytes()
    assert result == reference
    assert (
        [(item.category, str(item.message)) for item in caught]
        == [(item.category, str(item.message)) for item in reference_warnings]
    )


@pytest.mark.parametrize("name", ["exp", "expm1", "log1p"])
@pytest.mark.parametrize("position", [0, 7, 8, 94, 95])
@pytest.mark.parametrize("special", [0.0, -0.0, -0.75])
@pytest.mark.parametrize("reversed_view", [False, True])
def test_exponential_vector_with_scalar_pair(name, position, special, reversed_view):
    values = np.linspace(-0.49, 0.8, 96)

    def source(data):
        return (
            _typed_buffer_view(data[::-1].copy())[::-1]
            if reversed_view
            else _typed_buffer_view(data)
        )

    control = getattr(qa, name)(source(values)).tobytes()
    values[position] = special
    result = getattr(qa, name)(source(values)).tobytes()
    actual = np.frombuffer(result, dtype=np.float64)
    np.testing.assert_array_max_ulp(actual, getattr(np, name)(values), maxulp=4)
    if special == 0.0 and name != "exp":
        assert np.signbit(actual[position]) == np.signbit(special)
    if special == 0.0 or name == "log1p":
        pair = position // 2 * 2
        assert result[: pair * 8] == control[: pair * 8]
        assert result[(pair + 2) * 8 :] == control[(pair + 2) * 8 :]


@pytest.mark.parametrize("name", ["exp", "expm1", "log1p"])
@pytest.mark.parametrize("position", [0, 7, 8, 127, 264])
@pytest.mark.parametrize(
    "bits",
    [
        0,
        0x8000000000000000,
        0xBFE8000000000000,
        1,
        0xC040000000000001,
        0x7FF8000000000000,
        0x7FF8000000000000,
    ],
)
def test_exponential_vector_guard_matches_scalar_fallback(name, position, bits):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point state checks are specific to Linux aarch64")
    values = np.full(265, 0.5)
    values[128 if position == 264 else 264] = 0.0
    values.view(np.uint64)[position] = bits
    source = _typed_buffer_view(values)
    fallback = _typed_buffer_view(np.repeat(values, 2))[::2]
    fenv = ctypes.CDLL(None)
    fenv.__errno_location.restype = ctypes.POINTER(ctypes.c_int)
    errno = fenv.__errno_location()
    saved_errno = errno[0]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    rounding = fenv.fegetround()
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(value):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            errno[0] = 33
            result = getattr(qa, name)(value)
            actual_errno = errno[0]
            flags = fenv.fetestexcept(31)
        return (
            result.tobytes(),
            flags,
            actual_errno,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            actual, expected = run(source), run(fallback)
            assert actual[1:] == expected[1:]
            if mode == 0 and bits in (0, 0x8000000000000000, 0xBFE8000000000000):
                actual_values = np.frombuffer(actual[0], dtype=np.float64)
                expected_values = np.frombuffer(expected[0], dtype=np.float64)
                np.testing.assert_array_max_ulp(
                    actual_values, expected_values, maxulp=4
                )
                if bits != 0xBFE8000000000000 or name == "log1p":
                    assert (
                        actual[0][position * 8 : (position + 1) * 8]
                        == expected[0][position * 8 : (position + 1) * 8]
                    )
            else:
                assert actual[0] == expected[0]
    finally:
        assert fenv.fesetround(rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        errno[0] = saved_errno
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize(
    ("name", "dtype", "values"),
    [
        ("negative", float, [-0.0, 0.0, -3.5, float("inf"), float("-inf")]),
        ("negative", int, [-(2**63), 2**63 - 1, -3, 0, 1]),
        ("invert", int, [-(2**63), 2**63 - 1, -3, 0, 1]),
        ("invert", bool, [True, False, False, True, True]),
        ("exp", float, [-1.5, -0.25, 0.5, 1.0, 2.0]),
        ("log", float, [0.25, 0.5, 1.0, 2.0, 4.0]),
        ("log1p", float, [-0.75, -0.25, 0.0, 0.5, 2.0]),
        ("expm1", float, [-2.0, -0.5, 0.25, 1.0, 2.0]),
        ("arcsin", float, [-1.0, -0.5, 0.0, 0.5, 1.0]),
        ("arcsinh", float, [-2.0, -0.5, 0.0, 0.5, 2.0]),
        ("arctan", float, [-4.0, -1.0, 0.0, 0.5, 3.0]),
        ("sinh", float, [-2.0, -0.5, 0.0, 0.5, 2.0]),
        ("fabs", float, [-4.5, -0.5, -0.0, 2.0, 7.25]),
        ("floor", float, [-0.0, 0.0, -3.5, float("inf"), float("-inf")]),
        ("floor", int, [-(2**63), 2**63 - 1, -3, 0, 1]),
        ("floor", bool, [True, False, False, True, True]),
        ("ceil", float, [-0.0, 0.0, -3.5, float("inf"), float("-inf")]),
        ("ceil", int, [-(2**63), 2**63 - 1, -3, 0, 1]),
        ("ceil", bool, [True, False, False, True, True]),
        ("round", float, [-0.0, 0.0, -3.5, float("inf"), float("-inf")]),
        ("round", int, [-(2**63), 2**63 - 1, -3, 0, 1]),
        ("round", bool, [True, False, False, True, True]),
        ("absolute", float, [-0.0, 0.0, -3.5, float("inf"), float("-inf")]),
        ("absolute", int, [-(2**63), 2**63 - 1, -3, 0, 1]),
        ("absolute", bool, [True, False, False, True, True]),
    ],
)
def test_unary_contiguous_matches_strided_and_numpy(name, dtype, values):
    source = np.array(values * 20, dtype=dtype).reshape(10, 10)
    actual = qa.array(source, dtype=dtype)
    strided = qa.array(np.repeat(source.reshape(-1), 2), dtype=dtype)[::2]
    operation = getattr(qa, name)
    reference = getattr(np, name)(source)
    result = operation(actual)
    assert result.dtype is dtype
    if name in ("exp", "log", "log1p", "expm1", "arcsin", "arcsinh", "arctan", "sinh"):
        np.testing.assert_allclose(result.tolist(), reference, rtol=1e-14, atol=0)
        np.testing.assert_allclose(
            operation(strided).tolist(),
            getattr(np, name)(source.reshape(-1)),
            rtol=1e-14,
            atol=0,
        )
    else:
        np.testing.assert_array_equal(result.tolist(), reference)
        assert result.tobytes() == operation(strided).tobytes()
    assert operation(actual[:0]).shape == (0, 10)
    assert type(operation(values[0])) is dtype


@pytest.mark.parametrize(
    "operation", [qa.negative, qa.floor, qa.ceil, qa.round, qa.absolute, qa.positive]
)
def test_contiguous_float_unary_nan_and_flags_match_strided(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array(
        [0x7FF8000000000000, 0xFFF8000000000000, 0x8000000000000000, 0x3FE0000000000000]
        * 16,
        dtype=np.uint64,
    )
    contiguous = _typed_buffer_view(bits.view(np.float64))
    strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(value, use_out=False):
        output = qa.zeros(value.shape) if use_out else None
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation(value, out=output) if use_out else operation(value)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(contiguous) == run(strided)
        if operation in (qa.absolute, qa.positive):
            assert run(strided) == run(strided, use_out=True)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_contiguous_round_preserves_rounding_modes_and_flags():
    fenv, flag_type, exceptions, modes, divide_by_zero = _linux_binary64_fenv()
    bits = np.array(
        [
            0x3FE0000000000000,
            0xBFE0000000000000,
            0x3FF8000000000000,
            0xC004000000000000,
            0x7FF8000000000000,
            0x8000000000000000,
            0x7FF8000000000000,
        ]
        * 5,
        dtype=np.uint64,
    )
    contiguous = _typed_buffer_view(bits.view(np.float64))
    strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    saved = flag_type()
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    saved_rounding = fenv.fegetround()

    def run(value):
        assert fenv.feclearexcept(exceptions) == 0
        assert fenv.feraiseexcept(divide_by_zero) == 0
        result = qa.round(value)
        flags = fenv.fetestexcept(exceptions)
        return result.tobytes(), flags

    try:
        for mode in modes:
            assert fenv.fesetround(mode) == 0
            assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0


@pytest.mark.parametrize("operation", [qa.floor, qa.ceil])
def test_contiguous_integer_rounding_flags_match_strided(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    values = [2**53 + 1, -(2**53 + 1), 2**63 - 1, -(2**63)] * 16
    contiguous = qa.array(values)
    strided = qa.array([x for value in values for x in (value, value)])[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(value):
        assert fenv.feclearexcept(31) == 0
        result = operation(value)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_where_clip_and_divide_output():
    a = qa.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    out = qa.ones((2, 3))
    assert qa.divide(a, [1.0, 1.0, 2.0], out=out) is out
    assert out.tolist() == [[1.0, 2.0, 1.5], [4.0, 5.0, 3.0]]
    assert (
        qa.where(a > 3, a, 0).tolist()
        == np.where(np.array(a.tolist()) > 3, a.tolist(), 0).tolist()
    )
    assert qa.clip(a, 2, 5).tolist() == np.clip(a.tolist(), 2, 5).tolist()
    with pytest.warns(RuntimeWarning):
        result = qa.array([1.0, 0.0]) / 0.0
    assert np.isinf(result[0]) and np.isnan(result[1])


@pytest.mark.parametrize("name", ["divide", "true_divide"])
@pytest.mark.parametrize(
    ("left_dtype", "right_dtype"), [(float, int), (int, float), (int, int)]
)
def test_mixed_division_strided_output(name, left_dtype, right_dtype):
    values = np.arange(1, 13).reshape(4, 3).astype(left_dtype)
    divisors = np.array([1, 3, 2], dtype=right_dtype)
    storage = qa.full((4, 6), 91.0)
    expected_storage = np.full((4, 6), 91.0)
    out, expected = storage[:, ::-2], expected_storage[:, ::-2]
    a, b = qa.array(values), qa.array(divisors)
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        assert getattr(qa, name)(a, b, out=out) is out
    getattr(np, name)(values, divisors, out=expected)
    np.testing.assert_array_equal(storage.tolist(), expected_storage)


@pytest.mark.parametrize(("left_dtype", "right_dtype"), [(float, int), (int, float)])
@pytest.mark.parametrize("repetitions", [1, 32])
def test_broadcast_division_output_with_zero_divisors(
    left_dtype, right_dtype, repetitions
):
    left = np.tile(
        np.array([[0, 4, 6], [-2, 0, 8]], dtype=left_dtype), (repetitions, 1)
    )
    right = np.array([[0, -0.0, 2]], dtype=right_dtype)
    storage = qa.full((left.shape[0], 6), -17.0)
    expected = np.full(storage.shape, -17.0)
    out = storage[::-1, ::-2]
    with pytest.warns(RuntimeWarning) as warnings_seen:
        assert qa.divide(qa.array(left), qa.array(right), out=out) is out
    assert {str(w.message) for w in warnings_seen} == {
        "divide by zero encountered in divide",
        "invalid value encountered in divide",
    }
    with np.errstate(divide="ignore", invalid="ignore"):
        np.divide(left, right, out=expected[::-1, ::-2])
    np.testing.assert_array_equal(storage, expected)
    valid = ~np.isnan(expected)
    np.testing.assert_array_equal(
        np.signbit(np.asarray(storage)[valid]), np.signbit(expected[valid])
    )


def test_tall_broadcast_output_overlapping_repeated_operand():
    values = np.arange(65 * 3, dtype=float).reshape(65, 3)
    source = qa.array(values)
    right = source[1:2]
    out = source[1:]
    expected = values[:-1] + values[1:2]
    assert qa.add(source[:-1], right, out=out) is out
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("name", ["floor_divide", "remainder", "power"])
@pytest.mark.parametrize("reversed_output", [False, True])
def test_repeated_integer_output_preserves_boundary_values(name, reversed_output):
    values = np.tile(np.array([-(2**63), -9, -1, 0, 5, 2**63 - 1], dtype=np.int64), 32)
    values = values.reshape(48, 4)
    values[10, 1] = -(2**63)
    repeated = [0, -1, -(2**63), -3] if name != "power" else [0, 2, 4, 7]
    buffer = qa.full((48, 8), 99, dtype=int)
    expected = np.full((48, 8), 99, dtype=np.int64)
    selection = (
        (slice(None, None, -1), slice(None, None, -2))
        if reversed_output
        else (
            slice(None),
            slice(None, None, 2),
        )
    )
    out = buffer[selection]
    with np.errstate(divide="ignore", over="ignore"):
        getattr(np, name)(values[::-1], repeated, out=expected[selection])
    if name == "power":
        assert qa.power(qa.array(values)[::-1], qa.array(repeated), out=out) is out
    else:
        with pytest.warns(RuntimeWarning) as notices:
            assert (
                getattr(qa, name)(qa.array(values)[::-1], qa.array(repeated), out=out)
                is out
            )
        expected_warnings = {f"divide by zero encountered in {name}"}
        if name == "floor_divide":
            expected_warnings.add("overflow encountered in floor_divide")
        assert {str(notice.message) for notice in notices} == expected_warnings
    np.testing.assert_array_equal(buffer, expected)


def test_repeated_integer_negative_exponent_leaves_output_unchanged():
    source = qa.full((64, 3), 2, dtype=int)
    output = qa.full(source.shape, 91, dtype=int)
    with pytest.raises(ValueError, match="negative powers"):
        qa.power(source, qa.array([1, 2, -1]), out=output)
    assert (output == 91).all()


@pytest.mark.parametrize("name", ["divide", "true_divide"])
def test_mixed_division_overlapping_input_output(name):
    values = np.array([2.0, 4.0, 8.0, 16.0, 32.0, 64.0])
    actual, expected = qa.array(values), values.copy()
    right = [1, 2, 1, 4, 2]
    getattr(qa, name)(actual[:-1], qa.array(right), out=actual[1:])
    getattr(np, name)(expected[:-1], right, out=expected[1:])
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_logical_and_where_contiguous_matches_numpy_and_strided(dtype):
    values = (np.arange(72).reshape(6, 12) % 5 - 2).astype(dtype)
    other = np.roll(values, 1, axis=1)
    mask = np.arange(72).reshape(6, 12) % 3 == 0
    a, b, c = (
        qa.array(values, dtype=dtype),
        qa.array(other, dtype=dtype),
        qa.array(mask),
    )
    for selection in (
        (slice(None), slice(None)),
        (slice(None, None, -1), slice(None, None, 2)),
    ):
        left, right, condition = a[selection], b[selection], c[selection]
        assert (
            qa.logical_and(left, right).tobytes()
            == np.logical_and(values[selection], other[selection]).tobytes()
        )
        assert (
            qa.where(condition, left, right).tobytes()
            == np.where(mask[selection], values[selection], other[selection]).tobytes()
        )
    assert qa.logical_and(a[:0], b[:0]).shape == (0, 12)
    assert qa.where(c[:0], a[:0], b[:0]).shape == (0, 12)


@pytest.mark.parametrize("size", [0, 1, 15, 16, 17, 31, 32, 33, 65])
@pytest.mark.parametrize("layout", ["1d", "rows", "row_broadcast"])
@pytest.mark.parametrize("reverse", [False, True])
def test_where_bool_makes_true_bytes_one(size, layout, reverse):
    left = np.resize(np.array([0, 2, 128, 1, 255], dtype=np.uint8), 3 * size)
    right = np.resize(np.array([255, 0, 1, 128, 2], dtype=np.uint8), 3 * size)
    condition = np.resize(np.array([0, 1, 2, 0, 128, 255], dtype=np.uint8), 3 * size)
    if layout != "1d":
        left, right, condition = (
            left.reshape(3, size),
            right.reshape(3, size),
            condition.reshape(3, size),
        )
    if layout == "row_broadcast":
        right = right[0].copy()
    if reverse:
        left, right = left[..., ::-1], right[..., ::-1]
    actual = qa.where(
        _typed_buffer_view(condition.view(np.bool_), dtype=bool),
        _typed_buffer_view(left.view(np.bool_), dtype=bool),
        _typed_buffer_view(right.view(np.bool_), dtype=bool),
    )
    expected = np.where(condition != 0, left, right) != 0
    assert actual.tobytes() == expected.tobytes()


def test_where_contiguous_float_preserves_selected_nans():
    import struct

    left = np.array(
        [0x7FF8000000000000, 0x8000000000000000, 0x7FF8000000000000, 0x3FF0000000000000]
        * 8,
        dtype=np.uint64,
    )
    right = left[::-1].copy()
    condition = np.array([True, False, False, True] * 8)
    actual = qa.where(
        qa.array(condition),
        _typed_buffer_view(left.view(np.float64)),
        _typed_buffer_view(right.view(np.float64)),
    )
    assert actual.tobytes() == np.where(condition, left, right).tobytes()
    scalar = struct.unpack("=d", struct.pack("=Q", 0x7FF8000000000000))[0]
    actual = qa.where(
        qa.array(condition), _typed_buffer_view(left.view(np.float64)), scalar
    )
    assert (
        actual.tobytes()
        == np.where(condition, left, np.uint64(0x7FF8000000000000)).tobytes()
    )


def test_where_contiguous_float_flags_match_strided():
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array(
        [0x7FF8000000000000, 0x8000000000000000, 0x7FF8000000000000, 0x3FF0000000000000]
        * 9,
        dtype=np.uint64,
    )
    mask = np.array([False, True, True, False] * 9)
    left = _typed_buffer_view(bits.view(np.float64))
    right = _typed_buffer_view(bits[::-1].copy().view(np.float64))
    condition = qa.array(mask)
    left_strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    right_strided = _typed_buffer_view(np.repeat(bits[::-1], 2).view(np.float64))[::2]
    condition_strided = qa.array(np.repeat(mask, 2))[::2]
    scalar = struct.unpack("=d", struct.pack("=Q", 0x7FF8000000000000))[0]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(c, a, b):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.where(c, a, b)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(condition, left, right) == run(
            condition_strided, left_strided, right_strided
        )
        assert run(condition, left, scalar) == run(
            condition_strided, left_strided, scalar
        )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_logical_and_float_nan_flags_match_strided():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    left = np.array(
        [0, 0x3FF0000000000000, 0x7FF8000000000000, 0x7FF8000000000000] * 16,
        dtype=np.uint64,
    )
    right = np.array(
        [0x7FF8000000000000, 0x7FF8000000000000, 0, 0x3FF0000000000000] * 16,
        dtype=np.uint64,
    )
    contiguous = (
        _typed_buffer_view(left.view(np.float64)),
        _typed_buffer_view(right.view(np.float64)),
    )
    strided = tuple(
        _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
        for bits in (left, right)
    )
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operands):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.logical_and(*operands)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(contiguous) == run(strided)
        zeros = _typed_buffer_view(np.zeros(64))
        nans = _typed_buffer_view(
            np.full(64, 0x7FF8000000000000, dtype=np.uint64).view(np.float64)
        )
        assert run((zeros, nans))[1] == 2
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("size", [7, 8, 9, 15, 16, 17, 65])
@pytest.mark.parametrize("position", [0, 7, 8, -1])
@pytest.mark.parametrize(
    ("side", "left_bits", "special_bits"),
    [
        ("left", 0x3FF0000000000000, 0x7FF8000000000000),
        ("right", 0, 0x7FF8000000000000),
        ("right", 0x3FF0000000000000, 0x7FF8000000000000),
        ("right", 0x3FF0000000000000, 0x7FF8000000000000),
        ("right", 0x3FF8000000000000, 0x4000000000000000),
    ],
)
def test_logical_and_block_guard_matches_strided_flags(
    size, position, side, left_bits, special_bits
):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    left = np.resize(np.array([0, 0x3FF0000000000000], dtype=np.uint64), size)
    right = np.resize(np.array([0x3FF0000000000000, 0], dtype=np.uint64), size)
    index = position % size
    left[index] = left_bits
    (left if side == "left" else right)[index] = special_bits
    contiguous = tuple(
        _typed_buffer_view(bits.view(np.float64)) for bits in (left, right)
    )
    strided = tuple(
        _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
        for bits in (left, right)
    )
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operands):
        import gc

        # GC's elapsed-time accounting itself raises FE_INEXACT. Allocation
        # can trigger a collection, so isolate the native operation from GC.
        was_enabled = gc.isenabled()
        gc.disable()
        try:
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = qa.logical_and(*operands)
            flags = fenv.fetestexcept(31)
            return result.tobytes(), flags
        finally:
            if was_enabled:
                gc.enable()

    try:
        assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_new_logical_functions_match_numpy_nan_flags_and_strides():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    # logical_not leaves no flags at all.
    left = np.array([0, 0x7FF8000000000000, 0x3FF0000000000000], dtype=np.uint64)
    right = np.array([0x7FF8000000000000, 0, 0x7FF8000000000000], dtype=np.uint64)
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation, args):
        assert fenv.feclearexcept(31) == 0
        with np.errstate(invalid="ignore"):
            result = operation(*args)
        return result, fenv.fetestexcept(1)

    try:
        for name in ("logical_or", "logical_xor", "logical_not"):
            numpy_operation = getattr(np, name)
            nleft = left.view(np.float64)
            nright = right.view(np.float64)
            qleft = _typed_buffer_view(nleft)
            qright = _typed_buffer_view(nright)
            numpy_args = (nleft,) if name == "logical_not" else (nleft, nright)
            qarray_args = (qleft,) if name == "logical_not" else (qleft, qright)
            expected, expected_flags = run(numpy_operation, numpy_args)
            if name == "logical_not":
                expected_flags = 0
            actual, actual_flags = run(getattr(qa, name), qarray_args)
            np.testing.assert_array_equal(actual.tolist(), expected)
            assert actual_flags == expected_flags

            nleft_strided = np.repeat(left, 2).view(np.float64)[::2]
            nright_strided = np.repeat(right, 2).view(np.float64)[::2]
            qleft_strided = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
            qright_strided = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[
                ::2
            ]
            numpy_args = (
                (nleft_strided,)
                if name == "logical_not"
                else (nleft_strided, nright_strided)
            )
            qarray_args = (
                (qleft_strided,)
                if name == "logical_not"
                else (qleft_strided, qright_strided)
            )
            expected, expected_flags = run(numpy_operation, numpy_args)
            if name == "logical_not":
                expected_flags = 0
            actual, actual_flags = run(getattr(qa, name), qarray_args)
            np.testing.assert_array_equal(actual.tolist(), expected)
            assert actual_flags == expected_flags
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("size", [0, 1, 7, 8, 9, 15, 16, 17, 65])
def test_logical_not_simd_matches_strided_flags(size):
    import gc
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    bits = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                1,
                0x7FF0000000000000,
                0x7FF8000000000000,
                0x7FF8000000000000,
            ],
            dtype=np.uint64,
        ),
        size,
    )
    contiguous = _typed_buffer_view(bits.view(np.float64))
    strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    expected = (bits & np.uint64(0x7FFFFFFFFFFFFFFF) == 0).astype(np.uint8).tobytes()
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    was_enabled = gc.isenabled()
    gc.disable()

    def run(source):
        assert fenv.feclearexcept(31) == 0
        result = qa.logical_not(source)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        result, flags = run(contiguous)
        assert result == expected
        assert (result, flags) == run(strided)
        assert flags == 0
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if was_enabled:
            gc.enable()


@pytest.mark.parametrize(
    ("value_dtype", "lower_dtype", "upper_dtype"),
    [(int, int, float), (float, int, int), (bool, bool, bool)],
)
def test_clip_broadcasts_strided_values_and_mixed_dtypes(
    value_dtype, lower_dtype, upper_dtype
):
    values = [[0, 1, 0], [1, 0, 1]]
    lower = [[0, 0, 1]]
    upper = [[1], [0]]
    actual = qa.array(values, dtype=value_dtype)[:, ::-1]
    expected = np.array(values, dtype=value_dtype)[:, ::-1]
    result = qa.clip(
        actual, qa.array(lower, dtype=lower_dtype), qa.array(upper, dtype=upper_dtype)
    )
    reference = np.clip(
        expected, np.array(lower, dtype=lower_dtype), np.array(upper, dtype=upper_dtype)
    )
    assert np.dtype(result.dtype) == reference.dtype
    np.testing.assert_array_equal(result.tolist(), reference)


def test_clip_preserves_nan_signed_zero_and_missing_bounds():
    values = qa.array([float("-inf"), -0.0, 0.0, float("inf"), float("nan")])
    result = np.array(qa.clip(values, -0.0, 1.0).tolist())
    np.testing.assert_array_equal(result[:4], [-0.0, -0.0, -0.0, 1.0])
    np.testing.assert_array_equal(np.signbit(result[:4]), [True, True, True, False])
    assert np.isnan(result[4])
    assert all(np.isnan(qa.clip(values, float("nan"), 1.0).tolist()))
    assert all(np.isnan(qa.clip(values, 0.0, float("nan")).tolist()))
    assert qa.clip([1, 2, 3], None, 2).tolist() == [1, 2, 2]
    assert qa.clip([1, 2, 3], 2, None).tolist() == [2, 2, 3]
    assert qa.clip([1, 2, 3], 3, 1).tolist() == [1, 1, 1]
    with pytest.raises(ValueError):
        qa.clip(values, None, None)


def test_clip_scalar_empty_and_integer_precision():
    assert qa.clip(qa.array(4), 1, 3) == 3
    result = qa.clip(qa.zeros((2, 0, 3)), [[1.0, 2.0, 3.0]], 4.0)
    assert result.shape == (2, 0, 3)
    large = 2**53
    assert qa.clip([large + 1, large + 3], large + 2, large + 4).tolist() == [
        large + 2,
        large + 3,
    ]


def test_clip_quiet_nans_do_not_set_invalid_flag():
    import ctypes
    import platform
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("FE_INVALID value is specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 1) == 0
    values = qa.array([float("nan")] * 1024)
    try:
        for lower, upper in (
            (0.0, 1.0),
            (0.0, None),
            (None, 1.0),
            (float("nan"), 1.0),
            (0.0, float("nan")),
        ):
            assert fenv.feclearexcept(1) == 0
            qa.clip(values, lower, upper)
            assert fenv.fetestexcept(1) == 0
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 1) == 0


def test_clip_nan_and_existing_float_flags():
    import ctypes
    import platform
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array(
        [0x7FF8000000000000, 0x7FF8000000000000, 0x3FE0000000000000] * 341
        + [
            0x7FF8000000000000,
            0x7FF8000000000000,
        ],
        dtype=np.uint64,
    )
    values = qa.array(bits.view(np.float64))
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 3) == 0
    try:
        assert fenv.feclearexcept(3) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.clip(values, 0.25, 0.75)
        # A NaN is no error, and what was set before stays.
        assert fenv.fetestexcept(3) == 2
        assert result.tobytes() == bits.tobytes()
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 3) == 0


@pytest.mark.parametrize("operation", [qa.maximum, qa.minimum])
@pytest.mark.parametrize("dtype", [float, int])
def test_contiguous_extrema_match_strided_fallback(operation, dtype):
    values = [-1, 0, 1, 2**53 + 1, 2**63 - 1]
    other = [0, -1, 2, 2**53 + 2, -(2**63)]
    a = qa.array([99] + values, dtype=dtype)[1:]
    b = qa.array(other, dtype=dtype)
    a_strided = qa.array([x for value in values for x in (value, 0)], dtype=dtype)[::2]
    b_strided = qa.array([x for value in other for x in (value, 0)], dtype=dtype)[::2]
    for left, right, reference_left, reference_right in (
        (a, b, a_strided, b_strided),
        (a, True, a_strided, True),
        (False, a, False, a_strided),
    ):
        actual = operation(left, right)
        expected = operation(reference_left, reference_right)
        assert actual.dtype is expected.dtype
        assert actual.shape == expected.shape
        assert actual.tobytes() == expected.tobytes()
    assert operation(qa.zeros((0, 3), dtype=dtype), 1).shape == (0, 3)


@pytest.mark.parametrize("operation", [qa.maximum, qa.minimum])
@pytest.mark.parametrize("special", [None, 0x7FF8000000000000])
@pytest.mark.parametrize("right_nan", [0x7FF8000000000000])
def test_extrema_block_nan_screen_matches_strided(operation, special, right_nan):
    import gc
    import platform
    import struct

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits = np.array([0x3FF8000000000000, 0x4000000000000000] * 8, dtype=np.uint64)
    if special is not None:
        bits[6] = special
    other_bits = np.array(
        [0x8000000000000000, 0, right_nan, 0x3FF0000000000000] * 4, dtype=np.uint64
    )
    left = _typed_buffer_view(bits.view(np.float64))
    right = _typed_buffer_view(other_bits.view(np.float64))
    left_strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    right_strided = _typed_buffer_view(np.repeat(other_bits, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    gc_enabled = gc.isenabled()
    gc.disable()
    try:

        def run(a, b, out=None):
            assert fenv.feclearexcept(31) == 0
            result = operation(a, b, out=out)
            flags = fenv.fetestexcept(31)
            return result.tobytes(), flags

        assert run(left, right) == run(left_strided, right_strided)
        nan_scalar = struct.unpack("=d", struct.pack("=Q", right_nan))[0]
        for scalar in (0.0, nan_scalar):
            output = left.copy()
            assert run(output, scalar, out=output) == run(left_strided, scalar)
            output = left.copy()
            assert run(scalar, output, out=output) == run(scalar, left_strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


@pytest.mark.parametrize("name", ["minimum", "maximum"])
@pytest.mark.parametrize("sparse_specials", [False, True])
def test_extrema_contiguous_blocks_preserve_operand_bits(name, sparse_specials):
    if sparse_specials:
        left = np.linspace(0.125, 2.0, 513)
        right = np.linspace(0.5, 2.5, 513)
        left[384], right[384] = -0.0, 0.0
    else:
        left = np.resize(np.array([0, 1.5, -0.0, -2.0]), 513)
        right = np.resize(np.array([-0.0, 0.5, 0, -3.0]), 513)
    left.view(np.uint64)[[128, 255, 256, 512]] = [
        0x7FF8000000000000,
        0x7FF8000000000000,
        1,
        0x7FF0000000000000,
    ]
    right.view(np.uint64)[[128, 255, 256, 512]] = [
        0x7FF8000000000000,
        0x7FF8000000000000,
        0,
        0x7FF8000000000000,
    ]
    operation = getattr(qa, name)
    expected = operation(
        _typed_buffer_view(np.repeat(left, 2))[::2],
        _typed_buffer_view(np.repeat(right, 2))[::2],
    ).tobytes()

    a = _typed_buffer_view(left).copy()
    b = _typed_buffer_view(right).copy()
    assert operation(a, b).tobytes() == expected
    assert operation(a, b, out=a).tobytes() == expected
    a = _typed_buffer_view(left).copy()
    assert operation(a, b, out=b).tobytes() == expected
    strided = _typed_buffer_view(np.repeat(left, 2))[::2]
    out = qa.empty(len(left))
    for scalar in (-0.0, float(right[128])):
        assert (
            operation(a, scalar, out=out).tobytes()
            == operation(strided, scalar).tobytes()
        )
        assert (
            operation(scalar, a, out=out).tobytes()
            == operation(scalar, strided).tobytes()
        )


@pytest.mark.parametrize("name", ["minimum", "maximum"])
def test_minimum_maximum_broadcast_nonuniform_values(name):
    left = np.array([[4.0, -3.0, 0.0], [-8.0, 2.5, 9.0]])
    right = np.array([1.0, -5.0, 0.5])
    result = getattr(qa, name)(qa.array(left), qa.array(right))
    expected = getattr(np, name)(left, right)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize(
    "operation",
    [operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge],
)
@pytest.mark.parametrize("dtype", [float, int])
def test_contiguous_scalar_comparisons_match_strided_fallback(operation, dtype):
    values = [-1, 0, 1, 2**53 + 1, 2**63 - 1]
    a = qa.array([99] + values, dtype=dtype)[1:]
    strided = qa.array([x for value in values for x in (value, 0)], dtype=dtype)[::2]
    for scalar in (False, 1, 2**53 + 1, 2**63, 0.5):
        assert operation(a, scalar).tobytes() == operation(strided, scalar).tobytes()
        assert operation(scalar, a).tobytes() == operation(scalar, strided).tobytes()
    assert operation(qa.zeros((0, 3), dtype=dtype), 1).shape == (0, 3)


@pytest.mark.parametrize(
    "operation",
    [operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge],
)
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_contiguous_array_comparisons_match_strided_fallback(operation, dtype):
    if dtype is float:
        values = [float("nan"), float("inf"), -float("inf"), -0.0, 0.0, -2.0, 1.0]
        other = [1.0, float("inf"), 0.0, 0.0, -0.0, float("nan"), -2.0]
    elif dtype is int:
        values = [-(2**63), 2**63 - 1, 2**53 + 1, -1, 0, 1, 42]
        other = [2**63 - 1, -(2**63), 2**53, 0, 0, 1, -42]
    else:
        values = [True, False, True, False, True, False, True]
        other = [False, True, True, False, False, True, True]
    values, other = values * 17, other * 17
    a = qa.array([values[0]] + values, dtype=dtype)[1:]
    b = qa.array([other[0]] + other, dtype=dtype)[1:]
    a_strided = qa.array([x for value in values for x in (value, value)], dtype=dtype)[
        ::2
    ]
    b_strided = qa.array([x for value in other for x in (value, value)], dtype=dtype)[
        ::2
    ]
    for left, right, reference_left, reference_right in (
        (a, b, a_strided, b_strided),
        (a, a, a_strided, a_strided),
        (
            a.reshape(7, 17),
            b.reshape(7, 17),
            a_strided.reshape(7, 17),
            b_strided.reshape(7, 17),
        ),
    ):
        actual = operation(left, right)
        expected = operation(reference_left, reference_right)
        assert actual.dtype is bool
        assert actual.shape == expected.shape
        assert actual.tobytes() == expected.tobytes()
        np.testing.assert_array_equal(
            actual.tolist(),
            operation(
                np.asarray(reference_left.tolist()),
                np.asarray(reference_right.tolist()),
            ),
        )
    assert operation(
        qa.zeros((0, 3), dtype=dtype), qa.zeros((0, 3), dtype=dtype)
    ).shape == (0, 3)


@pytest.mark.parametrize(
    ("name", "op"), [("bitwise_and", operator.and_), ("bitwise_or", operator.or_)]
)
@pytest.mark.parametrize("dtype", [int, bool])
def test_contiguous_array_bitwise_matches_strided(name, op, dtype):
    values = (
        [-(2**63), 2**63 - 1, -3, 0, 1, 5, -1]
        if dtype is int
        else [True, False, True, False, True, False, True]
    ) * 19
    other = (
        [2**63 - 1, -(2**63), 5, 0, -1, 3, 1]
        if dtype is int
        else [False, True, True, False, False, True, True]
    ) * 19
    a = qa.array([values[0]] + values, dtype=dtype)[1:]
    b = qa.array([other[0]] + other, dtype=dtype)[1:]
    a_strided = qa.array([x for value in values for x in (value, value)], dtype=dtype)[
        ::2
    ]
    b_strided = qa.array([x for value in other for x in (value, value)], dtype=dtype)[
        ::2
    ]
    expected = getattr(np, name)(
        np.array(values, dtype=dtype), np.array(other, dtype=dtype)
    )
    for operation in (getattr(qa, name), op):
        result = operation(a, b)
        assert result.dtype is dtype
        assert result.tobytes() == operation(a_strided, b_strided).tobytes()
        np.testing.assert_array_equal(result.tolist(), expected)
        np.testing.assert_array_equal(operation(a, a).tolist(), values)
        assert operation(
            qa.zeros((0, 3), dtype=dtype), qa.zeros((0, 3), dtype=dtype)
        ).shape == (0, 3)


@pytest.mark.parametrize(
    ("name", "op"), [("bitwise_and", operator.and_), ("bitwise_or", operator.or_)]
)
@pytest.mark.parametrize(
    ("dtype", "scalar"),
    [
        (int, -(2**63)),
        (int, 2**63 - 1),
        (int, True),
        (bool, False),
        (bool, True),
        (bool, -3),
    ],
)
def test_contiguous_scalar_bitwise_matches_strided(name, op, dtype, scalar):
    values = (
        [-(2**63), -7, 0, 1, 2**63 - 1]
        if dtype is int
        else [True, False, True, False, True]
    )
    actual = qa.array([values[0]] + values, dtype=dtype)[1:]
    strided = qa.array([x for value in values for x in (value, value)], dtype=dtype)[
        ::2
    ]
    reference = np.array(values, dtype=dtype)
    for operation in (getattr(qa, name), op):
        for left, right, expected in (
            (actual, scalar, getattr(np, name)(reference, scalar)),
            (scalar, actual, getattr(np, name)(scalar, reference)),
        ):
            result = operation(left, right)
            assert result.dtype is (
                bool if dtype is bool and type(scalar) is bool else int
            )
            np.testing.assert_array_equal(result.tolist(), expected)
            fallback = (
                operation(strided, scalar)
                if left is actual
                else operation(scalar, strided)
            )
            assert result.tobytes() == fallback.tobytes()
        assert operation(qa.zeros((0, 3), dtype=dtype), scalar).shape == (0, 3)


@pytest.mark.parametrize(
    ("name", "op"), [("bitwise_and", operator.and_), ("bitwise_or", operator.or_)]
)
@pytest.mark.parametrize("dtype", [int, bool])
def test_strided_bitwise_multidimensional_views(name, op, dtype):
    source = (np.arange(120, dtype=np.int64) - 60).astype(dtype).reshape(3, 4, 10)
    actual = qa.array(source, dtype=dtype)
    selections = (
        (
            (slice(None), slice(None, None, -1), slice(None, None, 2)),
            (slice(None, None, -1), slice(None), slice(1, None, 2)),
        ),
        (
            (slice(None), slice(None), slice(None, None, -1)),
            (slice(None, None, -1), slice(None), slice(None, None, -1)),
        ),
        (
            (slice(None), slice(None, None, 2), slice(None, None, 3)),
            (slice(None, None, -1), slice(1, None, 2), slice(None, None, 3)),
        ),
    )
    for left_key, right_key in selections:
        left, right = actual[left_key], actual[right_key]
        expected_left, expected_right = source[left_key], source[right_key]
        for operation in (getattr(qa, name), op):
            expected = getattr(np, name)(expected_left, expected_right)
            np.testing.assert_array_equal(operation(left, right).tolist(), expected)
            np.testing.assert_array_equal(
                operation(left.T, right.T).tolist(), expected.T
            )
            for scalar in (True, -3):
                expected_scalar = getattr(np, name)(expected_left, scalar)
                np.testing.assert_array_equal(
                    operation(left, scalar).tolist(), expected_scalar
                )
                np.testing.assert_array_equal(
                    operation(scalar, left).tolist(), expected_scalar
                )
        assert getattr(qa, name)(left[:0], right[:0]).shape == expected[:0].shape


@pytest.mark.parametrize("name", ["bitwise_and", "bitwise_or"])
@pytest.mark.parametrize("dtype", [int, bool])
def test_bitwise_array_overlapping_output(name, dtype):
    values = [dtype(x) for x in (1, 0, 3, 1, 0, 2, 1)]
    actual, expected = qa.array(values), np.array(values)
    output = actual[1:]
    result = getattr(qa, name)(actual[:-1], actual[1:], out=output)
    getattr(np, name)(expected[:-1], expected[1:], out=expected[1:])
    assert result is output
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("name", ["bitwise_and", "bitwise_or"])
def test_bitwise_scalar_and_sequence_results(name):
    operation = getattr(qa, name)
    reference = getattr(np, name)
    result = operation(np.int64(-7), np.int64(5))
    assert type(result) is int
    assert result == int(reference(-7, 5))
    assert type(operation(np.bool_(True), np.bool_(False))) is bool
    np.testing.assert_array_equal(
        operation([1, 2], [3, 1]).tolist(), reference([1, 2], [3, 1])
    )


@pytest.mark.parametrize(
    "name", ["less", "less_equal", "equal", "not_equal", "greater", "greater_equal"]
)
def test_array_comparisons_with_overlapping_output(name):
    values = [True, False, True, True, False, False, True]
    actual, expected = qa.array(values), np.array(values)
    output = actual[1:]
    result = getattr(qa, name)(actual[:-1], actual[1:], out=output)
    reference = getattr(np, name)(expected[:-1], expected[1:], out=expected[1:])
    assert result is output
    np.testing.assert_array_equal(result.tolist(), reference)
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize(
    "name", ["less", "less_equal", "equal", "not_equal", "greater", "greater_equal"]
)
def test_comparison_scalar_and_sequence_results(name):
    operation = getattr(qa, name)
    reference = getattr(np, name)
    for left, right in ((1.0, 2.0), (np.float64(1.0), np.float64(1.0)), (True, False)):
        result = operation(left, right)
        assert type(result) is bool
        assert result == bool(reference(left, right))
    for left, right in (([1.0, 2.0], [1.0, 3.0]), ([], [])):
        result = operation(left, right)
        assert isinstance(result, qa.nvarray)
        np.testing.assert_array_equal(result.tolist(), reference(left, right))


@pytest.mark.parametrize("operation", [qa.add, qa.multiply])
@pytest.mark.parametrize("nan_side", ["left", "right", "both"])
def test_binary_rows_contiguous_nan_screen_preserves_bits_and_warnings(
    operation, nan_side
):
    left = np.full((2, 32), 0x3FF0000000000000, dtype=np.uint64)
    right = left.copy()
    if nan_side in ("left", "both"):
        left[1, 13] = 0x7FF8000000000000
    if nan_side in ("right", "both"):
        right[1, 13] = 0x7FF8000000000000
    contiguous_left = qa.array(left.view(np.float64))
    strided_left = qa.array(np.repeat(left, 2, axis=1).view(np.float64))[:, ::2]
    strided_right = qa.array(np.repeat(right, 2, axis=1).view(np.float64))[:, ::2]

    def run(a):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation(a, strided_right)
        return result.tobytes(), [(item.category, str(item.message)) for item in caught]

    assert run(contiguous_left) == run(strided_left)


def test_simd_extrema_clip_and_comparison_nan_flags():
    import ctypes
    import platform
    import struct
    import sys

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array(
        [
            0x7FF8000000000000,
            0x7FF8000000000000,
            0,
            0x8000000000000000,
            0x3FF0000000000000,
            0x7FF8000000000000,
            0x7FF8000000000000,
        ],
        dtype=np.uint64,
    )
    other_bits = np.array(
        [
            0x7FF8000000000000,
            0x7FF8000000000000,
            0x8000000000000000,
            0,
            0x7FF8000000000000,
            0x3FF0000000000000,
            0x7FF8000000000000,
        ],
        dtype=np.uint64,
    )
    a = qa.array(bits.view(np.float64))
    b = qa.array(other_bits.view(np.float64))
    a_strided = qa.array(np.repeat(bits, 2).view(np.float64))[::2]
    b_strided = qa.array(np.repeat(other_bits, 2).view(np.float64))[::2]
    long_bits = np.tile(bits, 19)
    long_other_bits = np.tile(other_bits, 19)
    long_a = qa.array(long_bits.view(np.float64))
    long_b = qa.array(long_other_bits.view(np.float64))
    long_a_strided = qa.array(np.repeat(long_bits, 2).view(np.float64))[::2]
    long_b_strided = qa.array(np.repeat(long_other_bits, 2).view(np.float64))[::2]
    scalars = [
        0.0,
        -0.0,
        struct.unpack("=d", struct.pack("=Q", 0x7FF8000000000000))[0],
        struct.unpack("=d", struct.pack("=Q", 0x7FF8000000000000))[0],
    ]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 3) == 0

    def run(function):
        assert fenv.feclearexcept(3) == 0
        assert fenv.feraiseexcept(2) == 0
        result = function()
        flags = fenv.fetestexcept(3)
        return result.tobytes(), flags

    try:
        for operation in (qa.maximum, qa.minimum):
            assert run(lambda: operation(a, b)) == run(
                lambda: operation(a_strided, b_strided)
            )
            for scalar in scalars:
                assert run(lambda: operation(a, scalar)) == run(
                    lambda: operation(a_strided, scalar)
                )
                assert run(lambda: operation(scalar, b)) == run(
                    lambda: operation(scalar, b_strided)
                )
        for operation in (
            operator.lt,
            operator.le,
            operator.eq,
            operator.ne,
            operator.gt,
            operator.ge,
        ):
            assert run(lambda: operation(a, b)) == run(
                lambda: operation(a_strided, b_strided)
            )
            assert run(lambda: operation(long_a, long_b)) == run(
                lambda: operation(long_a_strided, long_b_strided)
            )
        for scalar in scalars:
            for lower, upper in ((scalar, None), (None, scalar)):
                assert run(lambda: qa.clip(a, lower, upper)) == run(
                    lambda: qa.clip(a_strided, lower, upper)
                )
            for operation in (
                operator.lt,
                operator.le,
                operator.eq,
                operator.ne,
                operator.gt,
                operator.ge,
            ):
                assert run(lambda: operation(a, scalar)) == run(
                    lambda: operation(a_strided, scalar)
                )
                assert run(lambda: operation(scalar, a)) == run(
                    lambda: operation(scalar, a_strided)
                )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 3) == 0


def test_dot_cross_and_stacking():
    data = np.arange(24.0).reshape(4, 2, 3)
    matrix = np.arange(12.0).reshape(3, 4)
    a = qa.array(data.tolist())
    b = qa.array(matrix.tolist())
    np.testing.assert_allclose(qa.dot(a, b).tolist(), np.dot(data, matrix))
    np.testing.assert_allclose(
        qa.cross(a, [1, 2, 3]).tolist(), np.cross(data, [1, 2, 3])
    )
    np.testing.assert_allclose(qa.cross([1, 0, 0], [0, 1, 0]).tolist(), [0, 0, 1])
    assert qa.stack(([1, 2], [3, 4]), axis=-1).tolist() == [[1, 3], [2, 4]]
    assert qa.hstack(([[1], [2]], [[3], [4]])).tolist() == [[1, 3], [2, 4]]
    with pytest.raises(NotImplementedError):
        _ = a @ b


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("shape", [(3,), (2, 3), (2, 2, 3), (2, 0, 3)])
@pytest.mark.parametrize("step", [-1, 1])
def test_stack_matching_arrays(dtype, shape, step):
    values = np.arange(2 * np.prod(shape), dtype=np.int64).reshape((2,) + shape)
    data = values % 2 == 0 if dtype is bool else values.astype(dtype)
    source = qa.array(data, dtype=dtype)
    selection = (slice(None),) + (slice(None, None, step),) * len(shape)
    data = data[selection]
    source = source[selection]
    for axis in range(-len(shape) - 1, len(shape) + 1):
        result = qa.stack((source[0], source[1]), axis=axis)
        expected = np.stack((data[0], data[1]), axis=axis)
        assert result.shape == expected.shape
        assert result.dtype is dtype
        assert result.tobytes() == expected.tobytes()
    assert (
        qa.stack((source[0], source[1]), axis=0).tobytes()
        == qa.stack(iter((source[0], source[1])), axis=0).tobytes()
    )


def test_stack_matching_contiguous_preserves_float_bits_and_independence():
    bits = np.array(
        [
            0x7FF8000000000000,
            0x8000000000000000,
            0x7FF8000000000000,
            0x3FF0000000000000,
        ],
        dtype=np.uint64,
    )
    source = _typed_buffer_view(bits.view(np.float64))
    result = qa.stack((source[:2], source[2:]), axis=1)
    assert result.tobytes() == np.stack((bits[:2], bits[2:]), axis=1).tobytes()
    before = result.tobytes()
    bits[0] = 0
    assert result.tobytes() == before


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_tolist_strided_leaf_values(dtype):
    data = np.arange(24).reshape(2, 3, 4).astype(dtype)
    actual = qa.array(data, dtype=dtype)
    assert actual[::-1, :, ::-2].tolist() == data[::-1, :, ::-2].tolist()
    assert actual[:, :0, :].tolist() == data[:, :0, :].tolist()


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("shape", [(0, 3), (3, 0), (3, 5)])
@pytest.mark.parametrize("method", ["tolist", "tolistoftuples"])
def test_python_rows_preserve_types_and_strides(dtype, shape, method):
    data = np.arange(shape[0] * shape[1]).reshape(shape).astype(dtype)
    if dtype is bool and data.size:
        data.view(np.uint8)[0, 0] = 128
    view = _typed_buffer_view(data, dtype=dtype)[::-1, ::-2]
    expected = data[::-1, ::-2].tolist()
    if method == "tolistoftuples":
        expected = [tuple(row) for row in expected]
    result = getattr(view, method)()
    assert result == expected
    assert all(
        type(row) is (tuple if method == "tolistoftuples" else list) for row in result
    )
    assert all(type(value) is dtype for row in result for value in row)


@pytest.mark.parametrize("kind", [float, int, bool])
@pytest.mark.parametrize(
    "shape", [(3,), (0,), (4, 3), (2, 0), (0, 3), (2, 3, 4), (2, 1, 3, 2)]
)
def test_totuples_all_the_way_down(kind: type, shape: tuple[int, ...]) -> None:
    """Nested tuples of Python scalars, for views too."""

    def nested(value: object) -> object:
        return tuple(map(nested, value)) if isinstance(value, list) else value

    source = np.arange(np.prod(shape)).reshape(shape).astype(kind)
    for view in (source, source.T, source[::-1]):
        result = qa.asarray(view).totuples()
        assert repr(result) == repr(nested(view.tolist()))
        assert hash(result) == hash(nested(view.tolist()))


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_hstack_one_dimensional_strided_arrays_are_independent(dtype):
    values = np.arange(12).astype(dtype)
    source = qa.array(values, dtype=dtype)
    parts = (source[1::2], source[::-2], source[:0])
    result = qa.hstack(parts)
    assert result.dtype is dtype
    assert (
        result.tobytes()
        == np.hstack((values[1::2], values[::-2], values[:0])).tobytes()
    )
    snapshot = result.tobytes()
    source[1] = dtype(0)
    assert result.tobytes() == snapshot
    assert qa.hstack(iter(parts)).tobytes() == qa.hstack(parts).tobytes()


def test_hstack_preserves_float_bits_and_mixed_dtype_fallback():
    bits = np.array(
        [0x7FF8000000000000, 0x8000000000000000, 0x7FF8000000000000], dtype=np.uint64
    )
    source = _typed_buffer_view(bits.view(np.float64))
    assert (
        qa.hstack((source[::-1], source[:1])).tobytes()
        == np.hstack((bits[::-1], bits[:1])).tobytes()
    )
    mixed = qa.hstack((qa.array([1, 2]), qa.array([3.5])))
    assert mixed.dtype is float
    assert mixed.tolist() == [1.0, 2.0, 3.5]


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(
    ("shape_a", "shape_b"),
    [
        ((3, 2), (3, 4)),
        ((2, 1, 3), (2, 4, 3)),
        ((2, 3, 2, 4), (2, 1, 2, 4)),
        ((0, 2, 3), (0, 4, 3)),
        ((2, 0, 3), (2, 0, 3)),
        ((2, 3, 0), (2, 1, 0)),
    ],
)
def test_hstack_contiguous_multidimensional(dtype, shape_a, shape_b):
    left_values = np.arange(np.prod(shape_a), dtype=np.int64).reshape(shape_a)
    right_values = np.arange(np.prod(shape_b), dtype=np.int64).reshape(shape_b) + 2
    if dtype is bool:
        left, right = left_values % 2 == 0, right_values % 3 == 0
    else:
        left, right = left_values.astype(dtype), right_values.astype(dtype)
    a = qa.array(left, dtype=dtype)
    b = qa.array(right, dtype=dtype)
    result = qa.hstack((a, b))
    expected = np.hstack((left, right))
    assert result.dtype is dtype
    assert result.shape == expected.shape
    assert result.tobytes() == expected.tobytes()
    if result.size:
        snapshot = result.tobytes()
        first = a[(0,) * len(shape_a)]
        a[(0,) * len(shape_a)] = dtype(0 if first != 0 else 1)
        assert result.tobytes() == snapshot


def test_hstack_multidimensional_offsets_bits_and_fallbacks():
    bits = np.array(
        [0x7FF8000000000000, 0x8000000000000000, 0x7FF8000000000000, 0x3FF0000000000000]
        * 6,
        dtype=np.uint64,
    ).reshape(4, 2, 3)
    source = _typed_buffer_view(bits.view(np.float64))
    result = qa.hstack((source[1:3], source[2:4]))
    assert result.tobytes() == np.hstack((bits[1:3], bits[2:4])).tobytes()
    assert qa.hstack((qa.array([[1], [2]]), qa.array([[3.5], [4.5]]))).tolist() == [
        [1.0, 3.5],
        [2.0, 4.5],
    ]
    with pytest.raises(ValueError, match="shapes do not match"):
        qa.hstack((qa.zeros((2, 3)), qa.zeros((3, 4))))


@pytest.mark.parametrize("dimension", [2, 3])
def test_cross_float_vectors_match_batched_path_for_strided_views(dimension):
    left_data = np.array([3.0, -0.0, 7.0, 2.0, -4.0, 5.0])[: dimension * 2]
    right_data = np.array([6.0, 1.0, -2.0, 8.0, 3.0, -1.0])[: dimension * 2]
    left = _typed_buffer_view(left_data)[::-2]
    right = qa.array(right_data)[::-2]
    expected = qa.cross(qa.array([left.tolist()]), qa.array([right.tolist()])).tolist()[
        0
    ]
    result = qa.cross(left, right)
    if dimension == 2:
        assert type(result) is float
    else:
        assert isinstance(result, qa.nvarray)
        assert result.shape == (3,)
        result = result.tolist()
    np.testing.assert_array_equal(result, expected)
    np.testing.assert_array_equal(np.signbit(result), np.signbit(expected))


@pytest.mark.parametrize("dimension", [2, 3])
def test_cross_float_vectors_round_products_before_subtracting(dimension):
    left = [1.0000000000000002, 1.0]
    right = [1.0, 0.9999999999999998]
    if dimension == 3:
        left.append(0.0)
        right.append(0.0)
    result = qa.cross(qa.array(left), qa.array(right))
    assert (result if dimension == 2 else result[2]) == 0.0


@pytest.mark.parametrize(
    ("left", "right"),
    [
        ([1e308, 1e308], [1e308, 1e308]),
        ([float("inf"), 0.0, 0.0], [0.0, 1.0, 0.0]),
        ([float("nan"), 2.0], [3.0, 4.0]),
        ([1e-300, -0.0, 2.0], [1e-300, 0.0, -0.0]),
    ],
)
def test_cross_float_vectors_preserve_values_and_warnings(left, right):
    def run(a, b):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = qa.cross(a, b)
        return result, [str(warning.message) for warning in caught]

    actual, actual_warnings = run(qa.array(left), qa.array(right))
    expected, expected_warnings = run(qa.array([left]), qa.array([right]))
    expected = expected.tolist()[0]
    if isinstance(actual, qa.nvarray):
        actual = actual.tolist()
    np.testing.assert_array_equal(actual, expected)
    np.testing.assert_array_equal(np.signbit(actual), np.signbit(expected))
    assert actual_warnings == expected_warnings


def test_cross_float_vectors_preserve_existing_float_flags():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array([0x7FF8000000000000, 0x3FF0000000000000], dtype=np.uint64)
    left = _typed_buffer_view(bits.view(np.float64))
    right = qa.array([1.0, 1.0])
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 3) == 0
    try:
        assert fenv.feclearexcept(3) == 0
        assert fenv.feraiseexcept(2) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            qa.cross(left, right)
            assert fenv.fetestexcept(3) == 2
        assert not caught
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 3) == 0


def test_tile_nonuniform_strided_views():
    data = np.array([[2, -3, 5], [7, 11, -13]])
    view = qa.array(data)[:, ::-1]
    np.testing.assert_array_equal(
        qa.tile(view, (2, 2)).tolist(), np.tile(data[:, ::-1], (2, 2))
    )

    vector = qa.array([2, 91, -3, 74, 5])[::2]
    np.testing.assert_array_equal(qa.tile(vector, 2).tolist(), np.tile([2, -3, 5], 2))


@pytest.mark.parametrize("reps", [(2, 3), (2, 2, 3), (2, 1, 2, 3), (0, 3)])
def test_tile_repeats_typed_blocks_and_preserves_float_bits(reps):
    bits = np.array(
        [
            [0, 0x8000000000000000, 0x7FF8000000000000],
            [0x7FF8000000000000, 1, 0x4014000000000000],
        ],
        dtype=np.uint64,
    )[:, ::-1]
    result = qa.tile(qa.asarray(bits.view(np.float64)), reps)
    assert result.shape == np.tile(bits, reps).shape
    assert result.tobytes() == np.tile(bits, reps).tobytes()


def test_tile_normalizes_noncanonical_boolean_blocks():
    values = np.array([[255, 0, 32], [0, 1, 0]], dtype=np.uint8)
    result = qa.tile(qa.asarray(values.view(np.bool_)), (2, 3, 2))
    assert result.tobytes() == np.tile(values != 0, (2, 3, 2)).tobytes()


@pytest.mark.parametrize("axis", [0, 1, 2])
@pytest.mark.parametrize("strided", [False, True])
@pytest.mark.parametrize("uniform", [None, 1, 2, 3, 4, 9])
def test_repeat_multidimensional_spans_preserve_nans(axis, strided, uniform):
    bits = np.resize(
        np.array(
            [0x8000000000000000, 0x7FF8000000000000, 0x7FF8000000000000, 1],
            dtype=np.uint64,
        ),
        (3, 5, 7),
    )
    if strided:
        bits = bits[::-1, :, ::-2]
    counts = uniform if uniform is not None else np.arange(bits.shape[axis]) % 3
    expected = np.repeat(bits, counts, axis=axis)
    result = qa.repeat(qa.asarray(bits.view(np.float64)), counts, axis=axis)
    assert result.shape == expected.shape
    assert result.tobytes() == expected.tobytes()


def test_repeat_multidimensional_normalizes_boolean_bytes():
    raw = np.array([[0, 32, 1], [255, 0, 16]], dtype=np.uint8).T
    for axis in (0, 1):
        result = qa.repeat(qa.asarray(raw.view(np.bool_)), 3, axis=axis)
        np.testing.assert_array_equal(result, np.repeat(raw != 0, 3, axis=axis))


@pytest.mark.parametrize("last_count", [33, 257])
def test_repeat_strided_boolean_columns_preserves_truth_for_variable_counts(last_count):
    raw = np.resize(np.array([0, 32, 1, 255, 0, 16], dtype=np.uint8), (6, 12))
    counts = np.array([0, 1, 2, 3, 4, last_count])
    source = qa.asarray(raw.view(np.bool_))[::-1, ::-2]
    expected = np.repeat(raw[::-1, ::-2] != 0, counts, axis=1)
    result = qa.repeat(source, counts, axis=1)
    assert result.shape == expected.shape
    assert result.tobytes() == expected.tobytes()


@pytest.mark.parametrize(("axis", "repeats"), [(None, 2), (0, [2, 1]), (1, [1, 2, 3])])
def test_repeat_nonuniform_strided_views(axis, repeats):
    data = np.array([[2, -3, 5], [7, 11, -13]])
    view = qa.array(data)[:, ::-1]
    actual = qa.repeat(view, repeats, axis=axis)
    expected = np.repeat(data[:, ::-1], repeats, axis=axis)
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("step", [1, -1, 2, -2])
def test_repeat_twice_preserves_floats_and_boolean_truth(step):
    bits = np.array(
        [0x8000000000000000, 0x7FF8000000000000, 0x7FF8000000000000, 1],
        dtype=np.uint64,
    )
    source = qa.frombuffer(bits.tobytes())[::step]
    assert qa.repeat(source, 2).tobytes() == np.repeat(bits[::step], 2).tobytes()

    raw = bytes([255, 0, 32, 1])
    source = qa.frombuffer(raw, dtype=bool)[::step]
    expected = bytes(bool(byte) for byte in raw[::step] for _ in range(2))
    assert qa.repeat(source, 2).tobytes() == expected


@pytest.mark.parametrize("axis", [0, 1, None])
def test_concatenate_nonuniform_strided_views(axis):
    left_data = np.array([[2, -3, 5], [7, 11, -13]])
    right_data = np.array([[17, -19, 23], [-29, 31, 37]])
    left, right = qa.array(left_data)[::-1, ::-1], qa.array(right_data)[:, ::-1]
    actual = qa.concatenate((left, right), axis=axis)
    left_values, right_values = left_data[::-1, ::-1], right_data[:, ::-1]
    np.testing.assert_array_equal(
        actual.tolist(), np.concatenate((left_values, right_values), axis=axis)
    )


@pytest.mark.parametrize("dtype", [float, int])
@pytest.mark.parametrize("columns", [1, 2, 3, 4, 5])
@pytest.mark.parametrize("step", [1, -1, 2, -2])
def test_concatenate_short_rows_preserves_bits_and_strides(dtype, columns, step):
    bits = np.resize(
        np.array(
            [
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x8000000000000000,
                0x3FF0000000000000,
            ],
            dtype=np.uint64,
        ),
        (5, 10),
    )
    data = bits.view(np.float64 if dtype is float else np.int64)
    selected = data[::-1, ::step][:, :columns]
    left = _typed_buffer_view(selected, dtype=dtype)
    right = _typed_buffer_view(data[:, :2], dtype=dtype)
    actual = qa.concatenate((left, right), axis=1)
    expected = np.concatenate((selected, data[:, :2]), axis=1)
    assert actual.tobytes() == expected.tobytes()


@pytest.mark.parametrize("dtype", [float, int])
def test_concatenate_reversed_rows_preserves_raw_tail(dtype):
    patterns = np.array(
        [0x7FF8000000000000, 0x7FF8000000000000, 0, 1 << 63, 0x42],
        dtype=np.uint64,
    )
    data = np.resize(patterns, (86, 3)).view(np.float64 if dtype is float else np.int64)
    original = _typed_buffer_view(data, dtype=dtype)
    left, right = original[:43][::-1, ::-1], original[43:][::-1, ::-1]
    expected = np.concatenate((data[:43][::-1, ::-1], data[43:][::-1, ::-1]))

    assert qa.concatenate((left, right)).tobytes() == expected.tobytes()
    output = qa.empty(data.shape, dtype=dtype)
    assert qa.concatenate((left, right), out=output) is output
    assert output.tobytes() == expected.tobytes()


@pytest.mark.parametrize("length", [0, 1, 15, 16, 17, 31, 32, 33])
@pytest.mark.parametrize("reverse", [False, True])
def test_concatenate_normalizes_noncanonical_boolean_blocks(length, reverse):
    raw_left = np.resize(np.array([0, 2, 128, 255, 1], dtype=np.uint8), length).reshape(
        -1, 1
    )
    raw_right = np.resize(np.array([255, 0, 1, 128, 2], dtype=np.uint8), 17).reshape(
        -1, 1
    )
    left = _typed_buffer_view(raw_left.view(np.bool_), dtype=bool)
    right = _typed_buffer_view(raw_right.view(np.bool_), dtype=bool)
    if reverse:
        left, right = left[::-1, ::-1], right[::-1, ::-1]
        raw_left, raw_right = raw_left[::-1, ::-1], raw_right[::-1, ::-1]
    actual = qa.concatenate((left, right), axis=0)
    expected = np.concatenate((raw_left != 0, raw_right != 0), axis=0)
    assert actual.tobytes() == expected.tobytes()


@pytest.mark.parametrize("reused_output", [False, True])
def test_concatenate_normalizes_strided_boolean_columns(reused_output):
    raw_left = np.resize(np.array([0, 2, 128, 255, 1], dtype=np.uint8), (33, 8))
    raw_right = np.resize(np.array([255, 0, 1, 128, 2], dtype=np.uint8), (33, 6))
    left = _typed_buffer_view(raw_left.view(np.bool_), dtype=bool)[::-2, ::-2]
    right = _typed_buffer_view(raw_right.view(np.bool_), dtype=bool)[::2, 1::2]
    expected = np.concatenate(
        (raw_left[::-2, ::-2] != 0, raw_right[::2, 1::2] != 0), axis=1
    )
    if reused_output:
        backing = qa.ones((expected.shape[0] + 2, expected.shape[1]), dtype=bool)
        out = backing[1:-1]
        assert qa.concatenate((left, right), axis=1, out=out) is out
        assert (
            backing[0].tobytes() == backing[-1].tobytes() == b"\x01" * expected.shape[1]
        )
    else:
        out = qa.concatenate((left, right), axis=1)
    assert out.tobytes() == expected.tobytes()


def test_trace_nonuniform_diagonals_and_axes():
    matrix = np.array([[2, 3, 5, 7], [11, 13, 17, 19], [23, 29, 31, 37]])
    view = qa.array(matrix)[:, ::-1]
    assert qa.trace(view) == np.trace(matrix[:, ::-1])
    assert qa.trace(view, offset=1) == np.trace(matrix[:, ::-1], offset=1)

    batch = np.arange(24).reshape(2, 3, 4) + 1
    batch_view = qa.array(batch)[::-1, :, ::-1]
    np.testing.assert_array_equal(
        qa.trace(batch_view, offset=1, axis1=1, axis2=2).tolist(),
        np.trace(batch[::-1, :, ::-1], offset=1, axis1=1, axis2=2),
    )


@pytest.mark.parametrize("dtype", [float, int])
@pytest.mark.parametrize("axis", [None, 0, -1])
@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
def test_cumulative_nonuniform_strided_views(dtype, axis, name):
    data = np.array(
        [
            [1.25, -2.0, 5.5, 7.0],
            [-3.75, 11.25, 13.5, -17.0],
            [19.0, -23.0, 29.0, 31.0],
        ],
        dtype=dtype,
    )
    view = qa.array(data)[::-1, ::2]
    expected = getattr(np, name)(data[::-1, ::2], axis=axis)
    operation = getattr(qa, name)
    actual = operation(view, axis=axis)
    np.testing.assert_array_equal(np.asarray(actual), expected)
    assert np.dtype(actual.dtype) == expected.dtype

    destination = qa.empty(expected.shape, dtype=actual.dtype)
    assert operation(view, axis=axis, out=destination) is destination
    np.testing.assert_array_equal(np.asarray(destination), expected)


@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
def test_cumulative_output_can_overlap_unread_values(name):
    data = np.arange(1, 10, dtype=np.int64)
    source = qa.array(data)
    output = source[:-1]
    expected = getattr(np, name)(data[:0:-1])
    assert getattr(qa, name)(source[:0:-1], out=output) is output
    np.testing.assert_array_equal(np.asarray(output), expected)


@pytest.mark.parametrize("name", ["cumsum", "cumprod"])
@pytest.mark.parametrize("transposed", [False, True])
def test_cumulative_batched_columns(name, transposed):
    values = np.linspace(0.975, 1.025, 3 * 16 * 40).reshape(3, 16, 40)
    array = qa.array(values)
    if transposed:
        values = values.transpose(0, 2, 1)[:, ::-1]
        array = array.transpose(0, 2, 1)[:, ::-1]
    output = qa.empty(values.shape)
    assert getattr(qa, name)(array, axis=1, out=output) is output
    np.testing.assert_array_equal(np.asarray(output), getattr(np, name)(values, axis=1))


@pytest.mark.parametrize("step", [-2, -1, 1, 2])
@pytest.mark.parametrize("dtype", [bool, int])
def test_boolean_cumprod_zero_tail(step, dtype):
    raw = np.full(73, 19, dtype=np.uint8)
    raw[36] = 0
    source = qa.asarray(raw.view(np.bool_))[::step]
    output = qa.empty(source.shape, dtype=dtype)
    assert qa.cumprod(source, dtype=dtype, out=output) is output
    np.testing.assert_array_equal(
        np.asarray(output), np.cumprod(raw[::step] != 0, dtype=dtype)
    )


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
def test_numeric_predicates_classify_strided_special_values(name):
    data = np.array([
        [float("-inf"), -3.0, -0.0, 0.0],
        [2.5, float("inf"), float("nan"), -7.0],
    ])
    actual = getattr(qa, name)(qa.array(data)[:, ::-1])
    expected = getattr(np, name)(data[:, ::-1])
    assert actual.dtype is bool
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
@pytest.mark.parametrize("dtype", [np.int64, np.bool_, np.float64])
def test_numeric_predicates_on_rank_four_views_and_strided_outputs(name, dtype):
    raw = (np.arange(5 * 3 * 11).reshape(5, 3, 1, 11) % 9) - 4
    data = raw.astype(dtype)
    if dtype is np.float64:
        data[0, 0, 0, :4] = [-0.0, np.nan, np.inf, -np.inf]
    elif dtype is np.bool_:
        data = (raw.astype(np.uint8) * np.uint8(7)).view(np.bool_)
    reference = data.T[::-2, :, :, ::-1]
    source = qa.asarray(data).T[::-2, :, :, ::-1]
    target_shape = (*source.shape[:-1], 2 * source.shape[-1])
    storage = qa.ones(target_shape, dtype=bool)
    out = storage[..., ::2]
    operation = getattr(qa, name)
    expected = getattr(np, name)(reference)
    np.testing.assert_array_equal(operation(source), expected)
    assert operation(source, out=out) is out
    np.testing.assert_array_equal(out, expected)
    assert qa.all(storage[..., 1::2])


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
@pytest.mark.parametrize("width", [255, 256, 257])
@pytest.mark.parametrize("reverse", [False, True])
def test_numeric_predicates_large_strided_outputs(name, width, reverse):
    values = np.linspace(-2.0, 3.0, 128 * width).reshape(128, width)
    values[0, :5] = [-0.0, 0.0, np.nan, np.inf, -np.inf]
    backing = np.zeros((128, 2 * width), dtype=float)
    backing[:, ::2] = values
    source = qa.array(backing)[:, ::2]
    if reverse:
        source = source[::-1, ::-1]
        values = values[::-1, ::-1].copy()
    expected = getattr(np, name)(values)
    target = np.ones((128, 2 * width), dtype=bool)
    # Every output lane begins with the opposite of the expected result.
    target[:, ::2] = ~expected
    storage = qa.array(target)
    output = storage[:, ::2]
    assert getattr(qa, name)(source, out=output) is output
    np.testing.assert_array_equal(output, expected)
    np.testing.assert_array_equal(storage[:, 1::2], True)


@pytest.mark.parametrize(
    "name", ["negative", "absolute", "square", "sqrt", "floor", "ceil", "trunc", "rint"]
)
@pytest.mark.parametrize("layout", ["fortran", "reversed", "stepped"])
def test_unary_matching_and_strided_destination_special_values(name, layout):
    data = np.resize(
        [-0.0, 0.0, -2.75, 0.125, 3.5, np.inf, -np.inf, np.nan], (4, 16, 17)
    )
    data.view(np.uint64)[-1, -1, -1] = 0x7FF8000000000000
    if layout == "fortran":
        source = qa.array(data.T.copy()).T
        storage = qa.full(data.T.shape, -999.0)
        out = storage.T
    elif layout == "reversed":
        source = qa.array(data[::-1, ::-1, ::-1].copy())[::-1, ::-1, ::-1]
        storage = qa.full(data.shape, -999.0)
        out = storage[::-1, ::-1, ::-1]
    else:
        backing = np.zeros((4, 16, 34))
        backing[..., ::2] = data
        source = qa.array(backing)[..., ::2]
        storage = qa.full(backing.shape, -999.0)
        out = storage[..., ::2]
    operation = getattr(qa, name)
    with warnings.catch_warnings(record=True) as expected_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        expected = operation(source)
    with warnings.catch_warnings(record=True) as actual_warnings:
        warnings.simplefilter("always", RuntimeWarning)
        assert operation(source, out=out) is out
    np.testing.assert_array_equal(out, expected)
    valid = ~np.isnan(np.asarray(expected))
    np.testing.assert_array_equal(
        np.signbit(np.asarray(out)[valid]), np.signbit(np.asarray(expected)[valid])
    )
    assert (
        {str(w.message) for w in actual_warnings}
        == {str(w.message) for w in expected_warnings}
    )
    if layout == "stepped":
        np.testing.assert_array_equal(storage[..., 1::2], -999.0)


def test_membership_compares_noncanonical_booleans_and_large_integers_on_views():
    raw = np.array([0, 19, 37, 0, 255, 17], dtype=np.uint8).reshape(2, 3, 1)
    source = qa.asarray(raw.view(np.bool_)).T[:, ::-1, :]
    assert True in source
    assert False in source
    assert 2 not in source
    base = 2**53
    integers = qa.asarray(
        np.array([base, base + 2, base + 4, base + 6]).reshape(2, 2)
    ).T
    assert base + 4 in integers
    assert base + 5 not in integers


def test_predicates_tile_transposed_views_with_reversed_rows_and_partial_tiles():
    raw = np.arange(31 * 37, dtype=np.int64).reshape(31, 37) - 600
    floats = raw.astype(np.float64)
    floats[::7, 3] = np.nan
    floats[:, 19] = -np.inf
    for value, name in ((raw, "signbit"), (floats, "isfinite"), (floats, "isposinf")):
        for direction in (1, -1):
            source = qa.asarray(value).T[::direction, ::direction]
            reference = value.T[::direction, ::direction]
            np.testing.assert_array_equal(
                getattr(qa, name)(source), getattr(np, name)(reference)
            )


def test_large_predicates_preserve_reversed_chunks_and_tail():
    bits = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                1,
                0xFFF0000000000000,
                0x7FF0000000000000,
                0x7FF8000000000000,
                0xFFF8000000000000,
                0xBFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        32769,
    )
    reference = bits.view(np.float64)[::-1]
    source = qa.asarray(bits.view(np.float64))[::-1]
    for name in ("isnan", "isinf", "isfinite", "signbit"):
        operation = getattr(qa, name)
        expected = getattr(np, name)(reference)
        destination = qa.empty(source.shape, dtype=bool)
        for _ in range(12):
            result = operation(source, out=destination)
        assert result is destination
        np.testing.assert_array_equal(result, expected)


def test_packed_float_classification_preserves_exception_flags():
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception masks are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    bits = np.resize(
        np.array(
            [
                0,
                1,
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x7FF0000000000000,
                0xFFF0000000000000,
                0x8000000000000000,
            ],
            dtype=np.uint64,
        ),
        1025,
    )
    source = qa.asarray(bits.view(np.float64))
    magnitude = bits & np.uint64(0x7FFFFFFFFFFFFFFF)
    infinity = np.uint64(0x7FF0000000000000)
    try:
        for operation, expected in (
            (qa.isnan, magnitude > infinity),
            (qa.isinf, magnitude == infinity),
        ):
            for step in (1, -1):
                view = source[::step]
                for sticky in (0, 7):
                    assert fenv.feclearexcept(31) == 0
                    if sticky:
                        assert fenv.feraiseexcept(sticky) == 0
                    initial_flags = fenv.fetestexcept(31)
                    actual = operation(view)
                    assert fenv.fetestexcept(31) == initial_flags
                    np.testing.assert_array_equal(actual, expected[::step])
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("step", [2, -2])
def test_predicates_on_collapsed_stepped_spans(step):
    raw = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                1,
                0xFFF0000000000000,
                0x7FF0000000000000,
                0x7FF8000000000000,
                0xFFF8000000000000,
                0xBFF0000000000000,
            ],
            dtype=np.uint64,
        ),
        (4, 3, 9, 34),
    )
    values = raw.view(np.float64)
    selection = (
        slice(None, None, -1),
        slice(None),
        slice(None),
        slice(None, None, step),
    )
    source, reference = qa.asarray(values)[selection], values[selection]
    for name in ("isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf"):
        np.testing.assert_array_equal(
            getattr(qa, name)(source), getattr(np, name)(reference)
        )
    assert (-1.0 in source) == (-1.0 in reference)
    assert (2.0 in source) == (2.0 in reference)


@pytest.mark.parametrize(
    "name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"]
)
@pytest.mark.parametrize("dtype", [np.float64, np.int64, np.bool_])
def test_numeric_predicate_order_k_preserves_column_major_layout(name, dtype):
    raw = (np.arange(3 * 5 * 7).reshape(3, 5, 7) - 50).astype(dtype)
    if dtype is np.float64:
        raw[1, 0, :4] = [np.nan, np.inf, -np.inf, -0.0]
    # Slice the owning array first so the column-major view has a nonzero offset.
    source = qa.asarray(raw)[1:].T
    operation, reference = getattr(qa, name), getattr(np, name)
    expected = reference(raw[1:].T)
    for ordering, flag in (("C", "c_contiguous"), ("K", "f_contiguous")):
        result = operation(source, order=ordering)
        assert getattr(np.asarray(result).flags, flag)
        np.testing.assert_array_equal(result, expected)
    assert np.asarray(operation(source)).flags.c_contiguous
    assert not np.shares_memory(
        np.asarray(source), np.asarray(operation(source, order="K"))
    )

    row_major = qa.empty(source.shape, dtype=bool)
    column_major = qa.empty(source.shape[::-1], dtype=bool).T
    for out in (row_major, column_major):
        strides = out.strides
        assert operation(source, out=(out,), order="K") is out
        assert out.strides == strides
        np.testing.assert_array_equal(out, expected)
    assert np.asarray(operation(source, out=(None,), order="K")).flags.f_contiguous


def test_numeric_predicate_order_k_uses_row_major_for_general_strides():
    data = np.arange(60, dtype=np.float64).reshape(5, 12)
    for source in (data, data.T[::2, ::-1], data[:0].T):
        actual = qa.isfinite(qa.asarray(source), order="K")
        assert np.asarray(actual).flags.c_contiguous
        np.testing.assert_array_equal(actual, np.isfinite(source))
    assert qa.isfinite(1.0, order="K") is True
    with pytest.raises(ValueError, match="order"):
        qa.isfinite(data, order="F")
    with pytest.raises(TypeError, match="order"):
        qa.isfinite(data, order=None)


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
        "logical_and",
        "logical_or",
        "logical_xor",
        "bitwise_and",
        "bitwise_or",
        "bitwise_xor",
    ],
)
@pytest.mark.parametrize("dtype", [np.int64, np.bool_, np.float64])
def test_column_major_binary_output_order(name, dtype):
    if (
        dtype is np.float64
        and name.startswith("bitwise_")
        or dtype is np.bool_
        and name == "subtract"
    ):
        pytest.skip("operation does not support this dtype")
    left_data = np.arange(-70, 38).reshape(3, 4, 9).astype(dtype)[1:].T
    right_data = ((np.arange(72) % 5) + 1).reshape(2, 4, 9).astype(dtype).T
    left, right = qa.asarray(left_data), qa.asarray(right_data)
    operation, reference = getattr(qa, name), getattr(np, name)
    expected = reference(left_data, right_data)
    for arguments in ((left, right), (left_data, right_data), (left, right_data)):
        actual = operation(*arguments, order="K")
        assert np.asarray(actual).flags.f_contiguous
        np.testing.assert_array_equal(actual, expected)
    default = operation(left, right)
    assert np.asarray(default).flags.c_contiguous
    np.testing.assert_array_equal(default, expected)
    out = qa.empty(left.shape, dtype=default.dtype)
    assert operation(left, right, out=(out,), order="K") is out
    np.testing.assert_array_equal(out, expected)
    out = qa.empty(left.shape[::-1], dtype=default.dtype).T
    for order in ("C", "K"):
        assert operation(left, right, out=(out,), order=order) is out
        assert np.asarray(out).flags.f_contiguous
        np.testing.assert_array_equal(out, expected)
    result = operation(left, right, out=(None,), order="K")
    assert np.asarray(result).flags.f_contiguous
    np.testing.assert_array_equal(result, expected)


@pytest.mark.parametrize("shape", [(8, 16), (13, 17), (17, 17)])
@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("name", ["add", "subtract", "multiply", "divide"])
def test_column_major_matrix_arithmetic_preserves_shape_and_tail(shape, dtype, name):
    rows, columns = shape
    lhs = np.arange(rows * columns + 1, dtype=dtype)[1:].reshape(columns, rows).T
    rhs = np.flip(lhs, axis=0).copy(order="F")
    a, b = qa.asarray(lhs), qa.asarray(rhs)
    operation = getattr(qa, name)
    expected = getattr(np, name)(lhs, rhs)
    result = operation(a, b, order="K")
    assert np.asarray(result).flags.f_contiguous
    np.testing.assert_array_equal(result, expected)
    out = qa.empty((columns, rows), dtype=float if name == "divide" else dtype).T
    assert operation(a, b, out=out, order="K") is out
    np.testing.assert_array_equal(out, expected)


@pytest.mark.parametrize("shape", [(16, 8), (1, 32)])
@pytest.mark.parametrize("operation", [qa.add, qa.multiply])
def test_arm64_packed_matrix_arithmetic_returns_an_operand_nan(shape, operation):
    import platform
    from nvarray._core import _common_kernels

    if sys.platform != "linux" or platform.machine() != "aarch64" or _common_kernels:
        pytest.skip("requires native Linux ARM64 kernels")
    size = math.prod(shape)
    left = np.ones(size, dtype=np.float64)
    right = left.copy()
    left.view(np.uint64)[0] = 0x7FF8000000000000
    right.view(np.uint64)[0] = 0x7FF8000000000000
    result = operation(
        qa.asarray(left.reshape(shape[::-1]).T),
        qa.asarray(right.reshape(shape[::-1]).T),
        order="K",
    )
    # Where both operands are NaN, either one's bits may come back.
    assert np.asarray(result).view(np.uint64)[0, 0] in (
        left.view(np.uint64)[0],
        right.view(np.uint64)[0],
    )


@pytest.mark.parametrize(
    "name,dtype",
    [
        ("add", np.float64),
        ("divide", np.float64),
        ("bitwise_xor", np.int64),
        ("less", np.bool_),
        ("logical_xor", np.bool_),
    ],
)
def test_column_major_binary_output_handles_shifted_overlap(name, dtype):
    data = (np.arange(120).reshape(15, 8) % 7 + 1).astype(dtype)
    if dtype == np.bool_:
        data[1::3, ::2] = False
    other = np.roll(data[:-1], 1, axis=0)
    expected = getattr(np, name)(data[:-1].T, other.T)
    storage = qa.array(data)
    out = storage[1:].T

    assert getattr(qa, name)(storage[:-1].T, qa.array(other).T, out=out) is out
    np.testing.assert_array_equal(out, expected)
    np.testing.assert_array_equal(storage[0], data[0])


@pytest.mark.parametrize(
    "operation", ["less", "equal", "logical_and", "logical_or", "logical_xor"]
)
@pytest.mark.parametrize("overlap_right", [False, True])
def test_column_major_boolean_output_overlaps_borrowed_float_buffer(
    operation, overlap_right
):
    backing = np.resize(np.array([1.0, 0.0, -1.0, 2.0]), 128)
    data = backing.reshape(8, 16).T
    other = data.copy(order="F")
    other[::3] = 0.0
    left, right = (other, data) if overlap_right else (data, other)
    expected = getattr(np, operation)(left, right)
    overlapping = backing.view(np.bool_)[64:192].reshape(8, 16).T
    output = qa.asarray(overlapping, copy=False)
    actual = getattr(qa, operation)(
        qa.asarray(left, copy=False),
        qa.asarray(right, copy=False),
        out=output,
        order="K",
    )
    assert actual is output
    np.testing.assert_array_equal(output, expected)


@pytest.mark.parametrize(
    "name", ["absolute", "negative", "square", "sqrt", "floor", "invert", "logical_not"]
)
def test_column_major_unary_output_order(name):
    dtype = np.int64 if name == "invert" else np.float64
    data = (np.arange(5 * 11).reshape(5, 11) % 16).astype(dtype).T
    source = qa.asarray(data)
    operation = getattr(qa, name)
    expected = getattr(np, name)(data)
    for value in (source, data):
        result = operation(value, order="K")
        assert np.asarray(result).flags.f_contiguous
        np.testing.assert_array_equal(result, expected)
        assert not np.shares_memory(np.asarray(result), data)
    assert np.asarray(operation(source)).flags.c_contiguous
    destination = qa.empty(data.shape[::-1], dtype=operation(source).dtype).T
    assert operation(source, out=destination, order="K") is destination
    np.testing.assert_array_equal(destination, expected)


@pytest.mark.parametrize("order", ["C", "K"])
@pytest.mark.parametrize("overlap", [False, True])
def test_square_reuses_offset_fortran_output(order, overlap):
    values = np.linspace(-3.0, 2.0, 35).reshape(7, 5)
    storage = qa.array(values)
    source = storage[:-1].T
    expected = np.square(values[:-1].T)
    target_storage = storage if overlap else qa.full(values.shape, -1.0)
    destination = target_storage[1:].T

    assert qa.square(source, out=(destination,), order=order) is destination
    result = np.asarray(destination)
    assert result.flags.f_contiguous
    np.testing.assert_array_equal(result.view(np.uint64), expected.view(np.uint64))
    np.testing.assert_array_equal(target_storage[0], values[0] if overlap else -1.0)


def test_square_warns_on_column_major_output_overflow():
    data = np.arange(64.0).reshape(8, 8).T.copy(order="F")
    data[-1, -1] = np.finfo(np.float64).max
    output = qa.empty(data.shape[::-1]).T
    with np.errstate(over="ignore"):
        expected = np.square(data)

    with pytest.warns(RuntimeWarning, match="overflow encountered in square"):
        assert qa.square(qa.asarray(data), out=output) is output
    np.testing.assert_array_equal(output, expected)


def test_large_column_major_output_keeps_results_with_aliases_and_exceptions():
    rows, columns = 129, 255
    left = (np.arange(rows * columns, dtype=np.float64) % 37).reshape(columns, rows).T
    right = (left % 11 + 1).copy(order="F")
    a, b = qa.asarray(left), qa.asarray(right)
    output = qa.empty((columns, rows)).T
    for _ in range(20):
        assert qa.divide(a, b, out=output, order="K") is output
    np.testing.assert_array_equal(output, left / right)

    result = qa.divide(a, b, order="K")
    assert np.asarray(result).flags.f_contiguous
    np.testing.assert_array_equal(result, left / right)

    comparison = qa.empty((columns, rows), dtype=bool).T
    assert qa.less(a, b, out=comparison, order="K") is comparison
    np.testing.assert_array_equal(comparison, left < right)

    storage = qa.array(np.vstack((left.T, left.T[:1])))
    source, target = storage[:-1].T, storage[1:].T
    assert qa.divide(source, b, out=target, order="K") is target
    np.testing.assert_array_equal(target, left / right)

    right[-1, -1] = 0.0
    b = qa.asarray(right)
    with np.errstate(divide="ignore"):
        expected = left / right
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        assert qa.divide(a, b, out=output, order="K") is output
    np.testing.assert_array_equal(output, expected)


def test_elementwise_order_k_handles_scalars_broadcasting_and_errors():
    data = np.arange(50, dtype=np.float64).reshape(5, 10).T
    a = qa.asarray(data)
    for left, right, expected in ((a, 2, data - 2), (2, a, 2 - data)):
        result = qa.subtract(left, right, order="K", casting="no")
        assert np.asarray(result).flags.f_contiguous
        np.testing.assert_array_equal(result, expected)
    assert qa.add(2, 3, order="K") == 5
    broadcast = qa.add(a, qa.ones(5), order="K")
    assert np.asarray(broadcast).flags.c_contiguous
    np.testing.assert_array_equal(broadcast, data + 1)
    assert np.asarray(qa.sqrt(a[::2, ::-1], order="K")).flags.c_contiguous
    with pytest.raises(ValueError, match="order"):
        qa.logical_or(a, a, order="F")
    with pytest.raises(TypeError, match="order"):
        qa.divide(a, a, order=None)
    with pytest.raises(TypeError, match="casting"):
        qa.add(a, qa.asarray(data.astype(np.int64)), order="K", casting="no")


@pytest.mark.parametrize("mode", ["raise", "wrap", "clip"])
@pytest.mark.parametrize("dtype", [np.int64, np.bool_])
def test_take_reads_strided_multidimensional_indices_by_storage_dtype(mode, dtype):
    bits = np.resize(
        np.array([0x8000000000000000, 0x7FF8000000000000, 1], dtype=np.uint64), 42
    )
    raw = np.resize(np.array([0, -1, 4, 16, -11, 19], dtype=np.int64), (2, 3, 11))
    if dtype is np.bool_:
        raw = (raw.astype(np.uint8) * np.uint8(23)).view(np.bool_)
    source = qa.asarray(bits.view(np.float64))[::-2]
    index = qa.asarray(raw).T[::-2, :, ::-1]
    ref_indices = raw.T[::-2, :, ::-1].astype(np.int64)
    if dtype is np.bool_:
        ref_indices = (raw.T[::-2, :, ::-1].view(np.uint8) != 0).astype(np.int64)
    expected = np.take(bits[::-2], ref_indices, mode=mode)
    dest = qa.empty(expected.shape, dtype=float)
    assert qa.take(source, index, mode=mode, out=dest) is dest
    np.testing.assert_array_equal(np.asarray(dest).view(np.uint64), expected)


def test_take_from_boolean_buffer_makes_true_bytes_one():
    raw = np.array([0, 3, 255, 1, 19], dtype=np.uint8)
    source = qa.asarray(raw.view(np.bool_))
    index = qa.asarray(np.array([2, 0, 4, 0], dtype=np.int64))[::2]
    np.testing.assert_array_equal(
        np.asarray(qa.take(source, index)).view(np.uint8), [1, 1]
    )


@pytest.mark.parametrize("order", ["C", "F"])
def test_unravel_strided_indices_keep_layout_and_validate_bounds(order):
    shape = (3, 7, 11)
    data = np.arange(168, dtype=np.int64).reshape(4, 6, 7)
    index = qa.asarray(data)[::-2, :, ::2].T
    expected = np.unravel_index(data[::-2, :, ::2].T, shape, order=order)
    actual = qa.unravel_index(index, shape, order=order)
    for selected, reference in zip(actual, expected, strict=True):
        np.testing.assert_array_equal(selected, reference)
        assert np.asarray(selected).flags.c_contiguous
    with pytest.raises(ValueError, match="index out of bounds"):
        qa.unravel_index(index, (2, 2), order=order)


def test_take_columns_modes_keep_output_unchanged_when_validation_fails():
    data = np.arange(32 * 17, dtype=np.int64).reshape(32, 17).T[::-1, :]
    source = qa.asarray(data)
    positions = np.resize(np.array([0, -33, 33, 1, -1, 5], dtype=np.int64), 75)[::-2]
    index = qa.asarray(positions)
    destination = qa.full((source.shape[0], index.size), -1, dtype=int)
    with pytest.raises(IndexError, match="index out of bounds"):
        qa.take(source, index, axis=1, out=destination)
    assert qa.all(destination == -1)
    for mode in ("clip", "wrap"):
        np.testing.assert_array_equal(
            qa.take(source, index, axis=1, mode=mode),
            np.take(data, positions, axis=1, mode=mode),
        )


@pytest.mark.parametrize("dtype", [float, int])
def test_square_matches_numpy_for_nonuniform_strided_values(dtype):
    data = np.array([[-3, 2, 4], [5, -7, 11]], dtype=dtype)
    actual = qa.square(qa.array(data)[:, ::-1])
    expected = np.square(data[:, ::-1])
    assert np.dtype(actual.dtype) == expected.dtype
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("shape", [(3,), (2, 0), (2, 3, 4), (2, 1, 3, 4)])
def test_default_flip_shares_storage_and_reverses_every_stride(shape):
    data = np.arange(math.prod(shape)).reshape(shape)[::-1]
    source = qa.array(data)[::-1]
    result = qa.flip(source)
    assert result.shape == shape
    assert result.strides == tuple(-stride for stride in source.strides)
    np.testing.assert_array_equal(result, np.flip(np.asarray(source)))
    if source.size:
        result[(0,) * source.ndim] = -41
        assert source[(-1,) * source.ndim] == -41


def test_axis_transform_helpers_match_numpy_and_share_views():
    data = np.arange(24).reshape(2, 3, 4) * 2 - 11
    source = qa.array(data)
    view = source[:, ::-1, ::2]
    values = data[:, ::-1, ::2]

    np.testing.assert_array_equal(
        qa.flip(view, axis=(0, 2)).tolist(), np.flip(values, axis=(0, 2))
    )
    np.testing.assert_array_equal(qa.fliplr(view).tolist(), np.fliplr(values))
    moved = qa.moveaxis(view, 0, -1)
    np.testing.assert_array_equal(moved.tolist(), np.moveaxis(values, 0, -1))
    moved[0, 0, 1] = -101
    assert view[1, 0, 0] == -101
    flipped = qa.flip(view, axis=(0, 2))
    flipped[0, 0, 0] = -102
    assert view[1, 0, 1] == -102
    fliplr = qa.fliplr(view)
    fliplr[0, 0, 0] = -104
    assert view[0, 2, 0] == -104

    matrix_data = np.array([[3, -4, 5], [6, 7, -8]])
    matrix = qa.array(matrix_data)[:, ::-1]
    matrix_values = matrix_data[:, ::-1]
    expanded = qa.expand_dims(matrix, axis=(0, 2))
    np.testing.assert_array_equal(
        expanded.tolist(), np.expand_dims(matrix_values, axis=(0, 2))
    )
    leading_squeezed = qa.squeeze(qa.expand_dims(matrix, axis=0))
    np.testing.assert_array_equal(leading_squeezed.tolist(), matrix_values)
    leading_squeezed[0, 0] = -105
    assert matrix[0, 0] == -105
    matrix_values[0, 0] = -105
    squeezed = qa.squeeze(expanded, axis=(0, 2))
    np.testing.assert_array_equal(squeezed.tolist(), matrix_values)
    squeezed[1, 0] = -103
    assert matrix[1, 0] == -103


@pytest.mark.parametrize("shape", [(129,), (3, 43), (2, 4, 8, 16)])
def test_default_float_variance_preserves_sum_order(shape):
    values = np.resize(
        np.array([1e20, 1.0, -1e20, -1e-20, 0.0, 2.0, -0.0]), math.prod(shape)
    ).reshape(shape)
    source = qa.array(values)
    expected = qa.var(source, keepdims=True)
    assert np.float64(qa.var(source)).tobytes() == expected.tobytes()


@pytest.mark.parametrize("name", ["std", "var"])
def test_std_and_var_match_numpy_for_nonuniform_strided_views(name):
    data = np.array([
        [1.25, -2.0, 5.5, 7.0],
        [-3.75, 11.25, 13.5, -17.0],
        [19.0, -23.0, 29.0, 31.0],
    ])
    view = qa.array(data)[::-1, ::2]
    values = data[::-1, ::2]
    operation, reference = getattr(qa, name), getattr(np, name)
    for axis, keepdims in ((None, False), (0, True), (-1, False)):
        actual = operation(view, axis=axis, ddof=1, keepdims=keepdims)
        expected = reference(values, axis=axis, ddof=1, keepdims=keepdims)
        actual = actual.tolist() if isinstance(actual, qa.nvarray) else actual
        np.testing.assert_allclose(actual, expected, rtol=1e-13, atol=1e-13)


def test_count_nonzero_and_any_match_numpy_on_strided_axes():
    data = np.array([[-4, 0, 7, 0], [0, 0, 0, 0], [6, 0, -12, 0]])
    view = qa.array(data)[:, ::-1]
    values = data[:, ::-1]
    for axis, keepdims in ((None, False), (0, True), (1, False)):
        count = qa.count_nonzero(view, axis=axis, keepdims=keepdims)
        expected_count = np.count_nonzero(values, axis=axis, keepdims=keepdims)
        count = count.tolist() if isinstance(count, qa.nvarray) else count
        np.testing.assert_array_equal(count, expected_count)

        actual_any = qa.any(view, axis=axis, keepdims=keepdims)
        expected_any = np.any(values, axis=axis, keepdims=keepdims)
        actual_any = (
            actual_any.tolist() if isinstance(actual_any, qa.nvarray) else actual_any
        )
        np.testing.assert_array_equal(actual_any, expected_any)


@pytest.mark.parametrize("size", [256, 257, 1025])
@pytest.mark.parametrize("step", [2, -2])
def test_stride_two_boolean_counts_normalize_nonzero_bytes(size, step):
    data = np.resize(np.array([0, 91, 0, 32, 255, 0, 16], dtype=np.uint8), 2 * size - 1)
    source = qa.asarray(data.view(np.bool_))[::step]
    expected = np.count_nonzero(data[::step])
    assert qa.count_nonzero(source) == expected
    assert qa.squared_length(source) == expected


@pytest.mark.parametrize("dtype", [np.float64, np.int64, np.bool_])
@pytest.mark.parametrize("shape", [(5, 7), (4, 5, 9), (3, 1, 4, 9), (4, 0, 9)])
def test_truth_queries_preserve_coordinates_and_axis_counts(dtype, shape):
    raw = (np.arange(np.prod(shape)) % 7).reshape(shape)
    if dtype is np.bool_:
        data = (raw * 31).astype(np.uint8).view(np.bool_)
    else:
        data = raw.astype(dtype)
    source = qa.asarray(data).transpose()[::-2, ...]
    expected = data.transpose()[::-2, ...]
    np.testing.assert_array_equal(qa.argwhere(source), np.argwhere(expected))
    np.testing.assert_array_equal(qa.flatnonzero(source), np.flatnonzero(expected))
    for selected, reference in zip(
        qa.nonzero(source), np.nonzero(expected), strict=True
    ):
        np.testing.assert_array_equal(selected, reference)
    for axis in (None, *range(source.ndim)):
        np.testing.assert_array_equal(
            qa.count_nonzero(source, axis=axis, keepdims=True),
            np.count_nonzero(expected, axis=axis, keepdims=True),
        )
        np.testing.assert_array_equal(
            qa.any(source, axis=axis), np.any(expected, axis=axis)
        )


def test_integer_truth_queries_do_not_round_values_through_float():
    import gc

    fenv, flag_type, exceptions, _, divide_by_zero = _linux_binary64_fenv()
    saved = flag_type()
    source = qa.asarray(np.array([[0, 2**63 - 1], [0, 0]], dtype=np.int64))
    assert fenv.fegetexceptflag(ctypes.byref(saved), exceptions) == 0
    was_enabled = gc.isenabled()
    gc.disable()
    try:
        for operation in (qa.any, qa.argwhere):
            assert fenv.feclearexcept(exceptions) == 0
            assert fenv.feraiseexcept(divide_by_zero) == 0
            result = operation(source)
            assert fenv.fetestexcept(exceptions) == divide_by_zero
            expected = True if operation is qa.any else [[0, 1]]
            np.testing.assert_array_equal(result, expected)
    finally:
        if was_enabled:
            gc.enable()
        assert fenv.fesetexceptflag(ctypes.byref(saved), exceptions) == 0


@pytest.mark.parametrize("dtype", [np.float64, np.int64])
def test_count_nonzero_packed_columns_across_tiles_and_batches(dtype):
    data = (np.arange(2 * 13 * 67).reshape(2, 13, 67) % 7).astype(dtype)
    np.testing.assert_array_equal(
        qa.count_nonzero(qa.asarray(data), axis=1),
        np.count_nonzero(data, axis=1),
    )


@pytest.mark.parametrize("name", ["argmin", "argmax"])
def test_arg_extrema_return_numpy_indices_for_nonuniform_views(name):
    data = np.array([[-4, 7, 2, 9], [3, -8, 11, -2], [6, 5, -12, 1]])
    view = qa.array(data)[::-1, ::-1]
    values = data[::-1, ::-1]
    operation, reference = getattr(qa, name), getattr(np, name)
    for axis, keepdims in ((None, False), (0, True), (1, False)):
        actual = operation(view, axis=axis, keepdims=keepdims)
        expected = reference(values, axis=axis, keepdims=keepdims)
        actual = actual.tolist() if isinstance(actual, qa.nvarray) else actual
        np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("name", ["argmin", "argmax"])
def test_arg_extrema_keep_first_boolean_tie_on_noncanonical_views(name):
    raw = np.resize(np.array([0, 231, 75, 0, 9, 1], dtype=np.uint8), (3, 4, 5, 7))
    source = qa.asarray(raw.view(np.bool_)).transpose()[::-2, ...]
    expected = (raw != 0).transpose()[::-2, ...]
    operation, reference = getattr(qa, name), getattr(np, name)
    for axis in (None, *range(raw.ndim)):
        np.testing.assert_array_equal(
            operation(source, axis=axis, keepdims=True),
            reference(expected, axis=axis, keepdims=True),
        )


@pytest.mark.parametrize("side", ["left", "right"])
@pytest.mark.parametrize("length", [24, 63, 64, 65])
def test_searchsorted_strided_int64_keeps_values_above_float_precision(side, length):
    values = (2**53) + np.arange(2 * length, dtype=np.int64)
    offsets = np.resize(
        [2 * length + 1, 0, 1, 0, -1, length, 2 * length - 2], (2, 3, 17)
    )
    queries = (2**53) + offsets
    input_view = qa.asarray(values)[::2]
    query_view = qa.asarray(queries)[::-1, :, ::-1]
    expected = np.searchsorted(values[::2], queries[::-1, :, ::-1], side=side)
    np.testing.assert_array_equal(
        qa.searchsorted(input_view, query_view, side=side), expected
    )


@pytest.mark.parametrize("side", ["left", "right"])
@pytest.mark.parametrize("gap", [3, 2**58])
@pytest.mark.parametrize("uniform", [False, True])
def test_searchsorted_integer_grid_checks_interior_and_signed_bounds(
    side, gap, uniform
):
    first = -(2**63) + 1
    values = np.array([first + i * gap for i in range(64)], dtype=np.int64)
    if not uniform:
        values[19] += 1
    queries = np.resize(
        np.r_[values[::5], values[::5] - 1, values[::5] + 1, 2**63 - 1], (8, 8)
    )[::-1, ::-1]
    actual = qa.searchsorted(
        qa.asarray(values[::-1])[::-1], qa.asarray(queries), side=side
    )
    np.testing.assert_array_equal(actual, np.searchsorted(values, queries, side=side))


def test_argmin_finds_first_zero_in_both_directions_in_boolean_rows():
    raw = np.full((3, 139), 241, dtype=np.uint8)
    raw[0, [19, 100]] = 0
    raw[1, [63, 64]] = 0
    source = qa.asarray(raw.view(np.bool_))
    for step in (1, -1):
        np.testing.assert_array_equal(
            qa.argmin(source[:, ::step], axis=1),
            np.argmin(raw[:, ::step] != 0, axis=1),
        )


@pytest.mark.parametrize("side", ["left", "right"])
def test_searchsorted_float_blocks_keep_nan_and_infinity_order(side):
    values = np.repeat(np.arange(131, dtype=np.float64), 2)
    queries = np.tile(np.linspace(-1.0, 132.0, 33), (4, 1))
    queries[1, [2, 23, 27]] = [-np.inf, np.inf, np.nan]
    result = qa.searchsorted(
        qa.asarray(values)[::2], qa.asarray(queries)[:, ::-1], side=side
    )
    np.testing.assert_array_equal(
        result, np.searchsorted(values[::2], queries[:, ::-1], side=side)
    )


def test_inner_outer_and_vecdot_nonuniform_views():
    left_data = np.array([[2.0, -3.0, 5.0], [7.0, 11.0, -13.0]])
    right_data = np.array([[17.0, -19.0, 23.0], [-29.0, 31.0, 37.0]])
    left = qa.array(left_data)[:, ::-1]
    right = qa.array(right_data)[::-1, ::-1]
    a, b = left_data[:, ::-1], right_data[::-1, ::-1]

    np.testing.assert_array_equal(qa.inner(left, right).tolist(), np.inner(a, b))
    np.testing.assert_array_equal(qa.outer(left, right).tolist(), np.outer(a, b))
    np.testing.assert_array_equal(
        qa.outer(left[0], right[1]).tolist(), np.outer(a[0], b[1])
    )
    np.testing.assert_array_equal(qa.vecdot(left, right).tolist(), np.vecdot(a, b))
    np.testing.assert_array_equal(
        qa.vecdot(left, right, axis=0).tolist(), np.vecdot(a, b, axis=0)
    )
    assert qa.inner(left[0], right[1]) == np.inner(a[0], b[1])
    assert qa.vecdot(left[0], right[1]) == np.vecdot(a[0], b[1])
    with pytest.raises(ValueError):
        qa.inner(left, qa.array([1.0, 2.0]))
    with pytest.raises(ValueError):
        qa.vecdot(left, qa.array([1.0, 2.0]))


@pytest.mark.parametrize("axes", [[(-1,), (0,), ()], [1, 0]])
def test_vecdot_axes(axes):
    left = np.arange(6).reshape(2, 3)[:, ::-1]
    right = np.arange(12).reshape(3, 4)[:, ::2]
    result = qa.vecdot(qa.array(left), qa.array(right), axes=axes)
    np.testing.assert_array_equal(result.tolist(), np.vecdot(left, right, axes=axes))


def test_vecdot_rejects_invalid_axes():
    a = qa.array([[1, 2], [3, 4]])
    with pytest.raises(TypeError, match="cannot specify both"):
        qa.vecdot(a, a, axis=-1, axes=[(-1,), (0,)])
    with pytest.raises(ValueError, match="output has no core axes"):
        qa.vecdot(a, a, axes=[(-1,), (0,), (0,)])


@pytest.mark.parametrize(
    ("left_shape", "right_shape", "options"),
    [
        ((3,), (3,), {}),
        ((3,), (2, 3), {}),
        ((2, 3), (2, 3), {"axis": 0}),
        ((2, 3), (3, 2), {"axes": [(-1,), (0,)]}),
        ((2, 3), (3, 2), {"axes": [(-1,), (0,), (0,)]}),
    ],
)
def test_vecdot_keepdims(left_shape, right_shape, options):
    left = np.arange(np.prod(left_shape)).reshape(left_shape)
    right = np.arange(np.prod(right_shape)).reshape(right_shape)
    expected = np.vecdot(left, right, keepdims=True, **options)
    actual = qa.vecdot(qa.array(left), qa.array(right), keepdims=True, **options)
    assert actual.shape == expected.shape
    np.testing.assert_array_equal(actual.tolist(), expected)


def test_vstack_and_column_stack_nonuniform_views():
    left_data = np.array([2, -3, 5])
    right_data = np.array([7, 11, -13])
    left = qa.array(left_data)[::-1]
    right = qa.array(right_data)[::-1]
    a, b = left_data[::-1], right_data[::-1]
    for name in ("vstack", "column_stack"):
        result = getattr(qa, name)((left, right))
        np.testing.assert_array_equal(result.tolist(), getattr(np, name)((a, b)))
    right_columns = right.reshape(3, 1)
    mixed = qa.column_stack((left, right_columns))
    np.testing.assert_array_equal(mixed.tolist(), np.column_stack((a, b.reshape(3, 1))))


@pytest.mark.parametrize("shift, axis", [(7, None), ((2, -1, 3), (0, 2, 0)), (-4, -1)])
@pytest.mark.parametrize("step", [-2, -1])
def test_roll_copies_typed_spans_without_changing_nans(shift, axis, step):
    bits = np.resize(
        np.array(
            [0, 0x8000000000000000, 0x7FF8000000000000, 0x7FF8000000000000, 1],
            dtype=np.uint64,
        ),
        (2, 3, 19),
    )[::-1, ::-1, ::step]
    result = qa.roll(qa.asarray(bits.view(np.float64)), shift, axis)
    assert result.shape == bits.shape
    assert result.tobytes() == np.roll(bits, shift, axis).tobytes()


def test_roll_normalizes_noncanonical_boolean_spans():
    values = np.array([[255, 0, 32, 1], [2, 0, 0, 13]], dtype=np.uint8)[:, ::-1]
    source = qa.asarray(values.view(np.bool_))
    for axis in (None, 0, 1):
        assert (
            qa.roll(source, 1, axis).tobytes()
            == np.roll(values != 0, 1, axis).tobytes()
        )


def test_public_shape_helpers_values_views_and_broadcast():
    data = np.arange(24).reshape(2, 3, 4) * 2 - 9
    source = qa.array(data)
    view, values = source[:, ::-1, ::2], data[:, ::-1, ::2]
    transposed = qa.transpose(view, (2, 0, 1))
    np.testing.assert_array_equal(transposed.tolist(), np.transpose(values, (2, 0, 1)))
    rolled_axis = qa.rollaxis(view, 2, 0)
    np.testing.assert_array_equal(rolled_axis.tolist(), np.rollaxis(values, 2, 0))
    rolled_axis[1, 0, 2] = 123
    assert view[0, 2, 1] == 123

    values = np.asarray(view.tolist())
    for shift, axis in ((3, None), ((1, -1), (0, 2))):
        result = qa.roll(view, shift, axis=axis)
        np.testing.assert_array_equal(
            result.tolist(), np.roll(values, shift, axis=axis)
        )

    vector_data = np.array([2, -3, 5])
    vector = qa.array(vector_data)[::-1]
    for name in ("atleast_1d", "atleast_2d"):
        result = getattr(qa, name)(vector)
        np.testing.assert_array_equal(
            result.tolist(), getattr(np, name)(vector_data[::-1])
        )
    broadcast = qa.broadcast_to(vector, (2, 3))
    np.testing.assert_array_equal(
        broadcast.tolist(), np.broadcast_to(vector_data[::-1], (2, 3))
    )
    assert broadcast.readonly
    with pytest.raises(ValueError, match="read-only"):
        broadcast[0, 0] = 0
    vector[0] = 41
    assert broadcast[1, 0] == 41


def test_fromiter_consumes_requested_values_and_checks_length():
    values = [2, -3, 5, 7, -11]
    iterator = iter(values)
    result = qa.fromiter(iterator, int, count=3)
    np.testing.assert_array_equal(
        result.tolist(), np.fromiter(iter(values), int, count=3)
    )
    assert next(iterator) == 7
    np.testing.assert_array_equal(
        qa.fromiter(iter(values), float).tolist(), np.fromiter(values, float)
    )
    with pytest.raises(ValueError, match="too short"):
        qa.fromiter(iter(values), int, count=6)


def test_fromiter_range_slot_keeps_position_and_checks_exhaustion():
    iterator = iter(range(10, -1, -2))
    np.testing.assert_array_equal(qa.fromiter(iterator, int, count=3), [10, 8, 6])
    assert next(iterator) == 4
    with pytest.raises(ValueError, match="Expected 3 but iterator had only 2"):
        qa.fromiter(iterator, int, count=3)


@pytest.mark.parametrize("size", [0, 1, 4, 5, 17])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_fromiter_unknown_length_growth(size, dtype):
    values = range(size)
    actual = qa.fromiter(iter(values), dtype)
    expected = np.fromiter(iter(values), dtype)
    np.testing.assert_array_equal(actual.tolist(), expected)
    assert actual.shape == expected.shape


def test_fromiter_unknown_length_propagates_iterator_and_conversion_errors():
    def broken():
        yield 1
        raise RuntimeError("iteration failed")

    with pytest.raises(RuntimeError, match="iteration failed"):
        qa.fromiter(broken(), int)
    with pytest.raises(ValueError):
        qa.fromiter(iter(["not an integer"]), int)


@pytest.mark.parametrize("equal_nan", [False, True])
def test_isclose_broadcasts_special_values(equal_nan):
    data = np.array([[1.0, 2.0, float("nan")], [1.01, float("inf"), float("nan")]])
    other = np.array([1.0, float("inf"), float("nan")])
    actual = qa.isclose(
        qa.array(data)[:, ::-1],
        qa.array(other[::-1]),
        rtol=0.001,
        atol=0.0,
        equal_nan=equal_nan,
    )
    expected = np.isclose(
        data[:, ::-1], other[::-1], rtol=0.001, atol=0.0, equal_nan=equal_nan
    )
    np.testing.assert_array_equal(actual.tolist(), expected)


def test_creation_index_helpers_and_unique():
    np.testing.assert_allclose(qa.linspace(-1, 1, 6).tolist(), np.linspace(-1, 1, 6))
    np.testing.assert_allclose(qa.arange(-1, 1, 0.3).tolist(), np.arange(-1, 1, 0.3))
    a = qa.array([[0, 3, 0], [4, 0, 5]])
    assert qa.argwhere(a).tolist() == np.argwhere(np.array(a.tolist())).tolist()
    i, j = qa.ix_([0, 1], [True, False, True])
    assert a[i, j].tolist() == [[0, 0], [4, 5]]
    data = [[2.0, 1.0], [1.0, 2.0], [2.0, 1.0]]
    actual, inverse = qa.unique(data, axis=0, return_inverse=True)
    expected, expected_inverse = np.unique(data, axis=0, return_inverse=True)
    assert actual.tolist() == expected.tolist()
    assert inverse.tolist() == expected_inverse.tolist()


@pytest.mark.parametrize("operation", ["sqrt", "sin"])
def test_transcendental_out_overlap(operation):
    source = qa.array([[1.0, 4.0, 9.0], [16.0, 1.0, 25.0]])
    expected_source = np.array(source)
    out = qa.full((2, 3), -7.0)
    expected = np.full((2, 3), -7.0)
    assert getattr(qa, operation)(source, out=out) is out
    getattr(np, operation)(expected_source, out=expected)
    np.testing.assert_allclose(out, expected)

    source = qa.array([1.0, 4.0, 9.0, 16.0])
    expected_source = np.array(source)
    getattr(qa, operation)(source[:-1], out=source[1:])
    getattr(np, operation)(expected_source[:-1], out=expected_source[1:])
    np.testing.assert_allclose(source, expected_source)


@pytest.mark.parametrize("operation", ["sum", "mean"])
@pytest.mark.parametrize("axis", [(), (0,), (0, 2), (-1, 0), (0, 1, 2)])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_sum_mean_options(operation, axis, dtype):
    data = np.arange(24, dtype=float).reshape(2, 3, 4)[:, ::-1, :]
    source = qa.array(data.tolist())
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        actual = getattr(qa, operation)(source, axis=axis, keepdims=True, dtype=dtype)
        expected = getattr(np, operation)(data, axis=axis, keepdims=True, dtype=dtype)
        method_result = getattr(source, operation)(
            axis=axis, keepdims=True, dtype=dtype
        )
    np.testing.assert_allclose(actual, expected)
    np.testing.assert_allclose(method_result, expected)


@pytest.mark.parametrize("operation", ["sum", "mean"])
def test_sum_mean_out_and_invalid_axes(operation):
    data = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]]
    source = qa.array(data)
    out_base = qa.zeros(4)
    out = out_base[::2]
    expected = getattr(np, operation)(data, axis=1)
    assert getattr(qa, operation)(source, axis=1, out=out) is out
    np.testing.assert_allclose(out, expected)
    with pytest.raises(ValueError):
        getattr(qa, operation)(source, axis=(0, 0))
    with pytest.raises(ValueError):
        getattr(qa, operation)(source, axis=1, out=qa.zeros(3))


@pytest.mark.parametrize("operation", ["sum", "mean"])
def test_sum_mean_output_at_nonzero_offset(operation):
    values = np.arange(24, dtype=float).reshape(2, 3, 4)
    source = qa.array(values)
    buffer = qa.full(5, -1.0)
    out = buffer[1:4]
    assert getattr(qa, operation)(source, axis=(0, 2), out=out) is out
    expected = getattr(np, operation)(values, axis=(0, 2))
    np.testing.assert_array_equal(buffer, [-1.0, *expected, -1.0])


@pytest.mark.parametrize("operation", ["sum", "mean"])
@pytest.mark.parametrize("keepdims", [False, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_three_column_reduction_preserves_middle_axis_order(
    operation, keepdims, reverse
):
    values = np.tile(
        [[1e16, -0.0, 3.0], [1.0, -0.0, 9.0], [-1e16, -0.0, -12.0], [2.0, 0.0, 0.0]],
        (37, 1, 1),
    )
    source = qa.asarray(values)
    if reverse:
        values, source = values[::-1, ::-1], source[::-1, ::-1]
    expected = np.zeros((37, 3))
    for i in range(values.shape[1]):
        expected += values[:, i, :]
    if operation == "mean":
        expected /= values.shape[1]
    if keepdims:
        expected = expected[:, None, :]
    backing = qa.full((39, 3), -5.0)
    out = backing[1:-1].reshape(expected.shape)
    assert getattr(qa, operation)(source, axis=1, keepdims=keepdims, out=out) is out
    assert out.tobytes() == expected.tobytes()
    assert backing[0].tolist() == backing[-1].tolist() == [-5.0] * 3


@pytest.mark.parametrize("operation", ["sum", "mean"])
@pytest.mark.parametrize("column_step", [1, -2])
def test_three_dimensional_combined_axes_preserve_each_sum_order(
    operation, column_step
):
    values = np.tile(
        [[1e16, 1.0, -1e16, 2.0, -0.0, 0.0], [1e16, -1e16, 1.0, -0.0, 0.0, 2.0]],
        (53, 1, 1),
    )[:, ::-1, ::column_step]
    # So much cancels here that the order of the additions shows. It is NumPy's.
    expected = getattr(np, operation)(values, axis=(0, 2))
    backing = qa.full(values.shape[1] + 2, -5.0)
    out = backing[1:-1]
    assert getattr(qa, operation)(qa.asarray(values), axis=(0, 2), out=out) is out
    np.testing.assert_allclose(np.asarray(out), expected, rtol=1e-12)
    assert backing[0] == backing[-1] == -5.0


@pytest.mark.parametrize("axis", [None, 0])
def test_unique_index_inverse_counts(axis):
    data = [[2, 1], [1, 3], [2, 1], [1, 3], [4, 2]]
    actual = qa.unique(
        data, axis=axis, return_index=True, return_inverse=True, return_counts=True
    )
    expected = np.unique(
        data, axis=axis, return_index=True, return_inverse=True, return_counts=True
    )
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
    if axis is None:
        for option in ("return_index", "return_counts"):
            actual_pair = qa.unique([], **{option: True})
            expected_pair = np.unique([], **{option: True})
            for left, right in zip(actual_pair, expected_pair):
                np.testing.assert_array_equal(left, right)


@pytest.mark.parametrize(
    "values",
    [
        [-(2**63), -(2**63) + 255, -(2**63) + 1],
        [2**63 - 1, 2**63 - 256, 2**63 - 2],
        [-128, 128, 0],
        [-(2**63), 2**63 - 1, 0],
    ],
)
def test_unique_integer_large_vectors_preserve_logical_indices(values):
    data = np.repeat(np.tile(np.array(values, dtype=np.int64), 64), 2)
    source = qa.array(data)[::-2]
    actual = qa.unique(
        source, return_index=True, return_inverse=True, return_counts=True
    )
    expected = np.unique(
        data[::-2], return_index=True, return_inverse=True, return_counts=True
    )
    for left, right in zip(actual, expected, strict=True):
        np.testing.assert_array_equal(left, right)
    expected_order = sorted(
        range(source.size), key=data[::-2].__getitem__, reverse=True
    )
    np.testing.assert_array_equal(qa.argsort(source, descending=True), expected_order)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(
    "selection", [slice(None), slice(None, None, -1), slice(None, None, 2), slice(0, 0)]
)
@pytest.mark.parametrize(
    "options",
    [
        {"return_index": True},
        {"return_counts": True},
        {"return_index": True, "return_inverse": True, "return_counts": True},
    ],
)
def test_unique_vector_options_strides_and_dtypes(dtype, selection, options):
    values = np.array([3, -1, 3, 0, -1, 2, 0, 2, 1], dtype=dtype)
    source = qa.array(values)[selection]
    actual = qa.unique(source, **options)
    expected = np.unique(values[selection], **options)
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
        assert np.dtype(left.dtype) == right.dtype


def test_unique_vector_options_first_signed_zero_and_nan():
    values = np.array([-0.0, 1.0, 0.0, -0.0])
    actual = qa.unique(qa.array(values), return_index=True, return_counts=True)
    expected = np.unique(values, return_index=True, return_counts=True)
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
    assert np.signbit(np.asarray(actual[0])[0])
    values, counts = qa.unique([1.0, float("nan"), float("nan")], return_counts=True)
    np.testing.assert_allclose(values, [1, np.nan], equal_nan=True)
    assert counts.tolist() == [1, 2]


@pytest.mark.parametrize("selection", [slice(None), slice(None, None, -2)])
@pytest.mark.parametrize("distinct", [5, 65])
def test_unique_float_inverse_repeated_values(selection, distinct):
    values = np.resize(np.arange(distinct, dtype=float) / 10 - 0.2, 259)
    values[np.flatnonzero(values == 0)[::2]] = -0.0
    values[1] = -np.inf
    values[-1] = np.inf
    view = values[selection]
    result, inverse = qa.unique(qa.array(values)[selection], return_inverse=True)
    expected, expected_inverse = np.unique(view, return_inverse=True)
    np.testing.assert_array_equal(result, expected)
    np.testing.assert_array_equal(inverse, expected_inverse)
    first_zero = view[np.flatnonzero(view == 0)[0]]
    assert np.signbit(np.asarray(result)[expected == 0][0]) == np.signbit(first_zero)


def test_unique_float_inverse_with_subnormals():
    small = np.finfo(float).smallest_subnormal
    values = np.resize([1.0, small, -small, 0.0], 129)
    actual = qa.unique(qa.array(values), return_inverse=True)
    for result, expected in zip(actual, np.unique(values, return_inverse=True)):
        np.testing.assert_array_equal(result, expected)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(
    "selection",
    [
        (slice(None), slice(None)),
        (slice(None, None, -1), slice(None, None, -1)),
        (slice(None, None, 2), slice(None, None, 2)),
        (slice(0, 0), slice(None)),
        (slice(None), slice(0, 0)),
    ],
)
def test_unique_matrix_axis0_options_strided(dtype, selection):
    values = np.array([[2, 1, 0], [1, 3, 0], [2, 1, 0], [1, 3, 0]], dtype=dtype)
    options = {
        "axis": 0,
        "return_index": True,
        "return_inverse": True,
        "return_counts": True,
    }
    actual = qa.unique(qa.array(values)[selection], **options)
    expected = np.unique(values[selection], **options)
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)


def test_unique_matrix_axis0_first_signed_zero_and_nan():
    values = np.array([[-0.0, 1.0], [0.0, 1.0], [2.0, 0.0]])
    actual = qa.unique(qa.array(values), axis=0, return_index=True, return_counts=True)
    expected = np.unique(values, axis=0, return_index=True, return_counts=True)
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
    assert np.signbit(np.asarray(actual[0])[0, 0])
    values, counts = qa.unique([[1.0, np.nan]], axis=0, return_counts=True)
    np.testing.assert_allclose(values, [[1.0, np.nan]], equal_nan=True)
    assert counts.tolist() == [1]


@pytest.mark.parametrize(
    "dtype, outside_bucket",
    [
        (float, None),
        (float, 128.0),
        (float, -127.5),
        (int, None),
        (int, 2**63 - 1),
        (int, -(2**63)),
    ],
)
@pytest.mark.parametrize("reverse", [False, True])
def test_unique_bounded_pairs_preserve_stable_representatives(
    dtype, outside_bucket, reverse
):
    pairs = np.array(
        [
            [-127.0, 127.0],
            [-0.0, 5.0],
            [127.0, -127.0],
            [0.0, 5.0],
            [127.0, 126.0],
            [-127.0, 126.0],
            [127.0, -127.0],
            [0.0, -0.0],
        ],
        dtype=dtype,
    )
    source = np.tile(pairs, (33, 1))
    if outside_bucket is not None:
        source[1 if reverse else -2, 1] = outside_bucket
    view = qa.asarray(source)
    if reverse:
        view, source = view[::-2, ::-1], source[::-2, ::-1]
    options = {
        "axis": 0,
        "return_index": True,
        "return_inverse": True,
        "return_counts": True,
    }
    actual = qa.unique(view, **options)
    expected = np.unique(source, **options)
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
    assert actual[0].tobytes() == source[expected[1]].tobytes()


@pytest.mark.parametrize("num", [0, 1, 4])
@pytest.mark.parametrize("endpoint", [False, True])
@pytest.mark.parametrize("axis", [0, 1, -1])
@pytest.mark.parametrize("dtype", [None, float, int, bool])
def test_linspace_options(num, endpoint, axis, dtype):
    start = [[-3], [2]]
    stop = [1, 4, 7]
    actual, step = qa.linspace(
        start, stop, num=num, endpoint=endpoint, retstep=True, dtype=dtype, axis=axis
    )
    expected, expected_step = np.linspace(
        start, stop, num=num, endpoint=endpoint, retstep=True, dtype=dtype, axis=axis
    )
    np.testing.assert_allclose(actual, expected)
    np.testing.assert_allclose(step, expected_step, equal_nan=True)
    assert np.shape(step) == np.shape(expected_step)
    assert actual.dtype is (float if dtype is None else dtype)


def test_zeros_like_dtype_and_where_condition_only():
    assert qa.zeros_like([[1, 2]], dtype=float).dtype is float
    assert qa.zeros_like(2, dtype=bool) is False
    condition = [[0, 1, 2], [3, 0, 4]]
    for actual, expected in zip(qa.where(condition), np.where(condition)):
        np.testing.assert_array_equal(actual, expected)
    with pytest.raises(ValueError):
        qa.where(condition, 1)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(
    "selection",
    [
        (slice(None), slice(None)),
        (slice(None, None, -1), slice(None, None, -2)),
        (slice(0, 0), slice(None)),
        (slice(None), slice(0, 0)),
    ],
)
def test_nonzero_matrix_strided(dtype, selection):
    values = np.array([[0, -2, 0, 1], [3, 0, 4, 0], [0, 0, 0, 0]], dtype=dtype)
    source = qa.array(values)[selection]
    for operation in (qa.nonzero, qa.where):
        actual = operation(source)
        expected = np.nonzero(values[selection])
        for left, right in zip(actual, expected):
            np.testing.assert_array_equal(left, right)


@pytest.mark.parametrize("operation", ["sin", "sqrt"])
def test_transcendental_out_contiguous_and_overlapping(operation):
    values = np.array([0.0, -0.0, 0.125, 1.0, np.inf, np.nan])
    source = qa.array(values)
    output = qa.zeros(values.shape)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, operation)(values)
        assert getattr(qa, operation)(source, out=output) is output
        np.testing.assert_array_equal(output, expected)
        assert getattr(qa, operation)(source, out=source) is source
        np.testing.assert_array_equal(source, expected)
    assert np.signbit(np.asarray(output)[1])


def test_sine_reuses_stepped_integer_output_with_repeated_and_wide_values():
    import math

    base = (np.arange(4 * 128 * 16, dtype=np.int64).reshape(4, 128, 16) % 19) - 9
    base[1, 0, 0] = np.iinfo(np.int64).min
    source = qa.asarray(base)[::-1, :, ::2]
    data = np.full(base.shape, -42.0)
    out = qa.asarray(data)[:, ::-1, ::2]
    expected = np.array([math.sin(int(value)) for value in base[::-1, :, ::2].flat])

    assert qa.sin(source, out=out) is out
    np.testing.assert_array_equal(
        np.asarray(out).ravel().view(np.uint64), expected.view(np.uint64)
    )
    np.testing.assert_array_equal(data[..., 1::2], -42.0)


@pytest.mark.filterwarnings("ignore:invalid value encountered:RuntimeWarning")
@pytest.mark.parametrize("special", [0.0, -0.0, 3.0, float("inf"), float("nan")])
def test_sin_out_chunk_boundaries_and_exceptional_values(special):
    values = np.linspace(-0.9, 0.9, 257)
    values[63] = special
    source = qa.array(values)
    output = qa.zeros(values.shape)
    with np.errstate(invalid="ignore"):
        expected = np.sin(values)
        assert qa.sin(source, out=output) is output
    np.testing.assert_allclose(output, expected, rtol=1e-14, atol=1e-14, equal_nan=True)
    if special == 0:
        assert np.signbit(np.asarray(output)[63]) == np.signbit(special)


@pytest.mark.parametrize(
    "order", [None, 0, 1, -1, 2, -2, 3, float("inf"), -float("inf")]
)
def test_vector_norm_orders(order):
    values = np.array([[1.0, -2.0, 3.0], [4.0, 5.0, -6.0]])
    actual = qa.linalg.norm(
        qa.array(values.tolist()), ord=order, axis=-1, keepdims=True
    )
    expected = np.linalg.norm(values, ord=order, axis=-1, keepdims=True)
    np.testing.assert_allclose(actual, expected)


@pytest.mark.parametrize(
    "order", [None, "fro", "nuc", 1, -1, 2, -2, float("inf"), -float("inf")]
)
@pytest.mark.parametrize("axis", [(1, 2), (2, 0), (-1, -2)])
def test_matrix_norm_orders_and_axes(order, axis):
    values = np.arange(1.0, 25.0).reshape(2, 3, 4)[:, ::-1, :]
    source = qa.array(np.arange(1.0, 25.0).reshape(2, 3, 4))[:, ::-1, :]
    actual = qa.linalg.norm(source, ord=order, axis=axis, keepdims=True)
    expected = np.linalg.norm(values, ord=order, axis=axis, keepdims=True)
    np.testing.assert_allclose(actual, expected, atol=1e-12)


@pytest.mark.parametrize("order", [None, "fro", 1, -1, float("inf"), -float("inf")])
@pytest.mark.parametrize("axis", [(1, 2), (2, 0), (-1, -2)])
def test_matrix_norm_native_path_matches_original_rounding(order, axis):
    import math

    values = np.resize([1e-40, -0.375, 1.125, -2.0, 1e40], 120).reshape(4, 5, 6)
    values = values[::-1, ::2, ::-1]
    source = qa.array(
        np.resize([1e-40, -0.375, 1.125, -2.0, 1e40], 120).reshape(4, 5, 6)
    )
    source = source[::-1, ::2, ::-1]
    matrices = np.moveaxis(values, axis, (-2, -1))
    expected = []
    for matrix in matrices:
        rows = matrix.tolist()
        if order is None or order == "fro":
            expected.append(math.sqrt(sum(x * x for row in rows for x in row)))
        else:
            lines = zip(*rows) if order in (1, -1) else rows
            totals = [sum(abs(x) for x in line) for line in lines]
            expected.append((min if order in (-1, -float("inf")) else max)(totals))
    actual = qa.linalg.norm(source, axis=axis, ord=order)
    assert [x.hex() for x in actual.tolist()] == [x.hex() for x in expected]


def test_singular_norm_extreme_and_rank_deficient_matrices():
    for data in (
        [[1.0, 0.0], [0.0, 1e-300]],
        [[1e300, 0.0], [0.0, 1.0]],
        [[1.0, 2.0], [2.0, 4.0], [3.0, 6.0]],
    ):
        for order in (2, -2, "nuc"):
            actual = qa.linalg.norm(data, ord=order)
            expected = np.linalg.norm(data, ord=order)
            if expected > 0 and expected < 1e-200:
                assert actual == pytest.approx(expected, rel=1e-12, abs=0)
            else:
                np.testing.assert_allclose(actual, expected, atol=1e-14)


@pytest.mark.parametrize("smallest", [0.0, 1e-12, 1e-140, 1e-300])
def test_large_singular_norm_preserves_small_singular_values(smallest):
    values = np.zeros((24, 18))
    diagonal = np.linspace(0.5, 2.0, 18)
    diagonal[-1] = smallest
    np.fill_diagonal(values, diagonal)
    source = qa.asarray(values)[::-1, ::-1]
    assert qa.linalg.norm(source, ord=-2) == pytest.approx(smallest, rel=1e-12, abs=0)
    assert qa.linalg.norm(source, ord="nuc") == pytest.approx(sum(diagonal), rel=1e-12)


@pytest.mark.parametrize("order", [2, -2, "nuc"])
@pytest.mark.parametrize(
    "shape", [(3, 3), (3, 8), (8, 3), (8, 8), (16, 16), (24, 18), (18, 24)]
)
def test_singular_norm_native_random_and_strided(order, shape):
    rng = np.random.default_rng(746)
    for _ in range(8):
        values = rng.normal(size=shape)
        values[0, 0] = 0.0
        source = qa.array(values)[::-1, ::-1]
        actual = qa.linalg.norm(source, ord=order)
        expected = np.linalg.norm(values[::-1, ::-1], ord=order)
        np.testing.assert_allclose(actual, expected, rtol=1e-12, atol=1e-13)


def test_linspace_scalar_step_and_subnormal_spacing():
    actual, step = qa.linspace([0.0], [1e-323], 10, endpoint=False, retstep=True)
    expected, expected_step = np.linspace(
        [0.0], [1e-323], 10, endpoint=False, retstep=True
    )
    np.testing.assert_array_equal(actual, expected)
    np.testing.assert_array_equal(step, expected_step)
    _, step = qa.linspace([0.0, 1.0], [2.0, 3.0], 1, retstep=True)
    assert isinstance(step, float) and np.isnan(step)


@pytest.mark.parametrize("num", [0, 1, 2, 17])
@pytest.mark.parametrize("endpoint", [False, True])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_linspace_scalar_options(num, endpoint, dtype):
    kwargs = {
        "num": num,
        "endpoint": endpoint,
        "retstep": True,
        "dtype": dtype,
        "axis": -1,
    }
    actual, step = qa.linspace(-3.0, 4.0, **kwargs)
    expected, expected_step = np.linspace(-3.0, 4.0, **kwargs)
    np.testing.assert_allclose(actual, expected, rtol=1e-14, atol=1e-14)
    original, _ = qa.linspace([-3.0], [4.0], **{**kwargs, "axis": 0})
    np.testing.assert_array_equal(actual, np.asarray(original)[:, 0])
    np.testing.assert_allclose(step, expected_step, equal_nan=True)
    assert np.dtype(actual.dtype) == expected.dtype


def test_sum_mean_convert_result_to_output_dtype():
    data = [[1.9, 1.9], [-1.9, -1.9]]
    for operation in ("sum", "mean"):
        out = qa.zeros(2, dtype=int)
        assert getattr(qa, operation)(data, axis=1, out=out) is out
        np.testing.assert_array_equal(
            out, getattr(np, operation)(data, axis=1).astype(int)
        )
        getattr(qa, operation)(data, axis=1, dtype=int, out=out)
        np.testing.assert_array_equal(
            out, getattr(np, operation)(data, axis=1, dtype=int)
        )
    for data in ([2**63 - 1, 0], [-(2**63) + 1, 0]):
        assert qa.mean(data, dtype=int) == np.mean(data, dtype=int)


def test_mean_empty_axis_warns_and_reduction_out_overlap():
    with pytest.warns(RuntimeWarning, match="Mean of empty slice"):
        assert qa.mean(qa.zeros((0, 0)), axis=(1,)).shape == (0,)
    for operation in ("sum", "mean"):
        source = qa.array([[1.0, 2.0], [3.0, 4.0]])
        expected = getattr(np, operation)(np.array(source), axis=1)
        out = source[:, 0]
        assert getattr(qa, operation)(source, axis=1, out=out) is out
        np.testing.assert_allclose(out, expected)


@pytest.mark.parametrize("operation", ["sum", "mean"])
@pytest.mark.parametrize("axis", [(), (0, 2), (1,), (0, 1, 2)])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_sum_mean_option_strided_input(operation, axis, dtype):
    values = np.arange(60, dtype=float).reshape(3, 4, 5)
    data = values[::-1, ::-1, ::2]
    source = qa.array(values)[::-1, ::-1, ::2]
    kwargs = {"axis": axis, "dtype": dtype, "keepdims": True}
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = getattr(np, operation)(data, **kwargs)
        actual = getattr(qa, operation)(source, **kwargs)
    np.testing.assert_array_equal(actual, expected)
    assert np.dtype(actual.dtype) == expected.dtype


def test_norm_rejects_invalid_axes_and_nonfinite_singular_values():
    with pytest.raises(ValueError):
        qa.linalg.norm([[1.0]], axis=(0, 0))
    with pytest.raises(ValueError):
        qa.linalg.norm([[1.0, float("nan")]], ord=2)


def test_vector_norm_negative_order_with_zero_and_infinity():
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        assert qa.linalg.norm([0.0, 2.0], ord=-3) == 0.0
    with pytest.warns(RuntimeWarning, match="divide by zero"):
        assert np.isinf(qa.linalg.norm([float("inf")], ord=-3))


@pytest.mark.parametrize("order", [0.125, 2.5, -2.5, 8.0])
def test_bounded_vector_norm_matches_scalar_power_bits(order):
    values = np.random.default_rng(42).uniform(0.125, 8, (4, 32))[:, ::-1]
    source = qa.asarray(values)
    expected = np.array([
        qa.power(sum(qa.power(abs(float(value)), order) for value in row), 1.0 / order)
        for row in values
    ])
    actual = np.asarray(qa.linalg.norm(source, axis=1, ord=order))
    np.testing.assert_array_equal(actual.view(np.uint64), expected.view(np.uint64))


@pytest.mark.parametrize(
    "axis, selection", [(1, slice(None)), (0, slice(None, None, -1))]
)
@pytest.mark.parametrize("keepdims", [False, True])
def test_bounded_power_norm_batches_preserve_bits_and_row_fallback(
    axis, selection, keepdims
):
    values = np.linspace(-4, -0.125, 4 * 65).reshape(4, 65)[:, selection]
    values[1, 0] = 32.0
    if axis == 0:
        values = values.T
    rows = values if axis == 1 else values.T
    expected = np.array(
        [qa.power(sum(qa.power(abs(float(x)), 2.5) for x in row), 0.4) for row in rows]
    )
    if keepdims:
        expected = np.expand_dims(expected, axis)
    actual = np.asarray(
        qa.linalg.norm(qa.asarray(values), axis=axis, ord=2.5, keepdims=keepdims)
    )
    np.testing.assert_array_equal(actual.view(np.uint64), expected.view(np.uint64))


@pytest.mark.parametrize("order", [0, 1, 2, -1, -2, 3, float("inf"), -float("inf")])
@pytest.mark.parametrize(
    "selection", [slice(None), slice(None, None, -1), slice(None, None, 2)]
)
def test_vector_norm_ordinary_matches_original_rounding(order, selection):
    from nvarray._core import _norm_vector_values

    values = np.resize([1e-40, -0.375, 1.125, -2.0, 1e40], 65)
    source = qa.array(values)[selection]
    expected = _norm_vector_values(values[selection].tolist(), order)
    assert qa.linalg.norm(source, axis=0, ord=order).hex() == expected.hex()


@pytest.mark.parametrize("order", [float("inf"), -float("inf")])
@pytest.mark.parametrize("tail", [-0.0, 1e-100, float("inf"), float("nan")])
def test_infinite_order_vector_norm_tail(order, tail):
    from nvarray._core import _norm_vector_values

    values = [-2.0, 1.0] * 32 + [tail]
    expected = _norm_vector_values(values, order)
    assert qa.linalg.norm(qa.array(values), axis=0, ord=order).hex() == expected.hex()


@pytest.mark.parametrize("order", [0, 1, 2, -1, -2, 3, float("inf"), -float("inf")])
def test_vector_norm_strided_batch_matches_original(order):
    from nvarray._core import _norm_vector_values

    values = np.linspace(0.125, 3.25, 30).reshape(5, 6)[::-1, ::-2]
    source = qa.array(np.linspace(0.125, 3.25, 30).reshape(5, 6))[::-1, ::-2]
    expected = [_norm_vector_values(row.tolist(), order) for row in values]
    result = qa.linalg.norm(source, axis=(1,), ord=order)
    assert (
        [value.hex() for value in result.tolist()]
        == [value.hex() for value in expected]
    )


def test_vector_norm_preserves_float_state_and_rounding_modes():
    import gc
    import platform
    import struct
    from nvarray._core import _norm_vector_values

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point rounding modes are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.fesetround.argtypes = [ctypes.c_int]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()
    values = [0.125 + i / 37 for i in range(30)]
    source = qa.array(values)
    gc_enabled = gc.isenabled()
    gc.disable()

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            value = operation()
            flags = fenv.fetestexcept(31)
        return (
            struct.pack("d", value),
            flags,
            [(item.category, str(item.message)) for item in caught],
        )

    try:
        for mode in (0, 0x400000, 0x800000, 0xC00000):
            assert fenv.fesetround(mode) == 0
            for order in (0, 1, 2, -1, -2, 3, float("inf"), -float("inf")):
                assert run(lambda: qa.linalg.norm(source, axis=0, ord=order)) == run(
                    lambda: _norm_vector_values(values, order)
                ), (mode, order)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0
        if gc_enabled:
            gc.enable()


def test_division_by_a_huge_power_of_two_keeps_a_tiny_remainder():
    values = np.array([-1.18e-271, 1.18e-271, -0.0, 0.0, 3.0, -3.0] * 40)
    for divisor in (2.0**989, -(2.0**989)):
        quotient, rest = qa.divmod(qa.array(values), divisor)
        expected = np.divmod(values, divisor)
        assert np.asarray(quotient).tobytes() == expected[0].tobytes()
        assert np.asarray(rest).tobytes() == expected[1].tobytes()
