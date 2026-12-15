"""Stage a portable build beside the native candidate."""

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path, help="fresh directory beside the checkout")
    args = parser.parse_args()
    source = Path.cwd().resolve()
    destination = args.destination.resolve()
    if not (source / "nvarray" / "_probe_transcendental.c").is_file():
        parser.error("run from the root of the shared transcendental checkout")
    if destination.parent != source.parent or destination.exists():
        parser.error("the destination must be a fresh sibling of the checkout")

    ignored = shutil.ignore_patterns(
        "__pycache__", ".pytest_cache", ".benchmarks", "*.pyc", "*.so", "*.pyd", "_core.cpp",
        "CURRENT_BENCHMARK_*.md", "COMMMON_FULL_BENCHMARK_*.md",
    )
    destination.mkdir()
    for part in ("nvarray", "tests", "benchmarks", "AI Files"):
        shutil.copytree(source / part, destination / part, ignore=ignored)
    for name in ("setup.py", "pyproject.toml", "README.md", "LICENSE", "NUMPY_DIFFERENCES.md", "qh_data.csv"):
        shutil.copy2(source / name, destination)

    env = os.environ.copy()
    env["NVARRAY_COMMON_KERNELS"] = "1"
    subprocess.run([sys.executable, "setup.py", "build_ext", "--inplace"],
                   cwd=destination, env=env, check=True)
    print(f"Portable build built in {destination}")


if __name__ == "__main__":
    main()
