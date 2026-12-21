"""Read MSVC PGO's detailed report without rewriting the instrumented DLL."""

import argparse
from collections import Counter
import csv
from pathlib import Path
import re
import subprocess

FUNCTION = re.compile(
    r"(?m)^([^\s][^\n]*?)(?:\n|[ \t]+)[ \t]*(\d+)[ \t]+(\d+)"
    r"[ \t]+(\d+)[ \t]+([\d.]+)[ \t]+([\d.]+)[ \t]*$"
)
BLOCK = re.compile(
    r"(?m)^\s+Blk\s+\d+:\s+(\d+)-\s*(\d+)\s+(\d+)\s+\([^)]*\)s\s+(\d+)\s+\([^)]*\)d"
)
BRANCH = re.compile(r"taken\s*\(\s*\d+\)\s*(\d+),\s*not-taken\s*(\d+)")


def inventory(report, destination, undname):
    text = report.read_text(encoding="utf-8", errors="replace")
    table = text.split("Function Name                        count", 1)[1].split(
        "Module name                    Function name", 1
    )[0]
    entries = list(FUNCTION.finditer(table))
    declared = int(re.search(r"Function Count:\s*(\d+)", text)[1])
    if len(entries) != declared or not any(int(entry[2]) for entry in entries):
        raise ValueError("Incomplete or empty MSVC PGO function profile")
    symbols = [
        entry[1]
        for entry in entries
        if "nvarray_" in entry[1] or "__pyx_f_7nvarray_5_core_" in entry[1]
    ]
    unique = sorted({symbol for symbol in symbols if symbol.startswith("?")})
    result = subprocess.run(
        [str(undname)], input="\n".join(unique) + "\n",
        text=True, capture_output=True, check=False,
    )
    names = {}
    lines = result.stdout.splitlines()
    for index, line in enumerate(lines[:-1]):
        if line.startswith("?") and lines[index + 1]:
            names[line] = lines[index + 1]
    records = []
    for index, entry in enumerate(entries):
        symbol, calls, static, dynamic, _, _ = entry.groups()
        if "nvarray_" not in symbol and "__pyx_f_7nvarray_5_core_" not in symbol:
            continue
        stop = entries[index + 1].start() if index + 1 < len(entries) else len(table)
        detail = table[entry.end():stop]
        blocks = BLOCK.findall(detail)
        branches = BRANCH.findall(detail)
        # A PGO block can have zero static instructions. Keep the reported
        # empty block in the inventory and distinguish it from executable code.
        records.append(
            dict(
                source="nvarray/_core.cpp" if "__pyx_" in symbol else "",
                line=0,
                generated_source="nvarray/_core.cpp" if "__pyx_" in symbol else "",
                generated_line=int(blocks[0][0]) if blocks else 0,
                function=names.get(symbol, symbol),
                calls=int(calls),
                blocks=len(blocks),
                blocks_executed=sum(int(item[3]) > 0 for item in blocks),
                branches=2 * len(branches),
                branches_taken=sum(int(count) > 0 for pair in branches for count in pair),
                static_instructions=int(static),
                dynamic_instructions=int(dynamic),
                mangled=symbol,
            )
        )
    records.sort(key=lambda row: (row["source"], row["generated_line"], row["function"]))
    with destination.open("w", newline="", encoding="utf-8") as output:
        writer = csv.DictWriter(output, fieldnames=list(records[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(records)
    print(f"Native functions called: {sum(row['calls'] > 0 for row in records)}/{len(records)}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("destination", type=Path)
    parser.add_argument("--undname", default="llvm-undname")
    args = parser.parse_args()
    inventory(args.report, args.destination, args.undname)
