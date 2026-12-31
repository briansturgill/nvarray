"""Native loops and the plain loops they stand on give the same answers."""

import warnings
from typing import Any

import numpy as np
import pytest

import nvarray as nv

LENGTHS = [1, 2, 7, 8, 9, 15, 16, 17, 31, 32, 33, 64, 67, 128, 511, 512, 513, 1100]


def same(found: Any, expected: Any) -> None:
    """Compare values, NaN included, and the type."""
    found, expected = np.asarray(found), np.asarray(expected)
    assert found.dtype == expected.dtype
    np.testing.assert_array_equal(found, expected)


@pytest.mark.parametrize("name", ["argmax", "argmin"])
@pytest.mark.parametrize("kind", [float, int])
@pytest.mark.parametrize("size", LENGTHS)
def test_one_extreme_at_every_place(name: str, kind: type, size: int) -> None:
    """The one extreme is found wherever it is, packed, stepped and reversed."""
    for place in range(0, size, 1 if size < 130 else 37):
        values = np.zeros(size, kind)
        values[place] = 5 if name == "argmax" else -5
        stepped = nv.asarray(np.repeat(values, 2))[::2]
        assert getattr(nv, name)(nv.asarray(values)) == place
        assert getattr(nv, name)(stepped) == place
        assert getattr(nv, name)(nv.asarray(values)[::-1]) == size - 1 - place


@pytest.mark.parametrize("name", ["argmax", "argmin"])
@pytest.mark.parametrize("width", [1, 2, 3, 4, 5, 8, 9, 17, 130])
def test_extremes_down_columns(name: str, width: int) -> None:
    """Ties, NaN and steps, down columns that are taken together or one by one."""
    values = np.random.default_rng(width).integers(-9, 9, (150, 2 * width)) * 1.0
    values[70, :: width + 1] = np.nan
    for view in (values[:, :width], values[:, ::2], values[:, ::-2], values[::-1]):
        for kind in (float, int) if not np.isnan(view).any() else (float,):
            array = view.astype(kind)
            same(
                getattr(nv, name)(nv.asarray(array), axis=0),
                getattr(np, name)(array, axis=0),
            )
        same(
            getattr(nv, name)(nv.asarray(view, copy=False), axis=0),
            getattr(np, name)(view, axis=0),
        )


@pytest.mark.parametrize(
    "shape", [(40, 3), (6, 5, 9), (9, 300), (0, 4), (4, 0), (30, 1)]
)
@pytest.mark.parametrize("kind", [float, int, bool])
def test_where_with_a_repeated_mask(shape: tuple[int, ...], kind: type) -> None:
    """One mask for every row, and an array or a number on either side."""
    values = (np.arange(int(np.prod(shape))).reshape(shape) % 7 - 3).astype(kind)
    mask = np.arange(shape[-1]) % 3 == 0
    for test in (mask, mask * 2.5):
        for view in (values, np.asfortranarray(values), values[..., ::-1]):
            array, number = nv.asarray(view, copy=False), kind(1)
            same(
                nv.where(nv.asarray(test), array, number), np.where(test, view, number)
            )
            same(
                nv.where(nv.asarray(test), number, array), np.where(test, number, view)
            )


@pytest.mark.parametrize(
    "listed", [(1.5, -2.0, 0.0), [1, 2, 3], (1, 2.0, 3), (True, 2, 3)]
)
@pytest.mark.parametrize("name", ["add", "subtract", "multiply", "maximum", "less"])
def test_vector_beside_a_list(name: str, listed: Any) -> None:
    """A tuple or list counts as the array it would make."""
    for vector in (nv.array([1.0, 2.0, 3.0]), nv.array([1, 2, 3])):
        as_array = nv.array(listed)
        same(getattr(nv, name)(vector, listed), getattr(nv, name)(vector, as_array))
        same(getattr(nv, name)(listed, vector), getattr(nv, name)(as_array, vector))


LISTED = [
    *(
        (1.5, -2.0, 0.0),
        [1, 2, 3],
        (1, 2.0, 3),
        (True, 2, 3),
        (2.5, float("nan"), -0.0),
    ),
    *((7,), (0.5, 4.0), tuple(range(1, 17)), [0.5] * 16, [2.5] * 17, [[1, 2, 3]] * 2),
    *(2.5, 3, True, (2**62, 5, 6), (False, True, True)),
]
PAIRED = (
    "add subtract multiply divide floor_divide remainder power maximum fmin".split()
)
PAIRED += (
    "copysign hypot arctan2 logical_and logical_xor bitwise_and left_shift".split()
)


@pytest.mark.parametrize("name", PAIRED)
def test_two_lists(name: str) -> None:
    """Two tuples, lists or numbers count as the arrays they would make."""

    def answer(*values: Any) -> tuple[Any, list[str]]:
        with warnings.catch_warnings(record=True) as found:
            warnings.simplefilter("always")
            try:
                result = getattr(nv, name)(*values)
            except (TypeError, ValueError, OverflowError) as error:
                result = type(error), str(error)
        return result, [str(x.message) for x in found]

    def made(value: Any) -> Any:
        return nv.array(value) if isinstance(value, (tuple, list)) else value

    for left in LISTED:
        for right in LISTED:
            got, warned = answer(left, right)
            expected, expected_warnings = answer(made(left), made(right))
            assert type(got) is type(expected) and warned == expected_warnings
            if isinstance(got, nv.nvarray):
                same(got, expected)
            else:
                assert repr(got) == repr(expected)
    with pytest.raises(OverflowError):
        getattr(nv, name)((1, 2), (1, 2**64))


POINTS = [
    *(
        (3.0, 4.0, 12.0),
        (1.5, -2.0),
        (0, 2.5, 1),
        (2.5, 0),
        (0.0, -0.0, 0.0),
        (1, 2, 3),
    ),
    *((float("nan"), float("inf"), -1.0), (1e200, 1e-200, 1e200), (2**53 + 1, 0.5)),
    *((2**63 - 1, 1.0), (2**64, 1.0), (True, 2.5), (1.5,), (1.0, 2.0, 3.0, 4.0)),
]


@pytest.mark.parametrize(
    "name",
    [
        *("add", "subtract", "multiply", "divide", "dot", "cross", "distance"),
        *("squared_distance", "negative", "abs", "squared_length", "normalize"),
    ],
)
def test_points_in_tuples(name: str) -> None:
    """Points in tuples give what the same points in lists do, warnings too."""

    def answer(*values: Any) -> tuple[str, list[str]]:
        with warnings.catch_warnings(record=True) as found:
            warnings.simplefilter("always")
            try:
                result = getattr(nv, name)(*values)
            except (TypeError, ValueError, OverflowError) as error:
                result = error
        return repr(result), [str(x.message) for x in found]

    if name in ("negative", "abs", "squared_length", "normalize"):
        for point in POINTS:
            assert answer(point) == answer(list(point))
        return
    for left in POINTS:
        for right in POINTS:
            assert answer(left, right) == answer(list(left), list(right))


def test_vector_beside_a_list_that_does_not_fit() -> None:
    """Errors are the usual ones."""
    with pytest.raises(OverflowError):
        nv.array([1, 2]) + [1, 2**64]
    with pytest.raises(ValueError):
        nv.array([1.0, 2.0, 3.0]) + (1.0, 2.0)


@pytest.mark.parametrize("order", [1, 2])
def test_norm_of_whole_numbers(order: int) -> None:
    """Sums of ints are exact below 2**53, and careful above it."""
    for top in (9, 2**26, 2**62):
        values = np.random.default_rng(1).integers(-top, top, 1000)
        exact = sum(abs(x) ** order for x in values.astype(float).astype(object))
        expected = float(exact) if order == 1 else float(exact) ** 0.5
        assert nv.linalg.norm(nv.asarray(values), ord=order) == pytest.approx(
            expected, rel=3e-16
        )


@pytest.mark.parametrize("name", ["add", "divide", "less", "sqrt", "isnan", "negative"])
def test_long_runs(name: str) -> None:
    """Long packed runs give the same answers and warnings."""
    left, right = np.random.default_rng(2).normal(size=(2, 50_001))
    left, right[[7, 40_000]] = np.abs(left), 0.0
    inputs = (left, right) if name in ("add", "divide", "less") else (left,)
    arrays = [nv.asarray(x) for x in inputs]
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(*inputs)
    with warnings.catch_warnings(record=True) as found:
        warnings.simplefilter("always")
        result = getattr(nv, name)(*arrays)
    same(result, expected)
    assert len(found) == (name == "divide")


SPECIAL = [0.0, -0.0, 1.0, -1.0, np.nan, np.inf, -np.inf, 5e-324]


@pytest.mark.parametrize("name", ["maximum", "minimum", "fmax", "fmin"])
@pytest.mark.parametrize("step", [1, 2, -1, -3])
def test_extremes_with_steps(name: str, step: int) -> None:
    """Every pair of special values, at every place in a group."""
    left, right = np.meshgrid(SPECIAL, SPECIAL)
    for shift in range(5):
        a, b = (np.roll(np.tile(x.ravel(), 2), shift) for x in (left, right))
        views = [np.repeat(x, abs(step))[::step] for x in (a, b)]
        found = getattr(nv, name)(*(nv.asarray(x, copy=False) for x in views))
        same(found, getattr(np, name)(*views))
        if name in ("fmax", "fmin"):
            zero = (views[0] == 0) & (views[1] == 0)
            either = np.signbit(views[0][zero]), np.signbit(views[1][zero])
            sign = either[0] & either[1] if name == "fmax" else either[0] | either[1]
            np.testing.assert_array_equal(np.signbit(np.asarray(found)[zero]), sign)


@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize("width", [2, 3, 7, 8, 9, 16, 23, 24])
def test_logical_with_a_column_and_a_row(name: str, width: int) -> None:
    """Nothing is written past the last row, whichever side the column is on."""
    column = np.random.default_rng(width).integers(-1, 2, (40, 1))
    row = np.arange(width) % 3 * 1.5
    for rows in (1, 8, 9, 40):
        for pair in ((column[:rows], row), (row, column[:rows])):
            arrays = [nv.asarray(x) for x in pair]
            expected = getattr(np, name)(*pair)
            same(getattr(nv, name)(*arrays), expected)
            room = nv.ones((rows + 2, width + 1), dtype=bool)
            getattr(nv, name)(*arrays, out=room[1:-1, 1:])
            same(room[1:-1, 1:], expected)
            assert room[0].all() and room[-1].all() and room[:, 0].all()


@pytest.mark.parametrize("name", ["floor_divide", "remainder"])
def test_whole_number_division(name: str) -> None:
    """Every pair of awkward ints, with the answers of Python."""
    low, high = -(2**63), 2**63 - 1
    awkward = [0, 1, -1, 2, -2, 3, -3, 7, 2**50, -(2**53) - 1, high, low, low + 1]
    left, right = (x.ravel() for x in np.meshgrid(awkward, awkward))
    with warnings.catch_warnings():
        warnings.simplefilter("ignore")
        found = getattr(nv, name)(nv.asarray(left), nv.asarray(right)).tolist()
    for a, b, answer in zip(left.tolist(), right.tolist(), found):
        expected = 0 if b == 0 else a // b if name == "floor_divide" else a % b
        assert answer == (expected + 2**63) % 2**64 - 2**63


@pytest.mark.parametrize("size", [1, 2, 31, 33, 100, 1000])
def test_searching_near_the_last_place(size: int) -> None:
    """Queries in order, backward, in clumps and at random, with ties and NaN."""
    random = np.random.default_rng(size)
    data = np.sort(random.integers(0, size, size)) * 1.0
    queries = np.linspace(-2, size + 1, 500)
    clumps = np.sort(random.integers(0, size, 500).reshape(50, 10)).ravel() * 1.0
    clumps[::37] = np.nan
    points = np.arange(size) * 1.0
    for each in (queries, queries[::-1], random.permutation(queries), clumps):
        for side in ("left", "right"):
            found = nv.searchsorted(nv.asarray(data), nv.asarray(each), side=side)
            same(found, np.searchsorted(data, each, side=side))
        found = nv.interp(nv.asarray(each), nv.asarray(points), nv.asarray(data))
        np.testing.assert_allclose(found, np.interp(each, points, data), rtol=1e-14)


@pytest.mark.parametrize("width", [1, 3, 7, 8, 9, 15, 16, 17, 23, 24, 47, 48, 65])
def test_joining_short_rows(width: int) -> None:
    """Rows of any length and step, and true bytes from elsewhere that aren't 1."""
    raw = np.random.default_rng(width).integers(0, 256, (30, 3 * width), np.uint8)
    raw[raw < 99] = 0
    bools = raw.view(bool)
    for kind, values in ((bool, raw != 0), (float, raw * 1.0), (int, raw.astype(int))):
        for part in (slice(width), slice(None, None, 3), slice(None, None, -3)):
            source = bools if kind is bool else values
            array = nv.asarray(source[:, part], copy=False)
            expected = np.concatenate([values[:, part]] * 2, axis=1)
            found = np.asarray(nv.concatenate([array, array], axis=1))
            same(found, expected)
            if kind is bool:
                assert found.view(np.uint8).max() <= 1
