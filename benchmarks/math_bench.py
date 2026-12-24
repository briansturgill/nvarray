"""Measure scalar and opt-in vector transcendental math on native builds.

Run on each host with python -m benchmarks.math_bench measure HOST.json.
Combine those files with python -m benchmarks.math_bench combine HOST*.json.
"""

import argparse
import hashlib
import json
import math
import platform
import statistics
import warnings
from datetime import datetime
from functools import partial
from pathlib import Path
from timeit import Timer

import numpy as np

import nvarray as nv
from nvarray import _core

ROOT = Path(__file__).resolve().parents[1]
REPORT = Path(__file__).with_name("MATH_BENCH.md")
OPERATIONS = (
    "sin", "cos", "tan", "arcsin", "arccos", "arctan", "arctan2",
    "sinh", "arcsinh", "exp", "expm1", "log", "log1p", "log2", "log10", "power",
)
SIZES = (3, 1024, 32768)
PERIODIC_POWER = "power (period 32)"
FULL_ARCCOS = "arccos (−1 to 1)"
CASES = (*OPERATIONS, PERIODIC_POWER, FULL_ARCCOS)
ROUNDS = 9
RTOL = 1e-12
ATOL = 2e-15


def source_digest():
    """Identify the native source independently of checkout line endings."""
    digest = hashlib.sha256()
    sources = sorted(
        path for path in (ROOT / "nvarray").iterdir()
        if path.suffix in (".py", ".pyx", ".pxi", ".h")
    )
    for path in (*sources, ROOT / "setup.py"):
        digest.update(path.relative_to(ROOT).as_posix().encode())
        digest.update(b"\0")
        digest.update(path.read_text(encoding="utf-8").encode())
        digest.update(b"\0")
    return digest.hexdigest()


def inputs_for(name, size, *, periodic=False):
    """Use interior finite values supported by the vector-domain guards."""
    length = 32 if periodic else size
    values = np.linspace(0.01, 0.99, length)
    if name == "power":
        inputs = (values + 0.25, np.linspace(0.17, 1.75, length))
    elif name == "arctan2":
        inputs = (values, np.linspace(0.99, 0.17, length))
    else:
        inputs = (values,)
    if periodic:
        return tuple(np.resize(values, size) for values in inputs)
    return inputs


def bits(values):
    return values.view(np.uint64)


def result_in_mode(call, enabled):
    nv.set_vector_math(enabled)
    assert nv.get_vector_math() is enabled
    return np.asarray(call()).copy()


def check_results(scalar, vector):
    np.testing.assert_allclose(vector, scalar, rtol=RTOL, atol=ATOL, equal_nan=True)


def validate_layouts():
    """Check odd tails, reversed and stepped input, output reuse and fallback."""
    checked = 0
    changed_layouts = {name: [] for name in ("packed", "reversed", "stepped", "strided output")}
    for name in OPERATIONS:
        values = inputs_for(name, 1025)
        function = getattr(nv, name)
        for exceptional in (False, True):
            data = tuple(array.copy() for array in values)
            if exceptional:
                data[0][127] = np.nan
                data[0][512] = np.inf
                data[0][-1] = -1.5
            packed = tuple(nv.array(array) for array in data)
            stepped = tuple(nv.array(np.repeat(array, 2))[::2] for array in data)
            cases = (
                (packed, None, False),
                (tuple(array[::-1] for array in packed), None, True),
                (stepped, None, False),
                (packed, nv.empty(2050)[::2], False),
            )
            with warnings.catch_warnings():
                # The exceptional controls deliberately enter domain fallbacks.
                warnings.simplefilter("ignore", RuntimeWarning)
                reference = result_in_mode(partial(function, *packed), False)
                for layout, (args, out, reverse) in zip(changed_layouts, cases):
                    call = partial(function, *args, out=out)
                    scalar = result_in_mode(call, False)
                    expected = reference[::-1] if reverse else reference
                    np.testing.assert_array_equal(bits(scalar), bits(expected))
                    vector = result_in_mode(call, True)
                    check_results(scalar, vector)
                    np.testing.assert_array_equal(bits(result_in_mode(call, True)), bits(vector))
                    if not exceptional and np.any(bits(scalar) != bits(vector)):
                        changed_layouts[layout].append(name)
                    checked += 1
    return checked, changed_layouts


def time_modes(call):
    """Alternate equal-length timing batches with the switch outside the timer."""
    timer = Timer(call)
    pilot = []
    for enabled in (False, True):
        nv.set_vector_math(enabled)
        call()
        pilot.append(timer.timeit(number=5) / 5)
    iterations = max(3, min(3000, int(0.003 / max(pilot))))
    samples = ([], [])
    for round_index in range(ROUNDS):
        for index in (round_index % 2, 1 - round_index % 2):
            nv.set_vector_math(bool(index))
            call()
            samples[index].append(timer.timeit(number=iterations) * 1e9 / iterations)
    return tuple(statistics.median(mode) for mode in samples)


def measure():
    """Collect one host's paired timings and correctness observations."""
    if _core._common_kernels:
        raise RuntimeError("the vector math benchmark requires a native build")
    previous = nv.get_vector_math()
    started = datetime.now().astimezone().isoformat(timespec="seconds")
    rows = []
    try:
        layouts_checked, changed_layouts = validate_layouts()
        for size in SIZES:
            for label in CASES:
                periodic = label == PERIODIC_POWER
                if size < 32 and (periodic or label == FULL_ARCCOS):
                    continue
                if label == FULL_ARCCOS:
                    function, args = nv.arccos, (nv.linspace(-1.0, 1.0, size),)
                else:
                    name = "power" if periodic else label
                    function = getattr(nv, name)
                    args = tuple(nv.array(values) for values in inputs_for(name, size, periodic=periodic))
                for reuse in (False, True):
                    out = nv.empty(size) if reuse else None
                    call = partial(function, *args, out=out)
                    scalar = result_in_mode(call, False)
                    vector = result_in_mode(call, True)
                    check_results(scalar, vector)
                    np.testing.assert_array_equal(bits(result_in_mode(call, True)), bits(vector))
                    np.testing.assert_array_equal(bits(result_in_mode(call, False)), bits(scalar))
                    if reuse:
                        assert call() is out
                    a, b = bits(scalar), bits(vector)
                    scalar_ns, vector_ns = time_modes(call)
                    rows.append({
                        "operation": label,
                        "size": size,
                        "reuse": reuse,
                        "scalar_ns": scalar_ns,
                        "vector_ns": vector_ns,
                        "changed_bits": int(np.count_nonzero(a != b)),
                        "max_ulp": int(np.max(np.maximum(a, b) - np.minimum(a, b))),
                    })
    finally:
        nv.set_vector_math(previous)
    assert nv.get_vector_math() is previous
    return {
        "host": platform.node(),
        "system": platform.system(),
        "machine": platform.machine(),
        "wsl": "microsoft" in platform.release().lower(),
        "python": platform.python_version(),
        "numpy": np.__version__,
        "source_digest": source_digest(),
        "started": started,
        "rounds": ROUNDS,
        "layout_checks": layouts_checked,
        "changed_layouts": changed_layouts,
        "rows": rows,
    }


def host_label(report):
    host = report["host"].split(".")[0]
    if host.islower():
        host = host.capitalize()
    system = "macOS" if report["system"] == "Darwin" else report["system"]
    if report.get("wsl"):
        system = "WSL"
    return f"{host} {system}"


def case_key(row):
    return row["operation"], row["size"], row["reuse"]


def render(reports):
    """Combine identical fixtures into cross-host Markdown tables."""
    reports = sorted(reports, key=lambda r: (r["system"], r["machine"].lower(), r["host"].lower()))
    labels = [host_label(report) for report in reports]
    if len(set(labels)) != len(labels):
        raise ValueError("each host and operating system must occur once")
    if len({report["source_digest"] for report in reports}) != 1:
        raise ValueError("reports must use the same native source")
    keyed = [{case_key(row): row for row in report["rows"]} for report in reports]
    if not keyed or any(set(rows) != set(keyed[0]) for rows in keyed):
        raise ValueError("reports must contain identical fixtures")
    for report, rows in zip(reports, keyed):
        if len(rows) != len(report["rows"]) or report["rounds"] != ROUNDS:
            raise ValueError("reports must contain unique cases and consistent rounds")

    dates = sorted({report["started"][:10] for report in reports})
    lines = [
        "# Vector math benchmark",
        "",
        f"**{len(reports)} environments** · **{len(keyed[0])} comparisons per environment**",
        "",
        f"Measurement dates: {', '.join(dates)}",
        "",
        "Scalar math is the default. Each timing cell shows scalar → vector microseconds per call "
        "and the scalar/vector speed ratio. Above 1× means vector mode is faster.",
        "",
        f"Timings are medians of {ROUNDS} alternating paired batches; the mode is switched "
        "before each batch. Most inputs are distinct float64 values inside the supported "
        "domain. A second arccos fixture spans the closed interval [−1, 1] to test "
        "fallback near zero and both endpoints. The periodic power fixture repeats 32 argument "
        "pairs to also measure the periodic paths, which can reuse scalar power results. "
        "Reused outputs are preallocated and disjoint.",
        "",
        "Native builds can also use scalar fallbacks for unsupported operations, domains, "
        "layouts, or CPU features. Exact scalar result caches can accelerate either mode.",
        "",
        f"All results agreed with scalar mode within relative tolerance {RTOL:g} and "
        f"absolute tolerance {ATOL:g}; repeated evaluations matched bitwise in each mode. "
        "The odd-length layout checks include exceptional inputs, reversed and stepped views, "
        "and strided output reuse.",
        "",
        f"Native source SHA-256: `{reports[0]['source_digest']}`",
        "",
        "## Environment and verification",
        "",
        "| Host | OS / architecture | Python | NumPy | Layout checks | Cases with bit differences | Distinct operations with bit differences | Max ULP difference |",
        "| --- | --- | --- | --- | ---: | ---: | ---: | ---: |",
    ]
    for label, report in zip(labels, reports):
        rows = report["rows"]
        changed = sum(row["changed_bits"] != 0 for row in rows)
        maximum = max(row["max_ulp"] for row in rows)
        changed_operations = {row["operation"] for row in rows if row["changed_bits"] and row["operation"] in OPERATIONS}
        missing = [name for name in OPERATIONS if name not in changed_operations]
        coverage = f"{len(changed_operations)}/{len(OPERATIONS)}"
        if missing:
            coverage += f" (unchanged: {', '.join(missing)})"
        lines.append(
            f"| {label} | {report['system']} {report['machine']} | "
            f"{report['python']} | {report['numpy']} | {report['layout_checks']} | "
            f"{changed}/{len(rows)} | {coverage} | {maximum} |"
        )

    lines.extend(("", "## Layout coverage", "",
                  "Number of distinct-input operations (out of 16) producing different bits with "
                  "vector math enabled on a 1,025-element ordinary-domain fixture. A zero count "
                  "can reflect scalar fallback or numerically identical vector results.", "",
                  "| Host | Packed | Reversed | Stepped | Strided output |",
                  "| --- | ---: | ---: | ---: | ---: |"))
    for label, report in zip(labels, reports):
        counts = [str(len(report["changed_layouts"][layout])) for layout in
                  ("packed", "reversed", "stepped", "strided output")]
        lines.append(f"| {label} | " + " | ".join(counts) + " |")

    lines.extend(("", "## Speedup summary", "",
                  "Geometric mean speedup for the 16 distinct-input operations with 1,024 elements "
                  "and reused output.", "",
                  "| Host | Scalar (µs) | Vector (µs) | Geometric mean speedup | Operations at least 2× |",
                  "| --- | ---: | ---: | ---: | ---: |"))
    for label, rows in zip(labels, keyed):
        cases = [rows[(operation, 1024, True)] for operation in OPERATIONS]
        ratios = [row["scalar_ns"] / row["vector_ns"] for row in cases]
        scalar_us = statistics.geometric_mean(row["scalar_ns"] for row in cases) / 1000
        vector_us = statistics.geometric_mean(row["vector_ns"] for row in cases) / 1000
        lines.append(f"| {label} | {scalar_us:.3f} | {vector_us:.3f} | "
                     f"{statistics.geometric_mean(ratios):.2f}× | "
                     f"{sum(ratio >= 2 for ratio in ratios)}/{len(ratios)} |")

    header = "| Operation | " + " | ".join(labels) + " |"
    separator = "| --- | " + " | ".join("---:" for _ in labels) + " |"
    for size in SIZES:
        for reuse in (False, True):
            label = "output reuse" if reuse else "allocation"
            lines.extend(("", f"## {size:,} elements — {label}", "", header, separator))
            for operation in CASES:
                key = (operation, size, reuse)
                if key not in keyed[0]:
                    continue
                cells = []
                for rows in keyed:
                    row = rows[key]
                    a, b = row["scalar_ns"], row["vector_ns"]
                    cells.append(f"{a/1000:.3f} → {b/1000:.3f} ({a/b:.2f}×)")
                lines.append(f"| {operation} | " + " | ".join(cells) + " |")

    lines.extend(("", "## Output bit differences, 1,024 elements", "",
                  "Counts compare vector-on and scalar-off allocating results. "
                  "The same bits can also result from an eligible vector implementation.", "",
                  header, separator))
    for operation in CASES:
        if (operation, 1024, False) not in keyed[0]:
            continue
        cells = [str(rows[(operation, 1024, False)]["changed_bits"]) for rows in keyed]
        lines.append(f"| {operation} | " + " | ".join(cells) + " |")
    lines.extend(("", "## Reproduce", "",
                  "Run `python -m benchmarks.math_bench measure HOST.json` on each native build.",
                  "Then run `python -m benchmarks.math_bench combine HOST*.json` from the checkout.", ""))
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    collect = commands.add_parser("measure", help="Measure the current native build")
    collect.add_argument("output", type=Path)
    combine = commands.add_parser("combine", help="Combine host measurement files")
    combine.add_argument("reports", type=Path, nargs="+")
    combine.add_argument("--output", type=Path, default=REPORT)
    args = parser.parse_args()
    if args.command == "measure":
        result = measure()
        args.output.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    else:
        reports = [json.loads(path.read_text(encoding="utf-8-sig")) for path in args.reports]
        args.output.write_text(render(reports), encoding="utf-8")
    print(f"Wrote {args.output}")


if __name__ == "__main__":
    main()
