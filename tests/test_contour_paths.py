"""Contour workloads, read-only sharing and short-row dispatch boundaries."""

import ctypes
import gc
import operator
import sys
import warnings

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize(
    "layout", ["vector", "reverse", "steps", "empty", "broadcast", "rank4"]
)
def test_readonly_view_shares_layout_and_lifetime(dtype, layout):
    a = nv.arange(48).astype(dtype).reshape(24, 2)
    if layout == "vector":
        a = a[:, 1]
    elif layout == "reverse":
        a = a[::-1, ::-1]
    elif layout == "steps":
        a = a[::2].T
    elif layout == "empty":
        a = a[:0]
    elif layout == "broadcast":
        a = nv.broadcast_to(a[0], a.shape)
    else:
        a = a.reshape(2, 3, 4, 2).transpose(2, 0, 1, 3)
    view = a.readonly_view()
    assert view is not a
    assert (view.shape, view.dtype, view.strides) == (a.shape, a.dtype, a.strides)
    assert view.readonly and memoryview(view).readonly
    assert np.asarray(view).flags.writeable is False
    assert view.readonly_view().readonly
    if a.size:
        assert np.shares_memory(np.asarray(view), np.asarray(a))
        key = (0,) * a.ndim
        with pytest.raises(ValueError):
            view[key] = 1
        with pytest.raises(ValueError):
            view[:] = a
        if not a.readonly:
            a[key] = dtype(not a[key])
            assert view[key] == a[key]
    expected = np.asarray(a).copy()
    del a
    gc.collect()
    np.testing.assert_array_equal(np.asarray(view), expected, strict=True)
    assert not view.copy().readonly


def test_readonly_view_external_owner_and_arguments():
    raw = np.arange(40.0)
    a = nv.asarray(raw[1::3], copy=False)
    export = memoryview(a)
    view = a.readonly_view()
    with pytest.raises(TypeError):
        a.readonly_view(False)
    with pytest.raises(TypeError):
        a.readonly_view(writable=True)
    with pytest.raises(ValueError):
        nv.add(view, 1.0, out=view)
    with pytest.raises(ValueError):
        view += 1.0
    export[0] = 13.0
    assert raw[1] == view[0] == 13.0
    export.release()
    del raw, a
    gc.collect()
    assert view[0] == 13.0 and view[-1] == 37.0


@pytest.mark.parametrize("n", [40, 1000, 10000])
@pytest.mark.parametrize("step", [1, -1, 2])
@pytest.mark.parametrize("dtype", [int, float])
def test_column_assignment_aliases(n, step, dtype):
    raw = np.arange(n * 2, dtype=dtype).reshape(n, 2)
    a = nv.array(raw)[::step]
    b = raw[::step]
    k = len(a) // 2
    for array in (a, b):
        col = array[:k, 0]
        array[:k, 0] = col
        array[:k, 0] += 6
        array[k:, 1] += 8
        array[1 : k + 1, 0] = array[:k, 0]
        array[:k, 1] = array[:k, 1][::-1]
    np.testing.assert_array_equal(np.asarray(a), b, strict=True)
    ro = a.readonly_view()
    with pytest.raises(ValueError):
        ro[:k, 0] = ro[:k, 0]


@pytest.mark.parametrize("op", [operator.iadd, operator.isub, operator.imul])
def test_strided_arithmetic_warning_before_mutation(op):
    raw = np.array([[1.0, 7.0], [np.finfo(float).max, 9.0]])
    a = nv.array(raw)
    col = a[:, 0]
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        with pytest.raises(RuntimeWarning, match="overflow"):
            op(col, -1e308 if op == operator.isub else 1e308)
    np.testing.assert_array_equal(np.asarray(a), raw)


@pytest.mark.parametrize("n", [7, 8, 9, 31, 32, 33, 36, 40, 47, 48, 49])
@pytest.mark.parametrize("width", [2, 3, 4])
@pytest.mark.parametrize("op", [operator.add, operator.sub, operator.mul])
def test_contour_broadcast(n, width, op):
    x = np.arange(n * width, dtype=float).reshape(n, width)
    x[0, 0] = -0.0
    a = nv.array(x)
    for row in (tuple(range(2, width + 2)), tuple(float(i) for i in range(width))):
        for operand in (row, nv.array(row)):
            result = op(a.readonly_view(), operand)
            expected = op(x, row)
            assert result.tobytes() == expected.tobytes()
            assert not result.readonly
            assert not np.shares_memory(np.asarray(a), np.asarray(result))
    assert a.tobytes() == x.tobytes()


@pytest.mark.parametrize(
    "size", [0, 1, 31, 32, 33, 127, 128, 129, 1023, 1024, 2048, 16384]
)
def test_sparse_noncanonical_booleans_and_all(size):
    raw = np.zeros(size + 1, dtype=np.uint8)[1:]
    a = nv.asarray(raw.view(bool), copy=False)
    for spacing in (499, 32, 31, 1):
        raw[:] = 0
        raw[::spacing] = 128
        if size:
            raw[-1] = 255
        for v, ref in ((a, raw), (a[::-1], raw[::-1]), (a[::2], raw[::2])):
            np.testing.assert_array_equal(nv.flatnonzero(v), np.flatnonzero(ref))
            assert v.all() == bool(np.all(ref))
        if size:
            raw[size // 2] = 0
            assert not a.all() and not a[::-1].all()


@pytest.mark.parametrize("op", [nv.minimum, nv.maximum])
@pytest.mark.parametrize("nan", [0x7FF8000000000000])
def test_same_column_and_extrema_preserve_nan_flags_and_bits(op, nan):
    if sys.platform not in ("linux", "darwin"):
        pytest.skip("requires libc floating-point status functions")
    env = ctypes.CDLL(None)
    flags = (ctypes.c_uint64 * 16)()
    bits = np.arange(130, dtype=float).view(np.uint64).reshape(-1, 2)
    bits[39, 1] = nan
    bits[5, 0] = 1 << 63
    a = nv.array(bits.view(float))
    col = a[:, 1]
    assert env.fegetenv(ctypes.byref(flags)) == 0
    try:
        assert env.feclearexcept(1) == 0
        a[:, 1] = col
        observed_assignment = env.fetestexcept(1)
        assert env.feclearexcept(1) == 0
        out = op(a, a)
        observed_extreme = env.fetestexcept(1)
    finally:
        assert env.fesetenv(ctypes.byref(flags)) == 0
    # As in NumPy, neither copying nor choosing a NaN is an error.
    assert observed_assignment == 0
    assert observed_extreme == 0
    assert a.tobytes() == out.tobytes() == bits.tobytes()


@pytest.mark.parametrize("width", [2, 3, 4])
@pytest.mark.parametrize("rows", [0, 1, 40])
def test_contour_tuple_assignment(width, rows):
    a = nv.zeros((rows, width))
    b = np.zeros((rows, width))
    for values in [(-0.0, 2.5, -3.0, 8.5), (1.0, 2, 3, 4), (np.inf, np.nan, -1.0, 0.0)]:
        for matrix in (a, b):
            matrix[:] = values[:width]
            if rows:
                matrix[-1] = values[:width][::-1]
                matrix[:, ::-1] = values[:width]
        assert a.tobytes() == b.tobytes()
    with pytest.raises(ValueError):
        a[:] = (1.0,) * (width + 1)
    if rows:
        with pytest.raises((ValueError, TypeError)):
            a[0] = (2.0,) * (width - 1) + (object(),)
        assert a.tobytes() == b.tobytes()
    with pytest.raises(ValueError):
        a.readonly_view()[:] = (0.0,) * width


@pytest.mark.parametrize("op", [operator.iadd, operator.isub, operator.imul])
@pytest.mark.parametrize("step", [-3, -1, 1, 3])
def test_contour_column_update_boundaries(op, step):
    x = np.linspace(-2.0, 2.0, 202).reshape(101, 2)
    a = nv.array(x)
    for operand in (0.125, -2, -0.0, 1e151):
        op(a[::step, 1], operand)
        op(x[::step, 1], operand)
        assert a.tobytes() == x.tobytes()
