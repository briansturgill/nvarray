"""Representative allocation-heavy vector and CAD field benchmarks."""

import argparse
import itertools
import json
import statistics
import timeit
from functools import partial

import numpy as np


SIZES = (9801, 35937)
CASES = {
    "temporary.multiply": ("multiply", "vector/vector", False),
    "temporary.multiply_out": ("multiply", "vector/vector", True),
    "temporary.add": ("add", "matrix/matrix", False),
    "temporary.add_out": ("add", "matrix/matrix", True),
    "temporary.subtract": ("subtract", "vector/scalar", False),
    "temporary.subtract_out": ("subtract", "vector/scalar", True),
    "temporary.stack": ("stack", "two vectors, strided third column", False),
    "temporary.stack_out": ("stack", "two vectors, strided third column", True),
    "temporary.weave": ("Weave field evaluation", "repeated bent rounded boxes", False),
}


def weave_field(module, points):
    """Evaluate a representative Weave batch with the original temporary lifetimes."""
    size = module.array([3.2, 1.0, 0.25])
    offset = module.array([1.5, 0.0, 0.0625])
    start = module.array([0.75, 0.0, 0.0])
    direction = module.array([1.5, 0.0, 0.0])
    bend = module.array([0.0, 0.0, 0.1875])
    spacing = module.array([2.7, 5.4, 0.0])
    active = spacing != 0
    divisor = module.where(active, spacing, 1)
    neighbors = tuple(itertools.product((-1, 0, 1), (-1, 0, 1), (0,)))
    shift = module.array([1.35, 2.7, 0.0])
    zero = module.array([0.0, 0.0, 0.0])
    sector = 2 * np.pi / 3

    def rounded_box(p):
        q = module.abs(p - offset) - size / 2 + 0.1
        return (
            module.linalg.norm(module.maximum(q, 0), axis=1)
            + module.minimum(module.amax(q, axis=1), 0) - 0.1
        ).reshape(-1, 1)

    def bent_box(p):
        p = p - zero
        t = module.clip(module.dot(p - start, direction) / module.dot(direction, direction), 0, 1)
        u = 2 * t - 1
        t = module.where(t < 0.5, 2 * t * t, -0.5 * (u * (u - 2) - 1))
        return rounded_box(p + t.reshape(-1, 1) * bend)

    def circular(p):
        x, y, z = p[:, 0], p[:, 1], p[:, 2]
        radius = module.hypot(x, y)
        angle = module.arctan2(y, x) % sector
        first = bent_box(module.stack((
            module.cos(angle - sector) * radius,
            module.sin(angle - sector) * radius, z,
        ), axis=-1))
        second = bent_box(module.stack((
            module.cos(angle) * radius, module.sin(angle) * radius, z,
        ), axis=-1))
        return module.minimum(first, second)

    def repeated(p):
        index = module.round(module.where(active, p / divisor, 0))
        indices = [index + neighbor for neighbor in neighbors]
        values = [circular(p - spacing * i) for i in indices]
        result = values[0]
        for value in values[1:]:
            result = module.minimum(result, value)
        return result

    return module.minimum(repeated(points), repeated(points - shift))


def case(name, size, module):
    source = np.linspace(-1.85, 2.15, size)
    left = module.array(source)
    right = module.array(np.cos(0.7 * source))
    matrix = module.array(np.column_stack((source, source * 0.3 + 0.17, source * 0.09)))
    other = module.array(np.column_stack((source * 0.2, source * 0.9, source * 0.7)))
    operation, _, reuse = CASES[name]
    if operation == "Weave field evaluation":
        return lambda: weave_field(module, matrix)
    if operation == "stack":
        args = ((left, right, matrix[:, 2]),)
        kwargs = {"axis": -1}
        shape = (size, 3)
    elif operation == "add":
        args, kwargs, shape = (matrix, other), {}, (size, 3)
    elif operation == "subtract":
        args, kwargs, shape = (left, 0.125), {}, (size,)
    else:
        args, kwargs, shape = (left, right), {}, (size,)
    if reuse:
        kwargs["out"] = module.empty(shape)
        run = partial(getattr(module, operation), *args, **kwargs)
        run.output_reuse = True
        return run
    if operation == "multiply":
        return lambda: left * right
    if operation == "add":
        return lambda: matrix + other
    if operation == "subtract":
        return lambda: left - 0.125
    return partial(getattr(module, operation), *args, **kwargs)


def time_case(name, size, backend):
    try:
        import resource
    except ImportError:
        resource = None

    if backend == "numpy":
        module = np
    else:
        import nvarray as module
    run = case(name, size, module)
    iterations = 3 if name == "temporary.weave" else 100
    timer = timeit.Timer(run)
    run()
    samples = []
    faults = []
    for _ in range(6):
        if resource is not None:
            start = resource.getrusage(resource.RUSAGE_SELF).ru_minflt
        samples.append(timer.timeit(number=iterations) / iterations)
        if resource is not None:
            faults.append((resource.getrusage(resource.RUSAGE_SELF).ru_minflt - start) / iterations)
    return {"median": statistics.median(samples), "minor_faults": statistics.median(faults) if faults else None}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", choices=CASES)
    parser.add_argument("size", type=int)
    parser.add_argument("backend", choices=("numpy", "nvarray"))
    args = parser.parse_args()
    print(json.dumps(time_case(args.case, args.size, args.backend)))
