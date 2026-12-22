"""Exercise scalar kernels with stepped outputs and singleton inner axes."""

import warnings

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("rank", [2, 3, 4])
@pytest.mark.parametrize("reverse_source", [False, True])
@pytest.mark.parametrize("reverse_operands", [False, True])
def test_scalar_stepped_output_and_singleton_axes(
    dtype, rank, reverse_source, reverse_operands
):
    shape = (4, 9) + (1,) * (rank - 2)
    raw = (np.arange(np.prod(shape)).reshape(shape) + 1).astype(dtype)
    source = nv.asarray(raw, copy=True)
    selection = (
        slice(None, None, -1 if reverse_source else 1),
        slice(None, None, -2 if reverse_source else 2),
    )
    data, source = raw[selection], source[selection]
    ops = (
        ("add", "subtract", "multiply", "divide")
        if dtype is float
        else ("add", "subtract", "multiply")
    )
    for name in ops:
        backing = nv.full(
            (data.shape[0], 2 * data.shape[1], *data.shape[2:]), 61, dtype=dtype
        )
        target = backing[:, ::2]
        native_args = (2, source) if reverse_operands else (source, 2)
        reference_args = (2, data) if reverse_operands else (data, 2)
        actual = getattr(nv, name)(*native_args, out=target)
        assert actual is target
        np.testing.assert_allclose(
            actual, getattr(np, name)(*reference_args), strict=True
        )
        np.testing.assert_array_equal(np.asarray(backing)[:, 1::2], 61)
        np.testing.assert_array_equal(source, data, strict=True)


@pytest.mark.parametrize("scalar", [0.0, float("inf"), float("nan"), 2.0])
@pytest.mark.parametrize("reverse", [False, True])
def test_scalar_division_exceptional_stepped_output(scalar, reverse):
    raw = np.resize(np.array([0.0, 1.0, -0.0, -1.0, np.inf, np.nan, 2.0]), (5, 14, 1))
    source = nv.asarray(raw, copy=True)[:, ::2]
    data = raw[:, ::2]
    backing = nv.full((5, 14, 1), 61.0)
    target = backing[:, ::2]
    native_args = (scalar, source) if reverse else (source, scalar)
    reference_args = (scalar, data) if reverse else (data, scalar)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        assert nv.divide(*native_args, out=target) is target
    with np.errstate(divide="ignore", invalid="ignore"):
        expected = np.divide(*reference_args)
    np.testing.assert_allclose(target, expected, strict=True, equal_nan=True)
    np.testing.assert_array_equal(np.asarray(backing)[:, 1::2], 61.0)


class AxisIndex:
    def __init__(self, axis):
        self.axis = axis

    def __index__(self):
        return self.axis


@pytest.mark.parametrize("rank", [1, 2, 3])
def test_stack_python_index_axis(rank):
    first = np.arange(3**rank, dtype=np.int64).reshape((3,) * rank)
    second = first + 1
    a, b = nv.asarray(first, copy=True), nv.asarray(second, copy=True)
    for axis in range(rank + 1):
        actual = nv.stack((a, b), axis=AxisIndex(axis))
        np.testing.assert_array_equal(
            actual, np.stack((first, second), axis=axis), strict=True
        )


def test_membership_python_equality_fallback():
    class IntSubclass(int):
        pass

    for dtype in (float, int, bool):
        source = nv.asarray([0, 1, 0], dtype=dtype)[::-1]
        assert IntSubclass(1) in source
        assert IntSubclass(2) not in source
        assert "missing" not in source


@pytest.mark.parametrize("dtype", (float, int, bool))
def test_empty_reductions_python_index_axis(dtype):
    source = nv.empty((0,), dtype=dtype)
    result = nv.sum(source, axis=AxisIndex(0), keepdims=True)
    expected = np.sum(np.empty((0,), dtype=dtype), axis=0, keepdims=True)
    np.testing.assert_array_equal(result, expected, strict=True)
    with pytest.warns(RuntimeWarning, match="Mean of empty slice"):
        actual = nv.mean(source, axis=AxisIndex(0), keepdims=True)
    np.testing.assert_array_equal(actual, [np.nan], strict=True)
