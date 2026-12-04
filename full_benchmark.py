"""Run the full comparison and write the chart to Downloads."""

import json
import math
import os
import subprocess
import sys
import tempfile
from collections import defaultdict
from datetime import datetime
from pathlib import Path

import nvarray as qa


ROOT = Path(__file__).resolve().parent
REPORT = Path.home() / "Downloads" / "nvarray_full_benchmark.md"
VECTOR_OPERATIONS = {
    "abs": "absolute value",
    "absolute": "absolute value",
    "negative": "negation",
    "neg": "negation",
    "positive": "unary plus",
    "pos": "unary plus",
    "add": "addition",
    "subtract": "subtraction",
    "sub": "subtraction",
    "multiply": "component-wise multiplication",
    "mul": "component-wise multiplication",
    "divide": "component-wise division",
    "div": "component-wise division",
    "true_divide": "true division",
    "cross": "cross product",
    "distance": "distance",
    "dot": "dot product",
    "length": "length (norm)",
    "linalg.norm": "length (norm)",
    "matmul": "matrix multiplication",
    "normalize": "normalization",
    "squared_distance": "squared distance",
    "squaredDistance": "squared distance",
    "squared_length": "squared length",
    "squaredLength": "squared length",
}


def chart(data):
    groups = defaultdict(dict)
    for benchmark in data["benchmarks"]:
        params = benchmark["params"]
        backend = params["backend"]
        if benchmark["fullname"].startswith("tests/test_benchmark.py::test_linear_math_tuple_comparison"):
            operation = VECTOR_OPERATIONS[params["name"]]
            key = (
                f'{params["dimension"]}D vector {operation}',
                f'{params["row_mode"]} row, tuple as {params["tuple_side"]} operand',
                "vector",
            )
        elif benchmark["fullname"].startswith("tests/test_benchmark.py::test_linear_math_comparison"):
            operation = VECTOR_OPERATIONS[params["name"]]
            key = (f'{params["dimension"]}D vector {operation}', "pre-existing rows", "vector")
        elif benchmark["fullname"].startswith("tests/test_full_benchmark.py::test_full_operation_benchmark"):
            name, size = params["name"], params["size"]
            if name in ("determinant", "linalg.det"):
                inputs = "3 × 3" if size == 3 else "32 × 32"
            elif name == "coplanar":
                inputs = "4 points" if size == 3 else "1,024 points"
            elif name == "cross" and size != 3:
                inputs = "1,024 × 3"
            else:
                inputs = f"{size:,} elements"
            key = (name, inputs, "full")
        elif benchmark["fullname"].startswith("tests/test_full_benchmark.py::test_inplace_new_operator_benchmark"):
            name, size = params["name"], params["size"]
            label = name.removeprefix("inplace.").replace("_", " ")
            key = (f"in-place {label}", f"{size:,} elements", "full")
        else:
            raise ValueError(f'Unexpected benchmark: {benchmark["fullname"]}')
        if backend in groups[key]:
            raise ValueError(f"Duplicate benchmark for {key}: {backend}")
        median = benchmark["stats"]["median"] * 1e9
        if not math.isfinite(median) or median <= 0:
            raise ValueError(f"Invalid median for {key}: {median}")
        groups[key][backend] = median

    public = {name for name in dir(qa) if not name.startswith("_") and callable(getattr(qa, name))}
    methods = {
        f"method.{name}" for name in dir(qa.nvarray)
        if not name.startswith("_") and callable(getattr(qa.nvarray, name))
    }
    for name in public | methods | {"linalg.det", "linalg.norm"}:
        if name in ("determinant", "linalg.det"):
            inputs = ("3 × 3", "32 × 32")
        elif name == "coplanar":
            inputs = ("4 points", "1,024 points")
        elif name == "cross":
            inputs = ("3 elements", "1,024 × 3")
        else:
            inputs = ("3 elements", "1,024 elements")
        for value in inputs:
            if (name, value, "full") not in groups:
                raise ValueError(f"Missing benchmark for {name} ({value})")

    rows = []
    for (name, inputs, category), times in groups.items():
        expected = (
            {"numpy", "nvarray"} if category == "vector" or name != "coplanar"
            else {"nvarray"}
        )
        if set(times) != expected:
            raise ValueError(f"Incomplete comparison for {name} ({inputs}): {set(times)}")
        q = times["nvarray"]
        q_display = float(f"{q:.1f}")
        numpy_display = float(f'{times["numpy"]:.1f}') if "numpy" in times else None
        ratio = q_display / numpy_display if numpy_display is not None else None
        numpy_wins = ratio is not None and ratio > 1
        rows.append((ratio, name, inputs, times, numpy_wins))
    rows.sort(key=lambda row: row[0] if row[0] is not None else -math.inf, reverse=True)

    q_faster_numpy = sum(row[0] is not None and row[0] < 1 for row in rows)
    numpy_count = sum(row[0] is not None for row in rows)
    comparisons = numpy_count
    lines = [
        "# nvarray full benchmark",
        "",
        f'**{datetime.now().astimezone():%Y-%m-%d %H:%M %Z}** · '
        f'**{len(data["benchmarks"])} benchmarks passed** · **{comparisons} NumPy comparisons**',
        "",
        f"nvarray faster than NumPy: **{q_faster_numpy}/{numpy_count}**",
        "",
        "Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.",
        "Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.",
        "**NumPy wins** marks a row where NumPy is faster than nvarray.",
        "",
        "| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |",
        "|:---|:---|---:|---:|:---|",
    ]

    def time(value):
        return "—" if value is None else f"{value:,.1f}"

    def relative_time(ratio):
        if ratio is None:
            return "—"
        if ratio > 1:
            return f"{ratio:.2f}× slower"
        if ratio < 1:
            return f"{1 / ratio:.2f}× faster"
        return "same speed"

    for ratio, name, inputs, times, numpy_wins in rows:
        label = (
            f"Array method: {name.removeprefix('method.')}"
            if name.startswith("method.") else name.replace("_", " ")
        )
        label += " **NumPy wins**" if numpy_wins else ""
        lines.append(
            f'| {label} | {inputs} | {time(times.get("numpy"))} | '
            f'{time(times["nvarray"])} | {relative_time(ratio)} |'
        )
    lines.extend([
        "",
        "**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing",
        "array row with a tuple; `indexed` includes retrieving that row during the",
        "operation. Tuple left/right identifies its operand position.",
        "",
        "Small-array cases use three elements; larger cases use 1,024 elements",
        "(or the listed matrix or point dimensions). The 2D NumPy cross product",
        "uses its scalar formula. NumPy distance, squared distance, squared length,",
        "and normalization use equivalent expressions, not built-in functions.",
        "`from_buffer` compares read-only nvarray import with NumPy's zero-copy",
        "`asarray` of a memoryview; NumPy's result can be writable. `nvarray`",
        "construction is compared with NumPy `zeros`. The tested `empty` arrays",
        "are uninitialized in both libraries. Coplanarity has no NumPy comparison.",
        "Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings",
        "include benchmark invocation overhead and vary between runs.",
        "",
    ])
    return "\n".join(lines)


def main():
    env = os.environ.copy()
    env["OPENBLAS_NUM_THREADS"] = "1"
    env["OMP_NUM_THREADS"] = "1"
    with tempfile.TemporaryDirectory(prefix="nvarray-full-benchmark-") as directory:
        result = Path(directory) / "results.json"
        subprocess.run(
            [
                sys.executable, "-m", "pytest", "tests/test_benchmark.py",
                "tests/test_full_benchmark.py",
                "-k", "(test_linear_math_comparison or test_linear_math_tuple_comparison or test_full_operation_benchmark or test_inplace_new_operator_benchmark) and not lin_math",
                "--benchmark-only", "--benchmark-quiet", "--benchmark-min-time=0.001",
                "--benchmark-max-time=0.06", f"--benchmark-json={result}", "-q",
            ],
            cwd=ROOT, env=env, check=True,
        )
        data = json.loads(result.read_text(encoding="utf-8"))
    if not data["benchmarks"]:
        raise ValueError("No benchmark results were produced")
    REPORT.write_text(chart(data), encoding="utf-8")
    print(f"Chart saved to {REPORT}")


if __name__ == "__main__":
    main()
