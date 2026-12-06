"""Supplemental NumPy comparisons for the new Should-list operations."""

import statistics
import struct
import timeit

import numpy as np
import nvarray as q


NAMES = (
    "asarray", "ascontiguousarray", "empty_like", "ones_like", "full",
    "full_like", "eye", "identity", "atleast_1d", "atleast_2d",
    "concatenate", "vstack", "column_stack", "any", "mean", "prod", "ptp",
    "nansum", "roll", "cumsum",
    "isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf",
    "square", "fabs", "conjugate", "array_equal", "array_equiv", "outer",
    "log", "log10", "log2", "log1p", "exp", "expm1", "arcsin", "arcsinh",
    "arctan", "sinh", "trunc",
    "transpose", "moveaxis", "rollaxis", "expand_dims", "squeeze", "flip",
    "fliplr", "shape", "ndim", "size", "iterable", "reshape", "copy",
    "broadcast_to", "broadcast_arrays", "broadcast_shapes",
    "tile", "repeat", "split", "array_split",
    "diff", "diag", "diagflat", "diagonal", "trace", "nonzero",
    "flatnonzero", "count_nonzero",
    "isclose", "allclose", "argmin", "argmax",
    "bincount", "searchsorted", "operator.matmul",
    "meshgrid", "indices", "vecdot",
    "float64", "int64", "intp", "bool",
    "fmax", "fmin", "fmin.different", "copysign",
    "isscalar", "iscomplexobj", "iscomplex", "real", "imag",
    "nanmin", "nanmax",
    "var", "std",
    "take",
    "rint", "inner",
    "unravel_index", "ravel_multi_index",
    "sort", "argsort", "interp", "interp.unordered", "interp.periodic",
    "frombuffer", "frombuffer.writable", "frombuffer.offset",
    "around", "round.decimals", "around.decimals",
    "method.transpose", "method.any", "method.mean", "method.prod",
    "method.tolist.rows", "method.tolist.rows.int",
    "method.tolistoftuples", "method.tolistoftuples.int", "fromiter",
    "random.rand", "random.uniform", "random.randint", "random.seed",
    "coplanar",
)


def _np_coplanar(points):
    """NumPy coplanarity check using an absolute tolerance of 1e-12."""
    if len(points) < 4:
        return True
    v0, v1, v2 = points[0], points[1], points[2]
    normal = np.cross(v1 - v0, v2 - v0)
    for v in points[3:]:
        if abs(np.dot(normal, v - v0)) > 1e-12:
            return False
    return True


def _case(name, size, module):
    if name == "coplanar":
        points = [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (0.0, 1.0, 0.0)]
        points += [(float(i), float(i % 11), 0.0) for i in range(1 if size == 3 else size - 3)]
        if size != 3:
            points[-1] = (points[-1][0], points[-1][1], 1.0)
        value = q.array(points) if module is q else np.array(points)
        operation = q.coplanar if module is q else _np_coplanar
        return lambda: operation(value)
    if name in ("float64", "int64", "intp", "bool"):
        return lambda: getattr(module, name)(size)
    if name in ("method.tolist.rows", "method.tolist.rows.int",
                "method.tolistoftuples", "method.tolistoftuples.int"):
        is_int = name.endswith(".int")
        source = np.arange(size * 3, dtype=np.int64 if is_int else np.float64).reshape(size, 3)
        value = q.array(source.tolist(), dtype=int if is_int else float) if module is q else source
        if name.startswith("method.tolist.rows"):
            return value.tolist
        if module is q:
            return value.tolistoftuples
        fmt = "=qqq" if is_int else "=ddd"
        return lambda: list(struct.iter_unpack(fmt, value))
    predicate_values = {
        "isnan": (-1.25, np.nan, 2.5),
        "isinf": (-np.inf, 0.0, np.inf),
        "isfinite": (-np.inf, 1.0, np.nan),
        "signbit": (-0.0, -2.5, 1.5),
        "isneginf": (-np.inf, -1.0, np.inf),
        "isposinf": (np.inf, -1.0, np.nan),
    }
    if name in predicate_values:
        source = np.resize(np.asarray(predicate_values[name]), size)
    elif name in ("nansum", "nanmin", "nanmax"):
        source = np.resize(np.array([-2.0, np.nan, 3.0]), size)
    elif name in ("sort", "argsort"):
        source = ((np.arange(size) * 7 + 3) % 11).astype(float)
    elif name in ("log", "log10", "log2", "log1p", "exp", "expm1",
                  "arcsin", "arcsinh", "arctan", "sinh", "trunc"):
        source = np.linspace(0.01, 0.9, size)
    else:
        source = np.arange(size, dtype=float)
    if name in ("frombuffer", "frombuffer.writable", "frombuffer.offset"):
        data = source.tobytes()
        if name == "frombuffer.writable":
            data = bytearray(data)
        if name == "frombuffer.offset":
            data = bytes(8) + data
            return lambda: module.frombuffer(data, count=size, offset=8)
        return lambda: module.frombuffer(data)
    value = q.array(source.tolist()) if module is q else source
    if name in ("round.decimals", "around.decimals"):
        return lambda: getattr(module, name.split(".")[0])(value, decimals=2)
    if name in ("interp", "interp.unordered", "interp.periodic"):
        query_source = source + 0.25
        if name == "interp.unordered":
            query_source = query_source[np.random.default_rng(42).permutation(size)]
        query = module.asarray(query_source)
        if name == "interp.periodic":
            return lambda: module.interp(query, value, value, period=size)
        return lambda: module.interp(query, value, value)
    if name == "operator.matmul":
        return lambda: value @ value
    if name in ("sort", "argsort"):
        return lambda: getattr(module, name)(value, kind="stable")
    if name == "vecdot":
        return lambda: module.vecdot(value, value)
    if name == "meshgrid":
        vector = value[:3] if size == 3 else value[:32]
        return lambda: module.meshgrid(vector, vector)
    if name == "indices":
        side = 2 if size == 3 else 32
        return lambda: module.indices((side, side))
    if name == "bincount":
        integer_value = module.asarray(np.arange(size) % 16, dtype=int)
        return lambda: module.bincount(integer_value)
    if name == "searchsorted":
        return lambda: module.searchsorted(value, value)
    if name == "take":
        indexes = module.asarray(np.arange(size) % size, dtype=int)
        return lambda: module.take(value, indexes)
    if name == "unravel_index":
        indexes = module.asarray(np.arange(size), dtype=int)
        return lambda: module.unravel_index(indexes, (size, 1))
    if name == "ravel_multi_index":
        indexes = module.asarray(np.arange(size), dtype=int)
        return lambda: module.ravel_multi_index((indexes, 0), (size, 1))
    if name.startswith("method."):
        return lambda: getattr(value, name[7:])()
    if name == "fromiter":
        return lambda: module.fromiter(iter(range(size)), dtype=int, count=size)
    if name == "full":
        return lambda: module.full(size, 2.0)
    if name == "roll":
        return lambda: module.roll(value, 1)
    if name in ("diag", "diagflat"):
        vector = value[:3] if size == 3 else value[:32]
        return lambda: getattr(module, name)(vector)
    if name in ("diagonal", "trace"):
        matrix = value.reshape(1, size) if size == 3 else value.reshape(32, 32)
        return lambda: getattr(module, name)(matrix)
    if name in ("transpose", "moveaxis", "rollaxis", "squeeze"):
        matrix = value.reshape(1, 3) if size == 3 else value.reshape(16, 64)
        if name == "squeeze":
            matrix = matrix if size == 3 else matrix.reshape(1, 16, 64)
            return lambda: module.squeeze(matrix)
        if name == "moveaxis":
            return lambda: module.moveaxis(matrix, 0, 1)
        if name == "rollaxis":
            return lambda: module.rollaxis(matrix, 1, 0)
        return lambda: module.transpose(matrix)
    if name == "expand_dims":
        return lambda: module.expand_dims(value, 0)
    if name == "reshape":
        return lambda: module.reshape(value, (1, size))
    if name == "broadcast_to":
        return lambda: module.broadcast_to(value, (2, size))
    if name == "broadcast_arrays":
        return lambda: module.broadcast_arrays(value, value)
    if name == "broadcast_shapes":
        return lambda: module.broadcast_shapes((size, 1), (1, size))
    if name in ("tile", "repeat"):
        return lambda: getattr(module, name)(value, 2)
    if name in ("split", "array_split"):
        return lambda: getattr(module, name)(value, 3 if size == 3 else 4)
    if name == "fliplr":
        matrix = value.reshape(1, size)
        return lambda: module.fliplr(matrix)
    if name == "full_like":
        return lambda: module.full_like(value, 2.0)
    if name in ("eye", "identity"):
        side = 2 if size == 3 else 32
        return lambda: getattr(module, name)(side)
    if name in ("concatenate", "vstack", "column_stack"):
        return lambda: getattr(module, name)((value, value))
    if name == "fmin.different":
        other_source = source[::-1].copy()
        other = q.array(other_source.tolist()) if module is q else other_source
        return lambda: module.fmin(value, other)
    if name in ("array_equal", "array_equiv", "isclose", "allclose"):
        other_source = source.copy()
        other_source[::4] = np.nextafter(other_source[::4], np.inf)
        other_source[1::4] += 0.25
        other = q.array(other_source.tolist()) if module is q else other_source
        return lambda: getattr(module, name)(value, other)
    if name in ("outer", "inner", "fmax", "fmin", "copysign"):
        other_source = (np.arange(size) * 7 % 13 - 2).astype(float)
        if name == "outer":
            other_source = other_source[:3]
        other = q.array(other_source.tolist()) if module is q else other_source
        return lambda: getattr(module, name)(value, other)
    if name == "random.rand":
        return lambda: module.random.rand(size)
    if name == "random.uniform":
        return lambda: module.random.uniform(-1.0, 1.0, size=size)
    if name == "random.randint":
        return lambda: module.random.randint(0, 100, size=size)
    if name == "random.seed":
        return lambda: module.random.seed(123)
    return lambda: getattr(module, name)(value)


def benchmark():
    results = []
    for name in NAMES:
        for size in ((3,) if name == "random.seed" else (3, 1024)):
            nvarray_run = _case(name, size, q)
            numpy_run = _case(name, size, np)
            if name not in ("empty_like", "random.rand", "random.uniform",
                            "random.randint", "random.seed"):
                np.testing.assert_allclose(nvarray_run(), numpy_run())
            for backend, run in (("numpy", numpy_run), ("nvarray", nvarray_run)):
                seconds = statistics.median(timeit.repeat(run, number=200, repeat=5)) / 200
                results.append({
                    "fullname": "tests/test_full_benchmark.py::test_full_operation_benchmark",
                    "params": {"name": name, "size": size, "backend": backend},
                    "stats": {"median": seconds},
                })
    return results


if __name__ == "__main__":
    for case in benchmark():
        p = case["params"]
        print(f'{p["name"]:20} {p["size"]:4} {p["backend"]:8} {case["stats"]["median"] * 1e9:10.1f} ns')
