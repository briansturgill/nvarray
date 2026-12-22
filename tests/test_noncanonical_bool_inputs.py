"""Check every numeric consumer of borrowed Boolean truth bytes."""

import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe
from tests.test_binary_input_paths import APIS as BINARY, reference_call, assert_result
from tests.test_unary_input_paths import APIS as UNARY, reference as unary_reference


def sources():
    for shape, layout in (
        ((65,), "dense"),
        ((5, 34), "step"),
        ((4, 2, 17), "reversed"),
        ((3, 2, 2, 17), "column"),
        ((3, 0, 5), "empty"),
    ):
        raw = np.resize(
            np.array([0, 1, 2, 127, 128, 255, 0, 255], dtype=np.uint8), shape
        )
        if layout == "column":
            raw = np.asfortranarray(raw)
        source = nv.asarray(raw.view(bool), copy=False)
        if layout == "step":
            raw, source = raw[..., ::2], source[..., ::2]
        elif layout == "reversed":
            raw, source = raw[::-1, :, ::-1], source[::-1, :, ::-1]
        yield source, raw


def canonical(value):
    if isinstance(value, tuple):
        return tuple(canonical(v) for v in value)
    if isinstance(value, nv.nvarray) and value.dtype is bool:
        return np.asarray(value).view(np.uint8) != 0
    return value


def compare(request, api, arguments, expected):
    actual = observe(request, api, arguments, {})
    assert_result(canonical(actual), expected)
    if "out" not in ENTRIES[api][2].parameters:
        return
    results = actual if isinstance(actual, tuple) else (actual,)
    targets = []
    for result in results:
        shape = (*result.shape[:-1], result.shape[-1] * 2 + 1)
        if result.dtype is bool:
            buffer = np.full(shape, 237, dtype=np.uint8)
            backing = nv.asarray(buffer.view(bool), copy=False)
        else:
            buffer = np.full(shape, 41, dtype=result.dtype)
            backing = nv.asarray(buffer, copy=False)
        targets.append(
            (backing[..., 1::2], buffer, 237 if result.dtype is bool else 41)
        )
    destinations = tuple(t[0] for t in targets)
    out = destinations if isinstance(actual, tuple) else destinations[0]
    result = observe(request, api, arguments, {"out": out})
    parts = result if isinstance(result, tuple) else (result,)
    assert all(value is dest for value, dest in zip(parts, destinations, strict=True))
    assert_result(canonical(result), expected)
    for _, buffer, sentinel in targets:
        np.testing.assert_array_equal(buffer[..., ::2], sentinel)


@pytest.mark.parametrize("api", BINARY)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_binary_noncanonical_boolean(request, api, dtype):
    name = api.rsplit(".", 1)[-1]
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for source, bytes_ in sources():
            reference = bytes_ != 0
            saved = bytes_.copy()
            if dtype is bool:
                other_bytes = np.resize(
                    np.array([255, 0, 3, 0, 9], np.uint8), source.shape
                )
                other = other_bytes != 0
                right = nv.asarray(other_bytes.view(bool), copy=False)
            else:
                other = (np.arange(source.size).reshape(source.shape) % 3 + 1).astype(
                    dtype
                )
                right = nv.asarray(other, copy=True)
            for args, refs in (
                ((source, right), (reference, other)),
                ((right, source), (other, reference)),
                ((source, dtype(2)), (reference, dtype(2))),
                ((dtype(2), source), (dtype(2), reference)),
            ):
                try:
                    expected = reference_call(name, refs)
                except TypeError:
                    observe(request, api, args, {}, error=TypeError)
                    continue
                compare(request, api, args, expected)
            np.testing.assert_array_equal(bytes_, saved)


@pytest.mark.parametrize("api", UNARY)
def test_unary_noncanonical_boolean(request, api):
    name = api.rsplit(".", 1)[-1]
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for source, bytes_ in sources():
            saved = bytes_.copy()
            try:
                expected = unary_reference(name, bytes_ != 0, bool)
            except TypeError:
                observe(request, api, (source,), {}, error=TypeError)
                continue
            compare(request, api, (source,), expected)
            np.testing.assert_array_equal(bytes_, saved)
