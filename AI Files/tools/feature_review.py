"""Reconcile the selected CPU branches without assuming a floating-point mode."""

import argparse
import re

from path_build_routes import ARITHMETIC, OPERATORS, PLATFORM
from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory
from row_review import BASE as PRIOR, validate, AVX
from quotient_review import BASE as DIVISION, X64

BASE = PRIOR.parent / "features-1224"
PINS = {
    "combined": (
        "75f71b6fa61bf9190a88884bdf2d3066bba525d895526b4fcf17a90bae667af0",
        "8afcd3f317c944d50f75139f112a6d39a5c1034829f4f298fe61582f145b8a52",
        "75f71b6fa61bf9190a88884bdf2d3066bba525d895526b4fcf17a90bae667af0",
    ),
    "contour": (
        "b6649f054063faaa96d1a629d721a7d6a559c6a85e038ec484741c5577e73cc4",
        "6a44b72333005822a5768ead34df5b2713884676d8ec3425e04e7ba3913c639a",
        "b6649f054063faaa96d1a629d721a7d6a559c6a85e038ec484741c5577e73cc4",
    ),
}
HEADER = "nvarray/_kernels/avx2.h"
SORT = "nvarray/_kernels/sorting.cpp"
VECTOR = "nvarray/_vector.pxi"
BLOCKED = (
    AVX
    + " Both callers of the blocked extreme routine are in the else arms at _platform.pxi:6343-6355."
)
REVERSED = "The only caller at _predicates.pxi:1767-1778 requires NVARRAY_MSVC_X64. The selected arm at platform.h:17-20 defines it as zero on this build."
SSE = "On Bill the selected CPUID test at _platform.pxi:2967-2973 caches SSE4.1 support. The instrumented profile calls the SSE4.1 round loop. The GNU test also checks the mutable MXCSR and is excluded from this proof."


def rules(points, current, common, host):
    bill = not common and host == "bill"
    validate(
        points,
        "nvarray/_kernels/platform.h",
        [(17, 18, "if", bill), (19, 20, "else", not bill)],
    )
    if common or host not in X64:
        return {}
    shift = 0 if current else -2
    late = 0 if current else -1
    validate(points, HEADER, [(8, 20, "if", bill), (21, 22, "else", not bill)])
    validate(
        points,
        ARITHMETIC,
        [(491, 497, "if", True), (603, 609, "if", True), (1052, 1066, "if", True)],
    )
    validate(points, SORT, [(464, 465, "if", True)])
    validate(points, OPERATORS, [(326, 328, "elif", True)])
    validate(points, VECTOR, [(232, 236, "if", True), (258, 262, "if", True)])
    validate(
        points,
        PLATFORM,
        [
            (2967, 2973, "if", bill),
            (2974, 2976, "else", not bill),
            (5359, 5360, "if", True),
            (5414, 5415, "if", True),
            (5421, 5426, "if", True),
            (5545, 5550, "if", True),
            (6343, 6346, "if", True),
            (6350, 6353, "if", True),
            (7535 + shift, 7536 + shift, "if", True),
            (8208 + shift, 8209 + shift, "if", True),
            (10944 + shift, 10953 + shift, "elif", True),
            (14589 + late, 14655 + late, "if", True),
        ],
    )
    fixed = {}

    def add(source, lines, truth, why=AVX):
        for n in lines:
            fixed[source, n, 0] = truth, why

    if bill:
        add(
            HEADER,
            [12, 15],
            False,
            AVX + " Both early failures preclude a true cached result.",
        )
        add(PLATFORM, [3107, 8327 + shift], False, SSE)
    add(ARITHMETIC, [493, 605, 1055], True)
    add(SORT, [465], False)
    add(OPERATORS, [327], True)
    add(VECTOR, [233, 259], True)
    add(
        VECTOR,
        [239, 241, 265, 267],
        None,
        AVX
        + " Both tile functions return immediately after the selected AVX2 call at _vector.pxi:233-235,259-261.",
    )
    add(PLATFORM, [5360, 5415, 6344, 6351, 8209 + shift], True)
    add(PLATFORM, [7536 + shift, 10945 + shift], False)
    add(PLATFORM, [6314, 6317, 6319, 6327, 6329], None, BLOCKED)
    add(
        PLATFORM,
        [5422],
        True,
        AVX + " The sole caller at _predicates.pxi:218-219 requires length >= 128.",
    )
    add(
        PLATFORM,
        [5425],
        True,
        "The sole caller at _predicates.pxi:218-219 permits only op 0 or 2. Case 0 already returned at 5424.",
    )
    add(
        PLATFORM,
        [5550],
        True,
        "All callers pass a unit step with either sign. See _array.pxi:1483,1495 and _conversion.pxi:301-307,425-430 where Step zero is filtered out. Positive step returns at 5549.",
    )
    add(
        PLATFORM,
        [14636 + late],
        False,
        AVX
        + f" The tree entry points at _predicates.pxi:1755-1777 and _platform.pxi:{14857+late}-{14865+late} require size >= 128.",
    )
    return fixed


def compiler(raw, common, name, root, info):
    host = name.split("-")[0]
    x64 = host in X64 and not common
    bill = host == "bill" and x64
    if x64:
        for tag in (
            ("nvarray_isnan_avx2<", "nvarray_round_loop_sse41<")
            if bill
            else ("nvarray_isnan_avx2<",)
        ):
            require(
                any(tag in r["function"] and int(r["calls"]) > 0 for r in raw),
                (name, tag, "missing feature evidence"),
            )
    out = {}
    for i, row in enumerate(raw, 1):
        symbol = row["function"]
        why = ""
        if x64 and re.match(
            r"^void (?:__cdecl )?nvarray_axis0_int_extreme_blocked<(?:true|false|0|1)>\(",
            symbol,
        ):
            why = BLOCKED
        if not bill and re.match(
            r"^(?:bool __cdecl )?nvarray_vecdot_product_tree_reversed\(", symbol
        ):
            why = REVERSED
        if why:
            require(int(row["calls"]) == 0, (name, i, "observed CPU fallback"))
            out[i] = "excluded by callers", why
    return out


def review(current, write=False):
    label = "combined" if current else "contour"
    observations = pc.document(DIVISION / label / "manifest.json")["checks"]
    for h in X64:
        require(observations[h + "-native"]["fused"] == 48, "CPU feature changed")
    return review_inventory(current, write, PRIOR, PRIOR, BASE, PINS, rules, compiler)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
