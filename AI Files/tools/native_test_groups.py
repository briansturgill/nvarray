"""Associate GCC native function and branch hits with named pytest test groups.

Run after vectorization_audit.py --gcov, using the same Python interpreter.
Each group starts with empty GCOV_PREFIX storage. The original full-suite
profile stays available for comparison. Results list the precise pytest
node IDs for each group and executed native functions and branch outcomes.
"""

import argparse
import csv
import gzip
import json
import os
import shutil
from pathlib import Path
import subprocess
import sys

GROUPS = {
    "conversion": "conversion or numpy_buffer or numpy_numeric",
    "division": "division or divide or reflected_integer_remainder_dispatch",
    "arithmetic": "broadcast_family or broadcast_destination_alias or mixed_broadcast_types or mixed_three_row or strided_float_output or integer_bitwise or mirrored_add or half_power",
    "selection": "where or clip or extrema_block or logical or comparison",
    "unary": "unary or collapsed_span or decimal_round or rint_native",
    "reductions": "reduction or axis_zero or argextreme or nondefault_fpcr or product_leading or vecdot_native",
    "predicates": "predicate or truth or count_nonzero",
    "search": "searchsorted or interp or histogram or bincount or sort or random_boolean",
    "assembly": "assembly or concatenate or stack or gather or assignment",
    "shape": "cumulative or broadcast_shape",
    "vector_math": "vector_math or vector_power or nonperiodic or vector_sin or vector_atan2 or trig_shared_domain or log_outside_shared or reversed_tiny or atan2_with_zero or vector_log1p_reverse",
    "remaining": "repeated_float_nan or binary_math_fused or matrix_fused or three_column_strided_dot or dense_repeated_rows or take_consecutive_prefix or boolean_count_common or empty_integer_mean or short_column_major_exceptional or reversed_integer_extrema or take_boolean_column or unravel_scalar_index or parallel_worker or parallel_norm_nonperiodic or short_reversed_scalar_bitwise or mirrored_add_reversed_inner",
}


def profile_group(checkout, destination, name, selection):
    directory = destination / name
    directory.mkdir()
    prefix = directory / "counters"
    env = dict(
        os.environ,
        PYTHONPATH=str(checkout),
        GCOV_PREFIX=str(prefix),
        GCOV_PREFIX_STRIP="0",
        OPENBLAS_NUM_THREADS="1",
        OMP_NUM_THREADS="1",
    )
    command = [
        sys.executable,
        "-m",
        "pytest",
        "tests/test_vectorization_audit.py",
        "-k",
        selection,
        "-q",
    ]
    with (directory / "tests.txt").open("w") as output:
        subprocess.run(
            command + ["--collect-only"],
            cwd=checkout,
            env=env,
            stdout=output,
            check=True,
        )
    # Collection itself imports the extension. Its counters must not be
    # mixed with those for the actual test calls.
    if prefix.exists():
        shutil.rmtree(prefix)
    with (directory / "pytest.log").open("w") as output:
        subprocess.run(
            command,
            cwd=checkout,
            env=env,
            stdout=output,
            stderr=subprocess.STDOUT,
            check=True,
        )
    for notes in sorted((checkout / "build").rglob("*.gcno")):
        relocated = prefix / notes.relative_to(notes.anchor)
        if relocated.with_suffix(".gcda").exists():
            relocated.symlink_to(notes)
            subprocess.run(
                ["gcov", "-j", "-b", "-c", str(relocated)],
                cwd=directory,
                stdout=subprocess.DEVNULL,
                check=True,
            )
    for profile in sorted(directory.glob("*.gcov.json.gz")):
        with gzip.open(profile, "rt") as stream:
            data = json.load(stream)
        for file in data["files"]:
            source = Path(file["file"])
            if not source.is_absolute():
                source = checkout / source
            if not source.is_relative_to(checkout / "nvarray"):
                continue
            branch_counts = {}
            for line in file.get("lines", []):
                for index, branch in enumerate(line.get("branches", [])):
                    if branch["count"] and "function_name" in line:
                        branch_counts.setdefault(line["function_name"], []).append(
                            f"{line['line_number']}:{index}"
                        )
            for function in file.get("functions", []):
                function_name = function["demangled_name"]
                if function["execution_count"] and (
                    "nvarray_" in function_name
                    or "__pyx_f_7nvarray_5_core_" in function_name
                ):
                    yield {
                        "group": name,
                        "source": source.relative_to(checkout).as_posix(),
                        "line": function["start_line"],
                        "function": function_name,
                        "calls": function["execution_count"],
                        "branches": " ".join(branch_counts.get(function["name"], [])),
                    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkout", type=Path)
    parser.add_argument("destination", type=Path)
    parser.add_argument("--group", choices=GROUPS, action="append")
    args = parser.parse_args()
    checkout = args.checkout.resolve()
    destination = args.destination.resolve()
    destination.mkdir(parents=True)
    fields = ["group", "source", "line", "function", "calls", "branches"]
    with (destination / "group-functions.csv").open("w", newline="") as output:
        writer = csv.DictWriter(output, fields)
        writer.writeheader()
        for name, selection in GROUPS.items():
            if args.group and name not in args.group:
                continue
            records = list(profile_group(checkout, destination, name, selection))
            writer.writerows(records)
            output.flush()
            print(name, len(records), flush=True)


if __name__ == "__main__":
    main()
