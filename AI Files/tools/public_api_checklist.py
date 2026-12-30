"""Generate the public API coverage checklist and check it for drift.

It follows the code. What the API should be is in API.pyi, which only the owner changes.
"""

import argparse
import ast
import csv
import inspect
from pathlib import Path
import re
import sys
import types

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
import nvarray as nv

DESTINATION = ROOT / "AI Files" / "PUBLIC_API_COVERAGE.csv"
FIELDS = [
    "api", "kind", "argument", "signature", "status", "functional_tests",
    "default_tests", "nondefault_tests", "edge_tests", "invalid_tests",
    "interaction_tests", "benchmark", "docstring_review", "deferred_reason",
    "candidate_tests", "candidate_benchmarks",
]
MANUAL = FIELDS[4:14]
OPERATORS = {
    "__abs__", "__add__", "__and__", "__bool__", "__contains__", "__delitem__",
    "__eq__", "__float__", "__floordiv__", "__ge__", "__getitem__", "__gt__",
    "__iadd__", "__iand__", "__ifloordiv__", "__ilshift__", "__imatmul__",
    "__imod__", "__imul__", "__int__", "__invert__", "__ior__", "__ipow__",
    "__irshift__", "__isub__", "__iter__", "__itruediv__", "__ixor__",
    "__le__", "__len__", "__lshift__", "__lt__", "__matmul__", "__mod__",
    "__mul__", "__ne__", "__neg__", "__or__", "__pos__", "__pow__",
    "__radd__", "__rand__", "__repr__", "__reversed__", "__rfloordiv__",
    "__rlshift__", "__rmatmul__", "__rmod__", "__rmul__", "__ror__",
    "__rpow__", "__rrshift__", "__rshift__", "__rsub__", "__rtruediv__",
    "__rxor__", "__setitem__", "__sub__", "__truediv__", "__xor__",
    "__divmod__", "__rdivmod__", "__reduce__",
}


def entries():
    """Yield public exports and native members, retaining alias paths."""
    owners = [("nvarray", nv, nv.__all__)]
    for name in ("arrays", "creation", "shape_manipulation", "indexing",
                 "arithmetic", "logic", "reductions", "linear_algebra", "random_sampling"):
        module = getattr(nv, name)
        owners.append((f"nvarray.{name}", module, module.__all__))
    owners.extend([
        ("nvarray.nvarray", nv.nvarray,
         sorted(name for name in dir(nv.nvarray) if not name.startswith("_") or name in OPERATORS)),
        ("nvarray.linalg", nv.linalg,
         sorted(name for name in dir(nv.linalg) if not name.startswith("_"))),
        ("nvarray.random", nv.random,
         sorted(name for name in dir(nv.random) if not name.startswith("_"))),
    ])
    for prefix, owner, names in owners:
        for name in sorted(set(names)):
            value = getattr(owner, name)
            if isinstance(value, types.ModuleType):
                kind = "module re-export"
            elif isinstance(value, type) and value in (int, float, bool):
                kind = "builtin type alias"
            elif callable(value):
                kind = "operator" if name in OPERATORS else "callable"
            else:
                kind = "property" if owner is nv.nvarray else "constant or namespace"
            try:
                signature = inspect.signature(value) if callable(value) else None
            except (ValueError, TypeError):
                signature = None
            if value is nv.nvarray:
                signature = inspect.Signature([
                    inspect.Parameter("dimensions", inspect.Parameter.VAR_POSITIONAL),
                    inspect.Parameter("dtype", inspect.Parameter.KEYWORD_ONLY, default=float),
                ])
            elif owner is nv.nvarray and name == "transpose" and signature is None:
                signature = inspect.Signature([
                    inspect.Parameter("self", inspect.Parameter.POSITIONAL_OR_KEYWORD),
                    inspect.Parameter("axes", inspect.Parameter.VAR_POSITIONAL),
                ])
            yield f"{prefix}.{name}", kind, value, signature


def stable_signature(signature):
    """Format signatures without process-specific sentinel addresses."""
    if signature is None:
        return ""
    return re.sub(r"<object object at 0x[0-9a-fA-F]+>", "<default sentinel>", str(signature))


def candidates():
    """Find textual references without claiming assertion coverage."""
    references = []
    for path in sorted((ROOT / "tests").glob("test_*.py")):
        tree = ast.parse(path.read_text())
        for node in tree.body:
            if not isinstance(node, (ast.FunctionDef, ast.ClassDef)):
                continue
            tokens = set()
            for child in ast.walk(node):
                if isinstance(child, ast.Attribute):
                    tokens.add(child.attr)
                elif isinstance(child, ast.Constant) and isinstance(child.value, str):
                    tokens.add(child.value)
            references.append((
                tokens, f"{path.relative_to(ROOT)}:{node.lineno}::{node.name}",
                "benchmark" in node.name,
            ))
    return references


def rows():
    references = candidates()
    result = []
    for api, kind, value, signature in entries():
        name = api.rsplit(".", 1)[-1]
        matches = [(ref, timed) for tokens, ref, timed in references if name in tokens]
        arguments = ["<entry>"]
        if signature:
            arguments.extend(name for name in signature.parameters if name not in ("self", "cls"))
        for argument in arguments:
            row = dict.fromkeys(FIELDS, "")
            row.update(api=api, kind=kind, argument=argument,
                       signature=stable_signature(signature),
                       status="needs review",
                       candidate_tests=" | ".join(ref for ref, timed in matches if not timed),
                       candidate_benchmarks=" | ".join(ref for ref, timed in matches if timed))
            if kind in ("module re-export", "builtin type alias"):
                row.update(status="deferred",
                           deferred_reason="Upstream Python implementation. Review the export or alias identity.")
            result.append(row)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Check inventory and signatures without writing.")
    options = parser.parse_args()
    old = {}
    if DESTINATION.exists():
        with DESTINATION.open(newline="") as handle:
            for row in csv.DictReader(handle):
                key = row["api"], row["argument"]
                if key in old:
                    raise SystemExit(f"Duplicate public coverage row: {key}")
                old[key] = row
    generated = rows()
    current = {(row["api"], row["argument"]): row for row in generated}
    drift = set(old) ^ set(current)
    drift.update(key for key in set(old) & set(current)
                 if old[key]["signature"] != current[key]["signature"] or old[key]["kind"] != current[key]["kind"])
    if options.check:
        if drift:
            for key in sorted(drift):
                print("Review inventory change:", *key)
            raise SystemExit(1)
        print(f"Inventory matches {len(current)} entry and argument rows.")
        return
    for row in generated:
        key = row["api"], row["argument"]
        if key in old:
            for field in MANUAL:
                row[field] = old[key].get(field, "")
            if key in drift:
                row["status"] = "needs review"
                row["deferred_reason"] = "Signature or member kind changed. Recheck saved evidence."
    for key in sorted(set(old) - set(current)):
        print("Removed public inventory row:", *key)
    with DESTINATION.open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS, lineterminator="\n")
        writer.writeheader()
        writer.writerows(generated)
    print(f"Wrote {len(generated)} rows to {DESTINATION.name}.")


if __name__ == "__main__":
    main()
