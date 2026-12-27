"""Output overlap across independently imported buffers and dtypes."""

import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe
from tests.test_binary_input_paths import APIS as BINARY, reference_call, assert_result
from tests.test_unary_input_paths import (
    APIS as UNARY,
    reference as unary_reference,
    FLOAT_MATH,
)


def binary_kind(name):
    if name in {
        "bitwise_and",
        "bitwise_or",
        "bitwise_xor",
        "left_shift",
        "right_shift",
    }:
        return int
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
    }:
        return bool
    return float


def unary_kind(name):
    if name in {"invert", "bitwise_not", "bitwise_invert"}:
        return int
    if name in {
        "logical_not",
        "signbit",
        "isnan",
        "isinf",
        "isfinite",
        "isposinf",
        "isneginf",
    }:
        return bool
    return float


def same_type_backing(n, dtype, step):
    raw = np.arange((n + 2) * abs(step), dtype=np.int64) % 7 + 1
    if dtype is bool:
        raw = raw % 3 == 0
    else:
        raw = raw.astype(dtype)
    return raw, raw[::step]


@pytest.mark.parametrize(
    "api", [a for a in BINARY if "out" in ENTRIES[a][2].parameters]
)
@pytest.mark.parametrize("step", (-2, 1, 2))
def test_binary_both_borrowed_inputs_overlap_output(request, api, step):
    name = api.rsplit(".", 1)[-1]
    dtype = binary_kind(name)
    for shape in ((17,), (3, 5, 3)):
        n = int(np.prod(shape))
        raw, logical = same_type_backing(n, dtype, step)
        left, right, output = (
            logical[:-2].reshape(shape),
            logical[2:].reshape(shape),
            logical[1:-1].reshape(shape),
        )
        saved = raw.copy()
        a, b, target = (
            nv.asarray(value, copy=False) for value in (left, right, output)
        )
        expected = reference_call(name, (left.copy(), right.copy()))
        out = (target, nv.empty(shape, dtype=dtype)) if name == "divmod" else target
        actual = observe(request, api, (a, b), {"out": out})
        if name == "divmod":
            assert all(value is dest for value, dest in zip(actual, out, strict=True))
            primary = expected[0]
        else:
            assert actual is target
            primary = expected
        assert_result(actual, expected)
        expected_raw = saved.copy()
        expected_raw[::step][1:-1] = np.asarray(primary).reshape(-1)
        np.testing.assert_array_equal(raw, expected_raw, strict=True)


@pytest.mark.parametrize("api", [a for a in UNARY if "out" in ENTRIES[a][2].parameters])
@pytest.mark.parametrize("step", (-2, 1, 2))
def test_unary_borrowed_input_overlaps_output(request, api, step):
    name = api.rsplit(".", 1)[-1]
    dtype = unary_kind(name)
    for shape in ((17,), (3, 5, 3)):
        n = int(np.prod(shape))
        raw, logical = same_type_backing(n, dtype, step)
        source, output = logical[:-2].reshape(shape), logical[1:-1].reshape(shape)
        saved = raw.copy()
        a, target = (nv.asarray(value, copy=False) for value in (source, output))
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore", RuntimeWarning)
            expected = unary_reference(name, source.copy(), dtype)
            actual = observe(request, api, (a,), {"out": target})
        assert actual is target
        assert_result(actual, expected)
        # Only the output may have changed. NumPy's own last bits vary by processor.
        expected_raw = saved.copy()
        expected_raw[::step][1:-1] = np.asarray(actual).reshape(-1)
        np.testing.assert_array_equal(raw, expected_raw, strict=True)


@pytest.mark.parametrize(
    "api",
    [
        a
        for a in BINARY
        if a.rsplit(".", 1)[-1]
        not in {"bitwise_and", "bitwise_or", "bitwise_xor", "left_shift", "right_shift"}
    ],
)
def test_binary_cross_dtype_borrowed_output(request, api):
    name = api.rsplit(".", 1)[-1]
    for n in (17, 129):
        raw = (np.arange(n + 1, dtype=np.int64) % 5) + 1
        other = np.arange(n, dtype=float) % 3 + 1
        expected = reference_call(name, (raw[:-1].copy(), other))
        primary = expected[0] if name == "divmod" else expected
        if primary.dtype.kind == "b":
            output = raw.view(np.uint8)[8 : 8 + n].view(bool)
        else:
            output = raw.view(float)[1:]
        saved = raw.copy()
        a, b, target = (
            nv.asarray(raw[:-1], copy=False),
            nv.asarray(other),
            nv.asarray(output, copy=False),
        )
        out = (target, nv.empty(n, dtype=float)) if name == "divmod" else target
        actual = observe(request, api, (a, b), {"out": out})
        assert_result(actual, expected)
        if name == "divmod":
            assert actual[0] is target and actual[1] is out[1]
        else:
            assert actual is target
        expected_raw = saved.copy()
        if primary.dtype.kind == "b":
            expected_raw.view(np.uint8)[8 : 8 + n] = primary
        else:
            expected_raw.view(float)[1:] = primary
        np.testing.assert_array_equal(raw.view(np.uint8), expected_raw.view(np.uint8))


@pytest.mark.parametrize(
    "api",
    [
        a
        for a in UNARY
        if a.rsplit(".", 1)[-1]
        in FLOAT_MATH
        | {
            "isnan",
            "isinf",
            "isfinite",
            "isposinf",
            "isneginf",
            "signbit",
            "logical_not",
        }
    ],
)
def test_unary_cross_dtype_borrowed_output(request, api):
    name = api.rsplit(".", 1)[-1]
    for n in (17, 129):
        raw = np.arange(n + 1, dtype=np.int64) % 4
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore", RuntimeWarning)
            expected = unary_reference(name, raw[:-1].copy(), int)
            output = (
                raw.view(np.uint8)[8 : 8 + n].view(bool)
                if expected.dtype.kind == "b"
                else raw.view(float)[1:]
            )
            saved = raw.copy()
            a, target = nv.asarray(raw[:-1], copy=False), nv.asarray(output, copy=False)
            actual = observe(request, api, (a,), {"out": target})
        assert actual is target
        assert_result(actual, expected)
        expected_raw = saved.copy()
        if expected.dtype.kind == "b":
            expected_raw.view(np.uint8)[8 : 8 + n] = expected
        else:
            expected_raw.view(float)[1:] = expected
        # The specified result can have a different NaN encoding than the
        # reference on a platform. Check unchanged raw bytes separately.
        if expected.dtype.kind == "b":
            np.testing.assert_array_equal(
                raw.view(np.uint8), expected_raw.view(np.uint8)
            )
        else:
            assert raw[0] == saved[0]
