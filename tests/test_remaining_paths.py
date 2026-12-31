"""Fixtures for uncommon public paths identified by the source audit."""

import numpy as np
import pytest

import nvarray as nv


class StringOption(str):
    """Exercise string-subclass handling as well as the exact-string route."""


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("layout", ["small", "reverse", "stepped"])
def test_fortran_bytes_strided_small(dtype, layout):
    data = (np.arange(35).reshape(5, 7) % 3).astype(dtype)
    source = nv.asarray(data, copy=True)
    selection = {
        "small": (slice(1, 4), slice(1, 5)),
        "reverse": (slice(None, None, -1), slice(None, None, -1)),
        "stepped": (slice(None, None, 2), slice(1, None, 2)),
    }[layout]
    for order in ("F", StringOption("F"), "A"):
        assert source[selection].tobytes(order=order) == data[selection].tobytes(
            order=order
        )


@pytest.mark.parametrize("dtype", [int, float, bool])
@pytest.mark.parametrize("axis", [0, 1, 2, 3, -2])
@pytest.mark.parametrize("strided", [False, True])
def test_stack_three_dimensional_paths(dtype, axis, strided):
    data = np.arange(120).reshape(4, 5, 6).astype(dtype)
    if dtype is bool:
        data = np.arange(120).reshape(4, 5, 6) % 3 == 0
    other = np.roll(data, 1, axis=1)
    a, b = nv.asarray(data, copy=True), nv.asarray(other, copy=True)
    if strided:
        data, other = data[::-1, :, ::2], other[::-1, :, ::2]
        a, b = a[::-1, :, ::2], b[::-1, :, ::2]
    np.testing.assert_array_equal(
        nv.stack((a, b), axis=axis), np.stack((data, other), axis=axis), strict=True
    )


@pytest.mark.parametrize("source_dtype", [bool, int, float])
@pytest.mark.parametrize("query_dtype", [bool, int, float])
@pytest.mark.parametrize("side", [StringOption("left"), StringOption("right")])
def test_searchsorted_string_subclass(source_dtype, query_dtype, side):
    source = np.sort((np.arange(99) // 4).astype(source_dtype))
    queries = np.array([17, -1, 3, 0, 2, 999, 1], dtype=query_dtype)
    a, b = nv.asarray(source, copy=True)[::2], nv.asarray(queries, copy=True)[::-2]
    result = nv.searchsorted(a, b, side=side)
    np.testing.assert_array_equal(
        result, np.searchsorted(source[::2], queries[::-2], side=side), strict=True
    )


@pytest.mark.parametrize("order", [StringOption("C"), StringOption("F")])
@pytest.mark.parametrize(
    "mode",
    [
        StringOption("raise"),
        StringOption("wrap"),
        StringOption("clip"),
        (StringOption("wrap"), StringOption("clip")),
    ],
)
def test_ravel_index_string_subclass(mode, order):
    x = np.array([[0], [1], [2]])
    y = np.array([[3, 1, 0, 2]])
    if mode != "raise":
        x -= 1
        y += 4
    a, b = nv.asarray(x, copy=True), nv.asarray(y, copy=True)
    np.testing.assert_array_equal(
        nv.ravel_multi_index((a, b), (3, 4), mode=mode, order=order),
        np.ravel_multi_index((x, y), (3, 4), mode=mode, order=order),
        strict=True,
    )


@pytest.mark.parametrize("dtype", [bool, int, float])
def test_contains_scalar_protocol_and_reversed(dtype):
    values = (np.arange(24) % 7).astype(dtype)
    a = nv.asarray(values, copy=True)[::-2]
    for query in [dtype(0), dtype(1), dtype(2), dtype(3), dtype(9)]:
        assert (query in a) == (query in values[::-2])


def test_reshape_validates_every_dimension_before_rank_rejection():
    a = nv.arange(6)
    with pytest.raises(ValueError, match="four dimensions"):
        a.reshape(1, 1, 1, 1, 6)
    with pytest.raises(TypeError):
        a.reshape(1, 1, 1, 1, "6")


@pytest.mark.parametrize("condition_dtype", [bool, int, float])
@pytest.mark.parametrize("left_dtype", [bool, int, float])
@pytest.mark.parametrize("right_dtype", [bool, int, float])
@pytest.mark.parametrize("size", [3, 129])
def test_where_mixed_strided_broadcast(condition_dtype, left_dtype, right_dtype, size):
    if (left_dtype is bool) != (right_dtype is bool):
        pytest.skip("bools and numbers don't mix")
    values = np.arange(size * 12).reshape(size, 12)
    c = (values % 5 - 2).astype(condition_dtype)
    a = (values % 7 - 3).astype(left_dtype)
    b = (values[:, :1] % 3 + 1).astype(right_dtype)
    if condition_dtype is float:
        c[0, 1] = np.nan
    result = nv.where(
        nv.asarray(c, copy=True)[:, 1::2],
        nv.asarray(a, copy=True)[:, ::-2],
        nv.asarray(b, copy=True),
    )
    expected = np.where(c[:, 1::2], a[:, ::-2], b)
    np.testing.assert_array_equal(result, expected, strict=True)


@pytest.mark.parametrize("name", ["negative", "absolute"])
@pytest.mark.parametrize("width", [3, 8, 9])
@pytest.mark.parametrize("dtype", [int, float])
@pytest.mark.parametrize("step", [1, -2])
def test_strided_unary_output_rows(name, width, dtype, step):
    original = (np.arange(33 * width * 2).reshape(33, width * 2) - 100).astype(dtype)
    source = nv.asarray(original, copy=True)
    selection = slice(None, None, -2) if step == -2 else slice(None, width)
    expected = getattr(np, name)(original[:, selection])
    backing = nv.full((33, 2 * width + 1), 12345, dtype=dtype)
    target = backing[:, 1::2]
    assert getattr(nv, name)(source[:, selection], out=target) is target
    np.testing.assert_array_equal(target, expected, strict=True)
    np.testing.assert_array_equal(np.asarray(backing)[:, ::2], 12345)


@pytest.mark.parametrize("name", ["isposinf", "isneginf"])
@pytest.mark.parametrize("size", [8, 127, 128, 129, 256, 4097])
@pytest.mark.parametrize("reverse", [False, True])
def test_signed_infinity_predicates(name, size, reverse):
    data = np.resize(np.array([np.inf, -np.inf, np.nan, 1.0, -0.0]), size)
    source = nv.asarray(data, copy=True)
    if reverse:
        source, data = source[::-1], data[::-1]
    expected = getattr(np, name)(data)
    actual = getattr(nv, name)(source)
    np.testing.assert_array_equal(actual, expected, strict=True)


# The existing casting tests exercise normal values. These cases separately
# exercise empty arrays and ensure failed conversion leaves destination storage
# unchanged. Alias identities are verified when the review is recorded.
from tests.test_output_api import UNARY, BINARY, output_case

CASTING_OPERATIONS = (
    *UNARY,
    *BINARY,
    "invert",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "left_shift",
    "right_shift",
    "clip",
    "matmul",
    "vecdot",
    "divmod",
    "concatenate",
    "stack",
)


@pytest.mark.parametrize("name", CASTING_OPERATIONS)
@pytest.mark.parametrize(
    "casting", [None, "no", "equiv", "safe", "same_kind", "unsafe", "invalid"]
)
@pytest.mark.parametrize("size", [0, 3])
def test_casting_empty_and_destination_sentinels(name, casting, size):
    operation, args, options, _ = output_case(name, 3, nv)
    options = {key: value for key, value in options.items() if key != "out"}

    def slice_input(value):
        if isinstance(value, nv.nvarray):
            return value[:size]
        if isinstance(value, tuple):
            return tuple(slice_input(item) for item in value)
        return value

    def numpy_input(value):
        if isinstance(value, nv.nvarray):
            return np.asarray(value)
        if isinstance(value, tuple):
            return tuple(numpy_input(item) for item in value)
        return value

    source = tuple(
        value if name == "matmul" and i == 1 else slice_input(value)
        for i, value in enumerate(args)
    )
    np_source = tuple(numpy_input(value) for value in source)
    reference = getattr(np, name)(*np_source, **options)
    cast_options = {} if casting is None else {"casting": casting}
    outputs = reference if isinstance(reference, tuple) else (reference,)
    for kind in (bool, int, float):
        # Nonzero surrounding bytes detect both writes on rejection and
        # missing or excessive writes on acceptance.
        initial = True if kind is bool else 61
        expected_storage = [
            np.full((*value.shape[:-1], 2 * value.shape[-1] + 1), initial, dtype=kind)
            for value in outputs
        ]
        native_storage = [
            nv.asarray(backing, copy=True) for backing in expected_storage
        ]
        expected = tuple(backing[..., 1::2] for backing in expected_storage)
        actual = tuple(backing[..., 1::2] for backing in native_storage)
        if name != "divmod":
            expected, actual = expected[0], actual[0]
        try:
            getattr(np, name)(*np_source, out=expected, **cast_options, **options)
        except (TypeError, ValueError):
            with pytest.raises((TypeError, ValueError)):
                operation(*source, out=actual, **cast_options, **options)
            for backing in native_storage:
                np.testing.assert_array_equal(
                    backing, np.full(backing.shape, initial, dtype=kind), strict=True
                )
        else:
            result = operation(*source, out=actual, **cast_options, **options)
            if name == "divmod":
                assert all(
                    value is target
                    for value, target in zip(result, actual, strict=True)
                )
            else:
                assert result is actual
            for backing, expected_backing in zip(
                native_storage, expected_storage, strict=True
            ):
                np.testing.assert_allclose(
                    backing, expected_backing, rtol=1e-12, atol=1e-12, strict=True
                )


def test_casting_aliases_share_reviewed_callable():
    from tests.test_public_paths import ENTRIES

    canonical = {id(getattr(nv, name)) for name in CASTING_OPERATIONS}
    aliases = [
        api
        for api, (_, function, signature) in ENTRIES.items()
        if signature and "casting" in signature.parameters
    ]
    assert aliases
    for api in aliases:
        _, function, signature = ENTRIES[api]
        assert id(function) in canonical, api
        assert signature.parameters["casting"].default == "same_kind", api
        assert "casting" in (function.__doc__ or ""), api


@pytest.mark.parametrize("name", UNARY)
@pytest.mark.parametrize("casting", ["no", "equiv", "safe", "same_kind", "unsafe"])
def test_casting_integer_input_to_unary(name, casting):
    source = np.ones((3, 3), dtype=np.int64)
    a = nv.asarray(source, copy=True)
    try:
        expected = getattr(np, name)(source, casting=casting)
    except (TypeError, ValueError):
        with pytest.raises((TypeError, ValueError)):
            getattr(nv, name)(a, casting=casting)
    else:
        np.testing.assert_allclose(
            getattr(nv, name)(a, casting=casting),
            expected,
            rtol=1e-12,
            atol=1e-12,
            strict=True,
        )


@pytest.mark.parametrize("name", BINARY)
@pytest.mark.parametrize("casting", ["no", "equiv", "safe", "same_kind", "unsafe"])
@pytest.mark.parametrize("reverse", [False, True])
def test_casting_mixed_array_inputs(name, casting, reverse):
    left = np.array([[1, 0], [3, 4]], dtype=np.int64)
    right = np.array([[0.5, 0.75], [0.0, 0.25]], dtype=np.float64)
    if not name.startswith("logical_"):
        left[0, 1] = 2
        right[1, 0] = 1.5
    if reverse:
        left, right = right, left
    try:
        expected = getattr(np, name)(left, right, casting=casting)
    except (TypeError, ValueError):
        with pytest.raises((TypeError, ValueError)):
            getattr(nv, name)(
                nv.asarray(left, copy=True),
                nv.asarray(right, copy=True),
                casting=casting,
            )
    else:
        np.testing.assert_allclose(
            getattr(nv, name)(
                nv.asarray(left, copy=True),
                nv.asarray(right, copy=True),
                casting=casting,
            ),
            expected,
            rtol=1e-12,
            atol=1e-12,
            strict=True,
        )


@pytest.mark.parametrize("name", ["logical_and", "logical_or", "logical_xor"])
@pytest.mark.parametrize("left_dtype", [bool, int, float])
@pytest.mark.parametrize("right_dtype", [bool, int, float])
@pytest.mark.parametrize("casting", ["no", "equiv"])
def test_logical_casting_mixed_output(name, left_dtype, right_dtype, casting):
    left = np.array([[0, 2, 0], [1, 0, -1]], dtype=left_dtype).T
    right = np.array([[0, 0, 3], [1, -2, 0]], dtype=right_dtype).T
    a, b = nv.asarray(left.T, copy=True).T, nv.asarray(right.T, copy=True).T
    expected = getattr(np, name)(left, right, casting=casting)
    actual = getattr(nv, name)(a, b, casting=casting)
    np.testing.assert_array_equal(actual, expected, strict=True)
    assert np.asarray(actual).flags.c_contiguous
    backing = nv.full((3, 5), True, dtype=bool)
    target = backing[:, 1::2]
    assert getattr(nv, name)(a, b, out=target, casting=casting) is target
    np.testing.assert_array_equal(target, expected)
    assert np.asarray(backing)[:, ::2].all()


@pytest.mark.parametrize("dtype", [bool, int])
@pytest.mark.parametrize("casting", ["no", "equiv"])
def test_signbit_rejects_integral_input_without_cast(dtype, casting):
    data = np.array([[0, -1, 1], [1, 0, -3]], dtype=dtype).T
    source = nv.asarray(data.T, copy=True).T
    target = nv.full(source.shape, True, dtype=bool)
    for options in ({}, {"out": target}):
        with pytest.raises(TypeError):
            nv.signbit(source, casting=casting, **options)
        assert np.asarray(target).all()
