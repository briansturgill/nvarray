"""Paired timings for dtype, axis, and stride combinations in bulk paths."""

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


def cases():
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
    if case.operation == "norm":
        np.testing.assert_allclose(
            actual, expected, rtol=2e-13, atol=2e-13, strict=True
        )
    else:
        np.testing.assert_array_equal(actual, expected, strict=True)
    return runs
