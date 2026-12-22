"""Named elementwise unary entry points across storage types and layouts."""

import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

FLOAT_MATH = {
    "arccos",
    "arcsin",
    "arctan",
    "arccosh",
    "arcsinh",
    "arctanh",
    "cos",
    "sin",
    "tan",
    "cosh",
    "sinh",
    "tanh",
    "exp",
    "expm1",
    "log",
    "log1p",
    "log2",
    "log10",
    "sqrt",
    "radians",
    "degrees",
    "deg2rad",
    "rad2deg",
    "rint",
}
ELEMENTWISE = FLOAT_MATH | {
    "abs",
    "absolute",
    "positive",
    "negative",
    "invert",
    "bitwise_not",
    "bitwise_invert",
    "logical_not",
    "square",
    "reciprocal",
    "floor",
    "ceil",
    "trunc",
    "round",
    "around",
    "sign",
    "signbit",
    "isfinite",
    "isnan",
    "isinf",
    "isposinf",
    "isneginf",
}
APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature
    and api.rsplit(".", 1)[-1] in ELEMENTWISE
    and "value" in signature.parameters
]


def fixture(shape, dtype):
    raw = (np.arange(np.prod(shape), dtype=np.int64).reshape(shape) % 7) - 3
    return (raw.astype(float) / 4) if dtype is float else raw.astype(dtype)


def value_cases(dtype, owned):
    yield dtype(0), dtype(0)
    yield (0.25 if dtype is float else dtype(1)), (0.25 if dtype is float else dtype(1))
    for shape, layout in (
        ((17,), "dense"),
        ((4, 10), "stepped"),
        ((3, 4, 14), "reversed"),
        ((2, 3, 2, 5), "column"),
        ((0, 5), "empty"),
    ):
        raw = fixture(shape, dtype)
        if layout == "column":
            raw = np.asfortranarray(raw)
        if owned and raw.flags.f_contiguous and not raw.flags.c_contiguous:
            a = nv.asarray(np.ascontiguousarray(raw.T), copy=True).T
        else:
            a = nv.asarray(raw, copy=owned)
        assert a.strides == raw.strides or raw.size == 0
        if layout == "stepped":
            raw, a = raw[..., ::2], a[..., ::2]
        elif layout == "reversed":
            raw, a = raw[..., ::-2], a[..., ::-2]
        elif layout == "column":
            raw, a = raw[:, ::-1], a[:, ::-1]
        yield a, raw


def reference(name, value, dtype):
    if dtype is bool and name in ("sign", "round", "around"):
        # The existing nvarray operation preserves the input truth values.
        return np.asarray(value, dtype=bool)
    if name in FLOAT_MATH:
        value = np.asarray(value, dtype=np.float64)
    return getattr(np, name)(value)


def assert_value(actual, expected):
    expected = np.asarray(expected)
    if expected.dtype.kind == "i":
        expected = expected.astype(np.int64, copy=False)
    np.testing.assert_allclose(
        actual, expected, rtol=2e-13, atol=2e-13, strict=True, equal_nan=True
    )


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_unary_input_layouts(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    _, _, signature = ENTRIES[api]
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for native_arg, numpy_arg in value_cases(dtype, owned):
            try:
                expected = reference(name, numpy_arg, dtype)
            except TypeError:
                observe(request, api, (native_arg,), {}, error=TypeError)
                continue
            actual = observe(request, api, (native_arg,), {})
            assert_value(actual, expected)
            if not isinstance(native_arg, nv.nvarray):
                assert (
                    type(actual)
                    is {"f": float, "i": int, "b": bool}[
                        np.asarray(expected).dtype.kind
                    ]
                )
                if "out" in signature.parameters:
                    if name in ("round", "around"):
                        target = nv.empty(1, dtype=type(actual))
                        observe(
                            request,
                            api,
                            (native_arg,),
                            {"out": target},
                            error=ValueError,
                        )
                    else:
                        target = nv.empty(3, dtype=type(actual))
                        assert (
                            observe(request, api, (native_arg,), {"out": target})
                            is target
                        )
                        np.testing.assert_allclose(
                            target, np.full(target.shape, actual), strict=True
                        )
                continue
            if "out" in signature.parameters:
                for stepped in (False, True):
                    shape = (
                        (*actual.shape[:-1], 2 * actual.shape[-1] + 1)
                        if stepped
                        else actual.shape
                    )
                    backing = nv.full(
                        shape, True if actual.dtype is bool else 41, dtype=actual.dtype
                    )
                    target = backing[..., 1::2] if stepped else backing
                    assert (
                        observe(request, api, (native_arg,), {"out": target}) is target
                    )
                    assert_value(target, expected)
                    if stepped:
                        np.testing.assert_array_equal(
                            np.asarray(backing)[..., ::2],
                            True if backing.dtype is bool else 41,
                        )


@pytest.mark.parametrize(
    "api",
    [
        api
        for api in APIS
        if api.rsplit(".", 1)[-1] in {"radians", "degrees", "deg2rad", "rad2deg"}
    ],
)
@pytest.mark.parametrize("value", [False, True, -3, 0, -0.0, 2.5])
def test_scalar_angle_outputs(request, api, value):
    name = api.rsplit(".", 1)[-1]
    expected = getattr(np, name)(float(value))
    result = observe(request, api, (value,), {})
    assert type(result) is float
    np.testing.assert_allclose(result, expected, strict=True)
    assert np.signbit(result) == np.signbit(expected)
    for target in (nv.zeros(1), nv.zeros(4), nv.zeros(8)[::2]):
        assert observe(request, api, (value,), {"out": target}) is target
        np.testing.assert_array_equal(
            target, np.full(target.shape, expected), strict=True
        )
    array_result = observe(request, api, (nv.asarray([value]),), {})
    np.testing.assert_allclose(array_result, [expected], strict=True)


@pytest.mark.parametrize("api", APIS)
def test_unary_invalid_input(request, api):
    observe(request, api, (object(),), {}, error=TypeError)


@pytest.mark.parametrize(
    "api", [api for api in APIS if "out" in ENTRIES[api][2].parameters]
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_unary_shifted_output(request, api, owned):
    name = api.rsplit(".", 1)[-1]
    dtype = (
        int
        if name in {"invert", "bitwise_not", "bitwise_invert"}
        else (
            bool
            if name in {
                "logical_not",
                "signbit",
                "isnan",
                "isinf",
                "isfinite",
                "isposinf",
                "isneginf",
            }
            else float
        )
    )
    for shape in ((17,), (2, 3, 4)):
        values = fixture((int(np.prod(shape)) + 1,), dtype)
        a = nv.asarray(values.copy(), copy=owned)
        source, target = a[:-1].reshape(shape), a[1:].reshape(shape)
        with np.errstate(all="ignore"), warnings.catch_warnings():
            warnings.simplefilter("ignore", RuntimeWarning)
            expected = reference(name, values[:-1].reshape(shape), dtype)
            actual = observe(request, api, (source,), {"out": target})
        assert actual is target
        assert_value(actual, expected)
        assert a[0] == values[0]
