"""Capture the actual rank and clip paths for the December combined build."""

import gzip
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import sys

import numpy as np


def fixtures():
    # The padding varies independently of the logical column count.
    for op, (rows, cols, pitch, step), reverse, special in product(
        ("argmin", "argmax"),
        [(1023, 128, 256, 2), (1024, 63, 256, 2), (1024, 64, 255, 2),
         (1024, 64, 256, 2), (1025, 65, 257, 2), (1024, 127, 256, 2),
         (1024, 128, 256, 2), (1024, 129, 258, 2), (1024, 128, 256, -2),
         (1024, 128, 256, 1), (1024, 127, 381, 3)],
        (False, True), (False, True)
    ):
        yield op, rows, cols, pitch, step, reverse, special
    for op, (rows, cols), step, reverse, special in product(
        ("scalar", "row"), [(21, 3), (8, 8), (13, 5), (9, 64), (2, 512), (2, 513)],
        (-1, 1, 2), (False, True), ("clean", "nan", "bound", "zero")
    ):
        yield op, rows, cols, cols * abs(step), step, reverse, special


def inputs(case):
    op, rows, cols, pitch, step, reverse, special = case
    a = np.random.default_rng(145).integers(-128, 129, size=(rows, pitch)).astype(float)
    sl = slice(None, None, -1 if reverse else 1), slice(None, cols * step if step > 0 else None, step)
    view = a[sl]
    assert view.shape == (rows, cols)
    if op.startswith("arg"):
        view[:, 0] = 0.
        view[1::2, 0] = -0.
        view[[2, -1], 1] = -np.inf
        view[[3, -1], 2] = np.inf
        if special:
            view[2, 0] = np.nextafter(0., 1.)
            view[[-1, 7], -1] = np.nan
        return a, sl, (), dict(axis=0), getattr(np, op)(view, axis=0)
    n = cols if op == "row" else 1
    low, high = np.full(n, -7.), np.full(n, 9.)
    if special == "nan":
        view.view(np.uint64)[1, 1] = 0x7ff80000000caaaa
    if special == "bound":
        low.view(np.uint64)[0] = 0x7ff800000000aaaa
        high.view(np.uint64)[-1] = 0xfff800000000bbbb
    if special == "zero":
        low[0] = -0.
    bounds = (low, high) if op == "row" else (float(low[0]), float(high[0]))
    expected = np.where(np.isnan(view) | (view > low), view, low)
    expected = np.where(np.isnan(expected) | (expected < high), expected, high)
    return a, sl, bounds, {}, expected


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    records = []
    for case in fixtures():
        a, sl, args, opts, expected = inputs(case)
        src = nv.asarray(a)[sl]
        bounds = [nv.asarray(x) if isinstance(x, np.ndarray) else x for x in args]
        fn = getattr(nv, case[0]) if case[0].startswith("arg") else nv.clip
        row = dict(case=case)
        original = [x.tobytes() for x in [src, *bounds] if hasattr(x, "tobytes")]
        if trace:
            _core._audit_reset()
            _core._trace_start()
        result = fn(src, *bounds, **opts)
        if trace:
            row["markers"] = _core._trace_end()
            _, row["work"] = _core._audit_counts()
        assert original == [x.tobytes() for x in [src, *bounds] if hasattr(x, "tobytes")]
        if case[0] == "scalar" and case[-1] == "zero" and case[4:6] == (1, False):
            # Dense fmax and packed min/max can break zero ties differently.
            # Save every tie bit for comparison with the same host and build mode.
            ties = a[sl] == 0.
            row["ties"] = np.signbit(np.asarray(result)[ties]).astype(int).tolist()
            row["numpy_ties"] = np.signbit(np.clip(a[sl], *args)[ties]).astype(int).tolist()
            expected[ties] = np.copysign(0., np.asarray(result)[ties])
        assert result.shape == expected.shape and result.tobytes() == expected.tobytes(), case
        row["result"] = sha256(result.tobytes()).hexdigest()
        records.append(row)
    return dict(binary=sha256(binary.read_bytes()).hexdigest(),
                script=sha256(Path(__file__).read_bytes()).hexdigest(), records=records)


if __name__ == "__main__":
    data = collect()
    Path(sys.argv[1]).write_bytes(gzip.compress(json.dumps(data).encode(), mtime=0))
    print(data["binary"], len(data["records"]), "rank and clip probes")
