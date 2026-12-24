"""Exercise small allocation failures in isolated CPython processes."""

import gc
import gzip
import json
import operator
import os
from functools import partial
from hashlib import sha256
from pathlib import Path
import subprocess
import sys

import numpy as np


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def collect(mode):
    import nvarray as nv
    from nvarray import _core
    import _buffer_faults as hook

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    trace = mode != "release"
    assert trace == hasattr(_core, "_trace_start")
    rows = []

    def call(name, size, function, args, *, denied=True, error=MemoryError):
        row = dict(case=name, deny_bytes=size)
        gc.disable()
        result = None
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            result = hook.invoke(size, function, args)
        except (MemoryError, BufferError) as exc:
            assert type(exc) is error, name
            row["error"] = [type(exc).__name__, str(exc)]
        else:
            assert error is None, name
            row["error"] = None
        finally:
            if trace:
                row["markers"] = _core._trace_end()
                _, row["work"] = _core._audit_counts()
            gc.enable()
        row["denied"] = hook.triggered()
        assert row["denied"] is denied, (name, size, row["denied"])
        rows.append(row)
        return result

    for n in (3, 7):
        call(f"small-{n}", 32 + n * 8, nv.empty, (n,))
        control = nv.zeros(n)
        assert control.tobytes() == bytes(n * 8)
    for cls, size in ((bytes, 40), (bytearray, 112)):
        raw = cls(64)
        call(cls.__name__, size, nv.frombuffer, (raw,))
        assert raw == bytes(64)
        if cls is bytearray:
            # No lingering buffer export after an exception.
            raw.extend(bytes(8))
        assert nv.frombuffer(raw).tobytes() == raw

    a = nv.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]]).T
    original = a.tobytes()
    call("buffer", 80, memoryview, (a,))
    with memoryview(a) as view:
        assert view.tobytes() == original
    call(
        "uninitialized",
        80,
        memoryview,
        (nv.nvarray.__new__(nv.nvarray),),
        denied=False,
        error=BufferError,
    )
    assert rows[-1]["error"][1] == "array has no storage"
    for name, op, size in (("add", nv.add, 80), ("less", nv.less, 38)):
        call(f"column-{name}", size, partial(op, order="K"), (a, a))
        assert a.tobytes() == original
        valid = op(a, a, order="K")
        np.testing.assert_array_equal(
            valid, getattr(np, name)(np.asarray(a), np.asarray(a)), strict=True
        )

    for n in (33, 41, 129):
        for cols in (1, 3):
            shape = (n + 4,) if cols == 1 else (n + 4, cols)
            target = nv.zeros(shape)
            ix = nv.arange(n)
            before = target.tobytes(), ix.tobytes()
            call(f"scatter-{n}-{cols}", n * 8, operator.setitem, (target, ix, 2.0))
            assert before == (target.tobytes(), ix.tobytes())
            target[ix] = 2.0
            assert target[:n].tobytes() == np.full((n, cols), 2.0).tobytes()
            assert target[n:].tobytes() == bytes(4 * cols * 8)

    packed = mode != "common" and os.environ["FAULT_HOST"] in ("bill", "george2")
    for n in (4096, 4097, 4145, 8192):
        for reverse in (False, True):
            source = np.arange(n, dtype=np.int64)
            raw = np.zeros(n, dtype=bool)
            raw[::17] = True
            values = nv.array(source)
            mask = nv.array(raw)
            if reverse:
                source = source[::-1]
                values = values[::-1]
            opname = f"packed-{n}-{reverse}"
            result = call(
                opname,
                2 * ((n + 15) // 16),
                operator.getitem,
                (values, mask),
                denied=packed and n > 4096,
                error=None,
            )
            np.testing.assert_array_equal(result, source[raw], strict=True)
            assert result.tobytes() == values[mask].tobytes()
            assert (
                values.tobytes() == source.tobytes() and mask.tobytes() == raw.tobytes()
            )
            rows[-1]["digest"] = sha256(result.tobytes()).hexdigest()

    return dict(
        binary=digest(binary),
        mode=mode,
        host=os.environ["FAULT_HOST"],
        helper=digest(Path(hook.__file__)),
        source=digest(Path(__file__)),
        control=digest(Path(__file__).with_suffix(".c")),
        records=rows,
    )


if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    if sys.argv[1] == "--collect":
        mode = sys.argv[2]
        data = collect(mode)
        with gzip.open(here / (mode + ".json.gz"), "wt") as stream:
            json.dump(data, stream, separators=(",", ":"))
        print(mode, data["binary"], len(data["records"]), flush=True)
    else:
        assert here == Path.cwd()
        root = Path(sys.argv[1]).resolve()
        subprocess.run(
            [
                sys.executable,
                "-B",
                "-c",
                "from setuptools import Extension,setup;setup(name='buffer-faults',ext_modules=[Extension('_buffer_faults',['buffer_faults.c'])])",
                "build_ext",
                "--inplace",
            ],
            check=True,
        )
        for mode in ("release", "native", "common"):
            folder = root if mode == "release" else root / mode
            paths = os.pathsep.join((str(folder), str(here)))
            subprocess.run(
                [sys.executable, "-BP", __file__, "--collect", mode],
                cwd=folder,
                check=True,
                env=dict(
                    os.environ,
                    PYTHONPATH=paths,
                    FAULT_HOST=sys.argv[2],
                    OPENBLAS_NUM_THREADS="1",
                    OMP_NUM_THREADS="1",
                ),
            )
