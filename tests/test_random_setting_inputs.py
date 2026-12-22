"""Named random and vector-math setting behavior without a shared RNG oracle."""

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe


def apis(names):
    return [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in names]


@pytest.mark.parametrize("api", apis({"rand", "uniform", "randint", "seed"}))
def test_random_inputs(request, api):
    name = api.rsplit(".", 1)[-1]
    if name == "seed":
        for seed in (0, -1, 2**32 + 123, "native", b"native", 3.25):
            assert observe(request, api, (seed,), {}) is None
            first = nv.random.rand(17)
            assert observe(request, api, (seed,), {}) is None
            np.testing.assert_array_equal(first, nv.random.rand(17), strict=True)
        assert observe(request, api, (), {}) is None
        observe(request, api, (object(),), {}, error=TypeError)
        return
    for shape in ((), (17,), (2, 3), (2, 0, 3), (1, 2, 3, 4)):
        if name == "rand":
            actual = observe(request, api, shape, {})
            assert np.shape(actual) == shape
            assert np.all((np.asarray(actual) >= 0) & (np.asarray(actual) < 1))
            assert (actual.dtype if shape else type(actual)) is float
        elif name == "uniform":
            for low, high in ((-3, 5), (2, 2), (0, 1), (1, -2)):
                actual = observe(request, api, (low, high), {"size": shape})
                assert np.shape(actual) == shape
                assert np.all(
                    (np.asarray(actual) >= min(low, high))
                    & (np.asarray(actual) <= max(low, high))
                )
                assert (actual.dtype if shape else type(actual)) is float
        else:
            for low, high, dtype in (
                (-3, 5, int),
                (0, 2, bool),
                (0, 1, bool),
                (3, 4, int),
            ):
                actual = observe(
                    request, api, (low, high), {"size": shape, "dtype": dtype}
                )
                assert np.shape(actual) == shape
                assert np.all((np.asarray(actual) >= low) & (np.asarray(actual) < high))
                assert (actual.dtype if shape else type(actual)) is dtype
    if name == "rand":
        observe(request, api, (-1,), {}, error=ValueError)
        observe(request, api, (1, 1, 1, 1, 1), {}, error=ValueError)
    elif name == "uniform":
        actual = observe(request, api, (), {})
        assert type(actual) is float and 0 <= actual <= 1
        observe(request, api, (float("-inf"), float("inf")), {}, error=OverflowError)
        observe(request, api, (0, 1), {"size": (-1,)}, error=ValueError)
    else:
        actual = observe(request, api, (3,), {})
        assert type(actual) is int and 0 <= actual < 3
        observe(request, api, (3, 3), {}, error=ValueError)
        observe(request, api, (0, 3), {"dtype": bool}, error=ValueError)
        observe(request, api, (0, 1), {"dtype": float}, error=TypeError)
        observe(request, api, (1.5, 3), {}, error=TypeError)


@pytest.mark.parametrize("api", apis({"set_vector_math", "vector_math"}))
def test_vector_math_inputs(request, api):
    name = api.rsplit(".", 1)[-1]
    original = nv.get_vector_math()
    try:
        for enabled in (False, True):
            if name == "set_vector_math":
                assert observe(request, api, (enabled,), {}) is None
                assert nv.get_vector_math() is enabled
                with nv.vector_math(not enabled):
                    observe(request, api, (enabled,), {})
                    assert nv.get_vector_math() is not enabled
                assert nv.get_vector_math() is enabled
            else:
                with observe(request, api, (enabled,), {}):
                    assert nv.get_vector_math() is enabled
                    with observe(request, api, (not enabled,), {}):
                        assert nv.get_vector_math() is not enabled
                    assert nv.get_vector_math() is enabled
                assert nv.get_vector_math() is original
        observe(request, api, (1,), {}, error=TypeError)
        observe(request, api, ("yes",), {}, error=TypeError)
    finally:
        nv.set_vector_math(original)
