"""Measure changes of rounding mode on an existing parallel addition team."""

import ctypes
import gzip
from hashlib import sha256
import json
from pathlib import Path
import platform
import subprocess
import sys
import time


def collect(first_mode=None):
    import numpy as np
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert binary.parent == Path.cwd() / "nvarray"
    trace = hasattr(_core, "_trace_start")
    windows = sys.platform == "win32"
    env = ctypes.CDLL("ucrtbase.dll" if windows else None)
    get, change = env.fegetround, env.fesetround
    get.argtypes = []
    change.argtypes = [ctypes.c_int]
    nearest = get()
    assert nearest == 0
    if windows:
        up, down = 512, 256
    elif platform.machine() in ("arm64", "aarch64"):
        up, down = 1 << 22, 2 << 22
    else:
        up, down = 0x800, 0x400
    if first_mode is not None:
        modes = (first_mode,)
    else:
        modes = (nearest, up, up, down, down, up | down, nearest) * 2
    # Even and odd lower mantissas and both signs distinguish all four modes.
    # The odd count leaves one scalar item in the last worker's chunk.
    odd = np.nextafter(1.0, 2.0)
    a = np.resize([1.0, -1.0, odd, -odd], 65537)
    b = np.resize([2.0**-53, -(2.0**-53)], a.shape)
    x, y = nv.array(a), nv.array(b)
    outputs = [nv.full(a.shape, 0.0) for _ in modes]
    warm = nv.full(a.shape, 0.0)
    # Use an exact, shorter wake-up on Linux x86-64. A serial 65,537-item
    # add can outlast the entire worker spin window there.
    if platform.machine() == "x86_64":
        wake_input = nv.full(32768, 1.0)
        wake_output = nv.empty(32768)
    else:
        wake_input = wake_output = None
    rows = []
    try:
        for _ in range(8 if first_mode is not None else 9):
            nv.add(x, y, out=warm)
        for mode, out in zip(modes, outputs, strict=True):
            if first_mode is None:
                # Wake a sleeping team after the desktop scheduler cooldown.
                time.sleep(0.012)
                if wake_input is not None:
                    nv.add(wake_input, wake_input, out=wake_output)
                else:
                    nv.add(x, y, out=warm)
            assert change(mode) == 0
            if trace:
                _core._audit_reset()
                _core._trace_start()
            result = nv.add(x, y, out=out)
            row = dict(mode=mode, status="passed")
            if trace:
                row["markers"] = _core._trace_end()
                _, row["work"] = _core._audit_counts()
            assert result is out and get() == mode
            rows.append(row)
    finally:
        assert change(nearest) == 0 and get() == nearest

    for row, out in zip(rows, outputs, strict=True):
        ref = a.copy()
        if row["mode"] == up:
            ref[::2] = np.nextafter(a[::2], 2.0)
        elif row["mode"] == down:
            ref[1::2] = np.nextafter(a[1::2], -2.0)
        elif row["mode"] == nearest:
            ref[2::4] = np.nextafter(odd, 2.0)
            ref[3::4] = np.nextafter(-odd, -2.0)
        np.testing.assert_array_equal(np.asarray(out), ref, strict=True)
        row["bytes"] = sha256(np.asarray(out).tobytes()).hexdigest()
    np.testing.assert_array_equal(np.asarray(x), a, strict=True)
    np.testing.assert_array_equal(np.asarray(y), b, strict=True)
    return dict(
        binary=sha256(binary.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        records=rows,
    )


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Rounding checks require assertions")
    if sys.argv[1] == "--first":
        print(json.dumps(collect(int(sys.argv[2]))))
        sys.exit(0)
    if sys.platform == "win32":
        # Windows starts workers at default rounding. Measure the ninth
        # request in each interpreter before a cold worker can go to sleep.
        batches = [
            json.loads(subprocess.check_output(
                [sys.executable, "-B", "-P", __file__, "--first", str(mode)]
            ))
            for mode in (0, 512, 256, 768) * 2
        ]
        data = batches[0]
        assert all(item["binary"] == data["binary"] for item in batches)
        data["records"] = [item["records"][0] for item in batches]
    else:
        data = collect()
    Path(sys.argv[1]).write_bytes(gzip.compress(json.dumps(data).encode(), mtime=0))
    print(data["binary"], len(data["records"]), "passed")
