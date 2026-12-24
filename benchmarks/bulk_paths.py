"""Paired timings for dtype, axis, and stride combinations in bulk paths."""

import operator
from functools import partial
from itertools import product
from typing import NamedTuple

import numpy as np


class Case(NamedTuple):
    operation: str
    size: int
    rank: int
    dtype: type
    layout: str
    axis: object
    order: object = None
    reuse: bool = False

    @property
    def shape(self):
        if self.operation == "norm":
            if self.rank == 1:
                return (self.size,)
            if self.rank == 2:
                return (self.size, 3)
            if self.rank == 3:
                return (self.size, 3, 3)
            return (self.size, 2, 3, 3)
        if self.operation == "stack":
            return (self.size,) + (3, 5)[: self.rank - 1]
        return (self.size, 2) + (3,) * (self.rank - 2)

    @property
    def name(self):
        dtype = {float: "float64", int: "int64", bool: "bool"}[self.dtype]
        options = f", ord={self.order}" if self.operation == "norm" else ""
        prefix = "Output reuse: " if self.reuse else ""
        return (
            f"{prefix}{self.operation}: rank {self.rank}, {dtype}, "
            f"{self.layout}, axis={self.axis}{options}"
        )

    @property
    def inputs(self):
        dimensions = " × ".join(f"{x:,}" for x in self.shape)
        return f"{dimensions} elements" if self.rank == 1 else dimensions


class BufferCase(NamedTuple):
    operation: str
    shape: tuple
    destination: str
    column: bool = False
    dtype: type = float

    @property
    def size(self):
        return int(np.prod(self.shape))

    @property
    def reuse(self):
        return self.destination in ("separate", "left", "right")

    @property
    def name(self):
        prefix = "Output reuse: " if self.reuse else ""
        rhs = "column divisor" if self.column else "same shape"
        return (
            f"{prefix}{self.operation.replace('_', ' ')}: rank {len(self.shape)}, "
            f"{rhs}, {self.destination}"
        )

    @property
    def inputs(self):
        dimensions = " × ".join(f"{x:,}" for x in self.shape)
        dtype = {float: "float64", int: "int64", bool: "bool"}[self.dtype]
        return f"{dimensions}, {dtype}"


class SelectionCase(NamedTuple):
    operation: str
    size: int
    width: int
    rank: int
    dtype: type
    layout: str
    scalar_dtype: type | None = None
    reverse: bool = False
    irregular: bool = False
    reuse: bool = False

    @property
    def shape(self):
        return (self.size, self.width) if self.rank == 2 else (self.size, 3, self.width)

    @property
    def name(self):
        if self.operation == "where":
            alternative = "scalar first" if self.reverse else "array first"
            return (
                f"where: repeated mask, rank {self.rank}, width {self.width}, {self.dtype.__name__}, "
                f"{self.scalar_dtype.__name__} scalar, {self.layout}, {alternative}"
            )
        data = "irregular" if self.irregular else "periodic"
        return f"{self.operation}: axis=0, width {self.width}, float64, {self.layout}, {data}"

    @property
    def inputs(self):
        return " × ".join(f"{extent:,}" for extent in self.shape)


class PairedViewCase(NamedTuple):
    operation: str
    rows: int
    width: int
    layout: str
    destination: str

    @property
    def size(self):
        return self.rows

    @property
    def reuse(self):
        return self.destination != "allocate"

    @property
    def name(self):
        prefix = "Output reuse: " if self.reuse else ""
        return (
            f"{prefix}{self.operation}: paired column views, "
            f"{self.layout}, {self.destination}"
        )

    @property
    def inputs(self):
        return f"{self.rows:,} rows, parent width {self.width}, float64"


class ContourCase(NamedTuple):
    operation: str
    size: int
    width: int = 2

    @property
    def name(self):
        return f"Contour: {self.operation}"

    @property
    def inputs(self):
        if self.operation in (
            "flatnonzero sparse",
            "isfinite all",
            "minimum identical",
        ):
            return f"{self.size:,} elements"
        return f"{self.size:,} × {self.width}, float64"

    @property
    def reuse(self):
        return False


def contour_cases():
    for rows, width in ((36, 2), (40, 2), (47, 2), (48, 2), (31, 3), (32, 3)):
        for op in (
            "add tuple in-place",
            "add row in-place",
            "multiply integer tuple",
            "multiply float tuple",
            "multiply row",
        ):
            yield ContourCase(op, rows, width)
    for op in ("assign row", "fill rows"):
        yield ContourCase(op, 40)
    for n in (40, 1000, 10000):
        for op in ("same column", "column slice add", "bound column add"):
            yield ContourCase(op, n)
    for n in (12, 36, 100, 1000):
        yield ContourCase("readonly_view", n)
        yield ContourCase("read-only buffer", n)
    for n in (2048, 4096, 10000, 16384):
        for op in ("flatnonzero sparse", "isfinite all", "minimum identical"):
            yield ContourCase(op, n)


def contour_run(module, case):
    """Set up once, retaining the full parent for assignment checks."""
    op, n, width = case
    if op == "flatnonzero sparse":
        mask = module.arange(n) % 499 == 0
        return partial(module.flatnonzero, mask)
    if op in ("isfinite all", "minimum identical"):
        a = module.arange(n, dtype=float).reshape(-1, 2)
        if op == "minimum identical":
            return partial(module.minimum, a, a)
        return lambda: bool(module.isfinite(a).all())

    a = module.arange(n * width, dtype=float).reshape(n, width)
    if op == "readonly_view":
        if module is np:

            def readonly_view():
                view = a.view()
                view.setflags(write=False)
                return view

            return readonly_view
        return a.readonly_view
    if op == "read-only buffer":
        return lambda: module.asarray(memoryview(a).toreadonly(), copy=False)
    if op.startswith("multiply"):
        source = module.broadcast_to(a, a.shape)
        factors = (3, 12, 2)[:width]
        if op != "multiply integer tuple":
            factors = tuple(map(float, factors))
        if op == "multiply row":
            factors = module.array(factors)
        return partial(operator.mul, source, factors)

    delta = (-3.0, -4.0, -5.0)[:width]
    if op == "add tuple in-place":
        return partial(operator.iadd, a, delta)
    if op == "add row in-place":
        return partial(operator.iadd, a, module.array(delta))
    if op in ("assign row", "fill rows"):
        key = 0 if op == "assign row" else slice(None)

        def assign():
            a[key] = delta
            return a

        return assign

    lo, hi = n // 4, 3 * n // 4
    column = a[lo:hi, 0]
    if op == "bound column add":
        return partial(operator.iadd, column, 6.0)
    if op == "same column":

        def assign_column():
            a[lo:hi, 0] = column
            return a

        return assign_column
    if op == "column slice add":

        def update():
            a[lo:hi, 0] += 6.0
            return a

        return update
    raise ValueError(op)


def cases():
    yield from contour_cases()
    yield from buffer_cases()
    yield from paired_view_cases()
    for size in (576, 35937):
        for dtype in (int, bool):
            for layout in ("contiguous", "reversed"):
                for order in (1, 2):
                    yield Case("norm", size, 1, dtype, layout, None, order)
                for order in ("fro", 1, -1, float("inf"), -float("inf")):
                    yield Case("norm", size, 2, dtype, layout, None, order)
        for dtype in (float, int, bool):
            for rank in (3, 4):
                for layout in ("contiguous", "inner reversed"):
                    for axis, order in (
                        ((-1,), None),
                        ((-1,), 2),
                        ((-2, -1), "fro"),
                        ((-2, -1), 1),
                    ):
                        yield Case("norm", size, rank, dtype, layout, axis, order)
            for layout in ("contiguous", "reversed", "stepped"):
                yield Case("norm", size, 2, dtype, layout, (1,))
                for rank in (2, 3, 4):
                    yield Case("hstack", size, rank, dtype, layout, 1)
                    yield Case("concatenate", size, rank, dtype, layout, 1)
            for rank in (3, 4):
                for axis in range(rank):
                    if axis != 1:
                        yield Case("concatenate", size, rank, dtype, "reversed", axis)

    for size in (576, 4097):
        for rank in (1, 2, 3):
            for dtype in (float, int, bool):
                for layout in ("contiguous", "reversed", "column", "inner step"):
                    for axis in range(rank + 1):
                        for reuse in (False, True):
                            yield Case(
                                "stack", size, rank, dtype, layout, axis, reuse=reuse
                            )

    for rows, rank, width, layout, dtypes, reverse in product(
        (512, 4097),
        (2, 3),
        (3, 9),
        ("packed", "columns", "stepped", "reversed"),
        ((float, float), (float, int), (int, int), (int, bool), (bool, bool)),
        (False, True),
    ):
        yield SelectionCase(
            "where",
            rows,
            width,
            rank,
            dtypes[0],
            layout,
            scalar_dtype=dtypes[1],
            reverse=reverse,
        )
    for name, rows, width, layout, irregular in product(
        ("argmax", "argmin"),
        (512, 4097),
        (2, 3, 4, 8, 9, 17, 32, 64, 128),
        ("packed", "columns", "stepped", "reversed"),
        (False, True),
    ):
        yield SelectionCase(name, rows, width, 2, float, layout, irregular=irregular)


def buffer_cases():
    # Keep the element count fixed across ranks to reveal short inner loops.
    for shape in ((2048, 3), (300_000,), (100_000, 3), (1000, 100, 3)):
        if len(shape) == 2:
            # Controls for the other operators sharing the in-place loop.
            for name in ("add", "subtract", "multiply"):
                yield BufferCase(name, shape, "in-place")
        for destination in ("allocate", "separate", "left", "right", "in-place"):
            yield BufferCase("divide", shape, destination)
            if len(shape) > 1 and destination != "right":
                yield BufferCase("divide", shape, destination, column=True)
        for name in ("logical_and", "logical_or", "logical_xor"):
            for destination in ("allocate", "separate", "left", "right"):
                yield BufferCase(name, shape, destination, dtype=bool)
        for name, dtype, destination in product(
            ("bitwise_and", "bitwise_or", "bitwise_xor"),
            (bool, int),
            ("allocate", "in-place"),
        ):
            yield BufferCase(name, shape, destination, dtype=dtype)
    # Odd row counts exercise the last row after groups of short rows.
    for width in (2, 3, 4, 5, 6, 7, 8, 9):
        for destination in ("allocate", "in-place", "left"):
            yield BufferCase("divide", (35_937, width), destination, column=True)


def paired_view_cases():
    for rows, width, operation, layout, destination in product(
        (512, 35937),
        (2, 3, 4, 5, 8, 9),
        ("minimum", "maximum", "fmin", "fmax"),
        ("shared", "independent"),
        ("allocate", "separate"),
    ):
        yield PairedViewCase(operation, rows, width, layout, destination)
    for rows, width, operation, layout, destination in product(
        (512, 35937),
        (2, 3),
        ("minimum", "maximum", "fmin", "fmax"),
        ("mixed", "reversed"),
        ("allocate", "separate", "stepped", "left"),
    ):
        yield PairedViewCase(operation, rows, width, layout, destination)


def paired_view_run(module, case):
    rng = np.random.default_rng(257)
    shape = (case.rows, case.width)
    parent = module.asarray(rng.normal(size=shape))
    left, right = parent[:, 0], parent[:, 1]
    if case.layout == "independent":
        right = module.asarray(rng.normal(size=shape))[:, 0]
    elif case.layout == "mixed":
        right = right.copy()
    elif case.layout == "reversed":
        left, right = left[::-1], right[::-1]
    expected_step = 8 * case.width * (-1 if case.layout == "reversed" else 1)
    assert left.strides == (expected_step,)
    assert right.strides == (8 if case.layout == "mixed" else expected_step,)
    assert left.shape == right.shape == (case.rows,)
    operation = getattr(module, case.operation)
    if case.destination == "allocate":
        return partial(operation, left, right)
    if case.destination == "left":
        out = left
    elif case.destination == "stepped":
        out = module.empty(case.rows * 2)[::2]
        assert out.strides == (16,)
    else:
        out = module.empty(case.rows)
        assert out.strides == (8,)
    return partial(operation, left, right, out=out)


def buffer_run(module, case):
    index = np.arange(case.size).reshape(case.shape)
    if case.dtype is float:
        # Sign changes keep repeated in-place calls finite. With out=right
        # the denominator alternates between the two original magnitudes.
        a = module.array((index % 11 + 1).astype(float))
        rhs = index[..., :1] if case.column else index
        b = module.array(np.where(rhs % 5 < 2, -1.0, 1.0))
        if case.destination == "in-place":
            inplace = {
                "add": operator.iadd,
                "subtract": operator.isub,
                "multiply": operator.imul,
                "divide": operator.itruediv,
            }
            return partial(inplace[case.operation], a, b)
        if case.destination == "allocate":
            return partial(operator.truediv, a, b)
    elif case.dtype is int:
        a = module.array(index - 27)
        b = module.array((index % 13) - 5)
    else:
        a = module.array(index % 3 != 0)
        b = module.array(index % 5 < 3)
    if case.operation.startswith("bitwise_"):
        operations = {
            "bitwise_and": (operator.and_, operator.iand),
            "bitwise_or": (operator.or_, operator.ior),
            "bitwise_xor": (operator.xor, operator.ixor),
        }
        allocate, inplace = operations[case.operation]
        return partial(inplace if case.destination == "in-place" else allocate, a, b)
    operation = getattr(module, case.operation)
    if case.destination == "allocate":
        return partial(operation, a, b)
    if case.destination == "separate":
        out = module.empty(
            case.shape, dtype=float if case.operation == "divide" else bool
        )
    else:
        out = a if case.destination == "left" else b
    return partial(operation, a, b, out=out)


def selection_source(module, case):
    shape = case.shape
    if case.operation == "where" and case.layout == "stepped":
        shape = shape[:-1] + (shape[-1] * 2,)
    if case.irregular:
        values = np.random.default_rng(519).uniform(-5, 11, shape)
    elif case.dtype is bool:
        values = np.arange(np.prod(shape)).reshape(shape) % 3 != 0
    else:
        values = (np.arange(np.prod(shape)).reshape(shape) % 13 - 6).astype(case.dtype)
    if case.layout == "columns":
        values = np.asfortranarray(values)
    elif case.layout == "stepped" and case.operation != "where":
        values = np.repeat(values, 2, axis=1)
    result = module.asarray(values)
    if case.layout == "stepped":
        return result[..., ::2]
    if case.layout == "reversed":
        return result[(slice(None, None, -1),) * case.rank]
    return result


def stack_sources(module, case):
    shape = case.shape
    backing_shape = (
        shape[:-1] + (shape[-1] * 2,) if case.layout == "inner step" else shape
    )
    values = np.arange(np.prod(backing_shape), dtype=np.int64).reshape(backing_shape)
    values = ((values % 23) - 11).astype(case.dtype)
    if case.dtype is float:
        values /= 7
    second = values[::-1].copy()
    if case.layout == "column":
        values, second = np.asfortranarray(values), np.asfortranarray(second)
    items = [module.asarray(values), module.asarray(second)]
    if case.layout == "reversed":
        items = [a[(slice(None, None, -1),) * case.rank] for a in items]
    if case.layout == "inner step":
        items = [a[..., ::2] for a in items]
    return items


def source(module, case):
    shape = case.shape
    if case.layout == "stepped":
        shape = (shape[0] * 2, *shape[1:])
    values = np.arange(np.prod(shape), dtype=np.int64).reshape(shape) % 11 + 1
    if case.dtype is bool:
        values = values % 3 == 0
    elif case.dtype is float:
        values = values.astype(float) / 7
    result = module.asarray(values)
    if case.layout == "reversed":
        return result[(slice(None, None, -1),) * case.rank]
    if case.layout == "inner reversed":
        return result[..., ::-1]
    if case.layout == "stepped":
        return result[::2]
    return result


def pair(module, case):
    runs = []
    for backend in (np, module):
        if isinstance(case, ContourCase):
            runs.append(contour_run(backend, case))
            continue
        if isinstance(case, BufferCase):
            runs.append(buffer_run(backend, case))
            continue
        if isinstance(case, PairedViewCase):
            runs.append(paired_view_run(backend, case))
            continue
        if isinstance(case, SelectionCase):
            a = selection_source(backend, case)
            if case.operation == "where":
                mask = backend.asarray(np.arange(case.width) % 2 == 0)
                scalar = case.scalar_dtype(0)
                args = (mask, scalar, a) if case.reverse else (mask, a, scalar)
                runs.append(partial(backend.where, *args))
            else:
                runs.append(partial(getattr(backend, case.operation), a, axis=0))
            continue
        if case.operation == "stack":
            items = stack_sources(backend, case)
            shape = case.shape[: case.axis] + (2,) + case.shape[case.axis :]
            destination = backend.empty(shape, dtype=case.dtype) if case.reuse else None
            runs.append(partial(backend.stack, items, axis=case.axis, out=destination))
            continue
        a = source(backend, case)
        if case.operation == "norm":
            run = partial(backend.linalg.norm, a, axis=case.axis, ord=case.order)
        else:
            # Distinct storage prevents a repeated-array specialization from
            # standing in for the general path.
            b = source(backend, case)
            if case.operation == "hstack":
                run = partial(backend.hstack, (a, b))
            else:
                run = partial(backend.concatenate, (a, b), axis=case.axis)
        runs.append(run)
    expected, actual = (run() for run in runs)
    if case.reuse:
        assert expected is runs[0].keywords["out"] and actual is runs[1].keywords["out"]
    elif isinstance(case, BufferCase) and case.destination == "in-place":
        assert expected is runs[0].args[0] and actual is runs[1].args[0]
    if case.operation == "norm":
        np.testing.assert_allclose(
            actual, expected, rtol=2e-13, atol=2e-13, strict=True
        )
    else:
        np.testing.assert_array_equal(actual, expected, strict=True)
    return runs
