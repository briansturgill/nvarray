"""Exercise stack and concatenate guards on release and diagnostic extensions."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import pytest

from path_dispatch import Recorder


class Axis:
    """Take the index protocol path even for small axis values."""

    def __init__(self, value):
        self.value = value

    def __index__(self):
        return self.value


def cases():
    for op in ("stack", "concatenate"):
        for name in (
            "both-options",
            "cast-denied",
            "invalid-out",
            "list-item",
            "mixed-scalar",
            "axis-index",
            "out-subclass",
        ):
            yield op + "-" + name
    for name in (
        "no-dtype",
        "subclass",
        "unequal",
        "mixed-width",
        "subclass-axis",
        "vector-list",
        "vector-mixed",
        "vector-cast",
        "second-cast",
        "third-cast",
        "third-irregular",
    ):
        yield "stack-" + name
    for size in (0, 2):
        for axis in (-4, -3, -1, 0, 1, 2, 3):
            yield f"stack-index-{size}-{axis}"
    for name in (
        "mixed-list",
        "third-list",
        "repeated-denied",
        "wrong-columns",
        "repeated-out",
        "three-out",
        "empty-cast",
        "overflow-repeat",
        "overflow-distinct",
        "overflow-general",
    ):
        yield "concatenate-" + name
    yield "concatenate-cast-reuse"
    for name in (
        "vector-list",
        "list-item",
        "mixed-scalar",
        "wrong-depth",
        "overflow-axis",
        "broadcast",
    ):
        yield "hstack-" + name
    yield "column_stack-scalar"
    yield "cross-empty"
    yield "cross-large"
    for side in ("left", "right", "both"):
        for layout in ("dense", "stepped", "reversed"):
            yield f"concatenate-empty-{side}-{layout}"


def exercise(case, call):
    import nvarray as nv

    class Child(nv.nvarray):
        pass

    op, _, key = case.partition("-")
    fn = getattr(nv, op)
    reference = getattr(np, op)
    data = np.arange(6, dtype=np.float64).reshape(2, 3)
    a = nv.array(data)
    b = nv.array(data + 20)
    values = (a, b)
    opts = {}
    shape = (2, 2, 3) if op == "stack" else (4, 3)
    failure = None
    if key == "both-options":
        opts.update(dtype=float, out=nv.zeros(shape))
        failure = TypeError
    elif key == "cast-denied":
        values = (data.tolist(), a)
        opts.update(dtype=int, casting="safe")
        failure = TypeError
    elif key == "invalid-out":
        opts.update(out=object())
        failure = TypeError
    elif key == "list-item":
        values = (a, (data + 20).tolist())
    elif key == "out-subclass":
        opts.update(out=Child(shape))
    elif key == "mixed-scalar":
        values = (a, 4.0)
        failure = ValueError
    elif key == "axis-index":
        opts.update(axis=Axis(-1))
    elif key == "no-dtype":
        values = (a, (data + 20).tolist())
        opts.update(casting="safe")
    elif key == "subclass":
        values = (Child(2, 3), a)
        opts.update(dtype=float)
    elif key == "unequal":
        values = (a, b[:, :2])
        opts.update(dtype=float)
        failure = ValueError
    elif key == "mixed-width":
        values = (a, nv.array(data, dtype=int))
        opts.update(axis=1, dtype=float)
    elif key == "subclass-axis":
        values = (Child(2, 3), b)
        opts.update(axis=3)
        failure = ValueError
    elif key == "vector-list":
        values = (a[0], b[0], [5.0, 6.0, 7.0])
        if op == "stack":
            opts.update(axis=1)
    elif key == "vector-mixed":
        values = (a[0], b[0], nv.arange(3))
        opts.update(axis=1)
    elif key == "vector-cast":
        values = (nv.arange(3), nv.arange(3))
        opts.update(axis=1, dtype=float)
    elif key == "second-cast":
        values = (a, nv.array(data, dtype=int))
        opts.update(axis=-1, dtype=float)
    elif key == "third-cast":
        values = (a, b, nv.array(data, dtype=int))
        opts.update(axis=-1, dtype=float)
    elif key == "third-irregular":
        values = (a, b, b[:, ::-1])
        opts.update(axis=-1)
    elif key == "cast-reuse":
        values = (a, a, b)
        opts.update(dtype=int, casting="unsafe")
    elif key == "scalar":
        values = (3.0, 4.0)
    elif key == "wrong-depth":
        values = (a.reshape((1, 2, 3)), b.reshape((1, 3, 2)))
        failure = ValueError
    elif key == "broadcast":
        v = nv.broadcast_to(nv.array([1.0]), (2, 3, 4))
        values = (v, v)
    elif op == "cross":
        if key == "empty":
            x, y = nv.empty((0, 3)), nv.empty((0, 3))
        else:
            x, y = nv.array([1.0, 2.0, 1e160]), nv.array([3.0, 4.0, 5.0])
        expected = np.cross(np.asarray(x), np.asarray(y))
        result = call(fn, x, y)
        np.testing.assert_array_equal(np.asarray(result), expected, strict=True)
        return
    elif key.startswith("index-"):
        _, size, axis = key.split("-", 2)
        size, axis = int(size), int(axis)
        values = (a[:size], b[:size])
        opts.update(axis=Axis(axis))
        if not -3 <= axis <= 2:
            failure = ValueError
    elif key == "mixed-list":
        values = (a, (data + 20).tolist())
        opts.update(dtype=float)
    elif key == "third-list":
        values = (a, nv.array(data, dtype=int), data.tolist())
    elif key == "repeated-denied":
        values = (a, a)
        opts.update(dtype=int, casting="safe")
        failure = TypeError
    elif key == "wrong-columns":
        values = (a, b[:, :2])
        opts.update(dtype=float)
        failure = ValueError
    elif key == "repeated-out":
        parent = nv.array(np.arange(12, dtype=float).reshape(4, 3))
        values = (parent[2:],) * 2
        opts.update(out=parent)
    elif key == "three-out":
        values = (a, b, a)
        opts.update(out=nv.zeros((6, 3)))
    elif key == "empty-cast":
        empty = nv.empty((0, 3), dtype=int)
        values = (empty, empty)
        opts.update(dtype=float)
    elif key.startswith("overflow-"):
        # Both axes together contain zero elements. Check only the axis sum.
        shape = (sys.maxsize // 2 + 1, 0)
        huge = nv.empty(shape[::-1] if op == "hstack" else shape, dtype=bool)
        other = huge if key == "overflow-repeat" else nv.empty(huge.shape, dtype=bool)
        kwargs = dict(axis=Axis(0)) if key == "overflow-general" else dict(dtype=bool)
        if op == "hstack":
            kwargs = {}
        with pytest.raises(OverflowError, match="array is too large"):
            call(fn, (huge, other), **kwargs)
        assert huge.size == other.size == 0
        return
    elif key.startswith("empty-"):
        _, side, layout = key.split("-")
        step = {"dense": 1, "stepped": 2, "reversed": -1}[layout]
        x, y = nv.arange(7)[::step], nv.arange(8)[::step]
        values = (x[:0] if side != "right" else x, y[:0] if side != "left" else y)
    else:
        raise AssertionError(case)

    out = opts.get("out")
    before = [np.array(v, copy=True) for v in values]
    original = np.array(out, copy=True) if isinstance(out, nv.nvarray) else None
    if failure:
        with pytest.raises(failure):
            call(fn, values, **opts)
        if original is not None:
            np.testing.assert_array_equal(np.asarray(out), original, strict=True)
    else:
        reference_opts = {k: v for k, v in opts.items() if k != "out"}
        expected = reference(before, **reference_opts)
        actual = call(fn, values, **opts)
        if out is not None:
            assert actual is out
        np.testing.assert_array_equal(np.asarray(actual), expected, strict=True)
        if op == "stack" and actual.size and out is None:
            assert actual.strides == expected.strides
    for value, previous in zip(values, before, strict=True):
        if key != "repeated-out":
            np.testing.assert_array_equal(np.asarray(value), previous, strict=True)


@pytest.mark.parametrize("case", list(cases()))
def test_assembly(case, request):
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
                ("dispatch", dict(case=case, markers=markers, work=work))
            )

    exercise(case, call)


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
