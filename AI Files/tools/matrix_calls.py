"""Assert dense, reversed and mixed three-column dispatch on real output buffers."""

from hashlib import sha256
import gzip
from itertools import product
import json
from pathlib import Path
import sys

import numpy as np

OPS = (
    "add",
    "subtract",
    "multiply",
    "divide",
    "less",
    "less_equal",
    "equal",
    "not_equal",
    "greater",
    "greater_equal",
    "logical_and",
    "logical_or",
    "logical_xor",
)


def cases():
    for op, first, rows, step, dst in product(
        OPS[:10], ("int", "float"), (31, 32, 65), (-1, 1), ("C", "reverse", "gap", "F")
    ):
        yield op, first, rows, 3, step, dst
    for op, layout, cols, dst in product(
        OPS,
        ("outer", "column", "flipped", "flat"),
        (2, 3, 4, 5, 8, 15, 16, 17, 20, 33, 65),
        ("C", "gap"),
    ):
        yield op, layout, 65, cols, 1, dst


def arrays(case):
    op, layout, rows, cols, step, dst = case
    left = (np.arange(rows * cols) % 9 - 4).reshape(rows, cols)
    right = (1 << (np.arange(rows * cols) % 3)).reshape(rows, cols)
    left = left.astype(int if layout == "int" else float)
    right = right.astype(int if layout == "float" else float)
    if layout in ("int", "float"):
        right = right[0].copy()
    elif layout == "outer":
        left = left[:, 0:1].copy()
        right = right[0].copy()
    elif layout == "column":
        right = right[:, 0:1].copy()
    elif layout == "flipped":
        left = 1 << (np.arange(cols) % 3)
        left = left.astype(float)
        right = right[:, 0:1].copy()
    elif layout == "flat":
        right = right[0].copy()
    else:
        raise ValueError(layout)
    target = (cols, rows) if dst == "F" else (rows, 2 * cols if dst == "gap" else cols)
    storage = np.ones(target, dtype=float if op in OPS[:4] else bool)
    return left, right, storage


def view(x, dst):
    if dst == "gap":
        return x[:, 1::2]
    if dst == "F":
        return x.T
    if dst == "reverse":
        return x[::-1, ::-1]
    return x


def reference(case, left, right, buffer):
    op, _, rows, cols, step, dst = case
    dest = view(buffer, dst)
    getattr(np, op)(left[::step, ::step] if left.ndim == 2 else left, right, out=dest)
    assert dest.shape == (rows, cols)
    return dest


def digest(data):
    return sha256(data.tobytes()).hexdigest()


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    records = []
    for case in cases():
        op, layout, rows, cols, step, dst = case
        left, right, buffer = arrays(case)
        a, b, store = map(nv.array, (left, right, buffer))
        x = a[::step, ::step] if step < 0 else a
        target = view(store, dst)
        ref = reference(case, left, right, buffer)
        row = dict(case=case)
        fn = getattr(nv, op)
        if trace:
            _core._audit_reset()
            _core._trace_start()
        result = fn(x, b, out=target)
        if trace:
            row["markers"] = _core._trace_end()
            _, row["work"] = _core._audit_counts()
        assert (
            result is target
            and result.shape == ref.shape
            and result.dtype is (float if ref.dtype == float else bool)
        ), case
        assert a.tobytes() == left.tobytes() and b.tobytes() == right.tobytes(), case
        assert (
            store.tobytes() == buffer.tobytes() and result.tobytes() == ref.tobytes()
        ), case
        row["result"], row["storage"] = digest(result), digest(store)
        records.append(row)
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
    print(data["binary"], len(data["records"]), "matrix output calls")
