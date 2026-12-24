"""Check both sides of the wide-column reduction dispatch."""

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("name", ["argmin", "argmax"])
@pytest.mark.parametrize(
    "rows,width",
    [
        (1023, 128),
        (1024, 63),
        (1024, 64),
        (1025, 65),
        (1024, 127),
        (1025, 128),
        (1024, 129),
        (4097, 128),
    ],
)
@pytest.mark.parametrize("step", [1, -1, 2, -2, 3])
@pytest.mark.parametrize("special", [False, True])
def test_arg_columns(name, rows, width, step, special):
    base = np.random.default_rng(149).uniform(-2, 2, (rows, width * abs(step)))
    a = base[::-1, ::step]
    a[:, 0] = 0.0
    a[1::2, 0] = -0.0
    a[[2, -1], 1] = -np.inf
    a[[3, -1], 2] = np.inf
    a[[2, -1], -1] = -9.0 if name == "argmin" else 9.0
    if special:
        a[[-1, 7], -2] = np.nan
        a[0, 8] = np.nan
        a[2, 0] = np.nextafter(0.0, 1.0)
        a.view(np.uint64)[-1, -1] = 0x7FF0000000000042
    original = base.view(np.uint64).copy()
    source = nv.asarray(base)[::-1, ::step]
    actual = getattr(nv, name)(source, axis=0)
    np.testing.assert_array_equal(np.asarray(actual), getattr(np, name)(a, axis=0))
    np.testing.assert_array_equal(
        np.asarray(source).view(np.uint64), original[::-1, ::step]
    )
    np.testing.assert_array_equal(base.view(np.uint64), original)
