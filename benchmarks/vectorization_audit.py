"""Focused shape/layout sweep for discovering native dispatch discontinuities."""

import argparse
import csv
from pathlib import Path
import platform

import numpy as np

import nvarray as nv
from benchmarks.full_benchmark import _mark_output, _paired_benchmark_rows, target_reports


def fixture(module, name, rows, width, layout, mode):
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


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, nargs="?")
    parser.add_argument("--differential-only", action="store_true")
    parser.add_argument("--seed", type=int, default=20261221)
    args = parser.parse_args()
    if args.differential_only:
        differential_sweep(args.seed)
        return
    if args.output is None:
        parser.error("supply an output CSV or --differential-only")
    records = []
    for name, rows, width, layout, mode in cases():
        expected_run = fixture(np, name, rows, width, layout, mode)
        native_run = fixture(nv, name, rows, width, layout, mode)
        expected, actual = expected_run(), native_run()
        assert (
            actual.shape == expected.shape and np.dtype(actual.dtype) == expected.dtype
        )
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
        records.append(
            dict(
                operation=name,
                rows=rows,
                width=width,
                layout=layout,
                mode=mode,
                numpy_ns=numpy_time * 1e9,
                native_ns=native_time * 1e9,
                ratio=numpy_time / native_time,
                output_layout_matches=layout_matches,
                target=target,
            )
        )
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(
            handle, fieldnames=list(records[0]), lineterminator="\n"
        )
        writer.writeheader()
        writer.writerows(records)
    misses = [record for record in records if record["ratio"] < record["target"]]
    print(
        f"{len(records)-len(misses)}/{len(records)} cases meet target on {platform.node()}"
    )
    for record in sorted(misses, key=lambda record: record["ratio"])[:20]:
        print(record)


if __name__ == "__main__":
    main()
