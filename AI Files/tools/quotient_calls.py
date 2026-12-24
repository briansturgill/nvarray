"""Exercise bounded division under clear and sticky floating-point flags."""

import ctypes
import gc
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

import numpy as np


def sha(path):
    return sha256(path.read_bytes()).hexdigest()


def signature(value):
    a = np.asarray(value)
    return [list(a.shape), a.dtype.str, sha256(a.tobytes()).hexdigest()]


def cases():
    for op in ("floor_divide", "remainder"):
        for sticky in (False, True):
            for rows, cols in ((32, 4), (33, 5), (64, 8), (73, 7), (33, 17)):
                for kind in ("both", "integer_left", "integer_right"):
                    for ratio in (
                        "exact",
                        "fraction",
                        "negative",
                        "narrow",
                        "wide",
                        "outside",
                    ):
                        yield "matrix", op, rows, cols, kind, ratio, sticky
            for n in (23, 24, 63, 64, 65, 126, 128, 129, 255, 256, 257):
                for divisor in ("scalar", "vector"):
                    for invalid in ("none", "first", "middle", "last"):
                        yield "pair", op, n, divisor, invalid, sticky


def fixture(lib, case):
    fn = getattr(lib, case[1])
    if case[0] == "matrix":
        _, _, rows, cols, kind, ratio, _ = case
        a, b = {
            "exact": (1, 4),
            "fraction": (1, 3),
            "negative": (-1, 3),
            "narrow": (7, 3),
            "wide": (41, 3),
            "outside": (2**22, 3),
        }[ratio]
        left = lib.array(
            np.full((rows, 1), a, dtype=np.int64 if kind == "integer_left" else float)
        )
        right = lib.array(
            np.full((1, cols), b, dtype=np.int64 if kind == "integer_right" else float)
        )
    else:
        _, _, n, divisor, invalid, _ = case
        raw = (np.arange(n, dtype=float) % 9) + 0.5
        if invalid != "none":
            raw[{"first": 0, "middle": n // 3, "last": n - 2}[invalid]] = 65.0
        left = lib.array(raw)
        right = 3.0 if divisor == "scalar" else lib.array(np.full(n, 3.0))
    return lambda: fn(left, right)


def environment():
    env = ctypes.CDLL("ucrtbase" if sys.platform == "win32" else None)
    read = env.fetestexcept
    clear = env.feclearexcept
    # Isolate inexact by measuring the flag from a normal, inexact division.
    # The union covers the five standard exceptions on the five audited ABIs.
    mask = (
        0x1F
        if sys.platform == "win32"
        or __import__("platform").machine().lower() in ("arm64", "aarch64")
        else 0x3D
    )
    assert clear(mask) == 0 and not read(mask)
    float.__truediv__(1.0, 3.0)
    flag = read(mask)
    assert flag > 0 and flag.bit_count() == 1, flag
    assert clear(mask) == 0
    return read, clear, mask, flag


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    read, clear, mask, flag = environment()
    rows = []
    gc.disable()
    try:
        for case in cases():
            perform = fixture(nv, case)
            if traced:
                _core._audit_reset()
                _core._trace_start()
            try:
                assert clear(mask) == 0
                if case[-1]:
                    float.__truediv__(1.0, 3.0)
                assert read(mask) == (flag if case[-1] else 0), case
                value = perform()
                after = read(mask)
            finally:
                if traced:
                    markers = _core._trace_end()
                    _, work = _core._audit_counts()
            assert after in ((flag,) if case[-1] else (0, flag)), (case, after)
            result = signature(value)
            assert result == signature(fixture(np, case)()), case
            row = dict(case=case, result=result, inexact=bool(after))
            if traced:
                row.update(markers=markers, work=work)
            rows.append(row)
    finally:
        gc.enable()
    return dict(binary=sha(binary), driver=sha(Path(__file__)), flag=flag, records=rows)


if __name__ == "__main__":
    payload = collect()
    Path(sys.argv[1]).write_bytes(
        gzip.compress(json.dumps(payload, separators=(",", ":")).encode(), mtime=0)
    )
    print(payload["binary"], len(payload["records"]))
