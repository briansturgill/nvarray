"""Resolve constant portable returns and their callers on the two frozen source inventories."""

import argparse
import re

from combined_compiler import BASE as COMPILED, DIAGNOSTIC, RAW
from destination_review import ORIGINAL
from dispatch_review import PRIOR_COMPILER, check_source
from path_build_routes import selection
from path_contour_check import require
from path_contour_review import PROFILES, group_sites, output_json, output_table
import path_coverage as pc
from probe_review import markers
from protocol_review import BASE as PRIOR
from protocol_counts import BASE as COUNTERS
from template_review import OPEN

BASE = PRIOR.parent / "portable-1224"
PINS = {
    "combined": (
        "f16cc88fe930659e3bd0dc687c84f54ab5407555f206423fd859239aea4c0433",
        "b5aa116cf4fcc1e5c9934753090142c85da4261edd56c1f45c483e4adc1a7680",
        "b71ea235e20514afd75a339519a2f5991c9bc9668dac029e97c2dc1935a2ffca",
    ),
    "contour": (
        "4262aca766529118e7266f7a94a8688cbdfa26e887b34d797c7f7480d11df863",
        "cb1637995e567f2522edf276cbac559d52bb0c7e2667640c4d2332f67965f25c",
        "e9fb13179444d061a63d564fdecda9362f3e4847728d4b63a2da57ddd7208e7b",
    ),
}


def portable(points, current, common):
    # This exact block also proves that the common flag and the branch
    # selection agree, independently of the profile name.
    require(
        selection(points, [(108, 115, "if"), (116, 120, "else")])
        == (not common, common),
        "common selection",
    )
    if not common:
        return False
    for source, arms in (
        (
            "nvarray/_kernels/platform.h",
            [(7, 8), (12, 13), (17, 18), (29, 33), (58, 62)],
        ),
        ("nvarray/_search.pxi", [(1331, 1376)]),
    ):
        for first, last in arms:
            matching = [
                x
                for x in points
                if x["source"] == source and x["line"] in (first, last + 1)
            ]
            require(
                [(x.get("line"), x.get("last"), x.get("directive")) for x in matching]
                == [(first, last, "if"), (last + 1, last + 2, "else")]
                and matching[0].get("selected") is False
                and matching[1].get("selected") is True,
                (source, first, "wrong portable selection"),
            )
    require(
        selection(points, [(1619, 1624, "if"), (1625, 1626, "else")]) == (False, True),
        "unexpected ARM kernels",
    )
    shift = 0 if current else -2
    arms = [
        (3959, 3960, "if", True),
        (4357, 4358, "if", False),
        (4359, 4439, "elif", False),
        (4440, 4441, "else", True),
        (4466, 4467, "if", True),
        (4767, 4768, "if", True),
        (8593, 8598, "if", False),
        (8599, 8600, "else", True),
        (9114, 9119, "if", False),
        (9120, 9121, "else", True),
        (9693, 9720, "if", False),
        (9775, 9818, "if", False),
        (9819, 9835, "elif", False),
        (9836, 9837, "else", True),
        (9881, 9903, "if", False),
        (9904, 9905, "else", True),
        (10104, 10122, "if", False),
        (10123, 10124, "else", True),
        (10132, 10163, "if", False),
        (10164, 10176, "elif", False),
        (10177, 10178, "else", True),
    ]

    def offset(n):
        return n + shift if n >= 8593 else n

    selections = selection(
        points, [(offset(n), offset(end), kind) for n, end, kind, _ in arms]
    )
    require(
        selections == tuple(value for *_, value in arms),
        ("unexpected portable implementation", selections),
    )
    return True


def decisions(common, current):
    fixed = {}

    def add(file, lines, value, reason):
        for line in lines:
            key = ("nvarray/_" + file + ".pxi", line, 0)
            require(key not in fixed, ("duplicate rule", key))
            fixed[key] = value, reason

    if not common:
        add(
            "shape",
            [1018],
            False,
            "The sole call at _shape.pxi:1086 requires a nonpacked axis of length at least eight, stride ±1 and trailing size at least eight. Full reversal requires the negative trailing size at that axis (_unary_math.pxi:1-7).",
        )
        return fixed
    shift = 0 if current else -2
    boolean = "The portable build selects _platform.pxi:116. The first operand in _reductions.pxi:2195,2277,2330,2388 is false. These are the only entries into the Boolean row and column shortcuts."
    add("reductions", [2217, 2241, 2329, 2347, 2387, 2405], False, boolean)
    add(
        "reductions",
        [2261, 2265, 2266, 2270, 2294, 2297, 2300, 2304, 2305, 2308, 2360, 2363, 2366],
        None,
        boolean,
    )
    add(
        "binary_math",
        [4001],
        False,
        "The first operand at _binary_math.pxi:4002 requires a nonportable build. _platform.pxi:116 is selected.",
    )
    columns = f"The selected return at _platform.pxi:{9121+shift} calls nvarray_can_defer_divide, which returns zero at {8600+shift}."
    add(
        "division",
        [261],
        False,
        columns + " The assignment at _division.pxi:253-259 requires that check.",
    )
    add(
        "shape",
        [1016, 1018, 1020, 1022, 1023, 1025],
        None,
        columns
        + " It short-circuits the sole call to _cumulative_has_nan at _shape.pxi:1086.",
    )
    for lines, fn, location in [
        ([936], "axis1_int64_product", 10124),
        ([951, 1139], "axis0_int64_reduce", 9722),
        ([967, 1057], "axis1_float_reduce", 9905),
        ([981, 1097], "axis0_reduce", 9837),
        ([1156], "axis1_integer_sum", 10178),
    ]:
        add(
            "reductions",
            lines,
            False,
            f"The final required nvarray_{fn} operand returns zero at _platform.pxi:{location+shift} in this build.",
        )
    stop = "The stub at _platform.pxi:120 always disables vector math. It makes _blocked_arccos return false at _unary_math.pxi:1002."
    add("unary_math", [996], True, stop)
    add("unary_math", [1008, 1010, 1014, 1016, 1018, 1022, 1023], None, stop)
    math = (
        stop
        + " The selected checks at _platform.pxi:3960,4467,4768 return zero. The tangent stub returns zero at 4441."
    )
    add("arithmetic_kernels", [827], True, math)
    add("binary_math", [1880, 2195], True, math)
    add(
        "unary_math", [1080, 1084, 1088, 1092, 1105, 1716, 1728, 1731, 1734], True, math
    )

    def native_only(file, lines, caller):
        proof = f"The branch at {caller} requires a nonportable build. It is the only caller of this helper family."
        if file.endswith(".cpp"):
            for line in lines:
                fixed["nvarray/_kernels/" + file, line, 0] = (None, proof)
        else:
            add(file, lines, None, proof)

    native_only("array", [3020, 3026], "_array.pxi:3135-3141")
    native_only(
        "assembly.cpp",
        [211, 215],
        "_assembly.pxi:1681-1682 via _stack_last_three_direct at 1552",
    )
    native_only("sorting.cpp", [59, 66, 67, 69, 71, 88], "_search.pxi:2449-2450")
    native_only(
        "platform",
        [1415, 1429, 1437, 1440, 1449, 1450, 1455],
        "_binary_dispatch.pxi:350-359",
    )
    native_only(
        "platform", [1468, 1476, 1487, 1490, 1499], "_binary_math.pxi:6069-6079"
    )
    native_only(
        "platform",
        [n + shift for n in (10623, 10629, 10636)],
        "_binary_dispatch.pxi:277-287",
    )
    add(
        "operator_kernels",
        [2634],
        False,
        columns + " The assignment at _operator_kernels.pxi:2622 requires that check.",
    )
    add(
        "reductions",
        [2046],
        False,
        f"nvarray_axis0_int64_reduce returns false at _platform.pxi:{9722+shift}.",
    )
    add(
        "binary_math",
        [6093],
        False,
        "The first operand requires NEON, MSVC ARM64 or SSE2. The selected else arms at platform.h:9,14,63 disable all three.",
    )
    add(
        "operator_kernels",
        [2511],
        False,
        "The first operand requires NVARRAY_DARWIN_ARM64, zero in the selected branch at platform.h:34.",
    )
    bins = "The selected branch of nvarray_count_small_bins at _search.pxi:1377 returns false at 1378. The caller at 2884 requires success."
    add("search", [2881], False, bins)
    add("search", [2891, 2895, 2896], None, bins)
    vec = "The assignment at _predicates.pxi:1620 requires ARM64 kernels or SSE2. The selected else arms at _platform.pxi:1625 and platform.h:63 disable both."
    add("predicates", [1627, 1667], False, vec)
    add("predicates", [1628], None, vec)
    return fixed


def site_proof(status, direction, reason):
    if direction is None:
        require(status == "unentered", ("entered dead body", status, reason))
    else:
        require(
            status == ("taken only" if direction else "rejected only"),
            ("contradictory guard", status, direction, reason),
        )
    return reason


BLOCKED = {
    "copy_reverse_flat": "_array.pxi:3135-3141",
    "copy_reverse_values": "_array.pxi:3135-3141 via nvarray_copy_reverse_flat",
    "stack_last_three_native": "_assembly.pxi:1681-1682 via _stack_last_three_direct",
    "sort_float_triplets": "_search.pxi:2449-2450",
    "sort_float_triplets_ordered": "_search.pxi:2449-2450 via nvarray_sort_float_triplets",
    "mirrored_bool_rows": "_binary_dispatch.pxi:350-359",
    "mirrored_bool_rows_loop": "_binary_dispatch.pxi:350-359 via nvarray_mirrored_bool_rows",
    "where_mirrored_rows": "_binary_math.pxi:6069-6079",
    "where_mirrored_rows_loop": "_binary_math.pxi:6069-6079 via nvarray_where_mirrored_rows",
    "mirrored_int64_ordered_rows": "_binary_dispatch.pxi:277-287",
}


def function_proof(symbol, common):
    if common:
        family = re.match(r"^(?:void )?(?:__cdecl )?nvarray_([a-z0-9_]+)[<(]", symbol)
        if family and family[1] in BLOCKED:
            return (
                f"The only entry at {BLOCKED[family[1]]} requires a nonportable build."
            )
    match = re.match(
        r"^(?:long|__int64) (?:__cdecl )?nvarray_predicate_stride_two<([345])>\(",
        symbol,
    )
    if match:
        return "_predicates.pxi:62-65 only calls the stride-two helper for double source with operation number at most two."
    match = re.match(
        r"^void (?:__cdecl )?nvarray_cumulative_transposed<(double|unsigned char), \1, ",
        symbol,
    )
    if match:
        if match[1] == "unsigned char":
            return "_shape.pxi:1076-1082 excludes Boolean targets from group_slices. Only grouped nonpacked calls enter the transposed loop at 869-870."
        if common:
            return "The portable column gate is false at _shape.pxi:1084. Double output cannot enter the grouped transposed loop at 869-870."
    if common and re.search(
        r"\b__pyx_f_7nvarray_5_core__(_?cumulative_has_nan|all_boolean_columns|any_boolean_columns|reduce_boolean_rows)\(",
        symbol,
    ):
        return "The only callers are blocked by the selected column gate or Boolean shortcuts. See _shape.pxi:1084-1086 and _reductions.pxi:2195,2277,2330,2388."
    return ""


def review(current, write):
    return review_inventory(
        current,
        write,
        PRIOR,
        COUNTERS,
        BASE,
        PINS,
        lambda points, current, common, host: decisions(common, current),
        caller_proofs,
    )


def caller_proofs(raw, common, name, root, info):
    proof = {}
    for i, r in enumerate(raw, 1):
        reason = function_proof(r["function"], common)
        if reason:
            require(int(r["calls"]) == 0, ("observed function", name, i, reason))
            proof[i] = ("excluded by callers", reason)
    return proof


def review_inventory(
    current,
    write,
    prior,
    counters,
    base,
    pins,
    site_rules,
    compiler_rules,
    *,
    carry_calls=False,
):
    source = check_source(current)
    label = "combined" if current else "contour"
    src = DIAGNOSTIC if current else ORIGINAL
    dest = base / label
    if write:
        dest.mkdir(exist_ok=True, parents=True)
    old = prior / label
    counts = counters / label
    require(
        (
            pc.sha(old / "manifest.json"),
            pc.sha(old / "open-paths.csv.gz"),
            pc.sha(counts / "manifest.json"),
        )
        == pins[label],
        "changed prior reports",
    )
    paths = pc.read(old / "open-paths.csv.gz")
    summary = pc.document(old / "manifest.json")
    comp = pc.document(counts / "manifest.json")
    builds = pc.document((COMPILED if current else PRIOR_COMPILER) / "manifest.json")
    require(
        source == summary["source"] == comp["source"] == builds["source"],
        "source mismatch",
    )
    data = RAW if current else pc.ROOT / "build/audit-frontier-1223"
    require(len(paths) == summary["open_sites"], "wrong inventory")
    details = []
    profiles = {}
    for name in PROFILES:
        host, mode = name.split("-")
        points = pc.document(src / name / "path-sites.json.gz")
        markers(points, current)
        common = portable(points, current, mode == "common")
        rules = site_rules(points, current, common, host)
        differences = (
            pc.read(COMPILED / (name + "-observations.csv.gz"))
            if current
            else [
                r
                for r in pc.read(PRIOR_COMPILER / "additional-observations.csv.gz")
                if r["profile"] == name
            ]
        )
        contrary = {r["id"] for r in differences}
        found = set()
        for r in paths:
            key = r["source"], int(r["line"]), int(r["column"])
            if not r[name] or key not in rules:
                continue
            require(
                key not in found and r["id"] not in contrary,
                (name, key, "unexpected observation"),
            )
            found.add(key)
            direction, reason = rules[key]
            details.append(
                dict(
                    profile=name,
                    id=r["id"],
                    before=r[name],
                    status="source proven",
                    proof=site_proof(r[name], direction, reason),
                )
            )
            r[name] = ""
            r["open_count"] = int(r["open_count"]) - 1
        require(found == set(rules), (name, "unused rule", set(rules) - found))
        previous = comp["profiles"][name]
        info = builds["profiles"][name]
        root = data / (host + "-data")
        csv = root / mode / "native-coverage/native-functions.csv"
        mapping = root / mode / "path-sites.json"
        require(
            pc.sha(csv)
            == info["inputs"][mode + "/native-coverage/native-functions.csv"]
            and pc.sha(mapping) == info["inputs"][mode + "/path-sites.json"]
            and pc.document(mapping) == points
            and info["binary"] == previous["binary"],
            "compiler profile",
        )
        raw = pc.read(csv)
        proof = compiler_rules(raw, common, name, root, info)
        pending = pc.read(counts / (name + ".csv.gz"))
        # Every matching record must still be open after the independent
        # supplementary, dispatch, flush and protocol counter reviews.
        require(
            set(proof) <= {int(r["record"]) for r in pending if r["status"] in OPEN},
            (name, "counter proof outside the unresolved inventory"),
        )
        result = []
        for r in pending:
            i = int(r["record"])
            require(raw[i - 1]["function"] == r["function"], "counter identity")
            if i in proof:
                require(not int(r["calls"] or 0), "unexpected additional call")
            if r["status"] in OPEN:
                result.append(
                    dict(
                        record=i,
                        function=r["function"],
                        before=r["status"],
                        status=proof[i][0] if i in proof else r["status"],
                        proof=proof[i][1] if i in proof else "",
                    )
                )
                if carry_calls:
                    require(not int(r["calls"] or 0), "open counter has calls")
                    result[-1]["calls"] = r["calls"]
        require(
            len(result) == previous["remaining"] == len({r["record"] for r in result}),
            "missing zeros",
        )
        output_table(dest / (name + ".csv.gz"), result, write)
        reviewed = sum(bool(r["proof"]) for r in result)
        profiles[name] = dict(
            binary=info["binary"],
            source_proofs=len(found),
            reviewed=reviewed,
            remaining=len(result) - reviewed,
        )
    opened = [
        dict(r, open_count=int(r["open_count"])) for r in paths if int(r["open_count"])
    ]
    output_table(dest / "proofs.csv.gz", details, write)
    output_table(dest / "open-paths.csv.gz", opened, write)
    output_table(dest / "open-path-groups.csv", group_sites(opened), write)
    result = dict(
        schema=1,
        source=source,
        profiles=profiles,
        open_sites=len(opened),
        open_everywhere=sum(r["open_count"] == 10 for r in opened),
        open_build_sites=sum(r["open_count"] for r in opened),
        remaining=sum(x["remaining"] for x in profiles.values()),
    )
    require(
        result["open_build_sites"] + len(details) == summary["open_build_sites"],
        "site accounting",
    )
    output_json(dest / "manifest.json", result, write)
    print(label, {k: v for k, v in result.items() if type(v) is int}, flush=True)
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
