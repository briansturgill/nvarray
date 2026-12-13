"""Stage a common transcendental profile beside the native candidate."""

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys
import sysconfig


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

    platform_code = destination / "nvarray" / "_platform.pxi"
    code = platform_code.read_text(encoding="utf-8")
    for guard in (
        "#if defined(__linux__) && defined(__GLIBC__) && NVARRAY_X64_SSE2 &&",
        "#if TARGET_OS_OSX && (defined(__x86_64__) || defined(__aarch64__)) &&",
    ):
        if code.count(guard) != 1:
            raise ValueError(f"system math guard changed in {platform_code}")
        code = code.replace(guard, guard.replace("#if ", "#if !defined(NVARRAY_COMMON_KERNELS) && "))
    platform_code.write_text(code, encoding="utf-8")

    env = os.environ.copy()
    if sys.platform == "win32":
        env["_CL_"] = env.get("_CL_", "") + " /DNVARRAY_COMMON_KERNELS"
    else:
        flags = env.get("CXXFLAGS", sysconfig.get_config_var("CFLAGS") or "")
        env["CXXFLAGS"] = flags + " -U__ARM_NEON -DNVARRAY_COMMON_KERNELS"
    subprocess.run([sys.executable, "setup.py", "build_ext", "--inplace"],
                   cwd=destination, env=env, check=True)
    print(f"Common transcendental profile built in {destination}")


if __name__ == "__main__":
    main()
