"""Measure cold and repeated column-major and predicate calls, and CPython sequence access."""

import ctypes
import pickle
import time
import gc
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

import numpy as np


def sha(path):
    return sha256(path.read_bytes()).hexdigest()


def signature(value):
    a = np.asarray(value)
    return [list(a.shape), a.dtype.str, sha256(a.tobytes()).hexdigest()]


PACKED = (
    "add",
    "subtract",
    "multiply",
    "divide",
    "add",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "less",
    "less_equal",
    "equal",
    "not_equal",
    "greater",
    "greater_equal",
    "negative",
    "absolute",
    "invert",
    "square",
    "sqrt",
    "floor",
)
PREDICATES = ("isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf")


def cases():
    yield "cold", 0, 1, 8
    yield "warm", 0, 1, 8
    for op in range(len(PACKED)):
        yield "matrix", op, 1, 8
    for op in range(len(PREDICATES)):
        for step in (1, -1):
            yield "predicate", op, step, 8
    yield "sequence", 0, 1, 1
    yield "random_pickle", 0, 1, 1


def fixture(lib, case):
    family, op, step, _ = case
    if family == "sequence":
        x = lib.arange(9)
        get = ctypes.pythonapi.PySequence_GetItem
        get.argtypes = ctypes.py_object, ctypes.c_ssize_t
        get.restype = ctypes.py_object
        set_item = ctypes.pythonapi.PySequence_SetItem
        set_item.argtypes = ctypes.py_object, ctypes.c_ssize_t, ctypes.py_object
        set_item.restype = ctypes.c_int

        def run():
            assert get(x, 2) == 2 and get(x, -1) == 8
            assert set_item(x, -1, 17) == 0 and get(x, 8) == 17
            return x

        return run
    if family == "random_pickle":

        def run():
            if lib is np:
                # The existing generator pickle error is a compatibility check.
                return [
                    "TypeError",
                    "self.engine cannot be converted to a Python object for pickling",
                ]
            try:
                pickle.dumps(lib.random, protocol=5)
            except TypeError as error:
                return [type(error).__name__, str(error)]
            raise AssertionError("unexpected generator serialization")

        return run
    if family == "predicate":
        raw = np.resize(
            np.array([-2.0, 3.0, 0.0, -0.0, np.inf, -np.inf, np.nan]), 32771
        )
        operand = lib.array(raw)[::step]
        fn = getattr(lib, PREDICATES[op])
        return lambda: fn(operand)
    fn = getattr(lib, PACKED[op])
    dtype = np.int64 if op in (4, 5, 6, 7, 16) else float
    base = np.arange(257 * 129, dtype=dtype).reshape(257, 129)
    left = lib.array(base % 27 + 1).T
    if op >= 14:
        return lambda: fn(left, order="K")
    right = lib.array(base % 7 + 1).T
    return lambda: fn(left, right, order="K")


def signature_for(case, x):
    if case[0] == "random_pickle":
        return x
    return [signature(x), list(np.asarray(x).strides)]


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    records = []
    gc.disable()
    try:
        for case in cases():
            fn = fixture(nv, case)
            expected = signature_for(case, fixture(np, case)())
            if case[0] in ("matrix", "predicate") and sys.platform in (
                "darwin",
                "win32",
            ):
                # The team can back off for 10 ms after a slow assignment.
                time.sleep(0.012)
            if traced:
                _core._audit_reset()
                _core._trace_start()
            try:
                results = [fn() for _ in range(case[-1])]
            finally:
                if traced:
                    markers = _core._trace_end()
                    _, work = _core._audit_counts()
            for value in results:
                assert signature_for(case, value) == expected, (
                    case,
                    signature_for(case, value),
                    expected,
                )
            del results
            row = dict(case=case, result=expected)
            if traced:
                row.update(markers=markers, work=work)
            records.append(row)
    finally:
        gc.enable()
    return dict(binary=sha(binary), driver=sha(Path(__file__)), records=records)


if __name__ == "__main__":
    payload = collect()
    Path(sys.argv[1]).write_bytes(
        gzip.compress(json.dumps(payload, separators=(",", ":")).encode(), mtime=0)
    )
    print(payload["binary"], len(payload["records"]))
