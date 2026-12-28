"""Rows in loops, small in-place work, and arrays from other libraries."""

import ctypes
import operator
import warnings

import numpy as np
import pytest

import nvarray as nv


def table(rows: int = 9) -> nv.nvarray:
    return nv.array([[i, i + 0.5, -i] for i in range(rows)], dtype=float)


def test_rows_kept_from_a_loop_stay_right() -> None:
    points = table()
    assert [row.tolist() for row in list(points)] == points.tolist()
    kept = [row for row in points if row[0] % 2]
    assert [row[0] for row in kept] == [1, 3, 5, 7]
    before = view = data = None
    for i, row in enumerate(points[:, ::2]):
        if before is not None:
            assert before.tolist() == view.tolist() == data.tolist() == [i - 1, 1 - i]
        before, view, data = row, row.T, memoryview(row)


def test_a_row_that_was_made_anew_is_left_alone() -> None:
    rows = iter(table())
    first = next(rows)
    first.__init__(5)
    second, third, fourth = next(rows), next(rows), next(rows)
    assert first.tolist() == [0.0] * 5
    assert [row[0] for row in (second, third, fourth)] == [1, 2, 3]


@pytest.mark.parametrize(
    "kind", [ctypes.c_double, ctypes.c_float, ctypes.c_int32, ctypes.c_bool]
)
def test_ctypes_arrays_leave_out_their_strides(kind: type) -> None:
    source = (kind * 3 * 2)((1, 0, 1), (0, 1, 1))
    for result in (nv.array(source), nv.asarray(source)):
        assert result.tolist() == [[1, 0, 1], [0, 1, 1]]
        assert result.dtype is type(source[0][0])


@pytest.mark.parametrize("letter", "?bBhHiIqQefd")
@pytest.mark.parametrize("order", "=S")
def test_numbers_of_every_type_and_layout(letter: str, order: str) -> None:
    numbers = np.arange(600) % (2 if letter == "?" else 100)
    for shape in ((600,), (200, 3), (3, 200), (100, 2, 3), (5, 4, 3, 10)):
        kind = np.dtype(letter).newbyteorder(order)
        source = numbers.reshape(shape).astype(kind)
        for view in (source, source[::-1], source.T, source[..., ::2], source[:0]):
            result = nv.array(view)
            assert result.shape == view.shape
            assert result.tolist() == view.tolist()


def test_a_shared_numpy_array_is_kept_and_keeps_its_rules() -> None:
    source = np.arange(12.0).reshape(4, 3)
    shared = nv.asarray(source)
    shared[1, 1] = 50
    assert source[1, 1] == 50
    locked = source[::2]
    locked.flags.writeable = False
    view = nv.asarray(locked)
    assert view.readonly and view.tolist() == locked.tolist()
    expected = source.tolist()
    del source, locked
    assert shared.tolist() == expected


@pytest.mark.parametrize("key", [slice(1, 3), (slice(None), 1), slice(None, None, -2)])
@pytest.mark.parametrize("value", [2.0, (3.0, 4.0, 5.0), "row", "same"])
def test_in_place_with_gaps_and_broadcasting(key: object, value: object) -> None:
    points, wanted = table(), np.array(table().tolist())
    if value == "row":
        value = nv.array([3.0, 4.0, 5.0])
    elif value == "same":
        value = points[key]
    if isinstance(key, tuple) and not isinstance(value, float):
        value = points[key][::-1]
    for change in (operator.iadd, operator.imul):
        # The value may be a view of the points themselves.
        other = np.array(value.tolist()) if isinstance(value, nv.nvarray) else value
        points[key] = change(points[key], value)
        wanted[key] = change(wanted[key], other)
    assert points.tolist() == wanted.tolist()


def test_a_warning_that_raises_leaves_the_array_alone() -> None:
    points = table()
    expected = points.tolist()
    with pytest.warns(RuntimeWarning):
        points[:, 1] /= 0.0
    points = table()
    with warnings.catch_warnings():
        warnings.simplefilter("error")
        with pytest.raises(RuntimeWarning):
            points[:, 1] /= 0.0
    assert points.tolist() == expected


def test_rows_of_numbers() -> None:
    assert nv.array([(1, 2), (3, 4)]).dtype is int
    assert nv.array([(1, 2), (3, 4.5)]).tolist() == [[1.0, 2.0], [3.0, 4.5]]
    assert nv.array([(1, 2)], dtype=float).dtype is float
    assert nv.array([(True, False)]).dtype is bool
    with pytest.raises(ValueError):
        nv.array([(1, 2), (3,)])
    with pytest.raises(OverflowError):
        nv.array([(1, 2), (3, 1 << 70)])


def test_cross_of_two_vectors_still_warns() -> None:
    assert nv.cross(nv.array([1.0, 2, 3]), nv.array([4.0, 5, 6])).tolist() == [
        -3,
        6,
        -3,
    ]
    with pytest.warns(RuntimeWarning):
        nv.cross(nv.array([float("inf"), 0.0, 0.0]), nv.array([0.0, 0.0, 1.0]))


class Labelled:
    """An object whose elements are found by label, like a pandas Series."""

    def __init__(self, values: np.ndarray, labels: list[int]) -> None:
        self.values, self.labels, self.shape = values, labels, values.shape

    def __getitem__(self, label: int) -> object:
        return self.values[self.labels.index(label)]

    def __len__(self) -> int:
        return len(self.values)

    def __array__(self, dtype: object = None, copy: bool | None = None) -> np.ndarray:
        return self.values


@pytest.mark.parametrize("dtype", [float, int, bool, "float32"])
def test_labelled_objects_keep_their_order(dtype: object) -> None:
    values = np.array([1, 2, 0], dtype=dtype)
    source = Labelled(values, [2, 1, 0])
    for convert in (nv.array, nv.asarray):
        assert convert(source).tolist() == values.tolist()
    assert np.shares_memory(np.asarray(nv.asarray(source)), values) == (
        dtype != "float32"
    )
    assert not np.shares_memory(np.asarray(nv.array(source)), values)


@pytest.mark.parametrize("name", ["iadd", "isub", "imul", "itruediv"])
@pytest.mark.parametrize("size", [1, 3, 12, 13, 128, 129])
def test_change_in_place_warns_and_answers(name: str, size: int) -> None:
    change = getattr(operator, name)
    for other in (1.5, 0.0, 1e308, np.nan, np.linspace(-2, 2, size)):
        ours, theirs = nv.full(size, 1.7e308), np.full(size, 1.7e308)
        with warnings.catch_warnings(record=True) as said:
            warnings.simplefilter("always")
            change(ours, nv.array(other) if isinstance(other, np.ndarray) else other)
        with warnings.catch_warnings(record=True) as expected:
            warnings.simplefilter("always")
            change(theirs, other)
        assert np.array_equal(np.asarray(ours), theirs, equal_nan=True)
        assert (
            {str(w.message).split()[0] for w in said}
            == {str(w.message).split()[0] for w in expected}
        )
