"""Verify explicit-endian buffers, strided conversion and column interleaving."""

import ctypes
import gzip
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import sys
import numpy as np

TYPES = {
    "d": ctypes.c_double,
    "q": ctypes.c_int64,
    "Q": ctypes.c_uint64,
    "h": ctypes.c_int16,
    "f": ctypes.c_float,
}
KINDS = {"bool": bool, "int": int, "float": float}


def samples():
    for name, kind, n, step, copy in product(
        TYPES, KINDS, (1, 17, 65), (1, -1, 2, -3), (True, None)
    ):
        source = np.arange(n, dtype=int) % 13
        if name != "Q":
            source -= 6
        if name in ("d", "f"):
            source = source.astype(float) * 0.5
        owner = (TYPES[name] * n)(*source)
        view = memoryview(owner)[::step]
        expected = source[::step].astype(KINDS[kind])
        yield ("asarray", name, kind, n, step, copy), view, expected
    for kind, n, cols, axis in product(
        KINDS,
        (33, 257),
        (2, 3, 4, 5, 6, 8, 9, 10, 12, 15, 16, 18, 24, 30, 32),
        (0, 1, 2),
    ):
        m = np.arange(cols * n).reshape(cols, n)
        inputs = tuple(((m + i) % 7).astype(KINDS[kind]) for i in (0, 1))
        expected = np.stack([v.T for v in inputs], axis=axis)
        yield ("stack", kind, n, cols, axis), inputs, expected


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    records = []
    for case, source, expected in samples():
        record = dict(case=case)
        if case[0] == "asarray":
            record["format"] = source.format
            original = source.tobytes()
            kwargs = dict(dtype=KINDS[case[2]], copy=case[-1])
            value = source
            fn = nv.asarray
        else:
            value = tuple(nv.array(v).T for v in source)
            original = [v.tobytes() for v in value]
            kwargs = dict(axis=case[-1])
            fn = nv.stack
        if trace:
            _core._audit_reset()
            _core._trace_start()
        result = fn(value, **kwargs)
        if trace:
            record["markers"] = _core._trace_end()
            _, record["work"] = _core._audit_counts()
        np.testing.assert_array_equal(
            np.asarray(result), expected, strict=True, err_msg=str(case)
        )
        assert result.tobytes() == expected.tobytes(), case
        if case[0] == "asarray":
            assert source.tobytes() == original, case
        else:
            assert [v.tobytes() for v in value] == original, case
        record["result"] = sha256(expected.tobytes()).hexdigest()
        records.append(record)
    return dict(
        binary=sha256(binary.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        records=records,
    )


if __name__ == "__main__":
    data = collect()
    Path(sys.argv[1]).write_bytes(
        gzip.compress(json.dumps(data, separators=(",", ":")).encode(), mtime=0)
    )
    print(data["binary"], len(data["records"]), "buffer and stack controls")
