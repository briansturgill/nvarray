"""Replay the December contour checks with their original source files."""

import argparse
from hashlib import sha256
import os
from pathlib import Path
import subprocess
import sys
import tarfile
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[2]
AUDIT = Path("AI Files/vectorization-audit")
ARCHIVE = ROOT / AUDIT / "contour-1223-source.tar.gz"
DIGEST = "0f78199db9e0972c4b1c9f43e70b35dadb27a613dbbcbff727b37879a3006973"
CHECKS = {
    "contour": "path_contour_review.py",
    "supplement": "frontier_review.py",
    "compiler": "compiler_replay.py",
    "routes": "route_review.py",
    "templates": "template_review.py",
}


def restore(target):
    if sha256(ARCHIVE.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("Changed contour snapshot")
    with tarfile.open(ARCHIVE, "r:gz") as archive:
        archive.extractall(target, filter="data")
    (target / AUDIT).mkdir()
    for folder in (
        "path-coverage",
        "contour-1223",
        "frontier-1223",
        "compiler-1223",
        "routes-1223",
    ):
        (target / AUDIT / folder).symlink_to(
            ROOT / AUDIT / folder, target_is_directory=True
        )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("check", choices=[*CHECKS, "tests"])
    parser.add_argument("--raw", type=Path, default=ROOT / "build/audit-frontier-1223")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    with TemporaryDirectory(prefix="contour-1223-") as name:
        path = Path(name)
        restore(path)
        env = dict(os.environ, PYTHONPATH=str(path), PYTHONDONTWRITEBYTECODE="1")
        if args.check == "tests":
            if args.strict:
                parser.error("Use --strict with a coverage review")
            command = ["-m", "pytest", "-q", "AI Files/tools", "-p", "no:cacheprovider"]
        else:
            command = [str(Path("AI Files/tools") / CHECKS[args.check])]
            if args.check in ("compiler", "templates"):
                command.extend(["--raw", str(args.raw.resolve())])
            if args.strict:
                command.append("--strict")
        return subprocess.call([sys.executable, "-B", *command], cwd=path, env=env)


if __name__ == "__main__":
    raise SystemExit(main())
