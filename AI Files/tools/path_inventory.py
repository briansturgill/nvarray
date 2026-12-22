"""Inventory implementation sites from source and reconcile them with compiler data."""

from collections import Counter, defaultdict
import csv
import gzip
import hashlib
import json
from pathlib import Path
import re

from path_expressions import comprehension_loops, expression_conditions, native_inline_guard_column

ROOT = Path(__file__).resolve().parents[2]
EVIDENCE = ROOT / "AI Files/vectorization-audit/path-coverage"
FAMILIES = {
    "creation": ("creation", "conversion", "random", "random_sampling"),
    "storage": ("array", "arrays", "indexing", "indexing_kernels"),
    "binary": ("arithmetic", "arithmetic_kernels", "binary_dispatch", "binary_math",
               "division", "operator_kernels", "predicates", "logic", "boolean_masks", "columns"),
    "math": ("unary_kernels", "unary_math", "arm64_libm", "arm64_libm_data",
             "windows_trig", "x64_libm_simd"),
    "reduction": ("reductions", "axis", "vector", "linear_algebra", "determinant",
                  "sorting", "search"),
    "assembly": ("assembly", "shape", "shape_manipulation"),
    "shared": ("platform", "avx2", "parallel_elementwise", "core", "init"),
}
FAMILY = {stem: family for family, stems in FAMILIES.items() for stem in stems}
# Source candidates are independent of which symbols survive compilation.
PATTERNS = {
    "loop": r"^(?:for|while)\b\s*(?:\(|\w)|^do\s*\{|\bfor\s+\w+\s+in\s+",
    "guard": r"^(?:if|elif|else if|case|switch|default|#\s*(?:if|elif)\w*)\b",
    "object": r"\._(?:get|set)\(|\bPy(?:Number|Float|Long|Object)_\w+\(",
    "copy": r"\b(?:memmove|memcpy|memset)\(",
    "vector": r"\b(?:_mm\w*_|v\w+q?_)[a-zA-Z0-9_]+\(",
    "callable": r"^(?:async )?(?:def|cpdef|cdef)\s+[^=(]*?\w+\(",
    "native": r"^(?:(?:static|inline|constexpr|extern|void|bool|double|int|Py_ssize_t|size_t)\s+)+[^=;(]*?\w+\(",
}
MATCHERS = [(name, re.compile(pattern)) for name, pattern in PATTERNS.items()]


def digest(value):
    return hashlib.sha256(value.encode()).hexdigest()


def sources(root):
    for path in sorted((root / "nvarray").rglob("*")):
        if path.suffix in {".py", ".pyx", ".pxi", ".h", ".cpp"} and path.name != "_core.cpp":
            yield path


def sites(root=ROOT):
    for path in sources(root):
        family = FAMILY.get(path.stem.strip("_"), "unclassified")
        relative = path.relative_to(root).as_posix()
        seen = Counter()
        owner = "<module>"
        text = path.read_text(encoding="utf-8")
        expressions = defaultdict(list)
        comprehensions = defaultdict(list)
        if path.suffix == ".pxi":
            for loop in comprehension_loops(text):
                comprehensions[loop.line].append(loop)
            for condition in expression_conditions(text):
                if condition.column:
                    expressions[condition.line].append(condition)
        yield dict(id=relative, family=family, source=relative, line=1, column=0, owner=owner,
                   kind="file", statement=digest(text))
        for number, text in enumerate(text.splitlines(), 1):
            line = text.strip().lstrip("} ").strip()
            if path.suffix in (".h", ".cpp") or line.startswith("//"):
                line = line.split("//", 1)[0].strip()
            if not line or line.startswith(("*", "/*", "# ")):
                continue
            for kind, pattern in MATCHERS:
                if not pattern.search(line):
                    continue
                if kind == "loop" and comprehensions[number] and not re.match(r"^(?:for|while)\b.*:\s*$", line):
                    continue
                if kind in ("callable", "native"):
                    owner = line.split("(")[0].split()[-1].lstrip("*&")
                token = digest(" ".join(line.split()))[:16]
                base = f"{relative}/{owner}/{kind}/{token}"
                seen[base] += 1
                yield dict(id=f"{base}/{seen[base]}", family=family, source=relative,
                           line=number, column=0, owner=owner, kind=kind, statement=line)
            if (column := native_inline_guard_column(text)) is not None:
                statement = text[column - 1:].strip()
                token = digest(" ".join(statement.split()))[:16]
                base = f"{relative}/{owner}/guard/{token}"
                seen[base] += 1
                yield dict(id=f"{base}/{seen[base]}", family=family, source=relative,
                           line=number, column=column, owner=owner, kind="guard", statement=statement)
            for loop in comprehensions[number]:
                statement = " ".join(loop.text.split())
                token = digest(statement)[:16]
                base = f"{relative}/{owner}/loop/{token}"
                seen[base] += 1
                yield dict(id=f"{base}/{seen[base]}", family=family, source=relative,
                           line=number, column=loop.column, owner=owner, kind="loop", statement=statement)
            for condition in expressions[number]:
                statement = "if " + " ".join(condition.text.split())
                token = digest(statement)[:16]
                base = f"{relative}/{owner}/guard/{token}"
                seen[base] += 1
                yield dict(id=f"{base}/{seen[base]}", family=family, source=relative,
                           line=number, column=condition.column, owner=owner, kind="guard",
                           statement=statement)


def read(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", newline="", encoding="utf-8-sig") as stream:
        return list(csv.DictReader(stream))


def write(path, rows):
    with path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def public_review():
    rows = read(ROOT / "AI Files/PUBLIC_API_COVERAGE.csv")
    by_api = defaultdict(list)
    for row in rows:
        if row["argument"] != "<entry>":
            by_api[row["api"]].append(row)
    evidence = [key for key in rows[0] if key.endswith("_tests") and key != "candidate_tests"]
    evidence.extend(("benchmark", "docstring_review", "deferred_reason"))
    duplicates = {api for api, args in by_api.items() if len(args) > 1 and
                  len({tuple(r[k] for k in evidence) for r in args}) == 1}
    return [dict(api=r["api"], argument=r["argument"], kind=r["kind"], signature=r["signature"],
                 prior_status=r["status"],
                 same_evidence_across_arguments=r["api"] in duplicates,
                 evidence_hash=digest(json.dumps([r[k] for k in evidence])))
            for r in rows]


def compiler_lines(checkout):
    from vectorization_audit import native_source_locations
    locate = native_source_locations(checkout)
    records = defaultdict(Counter)
    for path in (checkout / "native-coverage").glob("*.gcov.json.gz"):
        with gzip.open(path, "rt") as stream:
            files = json.load(stream)["files"]
        for file in files:
            source = Path(file["file"])
            if source.is_absolute():
                if not source.is_relative_to(checkout):
                    continue
                source = source.relative_to(checkout)
            if not source.parts or source.parts[0] != "nvarray":
                continue
            for row in file["lines"]:
                key = locate(source.as_posix(), row["line_number"])
                hit = records[key]
                hit["hits"] = max(hit["hits"], row["count"])
                for branch in row.get("branches", []):
                    if not branch.get("throw"):
                        hit["outcomes"] += 1
                        hit["taken"] += bool(branch["count"])
    return records


def inventory(destination, checkout=None):
    records = compiler_lines(checkout.resolve()) if checkout else {}
    rows = []
    totals = defaultdict(Counter)
    for row in sites():
        hit = records.get((row["source"], row["line"]), {})
        status = "unmapped" if not hit else "entered" if hit["hits"] else "unentered"
        if row["kind"] == "file":
            status = "source"
        totals[row["family"]][status] += 1
        rows.append(dict(**row, status=status, hits=hit.get("hits",""),
                         taken=hit.get("taken",""), outcomes=hit.get("outcomes","")))
    write(destination / "implementation.csv", rows)
    write(destination / "public.csv", public_review())
    print(json.dumps(totals, indent=2))


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    parser.add_argument("--gcov-checkout", type=Path)
    args = parser.parse_args()
    args.destination.mkdir(parents=True, exist_ok=True)
    inventory(args.destination, args.gcov_checkout)
