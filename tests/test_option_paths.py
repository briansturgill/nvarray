"""Focused controls for public options whose effect must be distinguishable."""

import numpy as np
import pytest
import nvarray as nv
from tests.test_public_paths import ENTRIES


@pytest.mark.parametrize(
    "api",
    [
        "nvarray.isclose",
        "nvarray.logic.isclose",
        "nvarray.allclose",
        "nvarray.logic.allclose",
    ],
)
@pytest.mark.filterwarnings("ignore:One of rtol or atol is not valid:RuntimeWarning")
@pytest.mark.parametrize("reversed_view", [False, True])
def test_independent_tolerances(api, reversed_view):
    _, operation, _ = ENTRIES[api]
    ref = getattr(np, api.rsplit(".", 1)[-1])
    for pair, tol in [
        ((100.0, 101.0), dict(rtol=0.02, atol=0.0)),
        ((0.0, 0.01), dict(rtol=0.0, atol=0.02)),
        ((100.0, 101.0), dict(rtol=0.001, atol=0.0)),
        ((0.0, 0.01), dict(rtol=0.0, atol=0.001)),
        ((1.0, 1.0), dict(rtol=-1.0, atol=-1.0)),
        ((1.0, 2.0), dict(rtol=float("inf"), atol=0.0)),
    ]:
        a, b = (np.full(7, x) for x in pair)
        if reversed_view:
            a, b = a[::-1], b[::-1]
        aa, bb = nv.asarray(a), nv.asarray(b)
        np.testing.assert_array_equal(
            operation(aa, bb, **tol), ref(a, b, **tol), strict=True
        )
        np.testing.assert_array_equal(operation(aa, bb), ref(a, b), strict=True)
    for option in ("rtol", "atol"):
        with pytest.raises(TypeError):
            operation([1.0], [1.0], **{option: object()})


@pytest.mark.parametrize(
    "api",
    [
        "nvarray.sort",
        "nvarray.indexing.sort",
        "nvarray.argsort",
        "nvarray.indexing.argsort",
    ],
)
@pytest.mark.parametrize("descending", [False, True])
def test_supported_sort_kinds(api, descending):
    _, operation, _ = ENTRIES[api]
    values = np.array([[1, 3, 1, 2], [3, 1, 2, 1]])[:, ::-1]
    source = nv.asarray(values)
    name = api.rsplit(".", 1)[-1]
    keys = -values if descending else values
    expected = np.argsort(keys, axis=1, kind="stable")
    if name == "sort":
        expected = np.take_along_axis(values, expected, axis=1)
    for kind in (None, "stable", "mergesort"):
        np.testing.assert_array_equal(
            operation(source, axis=1, kind=kind, descending=descending),
            expected,
            strict=True,
        )
    for kind in ("quicksort", "heapsort", "bad", 42):
        with pytest.raises(ValueError):
            operation(source, kind=kind)


@pytest.mark.parametrize(
    "api", ["nvarray.meshgrid", "nvarray.shape_manipulation.meshgrid"]
)
@pytest.mark.parametrize("indexing", ["xy", "ij"])
@pytest.mark.parametrize("sparse", [False, True])
@pytest.mark.parametrize("copy", [False, True])
def test_meshgrid_copy_storage(api, indexing, sparse, copy):
    _, operation, _ = ENTRIES[api]
    raw1, raw2 = np.arange(3, dtype=np.int64), np.arange(4, dtype=float)
    a, b = nv.asarray(raw1), nv.asarray(raw2)
    results = operation(a, b, indexing=indexing, sparse=sparse, copy=copy)
    expected = np.meshgrid(raw1, raw2, indexing=indexing, sparse=sparse, copy=True)
    for result, reference in zip(results, expected, strict=True):
        np.testing.assert_array_equal(result, reference, strict=True)
    a[0] = 99
    if copy:
        assert results[0][0, 0] == 0
    else:
        assert results[0][0, 0] == 99
    if copy or sparse:
        results[0][0, 0] = 77
        assert a[0] == (99 if copy else 77)
    else:
        assert results[0].readonly
        with pytest.raises((TypeError, ValueError, BufferError)):
            results[0][0, 0] = 77
    with pytest.raises(ValueError):
        operation(a, b, indexing="bad", sparse=sparse, copy=copy)
