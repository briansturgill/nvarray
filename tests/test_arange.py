"""Public range semantics, including the boundaries between typed fills."""

import math

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize(
    "arange", [nv.arange, nv.creation.arange], ids=["package", "creation"]
)
@pytest.mark.parametrize(
    "size", [-1, 0, 1, 2, 3, 31, 32, 33, 576, 1023, 1024, 1025, 10000, 131072]
)
@pytest.mark.parametrize("dtype", [None, int, float, "int64", "float64"])
def test_arange_stop(arange, size, dtype):
    actual = arange(size, dtype=dtype)
    expected = np.arange(size, dtype=dtype)
    np.testing.assert_array_equal(np.asarray(actual), expected, strict=True)
    if actual.size:
        actual[0] = 7
        assert arange(size, dtype=dtype)[0] == 0


@pytest.mark.parametrize(
    "arange", [nv.arange, nv.creation.arange], ids=["package", "creation"]
)
@pytest.mark.parametrize("dtype", [None, float, "float", "float64", int, bool])
@pytest.mark.parametrize(
    "start,stop,step",
    [
        (0, 2, 0.6),
        (0.1, 2.5, 0.1),
        (-1.0, 1.0, 0.3),
        (0.5, 4098.0, 0.25),
        (10, -3000, -3),
        (-0.0, -5.0, -1),
        (-0.0, -5.0, -1.0),
        (1.5, 4.5, 0.5),
        (-3.25, 3.25, 1),
        (0, -1, 2),
        (1, 1, 1),
        (2**53 + 1, 2**53 + 17, 3),
        (-(2**53) - 1, -(2**53) - 17, -3),
        (2**62, -(2**62) - 1, -(2**62)),
        (2**63 - 3, 2**63, 1),
        (1, 4.5, 1),
        (-3, 4, 2),
        (0, 2, 2**80),
        (0.0, 2.0, 2**80),
    ],
)
def test_arange_step_and_cast(arange, dtype, start, stop, step):
    result = arange(start=start, stop=stop, step=step, dtype=dtype)
    default = int if all(type(x) is int for x in (start, stop, step)) else float
    kind = np.dtype(dtype or default)
    n = max(0, math.ceil((stop - start) / step))
    values = [start + i * step for i in range(n)]
    if values and type(step) is int:
        values[0] = start
    expected = np.asarray(values, dtype=kind)
    assert result.shape == (n,)
    assert np.dtype(result.dtype) == kind
    assert result.tobytes() == expected.tobytes()


@pytest.mark.parametrize("stop", [0, 1, 2, 3, 33, 1025])
def test_arange_boolean(stop):
    actual = nv.arange(stop, dtype=bool)
    assert actual.dtype is bool
    np.testing.assert_array_equal(actual, np.arange(stop).astype(bool))


@pytest.mark.parametrize(
    "arange", [nv.arange, nv.creation.arange], ids=["package", "creation"]
)
def test_arange_defaults_and_errors(arange):
    np.testing.assert_array_equal(np.asarray(arange(5)), np.arange(5), strict=True)
    np.testing.assert_array_equal(np.asarray(arange(5.0)), np.arange(5.0), strict=True)
    np.testing.assert_array_equal(np.asarray(arange(-1, 1, dtype=bool)), [True, False])
    with pytest.raises(TypeError):
        arange()
    with pytest.raises(TypeError):
        arange(5, dtype="complex")
    with pytest.raises(ZeroDivisionError):
        arange(1, 2, 0)
    with pytest.raises(ValueError):
        arange(float("nan"))
    with pytest.raises(OverflowError):
        arange(float("inf"))
    with pytest.raises(OverflowError):
        arange(2**63, 2**63 + 1, dtype=int)
    with pytest.raises(TypeError):
        arange(1, stop="invalid")
