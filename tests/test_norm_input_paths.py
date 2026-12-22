"""Exercise explicit norm orders and axes through both published spellings."""

import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

APIS = [api for api in ENTRIES if api.rsplit(".", 1)[-1] == "norm"]


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_norm_inputs(request, api, dtype, owned):
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for shape, layout in (
            ((129,), "dense"),
            ((0,), "dense"),
            ((129,), "reverse"),
            ((3, 18), "step"),
            ((3, 4, 7), "column"),
            ((2, 3, 2, 5), "reverse"),
            ((0, 5), "dense"),
            ((5, 0), "dense"),
            ((0, 0, 3), "dense"),
            ((2, 0, 3), "dense"),
        ):
            raw = (np.arange(np.prod(shape)).reshape(shape) % 7 - 3).astype(dtype)
            if dtype is float:
                raw /= 3
            if layout == "column":
                raw = np.asfortranarray(raw)
            if owned and layout == "column":
                source = nv.asarray(np.ascontiguousarray(raw.T), copy=True).T
            else:
                source = nv.asarray(raw, copy=owned)
            if layout == "reverse":
                raw, source = raw[..., ::-1], source[..., ::-1]
            elif layout == "step":
                raw, source = raw[..., ::2], source[..., ::2]
            options = [{}]
            if source.ndim <= 2:
                options.extend(
                    dict(ord=order, keepdims=keepdims)
                    for order in (0, 1, 2, -1, -2, 2.5, np.inf, -np.inf, "fro", "nuc")
                    for keepdims in (False, True)
                )
            for axis in (0, -1, (0,)):
                options.extend(
                    dict(axis=axis, ord=order, keepdims=keepdims)
                    for order in (
                        None,
                        0,
                        1,
                        2,
                        -1,
                        -2,
                        2.5,
                        np.inf,
                        -np.inf,
                        "fro",
                        "nuc",
                    )
                    for keepdims in (True, False)
                )
            if source.ndim >= 2:
                options.extend(
                    dict(axis=(0, -1), ord=order, keepdims=keepdims)
                    for order in (
                        None,
                        "fro",
                        "nuc",
                        0,
                        1,
                        -1,
                        2,
                        -2,
                        2.5,
                        np.inf,
                        -np.inf,
                    )
                    for keepdims in (True, False)
                )
            for kw in options:
                try:
                    expected = np.linalg.norm(raw, **kw)
                except (TypeError, ValueError) as exc:
                    observe(request, api, (source,), kw, error=type(exc))
                    continue
                actual = observe(request, api, (source,), kw)
                np.testing.assert_allclose(
                    actual,
                    expected,
                    rtol=2e-10,
                    atol=2e-13,
                    strict=True,
                    equal_nan=True,
                )
                if np.asarray(expected).ndim == 0:
                    assert type(actual) is float
        source = nv.asarray([[1.0, 2.0], [3.0, 4.0]])
        observe(request, api, (source,), {"axis": 2}, error=ValueError)
        observe(request, api, (source,), {"axis": (0, 0)}, error=ValueError)
        observe(request, api, (source,), {"ord": 3}, error=ValueError)
        observe(request, api, (object(),), {}, error=TypeError)
