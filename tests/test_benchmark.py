import operator
from collections import deque

import numpy as np
import pytest

import benchmark as sdf_benchmark
import nvarray as qa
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
            _numpy_cross_2d if name == "cross" and dimension == 2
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
@pytest.mark.parametrize("operation", [qa.squared_distance, _vector_squared_distance],
                         ids=["fused", "expression"])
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
def test_linear_math_tuple_comparison(benchmark, dimension, name, tuple_side, row_mode, backend):
    vec = Vec2 if dimension == 2 else Vec3
    left = (3.0, 4.0) if dimension == 2 else (3.0, 4.0, 12.0)
    right = (5.0, 6.0) if dimension == 2 else (5.0, 6.0, 7.0)
    reference = getattr(vec, name)
    reference_args = (right, left) if tuple_side == "left" else (left, right)
    expected = reference(*reference_args)
    if backend == "lin_math":
        if row_mode == "indexed":
            operation = (
                (lambda rows, value: reference(value, rows[0])) if tuple_side == "left"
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
    np.testing.assert_allclose(result.tolist() if hasattr(result, "tolist") else result, expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    ("name", "operation", "integer"),
    [
        ("add", lambda a: 3 + a, False),
        ("subtract", lambda a: 3 - a, False),
        ("multiply", lambda a: 3 * a, False),
        ("divide", lambda a: 3 / a, False),
        ("modulo", lambda a: 3 % a, False),
        ("power", lambda a: 3 ** a, False),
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
        ("boolean_bitwise_or", operator.or_, "bool", True),
    ],
)
def test_scalar_layout_benchmark(benchmark, backend, layout, name, operation, dtype, scalar):
    data = (np.arange(20_000, dtype=np.int64) % 3 + 1).astype(dtype)
    if dtype == "bool":
        data[::2] = False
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
    observed = [value.tolist() if hasattr(value, "tolist") else value for value in observed]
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
    result = benchmark.pedantic(operator.contains, args=(original, value), rounds=30, warmup_rounds=2)
    assert result == (value in data)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
def test_scalar_write_benchmark(benchmark, backend):
    data = np.arange(10_000, dtype=np.float64)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    benchmark.pedantic(operator.setitem, args=(original, 5000, 42.0), rounds=50, iterations=1000)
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
    np.testing.assert_allclose(result.tolist() if hasattr(result, "tolist") else result, expected)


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
    rhs = (qa.array([3.0] * len(data)) if backend == "nvarray"
           else np.full_like(data, 3.0)) if operand == "array" else 3
    result = benchmark.pedantic(
        operation,
        setup=lambda: ((original.copy(), rhs), {}),
        rounds=30,
        warmup_rounds=2,
    )
    expected = operation(data.copy(), 3)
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
def test_inplace_integer_operator_benchmark(benchmark, backend, operand, name, operation, dtype, scalar):
    data = np.arange(1, 10_001, dtype=np.int64)
    if dtype == "bool":
        data = data % 2
    data = data.astype(dtype)
    original = qa.array(data.tolist()) if backend == "nvarray" else data
    rhs = (qa.array([scalar] * len(data)) if backend == "nvarray"
           else np.full(data.shape, scalar, dtype=dtype)) if operand == "array" else scalar
    result = benchmark.pedantic(
        operation, setup=lambda: ((original.copy(), rhs), {}), rounds=30, warmup_rounds=2
    )
    expected = operation(data.copy(), scalar)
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
        np.testing.assert_allclose(result.tolist() if hasattr(result, "tolist") else result, expected)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize(
    "name",
    [
        "array", "nvarray", "empty", "ones", "zeros", "zeros_like", "arange", "linspace", "result_type",
        "sum", "amin", "amax", "all", "norm", "dot",
        "abs", "arccos", "ceil", "cos", "floor", "radians", "round", "sign", "sin", "sqrt", "tan",
        "arctan2", "hypot", "logical_and", "maximum", "minimum", "multiply", "divide",
        "where", "clip", "stack", "hstack", "cross", "argwhere", "ix_", "unique",
    ],
)
def test_module_function_benchmark(benchmark, backend, name):
    data = np.linspace(0.01, 0.99, 10_000)
    values = data.tolist()
    numpy_array = data
    module = qa if backend == "nvarray" else np
    array = qa.array(values) if backend == "nvarray" else data

    def arguments(backend_module, operand):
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
        if name in ("arctan2", "hypot", "logical_and", "maximum", "minimum", "multiply", "divide", "dot"):
            return (operand, operand), {}
        if name == "where":
            return (operand > 0.5, operand, -1.0), {}
        if name == "clip":
            return (operand, 0.25, 0.75), {}
        if name in ("stack", "hstack"):
            return ((operand, operand),), {}
        if name == "cross":
            vectors = operand[:9_999].reshape(3_333, 3)
            return (vectors, vectors), {}
        if name == "ix_":
            indices = backend_module.arange(100)
            return (indices, indices), {}
        return (operand,), {}

    if name == "norm":
        operation, reference = module.linalg.norm, np.linalg.norm
    elif name == "nvarray":
        operation = qa.nvarray if backend == "nvarray" else np.ndarray
        reference = np.ndarray
    else:
        operation, reference = getattr(module, name), getattr(np, name)
    args, kwargs = arguments(module, array)
    expected_args, expected_kwargs = arguments(np, numpy_array)
    result = benchmark.pedantic(operation, args=args, kwargs=kwargs, rounds=30, warmup_rounds=2)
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
        np.testing.assert_allclose(result.tolist() if hasattr(result, "tolist") else result, expected)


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


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.benchmark(group="box-sdf")
def test_box_sdf(benchmark, backend):
    points = [
        (((i % 97) - 48) * 0.04, ((i % 89) - 44) * 0.05, ((i % 83) - 41) * 0.06)
        for i in range(sdf_benchmark.COUNT)
    ]
    np_points, np_center, np_half = map(
        np.array, (points, sdf_benchmark.CENTER, sdf_benchmark.HALF_SIZE)
    )
    expected = sdf_benchmark.box_array(np, np_points, np_center, np_half)
    if backend == "nvarray":
        module = qa
        operands = map(qa.array, (points, sdf_benchmark.CENTER, sdf_benchmark.HALF_SIZE))
    else:
        module = np
        operands = (np_points, np_center, np_half)
    result = benchmark(sdf_benchmark.box_array, module, *operands)
    np.testing.assert_allclose(result.tolist(), expected, rtol=1e-12, atol=1e-12)
