"""Identify generated Cython closure allocation and GC adapters by their complete definitions."""

import argparse
from collections import Counter
from hashlib import sha256
from pathlib import Path
import re

from combined_compiler import BASE as COMPILED, RAW
from path_contour_check import require
from path_contour_review import PROFILES, output_json, output_table
import path_coverage as pc
from template_review import OPEN

BASE = COMPILED.parent / "scopes-1224"
ORIGINAL = BASE.parent / "compiler-1223"
SCOPE = r"7nvarray_5_core___pyx_scope_struct_\d*_\w+"
DEFINITION = re.compile(
    r"^static (?:int |PyObject \*)(?P<name>__pyx_tp_(?P<op>clear|new|vectorcall|traverse)_(?P<scope>"
    + SCOPE
    + r"))\([^;\n]+\) \{\n(?P<body>.*?)^\}$",
    re.M | re.S,
)
SYMBOL = re.compile(
    r"^(?:[\w *]+\s+)?(?P<name>__pyx_tp_(?:clear|new|vectorcall|traverse)_"
    + SCOPE
    + r")\("
)
ALLOCATE = [
    "return __Pyx_CallTpnewAsVectorcall(__pyx_tp_new_vectorcall_SCOPE, t, a, k);"
]
CONSTRUCT = [
    "if (unlikely((PyTypeObject*)t != __pyx_mstate_global->__pyx_ptype_SCOPE || __Pyx_PyType_HasFeature((PyTypeObject*)t, Py_TPFLAGS_IS_ABSTRACT))) {",
    "return __Pyx_CallNewInitFromVectorcall((PyTypeObject*)t, args, nargsf, kwnames);",
    "}",
    "Py_ssize_t nargs = PyVectorcall_NARGS(nargsf);",
    "PyObject *o = __pyx_tp_new_vectorcall_SCOPE((PyTypeObject*)t, args, nargs, kwnames);",
    "return o;",
]
CAST = "struct __pyx_obj_SCOPE *p = (struct __pyx_obj_SCOPE *)o;"
VISIT = [
    "int e;",
    CAST,
    "{",
    "e = __Pyx_call_type_traverse(o, 1, v, a);",
    "if (e) return e;",
    "}",
]
RESET = ["PyObject* tmp;", CAST]
NOTES = {
    "new": "Forwards to the closure type allocator.",
    "vectorcall": "Dispatches closure type construction or the abstract type fallback.",
    "traverse": "Visits closure type and captured Python references for garbage collection.",
    "clear": "Replaces captured references with None and releases the old references.",
}


def recognized(op, lines):
    if op == "new":
        return lines == ALLOCATE
    if op == "vectorcall":
        return lines == CONSTRUCT
    if op not in ("traverse", "clear"):
        return False
    initial = VISIT if op == "traverse" else RESET
    if lines[: len(initial)] != initial or lines[-1:] != ["return 0;"]:
        return False
    remaining = lines[len(initial) : -1]
    if not remaining or len(remaining) % 3:
        return False
    for i in range(0, len(remaining), 3):
        first, second, third = remaining[i : i + 3]
        if op == "traverse":
            m = re.fullmatch(r"if \((p->__pyx_\w+)\) \{", first)
            if not m or third != "}":
                return False
            if second not in [
                f"e = (*v)({field}, a); if (e) return e;"
                for field in (m[1], f"((PyObject *){m[1]})")
            ]:
                return False
        else:
            m = re.fullmatch(r"tmp = \(\(PyObject\*\)(p->__pyx_\w+)\);", first)
            if not m or third != "Py_XDECREF(tmp);":
                return False
            values = (
                "Py_None",
                "((PyObject*)Py_None)",
                "((struct __pyx_obj_7nvarray_5_core_nvarray *)Py_None)",
            )
            if second not in [f"{m[1]} = {val}; Py_INCREF(Py_None);" for val in values]:
                return False
    return True


def definitions(text):
    """Only wrappers for closure objects qualify. Reject any unexpected work."""
    result = {}
    line, start = 1, 0
    for m in DEFINITION.finditer(text):
        line += text.count("\n", start, m.start())
        start = m.start()
        name = m["name"]
        require(name not in result, ("duplicate definition", name))
        lines = [s.strip().replace(m["scope"], "SCOPE") for s in m["body"].splitlines()]
        require(recognized(m["op"], lines), ("changed closure adapter", name, line))
        result[name] = (m["op"], line, sha256(m[0].encode()).hexdigest())
    return result


def profile(name, folder, info, zeros):
    host, mode = name.split("-")
    data = folder / (host + "-data")
    cpp = data / mode / "nvarray/_core.cpp"
    csv = data / mode / "native-coverage/native-functions.csv"
    for p in (cpp, csv):
        require(
            pc.sha(p) == info["inputs"][p.relative_to(data).as_posix()],
            ("changed compiler input", name, p),
        )
    funcs = pc.read(csv)
    records = {int(r["record"]): r for r in zeros}
    require(
        len(funcs) == info["functions"] and len(zeros) == len(records) == info["zero"],
        name,
    )
    require(
        {i for i, f in enumerate(funcs, 1) if int(f["calls"]) == 0} == set(records),
        "wrong counter set",
    )
    checks = definitions(cpp.read_text(encoding="utf-8"))
    require(len(checks) == 110, (name, "unexpected closure slots", len(checks)))
    matches = []
    for index, r in records.items():
        symbol = r["function"]
        require(
            r["profile"] == name and funcs[index - 1]["function"] == symbol,
            "misaligned counter",
        )
        match = SYMBOL.match(symbol)
        if not match or r["status"] not in OPEN:
            continue
        op, line, digest = checks[match["name"]]
        matches.append(
            dict(
                profile=name,
                record=index,
                function=symbol,
                status="generated closure support",
                slot=op,
                generated_line=line,
                definition=digest,
                evidence=NOTES[op],
            )
        )
    total = sum(r["status"] in OPEN for r in zeros)
    return matches, total


def review(current, write, names=None):
    target = BASE / ("combined" if current else "contour")
    if write:
        target.mkdir(exist_ok=True, parents=True)
    path = RAW if current else pc.ROOT / "build/audit-frontier-1223"
    if not current:
        require(
            pc.sha(ORIGINAL / "reviewed-functions.csv.gz")
            == "8bc8648799f0355da4d048306e1e46d4d20d7d4b5f8151eed50b59d037c8f4d9"
            and pc.sha(ORIGINAL / "manifest.json")
            == "bf143ba43f8c7dd67b4e8ca4db84ff7f2f45c1672b475e68ed66c44590485941",
            "wrong contour compiler reports",
        )
        historical = pc.read(ORIGINAL / "reviewed-functions.csv.gz")
        profiles = pc.document(ORIGINAL / "manifest.json")["profiles"]
    totals = Counter()
    reports = {}
    for name in names or PROFILES:
        if current:
            info = pc.document(COMPILED / (name + ".json"))
            zeros = pc.read(COMPILED / (name + "-functions.csv.gz"))
        else:
            info = profiles[name]
            zeros = [r for r in historical if r["profile"] == name]
        matches, total = profile(name, path, info, zeros)
        if current:
            require(total == info["remaining"], "wrong template count")
        output_table(target / f"{name}.csv.gz", matches, write)
        reports[name] = dict(
            binary=info["binary"],
            zero=info["zero"],
            previous=total,
            reviewed=len(matches),
            remaining=total - len(matches),
            slots=Counter(r["slot"] for r in matches),
        )
        totals.update({k: v for k, v in reports[name].items() if type(v) is int})
    if not names:
        output_json(
            target / "manifest.json", dict(schema=1, profiles=reports, **totals), write
        )
    print(target.name, dict(totals), flush=True)
    return totals["remaining"]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", action="append", choices=PROFILES)
    parser.add_argument("--original", action="store_true")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    if args.strict and args.profile:
        parser.error("strict review requires all ten profiles")
    pending = review(not args.original, args.write, args.profile)
    if pending and args.strict:
        raise SystemExit(1)
