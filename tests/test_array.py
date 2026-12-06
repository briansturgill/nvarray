import ctypes
import operator
import sys
import warnings
import weakref

import numpy as np
import pytest
from manifold3d import Manifold

import nvarray as qa
from nvarray._core import _typed_buffer_view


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
    np.testing.assert_array_equal((a + qa.array([1, 2, 3, 4, 5])).tolist(), data + [1, 2, 3, 4, 5])
    np.testing.assert_array_equal(a.sum(axis=2).tolist(), data.sum(axis=2))
    np.testing.assert_array_equal(a.reshape(5, 4, 3, 2).tolist(), data.reshape(5, 4, 3, 2))
    np.testing.assert_array_equal(qa.dot(a, qa.ones(5)).tolist(), np.dot(data, np.ones(5)))
    np.testing.assert_array_equal(qa.dot(a, qa.ones((5, 2))).tolist(), np.dot(data, np.ones((5, 2))))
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
        (slice(None, None, -1), slice(None), slice(None, None, 2), slice(None, None, 2)),
        (slice(None), slice(None, None, -1), slice(None), slice(None, None, -1)),
        (slice(None), slice(None, None, 2), slice(None), slice(None, None, 3)),
        (slice(0, 0), slice(None), slice(None), slice(None)),
    ):
        view = actual[selection]
        result = view.copy()
        assert result.shape == source[selection].shape
        assert result.dtype is dtype
        assert result.tobytes() == source[selection].tobytes()
        if result.size:
            snapshot = view.tobytes()
            first = result[0, 0, 0, 0]
            result[0, 0, 0, 0] = dtype(0 if first != 0 else 1)
            assert view.tobytes() == snapshot


def test_copy_readonly_buffer_preserves_bits_and_is_independent():
    bits = np.array([0x8000000000000000, 0x7FF8000000001234, 0x7FF0000000001234],
                    dtype=np.uint64)
    view = _typed_buffer_view(bits.view(np.float64))[::-1]
    copy = view.copy()
    assert not copy.readonly
    assert copy.tobytes() == bits[::-1].tobytes()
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
    bits = np.array([0x8000000000000000, 0x7FF8000000001234, 0x3FF0000000000000],
                    dtype=np.uint64)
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
        (slice(None, None, -1), slice(None), slice(None, None, 2), slice(None, None, 2)),
        (slice(None), slice(None, None, -1), slice(None), slice(None, None, -1)),
        (slice(None), slice(None, None, 2), slice(None), slice(None, None, 3)),
        (slice(None, None, -1), slice(None), slice(None), slice(None)),
    ):
        assert actual[selection].tobytes() == source[selection].tobytes()
        assert actual[selection].T.tobytes() == source[selection].T.tobytes()


def test_tobytes_broadcast_readonly_buffer_preserves_bits_and_snapshot():
    bits = np.array([0x8000000000000000, 0x7FF8000000001234], dtype=np.uint64)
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


@pytest.mark.parametrize("selection", [
    lambda a: a[:, :3],
    lambda a: a[::-1, ::-2],
    lambda a: a.T,
    lambda a: np.broadcast_to(a[:1, :1], (3, 5)),
    lambda a: a[:0],
])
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
        qa.negative(view, out=view, where=False)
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
        _typed_buffer_view(np.ndarray((2,), dtype=np.float64, buffer=bytearray(17), offset=1))
    with pytest.raises(ValueError, match="strides"):
        _typed_buffer_view(np.ndarray((2,), dtype=np.float64, buffer=bytearray(17), strides=(9,)))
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
    numpy_key = tuple(np.array(part.tolist()) if isinstance(part, qa.nvarray) else part for part in key)
    result = actual[key]
    reference = expected[numpy_key]
    assert result.shape == reference.shape
    assert result.dtype is dtype
    np.testing.assert_array_equal(result.tolist(), reference.tolist())

    replacement = np.arange(reference.size).reshape(reference.shape)
    replacement = replacement % 2 == 0 if dtype is bool else (replacement + 71).astype(dtype)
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
    mask = np.array([[[True, False, True, False], [False, True, False, True],
                      [True, False, False, False]],
                     [[False, True, False, False], [True, False, True, False],
                      [False, False, True, True]]])
    qmask = qa.array(mask.tolist())
    selected = actual[qmask]
    assert selected.shape == expected[mask].shape
    np.testing.assert_array_equal(selected.tolist(), expected[mask])
    selected[0] = dtype(0 if selected[0] else 1)
    np.testing.assert_array_equal(actual.tolist(), expected)

    replacements = np.arange(mask.sum())
    replacements = replacements % 2 == 0 if dtype is bool else (replacements + 21).astype(dtype)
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

    mask = np.array([[True, False, False, True], [False, True, False, False],
                     [True, False, True, False]])
    result = actual[qa.array(mask.tolist()), :, ::-1]
    reference = expected[mask, :, ::-1]
    assert result.shape == reference.shape
    np.testing.assert_array_equal(result.tolist(), reference)


@pytest.mark.parametrize("key", [
    (3, slice(None)), (-4, slice(None)), (slice(None, None, 0),),
    (Ellipsis, Ellipsis), (0, 0, 0, 0), ([0, 3],),
    ([True, False],), ([0.0, 1.0],),
])
def test_invalid_indices_rejected_for_reads_and_writes(key):
    array = qa.array(np.arange(24).reshape(3, 4, 2))
    for action in (operator.getitem, lambda a, k: operator.setitem(a, k, 1)):
        with pytest.raises((IndexError, ValueError)):
            action(array, key)


def test_unsupported_numpy_index_forms_are_rejected():
    actual = qa.array(np.arange(12).reshape(3, 4))
    for key in (True, False, np.array([0, 2]), ((0, 2), slice(None))):
        with pytest.raises((IndexError, TypeError)):
            _ = actual[key]
        with pytest.raises((IndexError, TypeError)):
            actual[key] = 1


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
    assert [row.shape for row in (reversed(reversed_empty) if reverse else iter(reversed_empty))] == [(0,), (0,)]
    assert list(iter(qa.zeros((0, 3)))) == []
    assert list(reversed(qa.zeros((0, 3)))) == []


def test_first_axis_integer_index_matches_tuple_index():
    a = qa.array(np.arange(24.0).reshape(2, 3, 4))[:, ::-1, ::2]
    for index in (0, 1, -1, -2):
        row, reference = a[index], a[(index,)]
        assert row.shape == reference.shape
        assert row.strides == reference.strides
        assert row.tobytes() == reference.tobytes()
        row[0, 0] = index
        assert reference[0, 0] == index
    for index in (2, -3, 2**100, -2**100):
        with pytest.raises((IndexError, OverflowError)) as direct:
            _ = a[index]
        with pytest.raises(type(direct.value), match=str(direct.value)):
            _ = a[(index,)]
    with pytest.raises(IndexError):
        _ = a[True]


@pytest.mark.parametrize("width", [0, 1, 2, 3, 4])
@pytest.mark.parametrize("step", [1, -1, 2])
def test_two_dimensional_row_view_matches_general_index(width, step):
    a = qa.array([[float(i) for i in range(width * 2)] for _ in range(2)])[:, ::step]
    for index in (0, -1):
        row, reference = a[index], a[(index,)]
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
    for element in (a[0], a[-1], a[::-1][0], a[(0,)], a[qa.array(0)]):
        assert type(element) is dtype
        assert element == dtype(1)
    assert [type(item) for item in a] == [dtype, dtype, dtype]
    assert list(a) == a.tolist()
    a[0] = 0
    assert a.tolist()[0] == dtype(0)
    reconstructed = qa.array(list(a))
    assert reconstructed.dtype is dtype
    assert reconstructed.tolist() == a.tolist()


def test_scalar_operations_return_native_values():
    a = qa.array(4.0)
    operations = [
        (a + 2, 6.0), (-a, -4.0), (qa.sqrt(a), 2.0),
        (qa.maximum(a, 2), 4.0), (qa.where(True, a, 2), 4.0),
        (qa.divide(a, 2), 2.0), (qa.sum(a), 4.0),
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
        lambda a, b: a ** 2,
        lambda a, b: 2 ** a,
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
                np.testing.assert_array_equal(np.signbit(actual[zeros]), np.signbit(expected[zeros]))
    empty = qa.zeros((0, 3))
    assert operation(empty, 2).shape == (0, 3)


@pytest.mark.parametrize("operation", [qa.add, qa.subtract, qa.multiply, qa.remainder, qa.power])
def test_contiguous_float_binary_matches_strided_flags_and_bits(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits_a = np.array([0x7ff0000000001234, 0x7ff8000000005678, 0x8000000000000000,
                       0x7ff0000000000000, 0x3ff0000000000000, 0xffefffffffffffff], dtype=np.uint64)
    bits_b = np.array([0x3ff0000000000000, 0, 0xbff0000000000000,
                       0, 0x7ff8000000009876, 0x4000000000000000], dtype=np.uint64)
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
    sa, sb = _typed_buffer_view(np.repeat(left, 2))[::2], _typed_buffer_view(np.repeat(right, 2))[::2]
    assert operation(a, b).tobytes() == operation(sa, sb).tobytes()


@pytest.mark.parametrize("operation", [qa.degrees, lambda value: value.astype(int)])
@pytest.mark.parametrize("size", [2, 3])
@pytest.mark.parametrize("bits", [
    [0x8000000000000000, 0x3ff8000000000000, 0xbffccccccccccccd],
    [0x43dfffffffffffff, 0xc3e0000000000000, 0x43e0000000000000],
    [0x7ff0000000001234, 0x7ff8000000005678, 0x7fefffffffffffff],
    [0x0000000000000001, 0x8000000000000001, 0x3fd5555555555555],
])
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
        for mode in (0, 0x400000, 0x800000, 0xc00000):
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
        for mode in (0, 0x400000, 0x800000, 0xc00000):
            assert fenv.fesetround(mode) == 0
            assert run(a) == run(b)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("operation", [qa.minimum, qa.maximum])
def test_contiguous_extrema_match_strided_nan_bits_and_flags(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    bits = np.array([0, 0x8000000000000000, 0x3ff0000000000000,
                     0xbff0000000000000, 0x7ff0000000000000, 0xfff0000000000000,
                     0x7ff0000000001234, 0xfff0000000005678,
                     0x7ff8000000001234, 0xfff8000000005678], dtype=np.uint64)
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
                a, b = _typed_buffer_view(left.view(np.float64)), _typed_buffer_view(right.view(np.float64))
                sa = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
                sb = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[::2]
                assert run(a, b) == run(sa, sb)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("operation", [operator.neg, qa.abs])
@pytest.mark.parametrize("dimension", [2, 3])
def test_small_float_unary_matches_batched_path(operation, dimension):
    bits = np.array([
        0x8000000000000000, 0xFFF0000000001234, 0x7FF8000000004321,
    ], dtype=np.uint64)[:dimension]
    data = np.repeat(bits, 2).view(np.float64)
    vector = _typed_buffer_view(data)[::-2]
    reference = _typed_buffer_view(np.copy(bits[::-1]).view(np.float64).reshape(1, dimension))
    result = operation(vector)
    assert result.dtype is float and result.shape == (dimension,)
    assert result.tobytes() == operation(reference).tobytes()
    result[0] = 42.0
    assert vector.readonly


@pytest.mark.parametrize("operation", [operator.add, operator.sub, operator.mul, operator.truediv])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("dimension", [2, 3])
@pytest.mark.parametrize(("left", "right"), [
    ([0.0, -0.0, 1e-200], [1.0, -2.0, 1e-150]),
    ([1e308, float("inf"), float("nan")], [1e-308, 0.0, -2.0]),
])
def test_small_float_arithmetic_matches_batched_path(operation, reverse, dimension, left, right):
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


@pytest.mark.parametrize("operation", [operator.add, operator.sub, operator.mul, operator.truediv])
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


@pytest.mark.parametrize("operation", [operator.add, operator.sub, operator.mul, operator.truediv])
@pytest.mark.parametrize("nan_bits", [0x7FF8000000001234, 0x7FF0000000001234])
def test_small_float_arithmetic_nan_flags_match_batched_path(operation, nan_bits):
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

    try:
        assert run(a, b) == run(batched_a, batched_b)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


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
            np.testing.assert_array_equal(np.signbit(actual.tolist()), np.signbit(expected.tolist()))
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
        operator.add, operator.sub, operator.mul, operator.truediv,
        operator.mod, operator.pow, operator.and_, operator.or_,
        operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge,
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
                outcomes.append((result, error, [(w.category, str(w.message)) for w in caught]))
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
            np.testing.assert_array_equal(np.signbit(result), np.signbit(reference))


@pytest.mark.parametrize("operation", [
    operator.add, operator.sub, operator.mul, operator.truediv, operator.floordiv,
    operator.mod, operator.pow, operator.and_, operator.or_, operator.xor,
    operator.lshift, operator.rshift, operator.lt, operator.le, operator.eq,
    operator.ne, operator.gt, operator.ge, divmod,
])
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


@pytest.mark.parametrize("operation", [
    operator.add, operator.sub, operator.mul, operator.truediv, operator.floordiv,
    operator.mod, operator.pow, operator.and_, operator.or_, operator.xor,
    operator.lshift, operator.rshift, operator.lt, operator.le, operator.eq,
    operator.ne, operator.gt, operator.ge, divmod,
])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("scalar", [2.0, 2, True])
@pytest.mark.parametrize("reverse", [False, True])
def test_binary_operators_scalar_sides_against_numpy(operation, dtype, scalar, reverse):
    values = np.array([1, 1, 1] if reverse and operation in (
        operator.truediv, operator.floordiv, operator.mod, divmod
    ) else [1, 0, 3], dtype=dtype)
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
        np.testing.assert_allclose(actual_part.tolist(), expected_part, rtol=1e-14, atol=0)


@pytest.mark.parametrize("operation", [
    operator.iadd, operator.isub, operator.imul, operator.itruediv,
    operator.ifloordiv, operator.imod, operator.ipow, operator.iand,
    operator.ior, operator.ixor, operator.ilshift, operator.irshift,
])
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


@pytest.mark.parametrize("operation", [operator.neg, operator.pos, operator.abs, operator.invert])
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
    for name in ("less", "less_equal", "equal", "not_equal", "greater", "greater_equal"):
        for scalar in (2**63, -(2**63) - 1):
            for reverse in (False, True):
                args = (scalar, actual) if reverse else (actual, scalar)
                expected_args = (scalar, expected) if reverse else (expected, scalar)
                result = getattr(qa, name)(*args)
                assert result.dtype is bool
                np.testing.assert_array_equal(result.tolist(), getattr(np, name)(*expected_args))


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
            assert [str(w.message) for w in actual_warnings] == [str(w.message) for w in expected_warnings]


@pytest.mark.parametrize("with_zero", [False, True])
def test_contiguous_division_matches_strided_fallback(with_zero):
    numerators = [float("nan"), -0.0, 0.0, 1.0, -1.0, float("inf"), 1e308]
    denominators = [2.0, -2.0, float("inf"), 1e-308, float("nan"), -1.0, 0.5]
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
        return result.shape, result.dtype, result.tobytes(), [
            (item.category, str(item.message)) for item in caught]

    assert run(a, b) == run(a_strided, b_strided)
    for scalar in (2, -0.0, float("inf"), float("nan"), qa.array(2.0)):
        assert run(a, scalar) == run(a_strided, scalar)
        assert run(scalar, b) == run(scalar, b_strided)
    assert qa.divide(qa.zeros((0, 3)), 2).shape == (0, 3)


def test_contiguous_division_preserves_nan_bits_and_float_flags():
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
    left = np.array([
        0x7FF0000000001234, 0xFFF8000000004321, 0x8000000000000000,
        0x7FF0000000000000, 0x7FEFFFFFFFFFFFFF,
    ], dtype=np.uint64)
    right = np.array([
        0x3FF0000000000000, 0x7FF0000000001234, 0xBFF0000000000000,
        0x7FF0000000000000, 0x3FE0000000000000,
    ], dtype=np.uint64)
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
        return result.tobytes(), flags, [(item.category, str(item.message)) for item in caught]

    try:
        assert run(a, b) == run(a_strided, b_strided)
        assert run(a, 2.0) == run(a_strided, 2.0)
        assert run(2.0, b) == run(2.0, b_strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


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
    left = np.resize(np.array([
        0x7ff0000000001234, 0xfff8000000004321, 0x8000000000000000,
        0x7ff0000000000000, 0x7fefffffffffffff, 0x3ff0000000000000,
    ], dtype=np.uint64), size)
    right = np.resize(np.array([
        0x3ff0000000000000, 0x7ff0000000001234, 0xbff0000000000000,
        0x7ff0000000000000, 0x3fe0000000000000, 1,
    ], dtype=np.uint64), size)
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
        return result.tobytes(), flags, [(item.category, str(item.message)) for item in caught]

    try:
        assert run(a, b) == run(a_strided, b_strided)
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


def test_named_operator_functions_match_numpy():
    actual = qa.array([[1, 2, 3], [4, 5, 6]])[:, ::-1]
    expected = np.array([[1, 2, 3], [4, 5, 6]])[:, ::-1]
    for name in (
        "add", "subtract", "multiply", "divide", "true_divide", "remainder", "mod",
        "power", "pow", "bitwise_and", "bitwise_or", "less", "less_equal", "equal",
        "not_equal", "greater", "greater_equal",
    ):
        for reverse in (False, True):
            args = (2, actual) if reverse else (actual, 2)
            expected_args = (2, expected) if reverse else (expected, 2)
            result = getattr(qa, name)(*args)
            reference = getattr(np, name)(*expected_args)
            assert result.shape == reference.shape
            np.testing.assert_array_equal(result.tolist(), reference)
    for name in ("abs", "absolute", "negative", "invert", "bitwise_not", "bitwise_invert"):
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
        args, expected_args = (actual, qa.array([0.0, 1.0])), (expected, np.array([0.0, 1.0]))
    result = getattr(qa, name)(*args)
    reference = getattr(np, numpy_name)(*expected_args)
    np.testing.assert_array_equal(result.tolist(), reference)
    assert result.dtype is bool


def test_added_ufunc_out_where_matches_numpy():
    actual_out = qa.array([False, True, False])
    expected_out = np.array([False, True, False])
    result = qa.logical_xor([0, 1, 2], 1, out=actual_out, where=[True, False, True])
    reference = np.logical_xor([0, 1, 2], 1, out=expected_out, where=[True, False, True])
    assert result is actual_out
    np.testing.assert_array_equal(actual_out.tolist(), reference)

    quotient_out = qa.array([0, 0, 0])
    remainder_out = qa.array([0, 0, 0])
    quotient_reference = np.array([0, 0, 0])
    remainder_reference = np.array([0, 0, 0])
    result = qa.divmod([-7, 7, 8], 3, out=(quotient_out, remainder_out), where=[True, False, True])
    reference = np.divmod(
        [-7, 7, 8], 3, out=(quotient_reference, remainder_reference), where=[True, False, True]
    )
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
    assert [str(item.message) for item in actual_warnings] == [
        str(item.message) for item in expected_warnings
    ]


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
def test_added_inplace_operators_match_numpy(operation, numpy_operation, values, scalar, dtype):
    actual = qa.array(values, dtype=dtype)
    expected = np.array(values, dtype=dtype)
    result = operation(actual, scalar)
    reference = numpy_operation(expected, scalar)
    assert result is actual
    np.testing.assert_array_equal(actual.tolist(), reference)


@pytest.mark.parametrize("name", [
    "add", "subtract", "multiply", "remainder", "mod", "power", "pow",
    "bitwise_and", "bitwise_or", "less", "less_equal", "equal", "not_equal",
    "greater", "greater_equal",
])
def test_named_binary_options_broadcast_and_preserve_output(name):
    values = [[1, 2, 3], [4, 5, 6]]
    mask = [True, False, True]
    actual = qa.array([[19.5] * 3, [19.5] * 3])
    expected = np.full((2, 3), 19.5)
    result = getattr(qa, name)(qa.array(values), 2, out=actual, where=qa.array(mask))
    reference = getattr(np, name)(np.array(values), 2, out=expected, where=mask)
    assert result is actual
    np.testing.assert_array_equal(result.tolist(), reference)


@pytest.mark.parametrize("name", ["abs", "absolute", "negative", "invert", "bitwise_not", "bitwise_invert"])
def test_named_unary_options_broadcast_and_preserve_output(name):
    values = [-1, 2, -3]
    mask = [True, False, True]
    actual = qa.array([[19.5] * 3, [19.5] * 3])
    expected = np.full((2, 3), 19.5)
    result = getattr(qa, name)(qa.array(values), out=actual, where=mask)
    reference = getattr(np, name)(np.array(values), out=expected, where=mask)
    assert result is actual
    np.testing.assert_array_equal(result.tolist(), reference)


def test_operator_options_skip_masked_errors_and_initialize_result():
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        assert qa.remainder([7, 9], [0, 2], where=[False, True]).tolist() == [0, 1]
        assert qa.power([-4.0, 4.0], 0.5, where=[False, True]).tolist() == [0.0, 2.0]
        assert qa.power([2, 3], [-1, 2], where=[False, True]).tolist() == [0, 9]
    assert qa.add([1, 2], 3, where=False).tolist() == [0, 0]
    assert qa.negative(2, where=[[True], [False]]).tolist() == [[-2], [0]]


def test_operator_options_overlap_casts_and_validation():
    actual = qa.array([1, 2, 3, 4])
    expected = np.array([1, 2, 3, 4])
    qa.add(actual[:-1], 10, out=actual[1:])
    np.add(expected[:-1], 10, out=expected[1:])
    np.testing.assert_array_equal(actual.tolist(), expected)

    actual_mask = qa.array([True, True, False])
    expected_mask = np.array([True, True, False])
    qa.equal([1, 0, 0], 0, out=actual_mask, where=actual_mask)
    np.equal([1, 0, 0], 0, out=expected_mask, where=expected_mask)
    np.testing.assert_array_equal(actual_mask.tolist(), expected_mask)

    output = qa.array([3.5, 4.5])
    assert qa.less(qa.array([1, 2]), 2**64, out=(output,), where=[True, False]) is output
    assert output.tolist() == [1.0, 4.5]
    assert qa.add([1, 2], 3, out=(None,)).tolist() == [4, 5]
    assert qa.add([], 1, out=qa.array([], dtype=float)).tolist() == []
    with pytest.raises(TypeError):
        qa.add([1.5], 2, out=qa.array([0]))
    with pytest.raises(TypeError):
        qa.add([1, 2], 2, where=qa.array([0, 1]))
    with pytest.raises(ValueError):
        qa.add([1, 2], 2, out=qa.array([0]))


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
            np.testing.assert_array_equal(np.signbit(result.tolist()), np.signbit(reference))
        assert [str(w.message) for w in actual_warnings] == [str(w.message) for w in expected_warnings]


def test_float_operator_warnings_match_numpy():
    values = [float("nan"), float("inf"), -float("inf"), -1.0, -0.0, 0.0, 1.0]
    actual = qa.array(values)
    expected = np.array(values)
    for name, scalar in (("add", float("inf")), ("multiply", 0.0), ("divide", 0.0),
                         ("remainder", 0.0), ("power", 0.5)):
        with warnings.catch_warnings(record=True) as actual_warnings:
            warnings.simplefilter("always")
            result = getattr(qa, name)(actual, scalar)
        with warnings.catch_warnings(record=True) as expected_warnings:
            warnings.simplefilter("always")
            reference = getattr(np, name)(expected, scalar)
        np.testing.assert_array_equal(result.tolist(), reference)
        mask = ~np.isnan(reference)
        np.testing.assert_array_equal(np.signbit(np.array(result.tolist())[mask]), np.signbit(reference[mask]))
        assert [str(w.message) for w in actual_warnings] == [str(w.message) for w in expected_warnings]
    exponents = [0.5] * len(values)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        result = qa.power(actual, exponents)
        reference = np.power(expected, exponents)
    np.testing.assert_array_equal(result.tolist(), reference)
    np.testing.assert_array_equal(np.signbit(result.tolist()), np.signbit(reference))


@pytest.mark.parametrize("exponents", [
    0.5,
    qa.array(0.5),
    [0.5, 0.5, 0.5, 0.5],
    [[0.5], [1.5]],
    [[0.5], [0.5], [0.5]],
])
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
    np.testing.assert_array_equal(np.signbit(np.array(result.tolist())[mask]), np.signbit(reference[mask]))
    assert [str(w.message) for w in actual_warnings] == [str(w.message) for w in expected_warnings]


def test_named_matmul_matches_operator():
    for left, right in (([1, 2], [3, 4]), ([[1, 2], [3, 4]], [3, 4]),
                        ([[1, 2], [3, 4]], [[5, 6], [7, 8]])):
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
    "operation",
    [
        operator.add, operator.sub, operator.mul, operator.truediv,
        operator.mod, operator.pow, operator.and_, operator.or_,
        operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge,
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


@pytest.mark.parametrize("operation", [operator.iadd, operator.isub, operator.imul, operator.itruediv])
def test_inplace_float_operations_and_views(operation):
    data = np.array([1.0, -0.0, 3.0, -4.0, np.inf, np.nan])
    for selection in (slice(None), slice(1, 5), slice(None, None, -1), slice(None, None, 2)):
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
            np.testing.assert_array_equal(np.signbit(actual.tolist()), np.signbit(expected))

    original = qa.array([1.0, 2.0, 3.0, 4.0])
    actual_view = original[1:]
    operation(actual_view, original[:-1])
    expected = np.array([1.0, 2.0, 3.0, 4.0])
    operation(expected[1:], expected[:-1])
    np.testing.assert_array_equal(original.tolist(), expected)

    empty = qa.array([1.0])[0:0]
    assert operation(empty, 3).tolist() == []
    with pytest.raises(OverflowError):
        operation(qa.array([1.0]), 2**63)


@pytest.mark.parametrize("operation", [operator.add, operator.sub, operator.mul, operator.truediv])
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
        np.testing.assert_allclose(result.tolist(), operation(expected_left, expected_right))
    np.testing.assert_array_equal(a[0].tolist(), reference)
    with pytest.raises(ValueError):
        operation(row, (1.0, 2.0, 3.0, 4.0))


@pytest.mark.parametrize("operation", [operator.add, operator.sub, operator.mul, operator.truediv])
def test_tuple_float_subclass_and_mixed_types_use_general_conversion(operation):
    class FloatSubclass(float):
        pass

    row = qa.array([4.0, 6.0, 8.0])
    for values in ((FloatSubclass(2.0), 3.0, 4.0), (2.0, 3, 4.0)):
        converted = qa.array(values)
        assert operation(row, values).tobytes() == operation(row, converted).tobytes()
        assert operation(values, row).tobytes() == operation(converted, row).tobytes()


@pytest.mark.parametrize("operation", [operator.iadd, operator.isub, operator.imul, operator.itruediv])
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


@pytest.mark.parametrize("operation", [operator.iadd, operator.isub, operator.imul, operator.itruediv])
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


@pytest.mark.parametrize("operation", [operator.iadd, operator.isub, operator.imul])
def test_inplace_integer_overflow_aliases_and_fallbacks(operation):
    data = np.array([-(2**63), -1, 0, 1, 2**63 - 1], dtype=np.int64)
    for selection in (slice(None), slice(1, None), slice(None, None, -1)):
        for array_operand in (False, True):
            expected = data.copy()
            actual = qa.array(data.tolist())
            expected_view, actual_view = expected[selection], actual[selection]
            rhs = np.full(expected_view.shape, -3, dtype=np.int64) if array_operand else -3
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
    assert (a ** 13).tolist() == (np.array([3, -3, 5]) ** 13).tolist()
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
        np.testing.assert_allclose(actual.tolist() if isinstance(actual, qa.nvarray) else actual, expected)


@pytest.mark.parametrize("left_dtype", [float, int, bool])
@pytest.mark.parametrize("right_dtype", [float, int, bool])
@pytest.mark.parametrize("size", [0, 1, 2, 3, 7])
def test_vector_dot_matches_batched_path(left_dtype, right_dtype, size):
    left_values = [1, -2, 3, 0, 5, -6, 7][:size]
    right_values = [2, 3, -4, 1, 0, 2, -3][:size]
    left = qa.array([x for value in left_values for x in (value, 0)], dtype=left_dtype)[::2]
    right = qa.array([x for value in right_values for x in (0, value)], dtype=right_dtype)[1::2]
    batched_left = qa.zeros((1, size), dtype=left_dtype)
    if size:
        batched_left[0] = left
    actual = qa.dot(left, right)
    expected = qa.dot(batched_left, right)[0]
    assert type(actual) is type(expected)
    assert actual == expected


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


@pytest.mark.parametrize("dtype", [float, int])
def test_positive_copies_and_supports_output_options(dtype):
    a = qa.array([1, -2, 3], dtype=dtype)[::-1]
    for result in (qa.positive(a), +a):
        assert result.tolist() == a.tolist()
        result[0] = 9
        assert a[0] == dtype(3)
    out = qa.array([8, 8, 8], dtype=dtype)
    assert qa.positive(a, out=out, where=[True, False, True]) is out
    assert out.tolist() == [dtype(3), dtype(8), dtype(1)]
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
        for value, reference in ((actual[selection], source[selection]),
                                 (actual[selection].T, source[selection].T)):
            result = qa.abs(value)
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
    patterns = np.array([0x7FF0000000001234, 0xFFF8000000004321, 0x8000000000000000,
                         0xFFF0000000000000, 0xBFF8000000000000], dtype=np.uint64)
    bits = np.full(size * 2 + offset, 0x7FF0000000004321, dtype=np.uint64)
    bits[offset::2] = np.resize(patterns, size)
    actual = _typed_buffer_view(bits.view(np.float64))[offset::2]
    expected = bits[offset::2] & np.uint64(0x7FFFFFFFFFFFFFFF)
    assert qa.abs(actual).tobytes() == expected.tobytes()


def test_absolute_step_two_float_multidimensional_vector_rows():
    source = np.arange(2 * 3 * 34, dtype=np.float64).reshape(2, 3, 34) - 50
    actual = _typed_buffer_view(source)[:, ::-1, 1::2]
    assert qa.abs(actual).tobytes() == np.abs(source[:, ::-1, 1::2]).tobytes()


@pytest.mark.parametrize(("values", "length"), [
    ([3.0, 4.0], 5.0),
    ([2, -3, 6], 7.0),
    ([0.0, 0.0, 0.0], 0.0),
    ([], 0.0),
])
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
    assert qa.distance(qa.array([2**63 - 1], dtype=int), qa.array([-2**63], dtype=int)) == pytest.approx(2**64)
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


@pytest.mark.parametrize("values", [
    [3.0, 4.0],
    [1.0000000000000002, -0.5, -0.0],
    [0.0, 0.0, 0.0],
    [1e-250, -0.0],
    [float("inf"), 1.0],
])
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
        _typed_buffer_view(np.array([0x7ff0000000001234, 0x3ff0000000000000], dtype=np.uint64).view(np.float64)),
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
    points = np.array([[0, 0, 0, 9], [1, 0, 0, 9], [0, 1, 0, 9],
                       [1, 1, 0, 9], [1, 1, 1, 9]], dtype=np.float64)
    view = _typed_buffer_view(points)[:, :3]
    assert qa.coplanar(view[:4])
    assert not qa.coplanar(view)
    assert qa.coplanar([(0, 0, 0), (1, 0, 0), (2, 0, 0), (0, 0, 1)])
    assert qa.coplanar([(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1e-12)])
    assert not qa.coplanar([(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 2e-12)])
    base = 2**60
    assert not qa.coplanar([(base, 0, 0), (base + 1, 0, 0),
                            (base, 1, 0), (base, 0, 1)])


@pytest.mark.parametrize("matrix", [
    [[2]],
    [[0.0, 2.0], [3.0, 4.0]],
    [[1, 2, 3], [0, 1, 4], [5, 6, 0]],
    [[1, 2, 3], [2, 4, 6], [3, 6, 9]],
    [[3, 1, 2, 0], [1, 4, 0, 2], [2, 0, 5, 1], [0, 2, 1, 6]],
])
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
    np.testing.assert_allclose(actual.tolist(), np.linalg.det(matrices[::-1, :, ::-1, ::-1]))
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


@pytest.mark.parametrize(("left", "right"), [
    ([1.0000000000000002, -1.0], [0.9999999999999998, 1.0]),
    ([1e-250, -0.0, 3.0], [0.0, 0.0, -3.0]),
    ([1e308, -1e308], [-1e308, 1e308]),
    ([float("inf"), 0.0], [float("inf"), 1.0]),
    ([float("nan"), 1.0], [2.0, 3.0]),
])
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


@pytest.mark.parametrize("value_bits", [1, 0x7FF8000000001234, 0x7FF0000000001234])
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


@pytest.mark.parametrize("nan_bits", [0x7FF8000000001234, 0x7FF0000000001234])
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
        assert run(lambda: qa.dot(vector, other)) == run(lambda: qa.dot(batched, other)[0])
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("values", [
    [1.0000000000000002, 0.9999999999999998],
    [1e-250, -0.0, 3.0],
    [1e154, 1e154, 0.0],
    [float("nan"), 1.0],
    [float("inf"), 1.0],
])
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
    exceptional = _typed_buffer_view(np.array(
        [0x7ff0000000001234, 0x7fefffffffffffff] + [0] * 127, dtype=np.uint64
    ).view(np.float64))
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            assert fenv.feclearexcept(31) == 0
            assert fenv.feraiseexcept(2) == 0
            result = operation()
            flags = fenv.fetestexcept(31)
        return struct.pack("=d", result), flags, [(w.category, str(w.message)) for w in caught]

    try:
        for vector in (safe, exceptional):
            assert run(lambda: qa.linalg.norm(vector)) == run(
                lambda: qa.sqrt(qa.sum(qa.multiply(vector, vector)))
            )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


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
    assert view.T.all(axis=0, keepdims=True).tolist() == np.all(
        reference.T, axis=0, keepdims=True
    ).tolist()
    assert qa.zeros((2, 0, 3), dtype=dtype).all(axis=1).tolist() == [[True] * 3] * 2
    assert qa.all(qa.zeros(0, dtype=dtype)) is True


@pytest.mark.parametrize("bits", [
    [0, 0x7ff0000000001234],
    [0x7ff0000000001234, 0],
    [0x7ff8000000001234, 0x3ff0000000000000],
    [0x8000000000000000, 0x7ff0000000001234],
])
def test_all_preserves_float_short_circuit_flags(bits):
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
    general = _typed_buffer_view(np.repeat(raw, 2).reshape(1, -1).view(np.float64))[:, ::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        return result, flags

    try:
        expected = run(lambda: qa.all(general))
        assert run(lambda: qa.all(contiguous)) == expected
        assert run(lambda: qa.all(general[0])) == expected
        assert run(lambda: qa.all(general, axis=1)[0]) == expected
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_sum_strided_and_axis_reductions(dtype):
    values = [[1, 0, 1, 1], [1, 1, 0, 1], [0, 1, 1, 1]]
    source = qa.array(values, dtype=dtype)
    view = source[::-1, ::-1]
    assert view[0, ::2].sum() == sum(values[-1][::-1][::2])
    assert type(view[0, ::2].sum()) is (float if dtype is float else int)
    assert view.sum(axis=1).tolist() == [sum(row) for row in values[::-1]]
    assert view.T.sum(axis=0, keepdims=True).tolist() == [[sum(row) for row in values[::-1]]]
    assert qa.zeros((2, 0, 3), dtype=dtype).sum(axis=1).tolist() == [[0, 0, 0], [0, 0, 0]]
    if dtype is int:
        assert qa.array([2**63 - 1, 0, 1], dtype=int)[::2].sum() == -(2**63)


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
    assert strided.sum() == sequential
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
        (_typed_buffer_view(np.array([0x7ff0000000001234] + [0] * 128, dtype=np.uint64).view(np.float64)), math.isnan, 1),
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


def test_sum_strided_and_axis_nan_bits_and_flags():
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
    raw = np.array([
        [0x7ff0000000001234, 0x3ff0000000000000, 0xfff8000000005678, 0],
        [0x7fefffffffffffff, 0x7fefffffffffffff, 0xfff0000000000000, 0x8000000000000000],
    ], dtype=np.uint64)
    base = _typed_buffer_view(np.repeat(raw, 2, axis=1).view(np.float64))[:, ::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(operation):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = operation()
        flags = fenv.fetestexcept(31)
        bits = result.tobytes() if isinstance(result, qa.nvarray) else struct.pack("=d", result)
        return bits, flags

    try:
        expected = [run(lambda i=i: qa.sum(base[i:i + 1])) for i in range(2)]
        assert run(lambda: qa.sum(base[0])) == expected[0]
        assert run(lambda: qa.sum(base, axis=1)) == (
            b"".join(bits for bits, flags in expected), expected[0][1] | expected[1][1]
        )
        assert run(lambda: qa.sum(base.T, axis=0)) == (
            b"".join(bits for bits, flags in expected), expected[0][1] | expected[1][1]
        )
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize("name", ["amin", "amax"])
@pytest.mark.parametrize("values", [
    [0.0, -0.0, 0.0, -0.0],
    [-0.0, 0.0, -0.0, 0.0],
    [4.5, -2.0, 7.0, -3.0, 9.0, -1.0, 8.0],
    [float("inf"), float("-inf"), 0.0],
])
def test_contiguous_extreme_reduction_matches_strided(name, values):
    source = qa.array(values)
    strided = qa.array([x for value in values for x in (value, value)])[::2]
    operation = getattr(qa, name)
    import struct
    expected = struct.pack("=d", operation(strided))
    assert struct.pack("=d", operation(source)) == expected
    assert struct.pack("=d", getattr(source, name[1:])()) == expected
    assert operation(source, axis=0, keepdims=True).tobytes() == expected
    assert operation(source.reshape(1, len(values)), keepdims=True).tobytes() == expected


@pytest.mark.parametrize("operation", [qa.amin, qa.amax])
@pytest.mark.parametrize("bits", [
    [0x7ff0000000001234],
    [0x7ff0000000001234, 0x3ff0000000000000],
    [0x3ff0000000000000, 0x7ff0000000001234, 0xfff8000000005678],
    [0x8000000000000000, 0, 0x8000000000000000],
])
def test_small_extreme_matches_general_nan_bits_and_flags(operation, bits):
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
    general = _typed_buffer_view(np.repeat(raw, 2).reshape(1, -1).view(np.float64))[:, ::2]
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
    values = ([-(2**63), 2**63 - 1, -3, 0, 1] if dtype is int
              else [True, False, False, True, True]) * 21
    actual = qa.array(values, dtype=dtype)
    expected = getattr(np, name)(np.array(values, dtype=dtype))
    result = getattr(qa, name)(actual)
    assert type(result) is dtype
    assert result == expected
    assert getattr(qa, name)(actual, axis=0, keepdims=True).tolist() == [expected]


@pytest.mark.parametrize("operation", [qa.amin, qa.amax])
@pytest.mark.parametrize("bits", [
    [0x7FF8000000001234, 0xFFF8000000004321, 0x3FF0000000000000],
    [0x7FF0000000001234, 0x3FF0000000000000, 0xFFF8000000004321],
])
def test_extreme_reduction_nan_bits_and_flags_match_strided(operation, bits):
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
    ["abs", "sin", "cos", "tan", "arccos", "sqrt", "floor", "ceil", "radians", "round", "sign"],
)
def test_unary_functions(name):
    data = [-0.5, 0.0, 0.5, 1.0] if name != "sqrt" else [0.0, 0.25, 1.0, 4.0]
    actual = getattr(qa, name)(qa.array(data))
    expected = getattr(np, name)(np.array(data))
    np.testing.assert_allclose(actual.tolist(), expected)


@pytest.mark.parametrize(("name", "dtype", "values"), [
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
])
def test_unary_contiguous_matches_strided_and_numpy(name, dtype, values):
    source = np.array(values * 20, dtype=dtype).reshape(10, 10)
    actual = qa.array(source, dtype=dtype)
    strided = qa.array(np.repeat(source.reshape(-1), 2), dtype=dtype)[::2]
    operation = getattr(qa, name)
    reference = getattr(np, name)(source)
    result = operation(actual)
    assert result.dtype is (float if name in ("floor", "ceil") else dtype)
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
    assert type(operation(values[0])) is (float if name in ("floor", "ceil") else dtype)


@pytest.mark.parametrize("operation", [qa.negative, qa.floor, qa.ceil, qa.round, qa.absolute, qa.positive])
def test_contiguous_float_unary_nan_bits_and_flags_match_strided(operation):
    import platform

    if sys.platform != "linux" or platform.machine() != "aarch64":
        pytest.skip("floating-point exception flags are specific to Linux aarch64")
    fenv = ctypes.CDLL(None)
    fenv.fegetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.fesetexceptflag.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.c_int]
    fenv.feclearexcept.argtypes = [ctypes.c_int]
    fenv.fetestexcept.argtypes = [ctypes.c_int]
    fenv.feraiseexcept.argtypes = [ctypes.c_int]
    bits = np.array([0x7FF0000000001234, 0xFFF8000000004321, 0x8000000000000000,
                     0x3FE0000000000000] * 16, dtype=np.uint64)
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
    bits = np.array([0x3fe0000000000000, 0xbfe0000000000000, 0x3ff8000000000000,
                     0xc004000000000000, 0x7ff0000000001234, 0x8000000000000000,
                     0x7ff8000000005678] * 5, dtype=np.uint64)
    contiguous = _typed_buffer_view(bits.view(np.float64))
    strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0
    saved_rounding = fenv.fegetround()

    def run(value):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.round(value)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        for mode in (0, 0x400000, 0x800000, 0xc00000):
            assert fenv.fesetround(mode) == 0
            assert run(contiguous) == run(strided)
    finally:
        assert fenv.fesetround(saved_rounding) == 0
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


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


def test_where_clip_and_masked_divide():
    a = qa.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
    mask = qa.array([True, False, True])
    out = qa.ones((2, 3))
    assert qa.divide(a, [1.0, 0.0, 2.0], out=out, where=mask) is out
    assert out.tolist() == [[1.0, 1.0, 1.5], [4.0, 1.0, 3.0]]
    assert qa.where(a > 3, a, 0).tolist() == np.where(np.array(a.tolist()) > 3, a.tolist(), 0).tolist()
    assert qa.clip(a, 2, 5).tolist() == np.clip(a.tolist(), 2, 5).tolist()
    with pytest.warns(RuntimeWarning):
        result = qa.array([1.0, 0.0]) / 0.0
    assert np.isinf(result[0]) and np.isnan(result[1])


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_logical_and_where_contiguous_matches_numpy_and_strided(dtype):
    values = (np.arange(72).reshape(6, 12) % 5 - 2).astype(dtype)
    other = np.roll(values, 1, axis=1)
    mask = np.arange(72).reshape(6, 12) % 3 == 0
    a, b, c = qa.array(values, dtype=dtype), qa.array(other, dtype=dtype), qa.array(mask)
    for selection in ((slice(None), slice(None)), (slice(None, None, -1), slice(None, None, 2))):
        left, right, condition = a[selection], b[selection], c[selection]
        assert qa.logical_and(left, right).tobytes() == np.logical_and(
            values[selection], other[selection]).tobytes()
        assert qa.where(condition, left, right).tobytes() == np.where(
            mask[selection], values[selection], other[selection]).tobytes()
    assert qa.logical_and(a[:0], b[:0]).shape == (0, 12)
    assert qa.where(c[:0], a[:0], b[:0]).shape == (0, 12)


def test_where_contiguous_float_preserves_selected_nan_payloads():
    import struct

    left = np.array([0x7FF0000000001234, 0x8000000000000000,
                     0xFFF8000000004321, 0x3FF0000000000000] * 8, dtype=np.uint64)
    right = left[::-1].copy()
    condition = np.array([True, False, False, True] * 8)
    actual = qa.where(qa.array(condition), _typed_buffer_view(left.view(np.float64)),
                      _typed_buffer_view(right.view(np.float64)))
    assert actual.tobytes() == np.where(condition, left, right).tobytes()
    scalar = struct.unpack("=d", struct.pack("=Q", 0x7FF0000000005678))[0]
    actual = qa.where(qa.array(condition), _typed_buffer_view(left.view(np.float64)), scalar)
    assert actual.tobytes() == np.where(condition, left, np.uint64(0x7FF0000000005678)).tobytes()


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
    bits = np.array([0x7ff0000000001234, 0x8000000000000000,
                     0xfff8000000004321, 0x3ff0000000000000] * 9, dtype=np.uint64)
    mask = np.array([False, True, True, False] * 9)
    left = _typed_buffer_view(bits.view(np.float64))
    right = _typed_buffer_view(bits[::-1].copy().view(np.float64))
    condition = qa.array(mask)
    left_strided = _typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2]
    right_strided = _typed_buffer_view(np.repeat(bits[::-1], 2).view(np.float64))[::2]
    condition_strided = qa.array(np.repeat(mask, 2))[::2]
    scalar = struct.unpack("=d", struct.pack("=Q", 0x7ff0000000005678))[0]
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 31) == 0

    def run(c, a, b):
        assert fenv.feclearexcept(31) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.where(c, a, b)
        flags = fenv.fetestexcept(31)
        return result.tobytes(), flags

    try:
        assert run(condition, left, right) == run(condition_strided, left_strided, right_strided)
        assert run(condition, left, scalar) == run(condition_strided, left_strided, scalar)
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
    left = np.array([0, 0x3FF0000000000000, 0x7FF8000000001234,
                     0x7FF0000000001234] * 16, dtype=np.uint64)
    right = np.array([0x7FF0000000001234, 0x7FF0000000001234,
                      0, 0x3FF0000000000000] * 16, dtype=np.uint64)
    contiguous = (_typed_buffer_view(left.view(np.float64)), _typed_buffer_view(right.view(np.float64)))
    strided = tuple(_typed_buffer_view(np.repeat(bits, 2).view(np.float64))[::2] for bits in (left, right))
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
        snans = _typed_buffer_view(np.full(64, 0x7FF0000000001234, dtype=np.uint64).view(np.float64))
        assert run((zeros, snans))[1] == 2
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
    left = np.array([0, 0x7FF0000000001234, 0x3FF0000000000000], dtype=np.uint64)
    right = np.array([0x7FF0000000001234, 0, 0x7FF0000000001234], dtype=np.uint64)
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
            actual, actual_flags = run(getattr(qa, name), qarray_args)
            np.testing.assert_array_equal(actual.tolist(), expected)
            assert actual_flags == expected_flags

            nleft_strided = np.repeat(left, 2).view(np.float64)[::2]
            nright_strided = np.repeat(right, 2).view(np.float64)[::2]
            qleft_strided = _typed_buffer_view(np.repeat(left, 2).view(np.float64))[::2]
            qright_strided = _typed_buffer_view(np.repeat(right, 2).view(np.float64))[::2]
            numpy_args = (nleft_strided,) if name == "logical_not" else (
                nleft_strided, nright_strided
            )
            qarray_args = (qleft_strided,) if name == "logical_not" else (
                qleft_strided, qright_strided
            )
            expected, expected_flags = run(numpy_operation, numpy_args)
            actual, actual_flags = run(getattr(qa, name), qarray_args)
            np.testing.assert_array_equal(actual.tolist(), expected)
            assert actual_flags == expected_flags
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 31) == 0


@pytest.mark.parametrize(
    ("value_dtype", "lower_dtype", "upper_dtype"),
    [(int, int, float), (float, int, int), (bool, bool, bool)],
)
def test_clip_broadcasts_strided_values_and_mixed_dtypes(value_dtype, lower_dtype, upper_dtype):
    values = [[0, 1, 0], [1, 0, 1]]
    lower = [[0, 0, 1]]
    upper = [[1], [0]]
    actual = qa.array(values, dtype=value_dtype)[:, ::-1]
    expected = np.array(values, dtype=value_dtype)[:, ::-1]
    result = qa.clip(actual, qa.array(lower, dtype=lower_dtype), qa.array(upper, dtype=upper_dtype))
    reference = np.clip(expected, np.array(lower, dtype=lower_dtype), np.array(upper, dtype=upper_dtype))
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
    assert qa.clip([large + 1, large + 3], large + 2, large + 4).tolist() == [large + 2, large + 3]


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
        for lower, upper in ((0.0, 1.0), (0.0, None), (None, 1.0),
                             (float("nan"), 1.0), (0.0, float("nan"))):
            assert fenv.feclearexcept(1) == 0
            qa.clip(values, lower, upper)
            assert fenv.fetestexcept(1) == 0
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 1) == 0


def test_clip_signaling_nan_bits_and_existing_float_flags():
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
    bits = np.array([0x7FF0000000001234, 0xFFF8000000004321, 0x3FE0000000000000] * 341 + [
        0xFFF0000000001234, 0x7FF8000000004321,
    ], dtype=np.uint64)
    values = qa.array(bits.view(np.float64))
    saved = ctypes.c_int()
    assert fenv.fegetexceptflag(ctypes.byref(saved), 3) == 0
    try:
        assert fenv.feclearexcept(3) == 0
        assert fenv.feraiseexcept(2) == 0
        result = qa.clip(values, 0.25, 0.75)
        assert fenv.fetestexcept(3) == 3
        assert result.tobytes() == bits.tobytes()
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 3) == 0


@pytest.mark.parametrize("operation", [qa.maximum, qa.minimum])
@pytest.mark.parametrize("dtype", [float, int])
def test_contiguous_extrema_match_strided_fallback(operation, dtype):
    values = [-1, 0, 1, 2**53 + 1, 2**63 - 1]
    other = [0, -1, 2, 2**53 + 2, -2**63]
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


@pytest.mark.parametrize("name", ["minimum", "maximum"])
def test_minimum_maximum_broadcast_nonuniform_values(name):
    left = np.array([[4.0, -3.0, 0.0], [-8.0, 2.5, 9.0]])
    right = np.array([1.0, -5.0, 0.5])
    result = getattr(qa, name)(qa.array(left), qa.array(right))
    expected = getattr(np, name)(left, right)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("operation", [operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge])
@pytest.mark.parametrize("dtype", [float, int])
def test_contiguous_scalar_comparisons_match_strided_fallback(operation, dtype):
    values = [-1, 0, 1, 2**53 + 1, 2**63 - 1]
    a = qa.array([99] + values, dtype=dtype)[1:]
    strided = qa.array([x for value in values for x in (value, 0)], dtype=dtype)[::2]
    for scalar in (False, 1, 2**53 + 1, 2**63, 0.5):
        assert operation(a, scalar).tobytes() == operation(strided, scalar).tobytes()
        assert operation(scalar, a).tobytes() == operation(scalar, strided).tobytes()
    assert operation(qa.zeros((0, 3), dtype=dtype), 1).shape == (0, 3)


@pytest.mark.parametrize("operation", [operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge])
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
    a_strided = qa.array([x for value in values for x in (value, value)], dtype=dtype)[::2]
    b_strided = qa.array([x for value in other for x in (value, value)], dtype=dtype)[::2]
    for left, right, reference_left, reference_right in (
        (a, b, a_strided, b_strided),
        (a, a, a_strided, a_strided),
        (a.reshape(7, 17), b.reshape(7, 17), a_strided.reshape(7, 17), b_strided.reshape(7, 17)),
    ):
        actual = operation(left, right)
        expected = operation(reference_left, reference_right)
        assert actual.dtype is bool
        assert actual.shape == expected.shape
        assert actual.tobytes() == expected.tobytes()
        np.testing.assert_array_equal(actual.tolist(), operation(
            np.asarray(reference_left.tolist()), np.asarray(reference_right.tolist())))
    assert operation(qa.zeros((0, 3), dtype=dtype), qa.zeros((0, 3), dtype=dtype)).shape == (0, 3)


@pytest.mark.parametrize(("name", "op"), [("bitwise_and", operator.and_), ("bitwise_or", operator.or_)])
@pytest.mark.parametrize("dtype", [int, bool])
def test_contiguous_array_bitwise_matches_strided(name, op, dtype):
    values = ([-(2**63), 2**63 - 1, -3, 0, 1, 5, -1] if dtype is int
              else [True, False, True, False, True, False, True]) * 19
    other = ([2**63 - 1, -(2**63), 5, 0, -1, 3, 1] if dtype is int
             else [False, True, True, False, False, True, True]) * 19
    a = qa.array([values[0]] + values, dtype=dtype)[1:]
    b = qa.array([other[0]] + other, dtype=dtype)[1:]
    a_strided = qa.array([x for value in values for x in (value, value)], dtype=dtype)[::2]
    b_strided = qa.array([x for value in other for x in (value, value)], dtype=dtype)[::2]
    expected = getattr(np, name)(np.array(values, dtype=dtype), np.array(other, dtype=dtype))
    for operation in (getattr(qa, name), op):
        result = operation(a, b)
        assert result.dtype is dtype
        assert result.tobytes() == operation(a_strided, b_strided).tobytes()
        np.testing.assert_array_equal(result.tolist(), expected)
        np.testing.assert_array_equal(operation(a, a).tolist(), values)
        assert operation(qa.zeros((0, 3), dtype=dtype), qa.zeros((0, 3), dtype=dtype)).shape == (0, 3)


@pytest.mark.parametrize(("name", "op"), [("bitwise_and", operator.and_), ("bitwise_or", operator.or_)])
@pytest.mark.parametrize(("dtype", "scalar"), [
    (int, -(2**63)), (int, 2**63 - 1), (int, True),
    (bool, False), (bool, True), (bool, -3),
])
def test_contiguous_scalar_bitwise_matches_strided(name, op, dtype, scalar):
    values = ([-(2**63), -7, 0, 1, 2**63 - 1] if dtype is int
              else [True, False, True, False, True])
    actual = qa.array([values[0]] + values, dtype=dtype)[1:]
    strided = qa.array([x for value in values for x in (value, value)], dtype=dtype)[::2]
    reference = np.array(values, dtype=dtype)
    for operation in (getattr(qa, name), op):
        for left, right, expected in (
            (actual, scalar, getattr(np, name)(reference, scalar)),
            (scalar, actual, getattr(np, name)(scalar, reference)),
        ):
            result = operation(left, right)
            assert result.dtype is (bool if dtype is bool and type(scalar) is bool else int)
            np.testing.assert_array_equal(result.tolist(), expected)
            fallback = operation(strided, scalar) if left is actual else operation(scalar, strided)
            assert result.tobytes() == fallback.tobytes()
        assert operation(qa.zeros((0, 3), dtype=dtype), scalar).shape == (0, 3)


@pytest.mark.parametrize(("name", "op"), [("bitwise_and", operator.and_), ("bitwise_or", operator.or_)])
@pytest.mark.parametrize("dtype", [int, bool])
def test_strided_bitwise_multidimensional_views(name, op, dtype):
    source = (np.arange(120, dtype=np.int64) - 60).astype(dtype).reshape(3, 4, 10)
    actual = qa.array(source, dtype=dtype)
    selections = (
        ((slice(None), slice(None, None, -1), slice(None, None, 2)),
         (slice(None, None, -1), slice(None), slice(1, None, 2))),
        ((slice(None), slice(None), slice(None, None, -1)),
         (slice(None, None, -1), slice(None), slice(None, None, -1))),
        ((slice(None), slice(None, None, 2), slice(None, None, 3)),
         (slice(None, None, -1), slice(1, None, 2), slice(None, None, 3))),
    )
    for left_key, right_key in selections:
        left, right = actual[left_key], actual[right_key]
        expected_left, expected_right = source[left_key], source[right_key]
        for operation in (getattr(qa, name), op):
            expected = getattr(np, name)(expected_left, expected_right)
            np.testing.assert_array_equal(operation(left, right).tolist(), expected)
            np.testing.assert_array_equal(operation(left.T, right.T).tolist(), expected.T)
            for scalar in (True, -3):
                expected_scalar = getattr(np, name)(expected_left, scalar)
                np.testing.assert_array_equal(operation(left, scalar).tolist(), expected_scalar)
                np.testing.assert_array_equal(operation(scalar, left).tolist(), expected_scalar)
        assert getattr(qa, name)(left[:0], right[:0]).shape == expected[:0].shape


@pytest.mark.parametrize("name", ["bitwise_and", "bitwise_or"])
@pytest.mark.parametrize("dtype", [int, bool])
def test_bitwise_array_mask_and_overlapping_output(name, dtype):
    values = [dtype(x) for x in (1, 0, 3, 1, 0, 2, 1)]
    actual, expected = qa.array(values), np.array(values)
    mask = [True, False, True, True, False, True]
    output = actual[1:]
    result = getattr(qa, name)(actual[:-1], actual[1:], out=output, where=mask)
    getattr(np, name)(expected[:-1], expected[1:], out=expected[1:], where=mask)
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
    np.testing.assert_array_equal(operation([1, 2], [3, 1]).tolist(), reference([1, 2], [3, 1]))


@pytest.mark.parametrize("name", ["less", "less_equal", "equal", "not_equal", "greater", "greater_equal"])
def test_array_comparisons_with_overlapping_masked_output(name):
    values = [True, False, True, True, False, False, True]
    actual, expected = qa.array(values), np.array(values)
    mask = [True, False, True, True, False, True]
    output = actual[1:]
    result = getattr(qa, name)(actual[:-1], actual[1:], out=output, where=mask)
    reference = getattr(np, name)(expected[:-1], expected[1:], out=expected[1:], where=mask)
    assert result is output
    np.testing.assert_array_equal(result.tolist(), reference)
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("name", ["less", "less_equal", "equal", "not_equal", "greater", "greater_equal"])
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
    bits = np.array([
        0x7FF0000000001234, 0xFFF8000000004321, 0, 0x8000000000000000,
        0x3FF0000000000000, 0x7FF8000000001234, 0xFFF0000000004321,
    ], dtype=np.uint64)
    other_bits = np.array([
        0x7FF0000000005678, 0x7FF0000000001234, 0x8000000000000000, 0,
        0x7FF8000000001234, 0x3FF0000000000000, 0x7FF8000000004321,
    ], dtype=np.uint64)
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
    scalars = [0.0, -0.0, struct.unpack("=d", struct.pack("=Q", 0x7FF8000000005678))[0],
               struct.unpack("=d", struct.pack("=Q", 0x7FF0000000005678))[0]]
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
            assert run(lambda: operation(a, b)) == run(lambda: operation(a_strided, b_strided))
            for scalar in scalars:
                assert run(lambda: operation(a, scalar)) == run(lambda: operation(a_strided, scalar))
                assert run(lambda: operation(scalar, b)) == run(lambda: operation(scalar, b_strided))
        for operation in (operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge):
            assert run(lambda: operation(a, b)) == run(lambda: operation(a_strided, b_strided))
            assert run(lambda: operation(long_a, long_b)) == run(
                lambda: operation(long_a_strided, long_b_strided))
        for scalar in scalars:
            for lower, upper in ((scalar, None), (None, scalar)):
                assert run(lambda: qa.clip(a, lower, upper)) == run(
                    lambda: qa.clip(a_strided, lower, upper))
            for operation in (operator.lt, operator.le, operator.eq, operator.ne, operator.gt, operator.ge):
                assert run(lambda: operation(a, scalar)) == run(lambda: operation(a_strided, scalar))
                assert run(lambda: operation(scalar, a)) == run(lambda: operation(scalar, a_strided))
    finally:
        assert fenv.fesetexceptflag(ctypes.byref(saved), 3) == 0


def test_dot_cross_and_stacking():
    data = np.arange(24.0).reshape(4, 2, 3)
    matrix = np.arange(12.0).reshape(3, 4)
    a = qa.array(data.tolist())
    b = qa.array(matrix.tolist())
    np.testing.assert_allclose(qa.dot(a, b).tolist(), np.dot(data, matrix))
    np.testing.assert_allclose(qa.cross(a, [1, 2, 3]).tolist(), np.cross(data, [1, 2, 3]))
    np.testing.assert_allclose(qa.cross([1, 0, 0], [0, 1, 0]).tolist(), [0, 0, 1])
    assert qa.stack(([1, 2], [3, 4]), axis=-1).tolist() == [[1, 3], [2, 4]]
    assert qa.hstack(([[1], [2]], [[3], [4]])).tolist() == [[1, 3], [2, 4]]
    with pytest.raises(NotImplementedError):
        _ = a @ b


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("shape", [(3,), (2, 3), (2, 2, 3), (2, 0, 3)])
def test_stack_matching_contiguous_arrays(dtype, shape):
    values = np.arange(2 * np.prod(shape), dtype=np.int64).reshape((2,) + shape)
    data = values % 2 == 0 if dtype is bool else values.astype(dtype)
    source = qa.array(data, dtype=dtype)
    for axis in range(-len(shape) - 1, len(shape) + 1):
        result = qa.stack((source[0], source[1]), axis=axis)
        expected = np.stack((data[0], data[1]), axis=axis)
        assert result.shape == expected.shape
        assert result.dtype is dtype
        assert result.tobytes() == expected.tobytes()
    assert qa.stack((source[0], source[1]), axis=0).tobytes() == qa.stack(
        iter((source[0], source[1])), axis=0).tobytes()


def test_stack_matching_contiguous_preserves_float_bits_and_independence():
    bits = np.array([0x7ff0000000001234, 0x8000000000000000,
                     0xfff8000000005678, 0x3ff0000000000000], dtype=np.uint64)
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
def test_hstack_one_dimensional_strided_arrays_are_independent(dtype):
    values = np.arange(12).astype(dtype)
    source = qa.array(values, dtype=dtype)
    parts = (source[1::2], source[::-2], source[:0])
    result = qa.hstack(parts)
    assert result.dtype is dtype
    assert result.tobytes() == np.hstack((values[1::2], values[::-2], values[:0])).tobytes()
    snapshot = result.tobytes()
    source[1] = dtype(0)
    assert result.tobytes() == snapshot
    assert qa.hstack(iter(parts)).tobytes() == qa.hstack(parts).tobytes()


def test_hstack_preserves_float_bits_and_mixed_dtype_fallback():
    bits = np.array([0x7ff0000000001234, 0x8000000000000000,
                     0xfff8000000005678], dtype=np.uint64)
    source = _typed_buffer_view(bits.view(np.float64))
    assert qa.hstack((source[::-1], source[:1])).tobytes() == np.hstack(
        (bits[::-1], bits[:1])
    ).tobytes()
    mixed = qa.hstack((qa.array([1, 2]), qa.array([3.5])))
    assert mixed.dtype is float
    assert mixed.tolist() == [1.0, 2.0, 3.5]


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(("shape_a", "shape_b"), [
    ((3, 2), (3, 4)),
    ((2, 1, 3), (2, 4, 3)),
    ((2, 3, 2, 4), (2, 1, 2, 4)),
    ((0, 2, 3), (0, 4, 3)),
    ((2, 0, 3), (2, 0, 3)),
    ((2, 3, 0), (2, 1, 0)),
])
def test_hstack_contiguous_multidimensional(dtype, shape_a, shape_b):
    left_values = np.arange(np.prod(shape_a), dtype=np.int64).reshape(shape_a)
    right_values = (np.arange(np.prod(shape_b), dtype=np.int64).reshape(shape_b) + 2)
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
    bits = np.array([0x7ff0000000001234, 0x8000000000000000,
                     0xfff8000000005678, 0x3ff0000000000000] * 6, dtype=np.uint64).reshape(4, 2, 3)
    source = _typed_buffer_view(bits.view(np.float64))
    result = qa.hstack((source[1:3], source[2:4]))
    assert result.tobytes() == np.hstack((bits[1:3], bits[2:4])).tobytes()
    assert qa.hstack((qa.array([[1], [2]]), qa.array([[3.5], [4.5]]))).tolist() == [[1.0, 3.5], [2.0, 4.5]]
    with pytest.raises(ValueError, match="shapes do not match"):
        qa.hstack((qa.zeros((2, 3)), qa.zeros((3, 4))))


@pytest.mark.parametrize("dimension", [2, 3])
def test_cross_float_vectors_match_batched_path_for_strided_views(dimension):
    left_data = np.array([3.0, -0.0, 7.0, 2.0, -4.0, 5.0])[:dimension * 2]
    right_data = np.array([6.0, 1.0, -2.0, 8.0, 3.0, -1.0])[:dimension * 2]
    left = _typed_buffer_view(left_data)[::-2]
    right = qa.array(right_data)[::-2]
    expected = qa.cross(qa.array([left.tolist()]), qa.array([right.tolist()])).tolist()[0]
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


@pytest.mark.parametrize(("left", "right"), [
    ([1e308, 1e308], [1e308, 1e308]),
    ([float("inf"), 0.0, 0.0], [0.0, 1.0, 0.0]),
    ([float("nan"), 2.0], [3.0, 4.0]),
    ([1e-300, -0.0, 2.0], [1e-300, 0.0, -0.0]),
])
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
    bits = np.array([0x7FF8000000000001, 0x3FF0000000000000], dtype=np.uint64)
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


def test_cross_float_vectors_signaling_nan_matches_scalar_operations():
    bits = np.array([0x7FF0000000000001, 0x3FF0000000000000], dtype=np.uint64)
    left = _typed_buffer_view(bits.view(np.float64))
    right = qa.array([1.0, 1.0])

    def run(operation):
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            result = operation()
        return result, [str(w.message) for w in caught]

    actual, actual_warnings = run(lambda: qa.cross(left, right))
    expected, expected_warnings = run(
        lambda: qa.subtract(qa.multiply(left[0], right[1]), qa.multiply(left[1], right[0]))
    )
    assert np.isnan(actual) and np.isnan(expected)
    assert actual_warnings == expected_warnings
    assert any("invalid value encountered" in warning for warning in actual_warnings)


def test_tile_nonuniform_strided_views():
    data = np.array([[2, -3, 5], [7, 11, -13]])
    view = qa.array(data)[:, ::-1]
    np.testing.assert_array_equal(qa.tile(view, (2, 2)).tolist(), np.tile(data[:, ::-1], (2, 2)))

    vector = qa.array([2, 91, -3, 74, 5])[::2]
    np.testing.assert_array_equal(qa.tile(vector, 2).tolist(), np.tile([2, -3, 5], 2))


@pytest.mark.parametrize(("axis", "repeats"), [(None, 2), (0, [2, 1]), (1, [1, 2, 3])])
def test_repeat_nonuniform_strided_views(axis, repeats):
    data = np.array([[2, -3, 5], [7, 11, -13]])
    view = qa.array(data)[:, ::-1]
    actual = qa.repeat(view, repeats, axis=axis)
    expected = np.repeat(data[:, ::-1], repeats, axis=axis)
    np.testing.assert_array_equal(actual.tolist(), expected)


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
def test_cumsum_nonuniform_strided_views(dtype, axis):
    data = np.array(
        [[1.25, -2.0, 5.5, 7.0], [-3.75, 11.25, 13.5, -17.0], [19.0, -23.0, 29.0, 31.0]],
        dtype=dtype,
    )
    view = qa.array(data)[::-1, ::2]
    expected = np.cumsum(data[::-1, ::2], axis=axis)
    actual = qa.cumsum(view, axis=axis)
    np.testing.assert_array_equal(actual.tolist(), expected)
    assert np.dtype(actual.dtype) == expected.dtype


@pytest.mark.parametrize("name", ["isfinite", "isnan", "isinf", "signbit", "isneginf", "isposinf"])
def test_numeric_predicates_classify_strided_special_values(name):
    data = np.array([
        [float("-inf"), -3.0, -0.0, 0.0],
        [2.5, float("inf"), float("nan"), -7.0],
    ])
    actual = getattr(qa, name)(qa.array(data)[:, ::-1])
    expected = getattr(np, name)(data[:, ::-1])
    assert actual.dtype is bool
    np.testing.assert_array_equal(actual.tolist(), expected)


@pytest.mark.parametrize("dtype", [float, int])
def test_square_matches_numpy_for_nonuniform_strided_values(dtype):
    data = np.array([[-3, 2, 4], [5, -7, 11]], dtype=dtype)
    actual = qa.square(qa.array(data)[:, ::-1])
    expected = np.square(data[:, ::-1])
    assert np.dtype(actual.dtype) == expected.dtype
    np.testing.assert_array_equal(actual.tolist(), expected)


def test_axis_transform_helpers_match_numpy_and_share_views():
    data = np.arange(24).reshape(2, 3, 4) * 2 - 11
    source = qa.array(data)
    view = source[:, ::-1, ::2]
    values = data[:, ::-1, ::2]

    np.testing.assert_array_equal(qa.flip(view, axis=(0, 2)).tolist(), np.flip(values, axis=(0, 2)))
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
    np.testing.assert_array_equal(expanded.tolist(), np.expand_dims(matrix_values, axis=(0, 2)))
    squeezed = qa.squeeze(expanded, axis=(0, 2))
    np.testing.assert_array_equal(squeezed.tolist(), matrix_values)
    squeezed[1, 0] = -103
    assert matrix[1, 0] == -103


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
        actual_any = actual_any.tolist() if isinstance(actual_any, qa.nvarray) else actual_any
        np.testing.assert_array_equal(actual_any, expected_any)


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


def test_inner_outer_and_vecdot_nonuniform_views():
    left_data = np.array([[2.0, -3.0, 5.0], [7.0, 11.0, -13.0]])
    right_data = np.array([[17.0, -19.0, 23.0], [-29.0, 31.0, 37.0]])
    left = qa.array(left_data)[:, ::-1]
    right = qa.array(right_data)[::-1, ::-1]
    a, b = left_data[:, ::-1], right_data[::-1, ::-1]

    np.testing.assert_array_equal(qa.inner(left, right).tolist(), np.inner(a, b))
    np.testing.assert_array_equal(qa.outer(left, right).tolist(), np.outer(a, b))
    np.testing.assert_array_equal(qa.outer(left[0], right[1]).tolist(), np.outer(a[0], b[1]))
    np.testing.assert_array_equal(qa.vecdot(left, right).tolist(), np.vecdot(a, b))
    np.testing.assert_array_equal(qa.vecdot(left, right, axis=0).tolist(), np.vecdot(a, b, axis=0))
    assert qa.inner(left[0], right[1]) == np.inner(a[0], b[1])
    assert qa.vecdot(left[0], right[1]) == np.vecdot(a[0], b[1])
    with pytest.raises(ValueError):
        qa.inner(left, qa.array([1.0, 2.0]))
    with pytest.raises(ValueError):
        qa.vecdot(left, qa.array([1.0, 2.0]))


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
        np.testing.assert_array_equal(result.tolist(), np.roll(values, shift, axis=axis))

    vector_data = np.array([2, -3, 5])
    vector = qa.array(vector_data)[::-1]
    for name in ("atleast_1d", "atleast_2d"):
        result = getattr(qa, name)(vector)
        np.testing.assert_array_equal(result.tolist(), getattr(np, name)(vector_data[::-1]))
    broadcast = qa.broadcast_to(vector, (2, 3))
    np.testing.assert_array_equal(broadcast.tolist(), np.broadcast_to(vector_data[::-1], (2, 3)))
    assert broadcast.readonly
    with pytest.raises(ValueError, match="read-only"):
        broadcast[0, 0] = 0
    vector[0] = 41
    assert broadcast[1, 0] == 41


def test_fromiter_consumes_requested_values_and_checks_length():
    values = [2, -3, 5, 7, -11]
    iterator = iter(values)
    result = qa.fromiter(iterator, int, count=3)
    np.testing.assert_array_equal(result.tolist(), np.fromiter(iter(values), int, count=3))
    assert next(iterator) == 7
    np.testing.assert_array_equal(qa.fromiter(iter(values), float).tolist(), np.fromiter(values, float))
    with pytest.raises(ValueError, match="too short"):
        qa.fromiter(iter(values), int, count=6)


@pytest.mark.parametrize("equal_nan", [False, True])
def test_isclose_broadcasts_special_values(equal_nan):
    data = np.array([[1.0, 2.0, float("nan")], [1.01, float("inf"), float("nan")]])
    other = np.array([1.0, float("inf"), float("nan")])
    actual = qa.isclose(qa.array(data)[:, ::-1], qa.array(other[::-1]),
                        rtol=0.001, atol=0.0, equal_nan=equal_nan)
    expected = np.isclose(data[:, ::-1], other[::-1], rtol=0.001, atol=0.0, equal_nan=equal_nan)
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
