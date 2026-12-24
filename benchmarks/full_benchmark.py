"""Run the full comparison and write the chart to the benchmarks directory."""

import argparse
import csv
import json
import math
import os
import platform
import shutil
import statistics
import struct
import subprocess
import sys
import sysconfig
import tempfile
import timeit
from collections import defaultdict
from datetime import datetime
from functools import partial
from importlib import import_module
from pathlib import Path

BENCHMARK_DIR = Path(__file__).resolve().parent
ROOT = BENCHMARK_DIR.parent

if __name__ == "__main__" and not __package__:
    sys.path.insert(0, str(ROOT))

import numpy as np
from benchmarks import bulk_paths, guard_cases, ranges
import warnings
from benchmarks.temporary_arrays import CASES as TEMPORARY_CASES, SIZES as TEMPORARY_SIZES
from benchmarks.temporary_arrays import case as temporary_case


target_reports = import_module("AI Files.tools.benchmark_targets")
REPORT_SUFFIX = target_reports.REPORT_SUFFIX
REPORT = BENCHMARK_DIR / f"CURRENT_BENCHMARK_{REPORT_SUFFIX}"
COMMON_REPORT = ROOT / "build" / "benchmarks" / "common" / REPORT_SUFFIX
VECTOR_MATH_SETTINGS = ("get_vector_math", "set_vector_math", "vector_math")
OPTION_CASES = (
    "sin_out", "sqrt_out",
    *(f"{name}_{form}_{option}" for name in ("sum", "mean")
      for form in ("function", "method")
      for option in ("dtype_int", "dtype_float", "dtype_bool", "out", "axis_tuple", "combined")),
    *(f"unique_{option}" for option in (
        "index", "counts", "index_counts_inverse",
        "axis0_index", "axis0_counts", "axis0_index_counts_inverse")),
    *(f"linspace_{option}" for option in (
        "endpoint", "retstep", "dtype_int", "dtype_float", "dtype_bool", "axis", "combined",
        "subnormal", "subnormal_retstep")),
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


def has_output(options):
    """Return whether a call supplies at least one writable destination."""
    out = options.get("out")
    return any(item is not None for item in out) if isinstance(out, tuple) else out is not None


def _mark_output(run, out):
    run.output_reuse = has_output({"out": out})
    return run


def _workload_benchmark_key(case, size):
    if case in TEMPORARY_CASES:
        operation, layout, reuse = TEMPORARY_CASES[case]
        name = f"Temporary arrays: {operation}"
        dimensions = f"{size:,} × 3" if operation in ("add", "Weave field evaluation") else f"{size:,} elements"
        inputs = f"{dimensions}, float64, {layout}"
    else:
        operation, width, reverse, reuse = BROADCAST_WORKLOAD_CASES[case]
        if case in IRREGULAR_EXTREMA_CASES:
            name = f"2D {operation} with irregular reversed broadcast row"
            shapes = (f"{size:,} × {width}", str(width))
        elif case in MATRIX_COLUMN_CASES:
            name = f"2D {operation} with matrix and column broadcast"
            shapes = (f"{size:,} × {width}", f"{size:,} × 1")
        else:
            name = f"2D {operation} with column and row broadcast"
            shapes = (f"{size:,} × 1", str(width))
        if reverse:
            shapes = shapes[::-1]
        inputs = f"{' by '.join(shapes)}, float64/float64"
        if case in IRREGULAR_EXTREMA_CASES and reuse:
            inputs += ", strided output"
    if reuse:
        name = f"Output reuse: {name}"
    return name, inputs, "full"


def _require_workload_benchmarks(groups):
    for cases, sizes in ((TEMPORARY_CASES, TEMPORARY_SIZES), (BROADCAST_WORKLOAD_CASES, (512, 35937))):
        for case in cases:
            for size in sizes:
                key = _workload_benchmark_key(case, size)
                if set(groups.get(key, ())) != {"numpy", "nvarray"}:
                    raise ValueError(f"Missing workload comparison for {case} ({size})")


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
            "subnormal": "subnormal scalar endpoints",
            "subnormal_retstep": "subnormal scalar endpoints, retstep=True",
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
    if test == "test_vector_math_setting_benchmark":
        return params["name"], "Python setting", "setting"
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
    if test == "test_public_truth_benchmark":
        return "Array protocol: bool", f'single Boolean element, {params["value"]}', "protocol"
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
        elif case in ("array_dtype", "empty_dtype", "empty_like_dtype", "eye_dtype",
                      "full_dtype", "full_like_dtype", "nvarray_dtype", "ones_dtype",
                      "ones_like_dtype", "zeros_dtype"):
            inputs = f"{size:,} × 3, int64"
        elif case == "identity_dtype":
            inputs = f"{size:,} × {size:,}, int64"
        elif case == "indices_dtype":
            inputs = f"2 × {size:,} × 3, float64"
        elif case == "indices_sparse":
            inputs = f"{size:,} × 3, sparse int64 grids"
        elif case == "frombuffer_dtype":
            inputs = f"{size:,} int64 elements"
        elif case == "randint_dtype":
            inputs = f"{size:,} Boolean elements"
        elif case == "trace_dtype":
            inputs = f"{size:,} × 3 × 3, int64 result"
        elif case == "diagflat_offset":
            inputs = f"{size:,} elements, float64, offset=2"
        elif case in ("rollaxis_start", "squeeze_axis"):
            inputs = f"{size:,} × 1 × 3, float64"
        elif case in ("diagonal_axes_offset", "trace_axes_offset"):
            inputs = f"{size:,} × 3 × 4, offset=1"
        elif case in ("bincount_minlength", "interp_boundaries", "ravel_multi_index_modes"):
            inputs = f"{size:,} elements"
        elif case in ("ravel_multi_index_order", "unravel_index_order"):
            inputs = f"{size:,} coordinates, F order"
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
            "__radd__": "2D reflected addition",
            "__rsub__": "2D reflected subtraction",
            "__rmul__": "2D reflected multiplication",
            "__rtruediv__": "2D reflected true division",
            "__rmod__": "2D reflected remainder",
            "__rpow__": "2D reflected power",
            "__rand__": "2D reflected AND",
            "__ror__": "2D reflected OR",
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


def chart(data, *, common=False, started_at=None, vector_math=None, csv_path=None):
    import nvarray as qa

    groups = defaultdict(dict)
    faults = defaultdict(dict)
    for benchmark in data["benchmarks"]:
        params = benchmark["params"]
        backend = params["backend"]
        if benchmark["fullname"] == "benchmarks.guard_cases":
            key = (params["name"], f'{params["size"]:,} elements', "guard")
        elif benchmark["fullname"] == "benchmarks.bulk_paths":
            key = (params["name"], params["inputs"], "bulk")
        elif benchmark["fullname"] == "benchmarks.ranges":
            key = (f'arange: {params["name"]}', f'{params["size"]:,} elements', "range")
        elif benchmark["fullname"].startswith("tests/test_benchmark.py::test_linear_math_tuple_comparison"):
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
            if name in TEMPORARY_CASES or name in BROADCAST_WORKLOAD_CASES:
                name, inputs, _ = _workload_benchmark_key(name, size)
            elif name in ("determinant", "linalg.det"):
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
            elif name == "roll.2d":
                name = "2D roll"
                inputs = "8 × 12, shifts (1, -1)" if size == 3 else "48 × 64, shifts (1, -1)"
            elif name in ("repeat.rows", "repeat.columns"):
                name = "2D repeat, axis 0" if name == "repeat.rows" else "2D repeat, axis 1"
                inputs = "8 × 12, count 2" if size == 3 else "48 × 64, count 2"
            elif name == "repeat.boolean_columns":
                name = "2D repeat, axis 1"
                dimensions = "8 × 12" if size == 3 else "64 × 48"
                inputs = f"{dimensions}, reversed bool, variable counts"
            elif name in ("nanmin.rows_out", "nanmax.rows_out"):
                name = f"Output reuse: {name.split('.')[0]} across rows"
                inputs = "8 × 33, float64" if size == 3 else "512 × 64, float64"
            elif name in NAN_STRIDED_ROW_CASES:
                operation, step = NAN_STRIDED_ROW_CASES[name]
                name = f"Output reuse: {operation} across strided rows"
                dimensions = "8 × 33" if size == 3 else "512 × 64"
                inputs = f"{dimensions}, float64, step {step}"
            elif name in NAN_LAYOUT_CASES:
                operation, axis = NAN_LAYOUT_CASES[name]
                name = f"Output reuse: {operation} along axis {axis}"
                inputs = "8 × 33, float64, finite/NaN" if size == 3 else "512 × 64, float64, finite/NaN"
            elif name in CUMULATIVE_LAYOUT_CASES:
                operation, axis, layout = CUMULATIVE_LAYOUT_CASES[name]
                name = f"Output reuse: {operation}"
                selection = "reversed, flattened" if axis is None else f"{layout}, axis {axis}"
                inputs = f'{"8 × 12" if size == 3 else "512 × 32"}, float64, {selection}'
            elif name in TRUTH_LAYOUT_CASES:
                operation, selection = TRUTH_LAYOUT_CASES[name]
                if name == "count_nonzero.packed_columns":
                    dimensions = "8 × 12" if size == 3 else "512 × 64"
                else:
                    dimensions = "3 × 6 × 4" if size == 3 else "8 × 32 × 32"
                name = f"Truth queries: {operation}"
                inputs = f"{dimensions}, float64, {selection}"
            elif name in ORDER_LAYOUT_CASES:
                operation, small, large = ORDER_LAYOUT_CASES[name]
                name = f"Order queries: {operation}"
                inputs = small if size == 3 else large
            elif name in COLUMN_MAJOR_CASES:
                operation, dtype, _ = COLUMN_MAJOR_CASES[name]
                rows, columns = _column_major_shape(name, size)
                dimensions = f"{rows} × {columns}"
                if name.endswith("_out"):
                    name = f"Output reuse: {operation}"
                    inputs = f"{dimensions}, {np.dtype(dtype).name}, column-major input and output"
                else:
                    name = f"Column-major output: {operation}"
                    inputs = f"{dimensions}, {np.dtype(dtype).name}, transposed"
            elif name in AUDIT_BROADCAST_CASES:
                operation, width, reuse = AUDIT_BROADCAST_CASES[name]
                name = f"2D {operation} with broadcast row"
                if reuse:
                    name = f"Output reuse: {name}"
                inputs = f"{size:,} × {width}, float64/float64"
            elif name in BROADCAST_ROW_CASES:
                operation, description = BROADCAST_ROW_CASES[name]
                name = f"2D {operation} with broadcast row"
                inputs = f"{size:,} × 3, {description}"
            elif name == "minimum.columns":
                name = "minimum"
                inputs = f"{size:,} × 1, float64"
            elif name in SORT_LAYOUT_CASES:
                operation, distribution, description = SORT_LAYOUT_CASES[name]
                name = operation
                length = _sort_layout_length(distribution, size)
                dimensions = f"{length} × 64"
                inputs = f"{dimensions}, {description}, strided axis 0"
            elif name in BOOLEAN_CONTRACTION_CASES:
                name, description = BOOLEAN_CONTRACTION_CASES[name]
                dimensions = "64" if size == 3 else "4,096"
                inputs = f"{dimensions} values per vector, {description}"
            elif name in TYPED_INDEX_CASES:
                operation, description = TYPED_INDEX_CASES[name]
                name = f"Typed indices: {operation}"
                dimensions = "32" if size == 3 else "1,024"
                inputs = f"{dimensions} indices, {description}"
            elif name in STRIDED_ARRAY_CASES:
                operation, description = STRIDED_ARRAY_CASES[name]
                name = operation
                dimensions = "16 × 16" if size == 3 else "64 × 64"
                inputs = f"{dimensions}, {description}"
            elif name in STRIDED_QUERY_CASES:
                operation, detail = STRIDED_QUERY_CASES[name]
                name = operation
                dimensions = "16 × 16" if size == 3 else "128 × 128"
                inputs = f"{dimensions}, {detail}"
            elif name in STRIDED_TRANSCENDENTAL_OUTPUT_CASES:
                name = f"Output reuse: {STRIDED_TRANSCENDENTAL_OUTPUT_CASES[name]}"
                dimensions = "4 × 4 × 8" if size == 3 else "4 × 512 × 8"
                inputs = f"{dimensions}, stepped int64 input and float64 output"
            elif name in STRIDED_UNARY_OUTPUT_CASES:
                operation, dtype, _ = STRIDED_UNARY_OUTPUT_CASES[name]
                name = f"Output reuse: {operation}"
                dimensions = "4 × 4 × 8" if size == 3 else "4 × 512 × 8"
                inputs = f"{dimensions}, reversed {np.dtype(dtype).name} input and stepped output"
            elif name in MIXED_ASSIGNMENT_CASES:
                name, layout = MIXED_ASSIGNMENT_CASES[name]
                dimensions = "4 × 4 × 8" if size == 3 else "64 × 48 × 8"
                inputs = f"{dimensions}, int64 to float64, {layout}"
            elif name in NORM_LAYOUT_CASES:
                shape, order, _ = NORM_LAYOUT_CASES[name][size]
                name = "linalg.norm"
                inputs = f"{shape[0]} × {shape[1]}, float64, ord={order!r}"
            elif name == "add.vector_out":
                name = "Output reuse: add"
                inputs = f"{ADD_VECTOR_OUTPUT_LENGTHS[size]:,} elements, packed float64"
            elif name in BOOLEAN_COUNT_CASES:
                operation, layout, _ = BOOLEAN_COUNT_CASES[name]
                name = operation.replace("_", " ")
                dimensions = "128" if size == 3 else "16,384"
                inputs = f"{dimensions} values, {layout} bool"
            elif name in TYPED_AXIS_REDUCTION_CASES:
                name, dtype = TYPED_AXIS_REDUCTION_CASES[name]
                rows = 4 if size == 3 else 32
                inputs = f"4 × {rows} × 8 × 8, {np.dtype(dtype).name}, strided axes (0, 2)"
            elif name in TYPED_CONTRACTION_CASES:
                name, dtype = TYPED_CONTRACTION_CASES[name]
                rows = 4 if size == 3 else 32
                inputs = f"{rows} × 4 × 128 and 16 vectors, {np.dtype(dtype).name}, stepped inputs"
            elif name in TYPED_VIEW_CASES:
                name, dimensions = TYPED_VIEW_CASES[name]
                rows = 8 if size == 3 else 128
                inputs = dimensions.format(rows=rows)
            elif name in PREDICATE_LAYOUT_CASES:
                operation, _, label, layout = PREDICATE_LAYOUT_CASES[name]
                name = f"Strided predicates: {operation}"
                if layout == "stepped":
                    dimensions = "4 × 8 × 4" if size == 3 else "4 × 32 × 32"
                    layout = "reversed batches, stepped last axis"
                elif layout in ("transposed", "transposed_keep"):
                    dimensions = "16 × 8" if size == 3 else "128 × 256"
                    layout = (
                        "transposed, column-major output" if layout == "transposed_keep"
                        else "transposed, row-major output"
                    )
                else:
                    dimensions = "8 × 16" if size == 3 else "256 × 128"
                inputs = f"{dimensions}, {label}, {layout}"
            elif name == "tile.2d":
                name = "2D tile"
                inputs = "2 × 3, reps (2, 2)" if size == 3 else "48 × 64, reps (2, 3)"
            elif name == "sum.bool_rows_out":
                name = "Output reuse: sum Boolean rows"
                inputs = "8 × 64, bool" if size == 3 else "512 × 64, bool"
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
                                                "tests/test_output_api.py::test_public_output_benchmark",
                                                "tests/test_vector_math_mode.py::test_vector_math_setting_benchmark")):
            key = _layout_benchmark_key(benchmark["fullname"], params)
        elif benchmark["fullname"].startswith("tests/test_benchmark.py::test_"):
            key = _layout_benchmark_key(benchmark["fullname"], params)
        else:
            raise ValueError(f'Unexpected benchmark: {benchmark["fullname"]}')
        declared_reuse = benchmark.get("extra_info", {}).get("output_reuse")
        if declared_reuse is not None and declared_reuse != target_reports.is_output_reuse(key[0]):
            raise ValueError(f"Destination mode disagrees with benchmark label: {key}")
        if backend in groups[key]:
            raise ValueError(f"Duplicate benchmark for {key}: {backend}")
        calls_per_round = benchmark.get("extra_info", {}).get("calls_per_round", 1)
        median = benchmark["stats"]["median"] * 1e9 / calls_per_round
        if not math.isfinite(median) or median <= 0:
            raise ValueError(f"Invalid median for {key}: {median}")
        groups[key][backend] = median
        minor_faults = benchmark.get("extra_info", {}).get("minor_faults")
        if minor_faults is not None:
            faults[key][backend] = minor_faults

    public = {name for name in dir(qa) if not name.startswith("_") and callable(getattr(qa, name))}
    methods = {
        f"method.{name}" for name in dir(qa.nvarray)
        if not name.startswith("_") and callable(getattr(qa.nvarray, name))
    }
    for name in public | methods | {"linalg.det", "linalg.norm"}:
        if name in VECTOR_MATH_SETTINGS:
            if (name, "Python setting", "setting") not in groups:
                raise ValueError(f"Missing setting benchmark for {name}")
            continue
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
    _require_workload_benchmarks(groups)
    for label, size, *_ in guard_cases.cases():
        if (label, f"{size:,} elements", "guard") not in groups:
            raise ValueError(f"Missing mixed or guarded comparison for {label} ({size})")
    for case in bulk_paths.cases():
        if (case.name, case.inputs, "bulk") not in groups:
            raise ValueError(f"Missing bulk path comparison for {case}")
    for size, case, _, _ in ranges.cases():
        if (f"arange: {case}", f"{size:,} elements", "range") not in groups:
            raise ValueError(f"Missing arange comparison for {case} ({size})")

    rows = []
    for (name, inputs, category), times in groups.items():
        expected = {"nvarray"} if category == "setting" else {"numpy", "nvarray"}
        if set(times) != expected:
            raise ValueError(f"Incomplete comparison for {name} ({inputs}): {set(times)}")
        q = times["nvarray"]
        q_display = float(f"{q:.1f}")
        numpy_display = float(f'{times["numpy"]:.1f}') if "numpy" in times else None
        if q_display == 0 or numpy_display == 0:
            raise ValueError(f"Benchmark median rounds to zero for {name} ({inputs})")
        ratio = q / times["numpy"] if numpy_display is not None else None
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
    output_ratios = [ratio for ratio, name, *_ in rows if target_reports.is_output_reuse(name)]
    output_target = target_reports.OUTPUT_REUSE_TARGET
    output_met = sum(ratio <= 1 / output_target for ratio in output_ratios)
    title = "common-path full benchmark" if common else "full benchmark"
    if started_at is None:
        started_at = datetime.now().astimezone()
    lines = [
        f"# nvarray {title} ({platform.machine().lower()}, {platform.system().lower()})",
        "",
        f"**Run started** {started_at:%Y-%m-%d %H:%M %Z} on **{target_reports.HOST}**",
        "",
        *([f"Transcendental math: **{'vector opt-in' if vector_math else 'scalar default'}**",
           ""] if vector_math is not None else []),
        f'**{len(data["benchmarks"])} benchmark measurements** · **{numpy_count} NumPy comparisons**',
        "",
        f"nvarray faster than NumPy: **{q_faster_numpy}/{numpy_count}**",
        f"Output reuse at or above {output_target:.1f}× NumPy: **{output_met}/{len(output_ratios)}**",
        f"Median nvarray vs NumPy: **{relative_time(1 / statistics.median(speeds))}** · "
        f"Average nvarray vs NumPy: **{relative_time(1 / statistics.fmean(speeds))}**",
        "",
        *(["This build selects portable kernels and leaves compiler auto-vectorization enabled.",
           ""] if common else []),
        "Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.",
        "Column-major output rows time allocation. Output reuse rows supply a preallocated `out` "
        "and time the whole public call, including any intermediate allocations.",
        "Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.",
        "Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.",
        "**NumPy wins** marks a row where NumPy is faster than nvarray.",
        "**Below 2.0×** marks an output reuse row below its speed target.",
        "",
        "| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |",
        "|:---|:---|---:|---:|:---|",
    ]
    def time(value):
        return "—" if value is None else f"{value:,.1f}"

    csv_rows = []
    for ratio, name, inputs, times, numpy_wins in rows:
        label = (
            f"Array method: {name.removeprefix('method.')}"
            if name.startswith("method.") else name.replace("_", " ")
        ).strip()
        csv_rows.append(dict(
            operation=label, inputs=inputs, numpy_ns=times.get("numpy"),
            nvarray_ns=times["nvarray"], numpy_over_nvarray=None if ratio is None else 1 / ratio,
            output_reuse=target_reports.is_output_reuse(name),
            numpy_minor_faults=faults[(name, inputs, "full")].get("numpy"),
            nvarray_minor_faults=faults[(name, inputs, "full")].get("nvarray"),
            report_header=lines[0], run_details=lines[2],
            math_mode="unspecified" if vector_math is None else ("vector opt-in" if vector_math else "scalar default"),
            numpy_version=np.__version__, nvarray_version=qa.__version__,
            python_version=platform.python_version(),
        ))
        if target_reports.is_output_reuse(name):
            if ratio > 1 / output_target:
                label += target_reports.OUTPUT_REUSE_MISS
        elif numpy_wins:
            label += " **NumPy wins**"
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
        "Supplemental and public output-reuse timings use six alternating 200-call batches per backend.",
        "Shape cases reorder or remove axes; sorts use non-monotonic input.",
        "2D layout, reduction, masked-output, reflected-operator, assignment,",
        "and CAD-style cases use 20 single-call benchmark rounds. The 2D",
        "finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment",
        "New option cases use 20 rounds of 10 calls, with inputs and output buffers",
        "prepared outside timing; labels identify the options being exercised.",
        "Protocol pickle rows time dumps; unpickle rows time loads of a prepared payload.",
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
    if csv_path is not None:
        with csv_path.open("w", newline="", encoding="utf-8") as handle:
            writer = csv.DictWriter(handle, fieldnames=list(csv_rows[0]), lineterminator="\n")
            writer.writeheader()
            writer.writerows(csv_rows)
    return "\n".join(lines)


NAN_LAYOUT_CASES = {
    "nanmin.columns_out": ("nanmin", 0),
    "nanmax.columns_out": ("nanmax", 0),
    "nansum.rows_out": ("nansum", 1),
}

NAN_STRIDED_ROW_CASES = {
    f"{name}.rows_out_step_{step}": (name, step)
    for name in ("nanmin", "nanmax")
    for step in (-1, 2)
}

CUMULATIVE_LAYOUT_CASES = {
    "cumsum.reversed_out": ("cumsum", None, "reversed"),
    "cumprod.columns_out": ("cumprod", 0, "packed"),
    "cumsum.transposed_out": ("cumsum", 0, "transposed"),
}

TRUTH_LAYOUT_CASES = {
    "argwhere.strided": ("argwhere", "reversed batches, stepped last axis"),
    "nonzero.strided": ("nonzero", "reversed batches, stepped last axis"),
    "count_nonzero.strided_axis": ("count_nonzero", "stepped last axis, axis 0"),
    "count_nonzero.packed_columns": ("count_nonzero", "packed, axis 0"),
    "any.strided_zeros": ("any", "stepped last axis, all zeros"),
}

ORDER_LAYOUT_CASES = {
    "argmin.reversed": ("argmin", "8 × 16 float64, reversed", "256 × 128 float64, reversed"),
    "argmax.rows": ("argmax", "8 × 16 float64, axis 1", "256 × 128 float64, axis 1"),
    "searchsorted.strided_int": (
        "searchsorted", "64 int64 values, 4 × 4 queries, strided",
        "4,096 int64 values, 32 × 32 queries, strided",
    ),
    "searchsorted.strided_float": (
        "searchsorted", "64 float64 values, 4 × 4 queries, strided",
        "4,096 float64 values, 32 × 32 queries, strided",
    ),
}

COLUMN_MAJOR_CASES = {
    **{
        f"{name}.column_major": (name, np.float64, 2)
        for name in (
            "add", "subtract", "multiply", "divide", "less", "less_equal", "equal",
            "not_equal", "greater", "greater_equal", "logical_and", "logical_or", "logical_xor",
        )
    },
    **{
        f"{name}.column_major": (name, np.float64, 1)
        for name in ("absolute", "negative", "square", "sqrt", "floor", "logical_not")
    },
    **{
        f"{name}.column_major": (name, np.int64, 2)
        for name in ("bitwise_and", "bitwise_or", "bitwise_xor")
    },
    "invert.column_major": ("invert", np.int64, 1),
    "add.column_major_int": ("add", np.int64, 2),
}
# A complete worker block can hide a serial replay of the entire array.
# Mirror the column-major matrix on lengths with a partial final block.
COLUMN_MAJOR_CASES.update({
    f"{name}_tail": case for name, case in COLUMN_MAJOR_CASES.items()
})
COLUMN_MAJOR_CASES.update({
    f"{name}_out": case for name, case in COLUMN_MAJOR_CASES.items()
})

SORT_LAYOUT_CASES = {
    "sort.narrow_columns": ("sort", "narrow", "int64, 13 distinct keys"),
    "argsort.narrow_columns": ("argsort", "narrow", "int64, 13 distinct keys"),
    "sort.wide_columns": ("sort", "wide", "int64, wide range"),
    "argsort.wide_columns": ("argsort", "wide", "int64, wide range"),
    "sort.boolean_columns": ("sort", "bool", "bool"),
    "argsort.boolean_columns": ("argsort", "bool", "bool"),
    "sort.float_columns": ("sort", "float", "finite float64"),
    "argsort.float_columns": ("argsort", "float", "finite float64"),
}

BOOLEAN_CONTRACTION_CASES = {
    "dot.boolean_early": ("dot", "stepped bool vectors, first pair true"),
    "dot.boolean_disjoint": ("dot", "stepped bool vectors, no shared true value"),
    "vecdot.boolean_early": ("vecdot", "stepped bool vectors, first pair true"),
    "inner.boolean_rows": ("inner", "8 × 8 Boolean inner products"),
}


def _sort_layout_length(distribution, size):
    if size == 3:
        return 16
    return 256 if distribution in ("wide", "float") else 64


TYPED_INDEX_CASES = {
    "take.stepped_indices": ("take", "reversed float64 vector, stepped int64 indices"),
    "take.sparse_reversed_source": ("take", "65,536-element reversed float64 vector"),
    "take.boolean_indices": ("take", "reversed float64 vector, Boolean indices"),
    "take.wrapped_columns": ("take", "transposed int64 matrix, wrap mode"),
    "take.multidimensional_indices": ("take", "int64 matrix, reversed 3D int64 indices"),
    "unravel_index.stepped": ("unravel_index", "strided int64 matrix, C order"),
    "repeat.stepped_counts": ("repeat", "int64 vector, strided int64 counts"),
}

STRIDED_TRANSCENDENTAL_OUTPUT_CASES = {
    "sin.stepped_out": "sin",
    "sqrt.stepped_out": "sqrt",
}

STRIDED_UNARY_OUTPUT_CASES = {
    "negative.strided_out": ("negative", np.float64, float),
    "absolute.strided_out": ("absolute", np.int64, int),
    "invert.strided_out": ("invert", np.int64, int),
    "invert.strided_bool_out": ("invert", np.bool_, bool),
    "positive.strided_out": ("positive", np.float64, float),
}

MIXED_ASSIGNMENT_CASES = {
    "assignment.mixed_strided": ("Slice assignment", "reversed middle axis"),
    "assignment.mixed_rows": ("Row scatter", "reversed row indices"),
}

NORM_LAYOUT_CASES = {
    "linalg.norm.general_order": {3: ((4, 8), 2.5, 1), 1024: ((32, 64), 2.5, 1)},
    "linalg.norm.nuclear": {3: ((8, 6), "nuc", None), 1024: ((24, 18), "nuc", None)},
}

BOOLEAN_COUNT_CASES = {
    "squared_length.packed_bool": ("squared_length", "packed", 1),
    "squared_length.stepped_bool": ("squared_length", "stepped", -2),
    "count_nonzero.packed_bool": ("count_nonzero", "packed", 1),
    "sum.packed_bool": ("sum", "packed", 1),
}

ADD_VECTOR_OUTPUT_LENGTHS = {3: 1024, 1024: 32768}

TYPED_AXIS_REDUCTION_CASES = {
    "sum.4d_float": ("sum", np.float64),
    "mean.4d_float": ("mean", np.float64),
    "sum.4d_int": ("sum", np.int64),
    "sum.4d_bool": ("sum", np.bool_),
}

TYPED_CONTRACTION_CASES = {
    f"{name}.strided_{np.dtype(dtype).name}": (name, dtype)
    for name in ("dot", "inner")
    for dtype in (np.float64, np.int64)
}

TYPED_VIEW_CASES = {
    "assignment.overlapping": ("Overlapping slice assignment", "{rows} × 31, stepped int64"),
    "assignment.broadcast": ("Broadcast assignment", "4 × {rows} × 32 × 2, stepped float64"),
    "unique.nd_flat": ("unique: multidimensional input", "{rows} × 8 × 4, strided int64, all options"),
    "unique.nd_rows": ("unique: multidimensional rows", "{rows} × 8 × 4, strided int64, all options"),
}

STRIDED_ARRAY_CASES = {
    "ravel_multi_index.broadcast": ("ravel multi index", "broadcast, per-axis modes"),
    "clip.integer_broadcast": ("clip", "int64, broadcast array bounds"),
    "bincount.stepped_weights": ("bincount", "flattened, stepped float64 weights"),
}

STRIDED_QUERY_CASES = {
    "isclose.strided_broadcast": ("isclose", "strided float64, broadcast column"),
    "isclose.strided_broadcast_int": ("isclose", "strided int64, broadcast column"),
    "allclose.strided_broadcast": ("allclose", "strided float64, broadcast column"),
    "interp.strided_short_samples": ("interp", "strided float64 queries, 2 samples"),
    "interp.strided_long_samples": ("interp", "strided float64 queries, 128 samples"),
}

PREDICATE_LAYOUT_CASES = {
    "isnan.strided": ("isnan", np.float64, "float64", "stepped"),
    "isfinite.strided_int": ("isfinite", np.int64, "int64", "stepped"),
    "signbit.strided_int": ("signbit", np.int64, "int64", "stepped"),
    "contains.strided_float": ("contains", np.float64, "float64, absent value", "stepped"),
    "isfinite.transposed": ("isfinite", np.float64, "float64", "transposed"),
    **{
        f"{operation}.transposed_keep": (operation, np.float64, "float64", "transposed_keep")
        for operation in ("isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf")
    },
    **{
        f"{operation}.reversed_float": (operation, np.float64, "float64", "fully reversed")
        for operation in ("isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf")
    },
}

BROADCAST_ROW_CASES = {
    "add.broadcast_row": ("add", "float64/int64"),
    "multiply.broadcast_row": ("multiply", "float64/float64"),
    "divide.broadcast_row": ("divide", "float64/float64"),
    "remainder.broadcast_row": ("remainder", "float64/float64"),
    "floor_divide.broadcast_row": ("floor_divide", "int64/int64"),
    "power.broadcast_row": ("power", "int64/int64"),
    "minimum.broadcast_row": ("minimum", "float64/float64"),
    "less.broadcast_row": ("less", "float64/float64"),
    "where.broadcast_row": ("where", "Boolean row mask, float64 and scalar"),
    "clip.broadcast_row": ("clip", "float64, row bounds"),
}

# Keep the handoff cases unchanged. Add adjacent widths and matching out= calls.
AUDIT_BROADCAST_CASES = {
    f"audit.{operation}.{width}.{mode}": (operation, width, mode == "out")
    for operation in ("divide", "add", "multiply", "less", "minimum")
    for width in (2, 3, 4)
    for mode in ("allocate", "out")
    if mode == "out" or width != 3 or operation == "add"
}

COLUMN_ROW_CASES = {
    f"column_row.{operation}.{width}.{direction}.{mode}": (
        operation, width, direction == "reverse", mode == "out"
    )
    for operation in ("add", "subtract", "multiply", "divide", "minimum", "maximum", "less",
                      "logical_and", "logical_or", "logical_xor")
    for width in (2, 3, 4, 8, 9)
    for direction in (("forward", "reverse") if operation in ("subtract", "divide", "less") else ("forward",))
    for mode in ("allocate", "out")
}

MATRIX_COLUMN_CASES = {
    f"matrix_column.{operation}.{width}.{direction}.{mode}": (
        operation, width, direction == "reverse", mode == "out"
    )
    for operation in ("add", "subtract", "multiply", "divide", "minimum", "maximum", "less",
                      "logical_and", "logical_or", "logical_xor")
    for width in (3, 9)
    for direction in (("forward", "reverse") if operation in ("subtract", "divide", "less") else ("forward",))
    for mode in ("allocate", "out")
}
IRREGULAR_EXTREMA_CASES = {
    f"irregular_extrema.{operation}.{width}.{direction}.{mode}": (
        operation, width, direction == "reverse", mode == "out"
    )
    for operation in ("minimum", "maximum")
    for width in (9, 17)
    for direction in ("forward", "reverse")
    for mode in ("allocate", "out")
}
BROADCAST_WORKLOAD_CASES = {
    **COLUMN_ROW_CASES, **MATRIX_COLUMN_CASES, **IRREGULAR_EXTREMA_CASES,
}


def _irregular_extrema_values(rows, width):
    rng = np.random.default_rng(20261221)
    return rng.uniform(-100.0, 100.0, (rows, width)), rng.uniform(-100.0, 100.0, width)

SUPPLEMENTAL_CASES = (
    "asarray", "ascontiguousarray", "empty_like", "ones_like", "full",
    "full_like", "eye", "identity", "atleast_1d", "atleast_2d",
    "concatenate", "vstack", "column_stack", "any", "mean", "prod", "ptp",
    "nansum", "roll", "roll.2d", "cumsum",
    *CUMULATIVE_LAYOUT_CASES,
    "isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf",
    "square", "fabs", "array_equal", "array_equiv", "outer",
    "log", "log10", "log2", "log1p", "exp", "expm1", "arcsin", "arcsinh",
    "arctan", "sinh", "trunc",
    "transpose", "moveaxis", "rollaxis", "expand_dims", "squeeze", "flip",
    "fliplr", "shape", "ndim", "size", "iterable", "reshape", "copy",
    "broadcast_to", "broadcast_arrays", "broadcast_shapes",
    "tile", "tile.2d", "sum.bool_rows_out", "repeat", "repeat.rows", "repeat.columns",
    "repeat.boolean_columns",
    "split", "array_split",
    "diff", "diag", "diagflat", "diagonal", "trace", "nonzero",
    "flatnonzero", "count_nonzero",
    *TRUTH_LAYOUT_CASES,
    "isclose", "allclose", "argmin", "argmax",
    "bincount", "searchsorted", "operator.matmul",
    *ORDER_LAYOUT_CASES,
    *COLUMN_MAJOR_CASES,
    *BROADCAST_ROW_CASES, *AUDIT_BROADCAST_CASES, *BROADCAST_WORKLOAD_CASES, "minimum.columns",
    *TEMPORARY_CASES,
    *SORT_LAYOUT_CASES,
    *BOOLEAN_CONTRACTION_CASES,
    *TYPED_INDEX_CASES,
    *STRIDED_ARRAY_CASES,
    *STRIDED_QUERY_CASES,
    *STRIDED_TRANSCENDENTAL_OUTPUT_CASES,
    *STRIDED_UNARY_OUTPUT_CASES,
    *MIXED_ASSIGNMENT_CASES,
    *NORM_LAYOUT_CASES,
    *BOOLEAN_COUNT_CASES, "add.vector_out",
    *TYPED_AXIS_REDUCTION_CASES,
    *TYPED_CONTRACTION_CASES,
    *TYPED_VIEW_CASES,
    *PREDICATE_LAYOUT_CASES,
    "meshgrid", "indices", "vecdot",
    "float64", "int64", "intp", "bool",
    "fmax", "fmin", "fmin.different", "copysign",
    "isscalar",
    "nanmin", "nanmax", "nanmin.rows_out", "nanmax.rows_out",
    *NAN_STRIDED_ROW_CASES,
    *NAN_LAYOUT_CASES,
    "var", "std",
    "take",
    "rint", "inner",
    "unravel_index", "ravel_multi_index",
    "sort", "argsort", "interp", "interp.unordered", "interp.periodic",
    "frombuffer", "frombuffer.writable", "frombuffer.offset",
    "around", "round.decimals", "around.decimals",
    "method.transpose", "method.any", "method.mean", "method.prod", "method.readonly_view",
    "method.tolist.rows", "method.tolist.rows.int",
    "method.tolistoftuples", "method.tolistoftuples.int", "fromiter",
    "random.rand", "random.uniform", "random.randint", "random.seed",
    "coplanar",
)


def _np_coplanar(points):
    """NumPy coplanarity check using an absolute tolerance of 1e-12."""
    if len(points) < 4:
        return True
    v0, v1, v2 = points[0], points[1], points[2]
    normal = np.cross(v1 - v0, v2 - v0)
    for v in points[3:]:
        if abs(np.dot(normal, v - v0)) > 1e-12:
            return False
    return True


def _column_major_shape(name, size):
    if name.removesuffix("_out").endswith("_tail"):
        return (15, 9) if size == 3 else (99, 331)
    return (16, 8) if size == 3 else (128, 256)


def _supplemental_case(name, size, module):
    if name in TEMPORARY_CASES:
        return temporary_case(name, size, module)
    import nvarray as qa

    if name in AUDIT_BROADCAST_CASES:
        operation, width, reuse = AUDIT_BROADCAST_CASES[name]
        matrix = module.array((np.arange(size * width).reshape(size, width) % 11 - 5).astype(float))
        row = module.array([2.7, 5.4, 1.0, 3.7][:width])
        function = getattr(module, operation)
        if reuse:
            output = module.empty(matrix.shape, dtype=bool if operation == "less" else float)
            return _mark_output(lambda: function(matrix, row, out=output), output)
        return lambda: function(matrix, row)
    if name in BROADCAST_WORKLOAD_CASES:
        operation, width, reverse, reuse = BROADCAST_WORKLOAD_CASES[name]
        if name in IRREGULAR_EXTREMA_CASES:
            values, bounds = _irregular_extrema_values(size, width)
            matrix, row = module.array(values)[::-1, ::-1], module.array(bounds)[::-1]
            args = (row, matrix) if reverse else (matrix, row)
            function = getattr(module, operation)
            if reuse:
                output = module.empty((size, width * 2))[:, ::2]
                return _mark_output(lambda: function(*args, out=output), output)
            if module is np:
                return lambda: function(*args, order="C")
            return lambda: function(*args)
        logical = operation.startswith("logical_")
        column_values = np.linspace(0.125, 1.0, size).reshape(size, 1)
        if logical:
            column_values[::3] = 0.0
        column = module.array(column_values)
        if name in MATRIX_COLUMN_CASES:
            matrix_values = np.linspace(0.25, 2.0, size * width).reshape(size, width)
            if logical:
                matrix_values[::4, ::2] = 0.0
            matrix = module.array(matrix_values)
            args = (matrix, column)
        else:
            row = module.array(np.resize([0.0 if logical else 2.7, -5.4, 1.0, 3.7], width))
            args = (column, row)
        if reverse:
            args = args[::-1]
        function = getattr(module, operation)
        if reuse:
            output = module.empty((size, width), dtype=bool if operation == "less" or logical else float)
            return _mark_output(lambda: function(*args, out=output), output)
        return lambda: function(*args)
    if name in BROADCAST_ROW_CASES:
        operation, _ = BROADCAST_ROW_CASES[name]
        integer = operation in ("floor_divide", "power")
        values = (np.arange(size * 3).reshape(size, 3) % 11 - 5).astype(
            np.int64 if integer else np.float64
        )
        value = module.array(values)
        row = module.array(
            [2, 3, 4] if integer or operation == "add" else [2.7, 5.4, 1.0]
        )
        if operation == "where":
            mask = module.array([True, True, False])
            return lambda: module.where(mask, value, 0)
        if operation == "clip":
            lower = -row
            return lambda: module.clip(value, lower, row)
        return lambda: getattr(module, operation)(value, row)
    if name == "minimum.columns":
        left = module.array((np.arange(size, dtype=float) % 11 - 5).reshape(-1, 1))
        right = module.array((np.arange(size, dtype=float) % 7 - 3).reshape(-1, 1))
        return lambda: module.minimum(left, right)
    if name == "coplanar":
        points = [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (0.0, 1.0, 0.0)]
        points += [(float(i), float(i % 11), 0.0) for i in range(1 if size == 3 else size - 3)]
        if size != 3:
            points[-1] = (points[-1][0], points[-1][1], 1.0)
        value = qa.array(points) if module is qa else np.array(points)
        operation = qa.coplanar if module is qa else _np_coplanar
        return lambda: operation(value)
    if name in ("float64", "int64", "intp", "bool"):
        return lambda: getattr(module, name)(size)
    if name in ("method.tolist.rows", "method.tolist.rows.int",
                "method.tolistoftuples", "method.tolistoftuples.int"):
        is_int = name.endswith(".int")
        source = np.arange(size * 3, dtype=np.int64 if is_int else np.float64).reshape(size, 3)
        value = qa.array(source, dtype=int if is_int else float) if module is qa else source
        if name.startswith("method.tolist.rows"):
            return value.tolist
        if module is qa:
            return value.tolistoftuples
        fmt = "=qqq" if is_int else "=ddd"
        return lambda: list(struct.iter_unpack(fmt, value))
    predicate_values = {
        "isnan": (-1.25, np.nan, 2.5),
        "isinf": (-np.inf, 0.0, np.inf),
        "isfinite": (-np.inf, 1.0, np.nan),
        "signbit": (-0.0, -2.5, 1.5),
        "isneginf": (-np.inf, -1.0, np.inf),
        "isposinf": (np.inf, -1.0, np.nan),
    }
    if name in predicate_values:
        source = np.resize(np.asarray(predicate_values[name]), size)
    elif name in ("nansum", "nanmin", "nanmax"):
        source = np.resize(np.array([-2.0, np.nan, 3.0]), size)
    elif name in ("sort", "argsort"):
        source = ((np.arange(size) * 7 + 3) % 11).astype(float)
    elif name in ("log", "log10", "log2", "log1p", "exp", "expm1",
                  "arcsin", "arcsinh", "arctan", "sinh", "trunc"):
        source = np.linspace(0.01, 0.9, size)
    else:
        source = np.arange(size, dtype=float)
    if name in ("frombuffer", "frombuffer.writable", "frombuffer.offset"):
        data = source.tobytes()
        if name == "frombuffer.writable":
            data = bytearray(data)
        if name == "frombuffer.offset":
            data = bytes(8) + data
            return lambda: module.frombuffer(data, count=size, offset=8)
        return lambda: module.frombuffer(data)
    value = qa.array(source) if module is qa else source
    if name in ("round.decimals", "around.decimals"):
        return lambda: getattr(module, name.split(".")[0])(value, decimals=2)
    if name in ("interp", "interp.unordered", "interp.periodic"):
        query_source = source + 0.25
        if name == "interp.unordered":
            query_source = query_source[np.random.default_rng(42).permutation(size)]
        query = module.asarray(query_source)
        if name == "interp.periodic":
            return lambda: module.interp(query, value, value, period=size)
        return lambda: module.interp(query, value, value)
    if name == "operator.matmul":
        return lambda: value @ value
    if name in ("sort", "argsort"):
        return lambda: getattr(module, name)(value, kind="stable")
    if name == "vecdot":
        return lambda: module.vecdot(value, value)
    if name == "meshgrid":
        vector = value[:3] if size == 3 else value[:32]
        return lambda: module.meshgrid(vector, vector)
    if name == "indices":
        side = 2 if size == 3 else 32
        return lambda: module.indices((side, side))
    if name == "bincount":
        integer_value = module.asarray(np.arange(size) % 16, dtype=int)
        return lambda: module.bincount(integer_value)
    if name == "searchsorted":
        return lambda: module.searchsorted(value, value)
    if name == "take":
        indexes = module.asarray(np.arange(size) % size, dtype=int)
        return lambda: module.take(value, indexes)
    if name == "unravel_index":
        indexes = module.asarray(np.arange(size), dtype=int)
        return lambda: module.unravel_index(indexes, (size, 1))
    if name == "ravel_multi_index":
        indexes = module.asarray(np.arange(size), dtype=int)
        return lambda: module.ravel_multi_index((indexes, 0), (size, 1))
    if name == "method.readonly_view":
        if module is np:
            def readonly_view():
                view = value.view()
                view.setflags(write=False)
                return view

            return readonly_view
        return value.readonly_view
    if name.startswith("method."):
        return lambda: getattr(value, name[7:])()
    if name == "fromiter":
        return lambda: module.fromiter(iter(range(size)), dtype=int, count=size)
    if name == "full":
        return lambda: module.full(size, 2.0)
    if name == "roll":
        return lambda: module.roll(value, 1)
    if name in ("diag", "diagflat"):
        vector = value[:3] if size == 3 else value[:32]
        return lambda: getattr(module, name)(vector)
    if name in ("diagonal", "trace"):
        matrix = value.reshape(1, size) if size == 3 else value.reshape(32, 32)
        return lambda: getattr(module, name)(matrix)
    if name in ("transpose", "moveaxis", "rollaxis", "squeeze"):
        matrix = value.reshape(1, 3) if size == 3 else value.reshape(16, 64)
        if name == "squeeze":
            matrix = matrix if size == 3 else matrix.reshape(1, 16, 64)
            return lambda: module.squeeze(matrix)
        if name == "moveaxis":
            return lambda: module.moveaxis(matrix, 0, 1)
        if name == "rollaxis":
            return lambda: module.rollaxis(matrix, 1, 0)
        return lambda: module.transpose(matrix)
    if name == "expand_dims":
        return lambda: module.expand_dims(value, 0)
    if name == "reshape":
        return lambda: module.reshape(value, (1, size))
    if name == "broadcast_to":
        return lambda: module.broadcast_to(value, (2, size))
    if name == "broadcast_arrays":
        return lambda: module.broadcast_arrays(value, value)
    if name == "broadcast_shapes":
        return lambda: module.broadcast_shapes((size, 1), (1, size))
    if name == "roll.2d":
        rows, columns = (8, 12) if size == 3 else (48, 64)
        source = np.arange(rows * columns, dtype=np.int64).reshape(rows, columns)
        value = qa.array(source) if module is qa else source
        return lambda: module.roll(value, (1, -1), axis=(0, 1))
    if name in ("repeat.rows", "repeat.columns"):
        rows, columns = (8, 12) if size == 3 else (48, 64)
        source = np.arange(rows * columns, dtype=np.int64).reshape(rows, columns)
        value = qa.array(source) if module is qa else source
        axis = 0 if name == "repeat.rows" else 1
        return lambda: module.repeat(value, 2, axis=axis)
    if name in ("nanmin.rows_out", "nanmax.rows_out") or name in NAN_STRIDED_ROW_CASES:
        rows, columns = (8, 33) if size == 3 else (512, 64)
        operation_name, step = NAN_STRIDED_ROW_CASES.get(name, (name.split(".")[0], 1))
        storage_columns = columns * abs(step)
        source = np.linspace(-2.0, 3.0, rows * storage_columns).reshape(rows, storage_columns)
        source[:, ::step][:, ::11] = np.nan
        value = qa.array(source) if module is qa else source
        if step != 1:
            value = value[:, ::step]
        output = module.empty(rows)
        operation = getattr(module, operation_name)
        return _mark_output(lambda: operation(value, axis=1, out=output), output)
    if name in NAN_LAYOUT_CASES:
        operation_name, axis = NAN_LAYOUT_CASES[name]
        rows, columns = (8, 33) if size == 3 else (512, 64)
        source = np.linspace(-2.0, 3.0, rows * columns).reshape(rows, columns)
        source[::3, ::11] = np.nan
        value = qa.array(source) if module is qa else source
        output = module.empty(columns if axis == 0 else rows)
        operation = getattr(module, operation_name)
        return _mark_output(lambda: operation(value, axis=axis, out=output), output)
    if name in CUMULATIVE_LAYOUT_CASES:
        operation_name, axis, layout = CUMULATIVE_LAYOUT_CASES[name]
        rows, columns = (8, 12) if size == 3 else (512, 32)
        source = np.linspace(0.95, 1.05, rows * columns).reshape(rows, columns)
        value = qa.array(source) if module is qa else source
        if layout == "reversed":
            value = value[::-1, ::-1]
        elif layout in ("transposed", "transposed_keep"):
            value = value.T
        output = module.empty(rows * columns if axis is None else value.shape)
        operation = getattr(module, operation_name)
        return _mark_output(lambda: operation(value, axis=axis, out=output), output)
    if name in TRUTH_LAYOUT_CASES:
        operation_name, _ = TRUTH_LAYOUT_CASES[name]
        packed = name == "count_nonzero.packed_columns"
        if packed:
            shape = (8, 12) if size == 3 else (512, 64)
        else:
            shape = (3, 6, 8) if size == 3 else (8, 32, 64)
        source = np.zeros(shape, dtype=np.float64)
        if operation_name != "any":
            source[..., ::3, ::5] = 1
        value = qa.asarray(source) if module is qa else source
        if not packed:
            value = value[::-1, :, ::2]
        operation = getattr(module, operation_name)
        if operation_name == "count_nonzero":
            return lambda: operation(value, axis=0)
        return lambda: operation(value)
    if name in ORDER_LAYOUT_CASES:
        operation_name, _, _ = ORDER_LAYOUT_CASES[name]
        operation = getattr(module, operation_name)
        rng = np.random.default_rng(51)
        if operation_name == "searchsorted":
            length, shape = (128, (8, 4)) if size == 3 else (8192, (64, 32))
            dtype = np.int64 if name.endswith("_int") else np.float64
            source = np.arange(length, dtype=dtype)
            queries = rng.integers(0, length, size=shape).astype(dtype)
            value = (qa.asarray(source) if module is qa else source)[::2]
            samples = (qa.asarray(queries) if module is qa else queries).T[:, ::-2]
            return lambda: operation(value, samples, side="left")
        shape = (8, 16) if size == 3 else (256, 128)
        source = rng.standard_normal(shape)
        value = qa.asarray(source) if module is qa else source
        if operation_name == "argmin":
            reversed_value = value[::-1, ::-1]
            return lambda: operation(reversed_value)
        return lambda: operation(value, axis=1)
    if name in SORT_LAYOUT_CASES:
        operation, distribution, _ = SORT_LAYOUT_CASES[name]
        length = _sort_layout_length(distribution, size)
        rng = np.random.default_rng(550)
        limits = {"narrow": (-6, 7), "wide": (-(2**60), 2**60), "bool": (0, 2)}
        if distribution == "float":
            data = rng.standard_normal((length, 128))
        else:
            low, high = limits[distribution]
            data = rng.integers(low, high, (length, 128), dtype=np.int64)
            if distribution == "bool":
                data = data.astype(np.bool_)
        value = (qa.asarray(data) if module is qa else data)[::-1, ::2]
        return lambda: getattr(module, operation)(value, axis=0, kind="stable")
    if name in BOOLEAN_CONTRACTION_CASES:
        operation, _ = BOOLEAN_CONTRACTION_CASES[name]
        length = 64 if size == 3 else 4096
        shape = (8, 2 * length) if operation == "inner" else (2 * length,)
        rng = np.random.default_rng(712)
        left = rng.integers(0, 2, shape, dtype=np.uint8).astype(np.bool_)
        right = rng.integers(0, 2, shape, dtype=np.uint8).astype(np.bool_)
        if name == "dot.boolean_disjoint":
            right = ~left
        elif operation != "inner":
            left[0] = right[0] = True
        a, b = (qa.asarray(left), qa.asarray(right)) if module is qa else (left, right)
        call = getattr(module, operation)
        a, b = a[..., ::2], b[..., ::2]
        return lambda: call(a, b)
    if name in STRIDED_QUERY_CASES:
        operation, _ = STRIDED_QUERY_CASES[name]
        side = 16 if size == 3 else 128
        rng = np.random.default_rng(221)
        data = rng.standard_normal((side, side * 2))
        if name.endswith("_int"):
            data = (data * 16).astype(np.int64)
        value = (qa.asarray(data) if module is qa else data)[::-1, ::2]
        if operation == "interp":
            count = 2 if name == "interp.strided_short_samples" else 128
            points = np.linspace(-4., 4., count)
            samples = rng.standard_normal(count)
            xp, fp = (qa.asarray(points), qa.asarray(samples)) if module is qa else (points, samples)
            return lambda: module.interp(value, xp, fp)
        bound = value[:, :1]
        call = getattr(module, operation)
        return lambda: call(value, bound)
    if name in STRIDED_ARRAY_CASES:
        side = 16 if size == 3 else 64
        rng = np.random.default_rng(451)
        data = rng.integers(-13, 26, (side, side * 2), dtype=np.int64)
        values = qa.asarray(data) if module is qa else data
        if name == "ravel_multi_index.broadcast":
            coordinates = (values[:, :1], values[:1, ::2], values[::-1, ::2] % 13)
            return lambda: module.ravel_multi_index(
                coordinates, (13, 13, 13), mode=("clip", "wrap", "raise"),
            )
        if name == "clip.integer_broadcast":
            lower = values[:, :1] - 1
            upper = values[:1, ::2] + 1
            source = values[::-1, ::2]
            return lambda: module.clip(source, lower, upper)
        bins = (values.ravel() % 13)[::-2]
        data_weights = rng.standard_normal(2 * side * side)
        weights = (qa.asarray(data_weights) if module is qa else data_weights)[::2]
        return lambda: module.bincount(bins, weights=weights)
    if name in STRIDED_TRANSCENDENTAL_OUTPUT_CASES:
        shape = (4, 4 if size == 3 else 512, 16)
        data = np.random.default_rng(113).integers(1, 100, shape, dtype=np.int64)
        value = (qa.asarray(data) if module is qa else data)[::-1, :, ::2]
        output = module.empty(shape)[:, :, ::2]
        operation = getattr(module, STRIDED_TRANSCENDENTAL_OUTPUT_CASES[name])
        return _mark_output(lambda: operation(value, out=output), output)
    if name in STRIDED_UNARY_OUTPUT_CASES:
        operation_name, dtype, native_dtype = STRIDED_UNARY_OUTPUT_CASES[name]
        shape = (4, 4 if size == 3 else 512, 16)
        data = ((np.arange(np.prod(shape)).reshape(shape) % 128) - 50).astype(dtype)
        value = (qa.asarray(data) if module is qa else data)[::-1, :, ::-2]
        output = module.empty(shape, dtype=native_dtype if module is qa else dtype)[:, :, ::2]
        operation = getattr(module, operation_name)
        return _mark_output(lambda: operation(value, out=output), output)
    if name in MIXED_ASSIGNMENT_CASES:
        shape = (4, 4, 8) if size == 3 else (64, 48, 8)
        source = module.asarray(np.random.default_rng(42).integers(-100, 100, size=shape))
        target = module.empty(shape, dtype=float)
        if name == "assignment.mixed_strided":
            key = (slice(None), slice(None, None, -1), slice(None))
        else:
            key = module.asarray(np.arange(shape[0] - 1, -1, -1, dtype=np.int64))

        def assign():
            target[key] = source
            return target

        return assign
    if name in NORM_LAYOUT_CASES:
        shape, order, axis = NORM_LAYOUT_CASES[name][size]
        rng = np.random.default_rng(42)
        values = rng.standard_normal(shape) if order == "nuc" else rng.uniform(0.3, 2.0, shape)
        source = module.asarray(values)
        return lambda: module.linalg.norm(source, ord=order, axis=axis)
    if name == "add.vector_out":
        length = ADD_VECTOR_OUTPUT_LENGTHS[size]
        rng = np.random.default_rng(1730)
        left, right = (module.array(rng.uniform(-1.0, 1.0, length)) for _ in range(2))
        output = module.empty(length, dtype=float)
        return _mark_output(lambda: module.add(left, right, out=output), output)
    if name in BOOLEAN_COUNT_CASES:
        length = 128 if size == 3 else 16384
        operation_name, _, step = BOOLEAN_COUNT_CASES[name]
        data = np.random.default_rng(113).integers(0, 2, length * abs(step)).astype(bool)
        value = (qa.asarray(data) if module is qa else data)[::step]
        if module is np and operation_name == "squared_length":
            operation_name = "count_nonzero"
        operation = getattr(module, operation_name)
        return lambda: operation(value)
    if name in TYPED_AXIS_REDUCTION_CASES:
        operation_name, dtype = TYPED_AXIS_REDUCTION_CASES[name]
        rows = 4 if size == 3 else 32
        data = (np.arange(4 * rows * 16 * 16).reshape(4, rows, 16, 16) % 41).astype(dtype)
        value = (qa.asarray(data) if module is qa else data)[::-1, :, ::2, ::-2]
        options = {"dtype": bool} if dtype is np.bool_ else {}
        operation = getattr(module, operation_name)
        return lambda: operation(value, axis=(0, 2), **options)
    if name in TYPED_CONTRACTION_CASES:
        operation_name, dtype = TYPED_CONTRACTION_CASES[name]
        rows = 4 if size == 3 else 32
        first = (np.arange(rows * 4 * 256).reshape(rows, 4, 256) % 13).astype(dtype)
        second = (np.arange(16 * 256).reshape(16, 256) % 11).astype(dtype)
        left = (qa.asarray(first) if module is qa else first)[:, ::-1, ::2]
        right = (qa.asarray(second) if module is qa else second)[:, ::2]
        if operation_name == "dot":
            right = right.T
        operation = getattr(module, operation_name)
        return lambda: operation(left, right)
    if name in TYPED_VIEW_CASES:
        rows = 8 if size == 3 else 128
        if name == "assignment.overlapping":
            data = np.arange(rows * 64, dtype=np.int64).reshape(rows, 64)
            value = qa.asarray(data) if module is qa else data
            destination, source = value[:, 2::2], value[:, :-2:2]
        elif name == "assignment.broadcast":
            data = np.arange(64, dtype=np.float64).reshape(1, 32, 2)
            value = module.zeros((4, rows, 64, 2))
            destination = value[:, :, ::2, :]
            source = qa.asarray(data) if module is qa else data
        else:
            data = np.random.default_rng(902).integers(-6, 7, (rows, 8, 8), dtype=np.int64)
            value = (qa.asarray(data) if module is qa else data)[::-1, :, ::-2]
            axis = 0 if name == "unique.nd_rows" else None
            return lambda: module.unique(
                value, axis=axis, return_index=True, return_inverse=True, return_counts=True,
            )

        def assign_view():
            destination[...] = source
            return value

        return assign_view
    if name in TYPED_INDEX_CASES:
        count = 32 if size == 3 else 1024
        rng = np.random.default_rng(553)
        if name == "unravel_index.stepped":
            dims = (17, 23, 9)
            data = rng.integers(0, math.prod(dims), (count // 2, 4), dtype=np.int64)
            indices = (qa.asarray(data) if module is qa else data)[::-1, ::2]
            return lambda: module.unravel_index(indices, dims)
        if name == "repeat.stepped_counts":
            data = np.arange(count, dtype=np.int64)
            counts = rng.integers(0, 4, count * 2, dtype=np.int64)
            values = qa.asarray(data) if module is qa else data
            steps = (qa.asarray(counts) if module is qa else counts)[::-2]
            return lambda: module.repeat(values, steps)
        if name == "take.wrapped_columns":
            data = np.arange(64 * 96, dtype=np.int64).reshape(64, 96)
            keys = rng.integers(-128, 128, count * 2, dtype=np.int64)
            values = (qa.asarray(data) if module is qa else data).T
            indices = (qa.asarray(keys) if module is qa else keys)[::-2]
            return lambda: module.take(values, indices, axis=1, mode="wrap")
        if name == "take.multidimensional_indices":
            data = np.arange(256, dtype=np.int64).reshape(1, 256)
            keys = rng.integers(-256, 256, (count // 8, 8, 2), dtype=np.int64)
            values = qa.asarray(data) if module is qa else data
            indices = (qa.asarray(keys) if module is qa else keys)[::-1, :, ::2]
            return lambda: module.take(values, indices, axis=1)
        if name == "take.sparse_reversed_source":
            data = np.arange(131072, dtype=np.float64)
            keys = rng.integers(-65536, 65536, count * 2, dtype=np.int64)
            values = (qa.asarray(data) if module is qa else data)[::-2]
            indices = (qa.asarray(keys) if module is qa else keys)[::2]
            return lambda: module.take(values, indices)
        data = np.arange(16384, dtype=np.float64)
        keys = rng.integers(-8192, 8192, (count // 2, 4), dtype=np.int64)
        if name == "take.boolean_indices":
            keys = (keys > 0) if module is qa else (keys > 0).astype(np.int64)
        values = (qa.asarray(data) if module is qa else data)[::-2]
        indices = (qa.asarray(keys) if module is qa else keys)[:, ::2]
        return lambda: module.take(values, indices)
    if name in COLUMN_MAJOR_CASES:
        operation_name, dtype, count = COLUMN_MAJOR_CASES[name]
        shape = _column_major_shape(name, size)[::-1]
        rng = np.random.default_rng(9021)
        sources = [rng.uniform(0.1, 0.9, shape) for _ in range(count)]
        if dtype is np.int64:
            sources = [(source * 1600 - 800).astype(dtype) for source in sources]
        elif operation_name.startswith("logical_"):
            for source in sources:
                source[::5, ::3] = 0
        values = tuple((qa.asarray(source) if module is qa else source).T for source in sources)
        operation = getattr(module, operation_name)
        if name.endswith("_out"):
            empty = np.empty(0, dtype=dtype)
            result_dtype = getattr(np, operation_name)(*((empty,) * count)).dtype
            output_kind = {"b": bool, "i": int, "f": float}[result_dtype.kind]
            output = module.empty(shape, dtype=output_kind).T
            return _mark_output(lambda: operation(*values, out=output, order="K"), output)
        return lambda: operation(*values, order="K")
    if name in PREDICATE_LAYOUT_CASES:
        operation_name, dtype, _, layout = PREDICATE_LAYOUT_CASES[name]
        if layout == "stepped":
            shape = (4, 8, 8) if size == 3 else (4, 32, 64)
        else:
            shape = (8, 16) if size == 3 else (256, 128)
        source = ((np.arange(np.prod(shape)) % 101) - 50).astype(dtype).reshape(shape)
        if operation_name == "isnan":
            if layout == "stepped":
                source[::2, ::7, ::3] = np.nan
            else:
                source[::7, ::3] = np.nan
        value = qa.asarray(source) if module is qa else source
        if layout == "stepped":
            value = value[::-1, :, ::2]
        elif layout in ("transposed", "transposed_keep"):
            value = value.T
        else:
            value = value[::-1, ::-1]
        if operation_name == "contains":
            return lambda: 1_000.0 in value
        operation = getattr(module, operation_name)
        if layout == "transposed_keep" and (module is qa or isinstance(operation, np.ufunc)):
            return lambda: operation(value, order="K")
        if layout == "transposed" and module is np:
            return lambda: operation(value, order="C")
        return lambda: operation(value)
    if name == "tile.2d":
        rows, columns = (2, 3) if size == 3 else (48, 64)
        source = np.arange(rows * columns, dtype=np.int64).reshape(rows, columns)
        value = qa.array(source) if module is qa else source
        reps = (2, 2) if size == 3 else (2, 3)
        return lambda: module.tile(value, reps)
    if name == "sum.bool_rows_out":
        rows = 8 if size == 3 else 512
        source = (np.arange(rows * 64) % 7 < 3).reshape(rows, 64)
        value = qa.array(source) if module is qa else source
        output = module.empty(rows, dtype=int)
        return _mark_output(lambda: module.sum(value, axis=(1,), dtype=int, out=output), output)
    if name == "repeat.boolean_columns":
        shape = (8, 12) if size == 3 else (64, 48)
        rng = np.random.default_rng(42)
        value = module.asarray(rng.random(shape) > 0.6)[::-1, ::-1]
        counts = rng.integers(0, 4, size=shape[1])
        return lambda: module.repeat(value, counts, axis=1)
    if name in ("tile", "repeat"):
        return lambda: getattr(module, name)(value, 2)
    if name in ("split", "array_split"):
        return lambda: getattr(module, name)(value, 3 if size == 3 else 4)
    if name == "fliplr":
        matrix = value.reshape(1, size)
        return lambda: module.fliplr(matrix)
    if name == "full_like":
        return lambda: module.full_like(value, 2.0)
    if name in ("eye", "identity"):
        side = 2 if size == 3 else 32
        return lambda: getattr(module, name)(side)
    if name in ("concatenate", "vstack", "column_stack"):
        return lambda: getattr(module, name)((value, value))
    if name == "fmin.different":
        other_source = source[::-1].copy()
        other = qa.array(other_source) if module is qa else other_source
        return lambda: module.fmin(value, other)
    if name in ("array_equal", "array_equiv", "isclose", "allclose"):
        other_source = source.copy()
        other_source[::4] = np.nextafter(other_source[::4], np.inf)
        other_source[1::4] += 0.25
        other = qa.array(other_source) if module is qa else other_source
        return lambda: getattr(module, name)(value, other)
    if name in ("outer", "inner", "fmax", "fmin", "copysign"):
        other_source = (np.arange(size) * 7 % 13 - 2).astype(float)
        if name == "outer":
            other_source = other_source[:3]
        other = qa.array(other_source) if module is qa else other_source
        return lambda: getattr(module, name)(value, other)
    if name == "random.rand":
        return lambda: module.random.rand(size)
    if name == "random.uniform":
        return lambda: module.random.uniform(-1.0, 1.0, size=size)
    if name == "random.randint":
        return lambda: module.random.randint(0, 100, size=size)
    if name == "random.seed":
        return lambda: module.random.seed(123)
    return lambda: getattr(module, name)(value)


def _paired_benchmark_rows(numpy_run, nvarray_run, fullname, params, *, iterations=200, rounds=6):
    def reuse(run):
        return getattr(run, "output_reuse", has_output(getattr(run, "keywords", None) or {}))

    if reuse(numpy_run) != reuse(nvarray_run):
        raise ValueError(f"Destination mode differs between backends: {params}")
    timers = (timeit.Timer(numpy_run), timeit.Timer(nvarray_run))
    samples = ([], [])
    for round_number in range(rounds):
        for backend in (round_number % 2, 1 - round_number % 2):
            samples[backend].append(timers[backend].timeit(number=iterations) / iterations)
    return [
        {
            "fullname": fullname,
            "params": {**params, "backend": backend},
            "stats": {"median": statistics.median(times), "data": times},
            "extra_info": {"output_reuse": reuse(numpy_run)},
        }
        for backend, times in zip(("numpy", "nvarray"), samples)
    ]


def benchmark_public_output():
    """Time reuse of the same output fixture with alternating backends."""
    import nvarray as qa
    from tests.test_output_api import CASES, output_case

    results = []
    for name in CASES:
        for size in (8, 512):
            runs = []
            for module in (np, qa):
                operation, args, options, expected = output_case(name, size, module)
                run = partial(operation, *args, **options)
                actual = run()
                if name == "divmod":
                    for item, destination, reference in zip(actual, options["out"], expected, strict=True):
                        assert item is destination
                        np.testing.assert_allclose(item, reference, rtol=1e-12, atol=1e-12)
                else:
                    assert actual is options["out"]
                    np.testing.assert_allclose(actual, expected, rtol=1e-12, atol=1e-12)
                runs.append(run)
            results.extend(_paired_benchmark_rows(
                *runs, "tests/test_output_api.py::test_public_output_benchmark",
                {"name": name, "size": size},
            ))
    return results


def benchmark_supplemental():
    """Time the supplemental NumPy and nvarray cases."""
    import nvarray as qa

    results = []
    for label, size, *arguments in guard_cases.cases():
        functions = guard_cases.pair(qa, size, *arguments)
        with warnings.catch_warnings():
            if arguments[0] == "mean":
                warnings.simplefilter("ignore", RuntimeWarning)
            results.extend(_paired_benchmark_rows(
                *functions, "benchmarks.guard_cases", {"name": label, "size": size},
            ))
    for case in bulk_paths.cases():
        functions = bulk_paths.pair(qa, case)
        if isinstance(case, bulk_paths.BufferCase):
            iterations = 50
        elif case.operation in ("stack", "where", "argmax", "argmin"):
            iterations = max(3, min(100, 100000 // int(np.prod(case.shape))))
        else:
            iterations = max(3, min(200, 200000 // case.size))
        results.extend(_paired_benchmark_rows(
            *functions, "benchmarks.bulk_paths",
            {"name": case.name, "size": case.size, "inputs": case.inputs},
            iterations=iterations,
            rounds=7,
        ))
    for size, case, args, options in ranges.cases():
        functions = ranges.pair(qa, size, case, args, options)
        results.extend(_paired_benchmark_rows(
            *functions, "benchmarks.ranges", {"name": case, "size": size},
        ))
    for name in SUPPLEMENTAL_CASES:
        if name in TEMPORARY_CASES:
            sizes = TEMPORARY_SIZES
        elif name in BROADCAST_ROW_CASES or name in AUDIT_BROADCAST_CASES or name in BROADCAST_WORKLOAD_CASES or name == "minimum.columns":
            sizes = (512, 35937)
        else:
            sizes = (3,) if name == "random.seed" else (3, 1024)
        for size in sizes:
            nvarray_run = _supplemental_case(name, size, qa)
            numpy_run = _supplemental_case(name, size, np)
            if name not in ("empty_like", "random.rand", "random.uniform",
                            "random.randint", "random.seed"):
                actual, expected = nvarray_run(), numpy_run()
                if isinstance(actual, tuple) and isinstance(expected, tuple):
                    for actual_part, expected_part in zip(actual, expected, strict=True):
                        np.testing.assert_allclose(actual_part, expected_part)
                else:
                    np.testing.assert_allclose(actual, expected)
                if name in AUDIT_BROADCAST_CASES:
                    assert actual.shape == expected.shape
                    assert np.dtype(actual.dtype) == expected.dtype
                    if AUDIT_BROADCAST_CASES[name][2]:
                        assert nvarray_run() is actual
                        assert numpy_run() is expected
                if name in BROADCAST_WORKLOAD_CASES:
                    assert actual.shape == expected.shape
                    assert np.dtype(actual.dtype) == expected.dtype
                    if BROADCAST_WORKLOAD_CASES[name][3]:
                        assert nvarray_run() is actual
                        assert numpy_run() is expected
                if name in COLUMN_MAJOR_CASES:
                    actual = np.asarray(actual)
                    if not expected.flags.f_contiguous or (
                        actual.dtype, actual.strides
                    ) != (expected.dtype, expected.strides):
                        raise AssertionError(f"Mismatched column-major output for {name}")
            if name in TEMPORARY_CASES:
                # Separate processes keep allocator adaptation and retained
                # buffers from one backend out of the other backend's run.
                _, _, reuse = TEMPORARY_CASES[name]
                if reuse:
                    assert nvarray_run() is actual
                    assert numpy_run() is expected
                for backend in ("numpy", "nvarray"):
                    timing = json.loads(subprocess.check_output(
                        [sys.executable, "-m", "benchmarks.temporary_arrays", name, str(size), backend],
                        cwd=ROOT, text=True,
                    ))
                    results.append({
                        "fullname": "tests/test_full_benchmark.py::test_full_operation_benchmark",
                        "params": {"name": name, "size": size, "backend": backend},
                        "stats": {"median": timing["median"]},
                        "extra_info": {"output_reuse": reuse, "minor_faults": timing["minor_faults"]},
                    })
                continue
            # Longer paired batches reduce scheduling variance in large
            # fixtures that can exercise the worker team.
            large_worker_case = size == 1024 and (
                name in COLUMN_MAJOR_CASES or name in PREDICATE_LAYOUT_CASES or name in MIXED_ASSIGNMENT_CASES
                or name in ("add.vector_out", "sqrt.stepped_out", "linalg.norm.general_order")
            )
            results.extend(_paired_benchmark_rows(
                numpy_run, nvarray_run,
                "tests/test_full_benchmark.py::test_full_operation_benchmark",
                {"name": name, "size": size},
                iterations=1200 if large_worker_case else 200,
                rounds=13 if large_worker_case else 6,
            ))
    return results


def run_benchmark(report_path=REPORT, *, common=False):
    from nvarray import _core

    started_at = datetime.now().astimezone()
    built_common = getattr(_core, "_common_kernels", None)
    if built_common is None:
        raise RuntimeError("rebuild the extension from this checkout before benchmarking")
    if common:
        if Path(_core.__file__).resolve().parent != ROOT / "nvarray":
            raise RuntimeError("the common benchmark must use the extension built in its checkout")
        if not built_common:
            raise RuntimeError("the common benchmark requires a build with NVARRAY_COMMON_KERNELS")
    elif built_common:
        raise RuntimeError("the native benchmark requires a native-kernel build")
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
                "tests/test_vector_math_mode.py",
                "-k", "(test_linear_math_comparison or test_linear_math_tuple_comparison or "
                "test_full_operation_benchmark or test_inplace_new_operator_benchmark or "
                "test_integer_operator_benchmark or "
                "test_multidimensional_selection_layout_benchmark or "
                "test_multidimensional_assignment_benchmark or test_reflected_integer_layout_benchmark or "
                "test_axis_reduction_layout_benchmark or test_broadcast_output_benchmark or "
                "test_public_protocol_benchmark or test_public_truth_benchmark or "
                "test_public_argument_benchmark or "
                "test_new_option_benchmark or "
                "test_transcendental_domain_layout_benchmark or test_knot_operation_benchmark or "
                "test_concatenate_unequal_shapes_benchmark or test_vector_batch_norm_benchmark or "
                "test_vector_math_setting_benchmark) "
                "and not lin_math and not coplanar",
                "--benchmark-enable", "--benchmark-only", "--benchmark-quiet", "--benchmark-min-time=0.001",
                "--benchmark-max-time=0.02", f"--benchmark-json={result}", "-q",
            ],
            cwd=ROOT, env=env, check=True,
        )
        data = json.loads(result.read_text(encoding="utf-8"))
    data["benchmarks"].extend(benchmark_public_output())
    data["benchmarks"].extend(benchmark_supplemental())
    if not data["benchmarks"]:
        raise ValueError("No benchmark results were produced")
    csv_path = target_reports.comparison_path(report_path)
    csv_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(
        chart(data, common=common, started_at=started_at,
              vector_math=not built_common and _core.get_vector_math(),
              csv_path=csv_path),
        encoding="utf-8",
    )
    if destination := os.environ.get("NVARRAY_AUDIT_SAMPLES"):
        import gzip
        from benchmarks.audit_build import build_record

        suffix = "common" if common else "native"
        with gzip.open(f"{destination}-{suffix}.json.gz", "wt", encoding="utf-8") as output:
            json.dump(dict(build=build_record(), rows=data["benchmarks"]), output)
    print(f"Chart saved to {report_path}")
    print(f"Comparison CSV saved to {csv_path}")
    target_summary = target_reports.report(report_path)
    if common:
        print(target_summary.splitlines()[2])
        return
    target_path = target_reports.TARGET_REPORT
    target_path.parent.mkdir(parents=True, exist_ok=True)
    target_path.write_text(target_summary, encoding="utf-8")
    print(f"Target status saved to {target_path}")


def run_common_benchmark(*, verify=False):
    with tempfile.TemporaryDirectory(prefix="nvarray-common-benchmark-") as directory:
        checkout = Path(directory).resolve()
        ignore = shutil.ignore_patterns("__pycache__", "*.pyc", "_core.cpp", "_core.c",
                                        "*.so", "*.pyd", "CURRENT_BENCHMARK_*.md")
        for name in ("nvarray", "tests", "benchmarks", "AI Files/tools"):
            shutil.copytree(ROOT / name, checkout / name, ignore=ignore)
        for name in ("setup.py", "pyproject.toml", "README.md"):
            shutil.copy2(ROOT / name, checkout / name)

        if verify:
            shutil.copy2(ROOT / "AI Files/PUBLIC_API_COVERAGE.csv",
                         checkout / "AI Files/PUBLIC_API_COVERAGE.csv")
        env = os.environ.copy()
        paths = [directory]
        if env.get("PYTHONPATH"):
            paths.append(env["PYTHONPATH"])
        env["PYTHONPATH"] = os.pathsep.join(paths)
        if platform.system() == "Windows":
            env["_CL_"] = f'{env.get("_CL_", "")} /DNVARRAY_COMMON_KERNELS'
        else:
            flags = env.get("CXXFLAGS", sysconfig.get_config_var("CFLAGS") or "")
            env["CXXFLAGS"] = f"{flags} -DNVARRAY_COMMON_KERNELS"
        subprocess.run(
            [sys.executable, "setup.py", "build_ext", "--inplace"],
            cwd=checkout, env=env, check=True,
        )
        if verify:
            subprocess.run([sys.executable, "-m", "pytest", "-q"],
                           cwd=checkout, env=env, check=True)
        subprocess.run(
            [sys.executable, "-c",
             ("from pathlib import Path; import sys; "
              "from benchmarks.full_benchmark import run_benchmark; "
              "run_benchmark(Path(sys.argv[1]), common=True)"),
             str(COMMON_REPORT)],
            cwd=checkout, env=env, check=True,
        )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--common", action="store_true",
                        help="build and benchmark the portable kernels")
    parser.add_argument("--verify-common", action="store_true",
                        help="run the functional suite in the isolated common build before timing")
    args = parser.parse_args()
    if args.verify_common and not args.common:
        parser.error("--verify-common requires --common")
    if args.common:
        run_common_benchmark(verify=args.verify_common)
    else:
        run_benchmark()


if __name__ == "__main__":
    main()
