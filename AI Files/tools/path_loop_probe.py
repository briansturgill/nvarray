"""Run from the isolated generated-call build with PYTHONPATH pointing to it."""

from collections import Counter
import ctypes
import gzip
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import nvarray as nv
import pytest


def sha(source):
    return hashlib.sha256(source.read_bytes()).hexdigest()


def data():
    root = Path.cwd()
    build = json.loads((root / "loop-build.json").read_text())
    binary = Path(nv._core.__file__).resolve()
    assert binary.parent == root / "nvarray" and sha(binary) == build["binary"]
    dll = ctypes.CDLL(str(binary))
    dll.nv_probe_data.restype = ctypes.POINTER(
        ctypes.c_ulonglong * len(build["records"])
    )
    counts = dll.nv_probe_data().contents
    return build, counts


def clear(counts):
    ctypes.memset(ctypes.addressof(counts), 0, ctypes.sizeof(counts))


def snapshot(counts):
    return {i: v for i, v in enumerate(counts) if v}


class Suite:
    """Observe setup-inclusive test bodies separately from the single-call fixtures."""

    def __init__(self, counts):
        self.counts = counts
        self.results = {}
        self.calls = {}

    @pytest.hookimpl(hookwrapper=True)
    def pytest_runtest_call(self, item):
        clear(self.counts)
        yield
        self.calls[item.nodeid] = snapshot(self.counts)

    def pytest_runtest_logreport(self, report):
        if report.when == "call" or not report.passed:
            self.results[report.nodeid] = report.outcome


SIZES = (8, 576, 4097)


def fixtures(n):
    i = np.arange(n, dtype=np.int64)
    x = np.linspace(0.125, 1.875, n)
    a, b, k = nv.array(x), nv.array(x.copy()), nv.array(i)
    f = np.arange(n, dtype=float)
    yield "arange integer", lambda: nv.arange(n), i
    yield "arange float dtype", lambda: nv.arange(n, dtype=float), f
    yield "arange float stop", lambda: nv.arange(float(n)), f
    yield "linspace default", lambda: nv.linspace(0.0, 1.0, n), np.linspace(0.0, 1.0, n)
    yield (
        "linspace no endpoint",
        lambda: nv.linspace(0.0, 1.0, n, endpoint=False),
        np.linspace(0.0, 1.0, n, endpoint=False),
    )
    yield (
        "linspace explicit float",
        lambda: nv.linspace(0.0, 1.0, n, dtype=float),
        np.linspace(0.0, 1.0, n),
    )
    yield "isclose independent", lambda: nv.isclose(a, b), np.isclose(x, x)
    yield "allclose independent", lambda: nv.allclose(a, b), True
    yield "contains missing", lambda: -1.0 in a, False
    yield "integer cast", lambda: a.astype(int), x.astype(int)
    yield "integer cast reversed", lambda: a[::-1].astype(int), x[::-1].astype(int)
    yield "buffer array", lambda: nv.array(x), x
    items = list(map(float, x))
    it = iter(items)
    repeats = nv.ones(n, dtype=int)
    mat = np.stack((x, x), axis=1)
    matrix = nv.array(mat)
    points = np.zeros((n, 3), dtype=np.int64)
    points[:, 0] = i
    points[2, 1] = 1
    ordinary = nv.array(points)
    wide = nv.array(points + 2**54)
    yield "list array", lambda: nv.array(items), x
    yield "fromiter", lambda: nv.fromiter(it, float), x
    yield (
        "reversed searchsorted",
        lambda: nv.searchsorted(a, b[::-1], side="right"),
        np.searchsorted(x, x[::-1], side="right"),
    )
    yield "reversed take", lambda: nv.take(a, k[::-1]), x[::-1]
    yield "repeat", lambda: nv.repeat(a, 2), np.repeat(x, 2)
    yield "repeat typed vector", lambda: nv.repeat(a, repeats), x
    yield "ravel indices", lambda: nv.ravel_multi_index((k, k), (n, n)), i * n + i
    yield "stack", lambda: nv.stack([a, b]), np.stack([x, x])
    yield "hstack reversed", lambda: nv.hstack((a, b[::-1])), np.hstack((x, x[::-1]))
    yield "norm", lambda: nv.linalg.norm(a), np.linalg.norm(x)
    yield "norm matrix", lambda: nv.linalg.norm(matrix), np.linalg.norm(mat)
    yield (
        "norm axis",
        lambda: nv.linalg.norm(matrix, axis=1),
        np.linalg.norm(mat, axis=1),
    )
    yield (
        "norm order one",
        lambda: nv.linalg.norm(matrix, ord=1),
        np.linalg.norm(mat, ord=1),
    )
    integers = np.stack((i % 7 + 1, i % 5 + 2), axis=1)
    integer_matrix = nv.asarray(integers)
    integer_vector = nv.asarray(i % 11 + 1)
    yield (
        "norm integer matrix frobenius",
        lambda: nv.linalg.norm(integer_matrix, ord="fro"),
        np.linalg.norm(integers, ord="fro"),
    )
    yield (
        "norm integer matrix columns",
        lambda: nv.linalg.norm(integer_matrix, ord=1),
        np.linalg.norm(integers, ord=1),
    )
    yield (
        "norm integer vector order two",
        lambda: nv.linalg.norm(integer_vector, ord=2),
        np.linalg.norm(i % 11 + 1, ord=2),
    )
    yield (
        "norm default tuple axis",
        lambda: nv.linalg.norm(matrix, axis=(1,)),
        np.linalg.norm(mat, axis=(1,)),
    )
    cube = np.arange(n * 6, dtype=float).reshape(n, 2, 3)
    cube_view = cube[:, ::-1, ::-1]
    source3d = nv.asarray(cube_view)
    yield (
        "hstack three dimensional strides",
        lambda: nv.hstack((source3d, source3d)),
        np.hstack((cube_view, cube_view)),
    )
    batch = (np.arange(n * 18, dtype=np.int64).reshape(n, 2, 3, 3) % 11) + 1
    batch_float = batch.astype(float) / 7
    batch_bool = batch % 3 == 0
    batch_native = nv.asarray(batch)
    float_native = nv.asarray(batch_float)
    bool_native = nv.asarray(batch_bool)
    yield (
        "norm batched float frobenius",
        lambda: nv.linalg.norm(float_native, axis=(-2, -1), ord="fro"),
        np.linalg.norm(batch_float, axis=(-2, -1), ord="fro"),
    )
    yield (
        "norm batched integral frobenius",
        lambda: nv.linalg.norm(batch_native[..., ::-1], axis=(-2, -1), ord="fro"),
        np.linalg.norm(batch[..., ::-1], axis=(-2, -1), ord="fro"),
    )
    yield (
        "norm batched Boolean columns",
        lambda: nv.linalg.norm(bool_native, axis=(-2, -1), ord=1),
        np.linalg.norm(batch_bool, axis=(-2, -1), ord=1),
    )
    yield (
        "norm batched tuple axis",
        lambda: nv.linalg.norm(float_native[..., ::-1], axis=(-1,)),
        np.linalg.norm(batch_float[..., ::-1], axis=(-1,)),
    )
    reversed_batch = batch_native[::-1, ::-1, ::-1, ::-1]
    reversed_values = batch[::-1, ::-1, ::-1, ::-1]
    yield (
        "concatenate four dimensional strides",
        lambda: nv.concatenate((reversed_batch, reversed_batch), axis=3),
        np.concatenate((reversed_values, reversed_values), axis=3),
    )
    raw_bool = np.resize(np.array([0, 2, 128, 255, 1], np.uint8), (n, 2, 3, 68))
    nonunit_bool = nv.asarray(raw_bool.view(bool), copy=False)[..., 16:50:2]
    nonunit_values = raw_bool[..., 16:50:2] != 0
    yield (
        "concatenate nonunit Boolean spans",
        lambda: nv.concatenate((nonunit_bool, nonunit_bool), axis=2),
        np.concatenate((nonunit_values, nonunit_values), axis=2),
    )
    stack_dense = np.arange(n * 6, dtype=np.int64).reshape(n, 2, 3)
    dense_stack = nv.asarray(stack_dense, copy=True)
    yield (
        "stack rank-three final axis",
        lambda: nv.stack((dense_stack, dense_stack), axis=-1),
        np.stack((stack_dense, stack_dense), axis=-1),
    )
    stack_column = np.asfortranarray(stack_dense)
    column_stack = nv.asarray(stack_column, copy=False)
    yield (
        "stack rank-three column axis",
        lambda: nv.stack((column_stack, column_stack), axis=1),
        np.stack((stack_column, stack_column), axis=1),
    )
    stack_bool = raw_bool[:, 0, :, 16:50:2]
    bool_stack = nv.asarray(stack_bool.view(bool), copy=False)
    yield (
        "stack rank-three Boolean steps",
        lambda: nv.stack((bool_stack, bool_stack), axis=1),
        np.stack((stack_bool != 0, stack_bool != 0), axis=1),
    )
    destination = nv.empty((n, 2, 2, 3), dtype=int)
    yield (
        "stack rank-three packed output",
        lambda: nv.stack((dense_stack, dense_stack), axis=1, out=destination),
        np.stack((stack_dense, stack_dense), axis=1),
    )
    selection = np.asfortranarray(
        (np.arange(n * 9).reshape(n, 9) % 17 - 8).astype(float)
    )
    mask = np.arange(9) % 2 == 0
    native_selection = nv.asarray(selection, copy=False)
    native_mask = nv.asarray(mask, copy=False)
    yield (
        "where repeated column mask",
        lambda: nv.where(native_mask, native_selection, 0),
        np.where(mask, selection, 0),
    )
    selection_bool = np.ascontiguousarray(selection != 0)
    native_bool = nv.asarray(selection_bool, copy=False)
    yield (
        "where repeated Boolean mask",
        lambda: nv.where(native_mask, False, native_bool),
        np.where(mask, False, selection_bool),
    )
    indexed = np.repeat(selection, 2, axis=1)
    indexed = np.ascontiguousarray(indexed)
    native_indexed = nv.asarray(indexed, copy=False)
    yield (
        "argmax stepped columns",
        lambda: nv.argmax(native_indexed[:, ::2], axis=0),
        np.argmax(indexed[:, ::2], axis=0),
    )
    yield (
        "argmin reversed columns",
        lambda: nv.argmin(native_indexed[::-1, ::-2], axis=0),
        np.argmin(indexed[::-1, ::-2], axis=0),
    )
    yield "coplanar bounded", lambda: nv.coplanar(ordinary), True
    yield "coplanar wide integers", lambda: nv.coplanar(wide), True


def run(counts):
    records = []
    for n in SIZES:
        for name, call, reference in fixtures(n):
            clear(counts)
            observed = call()
            hits = snapshot(counts)
            a, b = np.asarray(observed), np.asarray(reference)
            assert a.shape == b.shape and a.dtype == b.dtype, (
                name,
                n,
                a.shape,
                b.shape,
                a.dtype,
                b.dtype,
            )
            np.testing.assert_allclose(a, b, rtol=2e-14, atol=1e-15, err_msg=name)
            records.append(dict(name=name, n=n, hits=hits))
    return records


if __name__ == "__main__":
    build, counts = data()
    output = dict(script=sha(Path(__file__)), binary=build["binary"])
    if "--suite" in sys.argv:
        audit = Suite(counts)
        rc = pytest.main(
            ["tests", "-q", "--disable-warnings", "--tb=short"], plugins=[audit]
        )
        output.update(results=audit.results, hits=audit.calls)
        print("generated helper suite", Counter(audit.results.values()))
        label = "suite"
    else:
        output["records"] = run(counts)
        rc = 0
        label = "fixtures"
    Path("loop-" + label + ".json.gz").write_bytes(
        gzip.compress(json.dumps(output).encode(), mtime=0)
    )
    sys.exit(rc)
