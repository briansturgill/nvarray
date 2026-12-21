"""Save every GCC native branch outcome with its source and function identity."""

import argparse
import csv
from collections import defaultdict
import gzip
import json
from pathlib import Path
import runpy

ROOT = Path(__file__).resolve().parents[2]


def group_hits(path):
    hits = defaultdict(set)
    if path is not None:
        with path.open(newline="") as source:
            for row in csv.DictReader(source):
                function = (row["source"], row["line"], row["function"])
                for branch in row["branches"].split():
                    hits[(*function, branch)].add(row["group"])
    return hits


def inventory(checkout, destination, groups=None):
    observed = group_hits(groups)
    audit = runpy.run_path(str(ROOT / "AI Files/tools/vectorization_audit.py"))
    location = audit["native_source_locations"](checkout)
    fields = (
        "source",
        "line",
        "generated_source",
        "generated_line",
        "function",
        "function_start_line",
        "function_calls",
        "branch",
        "taken",
        "fallthrough",
        "throw",
        "test_groups",
    )
    with gzip.open(destination, "wt", newline="", encoding="utf-8") as output:
        writer = csv.DictWriter(output, fields)
        writer.writeheader()
        for profile in sorted((checkout / "native-coverage").glob("*.gcov.json.gz")):
            with gzip.open(profile, "rt", encoding="utf-8") as stream:
                data = json.load(stream)
            for file in data["files"]:
                source = Path(file["file"])
                if not source.is_absolute():
                    source = checkout / source
                if not source.is_relative_to(checkout / "nvarray"):
                    continue
                relative = source.relative_to(checkout).as_posix()
                functions = {
                    item["name"]: item
                    for item in file.get("functions", [])
                    if "nvarray_" in item["demangled_name"]
                    or "__pyx_f_7nvarray_5_core_" in item["demangled_name"]
                }
                for line in file.get("lines", []):
                    function = functions.get(line.get("function_name"))
                    if function is None:
                        continue
                    number = line["line_number"]
                    mapped_source, mapped_line = location(relative, number)
                    for index, branch in enumerate(line.get("branches", [])):
                        key = (
                            relative,
                            str(function["start_line"]),
                            function["demangled_name"],
                            f"{number}:{index}",
                        )
                        writer.writerow({
                            "source": mapped_source,
                            "line": mapped_line,
                            "generated_source": relative,
                            "generated_line": number,
                            "function": function["demangled_name"],
                            "function_start_line": function["start_line"],
                            "function_calls": function["execution_count"],
                            "branch": index,
                            "taken": branch["count"],
                            "fallthrough": branch.get("fallthrough", False),
                            "throw": branch.get("throw", False),
                            "test_groups": " ".join(sorted(observed.get(key, ()))),
                        })


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkout", type=Path)
    parser.add_argument("destination", type=Path)
    parser.add_argument(
        "--groups",
        type=Path,
        help="join executed branch outcomes to named group profile records",
    )
    args = parser.parse_args()
    inventory(args.checkout.resolve(), args.destination.resolve(), args.groups)


if __name__ == "__main__":
    main()
