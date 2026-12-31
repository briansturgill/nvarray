"""Focused shape/layout sweep for discovering native dispatch discontinuities."""

import argparse
import csv
import json
from collections import defaultdict
from pathlib import Path
import platform

import numpy as np

import nvarray as nv
from benchmarks.full_benchmark import _irregular_extrema_values, _mark_output, _paired_benchmark_rows, target_reports


BROADCAST_LAYOUTS = (
    "matrix-row", "row-matrix", "matrix-column", "column-matrix",
    "column-row", "row-column", "reversed-matrix-row", "row-reversed-matrix",
)
IRREGULAR_EXTREMA_LAYOUTS = (
    "irregular-matrix-row", "irregular-row-matrix",
    "irregular-reversed-matrix-row", "irregular-row-reversed-matrix",
)
IRREGULAR_LOGICAL_LAYOUTS = tuple("irregular-logical-" + layout for layout in BROADCAST_LAYOUTS)
BROADCAST_OPERATIONS = (
    "add", "subtract", "multiply", "divide", "minimum", "maximum",
    "less", "less_equal", "greater", "greater_equal", "equal", "not_equal",
    "logical_and", "logical_or", "logical_xor", "floor_divide", "remainder", "power",
)


def broadcast_fixture(module, name, rows, width, layout, mode):
    """Cross independent operand expansion, order and destination layout."""
    if layout in IRREGULAR_LOGICAL_LAYOUTS:
        rng = np.random.default_rng(20261221)
        choices = np.array([-0.0, 0.0, -2.0, 3.0])
        values = rng.choice(choices, size=(rows, width))
        column_values = rng.choice(choices, size=(rows, 1))
        row_values = rng.choice(choices, size=width)
        matrix = module.array(values)
        column = module.array(column_values)
        row = module.array(row_values)
        layout = layout.removeprefix("irregular-logical-")
    else:
        if layout in IRREGULAR_EXTREMA_LAYOUTS:
            # Unpredictable comparison results expose branch-dependent costs.
            values, row_values = _irregular_extrema_values(rows, width)
            layout = layout.removeprefix("irregular-")
        else:
            values = ((np.arange(rows * width).reshape(rows, width) % 13) + 1).astype(float)
            row_values = None
        matrix = module.array(values)
        column = module.array(np.linspace(0.125, 1.0, rows).reshape(rows, 1))
        row = module.array(row_values if row_values is not None else np.arange(1, width + 1, dtype=float))
    operands = {"matrix": matrix, "column": column, "row": row}
    reversed_layout = "reversed" in layout
    if reversed_layout:
        operands["matrix"] = matrix[::-1, ::-1]
        operands["row"] = row[::-1]
    left, right = layout.replace("reversed-", "").split("-")
    args = (operands[left], operands[right])
    operation = getattr(module, name)
    options = {}
    if mode == "reuse":
        expected = np.asarray(operation(*args))
        dtype = {"f": float, "i": int, "b": bool}[expected.dtype.kind]
        if reversed_layout:
            output = module.empty((rows, width * 2), dtype=dtype)[:, ::2]
        else:
            output = module.empty(expected.shape, dtype=dtype)
        options["out"] = output
    elif module is np:
        options["order"] = "C"
    return _mark_output(lambda: operation(*args, **options), options.get("out"))


def fixture(module, name, rows, width, layout, mode):
    if layout in BROADCAST_LAYOUTS or layout in IRREGULAR_EXTREMA_LAYOUTS or layout in IRREGULAR_LOGICAL_LAYOUTS:
        return broadcast_fixture(module, name, rows, width, layout, mode)
    values = (np.arange(rows * width).reshape(rows, width) % 13 - 6).astype(float)
    if name in ("power", "floor_divide", "remainder", "sort", "take"):
        values = values.astype(np.int64)
    if name == "sqrt":
        values = np.abs(values)
    if layout == "stepped":
        a = module.array(np.repeat(values, 2, axis=1))[:, ::2]
    elif layout == "columns":
        a = module.array(values.T.copy()).T
    else:
        a = module.array(values)
    row = module.array(np.arange(2, width + 2, dtype=values.dtype))
    operation = getattr(module, name)
    if name in (
        "add",
        "multiply",
        "divide",
        "less",
        "minimum",
        "power",
        "floor_divide",
        "remainder",
    ):
        args, options = (a, row), {}
    elif name == "clip":
        args, options = (a, -row, row), {}
    elif name == "where":
        mask = module.array(np.arange(width) % 2 == 0)
        args, options = (mask, a, 0), {}
    elif name in ("sum", "mean", "argmax", "amin", "all", "count_nonzero"):
        args, options = (a,), {"axis": 0 if mode.startswith("axis0") else 1}
    elif name == "sort":
        args, options = (a,), {"axis": 1, "kind": "stable"}
    elif name == "take":
        args, options = (a, module.array([width - 1, 0, width // 2])), {"axis": 1}
    else:
        args, options = (a,), {}
    if (
        module is np
        and mode == "allocate"
        and (isinstance(operation, np.ufunc) or name == "clip")
    ):
        options["order"] = "C"
    if mode.endswith("reuse"):
        reference = np.asarray(operation(*args, **options))
        output = module.empty(
            reference.shape,
            dtype={"f": float, "i": int, "b": bool}[reference.dtype.kind],
        )
        options["out"] = output

    def run():
        return operation(*args, **options)

    return _mark_output(run, options.get("out"))


def cases():
    binary = (
        "add",
        "multiply",
        "divide",
        "less",
        "minimum",
        "floor_divide",
        "remainder",
        "power",
        "clip",
    )
    unary = ("negative", "sqrt", "square", "isfinite")
    reduction = ("sum", "mean", "amin", "argmax", "all", "count_nonzero")
    for rows in (512, 4097):
        for width in (2, 3, 4, 8, 9):
            for layout in ("packed", "columns", "stepped"):
                for name in (*binary, *unary):
                    for mode in ("allocate", "reuse"):
                        yield name, rows, width, layout, mode
                for name in reduction:
                    for mode in ("axis0", "axis1"):
                        yield name, rows, width, layout, mode
                    if name != "count_nonzero":
                        yield name, rows, width, layout, "axis1-reuse"
                for name in ("where", "sort", "take"):
                    yield name, rows, width, layout, "allocate"


def broadcast_cases(widths=None, row_counts=None):
    for rows in row_counts or (512, 35937):
        for width in widths or (2, 3, 4, 8, 9):
            for layout in BROADCAST_LAYOUTS:
                for name in BROADCAST_OPERATIONS:
                    for mode in ("allocate", "reuse"):
                        yield name, rows, width, layout, mode
    for rows in row_counts or (512, 35937):
        for width in widths or (2, 3, 4, 8, 9, 17):
            for layout in IRREGULAR_EXTREMA_LAYOUTS:
                for name in ("minimum", "maximum"):
                    for mode in ("allocate", "reuse"):
                        yield name, rows, width, layout, mode


def irregular_logical_cases(widths=None, row_counts=None):
    for rows in row_counts or (512, 35937):
        for width in widths or (2, 3, 4, 8, 9, 17):
            for layout in IRREGULAR_LOGICAL_LAYOUTS:
                for name in ("logical_and", "logical_or", "logical_xor"):
                    for mode in ("allocate", "reuse"):
                        yield name, rows, width, layout, mode


MATH = ("add", "multiply", "minimum", "maximum", "divide")


def differential_sweep(seed=20261221, count=512):
    """Check irregular broadcast shapes, mixed types and offset/reversed views."""
    rng = np.random.default_rng(seed)
    operations = (
        "add",
        "multiply",
        "minimum",
        "maximum",
        "less",
        "equal",
        "logical_and",
        "logical_or",
        "logical_xor",
        "divide",
    )
    types = (np.float64, np.int64, np.bool_)
    for case in range(count):
        rank = int(rng.integers(1, 5))
        shape = tuple(int(rng.choice([0, 1, 2, 3, 4, 5, 9, 33])) for _ in range(rank))
        left_shape, right_shape = [], []
        for dim in shape:
            left_shape.append(dim if rng.integers(2) else 1)
            right_shape.append(dim if left_shape[-1] == 1 or rng.integers(2) else 1)

        def operand(dims, dtype):
            storage_shape = (*dims[:-1], dims[-1] * 2 + 3)
            base = rng.integers(-9, 10, size=storage_shape).astype(dtype)
            # No zeros in numeric divisors. Other operations retain zero values.
            if name == "divide":
                base[base == 0] = 1
            index = (..., slice(1, 1 + 2 * dims[-1], 2))
            x, y = base[index], nv.array(base)[index]
            if rng.integers(2):
                x, y = x[..., ::-1], y[..., ::-1]
            if x.ndim > 1 and rng.integers(2):
                x, y = x[::-1], y[::-1]
            return x, y

        name = operations[int(rng.integers(len(operations)))]
        left_kind, right_kind = (types[int(rng.integers(3))] for _ in range(2))
        a, na = operand(left_shape, left_kind)
        b, nb = operand(right_shape, right_kind)
        # Bools don't take math.
        if np.bool_ in (left_kind, right_kind) and name in MATH:
            continue
        try:
            expected = getattr(np, name)(a, b)
            actual = getattr(nv, name)(na, nb)
            assert (
                actual.shape == expected.shape
                and np.dtype(actual.dtype) == expected.dtype
            )
            np.testing.assert_array_equal(actual, expected)
            dtype = {"f": float, "i": int, "b": bool}[expected.dtype.kind]
            backing = nv.full(
                (*expected.shape[:-1], expected.shape[-1] * 2 + 2), 1, dtype=dtype
            )
            out = backing[..., 1 : 1 + expected.shape[-1] * 2 : 2]
            assert getattr(nv, name)(na, nb, out=out) is out
            np.testing.assert_array_equal(out, expected)
            np.testing.assert_array_equal(np.asarray(backing)[..., ::2], 1)
        except Exception as exc:
            raise AssertionError(
                f"seed={seed}, case={case}, {name}, "
                f"left={a.shape}/{a.dtype}/{a.strides}, right={b.shape}/{b.dtype}/{b.strides}"
            ) from exc
    print(f"{count} seeded differential cases matched NumPy (seed {seed})")


def measure_case(name, rows, width, layout, mode, sweep_target=None):
    try:
        expected_run = fixture(np, name, rows, width, layout, mode)
        native_run = fixture(nv, name, rows, width, layout, mode)
        expected, actual = expected_run(), native_run()
        assert (
            actual.shape == expected.shape and np.dtype(actual.dtype) == expected.dtype
        )
        if name == "power" and expected.dtype.kind == "f":
            np.testing.assert_allclose(actual, expected, rtol=1e-12, atol=0)
        else:
            np.testing.assert_array_equal(actual, expected)
        layout_matches = np.asarray(actual).strides == np.asarray(expected).strides
        if mode.endswith("reuse"):
            assert native_run() is actual
            assert expected_run() is expected
        measurements = _paired_benchmark_rows(
            expected_run, native_run, "", {}, iterations=20, rounds=6
        )
        numpy_time, native_time = (entry["stats"]["median"] for entry in measurements)
        label = f"Output reuse: {name}" if native_run.output_reuse else name
        target, _ = target_reports.target(
            label,
            "float64",
            windows_intel=platform.system() == "Windows"
            and platform.machine().lower() in ("amd64", "x86_64"),
        )
        if sweep_target is not None:
            target = sweep_target
        return dict(
            operation=name, rows=rows, width=width, layout=layout, mode=mode,
            numpy_ns=numpy_time * 1e9, native_ns=native_time * 1e9,
            ratio=numpy_time / native_time, output_layout_matches=layout_matches, target=target,
            dtype=str(np.dtype(actual.dtype)), strides=str(np.asarray(actual).strides),
            output_reuse=native_run.output_reuse,
            numpy_seconds=json.dumps(measurements[0]["stats"]["data"]),
            native_seconds=json.dumps(measurements[1]["stats"]["data"]),
        )
    except Exception as exc:
        raise AssertionError(f"{name}, {rows} × {width}, {layout}, {mode}") from exc



def width_transition_review(source, destination):
    """Rank adjacent sampled widths by normalized native cost, at every ratio."""
    groups = defaultdict(list)
    with source.open(newline="", encoding="utf-8-sig") as stream:
        for row in csv.DictReader(stream):
            groups[tuple(row[key] for key in ("operation", "rows", "layout", "mode"))].append(row)
    transitions = []
    for (operation, rows, layout, mode), records in groups.items():
        records.sort(key=lambda row: int(row["width"]))
        for earlier, later in zip(records, records[1:]):
            first, second = int(earlier["width"]), int(later["width"])
            if first == second:
                raise ValueError(f"Duplicate width {first} for {operation}, {rows}, {layout}, {mode}")
            native_first = float(earlier["native_ns"]) / (int(rows) * first)
            native_second = float(later["native_ns"]) / (int(rows) * second)
            numpy_first = float(earlier["numpy_ns"]) / (int(rows) * first)
            numpy_second = float(later["numpy_ns"]) / (int(rows) * second)
            transitions.append(dict(
                operation=operation, rows=rows, layout=layout, mode=mode,
                earlier_width=first, later_width=second,
                earlier_ratio=float(earlier["ratio"]), later_ratio=float(later["ratio"]),
                earlier_native_ns_per_element=native_first,
                later_native_ns_per_element=native_second,
                native_cost_factor=native_second / native_first,
                earlier_numpy_ns_per_element=numpy_first,
                later_numpy_ns_per_element=numpy_second,
                numpy_cost_factor=numpy_second / numpy_first,
            ))
    if not transitions:
        raise ValueError("The sweep contains no comparable widths")
    transitions.sort(key=lambda row: row["native_cost_factor"], reverse=True)
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(transitions[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(transitions)
    print(f"Ranked {len(transitions)} width transitions, including every NumPy ratio.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, nargs="?")
    parser.add_argument("--differential-only", action="store_true")
    parser.add_argument("--review-widths", type=Path, metavar="SWEEP_CSV",
                        help="Rank width transitions from a saved sweep by native cost per element.")
    parser.add_argument("--broadcast-only", action="store_true",
                        help="Sweep independent column and row broadcasting at application sizes.")
    parser.add_argument("--irregular-logical", action="store_true",
                        help="Sweep irregular true/false masks in row and column broadcasts.")
    parser.add_argument("--operation", action="append", help="Repeat only the named operations.")
    parser.add_argument("--layout", action="append", help="Repeat only the named layouts.")
    parser.add_argument("--width", action="append", type=int, help="Custom broadcast widths.")
    parser.add_argument("--rows", action="append", type=int, help="Custom broadcast row counts.")
    parser.add_argument("--target", type=float,
                        help="Sweep review ratio; defaults to 3.0 for --broadcast-only.")
    parser.add_argument("--seed", type=int, default=20261221)
    args = parser.parse_args()
    if args.review_widths is not None:
        if args.output is None:
            parser.error("supply an output CSV for the width review")
        width_transition_review(args.review_widths, args.output)
        return
    if args.differential_only:
        differential_sweep(args.seed)
        return
    if args.output is None:
        parser.error("supply an output CSV or --differential-only")
    if args.target is not None and args.target <= 0:
        parser.error("--target must be positive")
    sweep_target = args.target if args.target is not None else (3.0 if args.broadcast_only else None)
    if args.width or args.rows:
        if not args.broadcast_only or any(n < 2 for n in (args.width or []) + (args.rows or [])):
            parser.error("--width and --rows require --broadcast-only and values of at least two")
    if args.irregular_logical:
        if not args.broadcast_only:
            parser.error("--irregular-logical requires --broadcast-only")
        available = irregular_logical_cases(args.width, args.rows)
    else:
        available = broadcast_cases(args.width, args.rows) if args.broadcast_only else cases()
    selected = [case for case in available
                if (not args.operation or case[0] in args.operation)
                and (not args.layout or case[3] in args.layout)]
    if not selected:
        parser.error("no matching sweep cases")
    records = []
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w", newline="", encoding="utf-8") as handle:
        for case in selected:
            record = measure_case(*case, sweep_target=sweep_target)
            if not records:
                writer = csv.DictWriter(handle, fieldnames=list(record), lineterminator="\n")
                writer.writeheader()
            writer.writerow(record)
            handle.flush()
            records.append(record)
    misses = [record for record in records if record["ratio"] < record["target"]]
    print(
        f"{len(records)-len(misses)}/{len(records)} cases meet target on {platform.node()}"
    )
    for record in sorted(misses, key=lambda record: record["ratio"])[:20]:
        print(record)
    print("Largest absolute native time losses:")
    for record in sorted(misses, key=lambda record: record["native_ns"] - record["numpy_ns"], reverse=True)[:20]:
        if record["native_ns"] > record["numpy_ns"]:
            print(record)


if __name__ == "__main__":
    main()
