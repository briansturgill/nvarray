"""Repeat power losses and retain raw timings for the allocator workloads."""
import argparse
import csv
import gzip
import hashlib
import json
from pathlib import Path
from statistics import median

import numpy as np
import nvarray as nv

from benchmarks.audit_build import build_record
from benchmarks.full_benchmark import _paired_benchmark_rows
from benchmarks.temporary_arrays import CASES, SIZES, case
from benchmarks.vectorization_audit import measure_case


def sweep_path(source, group):
    """Read current per-host sweeps, retaining support for the earlier stage layout."""
    host, stage, _ = source.name.partition("-release4-")
    name = f"{host}-sweep4-{group}.csv" if stage else f"{group}.csv"
    return source.with_name(name)


def measure(source):
    with gzip.open(source, "rt") as stream:
        release = json.load(stream)["build"]
    if build_record() != release or release["common"]:
        raise RuntimeError("Wrong release checkout or extension")
    repeats = []
    for group in ("sweep", "extra", "irregular", "shape"):
        path = sweep_path(source, group)
        with path.open(encoding="utf-8-sig", newline="") as stream:
            for row in csv.DictReader(stream):
                if row["operation"] != "power" or float(row["ratio"]) >= 1:
                    continue
                params = ("power", int(row["rows"]), int(row["width"]), row["layout"], row["mode"])
                samples = [measure_case(*params, float(row["target"])) for _ in range(3)]
                numpy = median(r["numpy_ns"] for r in samples)
                native = median(r["native_ns"] for r in samples)
                repeats.append(dict(group=group, params=params, samples=samples,
                                    numpy_ns=numpy, native_ns=native, ratio=numpy / native))
    print(f"Repeated {len(repeats)} power losses", flush=True)
    temporary = []
    for name in CASES:
        for n in SIZES:
            functions = [case(name, n, mod) for mod in (np, nv)]
            np.testing.assert_allclose(functions[0](), functions[1](), atol=1e-12, rtol=0)
            temporary.extend(_paired_benchmark_rows(*functions, "temporary_arrays",
                             dict(name=name, size=n), iterations=3 if name == "temporary.weave" else 100))
    return dict(build=release, power=repeats, temporary=temporary,
                script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("samples", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    records = measure(args.samples)
    with gzip.open(args.output, "wt") as stream:
        json.dump(records, stream)
