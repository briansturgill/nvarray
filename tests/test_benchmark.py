import operator
from collections import deque

import numpy as np
import pytest

import nvarray as qa
from benchmarks.full_benchmark import OPTION_CASES, OPTION_SIZES
from lin_math import Vec2, Vec3


def _vector_squared_distance(a, b):
    difference = b - a
    return qa.dot(difference, difference)


def _numpy_normalize(a):
    length = np.linalg.norm(a)
    return a / length if length > 0 else np.zeros_like(a)


def _numpy_squared_distance(a, b):
    difference = b - a
    return np.dot(difference, difference)


def _numpy_cross_2d(a, b):
    return a[0] * b[1] - a[1] * b[0]


_VECTOR_OPERATIONS = {
    "abs": (qa.abs, 1),
    "add": (operator.add, 2),
    "mul": (operator.mul, 2),
    "neg": (operator.neg, 1),
    "pos": (operator.pos, 1),
    "sub": (operator.sub, 2),
    "div": (operator.truediv, 2),
    "cross": (qa.cross, 2),
    "distance": (qa.distance, 2),
    "dot": (qa.dot, 2),
    "length": (qa.linalg.norm, 1),
    "normalize": (qa.normalize, 1),
    "squaredDistance": (qa.squared_distance, 2),
    "squaredLength": (qa.squared_length, 1),
}

_NUMPY_VECTOR_OPERATIONS = {
    "abs": np.abs,
    "add": operator.add,
    "mul": operator.mul,
    "neg": operator.neg,
    "pos": operator.pos,
    "sub": operator.sub,
    "div": operator.truediv,
    "cross": np.cross,
    "distance": lambda a, b: np.linalg.norm(b - a),
    "dot": np.dot,
    "length": np.linalg.norm,
    "normalize": _numpy_normalize,
    "squaredDistance": _numpy_squared_distance,
    "squaredLength": lambda a: np.dot(a, a),
}


@pytest.mark.parametrize("dimension", [2, 3])
@pytest.mark.parametrize("name", _VECTOR_OPERATIONS)
@pytest.mark.parametrize("backend", ["lin_math", "numpy", "nvarray"])
def test_linear_math_comparison(benchmark, dimension, name, backend):
    vec = Vec2 if dimension == 2 else Vec3
    left = (3.0, 4.0) if dimension == 2 else (3.0, 4.0, 12.0)
    right = (5.0, 6.0) if dimension == 2 else (5.0, 6.0, 7.0)
    operation, arity = _VECTOR_OPERATIONS[name]
    reference = getattr(vec, name)
    expected = reference(*(left, right)[:arity])
    if backend == "lin_math":
        operation, args = reference, (left, right)[:arity]
    elif backend == "numpy":
        rows = np.array((left, right))
        operation = (
            _numpy_cross_2d
            if name == "cross" and dimension == 2
            else _NUMPY_VECTOR_OPERATIONS[name]
        )
        args = (rows[0], rows[1])[:arity]
    else:
        rows = qa.array((left, right))
        args = (rows[0], rows[1])[:arity]
    result = benchmark(operation, *args)
    if isinstance(result, (qa.nvarray, np.ndarray)):
        result = tuple(result)
    assert result == pytest.approx(expected)


@pytest.mark.parametrize("dimension", [2, 3])
@pytest.mark.parametrize(
    "operation",
    [qa.squared_distance, _vector_squared_distance],
    ids=["fused", "expression"],
)
def test_squared_distance_comparison(benchmark, dimension, operation):
    rows = qa.array(((3.0, 4.0, 12.0), (5.0, 6.0, 7.0)))[:, :dimension]
    result = benchmark(operation, rows[0], rows[1])
    assert result == pytest.approx(8.0 if dimension == 2 else 33.0)


@pytest.mark.parametrize("dimension", [2, 3])
@pytest.mark.parametrize("backend", ["lin_math", "numpy", "nvarray"])
def test_row_index_comparison(benchmark, dimension, backend):
    values = ((3.0, 4.0, 12.0), (5.0, 6.0, 7.0))
    rows = tuple(row[:dimension] for row in values)
    if backend == "numpy":
        rows = np.array(rows)
    elif backend == "nvarray":
        rows = qa.array(rows)
    result = benchmark(operator.getitem, rows, 0)
    assert tuple(result) == values[0][:dimension]


_ROW_TUPLE_OPERATIONS = {
    "add": (lambda a, b: a[0] + b, lambda a, b: b + a[0]),
    "sub": (lambda a, b: a[0] - b, lambda a, b: b - a[0]),
    "mul": (lambda a, b: a[0] * b, lambda a, b: b * a[0]),
    "div": (lambda a, b: a[0] / b, lambda a, b: b / a[0]),
}


@pytest.mark.parametrize("dimension", [2, 3])
@pytest.mark.parametrize("name", _ROW_TUPLE_OPERATIONS)
@pytest.mark.parametrize("tuple_side", ["left", "right"])
@pytest.mark.parametrize("row_mode", ["indexed", "existing"])
@pytest.mark.parametrize("backend", ["lin_math", "numpy", "nvarray"])
def test_linear_math_tuple_comparison(
    benchmark, dimension, name, tuple_side, row_mode, backend
):
    vec = Vec2 if dimension == 2 else Vec3
    left = (3.0, 4.0) if dimension == 2 else (3.0, 4.0, 12.0)
    right = (5.0, 6.0) if dimension == 2 else (5.0, 6.0, 7.0)
    reference = getattr(vec, name)
    reference_args = (right, left) if tuple_side == "left" else (left, right)
    expected = reference(*reference_args)
    if backend == "lin_math":
        if row_mode == "indexed":
            operation = (
                (lambda rows, value: reference(value, rows[0]))
                if tuple_side == "left"
                else (lambda rows, value: reference(rows[0], value))
            )
            args = ((left,), right)
        else:
            operation, args = reference, reference_args
    else:
        rows = np.array((left,)) if backend == "numpy" else qa.array((left,))
        if row_mode == "indexed":
            operation = _ROW_TUPLE_OPERATIONS[name][tuple_side == "left"]
            args = (rows, right)
        else:
            operation = _VECTOR_OPERATIONS[name][0]
            row = rows[0]
            args = (right, row) if tuple_side == "left" else (row, right)
    result = benchmark(operation, *args)
    if isinstance(result, (qa.nvarray, np.ndarray)):
        result = tuple(result)
    assert result == pytest.approx(expected)


def scale_individually(a):
    for i in range(len(a)):
        a[i] *= 3
    return a


def scale_inplace(a):
    a *= 3
    return a


def scale_reassigned(a):
    a = a * 3
    return a


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.benchmark(group="individual-update")
def test_individual_float_updates(benchmark, backend):
    data = np.arange(1, 10_001, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(
        scale_individually,
        setup=lambda: ((original.copy(),), {}),
        rounds=100,
        warmup_rounds=3,
        iterations=1,
    )
    np.testing.assert_array_equal(result.tolist(), data * 3)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.benchmark(group="inplace-update")
def test_inplace_float_updates(benchmark, backend):
    data = np.arange(1, 10_001, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(
        scale_inplace,
        setup=lambda: ((original.copy(),), {}),
        rounds=100,
        warmup_rounds=3,
        iterations=1,
    )
    np.testing.assert_array_equal(result.tolist(), data * 3)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.benchmark(group="reassigned-update")
def test_reassigned_float_updates(benchmark, backend):
    data = np.arange(1, 10_001, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(
        scale_reassigned,
        setup=lambda: ((original.copy(),), {}),
        rounds=100,
        warmup_rounds=3,
        iterations=1,
    )
    np.testing.assert_array_equal(result.tolist(), data * 3)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    ("name", "operation", "integer"),
    [
        ("add", operator.add, False),
        ("subtract", operator.sub, False),
        ("multiply", operator.mul, False),
        ("divide", operator.truediv, False),
        ("modulo", operator.mod, False),
        ("power", operator.pow, False),
        ("less", operator.lt, False),
        ("less_equal", operator.le, False),
        ("equal", operator.eq, False),
        ("not_equal", operator.ne, False),
        ("greater", operator.gt, False),
        ("greater_equal", operator.ge, False),
        ("and", operator.and_, True),
        ("or", operator.or_, True),
        ("negative", operator.neg, False),
        ("absolute", operator.abs, False),
        ("invert", operator.invert, True),
        ("matmul", operator.matmul, False),
    ],
    ids=lambda value: value if isinstance(value, str) else None,
)
def test_operator_benchmark(benchmark, backend, name, operation, integer):
    data = np.arange(1, 10_001, dtype=np.int64 if integer else np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    if name in ("negative", "absolute", "invert"):
        args, expected_args = (original,), (data,)
    elif name == "matmul":
        args, expected_args = (original, original), (data, data)
    else:
        args, expected_args = (original, 3), (data, 3)
    result = benchmark.pedantic(operation, args=args, rounds=30, warmup_rounds=2)
    expected = operation(*expected_args)
    np.testing.assert_allclose(
        result.tolist() if hasattr(result, "tolist") else result, expected
    )


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    ("name", "operation", "integer"),
    [
        ("add", lambda a: 3 + a, False),
        ("subtract", lambda a: 3 - a, False),
        ("multiply", lambda a: 3 * a, False),
        ("divide", lambda a: 3 / a, False),
        ("modulo", lambda a: 3 % a, False),
        ("power", lambda a: 3**a, False),
        ("and", lambda a: 3 & a, True),
        ("or", lambda a: 3 | a, True),
    ],
)
def test_reverse_operator_benchmark(benchmark, backend, name, operation, integer):
    data = np.arange(10_000, dtype=np.int64 if integer else np.float64) % 4 + 1
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(operation, args=(original,), rounds=30, warmup_rounds=2)
    np.testing.assert_allclose(result.tolist(), operation(data))


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("layout", ["contiguous", "strided"])
@pytest.mark.parametrize(
    ("name", "operation", "dtype", "scalar"),
    [
        ("float_multiply", operator.mul, "float64", 3),
        ("float_divide", operator.truediv, "float64", 3),
        ("float_compare", operator.lt, "float64", 3),
        ("integer_multiply", operator.mul, "int64", 3),
        ("integer_bitwise_or", operator.or_, "int64", 3),
        ("boolean_bitwise_or", operator.or_, "bool", False),
    ],
)
def test_scalar_layout_benchmark(
    benchmark, backend, layout, name, operation, dtype, scalar
):
    data = (np.arange(20_000, dtype=np.int64) % 3 + 1).astype(dtype)
    if dtype == "bool":
        data = (np.arange(20_000) // 2) % 2 == 0
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    selection = slice(None, None, 2) if layout == "strided" else slice(0, 10_000)
    result = benchmark.pedantic(
        operation, args=(original[selection], scalar), rounds=30, warmup_rounds=2
    )
    np.testing.assert_array_equal(result.tolist(), operation(data[selection], scalar))


def assign_slice(a):
    a[1:] = a[:-1]
    return a


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    ("name", "operation"),
    [
        ("length", len),
        ("iterator", iter),
        ("truth", bool),
        ("shape", operator.attrgetter("shape")),
        ("ndim", operator.attrgetter("ndim")),
        ("size", operator.attrgetter("size")),
        ("dtype", operator.attrgetter("dtype")),
        ("strides", operator.attrgetter("strides")),
    ],
)
def test_container_setup_benchmark(benchmark, backend, name, operation):
    data = np.arange(1, 10_001, dtype=np.float64)
    if name == "truth":
        data = data[:1]
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(operation, args=(original,), rounds=50, iterations=1000)
    if name == "iterator":
        assert next(result) == data[0]
    elif name == "dtype":
        assert np.dtype(result) == data.dtype
    else:
        assert result == operation(data)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
def test_representation_benchmark(benchmark, backend):
    data = np.arange(100, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(repr, args=(original,), rounds=30, warmup_rounds=2)
    assert isinstance(result, str) and result


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("layout", ["contiguous", "strided", "rows"])
@pytest.mark.parametrize("reverse", [False, True], ids=["forward", "reverse"])
def test_iteration_benchmark(benchmark, backend, layout, reverse):
    if layout == "rows":
        data = np.arange(30_000, dtype=np.float64).reshape(10_000, 3)
    else:
        data = np.arange(20_000, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    if layout != "rows":
        selection = slice(None, None, 2) if layout == "strided" else slice(0, 10_000)
        data, original = data[selection], original[selection]
    observed = list(reversed(original)) if reverse else list(original)
    observed = [
        value.tolist() if hasattr(value, "tolist") else value for value in observed
    ]
    np.testing.assert_array_equal(observed, data[::-1] if reverse else data)

    def consume(a):
        return deque(reversed(a) if reverse else iter(a), maxlen=0)

    result = benchmark.pedantic(consume, args=(original,), rounds=30, warmup_rounds=2)
    assert len(result) == 0


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("value", [-1.0, 9999.0], ids=["absent", "last"])
def test_membership_benchmark(benchmark, backend, value):
    data = np.arange(10_000, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(
        operator.contains, args=(original, value), rounds=30, warmup_rounds=2
    )
    assert result == (value in data)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
def test_scalar_write_benchmark(benchmark, backend):
    data = np.arange(10_000, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    benchmark.pedantic(
        operator.setitem, args=(original, 5000, 42.0), rounds=50, iterations=1000
    )
    assert original[5000] == 42.0


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    ("name", "operation"),
    [
        ("scalar_read", lambda a: a[5000]),
        ("slice_read", lambda a: a[1:-1]),
        ("overlapping_slice_assignment", assign_slice),
    ],
)
def test_index_benchmark(benchmark, backend, name, operation):
    data = np.arange(1, 10_001, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(
        operation, setup=lambda: ((original.copy(),), {}), rounds=30, warmup_rounds=2
    )
    expected = operation(data.copy())
    np.testing.assert_allclose(
        result.tolist() if hasattr(result, "tolist") else result, expected
    )


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("operand", ["scalar", "array"])
@pytest.mark.parametrize(
    ("name", "operation"),
    [
        ("add", operator.iadd),
        ("subtract", operator.isub),
        ("multiply", operator.imul),
        ("divide", operator.itruediv),
    ],
)
def test_inplace_operator_benchmark(benchmark, backend, operand, name, operation):
    data = np.arange(1, 10_001, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    expected_rhs = (
        np.arange(len(data), dtype=np.float64) % 5 + 1 if operand == "array" else 3
    )
    rhs = (
        qa.array(expected_rhs.tolist())
        if operand == "array" and backend == "nvarray"
        else expected_rhs
    )
    result = benchmark.pedantic(
        operation,
        setup=lambda: ((original.copy(), rhs), {}),
        rounds=30,
        warmup_rounds=2,
    )
    expected = operation(data.copy(), expected_rhs)
    np.testing.assert_allclose(result.tolist(), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("operand", ["scalar", "array"])
@pytest.mark.parametrize(
    ("name", "operation", "dtype", "scalar"),
    [
        ("add", operator.iadd, "int64", 3),
        ("subtract", operator.isub, "int64", 3),
        ("multiply", operator.imul, "int64", 3),
        ("add", operator.iadd, "bool", True),
        ("multiply", operator.imul, "bool", True),
    ],
)
def test_inplace_integer_operator_benchmark(
    benchmark, backend, operand, name, operation, dtype, scalar
):
    data = np.arange(1, 10_001, dtype=np.int64)
    if dtype == "bool":
        data = data % 2
    data = data.astype(dtype)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    if operand == "array":
        expected_rhs = np.arange(len(data)) % (3 if dtype == "bool" else 5)
        expected_rhs = expected_rhs.astype(dtype)
        rhs = qa.array(expected_rhs.tolist()) if backend == "nvarray" else expected_rhs
    else:
        expected_rhs = rhs = scalar
    result = benchmark.pedantic(
        operation,
        setup=lambda: ((original.copy(), rhs), {}),
        rounds=30,
        warmup_rounds=2,
    )
    expected = operation(data.copy(), expected_rhs)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    ("name", "operation"),
    [
        ("copy", lambda a: a.copy()),
        ("astype", lambda a: a.astype(int)),
        ("reshape", lambda a: a.reshape(100, 100)),
        ("ravel", lambda a: a.ravel()),
        ("transpose", lambda a: a.T),
        ("sum", lambda a: a.sum()),
        ("min", lambda a: a.min()),
        ("max", lambda a: a.max()),
        ("all", lambda a: a.all()),
        ("tolist", lambda a: a.tolist()),
        ("tobytes", lambda a: a.tobytes()),
    ],
)
def test_method_benchmark(benchmark, backend, name, operation):
    data = np.arange(1, 10_001, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    result = benchmark.pedantic(operation, args=(original,), rounds=30, warmup_rounds=2)
    expected = operation(data)
    if isinstance(expected, bytes):
        assert result == expected
    else:
        np.testing.assert_allclose(
            result.tolist() if hasattr(result, "tolist") else result, expected
        )


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    "name",
    [
        "array",
        "nvarray",
        "empty",
        "ones",
        "zeros",
        "zeros_like",
        "arange",
        "linspace",
        "result_type",
        "sum",
        "amin",
        "amax",
        "all",
        "norm",
        "dot",
        "abs",
        "arccos",
        "ceil",
        "cos",
        "floor",
        "radians",
        "round",
        "sign",
        "sin",
        "sqrt",
        "tan",
        "arctan2",
        "hypot",
        "logical_and",
        "maximum",
        "minimum",
        "multiply",
        "divide",
        "where",
        "clip",
        "stack",
        "hstack",
        "cross",
        "argwhere",
        "ix_",
        "unique",
    ],
)
def test_module_function_benchmark(benchmark, backend, name):
    data = np.linspace(0.01, 0.99, 10_000)
    other_data = 1.0 + 0.6 * np.cos(np.arange(10_000) * 0.013)
    values = data.tolist()
    numpy_array = data
    module = qa if backend == "nvarray" else np
    array = qa.array(values) if backend == "nvarray" else data
    other_array = qa.array(other_data.tolist()) if backend == "nvarray" else other_data

    def arguments(backend_module, operand, other_operand):
        if name == "array":
            return (values,), {}
        if name == "nvarray":
            return ((10_000,),), {"dtype": float}
        if name in ("empty", "ones", "zeros"):
            return (10_000,), {"dtype": float}
        if name == "arange":
            return (10_000,), {}
        if name == "linspace":
            return (0.01, 0.99, 10_000), {}
        if name == "result_type":
            return (operand, int), {}
        if name == "logical_and":
            return (operand > 0.5, other_operand > 0.5), {}
        if name in (
            "arctan2",
            "hypot",
            "maximum",
            "minimum",
            "multiply",
            "divide",
            "dot",
        ):
            return (operand, other_operand), {}
        if name == "where":
            return (operand > 0.5, operand, -1.0), {}
        if name == "clip":
            return (operand, 0.25, 0.75), {}
        if name in ("stack", "hstack"):
            return ((operand, other_operand),), {}
        if name == "cross":
            left_vectors = operand[:9_999].reshape(3_333, 3)
            right_vectors = other_operand[:9_999].reshape(3_333, 3)
            return (left_vectors, right_vectors), {}
        if name == "ix_":
            indices = backend_module.arange(100)
            other_indices = backend_module.arange(61)
            return (indices, other_indices), {}
        return (operand,), {}

    if name == "norm":
        operation, reference = module.linalg.norm, np.linalg.norm
    elif name == "nvarray":
        operation = qa.nvarray if backend == "nvarray" else np.ndarray
        reference = np.ndarray
    else:
        operation, reference = getattr(module, name), getattr(np, name)
    args, kwargs = arguments(module, array, other_array)
    expected_args, expected_kwargs = arguments(np, numpy_array, other_data)
    result = benchmark.pedantic(
        operation, args=args, kwargs=kwargs, rounds=30, warmup_rounds=2
    )
    expected = reference(*expected_args, **expected_kwargs)
    if name in ("empty", "nvarray"):
        assert result.shape == expected.shape
        assert np.dtype(result.dtype) == expected.dtype
    elif name == "result_type":
        assert np.dtype(result) == expected
    elif isinstance(expected, tuple):
        assert len(result) == len(expected)
        for actual_item, expected_item in zip(result, expected):
            np.testing.assert_allclose(actual_item.tolist(), expected_item)
    else:
        np.testing.assert_allclose(
            result.tolist() if hasattr(result, "tolist") else result, expected
        )


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize("name", ["nansum", "nanmin", "nanmax"])
def test_nan_reduction_benchmark(benchmark, backend, size, name):
    data = np.linspace(-1.0, 1.0, size)
    data[::5] = np.nan
    array = qa.array(data.tolist()) if backend == "nvarray" else data
    operation = getattr(qa if backend == "nvarray" else np, name)
    result = benchmark(operation, array)
    expected = getattr(np, name)(data)
    np.testing.assert_allclose(result, expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("strided", [False, True], ids=["contiguous", "strided"])
def test_sum_layout_benchmark(benchmark, backend, size, dtype, strided):
    values = np.arange(size) % 7 - 3
    values = values % 3 == 0 if dtype is bool else values.astype(dtype)
    source = np.repeat(values, 2) if strided else values
    array = qa.array(source.tolist(), dtype=dtype) if backend == "nvarray" else source
    if strided:
        array = array[::2]
    result = benchmark((qa if backend == "nvarray" else np).sum, array)
    np.testing.assert_equal(result, np.sum(values))


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [8, 512], ids=["small", "batch"])
@pytest.mark.parametrize("dtype", [float, int], ids=["float64", "int64"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
@pytest.mark.parametrize("name", ["repeat", "unique"])
def test_knot_operation_benchmark(benchmark, backend, size, dtype, reversed_view, name):
    source = (np.arange(size) * 7 % 11).astype(dtype)
    if dtype is float:
        source = source / 10
    array = qa.array(source.tolist(), dtype=dtype) if backend == "nvarray" else source
    if reversed_view:
        array, source = array[::-1], source[::-1]
    module = qa if backend == "nvarray" else np
    if name == "repeat":
        repeats = (np.arange(size) % 4).tolist()
        args, kwargs = (array, repeats), {}
        expected = np.repeat(source, repeats)
    else:
        args, kwargs = (array,), {"return_inverse": True}
        expected = np.unique(source, return_inverse=True)
    result = benchmark.pedantic(
        getattr(module, name), args=args, kwargs=kwargs, rounds=20, warmup_rounds=2
    )
    if name == "unique":
        assert len(result) == len(expected)
        for actual_item, expected_item in zip(result, expected):
            np.testing.assert_array_equal(actual_item.tolist(), expected_item)
            assert np.dtype(actual_item.dtype) == expected_item.dtype
    else:
        np.testing.assert_array_equal(result.tolist(), expected)
        assert np.dtype(result.dtype) == expected.dtype


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("rows", [8, 512], ids=["small", "batch"])
@pytest.mark.parametrize("dtype", [float, int, bool], ids=["float64", "int64", "bool"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
@pytest.mark.parametrize("axis", [0, 1])
def test_concatenate_unequal_shapes_benchmark(
    benchmark, backend, rows, dtype, reversed_view, axis
):
    left_data = np.arange(rows * 3).reshape(rows, 3) % 11 - 5
    right_shape = (rows // 2, 3) if axis == 0 else (rows, 2)
    right_data = np.arange(np.prod(right_shape)).reshape(right_shape) % 7 + 1
    if dtype is bool:
        left_data, right_data = left_data % 3 == 0, right_data % 2 == 0
    else:
        left_data, right_data = left_data.astype(dtype), right_data.astype(dtype)
    if backend == "nvarray":
        left = qa.array(left_data.tolist(), dtype=dtype)
        right = qa.array(right_data.tolist(), dtype=dtype)
        module = qa
    else:
        left, right, module = left_data, right_data, np
    if reversed_view:
        left, right = left[::-1, ::-1], right[::-1, ::-1]
        left_data, right_data = left_data[::-1, ::-1], right_data[::-1, ::-1]
    result = benchmark.pedantic(
        module.concatenate,
        args=((left, right),),
        kwargs={"axis": axis},
        rounds=20,
        warmup_rounds=2,
    )
    expected = np.concatenate((left_data, right_data), axis=axis)
    np.testing.assert_array_equal(result.tolist(), expected)
    assert np.dtype(result.dtype) == expected.dtype


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("rows", [8, 512], ids=["small", "batch"])
@pytest.mark.parametrize("dtype", [float, int], ids=["float64", "int64"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
def test_vector_batch_norm_benchmark(benchmark, backend, rows, dtype, reversed_view):
    source = (np.arange(rows * 3).reshape(rows, 3) % 13 - 6).astype(dtype)
    array = qa.array(source.tolist(), dtype=dtype) if backend == "nvarray" else source
    if reversed_view:
        array, source = array[::-1, ::-1], source[::-1, ::-1]
    operation = qa.linalg.norm if backend == "nvarray" else np.linalg.norm
    result = benchmark.pedantic(
        operation, args=(array,), kwargs={"axis": 1}, rounds=20, warmup_rounds=2
    )
    expected = np.linalg.norm(source, axis=1)
    np.testing.assert_allclose(result.tolist(), expected)
    assert np.dtype(result.dtype) == expected.dtype


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("shape", [(6, 9), (48, 64)], ids=["small", "batch"])
@pytest.mark.parametrize("dtype", [float, int, bool], ids=["float64", "int64", "bool"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
@pytest.mark.parametrize("axis", [0, 1])
@pytest.mark.parametrize("keepdims", [False, True])
@pytest.mark.parametrize(
    "name", ["sum", "prod", "mean", "amin", "amax", "all", "any", "var", "std"]
)
def test_axis_reduction_layout_benchmark(
    benchmark, backend, shape, dtype, reversed_view, axis, keepdims, name
):
    row, col = np.indices(shape)
    values = (row * 5 + col * 3) % 7 - 3
    if name == "prod":
        values = np.where(values < 0, -1, 1)
        values[(row % 4 == 0) & (col % 4 == 0)] = 0
    source = values % 3 == 0 if dtype is bool else values.astype(dtype)
    array = qa.array(source.tolist(), dtype=dtype) if backend == "nvarray" else source
    if reversed_view:
        array, source = array[::-1, ::-1], source[::-1, ::-1]
    operation = getattr(qa if backend == "nvarray" else np, name)
    result = benchmark.pedantic(
        operation,
        args=(array,),
        kwargs={"axis": axis, "keepdims": keepdims},
        rounds=20,
        warmup_rounds=2,
    )
    expected = getattr(np, name)(source, axis=axis, keepdims=keepdims)
    np.testing.assert_allclose(result.tolist(), expected, rtol=1e-12, atol=1e-12)
    assert np.dtype(result.dtype) == expected.dtype


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("rows", [8, 512], ids=["small", "batch"])
@pytest.mark.parametrize(
    "dtypes",
    [(float, int), (int, float), (int, int)],
    ids=["float-int", "int-float", "int-int"],
)
@pytest.mark.parametrize("strided", [False, True], ids=["contiguous", "strided"])
@pytest.mark.parametrize(
    "name",
    [
        "add",
        "subtract",
        "multiply",
        "divide",
        "true_divide",
        "floor_divide",
        "remainder",
        "mod",
        "power",
        "less",
        "less_equal",
        "greater",
        "greater_equal",
        "equal",
        "not_equal",
        "logical_and",
        "logical_or",
        "logical_xor",
    ],
)
def test_broadcast_output_benchmark(benchmark, backend, rows, dtypes, strided, name):
    left_dtype, right_dtype = dtypes
    left_data = (np.arange(rows * 3).reshape(rows, 3) % 11 - 5).astype(left_dtype)
    right_data = np.array([[1, 2, 4]], dtype=right_dtype)
    comparisons = {
        "less",
        "less_equal",
        "greater",
        "greater_equal",
        "equal",
        "not_equal",
    }
    logical = {"logical_and", "logical_or", "logical_xor"}
    output_dtype = (
        bool
        if name in comparisons | logical
        else np.result_type(left_dtype, right_dtype)
    )
    if name in ("divide", "true_divide"):
        output_dtype = float
    fill_value = True if output_dtype is bool else -123
    storage_shape = (rows, 6 if strided else 3)
    expected_storage = np.full(storage_shape, fill_value, dtype=output_dtype)
    expected = expected_storage[:, ::2] if strided else expected_storage
    getattr(np, name)(left_data, right_data, out=expected)
    if backend == "nvarray":
        module = qa
        left = qa.array(left_data.tolist(), dtype=left_dtype)
        right = qa.array(right_data.tolist(), dtype=right_dtype)
        storage = qa.full(storage_shape, fill_value, dtype=output_dtype)
    else:
        module = np
        left, right = left_data, right_data
        storage = np.full(storage_shape, fill_value, dtype=output_dtype)
    if strided:
        left, right = left[::-1, ::-1], right[:, ::-1]
        left_data, right_data = left_data[::-1, ::-1], right_data[:, ::-1]
        getattr(np, name)(left_data, right_data, out=expected)
    out = storage[:, ::2] if strided else storage
    result = benchmark.pedantic(
        getattr(module, name),
        args=(left, right),
        kwargs={"out": out},
        rounds=20,
        warmup_rounds=2,
    )
    assert result is out
    np.testing.assert_array_equal(storage.tolist(), expected_storage)
    assert np.dtype(out.dtype) == expected.dtype


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("shape", [(8, 12), (48, 64)], ids=["small", "batch"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
@pytest.mark.parametrize(
    "name",
    [
        "sin",
        "cos",
        "tan",
        "arcsin",
        "arccos",
        "arctan",
        "sinh",
        "arcsinh",
        "exp",
        "expm1",
        "log",
        "log1p",
        "log2",
        "log10",
        "sqrt",
    ],
)
def test_transcendental_domain_layout_benchmark(
    benchmark, backend, shape, reversed_view, name
):
    source = ((np.arange(shape[0] * shape[1]).reshape(shape) % 161) - 80) / 100
    if name in ("log", "log2", "log10", "sqrt"):
        source = np.abs(source) + 0.125
    array = qa.array(source.tolist()) if backend == "nvarray" else source
    if reversed_view:
        array, source = array[::-1, ::-1], source[::-1, ::-1]
    operation = getattr(qa if backend == "nvarray" else np, name)
    result = benchmark.pedantic(
        operation,
        args=(array,),
        rounds=20,
        warmup_rounds=2,
        iterations=1000 if name == "sqrt" else 1,
    )
    expected = getattr(np, name)(source)
    np.testing.assert_allclose(result.tolist(), expected, rtol=1e-12, atol=1e-12)
    assert np.dtype(result.dtype) == expected.dtype


def _new_option_arguments(case, size, backend):
    module = qa if backend == "nvarray" else np

    def array(values):
        return qa.array(values.tolist()) if backend == "nvarray" else values.copy()

    if case.startswith(("sin_", "sqrt_")):
        name = case.split("_", 1)[0]
        values = np.linspace(0.125, 2.0, size)
        return getattr(module, name), (array(values),), {"out": module.full(size, -7.0)}

    if case.startswith(("sum_", "mean_")):
        name, form, option = case.split("_", 2)
        values = np.linspace(0.125, 2.0, size * 12).reshape(size, 4, 3)
        source = array(values)
        axes = (0, 2) if option in ("axis_tuple", "combined") else 1
        kwargs = {"axis": axes}
        if option.startswith("dtype_"):
            kwargs["dtype"] = {
                "dtype_int": int,
                "dtype_float": float,
                "dtype_bool": bool,
            }[option]
        elif option == "combined":
            kwargs["dtype"] = float
        if option in ("out", "combined"):
            kwargs["out"] = module.zeros((4,) if option == "combined" else (size, 3))
        operation = getattr(source, name) if form == "method" else getattr(module, name)
        return operation, () if form == "method" else (source,), kwargs

    if case.startswith("unique_"):
        option = case.removeprefix("unique_")
        values = np.arange(size, dtype=np.int64) % 11
        if option.startswith("axis0_"):
            values = np.stack((values, values % 3), axis=1)
            option = option.removeprefix("axis0_")
            kwargs = {"axis": 0}
        else:
            kwargs = {}
        if "index" in option:
            kwargs["return_index"] = True
        if "counts" in option:
            kwargs["return_counts"] = True
        if "inverse" in option:
            kwargs["return_inverse"] = True
        return module.unique, (array(values),), kwargs

    if case.startswith("linspace_"):
        option = case.removeprefix("linspace_")
        if option in ("axis", "combined"):
            args = (array(np.array([-3.0, 1.0, 5.0])), array(np.array([2.0, 4.0, 9.0])))
            kwargs = {"num": size, "axis": 1}
        else:
            args = (-3.0, 9.0)
            kwargs = {"num": size}
        if option in ("endpoint", "combined"):
            kwargs["endpoint"] = False
        if option in ("retstep", "combined"):
            kwargs["retstep"] = True
        if option.startswith("dtype_"):
            kwargs["dtype"] = {
                "dtype_int": int,
                "dtype_float": float,
                "dtype_bool": bool,
            }[option]
        elif option == "combined":
            kwargs["dtype"] = int
        return module.linspace, args, kwargs

    if case.startswith("zeros_like_"):
        dtype = {
            "zeros_like_int": int,
            "zeros_like_float": float,
            "zeros_like_bool": bool,
        }[case]
        values = array(
            np.arange(size) if dtype is float else np.linspace(0.125, 2.0, size)
        )
        return module.zeros_like, (values,), {"dtype": dtype}

    if case.startswith("where_nonzero_"):
        values = np.arange(size * (2 if case.endswith("_2d") else 1)) % 3
        if case.endswith("_2d"):
            values = values.reshape(size, 2)
        return module.where, (array(values),), {}

    if case.startswith(("vector_norm_", "matrix_norm_")):
        vector = case.startswith("vector_")
        option = case.removeprefix("vector_norm_" if vector else "matrix_norm_")
        orders = {
            "0": 0,
            "1": 1,
            "minus1": -1,
            "2": 2,
            "minus2": -2,
            "3": 3,
            "inf": float("inf"),
            "minusinf": -float("inf"),
            "default": None,
            "fro": "fro",
            "nuc": "nuc",
            "swapped_axes": None,
        }
        if vector:
            values = np.linspace(0.125, 2.0, size)
            kwargs = {"axis": 0, "ord": orders[option]}
        else:
            side = 3 if size == 8 else 8
            matrix = np.eye(side) * 4 + np.arange(side * side).reshape(side, side) / (
                side * side
            )
            values = np.stack((matrix, matrix + np.eye(side)))
            kwargs = {
                "axis": (2, 0) if option == "swapped_axes" else (1, 2),
                "ord": orders[option],
            }
        return module.linalg.norm, (array(values),), kwargs
    raise ValueError(f"Unknown option benchmark: {case}")


def _assert_option_result(actual, expected):
    if isinstance(expected, tuple):
        assert isinstance(actual, tuple)
        assert len(actual) == len(expected)
        for left, right in zip(actual, expected):
            _assert_option_result(left, right)
        return
    actual, expected = np.asarray(actual), np.asarray(expected)
    assert actual.shape == expected.shape
    assert actual.dtype == expected.dtype
    if expected.dtype.kind == "f":
        np.testing.assert_allclose(
            actual, expected, rtol=1e-12, atol=1e-12, equal_nan=True
        )
    else:
        np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", OPTION_SIZES, ids=["small", "batch"])
@pytest.mark.parametrize("case", OPTION_CASES)
def test_new_option_benchmark(benchmark, backend, size, case):
    operation, args, kwargs = _new_option_arguments(case, size, backend)
    reference, reference_args, reference_kwargs = _new_option_arguments(
        case, size, "numpy"
    )
    expected = reference(*reference_args, **reference_kwargs)
    result = benchmark.pedantic(
        operation, args=args, kwargs=kwargs, rounds=20, iterations=10, warmup_rounds=2
    )
    if kwargs.get("out") is not None:
        assert result is kwargs["out"]
    _assert_option_result(result, expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    "case", ["maximum_columns", "abs_column", "clip_column", "dot_transposed_3x3"]
)
def test_knurling_array_layout_benchmark(benchmark, backend, case):
    rows = 33**3
    left = np.linspace(-1.0, 0.5, rows)
    right = np.linspace(0.5, -1.0, rows)
    module = qa if backend == "nvarray" else np
    if case == "maximum_columns":
        source = np.column_stack((left, right))
        values = module.asarray(source)
        operation, args = module.maximum, (values[:, 0], values[:, 1])
        expected = np.maximum(source[:, 0], source[:, 1])
    elif case == "abs_column":
        source = np.column_stack((left, right, np.linspace(-2.5, 2.5, rows)))
        operation, args = module.abs, (module.asarray(source)[:, 2],)
        expected = np.abs(source[:, 2])
    elif case == "clip_column":
        source = np.linspace(0.4, 1.04, rows).reshape(-1, 1)
        operation, args = module.clip, (module.asarray(source), 0, 1)
        expected = np.clip(source, 0, 1)
    else:
        source = np.column_stack((left, right, np.linspace(-2.5, 2.5, rows)))
        matrix = np.array([[0.8, -0.6, 0.0], [0.6, 0.8, 0.0], [0.0, 0.0, 1.0]])
        operation, args = module.dot, (module.asarray(source), module.asarray(matrix).T)
        expected = np.dot(source, matrix.T)
    result = benchmark.pedantic(
        operation, args=args, rounds=20, iterations=20, warmup_rounds=2
    )
    if case == "dot_transposed_3x3":
        np.testing.assert_allclose(np.asarray(result), expected, rtol=1e-14, atol=1e-14)
    else:
        np.testing.assert_array_equal(np.asarray(result), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    "reversed_indices", [False, True], ids=["contiguous", "reversed"]
)
def test_multidimensional_row_gather_benchmark(benchmark, backend, reversed_indices):
    rng = np.random.default_rng(2718)
    vertices = rng.random((2673, 3))
    indices = rng.integers(-len(vertices), len(vertices), size=(5056, 3), dtype=np.int64)
    if reversed_indices:
        indices = indices[:, ::-1]
    expected = vertices[indices]
    if backend == "nvarray":
        vertices, indices = qa.asarray(vertices), qa.asarray(indices)
    result = benchmark.pedantic(
        operator.getitem,
        args=(vertices, indices),
        rounds=20,
        iterations=20,
        warmup_rounds=2,
    )
    np.testing.assert_array_equal(np.asarray(result), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("shape", [(8, 12), (48, 64)], ids=["small", "batch"])
@pytest.mark.parametrize("dtype", [float, int, bool], ids=["float64", "int64", "bool"])
@pytest.mark.parametrize("layout", ["contiguous", "reversed", "transposed-strided"])
@pytest.mark.parametrize(
    "name",
    [
        "axis_sum",
        "take",
        "mask",
        "gather",
        "where",
        "add",
        "compare",
        "module_add",
        "module_less",
    ],
)
def test_multidimensional_selection_layout_benchmark(
    benchmark, backend, shape, dtype, layout, name
):
    source = (np.arange(shape[0] * shape[1]).reshape(shape) % 17) - 8
    source = (source % 3 == 0) if dtype is bool else source.astype(dtype)
    original = (
        qa.array(source.tolist(), dtype=dtype) if backend == "nvarray" else source
    )
    if layout == "reversed":
        original, source = original[::-1, ::-1], source[::-1, ::-1]
    elif layout == "transposed-strided":
        original, source = original.T[::2, :], source.T[::2, :]
    mask_data = np.indices(source.shape).sum(axis=0) % 3 == 0
    indices_data = np.array([source.shape[1] - 1, 0, source.shape[1] // 2])
    row_indices_data = np.array([source.shape[0] - 1, 0, source.shape[0] // 2])
    module = qa if backend == "nvarray" else np
    mask = (
        qa.array(mask_data.tolist(), dtype=bool) if backend == "nvarray" else mask_data
    )
    indices = (
        qa.array(indices_data.tolist(), dtype=int)
        if backend == "nvarray"
        else indices_data
    )
    row_indices = (
        qa.array(row_indices_data.tolist(), dtype=int)
        if backend == "nvarray"
        else row_indices_data
    )
    operations = {
        "axis_sum": lambda a, m, i: m.sum(a, axis=1),
        "take": lambda a, m, i: m.take(a, i, axis=1),
        "mask": lambda a, m, i: a[i],
        "gather": lambda a, m, i: a[i],
        "where": lambda a, m, i: m.where(i, a, a[::-1]),
        "add": lambda a, m, i: a + a[::-1],
        "compare": lambda a, m, i: a < a[::-1],
        "module_add": lambda a, m, i: m.add(a, a[::-1]),
        "module_less": lambda a, m, i: m.less(a, a[::-1]),
    }
    operation = operations[name]
    extra, reference_extra = {
        "take": (indices, indices_data),
        "gather": (row_indices, row_indices_data),
    }.get(name, (mask, mask_data))
    result = benchmark.pedantic(
        operation, args=(original, module, extra), rounds=20, warmup_rounds=2
    )
    expected = operation(source, np, reference_extra)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("shape", [(8, 12), (48, 64)], ids=["small", "batch"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
@pytest.mark.parametrize(
    "method",
    [
        "__rfloordiv__",
        "__rdivmod__",
        "__rlshift__",
        "__rrshift__",
        "__rxor__",
        "__rmatmul__",
    ],
)
def test_reflected_integer_layout_benchmark(
    benchmark, backend, shape, reversed_view, method
):
    source = np.arange(shape[0] * shape[1], dtype=int).reshape(shape) % 5 + 1
    array = qa.array(source.tolist(), dtype=int) if backend == "nvarray" else source
    if reversed_view:
        array, source = array[::-1, ::-1], source[::-1, ::-1]
    if method == "__rmatmul__":
        left_data = np.arange(3 * shape[0], dtype=int).reshape(3, shape[0]) % 7 - 3
        left = (
            qa.array(left_data.tolist(), dtype=int)
            if backend == "nvarray"
            else left_data
        )
    else:
        left_data = left = 17
    result = benchmark.pedantic(
        getattr(array, method), args=(left,), rounds=20, warmup_rounds=2
    )
    expected = getattr(source, method)(left_data)
    if isinstance(expected, tuple):
        for actual_item, expected_item in zip(result, expected):
            np.testing.assert_array_equal(actual_item.tolist(), expected_item)
    else:
        np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("dtype", [float, int, bool], ids=["float64", "int64", "bool"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
@pytest.mark.parametrize("name", ["mask", "paired_indices", "negative_slice"])
def test_multidimensional_assignment_benchmark(
    benchmark, backend, dtype, reversed_view, name
):
    source = np.arange(8 * 12).reshape(8, 12) % 7 - 3
    source = source % 3 == 0 if dtype is bool else source.astype(dtype)
    mask_data = np.indices(source.shape).sum(axis=0) % 3 == 0
    rows_data = np.array([7, 0, 3])
    cols_data = np.array([11, 1, 5])
    if backend == "nvarray":
        original = qa.array(source.tolist(), dtype=dtype)
        mask = qa.array(mask_data.tolist(), dtype=bool)
        rows = qa.array(rows_data.tolist(), dtype=int)
        cols = qa.array(cols_data.tolist(), dtype=int)
    else:
        original, mask, rows, cols = source, mask_data, rows_data, cols_data
    index = {
        "mask": mask,
        "paired_indices": (rows, cols),
        "negative_slice": (slice(None, None, -2), slice(1, None, 2)),
    }[name]
    reference_index = {
        "mask": mask_data,
        "paired_indices": (rows_data, cols_data),
        "negative_slice": (slice(None, None, -2), slice(1, None, 2)),
    }[name]
    expected = source.copy()
    if reversed_view:
        expected = expected[::-1, ::-1]
    values = (
        np.arange(expected[reference_index].size).reshape(
            expected[reference_index].shape
        )
        % 2
    )
    values = values.astype(dtype)
    rhs = qa.array(values.tolist(), dtype=dtype) if backend == "nvarray" else values
    expected[reference_index] = values

    def setup():
        array = original.copy()
        return ((array[::-1, ::-1] if reversed_view else array, index, rhs), {})

    def assign(array, key, value):
        array[key] = value
        return array

    result = benchmark.pedantic(assign, setup=setup, rounds=20, warmup_rounds=2)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("dtype", [float, int, bool], ids=["float64", "int64", "bool"])
@pytest.mark.parametrize("reversed_view", [False, True], ids=["contiguous", "reversed"])
def test_scalar_mask_assignment_benchmark(benchmark, backend, dtype, reversed_view):
    source = (np.arange(48 * 64).reshape(48, 64) % 7).astype(dtype)
    mask_data = np.indices(source.shape).sum(axis=0) % 3 == 0
    scalar = dtype(1)
    if backend == "nvarray":
        original = qa.array(source.tolist(), dtype=dtype)
        mask = qa.array(mask_data.tolist(), dtype=bool)
    else:
        original, mask = source, mask_data
    expected = source.copy()
    if reversed_view:
        expected = expected[::-1, ::-1]
    expected[mask_data] = scalar

    def setup():
        array = original.copy()
        return ((array[::-1, ::-1] if reversed_view else array, mask, scalar), {})

    def assign(array, key, value):
        array[key] = value
        return array

    result = benchmark.pedantic(assign, setup=setup, rounds=100, warmup_rounds=5)
    np.testing.assert_array_equal(result.tolist(), expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("strided", [False, True], ids=["contiguous", "strided"])
@pytest.mark.benchmark(group="array-add")
def test_array_add(benchmark, backend, strided):
    data = np.linspace(-1, 1, 300_000)
    if backend == "nvarray":
        a = qa.array(data.tolist())
        b = qa.array(data.tolist())
    else:
        a = data.copy()
        b = data.copy()
    if strided:
        a, b = a[::2], b[::2]
        expected = data[::2] * 2
    else:
        expected = data * 2
    result = benchmark(operator.add, a, b)
    np.testing.assert_allclose(result.tolist(), expected)


def _box_sdf(module, points, center, half_size):
    q = module.abs(points - center) - half_size
    return module.linalg.norm(module.maximum(q, 0), axis=1) + module.minimum(
        module.amax(q, axis=1), 0
    )


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.benchmark(group="box-sdf")
def test_box_sdf(benchmark, backend):
    center = (0.25, -0.5, 0.75)
    half_size = (1.0, 0.8, 0.6)
    points = [
        (((i % 97) - 48) * 0.04, ((i % 89) - 44) * 0.05, ((i % 83) - 41) * 0.06)
        for i in range(100_000)
    ]
    np_points, np_center, np_half = map(np.array, (points, center, half_size))
    expected = _box_sdf(np, np_points, np_center, np_half)
    if backend == "nvarray":
        module = qa
        operands = map(qa.array, (points, center, half_size))
    else:
        module = np
        operands = (np_points, np_center, np_half)
    result = benchmark(_box_sdf, module, *operands)
    np.testing.assert_allclose(result.tolist(), expected, rtol=1e-12, atol=1e-12)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize(
    "operation", ["repr", "contains", "len", "pickle", "unpickle", "iter", "reversed"]
)
def test_public_protocol_benchmark(benchmark, backend, size, operation):
    import pickle

    module = qa if backend == "nvarray" else np
    source = module.array(list(range(size)))
    if operation == "repr":
        result = benchmark(repr, source)
        assert isinstance(result, str) and result
    elif operation == "contains":
        result = benchmark(operator.contains, source, size - 1)
        assert result
    elif operation == "len":
        assert benchmark(len, source) == size
    elif operation == "iter":
        assert benchmark(list, source) == list(range(size))
    elif operation == "reversed":
        result = benchmark(lambda: list(reversed(source)))
        assert result == list(range(size - 1, -1, -1))
    elif operation == "unpickle":
        payload = pickle.dumps(source)
        restored = benchmark(pickle.loads, payload)
        assert restored.shape == source.shape
        np.testing.assert_array_equal(restored, source)
    else:
        payload = benchmark(pickle.dumps, source)
        restored = pickle.loads(payload)
        assert restored.shape == source.shape
        np.testing.assert_array_equal(restored, source)
