"""Named coordinate, histogram, and search inputs with typed strided storage."""

from itertools import product
import math

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe


def apis(name):
    return [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] == name]


@pytest.mark.parametrize("api", apis("ravel_multi_index"))
@pytest.mark.parametrize("order", ("C", "F"))
@pytest.mark.parametrize("mode", ("raise", "wrap", "clip"))
def test_ravel_inputs(request, api, order, mode):
    for dims in ((7,), (3, 5), (3, 1, 5), (2, 3, 4, 5)):
        for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
            raw = []
            for i, dim in enumerate(dims):
                v = (np.arange(math.prod(shape)).reshape(shape) + i) % dim
                if mode != "raise":
                    v = v - dim // 2
                raw.append(v[..., ::-2])
            values = [nv.asarray(v) for v in raw]
            for index in (None, 0):
                args = values.copy()
                ref = raw.copy()
                if index is not None:
                    args[index] = ref[index] = 0
                if not any(isinstance(v, nv.nvarray) for v in args):
                    continue
                expected = np.ravel_multi_index(ref, dims, mode=mode, order=order)
                result = observe(
                    request, api, (args, dims), {"mode": mode, "order": order}
                )
                np.testing.assert_array_equal(result, expected, strict=True)
        coordinates = tuple(dim - 1 for dim in dims)
        actual = observe(
            request, api, (coordinates, dims), {"mode": mode, "order": order}
        )
        assert type(actual) is int and actual == np.ravel_multi_index(
            coordinates, dims, mode=mode, order=order
        )
    observe(request, api, ((0, 1), (3,)), {}, error=ValueError)
    observe(request, api, ((1.5, 0), (3, 3)), {}, error=TypeError)
    observe(request, api, ((4, 0), (3, 3)), {}, error=ValueError)
    observe(request, api, ((0, 0), (3, 3)), {"mode": "bad"}, error=ValueError)
    result = observe(
        request,
        api,
        (([-1, 3], [5, -1]), (3, 3)),
        {"mode": ("wrap", "clip"), "order": order},
    )
    np.testing.assert_array_equal(
        result,
        np.ravel_multi_index(
            ([-1, 3], [5, -1]), (3, 3), mode=("wrap", "clip"), order=order
        ),
        strict=True,
    )


@pytest.mark.parametrize("api", apis("unravel_index"))
@pytest.mark.parametrize("order", ("C", "F"))
def test_unravel_inputs(request, api, order):
    for dims in ((7,), (3, 5), (3, 1, 5), (2, 3, 4, 5)):
        for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
            raw = (np.arange(math.prod(shape)).reshape(shape) % math.prod(dims))[
                ..., ::-2
            ]
            for owned in (True, False):
                args = (nv.asarray(raw, copy=owned), dims)
                actual = observe(request, api, args, {"order": order})
                expected = np.unravel_index(raw, dims, order=order)
                assert len(actual) == len(expected)
                for a, b in zip(actual, expected, strict=True):
                    np.testing.assert_array_equal(a, b, strict=True)
        i = math.prod(dims) - 1
        actual = observe(request, api, (i, dims), {"order": order})
        assert actual == tuple(np.unravel_index(i, dims, order=order)) and all(
            type(x) is int for x in actual
        )
        observe(request, api, (i + 1, dims), {"order": order}, error=ValueError)
        observe(
            request,
            api,
            (nv.asarray([i + 1]), dims),
            {"order": order},
            error=ValueError,
        )
    observe(request, api, (-1, (3, 3)), {}, error=ValueError)
    observe(request, api, ([0.5], (3, 3)), {}, error=TypeError)
    observe(request, api, (0, (3, 3)), {"order": "bad"}, error=ValueError)


@pytest.mark.parametrize("api", apis("bincount"))
@pytest.mark.parametrize("dtype", (int, bool))
@pytest.mark.parametrize("weight_dtype", (None, float, int, bool))
def test_bincount_inputs(request, api, dtype, weight_dtype):
    for size in (0, 1, 15, 17, 63, 64, 65, 1029):
        for period in (3, 61, 67):
            raw = (np.arange(size * 2) % period).astype(dtype)
            weights = ((np.arange(size * 2) % 11) - 5).astype(weight_dtype or float)
            for step in (1, 2, -2):
                vals = raw[::step]
                w = weights[::-step] if weight_dtype else None
                a = nv.asarray(vals)
                b = nv.asarray(w) if weight_dtype else None
                for minimum in (0, 64, 65):
                    result = observe(
                        request, api, (a,), {"weights": b, "minlength": minimum}
                    )
                    expected = np.bincount(vals, weights=w, minlength=minimum)
                    np.testing.assert_array_equal(result, expected, strict=True)
    observe(request, api, ([-1, 0],), {}, error=ValueError)
    observe(request, api, ([1, 0],), {"minlength": -1}, error=ValueError)
    observe(request, api, ([1, 0],), {"weights": [1]}, error=ValueError)
    observe(request, api, ([1.0],), {}, error=TypeError)


@pytest.mark.parametrize("api", apis("searchsorted"))
@pytest.mark.parametrize(
    "dtype,query_dtype", list(product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("side", ("left", "right"))
def test_searchsorted_inputs(request, api, dtype, query_dtype, side):
    for size in (0, 1, 17, 65, 1029):
        raw = np.sort((np.arange(size * 2) % 11 - 5).astype(dtype))
        for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
            q = (np.arange(math.prod(shape)).reshape(shape) % 17 - 8).astype(
                query_dtype
            )
            for step in (1, 2):
                vals = raw[::step]
                queries = q[..., ::-2]
                a = nv.asarray(vals)
                b = nv.asarray(queries)
                result = observe(request, api, (a, b), {"side": side})
                np.testing.assert_array_equal(
                    result, np.searchsorted(vals, queries, side=side), strict=True
                )
            actual = observe(
                request, api, (nv.asarray(raw), query_dtype(2)), {"side": side}
            )
            assert type(actual) is int and actual == np.searchsorted(
                raw, query_dtype(2), side=side
            )
    observe(request, api, ([0, 1], [0]), {"side": "bad"}, error=ValueError)
    observe(request, api, ([[0, 1]], [0]), {}, error=ValueError)
