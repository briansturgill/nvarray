"""Exercise axis selection and dimension retention on distinguishable inputs."""

import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES

AXIS_APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature and "axis" in signature.parameters
]


def compare(actual, expected):
    if isinstance(expected, (tuple, list)):
        assert len(actual) == len(expected)
        for result, reference in zip(actual, expected, strict=True):
            compare(result, reference)
    else:
        np.testing.assert_allclose(
            actual, expected, rtol=2e-13, atol=2e-13, strict=True
        )


def arguments(name, backend, reversed_view):
    data = (np.arange(48).reshape(4, 2, 6) % 7 - 2).astype(float)
    if name == "size":
        data = data.astype(int)
    if name in ("sort", "argsort", "unique"):
        data = data.astype(int)
    if name == "squeeze":
        data = data[:, :1, :]
    if reversed_view:
        data = data[::-1, :, ::-1]
    source = backend.asarray(data)
    if name == "linspace":
        data = data[0]
        source = backend.asarray(data)
        return (source, source + 2, 3)
    if name in ("concatenate", "stack"):
        return ((source, source + 1),)
    if name == "vecdot":
        return (source, source + 1)
    if name in ("split", "array_split", "repeat"):
        return (source, 2)
    if name == "roll":
        return (source, 1)
    if name == "take":
        return (source, [1, 0])
    return (source,)


@pytest.mark.parametrize("api", AXIS_APIS)
@pytest.mark.parametrize("reversed_view", [False, True])
def test_public_axis_values(api, reversed_view):
    _, operation, signature = ENTRIES[api]
    name = api.rsplit(".", 1)[-1]
    reference = np.linalg.norm if name == "norm" else getattr(np, name)
    reference_options = {"kind": "stable"} if name in ("sort", "argsort") else {}
    native_args, numpy_args = arguments(name, nv, reversed_view), arguments(
        name, np, reversed_view
    )
    required = (
        signature.parameters["axis"].default is signature.parameters["axis"].empty
    )
    if not required:
        compare(operation(*native_args), reference(*numpy_args, **reference_options))
    if name == "unique":
        axes, invalid = (0, None), (1, 2, -1, -3, 3)
    elif name == "squeeze":
        axes, invalid = (1, -2, None), (0, 3, -4)
    elif name in ("expand_dims", "stack"):
        axes, invalid = (0, 1, 2, 3, -1, -4), (4, -5)
    elif name == "linspace":
        axes, invalid = (0, 1, 2, -1, -3), (3, -4)
    else:
        axes, invalid = (0, 1, 2, -1, -3), (3, -4)
    if name in (
        "all",
        "any",
        "amax",
        "amin",
        "argmax",
        "argmin",
        "count_nonzero",
        "cumprod",
        "cumsum",
        "mean",
        "nanmax",
        "nanmin",
        "nansum",
        "prod",
        "ptp",
        "repeat",
        "roll",
        "size",
        "sort",
        "argsort",
        "std",
        "sum",
        "take",
        "var",
        "norm",
        "max",
        "min",
        "flip",
        "concatenate",
    ):
        axes = (*axes, None)
    if name in ("sum", "mean", "flip", "roll", "norm"):
        axes = (*axes, (0, 2), (-3, -1))
    if name == "squeeze":
        axes = (*axes, (1,))
    for axis in axes:
        options = {"axis": axis}
        compare(
            operation(*native_args, **options),
            reference(*numpy_args, **options, **reference_options),
        )
        if "keepdims" in signature.parameters:
            for keepdims in (False, True):
                options["keepdims"] = keepdims
                expected = reference(*numpy_args, **options, **reference_options)
                compare(operation(*native_args, **options), expected)
                if keepdims and "out" in signature.parameters:
                    dtype = {"f": float, "i": int, "b": bool}[
                        np.asarray(expected).dtype.kind
                    ]
                    out = nv.empty(expected.shape, dtype=dtype)
                    assert operation(*native_args, out=out, **options) is out
                    compare(out, expected)
    for axis in (*invalid, "bad"):
        errors = (
            (NotImplementedError, TypeError)
            if name == "unique"
            else (ValueError, IndexError, TypeError)
        )
        with pytest.raises(errors):
            operation(*native_args, axis=axis)


@pytest.mark.parametrize("dtype", [int, bool, float])
@pytest.mark.parametrize("axis", [(0, 2), (1, 2), (2, 0), (1,), (-1,)])
@pytest.mark.parametrize("order", [None, 1, 2, -1, -2, float("inf"), -float("inf")])
@pytest.mark.parametrize("reversed_view", [False, True])
def test_norm_integer_explicit_axes(dtype, axis, order, reversed_view):
    raw = np.arange(120).reshape(4, 5, 6)
    data = raw % 3 == 0 if dtype is bool else (raw % 11 + 1).astype(dtype)
    if reversed_view:
        data = data[::-1, :, ::-1]
    a = nv.asarray(data)
    with np.errstate(divide="ignore", invalid="ignore"), warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected = np.linalg.norm(data, ord=order, axis=axis)
        actual = nv.linalg.norm(a, ord=order, axis=axis)
    np.testing.assert_allclose(actual, expected, rtol=2e-10, atol=2e-11, strict=True)


@pytest.mark.parametrize("dtype", [int, bool, float])
@pytest.mark.parametrize("axis", [(0, 2), (1, 2)])
@pytest.mark.parametrize("order", ["fro", "nuc"])
@pytest.mark.parametrize("reversed_view", [False, True])
def test_norm_integer_matrix_orders(dtype, axis, order, reversed_view):
    raw = np.arange(120).reshape(4, 5, 6)
    data = raw % 3 == 0 if dtype is bool else (raw % 11 + 1).astype(dtype)
    if reversed_view:
        data = data[::-1, :, ::-1]
    result = nv.linalg.norm(nv.asarray(data), axis=axis, ord=order, keepdims=True)
    expected = np.linalg.norm(data, axis=axis, ord=order, keepdims=True)
    np.testing.assert_allclose(result, expected, rtol=2e-10, atol=2e-11, strict=True)
