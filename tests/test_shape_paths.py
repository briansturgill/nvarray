"""Shape handling at the Python-facing creation and layout boundaries."""

import math
import numpy as np
import pytest
import nvarray as nv
from tests.test_public_paths import ENTRIES

SHAPE_APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature
    and any(
        arg in signature.parameters
        for arg in ("shape", "newshape", "dimensions", "size")
    )
]


@pytest.mark.parametrize("api", SHAPE_APIS)
def test_public_shapes(api):
    _, op, signature = ENTRIES[api]
    name = api.rsplit(".", 1)[-1]
    shapes = (3, (2, 3), (2, 0, 3), (1, 2, 1, 3))
    invalid = ((-1,), (1.5,), (1, 1, 1, 1, 1))
    if name in ("zeros", "ones", "empty", "full") or name.endswith("_like"):
        like = name.endswith("_like")
        filled = name.startswith("full")
        source = nv.asarray([0, 2])
        args = (source, 1) if like and filled else (source,) if like else ()
        for dtype in (int, float, bool):
            for shape in (*shapes, ()):
                if like:
                    result = op(*args, shape=shape, dtype=dtype)
                else:
                    result = op(shape, *([1] if filled else []), dtype=dtype)
                expected_shape = (shape,) if type(shape) is int else shape
                assert np.shape(result) == expected_shape
                if shape == ():
                    assert type(result) is dtype
                else:
                    assert result.dtype is dtype
                if name.startswith("empty") and shape != ():
                    continue
                expected = 0 if name.startswith(("zeros", "empty")) else 1
                assert np.all(np.asarray(result) == expected)
        for shape in invalid:
            with pytest.raises((TypeError, ValueError)):
                (
                    op(*args, shape=shape, dtype=int)
                    if like
                    else op(shape, *([1] if filled else []), dtype=int)
                )
        return
    if name == "nvarray":
        for shape in shapes:
            dims = (shape,) if type(shape) is int else shape
            for args in (dims, (dims,), (list(dims),)):
                result = op(*args, dtype=int)
                assert result.shape == dims and result.dtype is int
                assert np.all(np.asarray(result) == 0)
        for shape in (*invalid, ()):
            with pytest.raises((TypeError, ValueError)):
                op(shape)
        return
    if name == "rand" or name in ("randint", "uniform"):
        for shape in (*shapes, ()):
            dims = (shape,) if type(shape) is int else shape
            result = op(*dims) if name == "rand" else op(0, 2, size=shape)
            assert np.shape(result) == dims
            if dims:
                assert result.dtype is (int if name == "randint" else float)
            else:
                assert type(result) is (int if name == "randint" else float)
        for shape in invalid:
            with pytest.raises((TypeError, ValueError)):
                op(*shape) if name == "rand" else op(0, 2, size=shape)
        return
    if name == "indices":
        for shape in (*shapes,):
            dims = (shape,) if type(shape) is int else shape
            sparse = len(dims) == 4
            result = op(dims, sparse=sparse)
            expected = np.indices(dims, sparse=sparse)
            if sparse:
                for a, b in zip(result, expected, strict=True):
                    np.testing.assert_array_equal(a, b, strict=True)
            else:
                np.testing.assert_array_equal(result, expected, strict=True)
        for shape in (*invalid, ()):
            with pytest.raises((TypeError, ValueError)):
                op(shape)
        return
    if name == "reshape":
        source = nv.arange(6)
        for shape in ((6,), (2, 3), (3, -1), (1, 2, 1, 3)):
            result = op(source, shape)
            np.testing.assert_array_equal(
                result, np.arange(6).reshape(shape), strict=True
            )
        for shape in ((-1, -1), (-2,), (1, 1, 1, 1, 6), (1.5,), (4,)):
            with pytest.raises((TypeError, ValueError)):
                op(source, shape)
        scalar = op(nv.arange(1), ())
        assert type(scalar) is int and scalar == 0
        return
    if name == "broadcast_to":
        source = nv.arange(3)
        for shape in ((3,), (2, 3), (0, 3), (1, 2, 1, 3)):
            result = op(source, shape)
            np.testing.assert_array_equal(
                result, np.broadcast_to(np.arange(3), shape), strict=True
            )
            assert result.readonly
        for shape in ((2, 2), (-1, 3), (1.5, 3), (1, 1, 1, 1, 3)):
            with pytest.raises((TypeError, ValueError)):
                op(source, shape)
        return
    if name == "unravel_index":
        for shape in ((4,), (2, 3), (1, 2, 3), (2, 1, 2, 3)):
            for index in (0, math.prod(shape) - 1):
                assert op(index, shape) == tuple(np.unravel_index(index, shape))
            with pytest.raises(ValueError):
                op(math.prod(shape), shape)
        for shape in invalid:
            with pytest.raises((TypeError, ValueError)):
                op(0, shape)
        return
    raise AssertionError(api)
