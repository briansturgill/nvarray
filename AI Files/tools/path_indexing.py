"""Check mixed advanced indexing and validation before integer-pair scatter."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder


def cases():
    yield from (
        "ellipsis",
        "multiple",
        "axis",
        "excess",
        "boolean",
        "negative",
        "low",
        "high",
        "separated",
        "mixed",
        "slice-stop",
        "slice-reinit",
    )
    yield from (
        "scatter-int",
        "scatter-float",
        "scatter-bool",
        "scatter-broadcast",
        "scatter-row-low",
        "scatter-row-high",
        "scatter-col-low",
        "scatter-col-high",
        "scatter-rank",
        "scatter-alias",
        "scatter-empty",
        "scatter-cast",
    )


@pytest.mark.parametrize("case", list(cases()))
def test_indexing(case, request):
    import nvarray as nv
    from nvarray import _core

    trace = hasattr(_core, "_trace_start")
    scatter = case.startswith("scatter-")
    error = None
    resizing = case == "slice-reinit"
    if case in ("slice-stop", "slice-reinit"):
        initial = np.arange(6, dtype=np.int64).reshape(2, 1, 3)
        base = nv.array(initial)
        target = base[:]
        calls = []

        class Stop:
            def __index__(self):
                calls.append(target.ndim)
                if resizing:
                    target.__init__(6, dtype=int)
                return 1

        # The first axis is already counted when slice.indices calls Stop.
        # Only the second rank check can reject the replacement vector.
        key = (slice(None, Stop()), [0], slice(None))
        error = "too many indices for array" if resizing else None
    elif scatter:
        kind = {"scatter-float": float, "scatter-bool": bool}.get(case, int)
        initial = (np.arange(48).reshape(6, 8) - 20).astype(kind)
        if kind is bool:
            initial[::2, ::2] = False
        base = nv.array(initial)
        target, expected = base[::2, ::2], initial[::2, ::2]
        row = np.array([0, -1, 1, -3])
        col = np.array([0, -1, -2, 0])
        values = np.array([3, 4, 5, 6], dtype=kind)
        if case == "scatter-broadcast":
            values = np.array([-33])
        if case == "scatter-cast":
            values = values.astype(bool)
        if case == "scatter-empty":
            row, col, values = row[:0], col[:0], values[:0]
        if case == "scatter-rank":
            row = row.reshape(4, 1)
        if case.startswith(("scatter-row-", "scatter-col-")):
            idx, length = (row, 3) if "row" in case else (col, 4)
            idx[-1] = length if "high" in case else -length - 1
            error = "array index out of range"
        key = tuple(nv.array(a[::-1].copy())[::-1] for a in (row, col))
        incoming = nv.array(values[::-1].copy())[::-1]
        if case == "scatter-alias":
            incoming = target[0, ::-1]
            values = expected[0, ::-1].copy()
        if error:
            with pytest.raises(IndexError):
                expected[row, col] = values
        else:
            expected[row, col] = values
    else:
        initial = np.arange(60).reshape(3, 4, 5)
        base = nv.array(initial)
        target, expected = base[:, ::-1, :], initial[:, ::-1, :]
        ix = [2, 0]
        key = {
            "ellipsis": (ix, ..., -1),
            "multiple": (ix, ..., ...),
            "axis": (None, ix, slice(None), slice(None)),
            "excess": (None, None, None, ix, slice(None), slice(None)),
            "boolean": (ix, True),
            "negative": (ix, -4),
            "low": (ix, -5),
            "high": (ix, 4),
            "separated": (ix, None, [1, -1]),
            "mixed": (slice(None), ix, 2),
        }[case]
        error = {
            "multiple": "single ellipsis",
            "excess": "indexed result exceeds four dimensions",
            "boolean": "scalar Boolean indices are not supported",
            "low": "array index out of range",
            "high": "array index out of range",
        }.get(case)

    def call():
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            if scatter:
                target[key] = incoming
            else:
                return target[key]
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                request.node.user_properties.append(
                    ("dispatch", dict(case=case, markers=markers, work=work))
                )

    if error:
        with pytest.raises(IndexError, match=error):
            call()
    elif case == "slice-stop":
        np.testing.assert_array_equal(call(), initial[:1, [0], :], strict=True)
    elif scatter:
        call()
    else:
        np.testing.assert_array_equal(np.asarray(call()), expected[key], strict=True)
    if case in ("slice-stop", "slice-reinit"):
        assert calls == [3]
        remaining = np.zeros(6, dtype=np.int64) if resizing else initial
        np.testing.assert_array_equal(target, remaining, strict=True)
    np.testing.assert_array_equal(np.asarray(base), initial, strict=True)
    if scatter:
        for index, wanted in zip(key, (row, col)):
            np.testing.assert_array_equal(np.asarray(index), wanted, strict=True)
        if case != "scatter-alias":
            np.testing.assert_array_equal(np.asarray(incoming), values, strict=True)


def main():
    from nvarray import _core

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    binary = Path(_core.__file__).resolve()
    assert binary.parent == Path.cwd() / "nvarray" and hasattr(_core, "_trace_start")
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    payload = dict(
        binary=hashlib.sha256(binary.read_bytes()).hexdigest(),
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        records=recorder.records,
    )
    args.output.write_bytes(gzip.compress(json.dumps(payload).encode(), mtime=0))
    return status


if __name__ == "__main__":
    raise SystemExit(main())
