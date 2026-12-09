"""Run the full comparison and write the chart to the project root."""

import json
import math
import os
import platform
import statistics
import subprocess
import sys
import tempfile
from collections import defaultdict
from datetime import datetime
from pathlib import Path

import nvarray as qa
import should_benchmark


ROOT = Path(__file__).resolve().parent
REPORT = ROOT / (
    f"CURRENT_BENCHMARK_{platform.machine().lower()}_{platform.system().lower()}.md"
)
OPTION_CASES = (
    "sin_out", "sqrt_out",
    *(f"{name}_{form}_{option}" for name in ("sum", "mean")
      for form in ("function", "method")
      for option in ("dtype_int", "dtype_float", "dtype_bool", "out", "axis_tuple", "combined")),
    *(f"unique_{option}" for option in (
        "index", "counts", "index_counts_inverse",
        "axis0_index", "axis0_counts", "axis0_index_counts_inverse")),
    *(f"linspace_{option}" for option in (
        "endpoint", "retstep", "dtype_int", "dtype_float", "dtype_bool", "axis", "combined")),
    "zeros_like_int", "zeros_like_float", "zeros_like_bool", "where_nonzero_1d", "where_nonzero_2d",
    *(f"vector_norm_{order}" for order in ("0", "1", "minus1", "2", "minus2", "3", "inf", "minusinf")),
    *(f"matrix_norm_{order}" for order in (
        "default", "fro", "nuc", "1", "minus1", "2", "minus2", "inf", "minusinf", "swapped_axes")),
)
OPTION_SIZES = (8, 512)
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


def _option_benchmark_key(case, size):
    if case.startswith("matrix_norm_"):
        side = 3 if size == 8 else 8
        inputs = f"2 × {side} × {side}, float64"
    elif case.startswith(("sum_", "mean_")):
        inputs = f"{size} × 4 × 3, float64"
    elif case.startswith("linspace_"):
        inputs = f"{size} samples"
    elif case == "where_nonzero_2d" or case.startswith("unique_axis0_"):
        inputs = f"{size} × 2"
    else:
        inputs = f"{size} elements"
    if case.startswith(("sum_", "mean_")):
        name, form, option = case.split("_", 2)
        options = {
            "dtype_int": "dtype=int64",
            "dtype_float": "dtype=float64",
            "dtype_bool": "dtype=bool",
            "out": "out",
            "axis_tuple": "axis=(0,2)",
            "combined": "axis=(0,2), dtype=float64, out",
        }
        label = f"{name} {form}: {options[option]}"
    elif case.startswith("linspace_"):
        options = {
            "endpoint": "endpoint=False",
            "retstep": "retstep=True",
            "dtype_int": "dtype=int64",
            "dtype_float": "dtype=float64",
            "dtype_bool": "dtype=bool",
            "axis": "array endpoints, axis=1",
            "combined": "array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64",
        }
        label = f'linspace: {options[case.removeprefix("linspace_")]}'
    elif case.startswith("unique_"):
        option = case.removeprefix("unique_")
        axis = "axis=0, " if option.startswith("axis0_") else ""
        option = option.removeprefix("axis0_")
        options = {
            "index": "return_index",
            "counts": "return_counts",
            "index_counts_inverse": "return_index, return_counts, return_inverse",
        }
        label = f"unique: {axis}{options[option]}"
    elif case.startswith(("vector_norm_", "matrix_norm_")):
        vector = case.startswith("vector_")
        order = case.removeprefix("vector_norm_" if vector else "matrix_norm_")
        order = order.replace("minusinf", "-inf").replace("minus", "-")
        axis = "(2,0)" if order == "swapped_axes" else "0" if vector else "(1,2)"
        order = "None" if order in ("default", "swapped_axes") else order
        label = f'{"vector" if vector else "matrix"} norm: ord={order}, axis={axis}'
    elif case.startswith("zeros_like_"):
        label = f'zeros_like: dtype={case.removeprefix("zeros_like_")}'
    elif case.startswith("where_nonzero_"):
        label = f'where(condition): {case.removeprefix("where_nonzero_")}'
    else:
        label = case.replace("_", " ")
    return label, inputs, "option"


def _layout_benchmark_key(fullname, params):
    test = fullname.split("::")[-1].split("[")[0]
    if test == "test_public_output_benchmark":
        name, size = params["name"], params["size"]
        integer = name in ("invert", "bitwise_and", "bitwise_or", "bitwise_xor", "left_shift", "right_shift")
        inputs = f'{size:,} × 3, {"int64" if integer else "float64"}'
        if name == "trace":
            inputs = f"{size:,} × 3 × 3, float64"
        elif name == "outer":
            inputs = f"{size:,}-element and 2-element vectors, float64"
        elif name in ("matmul", "dot"):
            inputs += " and 3 × 1"
        return f"Output reuse: {name}", inputs, "output"
    if test == "test_public_protocol_benchmark":
        return f'Array protocol: {params["operation"]}', f'{params["size"]:,} int64 elements', "protocol"
    if test == "test_public_argument_benchmark":
        case, size = params["case"], params["size"]
        inputs = f"{size:,} × 3, float64"
        if case in ("unique_options", "unique_equal_nan", "searchsorted_right", "bincount_weights", "interp_period"):
            inputs = f"{size:,} elements"
        elif case == "unique_nan_rows":
            inputs = f"{size:,} × 2, NaN-containing rows"
        elif case == "meshgrid_sparse":
            inputs = f"{size:,}-element and 2-element vectors"
        elif case == "frombuffer_count_offset":
            inputs = f"count={size:,}, offset=8, float64 bytes"
        elif case == "fromiter_count":
            inputs = f"{size:,} Python integers"
        return f"Arguments: {case}", inputs, "argument"
    dtypes = {
        "UNSERIALIZABLE[<class 'float'>]": "float64",
        "UNSERIALIZABLE[<class 'int'>]": "int64",
        "UNSERIALIZABLE[<class 'bool'>]": "bool",
    }

    def dtype(value):
        if value not in dtypes:
            raise ValueError(f"Unexpected benchmark dtype: {value}")
        return dtypes[value]

    def shape(value):
        return " × ".join(f"{dimension:,}" for dimension in value)

    def layout(reversed_view):
        return "reversed" if reversed_view else "contiguous"

    if test == "test_multidimensional_selection_layout_benchmark":
        names = {
            "axis_sum": "2D axis 1 sum",
            "take": "2D axis 1 take",
            "mask": "2D Boolean mask selection",
            "gather": "2D first-axis integer gather",
            "where": "2D where with reversed rows",
            "add": "2D operator addition with reversed rows",
            "compare": "2D operator less-than with reversed rows",
            "module_add": "2D function addition with reversed rows",
            "module_less": "2D function less-than with reversed rows",
        }
        name = names[params["name"]]
        inputs = f'{shape(params["shape"])} source, {dtype(params["dtype"])}, {params["layout"]}'
    elif test == "test_multidimensional_assignment_benchmark":
        names = {
            "mask": "2D Boolean mask assignment",
            "paired_indices": "2D paired-integer assignment",
            "negative_slice": "2D negative-stride slice assignment",
        }
        name = names[params["name"]]
        inputs = f'8 × 12, {dtype(params["dtype"])}, {layout(params["reversed_view"])}'
    elif test == "test_reflected_integer_layout_benchmark":
        names = {
            "__rfloordiv__": "2D reflected floor division",
            "__rdivmod__": "2D reflected divmod",
            "__rlshift__": "2D reflected left shift",
            "__rrshift__": "2D reflected right shift",
            "__rxor__": "2D reflected XOR",
            "__rmatmul__": "2D reflected matrix multiplication",
        }
        name = names[params["method"]]
        left = f'3 × {params["shape"][0]} left operand' if params["method"] == "__rmatmul__" else "scalar 17"
        inputs = f'{shape(params["shape"])} int64, {layout(params["reversed_view"])}, {left}'
    elif test == "test_axis_reduction_layout_benchmark":
        name = f'2D {params["name"]} reduction'
        inputs = (f'{shape(params["shape"])}, {dtype(params["dtype"])}, '
                  f'{layout(params["reversed_view"])}, axis {params["axis"]}, '
                  f'keepdims={params["keepdims"]}')
    elif test == "test_broadcast_output_benchmark":
        name = f'2D {params["name"]} with broadcast output'
        left, right = (dtype(value) for value in params["dtypes"])
        layout_name = "reversed inputs, strided output" if params["strided"] else "contiguous"
        inputs = f'{params["rows"]} × 3, {left}/{right}, {layout_name}'
    elif test == "test_transcendental_domain_layout_benchmark":
        name = f'2D {params["name"]} finite-domain'
        inputs = f'{shape(params["shape"])}, float64, {layout(params["reversed_view"])}'
    elif test == "test_knot_operation_benchmark":
        name = "variable-count repeat" if params["name"] == "repeat" else "unique with inverse indices"
        inputs = f'{params["size"]:,} elements, {dtype(params["dtype"])}, {layout(params["reversed_view"])}'
    elif test == "test_concatenate_unequal_shapes_benchmark":
        name = "concatenate unequal 2D shapes"
        rows, axis = params["rows"], params["axis"]
        other = (rows // 2, 3) if axis == 0 else (rows, 2)
        inputs = (f'{rows} × 3 and {shape(other)}, {dtype(params["dtype"])}, '
                  f'{layout(params["reversed_view"])}, axis {axis}')
    elif test == "test_vector_batch_norm_benchmark":
        name = "3D vector batch norm along axis 1"
        inputs = f'{params["rows"]} × 3, {dtype(params["dtype"])}, {layout(params["reversed_view"])}'
    else:
        raise ValueError(f"Unexpected benchmark: {fullname}")
    return name, inputs, "layout"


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
            elif name in ("method.tolist.rows", "method.tolist.rows.int",
                          "method.tolistoftuples", "method.tolistoftuples.int"):
                dtype = "int64" if name.endswith(".int") else "float64"
                inputs = f"{size:,} × 3 {dtype}"
            elif name in ("eye", "identity"):
                inputs = "2 × 2" if size == 3 else "32 × 32"
            elif name == "random.seed":
                inputs = "seed value"
            elif name in ("float64", "int64", "intp", "bool"):
                inputs = f"scalar {size:,}"
            elif name in ("diag", "diagflat"):
                inputs = "3 elements" if size == 3 else "32 elements"
            elif name == "meshgrid":
                inputs = "two 3-element vectors" if size == 3 else "two 32-element vectors"
            elif name == "indices":
                inputs = "2 × 2" if size == 3 else "32 × 32"
            elif name in ("diagonal", "trace"):
                inputs = "1 × 3" if size == 3 else "32 × 32"
            elif name == "coplanar":
                inputs = "4 points" if size == 3 else "1,024 points"
            elif name in ("transpose", "moveaxis", "rollaxis"):
                inputs = "1 × 3" if size == 3 else "16 × 64"
            elif name == "squeeze":
                inputs = "1 × 3" if size == 3 else "1 × 16 × 64"
            elif name in ("nansum", "nanmin", "nanmax"):
                inputs = f"{size:,} elements, finite/NaN"
            elif name in ("sort", "argsort"):
                inputs = f"{size:,} elements, non-monotonic" + (", repeated" if size != 3 else "")
            elif name == "cross" and size != 3:
                inputs = "1,024 × 3"
            else:
                inputs = f"{size:,} elements"
            key = (name, inputs, "full")
        elif benchmark["fullname"].startswith("tests/test_full_benchmark.py::test_inplace_new_operator_benchmark"):
            name, size = params["name"], params["size"]
            label = name.removeprefix("inplace.").replace("_", " ")
            key = (f"in-place {label}", f"{size:,} elements", "full")
        elif benchmark["fullname"].startswith("tests/test_full_benchmark.py::test_integer_operator_benchmark"):
            name, size = params["name"], params["size"]
            key = (f"integer {name.replace('_', ' ')}", f"{size:,} elements, int64", "full")
        elif benchmark["fullname"].startswith("tests/test_benchmark.py::test_new_option_benchmark"):
            key = _option_benchmark_key(params["case"], params["size"])
        elif benchmark["fullname"].startswith(("tests/test_public_arguments.py::test_public_argument_benchmark",
                                                "tests/test_output_api.py::test_public_output_benchmark")):
            key = _layout_benchmark_key(benchmark["fullname"], params)
        elif benchmark["fullname"].startswith("tests/test_benchmark.py::test_"):
            key = _layout_benchmark_key(benchmark["fullname"], params)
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
        elif name == "method.tolistoftuples":
            inputs = ("3 × 3 float64", "1,024 × 3 float64")
        elif name in ("eye", "identity"):
            inputs = ("2 × 2", "32 × 32")
        elif name == "coplanar":
            inputs = ("4 points", "1,024 points")
        elif name in ("transpose", "moveaxis", "rollaxis"):
            inputs = ("1 × 3", "16 × 64")
        elif name == "squeeze":
            inputs = ("1 × 3", "1 × 16 × 64")
        elif name in ("nansum", "nanmin", "nanmax"):
            inputs = ("3 elements, finite/NaN", "1,024 elements, finite/NaN")
        elif name in ("sort", "argsort"):
            inputs = ("3 elements, non-monotonic", "1,024 elements, non-monotonic, repeated")
        elif name == "cross":
            inputs = ("3 elements", "1,024 × 3")
        elif name in ("float64", "int64", "intp", "bool"):
            inputs = ("scalar 3", "scalar 1,024")
        elif name in ("diag", "diagflat"):
            inputs = ("3 elements", "32 elements")
        elif name == "meshgrid":
            inputs = ("two 3-element vectors", "two 32-element vectors")
        elif name == "indices":
            inputs = ("2 × 2", "32 × 32")
        elif name in ("diagonal", "trace"):
            inputs = ("1 × 3", "32 × 32")
        else:
            inputs = ("3 elements", "1,024 elements")
        for value in inputs:
            if (name, value, "full") not in groups:
                raise ValueError(f"Missing benchmark for {name} ({value})")
    for case in OPTION_CASES:
        for size in OPTION_SIZES:
            if _option_benchmark_key(case, size) not in groups:
                raise ValueError(f"Missing option benchmark for {case} ({size})")

    rows = []
    for (name, inputs, category), times in groups.items():
        expected = {"numpy", "nvarray"}
        if set(times) != expected:
            raise ValueError(f"Incomplete comparison for {name} ({inputs}): {set(times)}")
        q = times["nvarray"]
        q_display = float(f"{q:.1f}")
        numpy_display = float(f'{times["numpy"]:.1f}') if "numpy" in times else None
        if q_display == 0 or numpy_display == 0:
            raise ValueError(f"Benchmark median rounds to zero for {name} ({inputs})")
        ratio = q_display / numpy_display if numpy_display is not None else None
        numpy_wins = ratio is not None and ratio > 1
        rows.append((ratio, name, inputs, times, numpy_wins))
    rows.sort(key=lambda row: row[0] if row[0] is not None else -math.inf, reverse=True)

    def relative_time(ratio):
        if ratio is None:
            return "—"
        if ratio > 1:
            return f"{ratio:.2f}× slower"
        if ratio < 1:
            return f"{1 / ratio:.2f}× faster"
        return "same speed"

    speeds = [1 / row[0] for row in rows if row[0] is not None]
    if not speeds:
        raise ValueError("No NumPy comparisons were produced")
    q_faster_numpy = sum(row[0] is not None and row[0] < 1 for row in rows)
    numpy_count = len(speeds)
    lines = [
        f"# nvarray full benchmark ({platform.machine().lower()}, {platform.system().lower()})",
        "",
        f'**{datetime.now().astimezone():%Y-%m-%d %H:%M %Z}** · '
        f'**{len(data["benchmarks"])} benchmark measurements** · **{numpy_count} NumPy comparisons**',
        "",
        f"nvarray faster than NumPy: **{q_faster_numpy}/{numpy_count}**",
        f"Median nvarray vs NumPy: **{relative_time(1 / statistics.median(speeds))}** · "
        f"Average nvarray vs NumPy: **{relative_time(1 / statistics.fmean(speeds))}**",
        "",
        "Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.",
        "Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.",
        "Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.",
        "**NumPy wins** marks a row where NumPy is faster than nvarray.",
        "",
        "| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |",
        "|:---|:---|---:|---:|:---|",
    ]

    def time(value):
        return "—" if value is None else f"{value:,.1f}"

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
        "Supplemental cases use medians of five 200-call timeit batches;",
        "shape cases reorder or remove axes; sorts use non-monotonic input.",
        "2D layout, reduction, masked-output, reflected-operator, assignment,",
        "and CAD-style cases use 20 single-call benchmark rounds. The 2D",
        "finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment",
        "New option cases use 20 rounds of 10 calls, with inputs and output buffers",
        "prepared outside timing; labels identify the options being exercised.",
        "Argument cases use sizes 8 and 512 and 20 rounds of 10 calls; fixture",
        "preparation is outside timing. fromiter includes a fresh iterator per call.",
        "destination copies are prepared outside timing; some operations include",
        "view creation. Short operations can be sensitive to timer resolution.",
        "The added integer operator and function cases are marked `int64`; the original",
        "`add`, `subtract`, and `multiply` cases use float64 inputs. Existing",
        "bitwise, shift, `operator.floordiv`, and `operator.divmod` cases use int64.",
        "`fromiter` includes iterator creation. Random streams differ between libraries.",
        "`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's",
        "contiguous buffer, using three float64 or int64 values per row.",
        "`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays",
        "are uninitialized in both libraries. The NumPy coplanarity expression",
        "and nvarray use an absolute tolerance of `1e-12`.",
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
                "tests/test_public_arguments.py", "tests/test_output_api.py",
                "-k", "(test_linear_math_comparison or test_linear_math_tuple_comparison or "
                "test_full_operation_benchmark or test_inplace_new_operator_benchmark or "
                "test_integer_operator_benchmark or "
                "test_multidimensional_selection_layout_benchmark or "
                "test_multidimensional_assignment_benchmark or test_reflected_integer_layout_benchmark or "
                "test_axis_reduction_layout_benchmark or test_broadcast_output_benchmark or "
                "test_public_protocol_benchmark or "
                "test_public_argument_benchmark or test_public_output_benchmark or "
                "test_new_option_benchmark or "
                "test_transcendental_domain_layout_benchmark or test_knot_operation_benchmark or "
                "test_concatenate_unequal_shapes_benchmark or test_vector_batch_norm_benchmark) "
                "and not lin_math and not coplanar",
                "--benchmark-enable", "--benchmark-only", "--benchmark-quiet", "--benchmark-min-time=0.001",
                "--benchmark-max-time=0.02", f"--benchmark-json={result}", "-q",
            ],
            cwd=ROOT, env=env, check=True,
        )
        data = json.loads(result.read_text(encoding="utf-8"))
    data["benchmarks"].extend(should_benchmark.benchmark())
    if not data["benchmarks"]:
        raise ValueError("No benchmark results were produced")
    REPORT.write_text(chart(data), encoding="utf-8")
    print(f"Chart saved to {REPORT}")


if __name__ == "__main__":
    main()
