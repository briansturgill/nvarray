"""Exercise the reversed double row loops and their ordinary bypasses."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder


class DeferredOutput(tuple):
    """Decline the three direct destination checks, then supply the view.

    This synthetic probe selects a fallback. Ordinary stable output tuples
    are tested separately. Neither the lookup order nor the lookup count
    is a public API requirement.
    """

    reads = 0

    def __getitem__(self, index):
        assert index == 0
        self.reads += 1
        return None if self.reads <= 3 else super().__getitem__(index)


def cases():
    for name in ("negative", "abs", "positive"):
        for width in (7, 8, 9):
            for mode in ("disjoint", "same", "overlap", "deferred"):
                if name != "positive" or mode != "deferred":
                    yield f"{name}-{width}-{mode}"


@pytest.mark.parametrize("case", list(cases()))
def test_unary_rows(case, request):
    import nvarray as nv
    from nvarray import _core

    name, width, mode = case.split("-")
    width = int(width)
    # Include untouched guards on both sides of each row. Use an odd pitch
    # to prevent treating the two rows as one affine span.
    shape = (2, 2 * width + 3)
    parent = np.full(shape, 39.25)
    reverse = np.s_[:, -3:0:-2]
    forward = np.s_[:, 2:-1:2]
    parent[reverse] = np.resize([-0.0, 0.0, -5.25, 9.5, -np.inf, np.inf], (2, width))
    native = nv.array(parent)
    src = native[reverse]
    same_parent = mode in ("same", "overlap")
    expected = parent.copy() if same_parent else np.full(shape, -91.5)
    backing = native if same_parent else nv.array(expected)
    index = reverse if mode == "same" else forward
    target = backing[index]
    assert src.shape == target.shape == (2, width)
    assert np.asarray(src).strides[-1] == -16
    assert np.asarray(target).strides[-1] == (-16 if mode == "same" else 16)
    expected[index] = getattr(np, name)(parent[reverse])
    out = DeferredOutput((target,)) if mode == "deferred" else (target,)
    operation = getattr(nv, name)
    traced = hasattr(_core, "_trace_start")
    if traced:
        _core._audit_reset()
        _core._trace_start()
    try:
        result = operation(src, out=out)
    finally:
        if traced:
            markers = _core._trace_end()
            _, work = _core._audit_counts()
            request.node.user_properties.append((
                "dispatch", dict(case=case, markers=markers, work=work,
                                 reads=getattr(out, "reads", 0)),
            ))
    assert result is target
    if mode == "deferred":
        assert out.reads == 4
    assert np.asarray(backing).tobytes() == expected.tobytes()
    if not same_parent:
        assert np.asarray(native).tobytes() == parent.tobytes()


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
