"""Collect Linux floor division traces and the corresponding isolated GCC counts."""

import ctypes
import gzip
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tempfile


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def trace(destination):
    import numpy as np
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert binary.parent == Path.cwd() / "nvarray"
    assert sys.platform == "linux" and platform.libc_ver()[0] == "glibc"
    inexact = {"aarch64": 16, "x86_64": 32}[platform.machine()]
    mask = 15 | inexact if inexact == 16 else 61
    lib = ctypes.CDLL(None)
    clear, flags, raise_flag = lib.feclearexcept, lib.fetestexcept, lib.feraiseexcept
    for fn in (clear, flags, raise_flag):
        fn.argtypes = [ctypes.c_int]
        fn.restype = ctypes.c_int

    shape = (32, 4)
    records = []
    for dividend in (4.0, 32.0):
        for initial in (0, inexact):
            for reverse in (False, True):
                a = nv.full((4,) if reverse else shape, dividend)
                b = nv.full(shape if reverse else (4,), 2.0)
                for out in (None, nv.zeros(shape)):
                    ref = np.floor_divide(np.asarray(a), np.asarray(b))
                    divide = nv.floor_divide
                    _core._audit_reset()
                    _core._trace_start()
                    assert clear(mask) == 0
                    if initial:
                        assert raise_flag(initial) == 0
                    before = flags(mask)
                    result = divide(a, b, out=out)
                    after = flags(mask)
                    markers = _core._trace_end()
                    _, work = _core._audit_counts()
                    assert before == after == initial
                    assert out is None or result is out
                    np.testing.assert_array_equal(np.asarray(result), ref, strict=True)
                    np.testing.assert_array_equal(np.asarray(a), np.full(a.shape, dividend))
                    np.testing.assert_array_equal(np.asarray(b), np.full(b.shape, 2.0))
                    records.append(dict(
                        dividend=dividend, initial=initial, reverse=reverse, reuse=out is not None,
                        flags=[before, after], status="passed", markers=markers, work=work,
                    ))
    destination.write_text(json.dumps(dict(
        binary=digest(binary), script=digest(Path(__file__)), records=records,
    )))


def collect(output):
    if not __debug__ or "PYTHONOPTIMIZE" in os.environ:
        raise RuntimeError("Assertion checks must be enabled")
    notes, = Path("build").glob("temp.*/nvarray/_kernels/arithmetic.gcno")
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)
        data = work / "results.json"
        env = dict(os.environ, PYTHONPATH=str(Path.cwd()), GCOV_PREFIX=str(work),
                   GCOV_PREFIX_STRIP="0")
        subprocess.run([sys.executable, "-B", "-P", __file__, "--trace", data], env=env, check=True)
        counts, = work.rglob("arithmetic.gcda")
        shutil.copy2(notes, work / notes.name)
        shutil.copy2(counts, work / counts.name)
        subprocess.run(["gcov", "-j", notes.name], cwd=work, check=True)
        payload = json.loads(data.read_text())
        gcov = work / "arithmetic.gcov.json.gz"
        for source in (notes, counts):
            output.with_name("quotient" + source.suffix + ".gz").write_bytes(
                gzip.compress(source.read_bytes(), mtime=0)
            )
        payload.update(notes=digest(notes), counts=digest(counts),
                       coverage=json.loads(gzip.decompress(gcov.read_bytes())))
        output.write_bytes(gzip.compress(json.dumps(payload).encode(), mtime=0))
        print(payload["binary"], len(payload["records"]), "passed")


if __name__ == "__main__":
    if sys.argv[1] == "--trace":
        trace(Path(sys.argv[2]))
    else:
        collect(Path(sys.argv[1]))
