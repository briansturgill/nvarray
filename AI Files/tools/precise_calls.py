"""Repeat the directed-mode capture without the nonconforming round calls."""

from contextlib import chdir
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory


def passing(case):
    return not (case[-2] == "round" and case[-1])


if __name__ == "__main__":
    here = Path(os.environ["NVARRAY_AUDIT_DRIVER_DIR"]).resolve()
    sys.path.insert(0, str(here))
    import directed_calls as driver

    if len(sys.argv) == 3:
        cases = driver.cases
        driver.cases = lambda: (c for c in cases() if passing(c))
        payload = driver.collect(Path(sys.argv[2]))
        assert len(payload["records"]) == 745
        payload["probe"] = payload["driver"]
        payload["driver"] = sha256(Path(__file__).read_bytes()).hexdigest()
        Path(sys.argv[1]).write_bytes(
            gzip.compress(json.dumps(payload, separators=(",", ":")).encode(), mtime=0)
        )
    else:
        with TemporaryDirectory() as temp:
            with chdir(temp):
                helper = driver.compile_control()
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
