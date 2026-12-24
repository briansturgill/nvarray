"""Read only the extrema definition and coverage objects from the Linux profile binaries."""

from pathlib import Path
import hashlib
import json
import subprocess
import sys


def symbols(root):
    report = {}
    for mode in ("native", "common"):
        (path,) = (Path(root) / mode / "nvarray").glob("_core.*.so")
        with path.open("rb") as stream:
            binary = hashlib.file_digest(stream, "sha256").hexdigest()
        rows = subprocess.check_output(
            ["nm", "-S", "--defined-only", str(path)], text=True
        )
        names = [
            line.split() for line in rows.splitlines() if "quiet_extreme_bits" in line
        ]
        report[mode] = dict(binary=binary, symbols=names)
    return report


if __name__ == "__main__":
    print(json.dumps(symbols(sys.argv[1]), sort_keys=True))
