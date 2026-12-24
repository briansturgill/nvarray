"""Reconcile inlined arithmetic expressions without overwriting suite counts."""

import gzip
from hashlib import sha256
import json
import re

from msvc_pgo_inventory import FUNCTION, BLOCK
from path_build_routes import ARITHMETIC, LIBM, TRIG, math_routes
from path_cython_slots import BINARIES
from path_native_evidence import column_selection

MSVC_SOURCE = "05d6ba7bbc46db2ec5c7f8474d13816995bad0fae9a24a62b8b29cd7ff53e15c"
PGO_SOURCE = "pgo-arithmetic.cpp.gz"
SORT = "nvarray/_kernels/sorting.cpp"
AVX = "nvarray_avx2_supported()"
HEADER = "nvarray/_kernels/avx2.h"
SELECT = "nvarray_x64_libm_simd::vbslq_u64(" + ", ".join(["long long __vector(2)"] * 3) + ")"


def directive(points, source, first, last, active):
    choices = [p for p in points if p["source"] == source and p["line"] == first]
    return (len(choices) == 1 and "directive" in choices[0]
            and choices[0].get("last") == last and choices[0].get("selected") is active)


def arithmetic_proofs(build, info, folder, rows, profile, points):
    """Use only the instrumented source and PGO witnesses for this Windows build."""
    if build not in ("arm64-windows", "amd64-windows"):
        return {}
    source = gzip.decompress((folder / PGO_SOURCE).read_bytes())
    if (info["compiler_binary"] != BINARIES[build] or info["compiler_status"]
            or sha256(source).hexdigest() != MSVC_SOURCE):
        raise ValueError("unexpected PGO arithmetic source or profile")
    by_name = {}
    for row in rows:
        by_name.setdefault(row["function"], []).append(row)

    def matches(name, line, calls):
        local = by_name.get(name, [])
        return (len(local) == 1 and local[0]["generated_line"] == str(line)
                and local[0]["generated_source"] == "" and int(local[0]["calls"]) == calls)

    proofs = {}
    for op, name, encoding, marker in ((0, "add", "0A@", 8710), (2, "multiply", "01", 8712)):
        # These two commutative operations only instantiate reverse=false.
        symbol = f"??$nvarray_row_arithmetic_value@${encoding}$0A@@@YA?A_PNN@Z"
        outer = (f"void __cdecl nvarray_repeated_row_loop<2, {op}, 0, 1>"
                 "(double const *, double *, double const *, __int64)")
        test = ("tests/test_full_benchmark.py::test_column_row_workload_fixtures"
                f"[column_row.{name}.2.forward.allocate-512]")
        visits = profile["markers"].get(test, {})
        if (matches(symbol, 59 + op, 0)
                and by_name[symbol][0]["mangled"] == symbol
                and matches(outer, 201 if build == "arm64-windows" else 200, 16)
                and profile["results"].get(test) == "passed"
                and visits.get(str(marker)) == visits.get("8770") == 2048
                and visits.get("8768") == 1024
                and not visits.get("8712" if op == 0 else "8710")
                and points[marker]["source"] == ARITHMETIC
                and points[marker]["line"] == 56 + op):
            proofs[symbol] = (
                "source expression via caller",
                f"{test} recorded 1,024 rows, 2,048 columns and 2,048 op {op} expressions "
                f"at instrumented arithmetic.cpp:{59 + op}. The width-two column provider "
                "at 205 has 16 PGO calls. The standalone helper remains at zero.",
            )
    if (build == "arm64-windows" and column_selection(points) == "other"
            and directive(points, ARITHMETIC, 733, 738, True)):
        detail = gzip.decompress((folder / "pgomgr-detail.txt.gz").read_bytes()).decode(
            "utf-8", errors="replace"
        )
        proofs.update(scalar_column_proofs(rows, detail))
    return proofs


def scalar_column_proofs(rows, detail):
    """Read the lambda's own source location before classifying a dense provider."""
    prefix = "void __cdecl nvarray_dense_column_rows<0, 1, unsigned char, class <"
    table = detail.partition("Function Name                        count")[2].partition(
        "Module name                    Function name"
    )[0]
    locations = {}
    for match in FUNCTION.finditer(table):
        if match[1].startswith("??R<lambda_"):
            block = BLOCK.match(table, match.end() + 1)
            if block:
                locations.setdefault(match[1], []).append((match[2], block[1], block[2]))
    proofs = {}
    for row in rows:
        name = row["function"]
        if not name.startswith(prefix) or row["generated_line"] != "585":
            continue
        token = name[len(prefix):].split(">>(", 1)[0]
        if not re.fullmatch("lambda_[0-9a-f]{32}", token):
            continue
        # The outer broadcast at 804 has the same template width, element
        # type and boolean argument. Only line 757 supplies the scalar case.
        own = locations.get(f"??R<{token}>@@QEBA@NN@Z")
        if own != [("0", "757", "757")]:
            continue
        twin = name.replace("rows<0, 1,", "rows<0, 0,")
        siblings = [r for r in rows if r["function"] == twin and r["generated_line"] == "585"]
        if len(siblings) != 1 or token not in row["mangled"]:
            continue
        if int(row["calls"]) or int(siblings[0]["calls"]):
            raise ValueError("positive count for excluded Fred scalar column provider")
        proofs[name] = (
            "guard excluded",
            "The lambda's own PGO block maps to instrumented arithmetic.cpp:757, "
            "the scalar-row argument at original line 724. Widths 2-4 dispatch "
            "separately and width < 2 is rejected. Line 712 returns for all larger "
            "widths before 735. Outer-broadcast lambdas map to 804 instead.",
        )
    return proofs


def selector_proofs(root, points, rows):
    """Check direct and floating select callers, including every active header."""
    if math_routes(points) != (True, False, False):
        return {}
    inactive = {}
    for p in points:
        if p.get("selected") is False:
            inactive.setdefault(p["source"], []).append((p["line"], p["last"]))
    # The Windows trig header is absent. Power reaches eligible_unary<0>,
    # while the signed range test is op 3 and the two hyperbolic functions
    # only serve the unselected unary provider.
    active = set()
    for source in {p["source"] for p in points} - {TRIG, "nvarray/_x64_libm_simd.h"}:
        for line, stmt in enumerate((root / source).read_text().splitlines(), 1):
            if re.search(r"\bvbslq_[fu]64\(", stmt) and not any(
                first <= line <= last for first, last in inactive.get(source, ())
            ):
                active.add((source, line))
    if active != {(LIBM, i) for i in (151, 186, 188, 195)}:
        return {}
    matches = [r for r in rows if r["function"] == SELECT and r["line"] == "83"
               and r["source"] == "nvarray/_x64_libm_simd.h"]
    if len(matches) != 1:
        return {}
    if int(matches[0]["calls"]):
        raise ValueError("unexpected hit in an excluded x64 vector select")
    return {SELECT: (
        "guard excluded",
        "The op 3 range check and both sinh and asinh selects in _arm64_libm.h "
        "require the inactive unary provider. Power uses eligible_unary<0>. "
        "The trig header and all other direct and floating select callers are inactive.",
    )}


def avx_callers(folder, points, inventory, quotient):
    """Recover object provenance in the same stable order as the GCC inventory."""
    if (folder.name != "george2-native" or len(quotient) != 16
            or not directive(points, ARITHMETIC, 1794, 1795, True)
            or not directive(points, SORT, 464, 465, True)):
        return {}
    helpers = [r for r in inventory if r["function"] == AVX]
    if len(helpers) != 3:
        return {}
    proofs = {}
    for unit, row, count in zip(("_core", "arithmetic", "sorting"), helpers, (59678, 0, 0)):
        report = json.loads(gzip.decompress((folder / f"{unit}.gcov.json.gz").read_bytes()))
        records = [
            (f, fn) for f in report["files"] for fn in f["functions"]
            if fn["demangled_name"] == AVX
        ]
        if (len(records) != 1 or records[0][0]["file"] != HEADER
                or records[0][1]["execution_count"] != count
                or records[0][1]["start_line"] != 8 or row["source"] != HEADER
                or row["generated_line"] != "8" or int(row["calls"]) != count):
            return {}
        if unit == "_core":
            continue
        if unit == "sorting":
            source, caller, line, hits = SORT, "nvarray_sort16_columns(", 480, 264
            reason = "sorting.cpp:465 is the first test in all 264 sort16 calls."
        else:
            source, caller, line, hits = ARITHMETIC, "nvarray_bounded_broadcast_divmod(", 1874, 19955
            reason = ("arithmetic.cpp:1795 evaluates AVX2 before FMA. All 16 separately "
                      "checked division controls took the fused branch.")
        providers = [
            (f, fn) for f in report["files"] if f["file"] == source
            for fn in f["functions"] if fn["demangled_name"].startswith(caller)
        ]
        if len(providers) != 1:
            return {}
        parent, fn = providers[0]
        if fn["execution_count"] != hits or [
            r["count"] for r in parent["lines"]
            if r.get("function_name") == fn["name"] and r["line_number"] == line
        ] != [hits]:
            return {}
        # The two local rows have identical symbol, source and line fields.
        proofs[id(row)] = (
            "source expression via caller",
            f"{unit}.gcov.json.gz retains its own zero. {reason} No core hits transferred.",
        )
    return proofs
