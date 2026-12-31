"""Named creation and conversion calls with ordinary Python and native inputs."""

import numpy as np
import pytest

import nvarray as nv
from tests.test_binary_input_paths import native_view
from tests.test_public_paths import ENTRIES, observe

CONVERSIONS = {"array", "asarray", "ascontiguousarray", "copy"}
LIKES = {"empty_like", "zeros_like", "ones_like", "full_like"}
CONVERSION_APIS = [
    api
    for api in sorted(ENTRIES)
    if api.rsplit(".", 1)[-1] in CONVERSIONS and not api.startswith("nvarray.nvarray.")
]
LIKE_APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in LIKES]


@pytest.mark.parametrize("api", CONVERSION_APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_conversion_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = (np.arange(np.prod(shape)).reshape(shape) % 7).astype(dtype)
        for order in ("C", "F"):
            values = np.array(raw, order=order)
            native = native_view(values, owned)
            for key in (Ellipsis, (..., slice(None, None, -2))):
                source, expected = native[key], values[key]
                if name == "asarray":
                    # Exercise the only direct foreign-array conversion boundary.
                    for input_value in (source, expected):
                        actual = observe(request, api, (input_value,), {})
                        np.testing.assert_array_equal(actual, expected, strict=True)
                        if actual.size:
                            assert np.shares_memory(
                                np.asarray(actual), np.asarray(input_value)
                            )
                        if input_value is source:
                            assert actual is source
                else:
                    actual = observe(request, api, (source,), {})
                    np.testing.assert_array_equal(actual, expected, strict=True)
                    if name == "ascontiguousarray":
                        assert np.asarray(actual).flags.c_contiguous
                    elif actual.size:
                        assert not np.shares_memory(
                            np.asarray(actual), np.asarray(source)
                        )
    # Ordinary Python scalars and sequences also exercise the input path.
    for value in ([dtype(0), dtype(2)], [[dtype(1)], [dtype(0)]]):
        result = observe(request, api, (value,), {})
        np.testing.assert_array_equal(result, np.asarray(value), strict=True)
    observe(request, api, ([[1, 2], [3]],), {}, error=ValueError)


@pytest.mark.parametrize("api", LIKE_APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_like_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = np.asfortranarray(
            (np.arange(np.prod(shape)).reshape(shape) % 7).astype(dtype)
        )
        a = native_view(raw, owned)
        source, value = a[..., ::-2], raw[..., ::-2]
        fills = (
            ((dtype(2), dtype(2)), (nv.asarray([dtype(1)]), [1]))
            if name == "full_like"
            else ((None, None),)
        )
        for fill, ref_fill in fills:
            args = (source, fill) if name == "full_like" else (source,)
            ref_args = (value, ref_fill) if name == "full_like" else (value,)
            result = observe(request, api, args, {})
            expected = reference(*ref_args)
            assert result.shape == value.shape and result.dtype is dtype
            if name == "empty_like":
                result[:] = dtype(1)
                expected[:] = 1
            np.testing.assert_array_equal(result, expected, strict=True)
            if result.size:
                assert not np.shares_memory(np.asarray(result), np.asarray(source))
    args = ([1, 2], 2) if name == "full_like" else ([1, 2],)
    result = observe(request, api, args, {})
    expected = reference(*args)
    if name == "empty_like":
        result[:] = 1
        expected[:] = 1
    np.testing.assert_array_equal(result, expected, strict=True)
    args = ([[1, 2], [3]], 2) if name == "full_like" else ([[1, 2], [3]],)
    observe(request, api, args, {}, error=ValueError)


ALLOCATION_APIS = [
    api
    for api in sorted(ENTRIES)
    if api.rsplit(".", 1)[-1] in {"zeros", "ones", "empty", "full"}
]


@pytest.mark.parametrize("api", ALLOCATION_APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_allocation_inputs(request, api, dtype):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for shape in (17, (0, 3), (2, 3, 5), (1, 2, 3, 5), ()):
        args = (shape, 2) if name == "full" else (shape,)
        actual = observe(request, api, args, {"dtype": dtype})
        expected = reference(*args, dtype=dtype)
        if shape == ():
            assert type(actual) is dtype
            if name != "empty":
                np.testing.assert_array_equal(actual, expected, strict=True)
        else:
            assert actual.dtype is dtype
            if name == "empty":
                actual[:] = dtype(1)
                expected[:] = 1
            np.testing.assert_array_equal(actual, expected, strict=True)
    if name == "full":
        for value in ([1, 0, 1], nv.asarray([1, 0, 1])):
            actual = observe(request, api, ((7, 3), value), {})
            np.testing.assert_array_equal(
                actual, np.full((7, 3), [1, 0, 1]), strict=True
            )
        observe(request, api, ((7, 3), [1, 2]), {}, error=ValueError)
    else:
        actual = observe(request, api, ((2, 3),), {})
        assert actual.dtype is float
    args = ((-1,), 2) if name == "full" else ((-1,),)
    observe(request, api, args, {}, error=ValueError)


MATRIX_APIS = [
    api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in {"eye", "identity"}
]


@pytest.mark.parametrize("api", MATRIX_APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_matrix_creation_inputs(request, api, dtype):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for n in (0, 1, 17):
        actual = observe(request, api, (n,), {"dtype": dtype})
        np.testing.assert_array_equal(actual, reference(n, dtype=dtype), strict=True)
        if name == "eye":
            for m in (0, 1, 7):
                for k in (-21, -2, 0, 1, 19):
                    actual = observe(request, api, (n, m), {"k": k, "dtype": dtype})
                    np.testing.assert_array_equal(
                        actual, reference(n, m, k, dtype=dtype), strict=True
                    )
    actual = observe(request, api, (2,), {})
    assert actual.dtype is float
    observe(request, api, (-1,), {}, error=ValueError)
    if name == "eye":
        observe(request, api, (2, -1), {}, error=ValueError)
        observe(request, api, (2, 2), {"k": 0.5}, error=TypeError)


BUFFER_APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] == "frombuffer"]


@pytest.mark.parametrize("api", BUFFER_APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_buffer_creation_inputs(request, api, dtype):
    import struct

    code = {float: "d", int: "q", bool: "?"}[dtype]
    width = struct.calcsize(code)
    for storage in (bytes, bytearray):
        for offset, count in ((0, -1), (width, 2), (4 * width, 0)):
            source = storage(struct.pack(code * 4, 1, 0, 1, 0))
            options = {"dtype": dtype, "count": count, "offset": offset}
            actual = observe(request, api, (source,), options)
            expected = np.frombuffer(source, **options)
            np.testing.assert_array_equal(actual, expected, strict=True)
            assert actual.readonly is (storage is bytes)
            if actual.size and storage is bytearray:
                actual[0] = dtype(0)
                assert expected[0] == dtype(0)
    source = bytes(4 * width)
    observe(request, api, (source,), {"dtype": dtype, "count": 5}, error=ValueError)
    observe(request, api, (source,), {"dtype": dtype, "offset": -1}, error=ValueError)


ITERATOR_APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] == "fromiter"]


@pytest.mark.parametrize("api", ITERATOR_APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_iterator_creation_inputs(request, api, dtype):
    for count in (-1, 0, 3, 1029):
        for factory in (
            range,
            lambda n: iter(range(n)),
            lambda n: (i for i in range(n)),
        ):
            actual = observe(
                request, api, (factory(1029),), {"dtype": dtype, "count": count}
            )
            expected = np.fromiter(factory(1029), dtype=dtype, count=count)
            np.testing.assert_array_equal(actual, expected, strict=True)
    iterator = iter([1, 2, 3])
    actual = observe(request, api, (iterator,), {"dtype": dtype, "count": 2})
    np.testing.assert_array_equal(actual, np.asarray([1, 2], dtype=dtype), strict=True)
    assert next(iterator) == 3
    actual = observe(request, api, (range(4),), {"dtype": dtype})
    np.testing.assert_array_equal(actual, np.arange(4).astype(dtype), strict=True)
    observe(request, api, (iter([1]),), {"dtype": dtype, "count": 2}, error=ValueError)
    observe(request, api, (1,), {"dtype": dtype}, error=TypeError)
