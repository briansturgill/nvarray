"""Repeat the exact matrix fixtures with flush-to-zero enabled for the measured thread."""

import ctypes
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def capture(target, helper):
    import matrix_calls

    lib = ctypes.CDLL(str(helper))
    old = lib.current_flush()
    assert lib.enter_mode(1) == 1
    try:
        assert lib.current_flush() == 1
        data = matrix_calls.collect()
        assert lib.current_flush() == 1
        data.update(
            flush=1,
            driver=digest(Path(__file__)),
            helper=digest(helper),
            control=digest(helper.with_name("frontier_control.c")),
        )
    finally:
        assert lib.leave_mode() == 0 and lib.current_flush() == old
    target.write_bytes(
        gzip.compress(json.dumps(data, separators=(",", ":")).encode(), mtime=0)
    )
    print(data["binary"], len(data["records"]), "flushed matrix controls")


if __name__ == "__main__":
    import shutil
    from contextlib import chdir

    path = Path(__file__).resolve()
    root = Path(os.environ.get("NVARRAY_AUDIT_DRIVER_DIR", path.parent)).resolve()
    sys.path.insert(0, str(root))
    if len(sys.argv) == 3:
        capture(Path(sys.argv[1]), Path(sys.argv[2]))
    else:
        from frontier_calls import compile_control

        with TemporaryDirectory() as temp:
            helper = Path(temp) / ("control.dll" if os.name == "nt" else "control.so")
            shutil.copyfile(
                root / "frontier_control.c", helper.with_name("frontier_control.c")
            )
            with chdir(temp):
                compile_control()
            subprocess.run(
                [sys.executable, "-BP", str(path), sys.argv[1], str(helper)], check=True
            )
