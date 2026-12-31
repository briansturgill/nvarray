"""Bools take boolean operators and comparisons, and nothing else."""

import operator

import nvarray as nv
import numpy as np
import pytest
from bool_rule import FUNCTIONS

MASK = [True, False, True]
OTHER = [False, False, True]
MATH = [
    operator.add,
    operator.sub,
    operator.mul,
    operator.truediv,
    operator.floordiv,
    operator.mod,
    operator.pow,
    divmod,
    operator.lshift,
    operator.rshift,
]
BITS = [operator.and_, operator.or_, operator.xor]
INPLACE = [
    operator.iadd,
    operator.isub,
    operator.imul,
    operator.itruediv,
    operator.ifloordiv,
    operator.imod,
    operator.ipow,
    operator.ilshift,
    operator.irshift,
]
INPLACE_BITS = [operator.iand, operator.ior, operator.ixor]
NUMBERS = [2, 2.5, [1, 2, 3], [1.5, 2.5, 3.5]]
PAIRS = (
    "add subtract multiply divide true_divide floor_divide remainder mod power pow "
    "divmod left_shift right_shift maximum minimum fmax fmin copysign hypot arctan2 squared_distance "
    "distance cross"
).split()


def arrays(values: object) -> object:
    """An array of a list, or the number itself."""
    return nv.array(values) if isinstance(values, list) else values


@pytest.mark.parametrize("operation", MATH)
@pytest.mark.parametrize("other", [True, OTHER, *NUMBERS], ids=str)
def test_math_operators_refuse_bools(operation: object, other: object) -> None:
    """On either side, with bools or numbers."""
    mask = nv.array(MASK)
    with pytest.raises(TypeError, match="bools|bitwise"):
        operation(mask, arrays(other))
    with pytest.raises(TypeError, match="bools|bitwise"):
        operation(arrays(other), mask)


@pytest.mark.parametrize("operation", MATH + BITS)
@pytest.mark.parametrize("scalar", [True, False])
@pytest.mark.parametrize("values", [[1, 2, 3], [1.5, 2.5, 3.5], []], ids=str)
def test_one_bool_follows_the_rule(
    operation: object, scalar: bool, values: list
) -> None:
    """A single True or False is refused beside numbers, even when there are none."""
    for args in ((nv.array(values), scalar), (scalar, nv.array(values))):
        with pytest.raises(TypeError, match="bools"):
            operation(*args)


@pytest.mark.parametrize("operation", BITS)
def test_boolean_operators(operation: object) -> None:
    """Two bools give bools; a bool and a number are refused."""
    mask, other = nv.array(MASK), nv.array(OTHER)
    result = operation(mask, other)
    assert result.dtype is bool
    np.testing.assert_array_equal(result, operation(np.array(MASK), np.array(OTHER)))
    for scalar in (True, False):
        expected = operation(np.array(MASK), scalar)
        np.testing.assert_array_equal(operation(mask, scalar), expected)
        np.testing.assert_array_equal(operation(scalar, mask), expected)
    for number in NUMBERS:
        with pytest.raises(TypeError, match="logical_and"):
            operation(mask, arrays(number))
        with pytest.raises(TypeError, match="logical_and"):
            operation(arrays(number), mask)


@pytest.mark.parametrize("operation", INPLACE + INPLACE_BITS)
@pytest.mark.parametrize("shape", [(3,), (2, 3), (300, 3)])
def test_inplace_operators_refuse_and_leave_the_array(
    operation: object, shape: tuple
) -> None:
    """Neither array changes when a bool meets a number, in any layout."""
    mask = np.resize(MASK, shape)
    for numbers in (np.ones(shape), np.ones(shape, dtype=int)):
        for step in (1, -1):
            for left, right in (
                (mask, numbers),
                (numbers, mask),
                (numbers, True),
                (mask, 1),
            ):
                a = nv.array(left)[..., ::step]
                before = a.tolist()
                b = nv.array(right) if isinstance(right, np.ndarray) else right
                with pytest.raises(TypeError):
                    operation(a, b)
                assert a.tolist() == before
    if operation in INPLACE:
        a = nv.array(mask)
        with pytest.raises(TypeError, match="bools"):
            operation(a, a.copy())
        assert a.tolist() == mask.tolist()


@pytest.mark.parametrize("name", sorted(set(FUNCTIONS) - {"clip", *PAIRS}))
def test_functions_refuse_bools(name: str) -> None:
    """Arrays, lists and, where one number will do, a single bool."""
    function = getattr(nv, name, None)
    if function is None:
        pytest.skip("only a method, or another name")
    for value in (nv.array(MASK), nv.array([MASK, OTHER])[:, ::-1], MASK):
        if name == "normalize" and np.ndim(value) == 2:
            continue
        with pytest.raises(TypeError, match="bools"):
            function(value)
    if name != "normalize":
        with pytest.raises(TypeError, match="bools"):
            function(True)


@pytest.mark.parametrize("name", PAIRS)
def test_functions_of_two_refuse_bools(name: str) -> None:
    """A bool on either side, and `out` stays as it was."""
    function = getattr(nv, name)
    for other in (OTHER, [1, 2, 3], [1.5, 2.5, 3.5]):
        for args in ((MASK, other), (other, MASK)):
            with pytest.raises(TypeError, match="bools"):
                function(*(nv.array(x) for x in args))
            with pytest.raises(TypeError, match="bools"):
                function(*args)
    if name not in ("divmod", "squared_distance", "distance", "cross"):
        out = nv.full(3, 7.0)
        with pytest.raises(TypeError, match="bools"):
            function(nv.array(MASK), nv.ones(3), out=out)
        assert out.tolist() == [7.0, 7.0, 7.0]


def test_clip_refuses_bools() -> None:
    """As the values, and as either bound."""
    for args in (
        (MASK, 0, 1),
        ([1, 2], True, 3),
        ([1, 2], 0, True),
        ([1.5], None, True),
    ):
        with pytest.raises(TypeError, match="bools"):
            nv.clip(*args)


def test_what_bools_still_do() -> None:
    """Counting, comparing, choosing and moving."""
    mask, x = nv.array(MASK), nv.array([1.5, 2.5, 3.5])
    raw, y = np.array(MASK), np.array([1.5, 2.5, 3.5])
    for name in (
        "sum mean count_nonzero any all cumsum argmax argmin nansum sort unique diff "
        "bincount isfinite isnan logical_not invert flatnonzero"
    ).split():
        np.testing.assert_array_equal(getattr(nv, name)(mask), getattr(np, name)(raw))
    for operation in (
        operator.lt,
        operator.le,
        operator.eq,
        operator.ne,
        operator.gt,
        operator.ge,
    ):
        for other, reference in ((x, y), (1, 1), (0.5, 0.5), (True, True), (mask, raw)):
            np.testing.assert_array_equal(
                operation(mask, other), operation(raw, reference)
            )
    for name in ("logical_and", "logical_or", "logical_xor"):
        np.testing.assert_array_equal(
            getattr(nv, name)(mask, x), getattr(np, name)(raw, y)
        )
    assert x[mask].tolist() == [1.5, 3.5]
    assert nv.where(mask, x, 0.0).tolist() == [1.5, 0.0, 3.5]
    assert (mask.astype(int) + 1).tolist() == [2, 1, 2]
    assert nv.unique(nv.array([True, True])).tolist() == [True]
    assert nv.unique(nv.array([False])).tolist() == [False]
    assert nv.unique(nv.array([], dtype=bool)).tolist() == []
