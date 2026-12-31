"""Named vector, cross-product and determinant contracts across layouts."""

import math
import warnings
from itertools import product

import numpy as np
import pytest

import nvarray as nv
from bool_rule import refuses
from tests.test_public_paths import ENTRIES, observe


def apis(names):
    return [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in names]


@pytest.mark.parametrize("api", apis({"distance", "squared_distance"}))
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_distance_inputs(request, api, left_dtype, right_dtype, owned):
    name = api.rsplit(".", 1)[-1]
    for n in (0, 1, 2, 3, 5, 17, 129):
        for step in (1, 2, -2):
            raw = (np.arange(n * abs(step)) % 5 - 2).astype(left_dtype)[::step]
            other = (np.arange(n * abs(step)) % 7 - 3).astype(right_dtype)[::-step]
            a, b = nv.asarray(raw, copy=owned), nv.asarray(other, copy=owned)
            if refuses(name, left_dtype, right_dtype):
                observe(request, api, (a, b), {}, error=TypeError)
                continue
            expected = (
                np.linalg.norm(raw.astype(float) - other.astype(float))
                if name == "distance"
                else np.dot(other - raw, other - raw)
            )
            actual = observe(request, api, (a, b), {})
            np.testing.assert_allclose(
                actual, expected, rtol=1e-14, atol=1e-14, strict=True
            )
    observe(request, api, ([1, 2], [1]), {}, error=ValueError)
    observe(request, api, ([[1, 2]], [[1, 2]]), {}, error=ValueError)
    observe(request, api, (1, 2), {}, error=ValueError)


@pytest.mark.parametrize("api", apis({"squared_length", "normalize"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_vector_length_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    for n in (0, 1, 2, 3, 5, 17, 129):
        for step in (1, 2, -2):
            raw = (np.arange(n * abs(step)) % 5 - 2).astype(dtype)[::step]
            a = nv.asarray(raw, copy=owned)
            if refuses(name, dtype):
                observe(request, api, (a,), {}, error=TypeError)
                continue
            with warnings.catch_warnings(), np.errstate(all="ignore"):
                warnings.simplefilter("ignore", RuntimeWarning)
                if name == "squared_length":
                    expected = (
                        np.count_nonzero(raw) if dtype is bool else np.dot(raw, raw)
                    )
                else:
                    expected = raw / np.linalg.norm(raw)
                actual = observe(request, api, (a,), {})
            np.testing.assert_allclose(
                actual, expected, rtol=1e-14, atol=1e-14, strict=True
            )
    observe(request, api, ([[1, 2]],), {}, error=ValueError)
    observe(request, api, (1,), {}, error=ValueError)


@pytest.mark.parametrize("api", apis({"cross"}))
@pytest.mark.parametrize("dtype", (float, int))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_cross_inputs(request, api, dtype, owned):
    for left_dim, right_dim in product((2, 3), repeat=2):
        for shape, other_shape in (
            ((), ()),
            ((17,), ()),
            ((3, 5), (1, 5)),
            ((2, 1, 3), (1, 2, 3)),
            ((0,), ()),
        ):
            raw = (
                np.arange(math.prod(shape) * left_dim).reshape((*shape, left_dim)) % 7
                - 3
            ).astype(dtype)[..., ::-1]
            other = (
                np.arange(math.prod(other_shape) * right_dim).reshape(
                    (*other_shape, right_dim)
                )
                % 5
                - 2
            ).astype(dtype)
            a, b = nv.asarray(raw, copy=owned), nv.asarray(other, copy=owned)
            with warnings.catch_warnings():
                warnings.simplefilter("ignore", DeprecationWarning)
                first = (
                    np.concatenate((raw, np.zeros((*shape, 1), dtype=dtype)), axis=-1)
                    if left_dim == 2
                    else raw
                )
                second = (
                    np.concatenate(
                        (other, np.zeros((*other_shape, 1), dtype=dtype)), axis=-1
                    )
                    if right_dim == 2
                    else other
                )
                expected = np.cross(first, second)
                if left_dim == right_dim == 2:
                    expected = expected[..., 2]
            actual = observe(request, api, (a, b), {})
            np.testing.assert_array_equal(actual, expected, strict=True)
    observe(request, api, ([1], [1]), {}, error=ValueError)
    observe(request, api, ([1, 2, 3, 4], [1, 2, 3]), {}, error=ValueError)


@pytest.mark.parametrize("api", apis({"det", "determinant"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_determinant_inputs(request, api, dtype, owned):
    rng = np.random.default_rng(123)
    for side in (0, 1, 2, 3, 4, 7):
        for batch in ((), (3,), (2, 3)):
            raw = rng.integers(-3, 4, (*batch, side, side)).astype(dtype)
            for layout in ("dense", "column", "reversed"):
                data = np.asfortranarray(raw) if layout == "column" else raw
                a = nv.asarray(data, copy=owned)
                if layout == "reversed":
                    a, data = a[..., ::-1, ::-1], data[..., ::-1, ::-1]
                actual = observe(request, api, (a,), {})
                expected = np.linalg.det(data)
                np.testing.assert_allclose(
                    actual, expected, rtol=1e-12, atol=1e-12, strict=True
                )
    observe(request, api, ([[1, 2, 3], [4, 5, 6]],), {}, error=ValueError)
    observe(request, api, ([1, 2],), {}, error=ValueError)


@pytest.mark.parametrize("api", apis({"coplanar"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_coplanar_points(request, api, dtype):
    raw = np.array([[0, 0, 0], [1, 0, 0], [0, 1, 0], [1, 1, 0], [0, 0, 1]], dtype=dtype)
    for data, expected in ((raw[:3], True), (raw[:4], True), (raw, False)):
        for view in (data, np.asfortranarray(data), data[:, ::-1]):
            actual = observe(request, api, (nv.asarray(view),), {})
            assert type(actual) is bool and actual == expected
    # The documented normal is determined by the first three points.
    degenerate = [[0, 0, 0], [1, 0, 0], [2, 0, 0], [0, 1, 0], [0, 0, 1]]
    assert observe(request, api, (degenerate,), {}) is True
    observe(request, api, ([[0, 0], [1, 0], [0, 1], [1, 1]],), {}, error=ValueError)
