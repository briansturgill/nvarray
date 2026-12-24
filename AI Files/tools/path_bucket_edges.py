"""Check stable sorting, low-byte collisions and the floating-point environment."""

import ctypes
import gc
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
import sys

import numpy as np
import nvarray as nv
from nvarray import _core


def columns(n):
    ranks = (np.arange(n) * 43 + 17) % n
    x = ranks.astype(float) + 1.0
    high = np.finfo(float).max
    low = np.finfo(float).tiny
    # In the last column the bucket estimates order adjacent floats.
    # argsort temporarily replaces their distinct low bytes with row IDs.
    adjacent = (np.uint64(0x3FF0000000000000) + (ranks % 128).astype(np.uint64)).view(
        float
    )
    return np.column_stack((
        x,
        np.full(n, 2.0),
        np.where(x == 1.0, np.inf, x),
        np.where(x % 2 == 1, high, -high),
        np.where(x % 2 == 1, low, low * 2),
        np.where(x == 2.0, -0.0, x),
        adjacent,
    ))


def measure(operation, value, descending, sticky, trace):
    windows = sys.platform == "win32"
    lib = ctypes.CDLL("ucrtbase.dll" if windows else None)
    mask = 61 if not windows and platform.machine() == "x86_64" else 31
    # Seed only inexact. The clear case catches newly raised inexact too.
    seed = (1 if windows else 32 if mask == 61 else 16) if sticky else 0
    saved = (ctypes.c_uint64 * 16)()
    clear, flags = lib.feclearexcept, lib.fetestexcept
    lib.sqrt.argtypes = [ctypes.c_double]
    lib.sqrt.restype = ctypes.c_double
    assert lib.fegetenv(ctypes.byref(saved)) == 0
    enabled = gc.isenabled()
    gc.disable()
    try:
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            assert clear(mask) == 0
            if seed:
                lib.sqrt(2.0)
            before = flags(mask)
            result = operation(value, axis=0, descending=descending)
            after = flags(mask)
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
    finally:
        assert lib.fesetenv(ctypes.byref(saved)) == 0
        if enabled:
            gc.enable()
    assert before == after == seed, (
        value.shape,
        operation,
        descending,
        seed,
        before,
        after,
    )
    record = dict(before=before, after=after, seed=seed)
    if trace:
        record.update(markers=markers, work=work)
    return result, record


def collect():
    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    rows = []
    for n, reverse, descending, fn, sticky in product(
        (127, 128, 256, 257),
        (False, True),
        (False, True),
        ("sort", "argsort"),
        (False, True),
    ):
        matrix = columns(n)
        step = -1 if reverse else 1
        x = matrix[::step, ::step]
        a = nv.array(matrix)[::step, ::step]
        assert a.strides == x.strides
        order = np.asarray(
            [sorted(range(n), key=col.__getitem__, reverse=descending) for col in x.T],
            dtype=np.int64,
        ).T
        expected = order if fn == "argsort" else np.take_along_axis(x, order, axis=0)
        result, record = measure(getattr(nv, fn), a, descending, sticky, trace)
        observed = np.asarray(result)
        np.testing.assert_array_equal(observed, expected, strict=True)
        assert observed.tobytes() == expected.tobytes()
        assert np.asarray(a).tobytes() == x.tobytes()
        assert not np.shares_memory(np.asarray(a), observed)
        record.update(
            n=n,
            reverse=reverse,
            descending=descending,
            fn=fn,
            sticky=sticky,
            values=sha256(observed.tobytes()).hexdigest(),
        )
        rows.append(record)
    return dict(
        binary=sha256(binary.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        numpy=np.__version__,
        traced=trace,
        common=bool(_core._common_kernels),
        rows=rows,
    )


if __name__ == "__main__":
    print(json.dumps(collect()))
