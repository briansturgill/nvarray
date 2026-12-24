"""Validate each compiler's function inventory against its own counters."""

from collections import Counter, defaultdict
from pathlib import Path
import re
import shutil
from tempfile import TemporaryDirectory

from msvc_pgo_inventory import inventory
from path_contour_check import require
import path_coverage as pc


def gcc_counts(raw):
    """Recover entry, block and branch counts before Cython source remapping."""
    files = sorted(raw.glob("*.gcov.json.gz"))
    expected = (
        {"_core"}
        | {f.stem for f in (pc.ROOT / "nvarray/_kernels").glob("*.cpp")}
    )
    require(
        {f.name.split(".")[0] for f in files} == expected, "incomplete GCC inventory"
    )
    for path in files:
        profile = pc.document(path)
        work = Path(profile["current_working_directory"])
        require(work.is_absolute(), "missing GCC working directory")
        for file in profile["files"]:
            loc = work / file["file"]
            if not loc.is_relative_to(work / "nvarray"):
                continue
            source = loc.relative_to(work).as_posix()
            branches = defaultdict(lambda: [0, 0])
            for line in file["lines"]:
                if "function_name" in line:
                    counts = branches[line["function_name"]]
                    counts[0] += len(line["branches"])
                    counts[1] += sum(b["count"] != 0 for b in line["branches"])
            for f in file["functions"]:
                if "nvarray_" in f["demangled_name"]:
                    yield (
                        source,
                        f["start_line"],
                        f["demangled_name"],
                        f["execution_count"],
                        f["blocks"],
                        f["blocks_executed"],
                        *branches[f["name"]],
                    )


def apple_counts(raw):
    """Use the Apple toolchain's export and its exact per-symbol demangling."""
    text = (raw / "llvm-functions.txt").read_text()
    names = pc.document(raw / "demangled.json")
    seen = set()
    for item in re.finditer(
        r"(?m)^  (.+):\n    Hash: .*\n    Counters: (\d+)\n    Function count: (\d+)"
        r"\n    Block counts: \[(.*?)\]",
        text,
    ):
        symbol, n, calls, block = item.groups()
        require(symbol not in seen, "duplicate LLVM symbol")
        seen.add(symbol)
        name = names[symbol]
        if "nvarray_" not in name:
            continue
        origin = symbol.rpartition(":")[0]
        if origin == "_core.cpp":
            origin = "nvarray/_core.cpp"
        elif origin and (pc.ROOT / "nvarray/_kernels" / origin).is_file():
            origin = "nvarray/_kernels/" + origin
        values = [int(calls)] + [int(x) for x in block.split(", ") if x]
        require(len(values) == int(n), "truncated LLVM block list")
        yield (origin, 0, name, int(calls), len(values), sum(v > 0 for v in values))
    require(seen == names.keys(), "LLVM name export is incomplete")


def pgo_counts(raw):
    report = (raw / "merge.log").read_text(errors="replace")
    dropped = re.findall(
        r"([\d.]+)% of the counts were dropped due to overflow", report
    )
    require(dropped == ["0.0"], "missing or lossy MSVC merge")
    with TemporaryDirectory() as temp:
        dest = Path(temp) / "inventory.csv"
        undname = shutil.which("llvm-undname")
        require(undname, "llvm-undname required for MSVC replay")
        inventory(raw / "pgomgr-detail.txt", dest, undname)
        return pc.read(dest)


def verify(raw, host):
    rows = pc.read(raw / "native-functions.csv")
    require(rows and any(int(r["calls"]) > 0 for r in rows), "empty inventory")
    require(all(int(r["calls"]) >= 0 for r in rows), "negative function count")
    if host in ("bill", "fred"):
        require(pgo_counts(raw) == rows, "PGO inventory differs from the detail report")
    else:
        mac = host == "theburrow"
        keys = (
            ("counters", "counters_executed")
            if mac
            else ("blocks", "blocks_executed", "branches", "branches_taken")
        )
        expected = Counter(apple_counts(raw) if mac else gcc_counts(raw))
        actual = Counter(
            (
                r["generated_source"],
                int(r["generated_line"]),
                r["function"],
                int(r["calls"]),
                *(int(r[key]) for key in keys),
            )
            for r in rows
        )
        require(
            expected == actual, f"{host} compiler inventory differs from raw counters"
        )
    return rows
