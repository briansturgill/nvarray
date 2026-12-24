"""Check export and indexing limits using constant-sized backing storage."""

import gzip
from hashlib import sha256
import json
import operator
import os
from pathlib import Path
import subprocess
import sys
import warnings


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def cases(nv):
    threshold = sys.maxsize // 8 + 1
    for dtype in (float, int):
        seed = nv.array([dtype(3)])
        for shape in ((threshold,), (2, threshold // 2), (1, 2, threshold // 2)):
            a = nv.broadcast_to(seed, shape)
            assert a.size == threshold and a.strides == (0,) * len(shape)
            label = f"{dtype.__name__}-{len(shape)}"
            yield "buffer-" + label, memoryview, (a,), BufferError, seed
            for order in ("C", "F", "A"):
                yield f"bytes-{label}-{order}", a.tobytes, (order,), OverflowError, seed
        for step in (threshold, -(threshold + 1)):
            view = seed[::step]
            assert view.shape == (1,) and view.strides == (8 * step,)
            yield (
                f"stride-{dtype.__name__}-{step}",
                memoryview,
                (view,),
                BufferError,
                seed,
            )
        idx = nv.broadcast_to(nv.array([0]), (threshold,))
        yield (
            "scatter-" + dtype.__name__,
            operator.setitem,
            (seed, idx, dtype(5)),
            MemoryError,
            seed,
        )
    x = nv.array([1, 2, 3])
    restore = x.__reduce__()[0]
    for label, dims in (
        ("empty", []),
        ("negative", [-1, 2]),
        ("rank", [1] * 5),
        ("product", [sys.maxsize, 2]),
    ):
        error = OverflowError if label == "product" else ValueError
        yield "shape-" + label, restore, (dims, "int", b"", "little"), error, x
    for rank in (3, 4):
        left = nv.ones((1,) * rank)
        right = nv.ones((1, 1, 1, 1))
        yield f"inner-{rank}", nv.inner, (left, right), ValueError, left
    for cols in (1, 4, 8):
        a = nv.ones((3, cols))
        indices = nv.array([0, -cols, cols])
        yield (
            f"column-{cols}",
            operator.getitem,
            (a, (slice(None), indices)),
            IndexError,
            a,
        )
    a = nv.ones((4, 5))
    indices = nv.array([[0, 1], [4, 6]])
    yield "general-index", operator.getitem, (a, (slice(None), indices)), IndexError, a
    yield (
        "assign",
        operator.setitem,
        (x, nv.array([0]), nv.array([4, 5])),
        ValueError,
        x,
    )


def collect(mode):
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    trace = mode != "release"
    assert __debug__ and sys.maxsize == (1 << 63) - 1
    assert binary.parent == Path.cwd() / "nvarray" and trace == hasattr(
        _core, "_trace_start"
    )
    records = []
    for name, op, args, error, seed in cases(nv):
        before = seed.tobytes()
        row = dict(case=name)
        with warnings.catch_warnings():
            warnings.simplefilter("error")
            if trace:
                _core._audit_reset()
                _core._trace_start()
            try:
                op(*args)
            except error as exc:
                row["error"] = type(exc).__name__
                row["message"] = str(exc)
                assert type(exc) is error
            else:
                raise AssertionError(name)
            finally:
                if trace:
                    row["markers"] = _core._trace_end()
                    _, row["work"] = _core._audit_counts()
        assert seed.tobytes() == before, name
        row["seed"] = before.hex()
        records.append(row)
    return dict(
        driver=digest(Path(__file__)), binary=digest(binary), mode=mode, records=records
    )


if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    if len(sys.argv) == 2:
        root = Path(sys.argv[1]).resolve()
        for mode in ("release", "native", "common"):
            folder = root if mode == "release" else root / mode
            subprocess.run(
                [sys.executable, "-BP", __file__, "--collect", mode],
                check=True,
                cwd=folder,
                timeout=30,
                env=dict(
                    os.environ,
                    PYTHONPATH=str(folder),
                    OPENBLAS_NUM_THREADS="1",
                    OMP_NUM_THREADS="1",
                ),
            )
    else:
        mode = sys.argv[2]
        data = collect(mode)
        with gzip.open(here / f"limits-{mode}.json.gz", "wt") as out:
            json.dump(data, out, separators=(",", ":"))
        print(mode, len(data["records"]), flush=True)
