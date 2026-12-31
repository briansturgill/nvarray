"""Bools and numbers don't mix: not when storing, and not when building an array."""

import nvarray as nv
import numpy as np
import pytest

STORE = "holds bools|hold bools|mix"
MIX = "don't mix"


def keys(size: int) -> list:
    """Ways to say which elements of a vector to store in."""
    some = [i % 3 == 0 for i in range(size)]
    return [
        0,
        -1,
        slice(None),
        slice(1, 3),
        slice(None, None, -2),
        slice(0, 0),
        [0, 2],
        nv.array([0, 2]),
        nv.array(some),
        nv.zeros(size, dtype=bool),
        ...,
        None,
    ]


def refused(a: nv.nvarray, key: object, value: object) -> None:
    """Storing raises, and the array stays as it was."""
    before = a.tolist()
    with pytest.raises(TypeError, match=STORE):
        a[key] = value
    assert a.tolist() == before


@pytest.mark.parametrize("size", [3, 40])
def test_numbers_in_a_bool_array(size: int) -> None:
    """One number, a list or an array of them, wherever they go."""
    mask = nv.array([i % 2 == 0 for i in range(size)])
    for key in keys(size):
        for number in (0, 1, 5, 0.5, float("nan")):
            refused(mask, key, number)
        if type(key) is int:
            continue
        count = mask[key].size
        for dtype in (int, float):
            refused(mask, key, nv.ones(1, dtype=dtype))
            if count:
                refused(mask, key, nv.ones(mask[key].shape, dtype=dtype))
                refused(mask, key, nv.ones(mask[key].shape, dtype=dtype).tolist())


@pytest.mark.parametrize("size", [3, 40])
def test_only_bools_in_a_bool_array(size: int) -> None:
    """None, a set or a range has a truth, but it isn't a bool."""
    mask = nv.array([i % 2 == 0 for i in range(size)])
    for key in keys(size):
        for thing in (None, {}, {1}, range(2), 1j, object(), [None], [True, None]):
            refused(mask, key, thing)
    for thing in ([], (), [False], [[True]], nv.array([True])):
        refused(mask, 0, thing)
    rows = nv.zeros((2, size), dtype=bool)
    rows[:] = [mask.tolist(), (~mask).tolist()]
    assert rows.tolist() == [mask.tolist(), (~mask).tolist()]
    refused(rows, slice(None), [[True] * size, [None] * size])
    for values in ((True, False), (True, False, True)):
        rows = nv.zeros((2, len(values)), dtype=bool)
        rows[1] = values
        assert rows.tolist() == [[False] * len(values), list(values)]
        refused(rows, 1, (*values[1:], None))
        refused(rows, (0, 0), values)


@pytest.mark.parametrize("dtype", [float, int])
@pytest.mark.parametrize("size", [3, 40])
def test_bools_in_an_array_of_numbers(size: int, dtype: type) -> None:
    """One bool, a list or an array of them, wherever they go."""
    a = nv.arange(size, dtype=dtype)
    for key in keys(size):
        refused(a, key, True)
        refused(a, key, False)
        if type(key) is int:
            continue
        count = a[key].size
        refused(a, key, nv.ones(1, dtype=bool))
        if count:
            refused(a, key, nv.ones(a[key].shape, dtype=bool))
            refused(a, key, nv.ones(a[key].shape, dtype=bool).tolist())
        if count > 1 and a[key].ndim == 1:
            refused(a, key, [True] + [1] * (count - 1))
            refused(a, key, (*[1.5] * (count - 1), False))


def test_more_dimensions() -> None:
    """An element, a row, a column and a block."""
    for a, wrong in (
        (nv.zeros((3, 4)), True),
        (nv.zeros((3, 4), dtype=int), False),
        (nv.zeros((3, 4), dtype=bool), 1),
        (nv.zeros((3, 4), dtype=bool), 1.5),
    ):
        for key in (
            (1, 2),
            1,
            (slice(None), 1),
            (slice(0, 2), slice(1, 3)),
            ([0, 1], [1, 2]),
        ):
            refused(a, key, wrong)
        refused(a, 1, [wrong] * 4)
        refused(a, slice(None), [[wrong] * 4] * 3)
        refused(a, slice(None), nv.array([[wrong] * 4] * 3))
    a = nv.zeros((2, 3, 4))
    refused(a, (1, 2, 3), True)
    refused(a, (1, 2), [True, 1.0, 2.0, 3.0])


def test_building() -> None:
    """Lists, joined arrays and `where` have one kind of thing in them."""
    mask, x, k = nv.array([True, False]), nv.array([1.5, 2.5]), nv.array([1, 2])
    for values in (
        [True, 2],
        [2, True],
        [1.5, False],
        (0.5, 1, True),
        [[True, False], [1, 2]],
        [[1.5, 2.5], [1.5, True]],
        [1] * 50 + [True],
    ):
        for function in (nv.array, nv.asarray, nv.atleast_1d):
            with pytest.raises(TypeError, match=MIX):
                function(values)
        with pytest.raises(TypeError, match=MIX):
            nv.full(3, values)
    for numbers in (x, k, [1, 2]):
        for pair in ((mask, numbers), (numbers, mask), (numbers, numbers, mask)):
            for function in (
                nv.concatenate,
                nv.stack,
                nv.hstack,
                nv.vstack,
                nv.column_stack,
            ):
                with pytest.raises(TypeError, match=MIX):
                    function(pair)
    with pytest.raises(TypeError, match=MIX):
        nv.concatenate([mask, x], out=nv.zeros(4))
    for one, other in (
        (x, True),
        (False, x),
        (k, mask),
        (mask, 1),
        (1, True),
        (0.5, mask),
    ):
        with pytest.raises(TypeError, match=MIX):
            nv.where(mask, one, other)
    for a, value in (
        (x, True),
        (k, False),
        (x, mask),
        (mask, 1),
        (mask, 0.5),
        (mask, k),
    ):
        with pytest.raises(TypeError, match=STORE):
            nv.full_like(a, value)


def test_what_is_still_fine() -> None:
    """A named type converts, the same kind goes in, and a mask chooses."""
    x, mask = nv.array([1.5, 2.5, 3.5]), nv.array([True, False, True])
    assert nv.array([0, 5], dtype=bool).tolist() == [False, True]
    assert nv.array([True, 2], dtype=float).tolist() == [1.0, 2.0]
    assert nv.array([[True, 2], [3, False]], dtype=int).tolist() == [[1, 2], [3, 0]]
    assert nv.full(3, 1, dtype=bool).tolist() == [True] * 3
    assert nv.full(3, True, dtype=float).tolist() == [1.0] * 3
    assert nv.full(3, mask, dtype=float).tolist() == [1.0, 0.0, 1.0]
    assert nv.full((2, 2), [True, 2], dtype=int).tolist() == [[1, 2]] * 2
    assert nv.full_like(x, True, dtype=float).tolist() == [1.0] * 3
    assert nv.fromiter([0, True, 2.5], dtype=bool).tolist() == [False, True, True]
    assert nv.concatenate([mask, x], dtype=float).tolist() == [1, 0, 1, 1.5, 2.5, 3.5]
    assert nv.where(mask, x, 0).tolist() == [1.5, 0.0, 3.5]
    assert nv.where(mask, False, mask).tolist() == [False] * 3
    x[mask] = 0
    assert x.tolist() == [0.0, 2.5, 0.0]
    x[1:] = [1, 2.5]
    x[0] = 7
    assert x.tolist() == [7.0, 1.0, 2.5]
    mask[0] = False
    mask[1:] = [True, False]
    mask[[2]] = [True]
    mask[:] = mask[::-1]
    mask[x > 5] = True
    assert mask.tolist() == [True, True, False]
    mask[1] = x[1] > 5
    mask[:0] = []
    x[:0] = []
    x[:] = mask.astype(float)
    assert x.tolist() == [1.0, 0.0, 0.0]
    np.testing.assert_array_equal(nv.array([], dtype=bool), np.array([], dtype=bool))
