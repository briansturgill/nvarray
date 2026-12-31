"""Named reduction paths across every supported dtype and array rank."""

import warnings

import numpy as np
import pytest

import nvarray as nv
from bool_rule import refuses
from tests.test_public_paths import ENTRIES, observe

REDUCTIONS = {
    "all",
    "any",
    "amax",
    "amin",
    "argmax",
    "argmin",
    "count_nonzero",
    "max",
    "mean",
    "min",
    "nanmax",
    "nanmin",
    "nansum",
    "prod",
    "ptp",
    "std",
    "sum",
    "var",
}
APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature
    and api.rsplit(".", 1)[-1] in REDUCTIONS
    and {"axis", "keepdims"} <= signature.parameters.keys()
]


def datasets(dtype, owned):
    for shape, layout in (
        ((17,), "dense"),
        ((3, 18), "stepped"),
        ((3, 4, 7), "column"),
        ((2, 3, 2, 5), "reversed"),
        ((0, 5), "empty"),
        ((2, 0, 3), "empty"),
    ):
        values = (np.arange(np.prod(shape)).reshape(shape) % 5 - 2).astype(dtype)
        if dtype is float:
            values /= 3
        if layout == "column":
            values = np.asfortranarray(values)
        if owned and layout == "column":
            native = nv.asarray(np.ascontiguousarray(values.T), copy=True).T
        elif owned:
            native = nv.asarray(values, copy=True)
        else:
            native = nv.asarray(values, copy=False)
        if layout == "stepped":
            values, native = values[:, ::2], native[:, ::2]
        elif layout == "reversed":
            values, native = values[::-1, :, :, ::-1], native[::-1, :, :, ::-1]
        yield native, values
    if dtype is float:
        values = np.array(
            [[np.nan, 0.0, -0.0, 2.0], [np.inf, -np.inf, 3.0, -1.0], [np.nan] * 4]
        )
        yield nv.asarray(values, copy=owned), values


def assert_value(actual, expected):
    np.testing.assert_allclose(
        actual, expected, rtol=2e-10, atol=2e-13, strict=True, equal_nan=True
    )
    if np.asarray(expected).ndim == 0:
        assert (
            type(actual)
            is {"f": float, "i": int, "b": bool}[np.asarray(expected).dtype.kind]
        )


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_reduction_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    _, _, signature = ENTRIES[api]
    reference = getattr(np, name)
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for source, raw in datasets(dtype, owned):
            axes = (None, *range(source.ndim), -1)
            if name in ("sum", "mean"):
                axes = (*axes, (), (0,), (0, -1) if source.ndim > 1 else (0,))
            options = [{}] + [
                dict(axis=axis, keepdims=keepdims)
                for axis in axes
                for keepdims in (False, True)
            ]
            for kw in options:
                if refuses(name, dtype):
                    observe(request, api, (source,), kw, error=TypeError)
                    continue
                try:
                    expected = reference(raw, **kw)
                except (TypeError, ValueError) as exc:
                    observe(request, api, (source,), kw, error=type(exc))
                    continue
                actual = observe(request, api, (source,), kw)
                assert_value(actual, expected)
                if "out" not in signature.parameters:
                    continue
                if np.asarray(expected).ndim == 0:
                    observe(
                        request,
                        api,
                        (source,),
                        {**kw, "out": nv.empty(1, dtype=type(actual))},
                        error=ValueError,
                    )
                    continue
                dtype_out = {"f": float, "i": int, "b": bool}[expected.dtype.kind]
                for stepped in (True, False):
                    shape = (
                        (*expected.shape[:-1], 2 * expected.shape[-1] + 1)
                        if stepped
                        else expected.shape
                    )
                    backing = nv.full(shape, 1, dtype=dtype_out)
                    target = backing[..., 1::2] if stepped else backing
                    stored = observe(request, api, (source,), {**kw, "out": target})
                    assert stored is target
                    assert_value(stored, expected)
                    if stepped:
                        np.testing.assert_array_equal(np.asarray(backing)[..., ::2], 1)
        source = nv.asarray([1, 2, 3])
        observe(request, api, (source,), {"axis": 1}, error=ValueError)
        if not api.startswith("nvarray.nvarray."):
            observe(request, api, (object(),), {}, error=TypeError)
