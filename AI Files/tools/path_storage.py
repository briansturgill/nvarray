"""Probe public buffer requests, shared views, slice assignment and copy boundaries."""

import argparse
import gzip
import hashlib
from inspect import BufferFlags as Flags
import itertools
import json
import operator
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder, case_id

REQUESTS = {
    "simple": Flags.SIMPLE,
    "writable": Flags.WRITABLE,
    "nd": Flags.ND,
    "strides": Flags.STRIDES,
    "c": Flags.C_CONTIGUOUS | Flags.FORMAT,
    "f": Flags.F_CONTIGUOUS | Flags.FORMAT,
    "any": Flags.ANY_CONTIGUOUS | Flags.FORMAT,
    "full": Flags.FULL,
    "read": Flags.FULL_RO,
}
DTYPES = dict(integer=int, real=float, truth=bool)


def cases():
    yield from itertools.product(
        ("export",),
        DTYPES,
        ("c", "f", "negative", "step", "empty", "broadcast"),
        REQUESTS,
        (True, False),
    )
    yield from itertools.product(
        ("wire",),
        ("default", "count", "numeric", "truth"),
        ("ok", "odd", "unaligned", "short", "past", "none"),
    )
    yield from itertools.product(
        ("assign",),
        ("later", "earlier", "same", "reversed"),
        ("integer", "real"),
        (2, 3, 4, 5),
    )
    yield from itertools.product(
        ("assign3",),
        ("forward", "back", "bounded", "index", "partial", "ellipsis", "step"),
        (0, 1, 5),
    )
    yield from itertools.product(
        ("axes",),
        (
            "negative",
            "ellipsis",
            "slice",
            "wide",
            "extra",
            "out-of-bounds",
            "last",
            "too-many",
        ),
        ("get", "set"),
    )
    yield from itertools.product(
        ("strided",),
        ("<i8", ">i8", "<f8", "<i4", ">i2", "<f4"),
        ("reverse", "misaligned", "odd", "columns"),
        ("auto", "copy", "never"),
    )
    yield from itertools.product(
        ("blocks",), (1, 2, 3, 4, 5, 17), ("plain", "reverse", "broadcast", "nan")
    )
    yield from itertools.product(("disjoint",), ("same", "row"))
    yield from itertools.product(
        ("view_case",),
        (
            "tuple",
            "row",
            "copy",
            "same",
            "bytes-c",
            "bytes-f",
            "mat-width",
            "mat-scalar",
            "mat-reverse",
            "mat-batch",
            "extra-rank",
        ),
    )
    for label in (
        "mesh-empty",
        "ix-rank",
        "ix-scalar",
        "ix-empty",
        "ix-many",
        "mesh-many",
        "fromiter-index",
        "fromiter-count",
        "mesh-sparse",
        "mesh-dense",
    ):
        yield ("boundary", label)


class Index:
    def __init__(self, n):
        self.n = n

    def __index__(self):
        return self.n


def export(call, kind, layout, request, readonly):
    import nvarray as nv

    dtype = DTYPES[kind]
    a = np.arange(60).reshape(5, 12).astype(dtype)
    if layout == "f":
        a = a.T
    elif layout == "negative":
        a = a[::-1]
    elif layout == "step":
        a = a[:, ::3]
    elif layout == "empty":
        a = a[0:0]
    elif layout == "broadcast":
        a = np.broadcast_to(a[:1], a.shape)
    a.flags.writeable = not readonly
    v = nv.asarray(a, copy=False)
    flags = REQUESTS[request]
    valid = not (readonly and flags & Flags.WRITABLE)
    if request in ("simple", "writable", "nd", "c"):
        valid = valid and a.flags.c_contiguous
    elif request == "f":
        valid = valid and a.flags.f_contiguous
    elif request == "any":
        valid = valid and a.flags.forc
    if not valid:
        with pytest.raises(BufferError):
            call(v.__buffer__, int(flags))
        return
    with call(v.__buffer__, int(flags)) as view:
        assert view.readonly == readonly and view.itemsize == a.itemsize
        assert view.nbytes == a.nbytes
        assert view.shape == (a.shape if flags & Flags.ND else (a.size,))
        if (flags & Flags.STRIDES) == Flags.STRIDES:
            assert view.strides == v.strides
        if flags & Flags.FORMAT:
            assert view.format == {int: "q", float: "d", bool: "?"}[dtype]
        assert view.tobytes() == a.tobytes()
        if a.size and not readonly and flags & Flags.FORMAT:
            old = a[0, 0].item()
            view[0, 0] = not old if dtype is bool else old + 8
            assert a[0, 0] != old
        del v
        assert view.tobytes() == a.tobytes()


def wire(call, form, issue):
    import nvarray as nv

    buf = bytearray(range(96))
    source = memoryview(buf)
    dtype = dict(default=float, count=float, numeric=int, truth=bool)[form]
    kw = {} if form == "default" else dict(dtype=dtype, count=Index(3), offset=Index(8))
    if issue == "odd":
        source = source[:-1]
    elif issue == "unaligned":
        source = source[1:-7]
    elif issue == "short":
        source = source[:8]
    elif issue == "past":
        kw.update(offset=Index(len(buf) + 1))
    elif issue == "none":
        kw.update(count=Index(0), offset=Index(len(buf)))
    if (
        issue == "past"
        or (issue == "short" and form != "default")
        or (issue == "odd" and form == "default")
        or (issue == "unaligned" and dtype != bool)
    ):
        with pytest.raises(ValueError):
            call(nv.frombuffer, source, **kw)
        return
    result = call(nv.frombuffer, source, **kw)
    expected = np.frombuffer(
        source,
        dtype=dtype,
        offset=operator.index(kw.get("offset", 0)),
        count=operator.index(kw.get("count", -1)),
    )
    np.testing.assert_array_equal(result, expected, strict=True)
    if expected.size:
        result[0] = False if dtype == bool else 3
        assert result[0] == expected[0]
        assert np.shares_memory(np.asarray(result), expected)


def assign(call, shift, kind, step):
    import nvarray as nv

    data = np.arange(12 * 24).reshape(12, 24).astype(DTYPES[kind])
    v = nv.asarray(data, copy=True)
    a, b = slice(1, 11), slice(0, 10)
    if shift == "earlier":
        a, b = b, a
    elif shift == "same":
        b = a
    elif shift == "reversed":
        b = slice(9, None, -1)
    dest, src = (a, slice(None, None, step)), (b, slice(None, None, step))
    data[dest] = data[src].copy()
    call(operator.setitem, v, dest, v[src])
    np.testing.assert_array_equal(v, data, strict=True)


def assign3(call, layout, length):
    import nvarray as nv

    a = np.full((length, 5, 9), -3.0)
    target = nv.asarray(a, copy=True)
    keys = dict(
        forward=np.s_[:, :, :],
        back=np.s_[::-1, :, :],
        bounded=np.s_[0:, :, :],
        index=np.s_[:: Index(-1), :, :],
        partial=np.s_[::2, :, :],
        ellipsis=np.s_[..., :, :],
        step=np.s_[:, :, ::-1],
    )
    key = keys[layout]
    block = a[key]
    x = np.arange(block.size, dtype=np.int64).reshape(block.shape)
    a[key] = x
    call(operator.setitem, target, key, nv.asarray(x))
    np.testing.assert_array_equal(target, a, strict=True)


def axes(call, variant, action):
    import nvarray as nv

    a = np.arange(63).reshape(7, 9)
    target = nv.asarray(a, copy=True)
    keys = {
        "negative": np.s_[Index(-2), :],
        "ellipsis": np.s_[..., Index(-1)],
        "slice": np.s_[:: Index(2), ::-1],
        "wide": np.s_[-(10**40) : 10**40, 1::2],
        "extra": np.s_[None, ..., None, Index(1), Index(0), None],
        "out-of-bounds": np.s_[Index(-10), :],
        "last": np.s_[Index(-1), Index(0)],
        "too-many": np.s_[None, None, None, :, :],
    }
    key = keys[variant]

    def op(x):
        if action == "get":
            return x[key]
        x[key] = -8

    if variant in ("out-of-bounds", "too-many"):
        with pytest.raises((IndexError, ValueError)):
            call(op, target)
        np.testing.assert_array_equal(target, a, strict=True)
    else:
        expected = op(a)
        value = call(op, target)
        if action == "get":
            np.testing.assert_array_equal(np.asarray(value), expected, strict=True)
        np.testing.assert_array_equal(target, a, strict=True)


def strided(call, spec, layout, mode):
    import nvarray as nv

    storage = bytearray(2048)
    size = np.dtype(spec).itemsize
    strides = (130, size + 1) if layout == "odd" else None
    source = np.ndarray(
        (9, 12),
        dtype=spec,
        buffer=storage,
        offset=int(layout == "misaligned"),
        strides=strides,
    )
    source[...] = np.arange(108).reshape(9, 12) - 51
    if layout == "columns":
        source = source.T
    elif layout == "reverse":
        source = source[::-1, ::-2]
    copy = dict(auto=None, copy=True, never=False)[mode]
    shared = source.dtype in (np.dtype(int), np.dtype(float)) and layout not in (
        "odd",
        "misaligned",
    )
    if mode == "never" and not shared:
        with pytest.raises(ValueError):
            call(nv.asarray, source, copy=copy)
        return
    got = call(nv.asarray, source, copy=copy)
    expected = source.astype(int if source.dtype.kind == "i" else float)
    np.testing.assert_array_equal(got, expected, strict=True)
    assert np.shares_memory(np.asarray(got), source) == (shared and mode != "copy")
    if shared and mode != "copy":
        assert got.strides == source.strides
    before = source.copy()
    got[2, 2] = 234
    if shared and mode != "copy":
        before[2, 2] = 234
    np.testing.assert_array_equal(source, before, strict=True)


def boundary(call, label):
    import nvarray as nv

    if label == "mesh-empty":
        assert len(call(nv.meshgrid)) == 0
    elif label == "ix-rank":
        with pytest.raises(ValueError):
            call(nv.ix_, nv.ones((1, 2)))
    elif label == "ix-scalar":
        with pytest.raises(ValueError):
            call(nv.ix_, 3)
    elif label == "ix-empty":
        (v,) = call(nv.ix_, [])
        assert v.shape == (0,) and v.dtype is int
    elif label.endswith("-many"):
        with pytest.raises(ValueError):
            call(nv.ix_ if label.startswith("ix") else nv.meshgrid, *[nv.arange(3)] * 5)
    elif label == "fromiter-index":
        v = call(nv.fromiter, iter(range(9)), int, count=Index(4))
        np.testing.assert_array_equal(v, np.arange(4), strict=True)
    elif label == "fromiter-count":
        source = iter(range(9))
        v = call(nv.fromiter, source, int, count=-2)
        assert v.shape == (0,) and v.dtype is int and next(source) == 0
    else:
        a, b = nv.arange(5), nv.arange(3)
        sparse = label == "mesh-sparse"
        x, y = call(nv.meshgrid, a, b, sparse=sparse, copy=False)
        a[0] = 100
        b[2] = 200
        assert x[0, 0] == 100 and y[2, 0] == 200
        if not sparse:
            assert x.readonly and y.readonly


def blocks(call, width, layout):
    import nvarray as nv

    shape = (3, 9, width)
    original = np.arange(3 * 9 * width, dtype=float).reshape(shape)
    target = np.full((3, 9, width + 2), 81.0)
    key = np.s_[:, :, 1:-1]
    if layout == "reverse":
        original = original[:, ::-1]
    elif layout == "broadcast":
        original = original[:, :1]
    elif layout == "nan":
        original = original[0]
        original.view(np.uint64)[-1, -1] = 0x7FF0000000000037
    v = nv.asarray(target, copy=True)
    source = nv.asarray(original, copy=layout == "broadcast")
    target[key] = original
    call(operator.setitem, v, key, source)
    assert np.asarray(v).tobytes() == target.tobytes()


def disjoint(call, variant):
    import nvarray as nv

    data = np.arange(12 * 21).reshape(12, 21)
    v = nv.asarray(data, copy=True)
    key = np.s_[-(10**40) : 10**40 : 2, ::3]
    n = 1 if variant == "row" else 6
    block = np.arange(n * 7).reshape(n, 7) - 133
    src = nv.asarray(block, copy=True)
    call(operator.setitem, v, key, src)
    data[key] = block
    np.testing.assert_array_equal(v, data, strict=True)


def view_case(call, label):
    import nvarray as nv

    raw = np.arange(60).reshape(5, 12)
    a = nv.asarray(raw, copy=True)
    if label == "tuple":
        got = call(a.transpose, (1, 0))
        expected = raw.T
    elif label == "row":
        got = call(a.reshape, 1, -1)
        expected = raw.reshape(1, -1)
    elif label == "copy":
        got = call(a.reshape, (3, -1), copy=True)
        expected = raw.reshape(3, -1)
    elif label == "same":
        got = call(a.astype, "int64", copy=False)
        assert got is a
        expected = raw
    elif label.startswith("bytes"):

        class Order(str):
            pass

        if label == "bytes-f":
            a, raw = a.T, raw.T
        assert call(a.tobytes, Order("A")) == raw.tobytes(order="A")
        return
    elif label.startswith("mat"):
        if label == "mat-batch":
            with pytest.raises(NotImplementedError):
                call(a.__rmatmul__, nv.ones((3, 2, 5)))
        else:
            method = a.__matmul__ if label == "mat-scalar" else a.__rmatmul__
            with pytest.raises(ValueError):
                call(method, a if label == "mat-width" else 2)
        return
    else:
        with pytest.raises(ValueError):
            call(operator.setitem, a, np.s_[:, :], nv.ones((2, 5, 12), dtype=int))
        return
    np.testing.assert_array_equal(got, expected, strict=True)
    assert np.shares_memory(np.asarray(a), np.asarray(got)) == (label != "copy")


CHECKS = {
    fn.__name__: fn
    for fn in (
        export,
        wire,
        assign,
        assign3,
        axes,
        strided,
        boundary,
        blocks,
        disjoint,
        view_case,
    )
}


@pytest.mark.parametrize("case", list(cases()), ids=case_id)
def test_storage(request, case):
    from nvarray import _core

    def call(fn, *args, **kwargs):
        if not hasattr(_core, "_trace_start"):
            return fn(*args, **kwargs)
        _core._audit_reset()
        _core._trace_start()
        try:
            return fn(*args, **kwargs)
        finally:
            markers = _core._trace_end()
            _, work = _core._audit_counts()
            request.node.user_properties.append(
                ("dispatch", dict(case=case_id(case), markers=markers, work=work))
            )

    CHECKS[case[0]](call, *case[1:])


def main():
    from nvarray import _core

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    assert Path(_core.__file__).resolve().parent == Path.cwd() / "nvarray"
    assert hasattr(_core, "_trace_start")
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    with gzip.open(args.output, "wt") as stream:
        json.dump(
            dict(
                binary=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
                script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                records=recorder.records,
            ),
            stream,
        )
    return status


if __name__ == "__main__":
    raise SystemExit(main())
