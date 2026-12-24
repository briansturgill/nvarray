"""Reconcile the ordered search, adjacent truth, and row template guards."""

import argparse
import re

from path_build_routes import ARITHMETIC, PLATFORM, SEARCH
from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory
from selection_review import BASE as PRIOR
from selection_counts import BASE as COUNTERS
from quotient_review import BASE as DIVISION, X64

BASE = PRIOR.parent / "rows-1224"
PINS = {
    "contour": (
        "776dfb9b032ebffa5d74def7b2d7f597206ca5ce69066a5661b9b7c6086e1353",
        "7073e2963a184d0799ad62972680976cb5d06d56ac054ffff47cf8d9941a09a2",
        "0c08ced1773f8dd4e26762d1e74039eb2430e8345c439f513711126fb5e3bb2d",
    ),
    "combined": (
        "2d3ebdfbb7844f0a5e5f4370b620a405984bb6acfa7fe7861d511f7a6eb890d9",
        "c0a1542e3b7a9f24e8972a4a1a0d13d677d4b3951c7d4506b6d591aa64f837e8",
        "8fe95f23ef0fe4b21803f981e2fa0470a620f3f528875bf493591fd04cd0d249",
    ),
}
BOOL = "Only _reduce_truth_typed with any_value false can call these helpers (_search.pxi:635-673). count_nonzero returns via sum for BOOL at 767-768 before every call to _reduce_truth with that flag. The any reduction passes true."
ORDER = "Neither Windows native arm at _platform.pxi:5790 or 4880 is selected. nvarray_ordered_search_fp_supported returns false via nvarray_default_mxcsr. Its check at _search.pxi:1678 precedes both calls and the merge loops."
WIDTH = "The only caller at _operator_kernels.pxi:2376 requires width >= 2 at 2231-2232. The dispatch at arithmetic.cpp:806-810 selects explicit widths 2, 3 and 4, leaving the width-zero template with count >= 5."
GEORGE = "The GCC x86-64 branch at arithmetic.cpp:709 returns through the paired block at 715-719 for every comparison (8-13), and every logical row (20-22) wider than four. Thus the op 11 loop at 741 cannot execute."
FLUFFY = "GCC ARM64 returns through the paired block for comparisons wider than four (arithmetic.cpp:711-719). For logical operations 741-750 return before the generic dense loop, and widths 2-4 fail the count >= 8 guard at 728."
APPLE = "On Apple ARM64, arithmetic.cpp:713-719 returns through the paired block whenever count > 4 and op >= 8."
LOCAL = " The first lambda at 723 is distinct from the outer broadcast lambda at 766 and the enclosing function."
AVX = "The profiled x86-64 host supports AVX2. The selected avx2.h implementation caches the CPU test. The quotient probe reached all 48 fused blocks and the original profile contains positive isnan AVX2 calls."


def validate(points, source, arms):
    expected = {
        line: (last, directive, selected) for line, last, directive, selected in arms
    }
    found = set()
    for p in points:
        if p["source"] != source or p["line"] not in expected:
            continue
        n = p["line"]
        require(
            n not in found
            and type(p.get("selected")) is bool
            and (p.get("last"), p.get("directive"), p["selected"]) == expected[n],
            (source, n, "wrong selection"),
        )
        found.add(n)
    require(found == expected.keys(), (source, "missing selection"))


def rules(points, current, common, host):
    native = not common
    x64 = native and host in X64
    arm = native and not x64
    bill = native and host == "bill"
    fred = native and host == "fred"
    fluffy = native and host == "fluffy"
    mac = native and host == "theburrow"
    george = native and host == "george2"
    offset = 0 if current else -2
    validate(
        points,
        PLATFORM,
        [
            (4880, 4881, "if", bill),
            (4882, 4883, "else", not bill),
            (5790, 5791, "if", fred),
            (5792, 5793, "else", not fred),
            (
                8953 + offset,
                8954 + offset,
                "else",
                common and host not in ("fluffy", "george2"),
            ),
            (11249 + offset, 11251 + offset, "if", george),
            (11253 + offset, 11271 + offset, "if", arm),
            (11272 + offset, 11276 + offset, "else", not arm),
        ],
    )
    validate(
        points,
        ARITHMETIC,
        [
            (603, 609, "if", x64),
            (611, 615, "if", native),
            (685, 686, "if", x64),
            (687, 688, "elif", fred),
            (689, 690, "elif", mac),
            (706, 721, "if", native),
            (708, 709, "if", george),
            (710, 711, "elif", fluffy),
            (712, 713, "else", mac or fred or bill),
            (726, 732, "if", fluffy),
            (733, 738, "elif", fred),
            (740, 751, "if", fluffy or george),
        ],
    )
    fixed = {}

    def add(source, numbers, truth, proof):
        for n in numbers:
            fixed[source, n, 0] = truth, proof

    if not bill and not fred:
        add(SEARCH, [1617, 1619, 1621, 1686, 1687, 1689, 1693, 1695], None, ORDER)
        add(SEARCH, [1677], False, ORDER)
    if not arm:
        add(
            SEARCH,
            [84],
            True,
            f"Only ARM kernels can return -1 here. The scalar branch at _platform.pxi:{11272+offset} counts nonzeros in [0,size]. The GCC AVX2 version subtracts the number of zeros from the processed prefix then counts the tail.",
        )
    if native or host in ("fluffy", "george2"):
        add(
            SEARCH,
            [1265],
            False,
            "The only caller at _search.pxi:1569 tests period for nonzero. nvarray_weighted_bin_period at 1223-1238 returns zero or a value in [1,8]. The switch covers all eight.",
        )
        add(
            ARITHMETIC,
            [431],
            False,
            "Only op 8 through 13 enter the switch via arithmetic.cpp:465-470. Each has an explicit case.",
        )
        add(
            ARITHMETIC,
            [465],
            True,
            "The two callers at _operator_kernels.pxi:2314-2354 admit comparisons 8-13 (permuted within that range) and op 3. For op 3 the checked switch at arithmetic.cpp:453-464 returns for every admitted width between five and nine."
            + (
                " Width >=16 returns through 439-441. " + AVX
                if x64
                else " No wider division width is admitted."
            ),
        )
    if george:
        add(ARITHMETIC, [741, 743, 747], None, GEORGE)
    if x64 or fluffy:
        add(
            ARITHMETIC,
            [617, 619, 620, 622],
            None,
            "At arithmetic.cpp:684-701 only op >= 8"
            + (" or AVX2 division" if x64 else "")
            + " can reach this helper. The selected branches at 603-615 continue before the scalar path."
            + (" " + AVX if x64 else ""),
        )
    if mac:
        add(
            ARITHMETIC,
            [619],
            True,
            "Only op 3 reaches the scalar path at arithmetic.cpp:617 after 611-615. At 689-690 it requires target_column == 1. Positive source step already returns via 675-682. A negative source step negates target_step at 594-598.",
        )
        add(
            ARITHMETIC,
            [622],
            None,
            "On Darwin ARM64 division is the only scalar case. Its only caller requires a positive unit destination and a reversed source, so the adjusted step is -1 at 619.",
        )
    return fixed


ROW = re.compile(
    r"^(void )?nvarray_strided_row_loop<([0234]), (\d+), false, unsigned char>\(double const\*, unsigned char\*, double const\*(?:, long){8}\)::(\{lambda\(double, double\)#1\}|'lambda'\(double, double\))::operator\(\)\(double, double\) const$"
)


def reason(symbol, host, common):
    if re.match(
        r"^void (?:__cdecl )?nvarray_count_adjacent_truth(?:<unsigned char>|_loop<unsigned char, [12]>)\(",
        symbol,
    ):
        return BOOL
    if (common or host not in ("bill", "fred")) and re.match(
        r"^(?:int (?:__cdecl )?)?__pyx_f_7nvarray_5_core__ordered_float_without_nan\(",
        symbol,
    ):
        return ORDER
    m = ROW.fullmatch(symbol)
    if common or not m:
        return ""
    width, op = int(m[2]), int(m[3])
    compare = 8 <= op <= 13
    logical = 20 <= op <= 22
    if not (compare or logical):
        return ""
    if host == "theburrow" and m[1] and m[4].startswith("'lambda'") and not width:
        return WIDTH + " " + APPLE + LOCAL
    if m[1] or not m[4].startswith("{lambda"):
        return ""
    if host == "george2" and (compare or not width):
        return (WIDTH + " " if not width else "") + GEORGE + LOCAL
    if host == "fluffy" and ((not width and compare) or (width and logical)):
        return (WIDTH + " " if not width else "") + FLUFFY + LOCAL
    return ""


def compiler(raw, common, name, root, info):
    host = name.split("-")[0]
    if host in X64 and not common:
        require(
            any(
                "nvarray_isnan_avx2<" in r["function"] and int(r["calls"]) > 0
                for r in raw
            ),
            "missing AVX2 evidence",
        )
    out = {}
    for i, r in enumerate(raw, 1):
        why = reason(r["function"], host, common)
        if why:
            if ROW.fullmatch(r["function"]):
                require(r["source"] == ARITHMETIC, "misplaced lambda")
                if host == "theburrow":
                    sibling = r["function"].replace("'lambda'", "'lambda0'")
                    require(
                        sum(k["function"] == sibling for k in raw) == 1,
                        "missing outer lambda",
                    )
                else:
                    require(int(r["line"]) == 723, "different lambda")
            require(int(r["calls"]) == 0, (name, "observed row", i))
            out[i] = "excluded by callers", why
    return out


def review(current, write=False):
    label = "combined" if current else "contour"
    observations = pc.document(DIVISION / label / "manifest.json")["checks"]
    for h in X64:
        require(observations[h + "-native"]["fused"] == 48, "CPU feature changed")
    return review_inventory(
        current, write, PRIOR, COUNTERS, BASE, PINS, rules, compiler, carry_calls=True
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
