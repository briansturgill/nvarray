"""Distinguish tolerance, NaN equality, shape and input storage behavior."""

from itertools import product
import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature
    and api.rsplit(".", 1)[-1] in {"isclose", "allclose", "array_equal", "array_equiv"}
]


def inputs(shape, dtype, owned, layout):
    raw = (np.arange(np.prod(shape), dtype=np.int64).reshape(shape) % 7 - 3).astype(
        dtype
    )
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
    return source, raw


def check(request, api, args, reference_args, options):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    try:
        expected = reference(*reference_args, **options)
    except ValueError:
        observe(request, api, args, options, error=ValueError)
        return
    actual = observe(request, api, args, options)
    np.testing.assert_array_equal(actual, expected, strict=True)
    if np.asarray(expected).ndim == 0:
        assert type(actual) is bool


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_comparison_inputs(request, api, left_dtype, right_dtype, owned):
    name = api.rsplit(".", 1)[-1]
    with np.errstate(all="ignore"), warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        for shape, other, layout in [
            ((17,), (17,), "dense"),
            ((3, 12), (1, 12), "step"),
            ((2, 3, 5), (2, 1, 5), "column"),
            ((2, 3, 2, 5), (1, 3, 1, 5), "reverse"),
            ((0, 4), (1, 4), "dense"),
        ]:
            a, raw = inputs(shape, left_dtype, owned, layout)
            b, ref = inputs(other, right_dtype, owned, layout)
            for args, refs in [((a, b), (raw, ref)), ((b, a), (ref, raw))]:
                check(request, api, args, refs, {})
                if name in ("isclose", "allclose"):
                    for options in (
                        {"rtol": 0.2, "atol": 0.0},
                        {"rtol": 0.0, "atol": 0.4},
                    ):
                        check(request, api, args, refs, options)
        a, raw = inputs((17,), left_dtype, owned, "reverse")
        for value in (right_dtype(0), right_dtype(1)):
            check(request, api, (a, value), (raw, value), {})
            check(request, api, (value, a), (value, raw), {})
            check(request, api, (left_dtype(1), value), (left_dtype(1), value), {})
        if left_dtype is right_dtype is float:
            raw = np.array([np.nan, np.inf, -np.inf, 0.0, -0.0, 1.0])
            a, b = nv.asarray(raw.copy(), copy=owned), nv.asarray(
                raw.copy(), copy=owned
            )
            if name in ("array_equal", "isclose", "allclose"):
                for equal_nan in (False, True):
                    check(request, api, (a, b), (raw, raw), {"equal_nan": equal_nan})
            else:
                check(request, api, (a, b), (raw, raw), {})
        a, raw = inputs((2, 3), left_dtype, owned, "dense")
        b, ref = inputs((4, 2), right_dtype, owned, "dense")
        check(request, api, (a, b), (raw, ref), {})
        observe(request, api, (object(), a), {}, error=TypeError)
        observe(request, api, (a, object()), {}, error=TypeError)
