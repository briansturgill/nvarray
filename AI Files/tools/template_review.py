"""Apply the pinned build choices and template arguments to December function records."""

import argparse
from collections import Counter, defaultdict
from pathlib import Path
import re

import compiler_replay as compiler
import path_build_routes as routes
import path_coverage as pc
import path_contour_review as contour
from path_contour_check import require
from path_inventory import sources
from frontier_review import baseline

BASE = compiler.BASE
PINS = {
    "manifest.json": "bf143ba43f8c7dd67b4e8ca4db84ff7f2f45c1672b475e68ed66c44590485941",
    "zero-functions.csv.gz": "ff897e5359fa54cb05a3868cf9a2edf662b87652e0551d63c2c7fb7827fb338a",
}
OPEN = {"open", "generated adapter for review"}


def arithmetic_exclusions(points, files):
    """Match complete function definitions, excluding independently callable neighbors."""
    excluded, _ = routes.build_routes(pc.ROOT, files, points)
    if not routes.reorder_disabled(points):
        return {}
    code = (pc.ROOT / routes.ARITHMETIC).read_text().splitlines()
    out = {}
    for n, line in enumerate(code, 1):
        m = re.match(r"^[A-Za-z_][\w *]*?\b(nvarray_\w+|divide_column_rows)\(", line)
        if not m:
            continue
        end = code.index("}", n) + 1
        entries = {excluded.get((routes.ARITHMETIC, i)) for i in range(n, end + 1)}
        if len(entries) != 1 or None in entries:
            continue
        reason, guard = entries.pop()
        if not guard:
            out[m[1]] = f"arithmetic.cpp:{n}-{end}. {reason}"
    require(
        "nvarray_strided_row_loop" in out
        and "nvarray_clip_repeated_row" not in out
        and "nvarray_strided_pair_extreme" not in out,
        "unverified arithmetic caller map",
    )
    return out


def template_reason(symbol, disabled, division):
    # Match the outer symbol only. A lambda's parameter may itself mention
    # another template. Never infer that the outer operation is that one.
    match = re.match(
        r"^(?:[\w *]+\s+)?(nvarray_\w+|divide_column_rows)(?:<([^<>]*)>\(|\(|<)", symbol
    )
    if not match:
        return ""
    name = match[1]
    if name in disabled:
        return disabled[name]
    if match[2] is None:
        return ""
    args = tuple(s.strip() for s in match[2].split(","))
    if name == "nvarray_search_ordered_block" and len(args) == 4:
        compare, src, query, right = args
        if (
            compare == "double"
            and (src == "double") != (query == "double")
            and right in ("true", "false", "0", "1")
        ):
            return (
                "search.cpp:86-99 requires either an integral comparison or two double "
                "operands for batch. Mixed float and integral operands fail both checks "
                "before the only calls at 112 and 116."
            )
    if name == "nvarray_block_repeated_strided" and len(args) == 3:
        if args[0] in ("0", "1", "2") or args[0] == "3" and not division:
            return (
                "arithmetic.cpp:684-702 requires operation >= 8 or a selected division "
                "branch for operation 3. Neither condition holds on this build."
            )
    if (
        name == "nvarray_stepped_row_extreme_avx2"
        and len(args) == 4
        and args[-1] in ("2", "3", "4")
    ):
        return (
            "arithmetic.cpp:1286-1292 binds these widths to the column count. "
            "The only AVX2 call at 1235-1236 requires at least five columns."
        )
    if (
        name == "nvarray_load_numpy_word"
        and len(args) == 2
        and args[0] in ("unsigned char", "signed char")
        and args[1] in ("true", "1")
    ):
        return (
            "_conversion.pxi:438 rejects byte swapping for a one-byte source. "
            "The other loads at 400 and 458 use words of at least two bytes."
        )
    if (
        name == "nvarray_unary_output_rows_loop"
        and len(args) == 5
        or name == "nvarray_unary_output_rows_op"
        and len(args) == 2
    ):
        kind, op = args[:2]
    elif name == "nvarray_output_unary_value" and len(args) == 1:
        kind = symbol.split(name)[0].replace("__cdecl", "").strip()
        op = args[0]
    else:
        return ""
    if (kind == "double" and op == "2") or (
        kind == "unsigned char" and op in ("0", "3")
    ):
        return (
            "_unary_kernels.pxi:235-242 rejects floating inversion and Boolean "
            "positive or negative before the only strided output calls at 314-328. "
            "The switch at 155-159 preserves the four operation codes."
        )
    return ""


def review(raw, write=False):
    baseline()
    for k, digest in PINS.items():
        require(pc.sha(BASE / k) == digest, "compiler input " + k)
    m = pc.document(BASE / "manifest.json")
    pending = defaultdict(dict)
    for r in pc.read(BASE / "zero-functions.csv.gz"):
        pending[r["profile"]][int(r["record"])] = r
    files = {p.relative_to(pc.ROOT).as_posix() for p in sources(pc.ROOT)}
    require(routes.reviewed(pc.ROOT, files), "reviewed source set")
    rows = []
    for name in contour.PROFILES:
        host, mode = name.split("-")
        info = m["profiles"][name]
        folder = raw / (host + "-data")
        path = folder / mode / "native-coverage/native-functions.csv"
        sites = folder / mode / "path-sites.json"
        for f in (path, sites):
            require(
                pc.sha(f) == info["inputs"][f.relative_to(folder).as_posix()],
                "compiler profile " + name,
            )
        points = pc.document(sites)
        disabled = arithmetic_exclusions(points, files)
        arms = [
            p
            for p in points
            if p["source"] == routes.ARITHMETIC
            and p["line"] in (685, 687, 689)
            and "directive" in p
        ]
        require(
            len(arms) == 3 and all(type(p.get("selected")) is bool for p in arms),
            "division directives",
        )
        division = any(p["selected"] for p in arms)
        funcs = pc.read(path)
        require(len(funcs) == info["functions"], name)
        covered = 0
        for index, func in enumerate(funcs, 1):
            symbol = func["function"]
            proof = template_reason(symbol, disabled, division)
            before = pending[name].get(index)
            if int(func["calls"]):
                require(not proof, (name, symbol, proof, "unexpected call"))
                require(before is None, "called zero record")
                continue
            require(before and before["function"] == symbol, "misaligned function")
            item = dict(before)
            if proof and before["status"] in OPEN:
                item.update(status="excluded by source", evidence=proof)
                covered += 1
            rows.append(item)
        print(name, covered, "new exclusions", flush=True)
    require(len(rows) == m["zero_functions"], "incomplete compiler audit")
    counts = Counter(r["status"] for r in rows)
    contour.output_table(BASE / "reviewed-functions.csv.gz", rows, write)
    report = dict(
        inputs=PINS,
        tools={p.name: pc.sha(p) for p in (Path(__file__), Path(routes.__file__))},
        decisions=counts,
        functions=m["functions"],
        zero=len(rows),
        remaining=sum(counts[k] for k in OPEN),
    )
    contour.output_json(BASE / "templates.json", report, write)
    print(counts, report["remaining"], "remaining")
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--raw", type=Path, default=compiler.RAW)
    args = parser.parse_args()
    report = review(args.raw, args.write)
    if args.strict and report["remaining"]:
        raise SystemExit(1)
