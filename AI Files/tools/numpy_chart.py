"""Replay both callables of each chart fixture once and compare returned array layouts.

Run in a dedicated process with the release extension and its saved raw measurements.
"""

import argparse
import csv
import tempfile
from collections import Counter
import gzip
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path.cwd()))
from path_chart import Trace, identity, digest, nv, np, full, _core


def describe(value, path="result"):
    if isinstance(value, (np.ndarray, nv.nvarray)):
        a = np.asarray(value)
        yield dict(
            path=path,
            shape=list(a.shape),
            dtype=str(a.dtype),
            strides=list(value.strides),
            writable=bool(a.flags.writeable),
        )
    elif isinstance(value, (list, tuple)):
        for i, v in enumerate(value):
            if isinstance(v, (np.ndarray, nv.nvarray, list, tuple)):
                yield from describe(v, f"{path}[{i}]")


def key(row):
    return row["fullname"].split("[")[0], json.dumps(
        {k: v for k, v in row["params"].items() if k != "backend"}, sort_keys=True
    )


class Chart(Trace):
    def __init__(self, rows):
        self.pytest_rows = {identity(r): r for r in rows if "param" in r}
        super().__init__(set(self.pytest_rows))
        self.results = {}

    def observe(self, row, result):
        label = key(row), row["params"]["backend"]
        if label in self.results:
            raise ValueError(f"repeated fixture {label}")
        self.results[label] = list(describe(result))
        return result

    def call(self, operation, *args, **kwargs):
        if self.node in self.pytest_rows:
            return self.observe(self.pytest_rows[self.node], operation(*args, **kwargs))
        # Trace recreates temporary cases without timing subprocesses.
        return operation(*args, **kwargs)

    def pair(self, numpy_run, native_run, fullname, params, **_):
        for name, run in (("numpy", numpy_run), ("nvarray", native_run)):
            self.observe(
                dict(fullname=fullname, params=dict(params, backend=name)), run()
            )
        return []

    def run(self):
        original = full.temporary_case

        def temporary(name, size, module):
            operation = original(name, size, module)
            row = dict(
                fullname="tests/test_full_benchmark.py::test_full_operation_benchmark",
                params=dict(name=name, size=size, backend=module.__name__),
            )
            return lambda: self.observe(row, operation())

        full.temporary_case = temporary
        status = super().run()
        if status or self.nodes - self.passed:
            raise RuntimeError(
                f"chart replay failed {status} missing {sorted(self.nodes-self.passed)[:3]}"
            )


def mismatches(a, b):
    if len(a) != len(b):
        return ["count"]
    problems = set()
    for x, y in zip(a, b):
        for field in ("shape", "dtype", "path", "writable"):
            if x[field] != y[field]:
                problems.add(field)
        if (
            x["strides"] != y["strides"]
            and x["shape"] == y["shape"]
            and x["dtype"] == y["dtype"]
        ):
            live = 0 not in x["shape"] and any(
                d > 1 and i != j
                for d, i, j in zip(x["shape"], x["strides"], y["strides"])
            )
            problems.add("strides" if live else "unused strides")
    return sorted(problems)


def labels(rows):
    """Match the chart's stable sort, then verify both exact timings on every join."""
    batch = {}
    for row in rows:
        batch.setdefault(key(row), {})[row["params"]["backend"]] = (
            row["stats"]["median"]
            * 1e9
            / row.get("extra_info", {}).get("calls_per_round", 1)
        )
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "chart.csv"
        full.chart(dict(benchmarks=rows), csv_path=path)
        with path.open(encoding="utf-8-sig", newline="") as f:
            measured = [r for r in csv.DictReader(f) if r["numpy_ns"]]
    paired = [k for k in batch if "numpy" in batch[k]]
    paired.sort(key=lambda k: batch[k]["nvarray"] / batch[k]["numpy"], reverse=True)
    result = {}
    for slot, row in zip(paired, measured, strict=True):
        if any(float(row[name + "_ns"]) != time for name, time in batch[slot].items()):
            raise ValueError(f"chart join failed {slot}")
        result[slot] = dict(
            operation=row["operation"],
            inputs=row["inputs"],
            ratio=float(row["numpy_over_nvarray"]),
            output_reuse=row["output_reuse"] == "True",
        )
    return result


def regressions(saved, current):
    """Keep all named fixtures and flag even one new storage difference."""

    def index(rows):
        table = {(r["operation"], r["inputs"]): r for r in rows}
        if len(table) != len(rows):
            raise ValueError("duplicate benchmark names")
        return table

    before, after = index(saved), index(current)
    for label in sorted(before.keys() - after.keys()):
        yield label, "missing"
    for label, row in after.items():
        old = before.get(label)
        if old and old["output_reuse"] != row["output_reuse"]:
            yield label, "output mode changed"
        if old and old["nvarray"] and not row["nvarray"]:
            yield label, "array result disappeared"
        if row["issues"] and (
            not old or any(row[k] != old[k] for k in ("numpy", "nvarray", "issues"))
        ):
            yield label, row["issues"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("samples", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument(
        "--check", type=Path, help="earlier layout report for this host"
    )
    options = parser.parse_args()
    if options.check and options.check.resolve() == options.output.resolve():
        parser.error("choose a different file for the new results")
    data = json.loads(gzip.decompress(options.samples.read_bytes()))
    sha = digest(Path(_core.__file__))
    if sha != data["build"]["sha256"] or np.__version__ != data["build"]["numpy"]:
        parser.error("the installed extension or NumPy does not match the samples")
    trace = Chart(data["rows"])
    trace.run()
    required = {(key(r), r["params"]["backend"]) for r in data["rows"]}
    if len(required) != len(data["rows"]) or required != trace.results.keys():
        raise ValueError(
            f"fixture set differs {list(required^trace.results.keys())[:2]}"
        )
    names = labels(data["rows"])
    records = []
    for fixture, params in sorted(k for k, backend in required if backend == "numpy"):
        expected, actual = (
            trace.results[(fixture, params), b] for b in ("numpy", "nvarray")
        )
        records.append(
            dict(
                **names[fixture, params],
                fixture=fixture,
                params=json.loads(params),
                numpy=expected,
                nvarray=actual,
                issues=mismatches(actual, expected),
            )
        )
    report = dict(
        binary=sha,
        script=digest(Path(__file__)),
        samples=digest(options.samples),
        records=records,
    )
    options.output.write_bytes(
        gzip.compress(json.dumps(report, separators=(",", ":")).encode(), mtime=0)
    )
    print(
        len(required),
        len(records),
        sum(bool(r["numpy"] or r["nvarray"]) for r in records),
        Counter(tuple(r["issues"]) for r in records),
    )
    if options.check:
        saved = json.loads(gzip.decompress(options.check.read_bytes()))
        issues = list(regressions(saved["records"], records))
        if issues:
            raise SystemExit(
                f"{len(issues)} differences requiring review, first five {issues[:5]}"
            )


if __name__ == "__main__":
    main()
