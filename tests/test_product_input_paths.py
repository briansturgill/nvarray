"""Named linear products across contracted shapes, dtypes, and storage."""

from itertools import product

import numpy as np
import pytest

import nvarray as nv
from tests.test_binary_input_paths import native_view
from tests.test_public_paths import ENTRIES, observe

NAMES = {"dot", "matmul", "inner", "outer", "vecdot"}
APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in NAMES]


def shapes_for(name):
    yield (17,), (17,), {}
    yield (0,), (0,), {}
    if name in ("dot", "matmul"):
        yield (3, 5), (5,), {}
        yield (5,), (5, 4), {}
        yield (3, 5), (5, 4), {}
        yield (3, 0), (0, 4), {}
        if name == "dot":
            yield (2, 3, 5), (5, 4), {}
            yield (3, 5), (2, 5, 4), {}
            yield (2, 3, 5), (2, 5, 4), {}
    elif name == "inner":
        yield (3, 5), (5,), {}
        yield (3, 5), (4, 5), {}
        yield (2, 3, 5), (4, 5), {}
        yield (3, 0), (4, 0), {}
    elif name == "outer":
        yield (3, 5), (4, 2), {}
        yield (2, 3, 5), (4, 5), {}
        yield (3, 0), (4, 2), {}
    elif name == "vecdot":
        yield (3, 5), (5,), {}
        yield (3, 5), (3, 5), {"axis": 0}
        yield (2, 3, 5), (1, 3, 5), {}
        yield (2, 1, 3, 5), (1, 4, 3, 5), {}
        yield (2, 5), (5, 2), {"axes": [(-1,), (0,), ()]}
        yield (2, 5), (5, 2), {"axes": [(-1,), (0,), (0,)], "keepdims": True}
        yield (3, 0), (3, 0), {}


def operand(shape, dtype, layout, owned):
    raw = (np.arange(np.prod(shape)).reshape(shape) % 7 - 3).astype(dtype)
    if layout == "column":
        raw = np.asfortranarray(raw)
    a = native_view(raw, owned)
    if layout == "reversed":
        key = (slice(None, None, -1),) * len(shape)
        return a[key], raw[key]
    return a, raw


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_product_inputs(request, api, left_dtype, right_dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for left_shape, right_shape, options in shapes_for(name):
        for layout in ("dense", "column", "reversed"):
            a, left = operand(left_shape, left_dtype, layout, owned)
            b, right = operand(right_shape, right_dtype, layout, owned)
            expected = reference(left, right, **options)
            actual = observe(request, api, (a, b), options)
            np.testing.assert_array_equal(actual, expected, strict=True)
            if np.ndim(expected) == 0:
                assert (
                    type(actual)
                    is {"b": bool, "i": int, "f": float}[expected.dtype.kind]
                )
    if name != "outer":
        a, b = nv.ones(3, dtype=left_dtype), nv.ones(4, dtype=right_dtype)
        observe(request, api, (a, b), {}, error=ValueError)
    if name == "vecdot":
        observe(
            request, api, (a, a), {"axis": 0, "axes": [(0,), (0,)]}, error=TypeError
        )
        observe(request, api, (a, a), {"axes": [(0,), (0,), (0,)]}, error=ValueError)
