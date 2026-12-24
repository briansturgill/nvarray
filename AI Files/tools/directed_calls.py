"""Measure exact-valued arithmetic in nearest and upward rounding modes."""

from contextlib import chdir
import ctypes
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

import numpy as np

CONTROL = r"""
#include <fenv.h>
#ifdef _MSC_VER
#define EXPORT __declspec(dllexport)
#else
#define EXPORT
#endif

static fenv_t prior;
static int active;

EXPORT int enter(int up) {
    int mode = up ? FE_UPWARD : FE_TONEAREST;
    if (active || fegetenv(&prior)) return 0;
    if (fesetround(mode) || fegetround() != mode) {
        fesetenv(&prior);
        return 0;
    }
    active = 1;
    return 1;
}
EXPORT int leave(int up) {
    int ok = active && fegetround() == (up ? FE_UPWARD : FE_TONEAREST);
    if (!active || fesetenv(&prior)) return 0;
    active = 0;
    return ok && fegetround() == FE_TONEAREST;
}
"""


def cases():
    for up in (False, True):
        for n in (7, 16, 33, 129, 512):
            for width in (3, 8, 32, 128):
                for op in ("sum", "mean", "imean", "ptp", "argmax", "vecdot"):
                    yield "rows", n, width, op, up
        for n in (15, 16, 17, 63, 64, 127, 128, 129, 255, 256, 512, 1024, 4096):
            for op in (
                "vecdot",
                "round",
                "trunc",
                "floor",
                "ceil",
                "fmin",
                "fmax",
                "divide",
                "divmod",
                "power",
                "multiply",
                "sort",
                "argsort",
            ):
                yield "flat", n, op, up
        for rows in (8, 32, 64, 129):
            for width in (3, 9, 33):
                for op in ("floor_divide", "remainder", "power", "multiply"):
                    yield "broadcast", rows, width, op, up
        for n in (9, 64, 257, 1024):
            for step in (2, -1, -2):
                for op in ("round", "floor", "ceil", "trunc"):
                    yield "stride", n, step, op, up


def signature(value):
    a = np.asarray(value)
    return [list(a.shape), a.dtype.str, sha256(a.tobytes()).hexdigest()]


def fixture(lib, case):
    family = case[0]
    op = case[-2]
    if family == "rows":
        _, rows, width, _, _ = case
        # Constant rows keep means exact even at width three.
        raw = (np.arange(rows, dtype=np.int64) % 5 + 1)[:, None] + np.zeros(
            width, dtype=np.int64
        )
        if op not in ("mean", "imean"):
            raw += np.arange(width, dtype=np.int64) % 3
        a = lib.array(raw if op == "imean" else raw.astype(float))
        b = lib.array(np.full((rows, width), 2.0))

        def run():
            if op == "vecdot":
                return lib.vecdot(a, b, axis=1)
            return getattr(lib, "mean" if op == "imean" else op)(a, axis=1)

    elif family == "flat":
        n = case[1]
        a = lib.array((np.arange(n, dtype=float) % 7 + 1) * 0.5)
        b = lib.array(np.full(n, 2.0))

        def run():
            if op in ("vecdot", "fmin", "fmax", "multiply"):
                return getattr(lib, op)(a, b)
            if op in ("divide", "divmod", "power"):
                return getattr(lib, op)(a, 2.0)
            if op == "argsort":
                return lib.argsort(a, kind="stable")
            return getattr(lib, op)(a)

    elif family == "broadcast":
        _, rows, width, _, _ = case
        a = lib.array(
            (np.arange(rows * width, dtype=float).reshape(rows, width) % 7 + 1)
        )
        b = lib.array(np.full(width, 2, dtype=np.int64))
        owner = lib.array(np.full((rows, width * 2), -8.0))
        out = owner[:, ::2]

        def run():
            return getattr(lib, op)(a, b, out=out)

    else:
        _, n, step, _, _ = case
        a = lib.array((np.arange(n * abs(step), dtype=float) % 7 + 1) * 0.5)[::step]
        b = None
        owner = lib.array(np.full(n * abs(step), -8.0))
        out = owner[::step]

        def run():
            return getattr(lib, op)(a, out=out)

    def inspect(value):
        result = (
            [signature(x) for x in value]
            if type(value) is tuple
            else [signature(value)]
        )
        if family in ("stride", "broadcast"):
            result.extend([value is out, signature(owner)])
        return result + [signature(a), signature(b) if b is not None else None]

    return run, inspect


def reference(case):
    call, inspect = fixture(np, case)
    return inspect(call())


def upward_reference(case):
    assert case[-2] == "round" and case[-1]
    return reference((*case[:-2], "ceil", True))


def collect(helper):
    import nvarray as nv
    from nvarray import _core

    path = Path(_core.__file__).resolve()
    assert __debug__ and path.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    lib = ctypes.CDLL(str(helper))
    records = []
    for case in cases():
        expected = reference(case)
        call, inspect = fixture(nv, case)
        up = int(case[-1])
        if trace:
            _core._audit_reset()
        assert lib.enter(up) == 1
        try:
            if trace:
                _core._trace_start()
            try:
                value = call()
            finally:
                if trace:
                    markers = _core._trace_end()
        finally:
            assert lib.leave(up) == 1
        result = inspect(value)
        row = dict(case=case, result=result)
        if up and (
            case[-2] == "round" or (case[0] == "broadcast" and case[-2] == "power")
        ):
            # Keep both raw outcomes for the public ties-to-even check.
            ref_call, ref_inspect = fixture(np, case)
            assert lib.enter(up) == 1
            try:
                value = ref_call()
            finally:
                assert lib.leave(up) == 1
            row["numpy_up"] = ref_inspect(value)
            row["nearest"] = expected
            row["upward"] = (
                upward_reference(case) if case[-2] == "round" else row["numpy_up"]
            )
            assert result in (row["nearest"], row["upward"]), case
        else:
            assert result == expected, case
        if trace:
            _, work = _core._audit_counts()
            row.update(markers=markers, work=work)
        records.append(row)
    return dict(
        binary=sha256(path.read_bytes()).hexdigest(),
        driver=sha256(Path(__file__).read_bytes()).hexdigest(),
        control=sha256(CONTROL.encode()).hexdigest(),
        records=records,
    )


def compile_control():
    from setuptools._distutils.ccompiler import new_compiler
    from setuptools._distutils.sysconfig import customize_compiler

    compiler = new_compiler()
    customize_compiler(compiler)
    Path("control.c").write_text(CONTROL, encoding="ascii")
    objects = compiler.compile(["control.c"])
    name = "directed.dll" if os.name == "nt" else "directed.so"
    compiler.link_shared_object(objects, name)
    return Path(name).resolve()


if __name__ == "__main__":
    if len(sys.argv) == 3:
        data = collect(Path(sys.argv[2]))
        Path(sys.argv[1]).write_bytes(
            gzip.compress(json.dumps(data, separators=(",", ":")).encode(), mtime=0)
        )
        print(data["binary"], len(data["records"]))
    else:
        with TemporaryDirectory() as temp:
            with chdir(temp):
                helper = compile_control()
            subprocess.run(
                [
                    sys.executable,
                    "-BP",
                    str(Path(__file__).resolve()),
                    sys.argv[1],
                    str(helper),
                ],
                check=True,
            )
