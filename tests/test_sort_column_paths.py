"""Exercise the 16-row sorting network, its fixed strides and fallback."""

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("domain", ("bounded", "wide", "adjacent", "float", "zeros"))
@pytest.mark.parametrize("stride", (1, 2))
@pytest.mark.parametrize("reverse_rows", (False, True))
@pytest.mark.parametrize("columns", (7, 8, 16, 63, 64, 65))
def test_sort_sixteen_rows(domain, stride, reverse_rows, columns):
    rng = np.random.default_rng(728)
    shape = (16, columns * stride)
    if domain == "bounded":
        raw = rng.integers(-256, 256, shape, dtype=np.int64)
    elif domain == "wide":
        raw = rng.integers(-(2**62), 2**62, shape, dtype=np.int64)
    elif domain == "adjacent":
        raw = (2**62) + rng.integers(0, 16, shape, dtype=np.int64)
    else:
        raw = rng.standard_normal(shape)
        if domain == "zeros":
            raw[::3] = -0.0
            raw[1::3] = 0.0
            raw[-1, 0] = np.nan
    row_step = -1 if reverse_rows else 1
    selection = np.s_[::row_step, ::stride]
    expected = raw[selection]
    native = nv.asarray(raw)[selection]
    indices = np.argsort(expected, axis=0, kind="stable")
    sorted_values = np.take_along_axis(expected, indices, axis=0)
    np.testing.assert_array_equal(
        nv.argsort(native, axis=0, kind="stable"), indices, strict=True
    )
    assert nv.sort(native, axis=0, kind="stable").tobytes() == sorted_values.tobytes()
