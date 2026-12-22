"""Map GCC's raw line and branch counts to source review candidates.

A generated line or template shared by several instances may conflate them.
Keep these observations separate from named, isolated dispatch witnesses.
"""
import argparse
import gzip
import hashlib
import json
from pathlib import Path

from path_inventory import compiler_lines


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def collect(folder):
    folder = folder.resolve()
    raw = folder / "native-coverage"
    files = {p.name: digest(p) for p in sorted(raw.glob("*.gcov.json.gz"))}
    if "_core.gcov.json.gz" not in files:
        raise ValueError(f"missing GCC coverage in {raw}")
    build = json.loads((folder / "audit-results.json").read_text())["build"]
    lines = compiler_lines(folder)
    data = dict(script=digest(Path(__file__)), binary=build["sha256"], inputs=files,
                generated=digest(folder / "nvarray/_core.cpp"),
                positions=digest(folder / "native-lines.json"),
                records=[(source, line, row["hits"], row["taken"], row["outcomes"])
                         for (source, line), row in sorted(lines.items())])
    if not lines:
        raise ValueError("empty line mapping")
    (folder / "compiler-lines.json.gz").write_bytes(
        gzip.compress(json.dumps(data, separators=(",", ":")).encode(), mtime=0))
    print(folder, len(files), "profiles,", len(lines), "positions")


def validate(folder, binary, data):
    errors = []
    files = {p.name: digest(p) for p in folder.glob("*.gcov.json.gz")}
    if (data["script"] != digest(Path(__file__)) or data["binary"] != binary
            or data["inputs"] != files or "_core.gcov.json.gz" not in files):
        errors.append("wrong GCC line mapping inputs")
    records = {}
    for source, line, hits, taken, outcomes in data["records"]:
        if ((source, line) in records or min(hits, taken, outcomes) < 0
                or taken > outcomes or not source.startswith("nvarray/")):
            errors.append(f"invalid GCC observation {source} {line}")
        records[source, line] = dict(hits=hits, taken=taken, outcomes=outcomes)
    if not records or not any(item["outcomes"] for item in records.values()):
        errors.append("missing GCC line or branch coverage")
    return errors, records


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    collect(parser.parse_args().folder)
