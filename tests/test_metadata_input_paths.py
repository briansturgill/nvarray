"""Named metadata, dtype selection, and broadcast entry points."""

from itertools import product
import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe


def apis(names):
    return [
        api
        for api in sorted(ENTRIES)
        if api.rsplit(".", 1)[-1] in names and not api.startswith("nvarray.nvarray.")
    ]


@pytest.mark.parametrize("api", apis({"shape", "size", "ndim", "isscalar", "iterable"}))
def test_metadata_inputs(request, api):
    name = api.rsplit(".", 1)[-1]
    ref = getattr(np, name)
    for value in (
        0,
        1.5,
        True,
        [],
        [1],
        [1, 2],
        ((1, 2), (3, 4)),
        nv.zeros((0, 3)),
        nv.arange(10)[::-2],
        nv.ones((2, 1, 3, 4)),
    ):
        actual = observe(request, api, (value,), {})
        expected = ref(value)
        assert actual == expected
        if name == "size":
            for axis in range(-np.ndim(value), np.ndim(value)):
                assert observe(request, api, (value,), {"axis": axis}) == np.size(
                    value, axis=axis
                )
    if name in ("shape", "ndim", "size"):
        observe(request, api, ([[1, 2], [3]],), {}, error=ValueError)
        if name == "size":
            observe(request, api, ([1, 2],), {"axis": 1}, error=ValueError)
    else:
        for value in ("hello", b"hello", object(), range(3), iter(range(3))):
            assert observe(request, api, (value,), {}) == ref(value)


@pytest.mark.parametrize("api", apis({"result_type"}))
def test_result_type_inputs(request, api):
    for dtypes in product((float, int, bool), repeat=2):
        for args in (
            dtypes,
            tuple(d(1) for d in dtypes),
            tuple(nv.ones(3, dtype=d) for d in dtypes),
            (dtypes[0], nv.ones(3, dtype=dtypes[1])),
        ):
            actual = observe(request, api, args, {})
            expected = {
                np.dtype(float): float,
                np.dtype(int): int,
                np.dtype(bool): bool,
            }[np.result_type(*dtypes)]
            assert actual is expected
    observe(request, api, (), {}, error=TypeError)
    observe(request, api, (np.dtype("float64"),), {}, error=TypeError)
    observe(request, api, ("unsupported",), {}, error=TypeError)


@pytest.mark.parametrize(
    "api", apis({"atleast_1d", "atleast_2d", "broadcast_arrays", "broadcast_shapes"})
)
def test_broadcast_inputs(request, api):
    name = api.rsplit(".", 1)[-1]
    ref = getattr(np, name)
    if name == "broadcast_shapes":
        for shapes in (
            (),
            ((),),
            (3,),
            ((3, 1), (1, 5)),
            ((2, 1, 3, 1), (1, 4, 1, 5)),
            ((0, 3), (1, 3)),
        ):
            assert observe(request, api, shapes, {}) == ref(*shapes)
        observe(request, api, ((2,), (3,)), {}, error=ValueError)
        observe(request, api, ((-1,),), {}, error=ValueError)
        return
    if name == "broadcast_arrays":
        for shapes in (
            ((3, 1), (1, 5)),
            ((2, 1, 3, 1), (1, 4, 1, 5)),
            ((0, 3), (1, 3)),
            ((3,), (3,)),
        ):
            args = tuple(nv.ones(shape, dtype=int) for shape in shapes)
            result = observe(request, api, args, {})
            expected = ref(*(np.asarray(a) for a in args))
            for a, b, source in zip(result, expected, args, strict=True):
                np.testing.assert_array_equal(a, b, strict=True)
                assert a.readonly
                if a.size:
                    assert np.shares_memory(np.asarray(a), np.asarray(source))
        source = nv.arange(17)[::-2]
        result = observe(request, api, (source, source), {})
        for a in result:
            np.testing.assert_array_equal(a, source, strict=True)
            assert a.readonly
        observe(request, api, ([1, 2], [1, 2, 3]), {}, error=ValueError)
        return
    for args in (
        (3,),
        ([1, 2],),
        (nv.arange(7)[::-2],),
        (nv.ones((2, 1, 3)),),
        (3, [1, 2], nv.ones((2, 3))),
    ):
        result = observe(request, api, args, {})
        expected = ref(*args)
        if len(args) > 1:
            for a, b in zip(result, expected, strict=True):
                np.testing.assert_array_equal(a, b, strict=True)
        else:
            np.testing.assert_array_equal(result, expected, strict=True)
    observe(request, api, (), {}, error=TypeError)


@pytest.mark.parametrize("api", apis({"array", "asarray"}))
@pytest.mark.parametrize("dtype", (None, float, int, bool))
def test_non_array_zero_dimensional_object_rejected(request, api, dtype):
    # A NumPy dtype advertises shape=() but does not implement scalar indexing.
    kwargs = {} if dtype is None else {"dtype": dtype}
    observe(request, api, (np.dtype("float64"),), kwargs, error=TypeError)
