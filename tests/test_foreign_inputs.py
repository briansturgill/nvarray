"""NumPy's types and other libraries' buffers come in only where they are asked for."""

import array as arrays
import operator
from decimal import Decimal
from fractions import Fraction

import numpy as np
import pytest

import nvarray as nv

SQUARE = [[1.0, 2.0], [3.0, 5.0]]
ONE = "add subtract multiply divide true_divide floor_divide remainder mod power pow"
ONE += " divmod arctan2 hypot copysign maximum minimum fmax fmin equal not_equal less"
ONE += " less_equal greater greater_equal logical_and logical_or logical_xor allclose"
ONE += " isclose array_equal array_equiv dot inner matmul outer vecdot cross distance"
ONE += " squared_distance"
TWO_ARRAYS = ONE.split()
WHOLE = "bitwise_and bitwise_or bitwise_xor left_shift right_shift".split()
ONE = (
    "abs absolute arccos arcsin arcsinh arctan ceil cos deg2rad degrees exp expm1 fabs"
)
ONE += " floor log log10 log1p log2 negative positive rad2deg radians rint round around"
ONE += " sign sin sinh sqrt square tan trunc isfinite isinf isnan isneginf isposinf"
ONE += " signbit logical_not all any amax amin argmax argmin argsort sort argwhere"
ONE += " count_nonzero cumprod cumsum nansum nanmin nanmax mean prod ptp std sum var"
ONE += " determinant normalize squared_length unique nonzero flatnonzero"
ONE += " copy ascontiguousarray atleast_1d atleast_2d broadcast_arrays diag diagflat"
ONE += " diagonal fliplr flip squeeze trace transpose empty_like ones_like zeros_like"
ONE += " meshgrid ix_ ndim shape size result_type diff"
ONE_ARRAY = ONE.split()


def foreign_arrays(values: list, dtype: type = float) -> list:
    data = np.array(values, dtype=dtype)
    flat = arrays.array("d" if dtype is float else "q", data.ravel().tolist())
    return [data, data[::-1], data.astype("f4"), memoryview(data), flat, data[()]]


def foreign_numbers() -> list:
    return [np.float64(2.0), np.int64(2), np.bool_(True), np.float32(2.0), np.array(2)]


FOREIGN = foreign_arrays(SQUARE) + foreign_numbers()
NUMBERS = foreign_numbers()


def refused(call, *values, **options) -> None:
    with pytest.raises(TypeError, match="asarray|takes Python numbers"):
        call(*values, **options)


@pytest.mark.parametrize("name", TWO_ARRAYS + WHOLE)
def test_functions_of_two_arrays(name):
    call = getattr(nv, name)
    a = nv.array(SQUARE, dtype=int if name in WHOLE else float)
    if name in ("cross", "distance", "squared_distance"):
        a = a[0]
    call(a, a)
    for other in FOREIGN:
        refused(call, a, other)
        refused(call, other, a)
        refused(call, other, other)


@pytest.mark.parametrize("name", ONE_ARRAY)
def test_functions_of_one_array(name):
    for other in FOREIGN:
        refused(getattr(nv, name), other)


@pytest.mark.parametrize("name", ["stack", "concatenate", "hstack", "vstack"])
def test_joining(name):
    a = nv.array([1.0, 2.0])
    for other in foreign_arrays([1.0, 2.0]) + NUMBERS:
        refused(getattr(nv, name), [a, other])
        refused(getattr(nv, name), [other, other])
        refused(nv.column_stack, [a, other])


def test_other_functions():
    v = nv.array([1.0, 2.0])
    for other in foreign_arrays([1.0, 2.0]) + NUMBERS:
        for call in (
            lambda: nv.linalg.norm(other),
            lambda: nv.linalg.det(other),
            lambda: nv.coplanar(other),
            lambda: nv.where(other, v, v),
            lambda: nv.where(v > 1, other, v),
            lambda: nv.where(v > 1, v, other),
            lambda: nv.where(True, 1.0, other),
            lambda: nv.where(other),
            lambda: nv.clip(other, 0, 1),
            lambda: nv.clip(v, other, 5),
            lambda: nv.clip(v, 0, other),
            lambda: nv.clip(v, min=other),
            lambda: nv.interp(other, v, v),
            lambda: nv.interp(v, other, v),
            lambda: nv.interp(v, v, other),
            lambda: nv.searchsorted(other, v),
            lambda: nv.searchsorted(v, other),
            lambda: nv.take(other, 0),
            lambda: nv.bincount(other),
            lambda: nv.bincount([0, 1], weights=other),
            lambda: nv.diff(v, prepend=other),
            lambda: nv.diff(v, append=other),
            lambda: nv.full(2, other),
            lambda: nv.full_like(v, other),
            lambda: nv.full_like(other, 1.0),
            lambda: nv.linspace(other, 1.0, 3),
            lambda: nv.linspace(0.0, other, 3),
            lambda: nv.reshape(other, (1, -1)),
            lambda: nv.reshape(other, (1, -1), copy=False),
            lambda: nv.repeat(other, 2),
            lambda: nv.roll(other, 1),
            lambda: nv.rollaxis(other, axis=0),
            lambda: nv.moveaxis(other, 0, 0),
            lambda: nv.tile(other, 2),
            lambda: nv.expand_dims(other, axis=0),
            lambda: nv.broadcast_to(other, (2, 2)),
            lambda: nv.split(other, 2),
            lambda: nv.array_split(other, 2),
            lambda: nv.zeros_like(other, shape=3),
            lambda: nv.zeros_like(other, dtype=float, shape=3),
            lambda: nv.ones_like(other, dtype=float, shape=3),
            lambda: nv.empty_like(other, dtype=float, shape=3),
            lambda: nv.full_like(other, 1.0, dtype=float, shape=3),
        ):
            refused(call)
    refused(nv.normalize, [1.0, np.float64(1.0)])


def test_numbers_that_are_not_arrays():
    v = nv.array([1.0, 2.0])
    for other in NUMBERS:
        for call in (
            lambda: nv.arange(other),
            lambda: nv.arange(0, other),
            lambda: nv.arange(0, 1, other),
            lambda: nv.isclose(v, v, rtol=other),
            lambda: nv.isclose(v, v, atol=other),
            lambda: nv.allclose(v, v, rtol=other),
            lambda: nv.interp(v, v, v, left=other),
            lambda: nv.interp(v, v, v, right=other),
            lambda: nv.interp(v, v, v, period=other),
            lambda: nv.random.uniform(other, 3.0),
            lambda: nv.random.uniform(0.0, other),
            lambda: nv.linalg.norm(v, ord=other),
            lambda: nv.std(v, ddof=other),
            lambda: nv.var(v, correction=other),
            lambda: nv.fromiter([other], dtype=float),
            lambda: nv.fromiter([other], dtype=int, count=1),
            lambda: nv.fromiter([other], dtype=bool),
        ):
            refused(call)
    for other in NUMBERS[:-1]:
        refused(nv.random.seed, other)


OPERATORS = "add sub mul truediv floordiv mod pow lt le eq ne gt ge matmul".split()
CHANGES = "iadd isub imul itruediv ifloordiv imod ipow".split()


@pytest.mark.parametrize("name", OPERATORS + CHANGES)
def test_operators(name):
    a = nv.array(SQUARE)
    before = a.tolist()
    for other in FOREIGN:
        refused(getattr(operator, name), a, other)
        refused(getattr(operator, name), a, [other, other])
        refused(getattr(operator, name), a, (1.0, np.float64(2.0)))
    assert a.tolist() == before


@pytest.mark.parametrize("name", "and_ or_ xor lshift rshift iand ior ixor".split())
def test_whole_number_operators(name):
    a = nv.array([1, 2])
    for other in foreign_arrays([1, 2], int) + NUMBERS:
        refused(getattr(operator, name), a, other)
    assert a.tolist() == [1, 2]


@pytest.mark.parametrize("dtype", [float, int, bool])
def test_assignment(dtype):
    a = nv.array(SQUARE, dtype=dtype)
    before = a.tolist()
    keys = [(0, 0), 0, slice(None), (slice(None), 1), [0, 1], a == a, ...]
    for other in FOREIGN:
        for key in keys:
            refused(a.__setitem__, key, other)
        refused(a.__setitem__, 0, [other, other])
        refused(a.__setitem__, 0, (dtype(1), other))
        refused(a.__setitem__, [0, 1], [other, other])
        refused(a[0].__setitem__, 0, other)
        refused(a.__contains__, other)
    assert a.tolist() == before


def test_buffers_as_indices():
    a = nv.array([1.0, 2.0, 3.0])
    for other in foreign_arrays([0, 1], int)[:-1]:
        for key in (other, (other,), (..., other)):
            refused(a.__getitem__, key)
            refused(a.__setitem__, key, 1.0)


@pytest.mark.parametrize("make", [nv.array, nv.asarray])
def test_array_and_asarray_take_buffers_but_not_numpy_numbers(make):
    for other in foreign_arrays(SQUARE):
        assert isinstance(make(other), nv.nvarray)
    assert make(np.array(2.5)) == 2.5 and type(make(np.array(2.5))) is float
    assert make(np.array([1, 2.5], dtype=object)).tolist() == [1.0, 2.5]
    for other in NUMBERS[:-1]:
        for dtype in (None, float, int, bool):
            refused(make, other, dtype=dtype)
            refused(make, [other], dtype=dtype)
            refused(make, (1.0, other), dtype=dtype)
            refused(make, [[1, 2], [3, other]], dtype=dtype)
            refused(make, [1.0] * 20 + [other], dtype=dtype)
    refused(make, [np.array([1.0]), np.array([2.0])])


def test_python_numbers_still_work():
    a = nv.array([1.0, 2.0])
    assert (a + 1).tolist() == (a + (1, 1)).tolist() == (a + [1.0, 1]).tolist()
    assert (a * Fraction(1, 2)).tolist() == (a * Decimal("0.5")).tolist() == [0.5, 1.0]
    a[0] = Fraction(1, 2)
    assert a.tolist() == [0.5, 2.0]
    assert float(np.float64(2.5)) * a[1] == 5.0
