import operator

import numpy as np
import pytest

import nvarray as qa
from lin_math import Geom, Mat3, Vec3


_UNARY = (
    "abs", "absolute", "arccos", "bitwise_invert", "bitwise_not", "ceil",
    "cos", "deg2rad", "degrees", "floor", "invert", "logical_not", "negative",
    "positive", "rad2deg", "radians", "round", "sign", "sin", "sqrt", "tan",
)
_BINARY = (
    "add", "arctan2", "bitwise_and", "bitwise_or", "bitwise_xor", "divide",
    "divmod", "equal", "floor_divide", "greater", "greater_equal", "hypot",
    "left_shift", "less", "less_equal", "logical_and", "logical_or",
    "logical_xor", "maximum", "minimum", "mod", "multiply", "not_equal",
    "pow", "power", "remainder", "right_shift", "subtract", "true_divide",
)
_OTHER = (
    "all", "amax", "amin", "arange", "argwhere", "array", "clip", "cross",
    "distance", "dot", "empty", "from_buffer", "hstack", "ix_", "linalg.norm",
    "linspace", "matmul", "normalize", "ones", "nvarray", "result_type",
    "squared_distance", "squared_length", "stack", "sum", "unique", "where",
    "zeros", "zeros_like",
)
_METHODS = (
    "all", "astype", "copy", "max", "min", "ravel", "reshape", "sum",
    "tobytes", "tolist",
)
_INTEGER = {
    "bitwise_invert", "bitwise_not", "invert", "bitwise_and", "bitwise_or",
    "bitwise_xor", "left_shift", "right_shift", "operator.xor",
    "operator.left_shift", "operator.right_shift", "operator.floordiv",
    "operator.divmod",
}
_OPERATORS = (
    "operator.floordiv", "operator.xor", "operator.left_shift",
    "operator.right_shift", "operator.divmod",
)
_LIN_VECTOR = {
    "abs": "abs", "absolute": "abs", "negative": "neg", "positive": "pos",
    "add": "add", "subtract": "sub", "multiply": "mul", "divide": "div",
    "true_divide": "div", "cross": "cross", "distance": "distance", "dot": "dot",
    "linalg.norm": "length", "matmul": "dot", "normalize": "normalize",
    "squared_distance": "squaredDistance", "squared_length": "squaredLength",
}
_LIN_UNARY = {"abs", "absolute", "negative", "positive", "linalg.norm", "normalize", "squared_length"}


def _numpy_squared_distance(a, b):
    difference = b - a
    return np.dot(difference, difference)


def _cases():
    for name in (*_UNARY, *_BINARY, *_OTHER):
        for size in (3, 1024):
            backends = ("numpy", "lin_math", "nvarray") if size == 3 and name in _LIN_VECTOR else ("numpy", "nvarray")
            for backend in backends:
                yield pytest.param(name, size, backend, id=f"{backend}-{name}-{size}")
    for name in _OPERATORS:
        for size in (3, 1024):
            for backend in ("numpy", "nvarray"):
                yield pytest.param(name, size, backend, id=f"{backend}-{name}-{size}")
    for name in _METHODS:
        for size in (3, 1024):
            for backend in ("numpy", "nvarray"):
                yield pytest.param(f"method.{name}", size, backend, id=f"{backend}-method.{name}-{size}")
    for name in ("linalg.det", "determinant", "coplanar"):
        for size in (3, 1024):
            backends = ("numpy", "lin_math", "nvarray") if size == 3 and name != "coplanar" else (
                ("lin_math", "nvarray") if name == "coplanar" else ("numpy", "nvarray")
            )
            for backend in backends:
                yield pytest.param(name, size, backend, id=f"{backend}-{name}-{size}")


def _arguments(name, size, backend):
    if backend == "lin_math" and name in _LIN_VECTOR:
        value = (3.0, 4.0, 5.0) if name == "cross" else tuple((i % 19 + 1) / 20 for i in range(size))
        if name in _LIN_UNARY:
            args = (value,)
        elif name in ("distance", "squared_distance"):
            args = (value, tuple(x * 2 for x in value))
        else:
            args = (value, value)
        return getattr(Vec3, _LIN_VECTOR[name]), args, {}
    module = qa if backend == "nvarray" else np
    data = np.array([(i % 19 + 1) / 20 for i in range(size)], dtype=float)
    if name in _INTEGER:
        data = np.arange(size, dtype=np.int64) % 7 + 1
    value = qa.array(data.tolist()) if backend == "nvarray" else data

    if name.startswith("method."):
        method = name.removeprefix("method.")
        args = (int,) if method == "astype" else ((1, size) if method == "reshape" else ())
        return operator.methodcaller(method, *args), (value,), {}
    if name.startswith("operator."):
        operation = {
            "operator.floordiv": operator.floordiv,
            "operator.xor": operator.xor,
            "operator.left_shift": operator.lshift,
            "operator.right_shift": operator.rshift,
            "operator.divmod": divmod,
        }[name]
        return operation, (value, value), {}
    if name in _UNARY:
        return getattr(module, name), (value,), {}
    if name == "logical_or":
        left = [float(i % 2) for i in range(size)]
        right = [float((i // 2) % 2) for i in range(size)]
        return module.logical_or, (module.array(left), module.array(right)), {}
    if name in _BINARY:
        return getattr(module, name), (value, value), {}
    if name in ("array",):
        return module.array, (data.tolist(),), {}
    if name == "from_buffer":
        return (qa.from_buffer if backend == "nvarray" else np.asarray), (memoryview(data),), {}
    if name == "nvarray":
        return (qa.nvarray if backend == "nvarray" else np.zeros), (size,), {}
    if name in ("zeros", "ones", "empty"):
        return getattr(module, name), (size,), {}
    if name == "arange":
        return module.arange, (size,), {}
    if name == "linspace":
        return module.linspace, (0.05, 0.95, size), {}
    if name == "result_type":
        return module.result_type, (value, int), {}
    if name in ("dot", "matmul"):
        return getattr(module, name), (value, value), {}
    if name == "cross":
        vectors = np.array([3.0, 4.0, 5.0]) if size == 3 else np.tile([3.0, 4.0, 5.0], (size, 1))
        value = qa.array(vectors.tolist()) if backend == "nvarray" else vectors
        return module.cross, (value, value), {}
    if name in ("stack", "hstack"):
        return getattr(module, name), ((value, value),), {}
    if name == "ix_":
        indices = qa.arange(size) if backend == "nvarray" else np.arange(size)
        return module.ix_, (indices, indices), {}
    if name == "where":
        return module.where, (value > 0.5, value, -1.0), {}
    if name == "clip":
        return module.clip, (value, 0.25, 0.75), {}
    if name == "linalg.norm":
        return module.linalg.norm, (value,), {}
    if name == "distance":
        operation = qa.distance if backend == "nvarray" else lambda a, b: np.linalg.norm(b - a)
        return operation, (value, value * 2), {}
    if name == "squared_distance":
        operation = qa.squared_distance if backend == "nvarray" else _numpy_squared_distance
        return operation, (value, value * 2), {}
    if name == "squared_length":
        operation = qa.squared_length if backend == "nvarray" else lambda a: np.dot(a, a)
        return operation, (value,), {}
    if name == "normalize":
        operation = qa.normalize if backend == "nvarray" else lambda a: a / np.linalg.norm(a)
        return operation, (value,), {}
    if name in ("linalg.det", "determinant"):
        side = 3 if size == 3 else 32
        matrix = np.eye(side) * 2
        matrix[0, 1] = 0.5
        if backend == "lin_math":
            return Mat3.determinant, (tuple(map(tuple, matrix.tolist())),), {}
        if backend == "nvarray":
            operation = qa.linalg.det if name == "linalg.det" else qa.determinant
            return operation, (qa.array(matrix.tolist()),), {}
        return np.linalg.det, (matrix,), {}
    if name == "coplanar":
        points = [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (0.0, 1.0, 0.0)]
        points += [(float(i), float(i % 11), 0.0) for i in range(1 if size == 3 else size - 3)]
        return (qa.coplanar, (qa.array(points),), {}) if backend == "nvarray" else (Geom.coplanar, (points,), {})
    return getattr(module, name), (value,), {}


def _as_numpy(value):
    if isinstance(value, tuple):
        return tuple(_as_numpy(item) for item in value)
    if hasattr(value, "tolist"):
        return value.tolist()
    return value


@pytest.mark.parametrize(("name", "size", "backend"), list(_cases()))
def test_full_operation_benchmark(benchmark, name, size, backend):
    operation, args, kwargs = _arguments(name, size, backend)
    result = benchmark(operation, *args, **kwargs)
    reference_backend = "lin_math" if name == "coplanar" else "numpy"
    reference, reference_args, reference_kwargs = _arguments(name, size, reference_backend)
    expected = reference(*reference_args, **reference_kwargs)
    if name == "empty":
        assert result.shape == expected.shape
        assert np.dtype(result.dtype) == expected.dtype
    elif name == "method.tobytes":
        assert result == expected
    elif name == "result_type":
        assert np.dtype(result) == expected
    elif name == "ix_":
        assert len(result) == len(expected)
        for actual, ref in zip(result, expected):
            np.testing.assert_array_equal(_as_numpy(actual), _as_numpy(ref))
    else:
        np.testing.assert_allclose(_as_numpy(result), _as_numpy(expected), rtol=1e-12, atol=1e-12)


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize(
    ("name", "operation"),
    [
        ("inplace.floor_divide", operator.ifloordiv),
        ("inplace.mod", operator.imod),
        ("inplace.power", operator.ipow),
        ("inplace.bitwise_and", operator.iand),
        ("inplace.bitwise_or", operator.ior),
        ("inplace.bitwise_xor", operator.ixor),
        ("inplace.left_shift", operator.ilshift),
        ("inplace.right_shift", operator.irshift),
    ],
)
def test_inplace_new_operator_benchmark(benchmark, backend, size, name, operation):
    data = np.arange(size, dtype=np.int64) % 7 + 1
    original = qa.array(data.tolist()) if backend == "nvarray" else data

    def apply(value):
        return operation(value, 2)

    result = benchmark.pedantic(
        apply,
        setup=lambda: ((original.copy(),), {}),
        rounds=30,
        warmup_rounds=2,
    )
    expected = data.copy()
    operation(expected, 2)
    np.testing.assert_array_equal(_as_numpy(result), expected)
