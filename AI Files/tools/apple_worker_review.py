"""Verify the Mac's non-atomic entry increments and a separate atomic profile trial."""

import argparse
import gzip
import json
import re

from combined_compiler import BASE as COMPILED
from dispatch_review import PRIOR_COMPILER, check_source
from path_contour_check import require
from path_contour_review import output_json
import path_coverage as pc
import probe_review
import team_counts
import team_repeat_counts

BASE = team_counts.BASE.parent / "apple-workers-1224"
RAW = pc.ROOT / "build/audit-combined-1223"
PINS = {
    "combined": "81ebf9bbc12e871b41d89be64da1e69085ad9fa8a7da7f3e22494a91dbebc3a7",
    "contour": "de9288549a47a1b5a062234b1d10a6249edd93e771f80966511b97e6aff6738f",
}
KERNEL = r"_ZN16nvarray_parallelL(?:6kernelILi(\d+)E|16predicate_kernelILi(\d+)ELb([01])E)EEbPKcS2_Pcl"


def worker_key(m):
    if m[1] is not None:
        require(int(m[1]) < 20, "unknown operator")
        return int(m[1])
    require(int(m[2]) < 6, "unknown predicate")
    return 20 + 2 * int(m[2]) + int(m[3])


def increment(code, start, size):
    ops = [" ".join(line.split()[1:]) for line in code]
    page = next((i for i, s in enumerate(ops) if s.startswith("adrp ")), None)
    require(page is not None, "missing counter address")
    m = re.fullmatch(r"adrp x8, \d+ ; (0x[0-9a-f]+)", ops[page])
    require(m is not None, "unexpected counter page")
    address = int(m[1], 16)
    i = page + 1
    off = re.fullmatch(r"add x8, x8, #(0x[0-9a-f]+)", ops[i])
    if off:
        address += int(off[1], 16)
        i += 1
    load = re.fullmatch(r"ldr x9, (\[x8(?:, #(0x[0-9a-f]+))?\])", ops[i])
    require(
        load and ops[i + 1 : i + 3] == ["add x9, x9, #0x1", "str x9, " + load[1]],
        "not a plain load, increment and store",
    )
    address += int(load[2] or "0", 16)
    require(
        start <= address <= start + size - 8 and address % 8 == 0,
        "outside LLVM counter section",
    )
    return address


def disassembly(doc):
    addresses = {}
    for symbol, code in doc["code"].items():
        m = re.fullmatch("_" + KERNEL, symbol)
        require(m is not None, "unexpected worker")
        index = worker_key(m)
        require(index not in addresses, "duplicate worker")
        addresses[index] = increment(code, doc["offset"], doc["size"])
    require(
        set(addresses) == set(range(32)) and len(set(addresses.values())) == 32,
        "missing or shared addresses",
    )
    return addresses


def llvm_counts(text):
    counts = {}
    for m in re.finditer(
        r"(?m)^  _core.cpp:"
        + KERNEL
        + r":\n    Hash: 0x[0-9a-f]+\n    Counters: \d+\n    Function count: (\d+)$",
        text,
    ):
        index = worker_key(m)
        require(index not in counts, "duplicate profile entry")
        counts[index] = int(m[4])
    require(set(counts) == set(range(32)), "missing profile entry")
    return counts


def verify(current, write):
    label = "combined" if current else "contour"
    source = check_source(current)
    build = pc.document((COMPILED if current else PRIOR_COMPILER) / "manifest.json")
    require(build["source"] == source, "wrong build")
    profile = build["profiles"]["theburrow-native"]
    export = RAW / "mac-workers.jsonl.gz"
    require(
        pc.sha(export)
        == "073c248c1efaee3bf36a0e8209c178145909527ac7a5076bab3e6d16dc8b3c79",
        "changed assembly",
    )
    with gzip.open(export) as stream:
        docs = [json.loads(line) for line in stream]
    (doc,) = [d for d in docs if d["binary"] == profile["binary"]]
    addresses = disassembly(doc)
    root = RAW / "atomic" / label
    require(pc.sha(root / "metadata.json") == PINS[label], "changed trial")
    trial = pc.document(root / "metadata.json")
    require(
        trial["binary"] != profile["binary"]
        and trial["wrapper"] == profile["inputs"]["native/nvarray/_core.cpp"],
        "wrong Cython input",
    )
    require(
        "-fprofile-update=atomic" in trial["flags"].split()
        and "-fprofile-update=atomic" in (root / "build.log").read_text(),
        "missing atomic flag",
    )
    for path, h in trial["outputs"].items():
        require(pc.sha(root / path) == h, ("changed trial capture", path))
    points = pc.document(
        (probe_review.CURRENT if current else probe_review.ORIGINAL)
        / "theburrow-native/path-sites.json.gz"
    )
    runs = {}
    for name, previous in (
        ("team", team_counts.BASE),
        ("team_repeat", team_repeat_counts.BASE),
    ):
        data = pc.document(previous / label / "manifest.json")["profiles"][
            "theburrow-native"
        ]
        require(data["binary"] == profile["binary"], "wrong frozen profile")
        raw = data["work"]
        payload = pc.document(root / name / "checks.json.gz")
        require(payload["binary"] == trial["binary"], "wrong trial binary")
        jobs = team_counts.job_totals(
            payload, "theburrow", "native", current, points, name == "team_repeat"
        )
        counters = llvm_counts((root / name / "llvm-functions.txt").read_text())
        for i, n in counters.items():
            team_counts.verify_chunks("theburrow", jobs[i], n, atomic=True)
        runs[name] = dict(
            frozen_chunks=sum(v["jobs"] * 5 for v in raw.values()),
            frozen_counts=sum(v["calls"] for v in raw.values()),
            atomic_chunks=sum(jobs.values()) * 5,
            atomic_counts=sum(counters.values()),
        )
    if write:
        BASE.mkdir(exist_ok=True, parents=True)
    output_json(
        BASE / (label + ".json"),
        dict(
            source=source,
            binary=profile["binary"],
            trial=trial["binary"],
            wrapper=trial["wrapper"],
            metadata=PINS[label],
            counter_addresses={str(i): hex(n) for i, n in addresses.items()},
            runs=runs,
        ),
        write,
    )
    print(label, runs, flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    for current in (True, False):
        verify(current, args.write)
