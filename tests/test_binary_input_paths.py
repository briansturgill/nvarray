"""Named elementwise binary entry points across operand types and layouts."""

import itertools
import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

ELEMENTWISE = {
    "add",
    "subtract",
    "multiply",
    "divide",
    "true_divide",
    "floor_divide",
    "remainder",
    "mod",
    "divmod",
    "power",
    "pow",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "left_shift",
    "right_shift",
    "equal",
    "not_equal",
    "less",
    "less_equal",
    "greater",
    "greater_equal",
    "logical_and",
    "logical_or",
    "logical_xor",
    "minimum",
    "maximum",
    "fmin",
    "fmax",
    "hypot",
    "arctan2",
    "copysign",
}
APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature
    and api.rsplit(".", 1)[-1] in ELEMENTWISE
    and {"left", "right"} <= signature.parameters.keys()
]


def typed_values(shape, dtype, nonzero):
    values = np.arange(np.prod(shape), dtype=np.int64).reshape(shape) % 3
    if nonzero:
        values += 1
    return values.astype(dtype)


def native_view(values, owned):
    if owned and values.flags.f_contiguous and not values.flags.c_contiguous:
        return nv.asarray(np.ascontiguousarray(values.T), copy=True).T
    return nv.asarray(values, copy=owned)


def array_cases(left_dtype, right_dtype, name, owned):
    nonzero = name in (
        "divide",
        "true_divide",
        "floor_divide",
        "remainder",
        "mod",
        "divmod",
        "power",
        "pow",
    )
    for shape, other_shape, layout in (
        ((17,), (17,), "dense"),
        ((4, 10), (1, 10), "stepped"),
        ((3, 4, 14), (3, 1, 14), "stepped"),
        ((2, 3, 2, 5), (1, 3, 1, 5), "column"),
        ((4, 5), (1, 5), "empty"),
    ):
        left = typed_values(shape, left_dtype, nonzero)
        right = typed_values(other_shape, right_dtype, nonzero)
        if layout == "column":
            left, right = np.asfortranarray(left), np.asfortranarray(right)
        a, b = native_view(left, owned), native_view(right, owned)
        assert a.strides == left.strides and b.strides == right.strides
        if layout == "stepped":
            left, right = left[..., ::2], right[..., ::-2]
            a, b = a[..., ::2], b[..., ::-2]
        elif layout == "column":
            left, right = left[:, ::-1], right[:, ::-1]
            a, b = a[:, ::-1], b[:, ::-1]
        elif layout == "empty":
            left, a = left[:0], a[:0]
        yield (a, b), (left, right)
        yield (b, a), (right, left)
    left = typed_values((17,), left_dtype, nonzero)
    right = typed_values((17,), right_dtype, nonzero)
    yield (native_view(left, owned), right_dtype(2)), (left, right_dtype(2))
    yield (left_dtype(2), native_view(right, owned)), (left_dtype(2), right)


def reference_call(name, args):
    # The supported storage contract uses binary64 for these operations,
    # including when NumPy selects a smaller floating dtype for bool inputs.
    if name in ("hypot", "arctan2", "copysign"):
        args = tuple(
            np.asarray(a, dtype=np.float64) if isinstance(a, np.ndarray) else float(a)
            for a in args
        )
    return getattr(np, name)(*args)


def assert_result(actual, reference):
    outputs = actual if isinstance(actual, tuple) else (actual,)
    expected = reference if isinstance(reference, tuple) else (reference,)
    assert len(outputs) == len(expected)
    for result, expected_part in zip(outputs, expected, strict=True):
        value = np.asarray(expected_part)
        if value.dtype.kind == "i":
            value = value.astype(np.int64, copy=False)
        np.testing.assert_allclose(
            result, value, rtol=2e-13, atol=2e-13, strict=True, equal_nan=True
        )


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(itertools.product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_binary_input_layouts(request, api, left_dtype, right_dtype, owned):
    name = api.rsplit(".", 1)[-1]
    _, operation, signature = ENTRIES[api]
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for native_args, numpy_args in array_cases(
            left_dtype, right_dtype, name, owned
        ):
            try:
                expected = reference_call(name, numpy_args)
            except TypeError:
                observe(request, api, native_args, {}, error=TypeError)
                continue
            actual = observe(request, api, native_args, {})
            assert_result(actual, expected)
            if "out" not in signature.parameters:
                continue
            values = actual if isinstance(actual, tuple) else (actual,)
            for stepped in (False, True):
                backings = []
                targets = []
                for value in values:
                    shape = (
                        (*value.shape[:-1], 2 * value.shape[-1] + 1)
                        if stepped
                        else value.shape
                    )
                    backing = nv.full(
                        shape, True if value.dtype is bool else 41, dtype=value.dtype
                    )
                    backings.append(backing)
                    targets.append(backing[..., 1::2] if stepped else backing)
                out = tuple(targets) if isinstance(actual, tuple) else targets[0]
                stored = observe(request, api, native_args, {"out": out})
                parts = stored if isinstance(stored, tuple) else (stored,)
                assert all(
                    v is target for v, target in zip(parts, targets, strict=True)
                )
                assert_result(stored, expected)
                if stepped:
                    for backing in backings:
                        np.testing.assert_array_equal(
                            np.asarray(backing)[..., ::2],
                            True if backing.dtype is bool else 41,
                        )
        # A shape error is independent of the numeric types' valid cases.
        bad = (nv.zeros((2, 3), dtype=int), nv.zeros((4, 2), dtype=int))
        observe(request, api, bad, {}, error=ValueError)


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(itertools.product((float, int, bool), repeat=2))
)
def test_binary_python_scalars(request, api, left_dtype, right_dtype):
    name = api.rsplit(".", 1)[-1]
    for left_value, right_value in ((2, 1), (0, 2), (3, 2)):
        args = left_dtype(left_value), right_dtype(right_value)
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore", RuntimeWarning)
            try:
                expected = reference_call(name, args)
            except TypeError:
                observe(request, api, args, {}, error=TypeError)
                continue
            actual = observe(request, api, args, {})
            assert_result(actual, expected)
            outputs = actual if isinstance(actual, tuple) else (actual,)
            reference = expected if isinstance(expected, tuple) else (expected,)
            for value, ref in zip(outputs, reference, strict=True):
                assert (
                    type(value)
                    is {"f": float, "i": int, "b": bool}[np.asarray(ref).dtype.kind]
                )
            if "out" in ENTRIES[api][2].parameters:
                targets = tuple(nv.empty(3, dtype=type(value)) for value in outputs)
                out = targets if isinstance(actual, tuple) else targets[0]
                stored = observe(request, api, args, {"out": out})
                parts = stored if isinstance(stored, tuple) else (stored,)
                for part, target, value in zip(parts, targets, outputs, strict=True):
                    assert part is target
                    np.testing.assert_allclose(part, np.full((3,), value), strict=True)


@pytest.mark.parametrize("api", APIS)
def test_binary_invalid_inputs(request, api):
    source = nv.asarray([1, 2, 3])
    observe(request, api, (source, object()), {}, error=TypeError)
    observe(request, api, (object(), source), {}, error=TypeError)


@pytest.mark.parametrize(
    "api", [api for api in APIS if "out" in ENTRIES[api][2].parameters]
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_binary_shifted_output(request, api, owned):
    name = api.rsplit(".", 1)[-1]
    dtype = (
        int
        if name in {
            "bitwise_and",
            "bitwise_or",
            "bitwise_xor",
            "left_shift",
            "right_shift",
        }
        else (
            bool
            if name in {
                "equal",
                "not_equal",
                "less",
                "less_equal",
                "greater",
                "greater_equal",
                "logical_and",
                "logical_or",
                "logical_xor",
            }
            else float
        )
    )
    for shape in ((17,), (2, 3, 4)):
        raw = typed_values((int(np.prod(shape)) + 1,), dtype, dtype is not bool)
        rhs = typed_values(shape, dtype, dtype is not bool)
        if dtype is bool:
            rhs = np.logical_not(rhs)
        a, b = native_view(raw.copy(), owned), native_view(rhs, owned)
        source, target = a[:-1].reshape(shape), a[1:].reshape(shape)
        expected = reference_call(name, (raw[:-1].reshape(shape), rhs))
        out = (target, nv.empty(shape, dtype=dtype)) if name == "divmod" else target
        actual = observe(request, api, (source, b), {"out": out})
        if name == "divmod":
            assert all(value is dest for value, dest in zip(actual, out, strict=True))
        else:
            assert actual is target
        assert_result(actual, expected)
        assert a[0] == raw[0]
