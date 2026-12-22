"""Named diagonal and grid providers across supported rank and layout."""

from itertools import product
import math

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe


def apis(names):
    return [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in names]


@pytest.mark.parametrize("api", apis({"diag", "diagflat", "diagonal", "trace"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_diagonal_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    shapes = ((5,), (3, 5), (0, 3), (2, 3, 5), (2, 1, 3, 5))
    for shape in shapes:
        if (
            name == "diag"
            and len(shape) > 2
            or name in ("diagonal", "trace")
            and len(shape) < 2
        ):
            continue
        raw = (np.arange(math.prod(shape)).reshape(shape) % 7 - 3).astype(dtype)
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = nv.asarray(data, copy=owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            for k in (-7, -2, 0, 1, 7):
                if name in ("diag", "diagflat"):
                    variants = [{"k": k}]
                else:
                    variants = [
                        {"offset": k, "axis1": i, "axis2": j}
                        for i, j in product(range(a.ndim), repeat=2)
                        if i != j
                    ]
                    variants += [{"offset": k, "axis1": -1, "axis2": -2}]
                for options in variants:
                    result = observe(request, api, (a,), options)
                    expected = reference(data, **options)
                    np.testing.assert_array_equal(result, expected, strict=True)
                    if name == "diagonal":
                        assert result.readonly
                        if expected.size:
                            assert np.shares_memory(np.asarray(result), np.asarray(a))
    if name in ("diagonal", "trace"):
        observe(
            request, api, (nv.ones((2, 3)),), {"axis1": 0, "axis2": 0}, error=ValueError
        )
        observe(request, api, (nv.ones(3),), {}, error=ValueError)
    elif name == "diag":
        observe(request, api, (nv.ones((2, 3, 4)),), {}, error=ValueError)


@pytest.mark.parametrize("api", apis({"indices", "meshgrid", "ix_"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_grid_inputs(request, api, dtype):
    name = api.rsplit(".", 1)[-1]
    for dims in ((3,), (3, 5), (2, 3, 4), (2, 1, 3, 4), (0, 3)):
        if name == "indices":
            for sparse in (True, False):
                if not sparse and len(dims) == 4:
                    continue
                actual = observe(
                    request, api, (dims,), {"sparse": sparse, "dtype": dtype}
                )
                expected = np.indices(dims, dtype=int, sparse=sparse)
                if sparse:
                    for a, b in zip(actual, expected, strict=True):
                        np.testing.assert_array_equal(a, b.astype(dtype), strict=True)
                else:
                    np.testing.assert_array_equal(
                        actual, expected.astype(dtype), strict=True
                    )
        elif name == "meshgrid":
            values = [np.arange(n, dtype=int).astype(dtype)[::-1] for n in dims]
            args = [nv.asarray(v) for v in values]
            for indexing, sparse, copy in product(
                ("xy", "ij"), (True, False), (True, False)
            ):
                options = dict(indexing=indexing, sparse=sparse, copy=copy)
                result = observe(request, api, tuple(args), options)
                expected = np.meshgrid(*values, **options)
                for a, b in zip(result, expected, strict=True):
                    np.testing.assert_array_equal(a, b, strict=True)
        else:
            values = [np.arange(n, dtype=int).astype(dtype)[::-1] for n in dims]
            args = [nv.asarray(v) for v in values]
            result = observe(request, api, tuple(args), {})
            expected = np.ix_(*values)
            for a, b in zip(result, expected, strict=True):
                np.testing.assert_array_equal(a, b, strict=True)
    if name == "indices":
        observe(request, api, ((-1, 2),), {}, error=ValueError)
    elif name == "meshgrid":
        observe(request, api, ([1, 2], [3, 4]), {"indexing": "bad"}, error=ValueError)
        observe(request, api, ([1],) * 5, {}, error=ValueError)
    else:
        observe(request, api, (nv.ones((2, 3), dtype=int),), {}, error=ValueError)
        actual = observe(request, api, ([1.5],), {})
        np.testing.assert_array_equal(actual[0], np.ix_([1.5])[0], strict=True)
