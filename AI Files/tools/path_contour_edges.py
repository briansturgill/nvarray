"""Trace contour cutoffs and valid indirect buffers on release and diagnostic builds."""

from contextlib import contextmanager
import ctypes as ct
import gc
import gzip
from hashlib import sha256
from itertools import product
import json
import operator
from pathlib import Path
import sys

import numpy as np


class Buffer(ct.Structure):
    """CPython's Py_buffer, used only to describe storage owned by the fixture."""

    _fields_ = [
        ("buf", ct.c_void_p),
        ("obj", ct.c_void_p),
        ("length", ct.c_ssize_t),
        ("itemsize", ct.c_ssize_t),
        ("readonly", ct.c_int),
        ("ndim", ct.c_int),
        ("format", ct.c_char_p),
        ("shape", ct.POINTER(ct.c_ssize_t)),
        ("strides", ct.POINTER(ct.c_ssize_t)),
        ("suboffsets", ct.POINTER(ct.c_ssize_t)),
        ("internal", ct.c_void_p),
    ]


@contextmanager
def indirect(shape, readonly):
    """Keep the row pointers, row data and descriptor alive until the view is released."""
    count = int(np.prod(shape))
    row_size = count // shape[0]
    data = (ct.c_double * count)(*range(count))
    width = ct.sizeof(ct.c_double)
    pointers = (ct.c_void_p * shape[0])(
        *(ct.addressof(data) + i * width * row_size for i in range(shape[0]))
    )
    descriptor = ct.c_ssize_t * len(shape)
    steps = (
        [ct.sizeof(ct.c_void_p)]
        + [width * int(np.prod(shape[i + 1 :])) for i in range(1, len(shape))]
    )
    offsets = [0] + [-1] * (len(shape) - 1)
    buf = Buffer(
        ct.addressof(pointers),
        None,
        count * width,
        width,
        readonly,
        len(shape),
        b"d",
        descriptor(*shape),
        descriptor(*steps),
        descriptor(*offsets),
        None,
    )
    make_view = ct.pythonapi.PyMemoryView_FromBuffer
    make_view.argtypes = (ct.POINTER(Buffer),)
    make_view.restype = ct.py_object
    with make_view(ct.byref(buf)) as view:
        assert view.suboffsets == tuple(offsets) and view.shape == shape
        assert (
            view.readonly is readonly and view[tuple(d - 1 for d in shape)] == count - 1
        )
        yield view, data


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    records = []

    def call(case, fn, *args, **kwargs):
        row = dict(case=case)
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            return fn(*args, **kwargs)
        finally:
            if trace:
                row["markers"] = _core._trace_end()
                _, row["work"] = _core._audit_counts()
            records.append(row)

    for shape, readonly, copy in product(
        ((6,), (2, 3), (2, 1, 3), (2, 1, 1, 3)), (True, False), (False, None)
    ):
        name = f"indirect-{len(shape)}-{readonly}-{copy}"
        with indirect(shape, readonly) as (view, data):
            if copy is False:
                try:
                    call(name, nv.asarray, view, copy=False)
                except ValueError as error:
                    assert str(error) == "this buffer requires a copy"
                else:
                    raise AssertionError("indirect buffer unexpectedly shared")
            else:
                saved = call(name, nv.asarray, view)
                data[1] = -3.0
                assert not saved.readonly
                np.testing.assert_array_equal(
                    saved, np.arange(6.0).reshape(shape), strict=True
                )
                saved[(0,) * len(shape)] = 41.0
                assert data[0] == 0.0
        if copy is None:
            assert saved[(0,) * len(shape)] == 41.0

    for n, count in ((127, 3), (128, 4), (128, 5), (129, 4), (159, 4), (160, 5)):
        raw = np.zeros(n + 1, dtype=np.uint8)[1:]
        ix = [0, 1, 63, 95, n - 1] if count == 5 else [0, 1, 63, n - 1][:count]
        raw[ix] = 128
        raw[ix[-1]] = 255
        a = nv.asarray(raw.view(bool), copy=False)
        original = raw.tobytes()
        result = call(f"sparse-{n}-{count}", nv.flatnonzero, a)
        np.testing.assert_array_equal(result, np.array(ix, dtype=np.int64), strict=True)
        assert raw.tobytes() == original

    for n, step, zero in product((31, 32, 65, 129), (1, -1, 2), (True, False)):
        raw = np.full(n * abs(step), 128, dtype=np.uint8)
        if zero:
            raw[::step][-1] = 0
        a = nv.asarray(raw.view(bool), copy=False)[::step]
        assert call(f"all-{n}-{step}-{zero}", a.all) is (not zero)

    for width, rows in ((2, 7), (2, 8), (3, 5), (3, 6), (4, 3), (4, 4), (5, 4)):
        x = np.arange(rows * width, dtype=float).reshape(rows, width)
        x[0, 0] = -0.0
        a = nv.array(x).readonly_view()
        factors = tuple(float(i + 1) for i in range(width))
        for op in (operator.add, operator.mul, operator.truediv):
            result = call(f"{op.__name__}-{rows}-{width}", op, a, factors)
            assert result.tobytes() == op(x, factors).tobytes()
            assert a.tobytes() == x.tobytes() and not result.readonly
            assert not np.shares_memory(np.asarray(a), np.asarray(result))
        for kind in ("float", "mixed", "reverse", "infinite"):
            values = factors
            if kind == "mixed":
                values = (*factors[:-1], 1)
            elif kind == "infinite":
                values = (*factors[:-1], float("inf"))
            target = nv.array(x)
            expected = x.copy()
            key = (slice(None), slice(None, None, -1 if kind == "reverse" else 1))
            expected[key] = values
            call(f"assign-{kind}-{rows}-{width}", operator.setitem, target, key, values)
            assert target.tobytes() == expected.tobytes()

    # Only inspect FE_INVALID. UCRT and Unix libcs assign it different bits.
    lib = ct.CDLL("ucrtbase.dll" if sys.platform == "win32" else None)
    invalid = 16 if sys.platform == "win32" else 1
    saved_env = (ct.c_uint64 * 16)()
    for size, payload, op in product(
        (3, 4, 7, 8, 9, 17), ("normal", "quiet", "signal"), (nv.minimum, nv.maximum)
    ):
        bits = np.arange(size, dtype=float).view(np.uint64)
        bits[0] = 1 << 63
        if payload != "normal":
            bits[-1] = 0x7FF8000000000001 if payload == "quiet" else 0xFFF0000000000001
        a = nv.array(bits.view(float)).reshape(1, size)
        name = f"{op.__name__}-{size}-{payload}"
        assert lib.fegetenv(ct.byref(saved_env)) == 0
        enabled = gc.isenabled()
        gc.disable()
        try:
            assert lib.feclearexcept(invalid) == 0
            assert lib.fetestexcept(invalid) == 0
            out = call(name, op, a, a)
            flag = lib.fetestexcept(invalid)
        finally:
            assert lib.fesetenv(ct.byref(saved_env)) == 0
            if enabled:
                gc.enable()
        # The three-element control bypasses the copy and uses the general operator.
        records[-1]["invalid"] = flag
        if size >= 4:
            assert flag == (invalid if payload == "signal" else 0), (name, flag)
        assert a.tobytes() == out.tobytes() == bits.tobytes()
        assert not np.shares_memory(np.asarray(a), np.asarray(out))

    return dict(
        binary=sha256(binary.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        common=bool(_core._common_kernels),
        traced=trace,
        records=records,
    )


if __name__ == "__main__":
    evidence = collect()
    Path(sys.argv[1]).write_bytes(gzip.compress(json.dumps(evidence).encode(), mtime=0))
    print(len(evidence["records"]), "cases passed")
