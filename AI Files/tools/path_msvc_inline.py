"""Profile MSVC with normal inlining and the target-specific common driver."""

import argparse
import os
from pathlib import Path
import runpy
import shutil
import subprocess
import sys

from msvc_pgo_inventory import inventory

ROOT = Path(__file__).resolve().parents[2]
AUDIT = Path(__file__).with_name("vectorization_audit.py")


def run(checkout, pgomgr, undname, common=False):
    checkout.mkdir(parents=True)
    ignore = shutil.ignore_patterns("__pycache__", "*.so", "*.pyd", "_core.cpp")
    for name in ("nvarray", "tests", "benchmarks", "AI Files"):
        shutil.copytree(ROOT / name, checkout / name, ignore=ignore)
    for name in ("setup.py", "pyproject.toml", "README.md", "AGENTS.md", "NUMPY_DIFFERENCES.md"):
        shutil.copy2(ROOT / name, checkout / name)
    runpy.run_path(str(AUDIT))["instrument"](checkout)

    destination = checkout / "native-coverage"
    destination.mkdir()
    pgd = destination / "nvarray.pgd"
    environment = {
        **os.environ,
        "PYTHONPATH": str(checkout),
        "OPENBLAS_NUM_THREADS": "1",
        "OMP_NUM_THREADS": "1",
        "_CL_": "/O2 /Ob2 /GL /Zi" + (" /DNVARRAY_COMMON_KERNELS" if common else ""),
        "_LINK_": f'/LTCG /GENPROFILE:COUNTER64,EXACT /PGD:"{pgd}" /OPT:NOREF /OPT:NOICF',
    }
    with (checkout / "build.log").open("w") as log:
        subprocess.run(
            [sys.executable, "setup.py", "build_ext", "--inplace"],
            cwd=checkout, env=environment, stdout=log, stderr=subprocess.STDOUT,
            check=True,
        )
    shutil.copy2(pgomgr.with_name("pgort140.dll"), checkout / "nvarray")
    with (checkout / "audit-run.log").open("w") as log:
        status = subprocess.call(
            [sys.executable, str(AUDIT.with_name("path_common.py") if common else AUDIT), str(checkout), "--run"],
            cwd=checkout, env=environment, stdout=log, stderr=subprocess.STDOUT,
        )
    profiles = sorted((checkout / "nvarray").glob("*.pgc"))
    if not profiles:
        raise RuntimeError("MSVC PGO generated no execution profiles")
    merge_log = destination / "merge.log"
    with merge_log.open("w") as log:
        subprocess.run(
            [str(pgomgr), "/merge", *map(str, profiles), str(pgd)],
            cwd=checkout, stdout=log, stderr=subprocess.STDOUT, check=True,
        )
    merge_output = merge_log.read_text(errors="replace")
    if "0.0% of the counts were dropped due to overflow" not in merge_output:
        raise RuntimeError(f"Verify the PGO merge in {merge_log}")
    report = destination / "pgomgr-detail.txt"
    with report.open("w") as log:
        subprocess.run(
            [str(pgomgr), "/summary", "/detail", "/unique", str(pgd)],
            cwd=checkout, stdout=log, stderr=subprocess.STDOUT, check=True,
        )
    if undname:
        inventory(report, destination / "native-functions.csv", undname)
    return status


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--pgomgr", type=Path, required=True)
    parser.add_argument("--undname", default="llvm-undname")
    parser.add_argument("--common", action="store_true")
    args = parser.parse_args()
    raise SystemExit(run(args.directory.resolve(), args.pgomgr.resolve(), args.undname, args.common))
