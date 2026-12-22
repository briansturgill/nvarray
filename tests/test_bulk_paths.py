"""Regression checks for typed norm and multidimensional assembly paths."""

import math

import numpy as np
import pytest

import nvarray as nv
from benchmarks import bulk_paths
from nvarray._core import _norm_vector_values


@pytest.mark.parametrize(
    "case", list(bulk_paths.cases()), ids=lambda c: c.name + f" {c.size}"
)
def test_bulk_path_fixture(case):
    bulk_paths.pair(nv, case)


@pytest.mark.parametrize("bound", [1, 100, 2**25, 2**26, 2**53, 2**63 - 1])
@pytest.mark.parametrize("size", [8, 65, 576, 4097])
@pytest.mark.parametrize("order", [1, 2])
def test_integral_norm_original_rounding(bound, size, order):
    values = [
        ((-1) ** i) * min(bound, (i % 11 + 1) * max(1, bound // 11))
        for i in range(size)
    ]
    if bound == 2**63 - 1:
        values[-1] = -(2**63)
    source = nv.array(values)
    for selection in (slice(None), slice(None, None, -1), slice(None, None, 2)):
        expected = _norm_vector_values(values[selection], order)
        assert nv.linalg.norm(source[selection], ord=order).hex() == expected.hex()


@pytest.mark.parametrize("width", [1, 2, 3, 4])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("extreme", [False, True])
def test_tuple_axis_norm_original_rounding(width, dtype, extreme):
    rng = np.random.default_rng(17361)
    if dtype is float:
        raw = rng.normal(size=(129, width))
        if extreme:
            raw[:3, 0] = [1e100, 1e-100, math.nan]
    elif dtype is int:
        bound = 2**60 if extreme else 2**24
        raw = rng.integers(-bound, bound, (129, width), dtype=np.int64)
        if extreme:
            raw[-1, -1] = -(2**63)
    else:
        raw = rng.integers(0, 2, (129, width)).astype(bool)
    source = nv.asarray(raw)
    expected = [_norm_vector_values(row.tolist(), None) for row in raw]
    for axis in ((1,), (-1,)):
        for keepdims in (False, True):
            for order in (None, 2):
                result = np.asarray(
                    nv.linalg.norm(source, ord=order, axis=axis, keepdims=keepdims)
                )
                for a, b in zip(result.ravel(), expected, strict=True):
                    assert math.isnan(a) and math.isnan(b) or a.hex() == b.hex()


def test_norm_noncanonical_boolean_buffer():
    raw = np.resize(np.array([0, 2, 128, 255, 1], np.uint8), (129, 3))
    source = nv.asarray(raw.view(bool), copy=False)
    for value, nvarray in ((raw, source), (raw[::-1], source[::-1])):
        for axis, order in ((None, 1), (None, "fro"), (None, float("inf")), ((1,), 2)):
            expected = np.linalg.norm(value != 0, axis=axis, ord=order)
            np.testing.assert_allclose(
                nv.linalg.norm(nvarray, axis=axis, ord=order), expected
            )
    for order in (1, 2):
        expected = np.linalg.norm(raw.ravel() != 0, ord=order)
        assert nv.linalg.norm(source.ravel(), ord=order) == pytest.approx(expected)


@pytest.mark.parametrize("rank", [3, 4])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("reverse", [False, True])
def test_concatenate_high_rank_unequal_and_empty(rank, dtype, reverse):
    shape = (7, 3, 5, 2)[:rank]
    raw = (np.arange(np.prod(shape)).reshape(shape) % 13).astype(dtype)
    source = nv.asarray(raw)
    for axis in range(rank):
        selection = [slice(None, None, -1) if reverse else slice(None)] * rank
        selection[axis] = slice(None, None, -2 if reverse else 2)
        selection = tuple(selection)
        empty = [slice(None)] * rank
        empty[axis] = slice(0, 0)
        empty = tuple(empty)
        parts = (raw[selection], raw[empty], raw)
        native = (source[selection], source[empty], source)
        if reverse:
            # Other dimensions still match, while the reversed input
            # requires both negative outer and inner strides.
            assert native[0].shape == parts[0].shape
        expected = np.concatenate(parts, axis=axis)
        actual = nv.concatenate(native, axis=axis)
        np.testing.assert_array_equal(actual, expected, strict=True)
        if axis == 1:
            np.testing.assert_array_equal(
                nv.hstack(native), np.hstack(parts), strict=True
            )


@pytest.mark.parametrize("rank", [2, 3, 4])
@pytest.mark.parametrize("reverse", [False, True])
def test_assembly_noncanonical_boolean_bytes(rank, reverse):
    shape = (7, 3, 5, 2)[:rank]
    raw = np.resize(np.array([0, 2, 128, 255, 1], np.uint8), shape)
    source = nv.asarray(raw.view(bool), copy=False)
    if reverse:
        indices = (slice(None, None, -1),) * rank
        source, raw = source[indices], raw[indices]
    joined = nv.hstack((source, source))
    assert joined.tobytes() == np.hstack((raw, raw)).tobytes()
    joined = nv.concatenate((source, source), axis=1)
    assert joined.tobytes() == np.concatenate((raw != 0, raw != 0), axis=1).tobytes()


@pytest.mark.parametrize("rank", [3, 4])
@pytest.mark.parametrize("dtype", [float, int, bool])
@pytest.mark.parametrize("reverse", [False, True])
@pytest.mark.parametrize("extreme", [False, True])
def test_batch_norm_original_rounding(rank, dtype, reverse, extreme):
    shape = (17, 2, 3, 4)[4 - rank :]
    rng = np.random.default_rng(418)
    if dtype is float:
        raw = rng.normal(size=shape)
        if extreme:
            raw.flat[0] = 1e100
            raw.flat[3] = 1e-100
            raw.flat[-1] = math.nan
    elif dtype is int:
        bound = 2**60 if extreme else 2**23
        raw = rng.integers(-bound, bound, shape, dtype=np.int64)
        if extreme:
            raw.flat[-1] = -(2**63)
    else:
        raw = rng.integers(0, 2, shape).astype(bool)
    source = nv.asarray(raw)
    if reverse:
        raw, source = raw[..., ::-1], source[..., ::-1]
    for axis in ((-1,), (-2, -1), (-1, -2)):
        if len(axis) == 1:
            vectors = raw.reshape(-1, raw.shape[-1])
            orders = (None, 2)
        else:
            moved = np.moveaxis(raw, axis, (-2, -1))
            matrices = moved.reshape(-1, *moved.shape[-2:])
            orders = ("fro", 1, -1, math.inf, -math.inf)
        for order in orders:
            if len(axis) == 1:
                expected = [_norm_vector_values(row.tolist(), order) for row in vectors]
            else:
                expected = []
                for matrix in matrices:
                    values = [[float(x) for x in row] for row in matrix.tolist()]
                    if order == "fro":
                        answer = math.sqrt(sum(x * x for row in values for x in row))
                    else:
                        lines = zip(*values) if order in (1, -1) else values
                        totals = [sum(abs(x) for x in line) for line in lines]
                        answer = (
                            math.nan
                            if any(math.isnan(t) for t in totals)
                            else (min if order in (-1, -math.inf) else max)(totals)
                        )
                    expected.append(answer)
            for keepdims in (False, True):
                actual = np.asarray(
                    nv.linalg.norm(source, axis=axis, ord=order, keepdims=keepdims)
                )
                for a, b in zip(actual.ravel(), expected, strict=True):
                    assert math.isnan(a) and math.isnan(b) or a.hex() == b.hex()


@pytest.mark.parametrize("rank", [3, 4])
@pytest.mark.parametrize("length", [16, 17, 31, 32, 65])
@pytest.mark.parametrize("step", [2, -2, 0])
def test_high_rank_boolean_join_nonunit_vector_width(rank, length, step):
    shape = (3, 2, 2, 4 * length + 32)[4 - rank :]
    raw = np.resize(np.array([0, 2, 0, 128, 1, 0, 255], np.uint8), shape)
    source = nv.asarray(raw.view(bool), copy=False)
    if step:
        start = 2 * length if step > 0 else 4 * length - 1
        stop = start + length * step
        view = source[..., start:stop:step]
        expected = raw[..., start:stop:step] != 0
        raw_view = raw[..., start:stop:step]
    else:
        start = 2 * length + 1
        target_shape = (*shape[:-1], length)
        view = nv.broadcast_to(source[..., start : start + 1], target_shape)
        raw_view = np.broadcast_to(raw[..., start : start + 1], target_shape)
        expected = raw_view != 0
    for axis in range(rank):
        actual = nv.concatenate((view, view), axis=axis)
        result = np.concatenate((expected, expected), axis=axis)
        assert actual.tobytes() == result.tobytes()
    assert (
        nv.hstack((view, view)).tobytes() == np.hstack((raw_view, raw_view)).tobytes()
    )
