"""Checks for public exports and their reference documentation."""

import inspect
import math
from importlib import import_module

import numpy as np
import pytest

import nvarray as nv
from bool_rule import refuses


def test_public_exports_exist_and_are_unique():
    assert len(nv.__all__) == len(set(nv.__all__))
    for name in nv.__all__:
        assert hasattr(nv, name), name


REDUCTIONS = [
    "sum",
    "nansum",
    "prod",
    "mean",
    "std",
    "var",
    "amin",
    "amax",
    "nanmin",
    "nanmax",
    "ptp",
    "argmin",
    "argmax",
    "all",
    "any",
    "count_nonzero",
]
REDUCTION_METHODS = ["sum", "prod", "mean", "min", "max", "all", "any"]


@pytest.mark.parametrize("name", REDUCTIONS)
def test_reduction_options_need_their_names(name):
    data = np.array([[1.0, 2.0], [3.0, 5.0]])
    a, operation = nv.array(data), getattr(nv, name)
    expected = getattr(np, name)(data, axis=0, keepdims=True)
    np.testing.assert_array_equal(operation(a, axis=0, keepdims=True), expected)
    for option in (0, None, float, True, nv.empty(2)):
        with pytest.raises(TypeError, match="positional"):
            operation(a, option)


@pytest.mark.parametrize("name", REDUCTION_METHODS)
def test_reduction_method_options_need_their_names(name):
    data = np.array([[1.0, 2.0], [3.0, 5.0]])
    operation = getattr(nv.array(data), name)
    expected = getattr(data, name)(axis=0, keepdims=True)
    np.testing.assert_array_equal(operation(axis=0, keepdims=True), expected)
    for option in (0, None, float, True, nv.empty(2)):
        with pytest.raises(TypeError, match="positional"):
            operation(option)


@pytest.mark.parametrize(
    "name", REDUCTIONS + REDUCTION_METHODS + ["linalg.norm", "vecdot"]
)
@pytest.mark.parametrize("keepdims", [None, 0, 1, 1.0, "no", float, np.True_], ids=repr)
def test_keepdims_must_be_a_bool(name, keepdims):
    a = nv.array([[1.0, 2.0], [3.0, 5.0]])
    if name == "linalg.norm":
        calls = [lambda **o: nv.linalg.norm(a, **o)]
        calls.append(lambda **o: nv.linalg.norm(a, ord=1, axis=(0, 1), **o))
    elif name == "vecdot":
        calls = [lambda **o: nv.vecdot(a, a, **o)]
    else:
        calls = (
            [lambda **o: getattr(nv, name)(a, axis=0, **o)] if hasattr(nv, name) else []
        )
        if name in REDUCTION_METHODS:
            calls.append(lambda **o: getattr(a, name)(axis=0, **o))
    assert calls
    for call in calls:
        assert call(keepdims=True).ndim == 2
        with pytest.raises(TypeError, match="keepdims must be True or False"):
            call(keepdims=keepdims)


def test_norm_and_unique_options_need_their_names():
    a = nv.array([[1.0, 2.0], [1.0, 2.0]])
    assert nv.linalg.norm(a, ord=1) == 4.0
    np.testing.assert_array_equal(nv.unique(a, axis=0), [[1.0, 2.0]])
    for option in (1, None):
        with pytest.raises(TypeError, match="positional"):
            nv.linalg.norm(a, option)
    for option in (True, False):
        with pytest.raises(TypeError, match="positional"):
            nv.unique(a, option)


def test_intentionally_removed_arguments_stay_out_of_public_signatures():
    """Check the removals in AGENTS.md independently of the generated checklist."""
    checklist = import_module("AI Files.tools.public_api_checklist")
    excluded = {
        "where",
        "sig",
        "signature",
        "initial",
        "subok",
        "device",
        "like",
        "mean",
        "stable",
        "ndmin",
        "ndmax",
    }
    specific = {
        "cross": {"axisa", "axisb", "axisc"},
        "unique": {"sorted"},
        "searchsorted": {"sorter"},
    }
    for api, _, _, signature in checklist.entries():
        if signature is None:
            continue
        name = api.rsplit(".", 1)[-1]
        restored = (excluded | specific.get(name, set())).intersection(
            signature.parameters
        )
        assert not restored, (api, restored)


@pytest.mark.parametrize(
    "name", ("builtins", "itertools", "math", "numbers", "operator", "sys", "warnings")
)
def test_standard_library_modules_are_private(name):
    assert name not in nv.__all__
    assert not hasattr(nv, name)


def test_public_constants():
    assert math.isinf(nv.inf) and nv.inf > 0
    assert math.isnan(nv.nan)
    assert nv.pi == math.pi
    assert nv.newaxis is None
    assert nv.array([1, 2])[nv.newaxis, :].shape == (1, 2)


def test_public_callable_docstrings_have_opening_sentences():
    operators = import_module("AI Files.tools.public_api_checklist").OPERATORS
    owners = (
        (nv, nv.__all__),
        (nv.nvarray, dir(nv.nvarray)),
        (nv.linalg, dir(nv.linalg)),
        (nv.random, dir(nv.random)),
    )
    for owner, names in owners:
        for name in names:
            if name.startswith("_") and not (owner is nv.nvarray and name in operators):
                continue
            value = getattr(owner, name)
            if owner is nv and (
                not callable(value) or getattr(value, "__module__", "") == "builtins"
            ):
                continue
            doc = inspect.getdoc(value)
            # CPython supplies the immutable nb_bool slot description itself.
            assert doc and (
                name == "__bool__" or doc.splitlines()[0].strip().endswith(".")
            ), name
            assert len(doc.splitlines()[0]) <= 50, name


def test_random_seed_reproduces_sequences():
    nv.random.seed(1234)
    first = nv.random.rand(3, 4).tolist()
    nv.random.seed(1234)
    assert nv.random.rand(3, 4).tolist() == first
    assert all(0 <= value < 1 for row in first for value in row)


@pytest.mark.parametrize("bounds", [(0.0, 1.0), (-4.32, 7.89), (7.89, -4.32)])
def test_random_uniform_is_independent_of_batch_sizes(bounds):
    # Interleave an integer draw to exercise a partially consumed engine block.
    nv.random.seed(1234)
    prefix = nv.random.randint(0, 2**32)
    expected = np.asarray(nv.random.uniform(*bounds, size=1024)).tobytes()
    suffix = nv.random.randint(-17, 23, size=64)
    nv.random.seed(1234)
    assert nv.random.randint(0, 2**32) == prefix
    parts = [
        np.asarray(nv.random.uniform(*bounds, size=n)).tobytes()
        for n in (1, 31, 32, 311, 312, 337)
    ]
    assert b"".join(parts) == expected
    np.testing.assert_array_equal(nv.random.randint(-17, 23, size=64), suffix)


def test_random_uniform_and_rand_shapes_and_bounds():
    scalar = nv.random.rand()
    assert isinstance(scalar, float) and 0 <= scalar < 1
    assert nv.random.rand(2, 0, 3).shape == (2, 0, 3)
    values = nv.random.uniform(-2, 5, size=(3, 4))
    assert values.shape == (3, 4)
    assert all(-2 <= value <= 5 for row in values.tolist() for value in row)


def test_random_randint_bounds_and_dtypes():
    assert 0 <= nv.random.randint(3) < 3
    for dtype in (int, bool):
        values = nv.random.randint(0, 2, size=(4, 3), dtype=dtype)
        assert values.dtype is dtype
        assert values.shape == (4, 3)
        assert all(value in (0, 1) for row in values.tolist() for value in row)
    with pytest.raises(ValueError):
        nv.random.randint(3, 3)
    with pytest.raises(ValueError):
        nv.random.randint(0, 3, dtype=bool)
    with pytest.raises(TypeError):
        nv.random.randint(0, 3, dtype=float)


@pytest.mark.parametrize(
    "name",
    [
        "ones_like",
        "full_like",
        "ascontiguousarray",
        "rint",
        "around",
        "deg2rad",
        "rad2deg",
    ],
)
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("empty", [False, True])
def test_conversion_and_unary_public_calls(name, dtype, empty):
    values = np.array([[0, 1, 0], [1, 0, 1]], dtype=dtype)[:, ::-1]
    if empty:
        values = values[:0]
    args = (dtype(7),) if name == "full_like" else ()
    if refuses(name, dtype):
        with pytest.raises(TypeError, match="bools"):
            getattr(nv, name)(nv.array(values), *args)
        return
    expected = getattr(np, name)(
        values.astype(float) if name in ("deg2rad", "rad2deg") else values, *args
    )
    actual = getattr(nv, name)(nv.array(values), *args)
    assert actual.shape == expected.shape
    np.testing.assert_allclose(actual, expected)


@pytest.mark.parametrize(
    "name", ["fmax", "fmin", "array_equal", "array_equiv", "allclose"]
)
def test_nan_comparisons_and_extrema(name):
    left = np.array([np.nan, -0.0, -np.inf, 4])
    right = np.array([2, 0.0, np.inf, np.nan])
    actual = getattr(nv, name)(nv.array(left), nv.array(right))
    expected = getattr(np, name)(left, right)
    np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("name", ["sort", "argsort"])
@pytest.mark.parametrize("axis", [None, 0, -1])
def test_sorting_public_arguments(name, axis):
    values = np.array([[3, -1, 3], [2, 0, -1]])[:, ::-1]
    actual = getattr(nv, name)(nv.array(values), axis=axis, kind="stable")
    expected = getattr(np, name)(values, axis=axis, kind="stable")
    np.testing.assert_array_equal(actual, expected)
    with pytest.raises(ValueError):
        getattr(nv, name)(nv.array(values), axis=4)


@pytest.mark.parametrize("descending", [False, True])
@pytest.mark.parametrize("distribution", ["narrow", "wide", "bool"])
def test_sort_stepped_slices_preserves_integral_values_and_stable_ties(
    distribution, descending
):
    rng = np.random.default_rng(91)
    length = 540 if distribution == "wide" else 72
    raw = rng.integers(0, 13, (2, length, 4, 3), dtype=np.int64)
    if distribution == "wide":
        raw = raw * (2**59) - 2**62
    elif distribution == "bool":
        raw = ((raw % 2).astype(np.uint8) * 237).view(np.bool_)
    else:
        raw += np.iinfo(np.int64).min
    key = (slice(None), slice(None, None, -2), 1, slice(None, None, -1))
    source = nv.asarray(raw)[key]
    values = raw[key]
    if distribution == "bool":
        values = values.view(np.uint8) != 0
    positions = np.argsort(~values if descending else values, axis=1, kind="stable")
    expected = np.take_along_axis(values, positions, axis=1)
    actual = nv.sort(source, axis=1, descending=descending)
    np.testing.assert_array_equal(
        nv.argsort(source, axis=1, descending=descending), positions
    )
    np.testing.assert_array_equal(actual, expected)
    if distribution == "bool":
        np.testing.assert_array_equal(
            np.asarray(actual).view(np.uint8), expected.astype(np.uint8)
        )


@pytest.mark.parametrize("descending", [False, True])
@pytest.mark.parametrize("special", [False, True])
def test_sort_long_float_slices_preserves_zero_ties_and_nans(descending, special):
    rng = np.random.default_rng(221)
    raw = rng.standard_normal((520, 6))
    raw[::7, :] = -0.0
    raw[2::7, :] = 0.0
    raw[4::7, :] = np.inf
    if special:
        bits = raw.view(np.uint64)
        bits[3::7, :] = 0x7FF8000000000000
        bits[5::7, :] = 0x7FF8000000000000
    source = nv.asarray(raw)[::-2, ::2]
    data = raw[::-2, ::2]
    if descending:
        keys = np.where(np.isnan(data), -np.inf, -data)
        # Place NaNs before genuine negative-infinite keys without reversing ties.
        indices = np.lexsort((keys, ~np.isnan(data)), axis=0)
    else:
        indices = np.argsort(data, axis=0, kind="stable")
    expected = np.take_along_axis(data, indices, axis=0)
    np.testing.assert_array_equal(
        nv.argsort(source, axis=0, descending=descending), indices
    )
    actual = np.asarray(nv.sort(source, axis=0, descending=descending))
    np.testing.assert_array_equal(actual.view(np.uint64), expected.view(np.uint64))


def test_boolean_contractions_read_truth_from_strided_bytes():
    left = np.array([[0, 0, 64, 0, 128, 0], [0, 0, 0, 0, 0, 0]], dtype=np.uint8)
    right = np.array([[2, 0, 0, 0, 64, 0], [4, 0, 2, 0, 0, 0]], dtype=np.uint8)
    a = nv.asarray(left.view(np.bool_))[:, ::2]
    b = nv.asarray(right.view(np.bool_))[:, ::2]
    x, y = left[:, ::2] != 0, right[:, ::2] != 0
    assert nv.dot(a[0], b[0]) is True
    assert nv.inner(a[0], b[1]) is True
    assert nv.vecdot(a[1], b[0]) is False
    np.testing.assert_array_equal(nv.dot(a, b.T), np.dot(x, y.T))
    np.testing.assert_array_equal(nv.inner(a, b), np.inner(x, y))
    np.testing.assert_array_equal(
        nv.dot(a.reshape(2, 1, 3), b.T), np.dot(x.reshape(2, 1, 3), y.T)
    )
    left = np.zeros(150, dtype=np.uint8)
    right = np.zeros(150, dtype=np.uint8)
    left[::4] = 128
    right[2::4] = 1
    a = nv.asarray(left.view(np.bool_))[-2::-2]
    b = nv.asarray(right.view(np.bool_))[-2::-2]
    assert nv.dot(a, b) is False
    assert nv.dot(a.copy(), b.copy()) is False
    right[0] = 64
    assert nv.dot(a, b) is True
    assert nv.dot(a.copy(), b.copy()) is True


@pytest.mark.parametrize("name", ["ptp", "nanmin", "nanmax"])
@pytest.mark.parametrize("axis", [None, 0, -1])
@pytest.mark.parametrize("keepdims", [False, True])
def test_remaining_reduction_arguments(name, axis, keepdims):
    values = np.array([[np.nan, 5, -2], [3, -4, 6]])
    actual = getattr(nv, name)(nv.array(values), axis=axis, keepdims=keepdims)
    expected = getattr(np, name)(values, axis=axis, keepdims=keepdims)
    np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("side", ["left", "right"])
def test_searchsorted_ties_and_outside_range(side):
    source = [-3, 1, 1, 9]
    queries = [-9, -3, 1, 4, 9, 12]
    np.testing.assert_array_equal(
        nv.searchsorted(source, queries, side=side),
        np.searchsorted(source, queries, side=side),
    )
    assert nv.searchsorted([], 7, side=side) == 0
    with pytest.raises(ValueError):
        nv.searchsorted(source, queries, side="middle")


def test_diagonal_eye_and_identity_arguments():
    for offset in (-3, -1, 0, 2, 5):
        np.testing.assert_array_equal(
            nv.eye(3, 4, k=offset, dtype=int), np.eye(3, 4, k=offset, dtype=int)
        )
        values = np.arange(24).reshape(2, 3, 4)
        actual = nv.diagonal(nv.array(values), offset=offset, axis1=1, axis2=2)
        np.testing.assert_array_equal(
            actual, np.diagonal(values, offset=offset, axis1=1, axis2=2)
        )
    np.testing.assert_array_equal(
        nv.identity(3, dtype=bool), np.identity(3, dtype=bool)
    )
    np.testing.assert_array_equal(
        nv.diagflat([[1, 2], [3, 4]], k=-1), np.diagflat([[1, 2], [3, 4]], k=-1)
    )


def test_coordinate_round_trips_and_bincount_weights():
    for order in ("C", "F"):
        indices = [0, 5, 23]
        coords = nv.unravel_index(indices, (2, 3, 4), order=order)
        np.testing.assert_array_equal(
            nv.ravel_multi_index(coords, (2, 3, 4), order=order), indices
        )
    np.testing.assert_array_equal(
        nv.bincount([0, 2, 2], weights=[0.5, 2, -1], minlength=5), [0.5, 0, 1, 0, 0]
    )
    with pytest.raises(ValueError):
        nv.bincount([-1])


def test_split_views_and_unequal_sections():
    source = nv.array([1, 2, 3, 4, 5])
    pieces = nv.array_split(source, 3, axis=0)
    assert [piece.tolist() for piece in pieces] == [[1, 2], [3, 4], [5]]
    pieces[0][0] = 9
    assert source[0] == 9
    assert [piece.tolist() for piece in nv.split(source, [0, 2, 5])] == [
        [],
        [9, 2],
        [3, 4, 5],
        [],
    ]
    with pytest.raises(ValueError):
        nv.split(source, 2)


def test_metadata_and_type_helpers():
    assert nv.iterable([1]) and not nv.iterable(1)
    assert nv.result_type(nv.array([True]), nv.array([2])) is int
    assert nv.result_type(nv.array([2]), nv.array([2.0])) is float
    assert nv.broadcast_shapes((2, 1, 3), (4, 3)) == (2, 4, 3)
    with pytest.raises(ValueError):
        nv.broadcast_shapes((2,), (3,))


def test_complex_helpers_are_not_exported():
    for namespace in (nv, nv.arithmetic, nv.logic):
        for name in ("real", "imag", "conjugate", "iscomplex", "iscomplexobj"):
            assert not hasattr(namespace, name)
    with pytest.raises(TypeError):
        nv.array([1 + 2j])


def test_diff_and_interp_arguments():
    values = [[1, 4, 9], [2, 3, 8]]
    for n in (0, 1, 2, 4):
        for axis in (0, -1):
            np.testing.assert_array_equal(
                nv.diff(values, n=n, axis=axis), np.diff(values, n=n, axis=axis)
            )
    np.testing.assert_allclose(
        nv.interp([-1, 0.5, 4], [0, 1, 3], [2, 4, 8], left=-7, right=11), [-7, 3, 11]
    )
    with pytest.raises(ValueError):
        nv.diff(values, n=-1)


@pytest.mark.parametrize("name", ["all", "any", "min", "max", "sum", "mean", "prod"])
@pytest.mark.parametrize("axis", [None, 0, -1])
@pytest.mark.parametrize("keepdims", [False, True])
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_array_reduction_methods(name, axis, keepdims, dtype):
    values = np.array([[1, 0, 3], [2, 4, 1]], dtype=dtype)[:, ::-1]
    source = nv.array(values)
    if refuses(name, dtype):
        with pytest.raises(TypeError, match="bools"):
            getattr(source, name)(axis=axis, keepdims=keepdims)
        return
    actual = getattr(source, name)(axis=axis, keepdims=keepdims)
    expected = getattr(values, name)(axis=axis, keepdims=keepdims)
    np.testing.assert_allclose(actual, expected)
    assert np.shape(actual) == np.shape(expected)


@pytest.mark.parametrize("name", ["meshgrid", "indices"])
def test_grid_arguments(name):
    if name == "meshgrid":
        for indexing in ("xy", "ij"):
            for sparse in (False, True):
                actual = nv.meshgrid(
                    [1, 3], [2, 5, 7], indexing=indexing, sparse=sparse
                )
                expected = np.meshgrid(
                    [1, 3], [2, 5, 7], indexing=indexing, sparse=sparse
                )
                for left, right in zip(actual, expected):
                    np.testing.assert_array_equal(left, right)
    else:
        for sparse in (False, True):
            actual = nv.indices((2, 3), dtype=int, sparse=sparse)
            expected = np.indices((2, 3), dtype=int, sparse=sparse)
            for left, right in zip(actual, expected):
                np.testing.assert_array_equal(left, right)


@pytest.mark.parametrize("seed", [0, -1, 2**40, "native", b"native", None])
def test_random_seed_supported_types(seed):
    nv.random.seed(seed)
    values = nv.random.randint(-3, 4, size=(2, 3))
    assert all(-3 <= value < 4 for row in values.tolist() for value in row)


def test_random_rejects_invalid_shapes_and_bounds():
    with pytest.raises(ValueError):
        nv.random.rand(-1)
    with pytest.raises(ValueError):
        nv.random.rand(1, 1, 1, 1, 1)
    with pytest.raises(OverflowError):
        nv.random.uniform(float("-inf"), float("inf"))
    with pytest.raises(ValueError):
        nv.random.randint(-(2**63) - 1, 1)
    with pytest.raises(TypeError):
        nv.random.seed(object())


@pytest.mark.parametrize(
    "name",
    [
        "add",
        "subtract",
        "multiply",
        "divide",
        "floor_divide",
        "remainder",
        "power",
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
    ],
)
@pytest.mark.parametrize("dtype", [int, float, bool])
@pytest.mark.parametrize("empty", [False, True])
def test_binary_public_dtype_broadcast_and_output(name, dtype, empty):
    left = np.array([[1, 0, 3], [2, 1, 4]], dtype=dtype)
    right = np.array([1, 2, 2], dtype=dtype)
    if empty:
        left = left[:0]
    args = (nv.array(left), nv.array(right))
    refused = refuses(name, dtype)
    try:
        expected = getattr(np, name)(left, right)
    except TypeError:
        refused = True
    if refused:
        with pytest.raises(TypeError):
            getattr(nv, name)(*args)
        return
    result = getattr(nv, name)(*args)
    np.testing.assert_allclose(result, expected)
    out = nv.zeros(result.shape, dtype=result.dtype)
    assert getattr(nv, name)(*args, out=out) is out
    np.testing.assert_allclose(out, expected)
    with pytest.raises(ValueError):
        getattr(nv, name)(*args, out=nv.zeros((7,), dtype=result.dtype))


@pytest.mark.parametrize("name", ["sum", "mean"])
@pytest.mark.parametrize("dtype", [int, float, bool])
def test_reduction_method_dtype_and_output(name, dtype):
    source = nv.array([[1, 2, 3], [4, 5, 6]])
    expected = getattr(np, name)(np.array(source), axis=1, dtype=dtype, keepdims=True)
    output = nv.zeros((2, 1), dtype=dtype)
    assert (
        getattr(source, name)(axis=1, dtype=dtype, keepdims=True, out=output) is output
    )
    np.testing.assert_allclose(output, expected)


def test_builtin_dtype_alias_identity():
    assert nv.float64 is float
    assert nv.int64 is int
    assert nv.intp is int
    assert nv.bool is bool


def test_random_scalar_and_empty_shapes():
    for size in (None, ()):
        assert type(nv.random.uniform(2, 2, size=size)) is float
        assert nv.random.uniform(2, 2, size=size) == 2
        assert type(nv.random.randint(-1, 0, size=size)) is int
        assert nv.random.randint(-1, 0, size=size) == -1
        assert type(nv.random.randint(0, 1, size=size, dtype=bool)) is bool
    for dtype in (int, bool):
        empty = nv.random.randint(0, 1, size=(2, 0, 3), dtype=dtype)
        assert empty.shape == (2, 0, 3) and empty.dtype is dtype


def test_random_seed_is_independent_of_python_random():
    import random

    state = random.getstate()
    try:
        random.seed(547)
        expected = random.random()
        random.seed(547)
        nv.random.seed(123)
        assert random.random() == expected
        nv.random.seed(123 + 2**32)
        first = nv.random.rand(5).tolist()
        nv.random.seed(123)
        assert nv.random.rand(5).tolist() == first
    finally:
        random.setstate(state)


@pytest.mark.parametrize("shape", [(3,), (2, 3), (2, 0, 3), (1, 2, 3, 4)])
@pytest.mark.parametrize("dtype", [int, float, bool])
def test_public_array_properties(shape, dtype):
    source = nv.zeros(shape, dtype=dtype)
    reference = np.zeros(shape, dtype=dtype)
    assert source.shape == shape
    assert source.ndim == len(shape)
    assert source.size == reference.size
    assert source.dtype is dtype
    assert source.strides == reference.strides or source.size == 0
    assert not source.readonly
    assert source.T.shape == shape[::-1]
    if source.size:
        source.T[(0,) * source.ndim] = dtype(1)
        assert source[(0,) * source.ndim] == dtype(1)


@pytest.mark.parametrize(
    "name,args,options",
    [
        ("rand", (4, 3), {}),
        ("uniform", (-5, 2), {"size": (4, 3)}),
        ("randint", (-5, 2), {"size": (4, 3), "dtype": int}),
    ],
)
def test_random_seed_reproduces_each_distribution(name, args, options):
    nv.random.seed(874)
    expected = getattr(nv.random, name)(*args, **options).tolist()
    nv.random.seed(874)
    assert getattr(nv.random, name)(*args, **options).tolist() == expected
    value = nv.random.uniform()
    assert isinstance(value, float) and 0 <= value <= 1


@pytest.mark.parametrize(
    "name",
    [
        "sum",
        "mean",
        "amin",
        "amax",
        "all",
        "any",
        "prod",
        "argmin",
        "argmax",
        "ptp",
        "nansum",
        "nanmin",
        "nanmax",
        "var",
        "std",
        "cumsum",
        "count_nonzero",
    ],
)
def test_reduction_axis_rejects_out_of_bounds(name):
    source = nv.array([[1, 2, 3], [4, 5, 6]])
    with pytest.raises((ValueError, IndexError)):
        getattr(nv, name)(source, axis=2)
    with pytest.raises((ValueError, IndexError)):
        getattr(nv, name)(source, axis=-3)


@pytest.mark.parametrize("name", ["var", "std"])
@pytest.mark.parametrize("ddof", [0, 1, 2.5])
@pytest.mark.parametrize("axis", [None, 0, -1])
def test_variance_ddof_arguments(name, ddof, axis):
    source = np.array([[1.0, 5, -2], [3, 7, 9], [4, 2, 8], [-1, 6, 3]])
    np.testing.assert_allclose(
        getattr(nv, name)(nv.array(source), axis=axis, ddof=ddof, keepdims=True),
        getattr(np, name)(source, axis=axis, ddof=ddof, keepdims=True),
    )


@pytest.mark.parametrize(
    "name",
    [
        "abs",
        "negative",
        "positive",
        "square",
        "fabs",
        "log",
        "log10",
        "log2",
        "log1p",
        "exp",
        "expm1",
        "sin",
        "cos",
        "tan",
        "arcsin",
        "arccos",
        "arcsinh",
        "arctan",
        "sinh",
        "sqrt",
        "floor",
        "ceil",
        "trunc",
        "rint",
        "round",
        "sign",
        "radians",
        "degrees",
        "isnan",
        "isinf",
        "isfinite",
        "signbit",
        "isneginf",
        "isposinf",
    ],
)
@pytest.mark.parametrize("selection", [slice(None), slice(None, None, -1), slice(0, 0)])
def test_unary_public_values_and_empty_views(name, selection):
    values = np.array([0.25, 0.5, 0.75])[selection]
    actual = getattr(nv, name)(nv.array([0.25, 0.5, 0.75])[selection])
    expected = getattr(np, name)(values)
    assert actual.shape == expected.shape
    np.testing.assert_allclose(actual, expected, rtol=1e-12, atol=1e-14)


@pytest.mark.parametrize(
    "name", ["abs", "negative", "positive", "sin", "sqrt", "round"]
)
def test_unary_public_output_validation(name):
    source = nv.array([0.25, 0.5, 0.75])
    expected = getattr(nv, name)(source)
    output = nv.zeros(6)[::2]
    assert getattr(nv, name)(source, out=output) is output
    np.testing.assert_allclose(output, expected)
    if name == "round":
        integer_output = nv.zeros(3, dtype=int)
        assert nv.round(source, out=integer_output) is integer_output
        np.testing.assert_array_equal(
            integer_output, np.round(np.asarray(source)).astype(int)
        )
    else:
        with pytest.raises(TypeError):
            getattr(nv, name)(source, out=nv.zeros(3, dtype=int))
    with pytest.raises(ValueError):
        getattr(nv, name)(source, out=nv.zeros(2))
    if name == "round":
        with pytest.raises(ValueError):
            nv.round(0.5, out=nv.zeros(1))
    else:
        scalar_output = nv.zeros(1)
        assert getattr(nv, name)(0.5, out=scalar_output) is scalar_output
        np.testing.assert_allclose(scalar_output, [getattr(np, name)(0.5)])


@pytest.mark.parametrize("decimals", [-2, -1, 0, 1, 3])
@pytest.mark.parametrize("dtype", [int, float])
def test_round_decimal_argument(decimals, dtype):
    values = np.array([-152, -25, 0, 25, 152], dtype=dtype)
    if dtype is float:
        values += 0.125
    actual = nv.round(nv.array(values), decimals=decimals)
    np.testing.assert_allclose(actual, np.round(values, decimals=decimals))
    with pytest.raises(TypeError):
        nv.round(nv.array(values), decimals=0.5)


@pytest.mark.parametrize("equal_nan", [False, True])
def test_equality_and_closeness_keyword_arguments(equal_nan):
    left = [np.nan, 1.0, 2.0]
    right = [np.nan, 1.01, 2.0]
    assert nv.array_equal(left, left, equal_nan=equal_nan) == np.array_equal(
        left,
        left,
        equal_nan=equal_nan,
    )
    options = {"rtol": 0.02, "atol": 0.001, "equal_nan": equal_nan}
    np.testing.assert_array_equal(
        nv.isclose(left, right, **options), np.isclose(left, right, **options)
    )
    assert nv.allclose(left, right, **options) == np.allclose(left, right, **options)
    assert not nv.array_equal([1], [[1]])
    assert nv.array_equiv([1], [[1], [1]])


@pytest.mark.parametrize("name", ["array", "asarray", "ascontiguousarray", "copy"])
@pytest.mark.parametrize("dtype", [int, float, bool])
def test_conversion_copy_and_alias_contract(name, dtype):
    source = nv.array([[1, 0, 1], [0, 1, 0]], dtype=dtype)
    result = getattr(nv, name)(source)
    np.testing.assert_array_equal(result, source)
    result[0, 0] = dtype(0)
    if name in ("array", "copy"):
        assert source[0, 0] == dtype(1)
    else:
        assert result is source
    if name != "copy":
        converted = getattr(nv, name)(source, dtype=float)
        assert converted.dtype is float


@pytest.mark.parametrize(
    "name",
    [
        "zeros",
        "ones",
        "empty",
        "full",
        "zeros_like",
        "ones_like",
        "empty_like",
        "full_like",
    ],
)
@pytest.mark.parametrize("dtype", [int, float, bool])
@pytest.mark.parametrize("shape", [(0,), (2, 3), (1, 2, 1, 3)])
def test_creation_shape_dtype_and_values(name, dtype, shape):
    prototype = nv.zeros(shape, dtype=int)
    first = prototype if name.endswith("_like") else shape
    args = (first, 2) if name.startswith("full") else (first,)
    result = getattr(nv, name)(*args, dtype=dtype)
    assert result.shape == shape and result.dtype is dtype
    if not name.startswith("empty"):
        expected = (
            0 if name.startswith("zeros") else 1 if name.startswith("ones") else 2
        )
        np.testing.assert_array_equal(result, np.full(shape, expected, dtype=dtype))
    else:
        result[:] = dtype(1)
        np.testing.assert_array_equal(result, np.ones(shape, dtype=dtype))


@pytest.mark.parametrize("name", ["zeros", "ones", "empty", "full"])
def test_creation_invalid_shapes(name):
    args = ((-1,), 2) if name == "full" else ((-1,),)
    with pytest.raises(ValueError):
        getattr(nv, name)(*args)
    args = ((1, 1, 1, 1, 1), 2) if name == "full" else ((1, 1, 1, 1, 1),)
    with pytest.raises(ValueError):
        getattr(nv, name)(*args)


@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("offset,count", [(0, -1), (1, 2), (3, 0)])
def test_frombuffer_count_offset_and_sharing(dtype, offset, count):
    source = np.array([0, 1, 1, 0], dtype=dtype)
    width = source.dtype.itemsize
    actual = nv.frombuffer(source, dtype=dtype, offset=offset * width, count=count)
    expected = np.frombuffer(source, dtype=dtype, offset=offset * width, count=count)
    np.testing.assert_array_equal(actual, expected)
    if actual.size:
        actual[0] = dtype(1)
        assert source[offset] == dtype(1)


def test_frombuffer_rejects_invalid_byte_ranges():
    with pytest.raises(ValueError):
        nv.frombuffer(b"123", dtype=int)
    with pytest.raises(ValueError):
        nv.frombuffer(bytes(16), dtype=int, offset=-1)
    with pytest.raises(ValueError):
        nv.frombuffer(bytes(16), dtype=int, count=3)


@pytest.mark.parametrize("mode", ["raise", "clip", "wrap"])
def test_take_modes_and_indices(mode):
    values = np.arange(12).reshape(3, 4)
    indices = [-5, 0, 6] if mode != "raise" else [-1, 0, 2]
    np.testing.assert_array_equal(
        nv.take(nv.array(values), indices, axis=0, mode=mode),
        np.take(values, indices, axis=0, mode=mode),
    )
    with pytest.raises(ValueError):
        nv.take(nv.array(values), [0], mode="invalid")


@pytest.mark.parametrize(
    "name,args,options",
    [
        ("reshape", ((4, 6),), {}),
        ("transpose", (), {"axes": (2, 0, 1)}),
        ("moveaxis", ((0, 2), (2, 0)), {}),
        ("rollaxis", (), {"axis": 2, "start": 0}),
        ("expand_dims", (), {"axis": 1}),
        ("flip", (), {"axis": (0, 2)}),
        ("fliplr", (), {}),
        ("roll", ((1, -2),), {"axis": (0, 2)}),
        ("repeat", (2,), {"axis": 1}),
        ("tile", ((2, 1, 1),), {}),
        ("squeeze", (), {"axis": ()}),
    ],
)
def test_shape_transform_argument_combinations(name, args, options):
    values = np.arange(24).reshape(2, 3, 4)[:, ::-1, :]
    actual = getattr(nv, name)(nv.array(values), *args, **options)
    expected = getattr(np, name)(values, *args, **options)
    np.testing.assert_array_equal(actual, expected)
    assert actual.shape == expected.shape


@pytest.mark.parametrize(
    "name", ["concatenate", "stack", "vstack", "hstack", "column_stack"]
)
def test_assembly_shapes_values_and_mismatch(name):
    values = [np.array([[1, 2], [3, 4]]), np.array([[5, 6], [7, 8]])]
    actual = getattr(nv, name)([nv.array(value) for value in values])
    expected = getattr(np, name)(values)
    np.testing.assert_array_equal(actual, expected)
    if name in ("concatenate", "stack"):
        actual = getattr(nv, name)([nv.array(value) for value in values], axis=-1)
        expected = getattr(np, name)(values, axis=-1)
        np.testing.assert_array_equal(actual, expected)
    with pytest.raises(ValueError):
        getattr(nv, name)([nv.ones((2, 2)), nv.ones((3, 3))])


@pytest.mark.parametrize("name", ["dot", "inner", "outer", "matmul"])
@pytest.mark.parametrize("dtype", [int, float, bool])
def test_linear_products_shapes_and_dtypes(name, dtype):
    left = np.array([[1, 0], [2, 3]], dtype=dtype)
    right = np.array([[3, 1], [0, 2]], dtype=dtype)
    actual = getattr(nv, name)(nv.array(left), nv.array(right))
    expected = getattr(np, name)(left, right)
    np.testing.assert_array_equal(actual, expected)
    if name != "outer":
        with pytest.raises(ValueError):
            getattr(nv, name)(nv.ones((2, 3)), nv.ones((4, 2)))


@pytest.mark.parametrize("dimension", [2, 3])
def test_cross_vector_broadcasting(dimension):
    left = np.arange(4 * dimension).reshape(4, dimension)
    right = np.arange(1, dimension + 1)
    if dimension == 2:
        expected = left[:, 0] * right[1] - left[:, 1] * right[0]
    else:
        expected = np.cross(left, right)
    np.testing.assert_array_equal(nv.cross(nv.array(left), nv.array(right)), expected)


def test_determinant_singular_and_batched():
    matrices = np.array([[[1.0, 2], [2, 4]], [[2, 1], [3, 4]]])
    np.testing.assert_allclose(
        nv.determinant(nv.array(matrices)), np.linalg.det(matrices), atol=1e-14
    )
    assert nv.linalg.det([[2.0, 1], [3, 4]]) == pytest.approx(5)
    with pytest.raises(ValueError):
        nv.determinant(nv.ones((2, 3)))


def test_array_protocol_operators():
    source = nv.array([1, 2, 3])
    assert len(source) == 3
    assert list(source) == [1, 2, 3]
    assert list(reversed(source)) == [3, 2, 1]
    assert 2 in source and 9 not in source
    assert bool(nv.array([1])) and not bool(nv.array([0]))
    with pytest.raises(ValueError):
        bool(source)
    for conversion in (int, float):
        with pytest.raises(TypeError):
            conversion(source)
    with pytest.raises(NotImplementedError):
        del source[0]
    with pytest.raises(TypeError):
        pow(source, 2, 3)
    assert repr(source) == "nvarray([1, 2, 3], dtype=int)"


def test_shape_size_and_scalar_classification():
    source = nv.array([[1, 2, 3], [4, 5, 6]])
    assert nv.shape(source) == (2, 3)
    assert nv.ndim(source) == 2
    assert nv.size(source) == 6
    assert nv.size(source, axis=-1) == 3
    assert nv.shape(7) == () and nv.ndim(7) == 0
    assert nv.isscalar(7) and not nv.isscalar(source)
    with pytest.raises((ValueError, IndexError)):
        nv.size(source, axis=2)


def test_where_indices_selection_and_invalid_arguments():
    source = nv.array([[0, 2], [3, 0]])
    actual = nv.where(source)
    expected = np.where(np.array(source))
    for left, right in zip(actual, expected):
        np.testing.assert_array_equal(left, right)
    np.testing.assert_array_equal(nv.flatnonzero(source), [1, 2])
    np.testing.assert_array_equal(nv.argwhere(source), [[0, 1], [1, 0]])
    np.testing.assert_array_equal(nv.where(source > 0, source, -1), [[-1, 2], [3, -1]])
    with pytest.raises((TypeError, ValueError)):
        nv.where([True], [1])
    with pytest.raises(ValueError):
        nv.where([True, False], [1, 2, 3], 0)


@pytest.mark.parametrize("order", ["C", "F"])
@pytest.mark.parametrize("mode", ["wrap", "clip"])
def test_flat_coordinate_modes(order, mode):
    coordinates = ([0, -1, 4], [1, 8, -3])
    actual = nv.ravel_multi_index(coordinates, (2, 3), mode=mode, order=order)
    expected = np.ravel_multi_index(coordinates, (2, 3), mode=mode, order=order)
    np.testing.assert_array_equal(actual, expected)
    with pytest.raises(ValueError):
        nv.unravel_index([6], (2, 3), order=order)


@pytest.mark.parametrize("order", ["C", "F"])
def test_flat_coordinates_with_stepped_and_broadcast_inputs(order):
    raw = np.array([0, 19, 1, 255], dtype=np.uint8).reshape(1, 1, 4, 1)
    lower = np.array([-(2**63), -1, 2**63 - 1], dtype=np.int64).reshape(3, 1, 1, 1)
    upper = np.arange(10).reshape(1, 1, 1, 10)
    actual = nv.ravel_multi_index(
        (
            nv.asarray(lower),
            nv.asarray(raw.view(np.bool_))[:, :, ::-2],
            nv.asarray(upper)[..., ::-2],
        ),
        (7, 2, 4),
        mode=("wrap", "raise", "clip"),
        order=order,
    )
    expected = np.ravel_multi_index(
        (lower, (raw != 0)[:, :, ::-2], upper[..., ::-2]),
        (7, 2, 4),
        mode=("wrap", "raise", "clip"),
        order=order,
    )
    np.testing.assert_array_equal(actual, expected)
    with pytest.raises(ValueError, match="invalid entry in coordinates array"):
        nv.ravel_multi_index(
            (nv.asarray(lower), nv.asarray(upper)[..., ::2]),
            (7, 4),
            mode="raise",
        )


def test_clip_reads_strided_integer_bounds_without_float_conversion():
    source = np.arange(120, dtype=np.int64).reshape(2, 6, 10) + 2**62
    lower = source[:, ::2, :1] + 5
    upper = source[1:, :1, ::2] - 3
    values = source[::-1, ::2, ::-2]
    for lo, hi in ((lower, upper), (lower, None), (2**62 + 7, upper)):
        result = nv.clip(
            nv.asarray(values),
            nv.asarray(lo) if isinstance(lo, np.ndarray) else lo,
            nv.asarray(hi) if isinstance(hi, np.ndarray) else hi,
        )
        np.testing.assert_array_equal(result, np.clip(values, lo, hi))


def test_bincount_stepped_indices_and_weights_preserve_accumulation_order():
    indices = np.array([9, 2, 9, 2, 9, 2, 9, 0], dtype=np.int64)[::-2]
    weights = np.array([5, 0, 1e16, 0, 1, 0, -1e16, 0], dtype=np.float64)[::2]
    for ref_weights in (None, weights):
        actual = nv.bincount(
            nv.asarray(indices),
            weights=None if ref_weights is None else nv.asarray(ref_weights),
        )
        np.testing.assert_array_equal(actual, np.bincount(indices, weights=ref_weights))

    raw = np.array(
        [0, 0, 0x7FF8000000000000, 0, 0x7FF8000000000000, 0, 0, 0],
        dtype=np.uint64,
    )
    special_weights = raw.view(np.float64)[::2]
    actual = nv.bincount(nv.asarray(indices), weights=nv.asarray(special_weights))
    expected = nv.bincount(indices.tolist(), weights=nv.array(special_weights))
    np.testing.assert_array_equal(
        np.asarray(actual).view(np.uint64),
        np.asarray(expected).view(np.uint64),
    )


@pytest.mark.parametrize("dtype", [np.float64, np.int64, np.bool_])
def test_strided_interp_keeps_query_shape_and_dtype_semantics(dtype):
    data = np.arange(-48, 48).reshape(2, 4, 3, 4)
    if dtype is np.float64:
        data = data.astype(dtype) / 24
        data[0, 0, 0, 3] = np.nan
        data[1, 3, 2, 3] = -0.0
    elif dtype is np.bool_:
        data = ((data.astype(np.uint8) % 2) * 128).view(np.bool_)
    key = (
        slice(None, None, -1),
        slice(None, None, 2),
        slice(None),
        slice(None, None, -2),
    )
    queries = nv.asarray(data)[key]
    xp, fp = [-2, 0, 1, 3], [4, -0.0, 5, 1]
    result = nv.interp(queries, xp, fp, left=-9, right=17)
    values = data[key]
    if dtype is np.bool_:
        values = values.view(np.uint8) != 0
    np.testing.assert_array_equal(result, np.interp(values, xp, fp, left=-9, right=17))


def test_interp_on_both_sides_of_finite_sample_points():
    points = np.linspace(-4.0, 4.0, 128)
    values = np.cos(points)
    queries = np.stack(
        (np.nextafter(points, -np.inf), points, np.nextafter(points, np.inf)),
        axis=1,
    )
    actual = nv.interp(
        nv.asarray(queries)[::-1], nv.asarray(points), nv.asarray(values)
    )
    expected = np.interp(queries[::-1], points, values)
    np.testing.assert_allclose(actual, expected, rtol=1e-13, atol=1e-15)
    np.testing.assert_array_equal(np.asarray(actual)[:, 1], values[::-1])


@pytest.mark.parametrize("dtype", [np.float64, np.int64, np.bool_])
def test_isclose_broadcasts_homogeneous_strided_inputs(dtype):
    data = np.arange(96).reshape(2, 4, 3, 4)
    if dtype is np.float64:
        data = data.astype(dtype) / 8
        data[1, 0, 0, 3] = np.nan
    elif dtype is np.bool_:
        data = ((data.astype(np.uint8) % 3) * 64).view(np.bool_)
    key = (
        slice(None, None, -1),
        slice(None, None, 2),
        slice(None),
        slice(None, None, -2),
    )
    a = nv.asarray(data)[key]
    values = data[key]
    if dtype is np.bool_:
        values = values.view(np.uint8) != 0
    close = np.isclose(values, values[0, :, :, :1], equal_nan=True)
    np.testing.assert_array_equal(nv.isclose(a, a[0, :, :, :1], equal_nan=True), close)
    assert nv.allclose(a, a[0, :, :, :1], equal_nan=True) == bool(close.all())


def test_periodic_interpolation_and_invalid_samples():
    options = {"period": 360}
    np.testing.assert_allclose(
        nv.interp([-90, 45, 405], [0, 90, 180, 270], [0, 1, 0, -1], **options),
        np.interp([-90, 45, 405], [0, 90, 180, 270], [0, 1, 0, -1], **options),
    )
    with pytest.raises(ValueError):
        nv.interp([1], [], [])
    with pytest.raises(ValueError):
        nv.interp([1], [0, 1], [0])


@pytest.mark.parametrize("dtype", [int, float, bool])
def test_array_constructor_and_methods_arguments(dtype):
    source = nv.nvarray(2, 3, dtype=dtype)
    assert source.shape == (2, 3) and source.dtype is dtype
    np.testing.assert_array_equal(source, np.zeros((2, 3), dtype=dtype))
    source[:] = nv.array([[1, 0, 1], [0, 1, 0]], dtype=dtype)
    copied = source.copy()
    copied[0, 0] = dtype(0)
    assert source[0, 0] == dtype(1)
    for target_dtype in (int, float, bool):
        converted = source.astype(target_dtype)
        assert converted.dtype is target_dtype
        np.testing.assert_array_equal(
            converted, np.asarray(source).astype(target_dtype)
        )
    np.testing.assert_array_equal(
        source.reshape(3, 2), np.asarray(source).reshape(3, 2)
    )
    np.testing.assert_array_equal(
        source.transpose(1, 0), np.asarray(source).transpose(1, 0)
    )
    np.testing.assert_array_equal(source.ravel(), np.asarray(source).ravel())
    assert source.tolist() == np.asarray(source).tolist()
    assert source.tolistoftuples() == [tuple(row) for row in source.tolist()]
    assert source.tobytes() == np.asarray(source).tobytes()
    with pytest.raises(ValueError):
        source.reshape(7)
    with pytest.raises((TypeError, ValueError)):
        source.astype(complex)


def test_native_constructor_invalid_dimensions():
    with pytest.raises(ValueError):
        nv.nvarray(-1)
    with pytest.raises(ValueError):
        nv.nvarray(1, 1, 1, 1, 1)


def test_public_coverage_checklist_matches_api_and_has_review_decisions():
    import csv
    from pathlib import Path
    import subprocess
    import sys

    root = Path(__file__).resolve().parents[1]
    subprocess.run(
        [
            sys.executable,
            str(root / "AI Files/tools/public_api_checklist.py"),
            "--check",
        ],
        cwd=root,
        check=True,
        capture_output=True,
        text=True,
    )
    with (root / "AI Files" / "PUBLIC_API_COVERAGE.csv").open(newline="") as handle:
        rows = list(csv.DictReader(handle))
    for row in rows:
        assert row["status"] in ("binding tested", "reviewed", "deferred"), row["api"]
        if row["status"] == "deferred":
            assert row["deferred_reason"], row["api"]
        else:
            for field in (
                "functional_tests",
                "default_tests",
                "nondefault_tests",
                "edge_tests",
                "invalid_tests",
                "interaction_tests",
                "benchmark",
                "docstring_review",
            ):
                assert row[field], (row["api"], row["argument"], field)


def test_native_module_docstring_opening_lines():
    modules = [
        nv,
        *(
            getattr(nv, name)
            for name in (
                "arithmetic",
                "arrays",
                "creation",
                "indexing",
                "linear_algebra",
                "logic",
                "random_sampling",
                "reductions",
                "shape_manipulation",
            )
        ),
    ]
    for module in modules:
        doc = inspect.getdoc(module)
        assert doc and doc.splitlines()[0].endswith("."), module.__name__
        assert len(doc.splitlines()[0]) <= 50, module.__name__
