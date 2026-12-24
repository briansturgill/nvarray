"""Source and caller checks for zero-count December compiler records."""

from collections import defaultdict
import re

from frontier_proofs import STATIC_TEMPLATES, catalog, static_exclusions
from path_contour_check import require
import path_coverage as pc
from path_manifest import HOST_INFO
from path_native_evidence import validation_skipped


def conversion_reason(symbol, build):
    """Match the template arguments at the source's sole instantiations."""
    if validation_skipped(build, symbol):
        return (
            "_conversion.pxi:412-421 only calls the first (validation) visitor "
            "for a floating or uint64 source with int64 destination."
        )
    match = re.search(
        r"\bnvarray_(convert_numpy_buffer|convert_numpy_row|numpy_fits_int64)"
        r"<([^<>]+)>\(",
        symbol,
    )
    if not match:
        return ""
    func = match[1]
    args = [a.strip() for a in match[2].split(",")]
    expected = {
        "convert_numpy_buffer": 3,
        "convert_numpy_row": 4,
        "numpy_fits_int64": 3,
    }
    if len(args) != expected[func]:
        return ""
    if func == "numpy_fits_int64" and args[0] in {
        "signed char",
        "unsigned char",
        "short",
        "unsigned short",
        "int",
        "unsigned int",
        "long",
        "long long",
        "__int64",
    }:
        return (
            "_conversion.pxi:412-419 only invokes the int64 validation loop "
            "for float, double and uint64 sources."
        )
    if args[0] in ("signed char", "unsigned char"):
        swapped = args[1 if func == "numpy_fits_int64" else 2]
        if swapped in ("1", "true"):
            return (
                "_conversion.pxi:438 requires sizeof(Source) > 1 before "
                "selecting any byte-swapped instantiation."
            )
    if func == "convert_numpy_row" and args[1] == "unsigned char" and args[3] == "-1":
        return (
            "_conversion.pxi:427-430 excludes the reversed specialization "
            "when the target is unsigned char."
        )
    return ""


def comparison_reason(symbol, points):
    selected = {
        p["line"]
        for p in points
        if p.get("selected") and p["source"] == "nvarray/_kernels/arithmetic.cpp"
    }
    if 706 not in selected or len({708, 710, 712} & selected) != 1:
        return ""
    match = re.search(
        r"\bnvarray_paired_compare_block<(\d+), (?:true|1), (\d+)>\(", symbol
    )
    if match and int(match[2]) in (2, 3, 4):
        if 708 in selected and int(match[1]) < 20:
            return ""
        return (
            "arithmetic.cpp:674 fixes count at the template width. "
            "The selected scalar-row test at line "
            f"{next(iter(selected & {708, 710, 712})) + 1} excludes this "
            "operation at counts 2, 3 or 4 before the only call at 716."
        )
    if re.search(r"\bnvarray_dense_column_rows<0, (?:0|false), unsigned char,", symbol):
        if 708 in selected or 712 in selected:
            return (
                "_operator_kernels.pxi:2230-2238 requires a width of at least "
                "two before line 2376. arithmetic.cpp:806-810 handles 2 to 4 "
                "separately. At width > 4 the comparison returns by 719 "
                "before line 753. The outer call at 766 uses true."
            )
    return ""


def direct_adapters(generated, rows):
    """Require a called local PGO body containing just the forwarding return."""
    locations = defaultdict(list)
    for r in rows:
        match = re.search(r"__cdecl (__pyx_\w+)\(", r["function"])
        if match and r["generated_source"] == "nvarray/_core.cpp":
            locations[match[1]].append(r)
    proofs = {}
    source = generated.read_text().splitlines()
    for index, line in enumerate(source[:-2]):
        match = re.fullmatch(
            r"static PyObject \*(__pyx_(?:getprop|mp_subscript)_7nvarray_5_core_\w+)"
            r"\([^()]+\) \{",
            line,
        )
        if not match or source[index + 2] != "}":
            continue
        call = re.fullmatch(
            r"  return (__pyx_pw_7nvarray_5_core_\w+)\(o(?:, i)?\);", source[index + 1]
        )
        if not call:
            continue
        parent, child = locations[match[1]], locations[call[1]]
        if len(parent) != 1 or len(child) != 1:
            continue
        caller, wrapper = parent[0], child[0]
        if (
            not int(caller["calls"])
            or int(wrapper["calls"])
            or int(caller["generated_line"]) not in (index + 1, index + 2)
        ):
            continue
        line_no = int(wrapper["generated_line"])
        if not any(
            (" *" + call[1] + "(") in s and s.endswith(" {")
            for s in source[max(0, line_no - 10) : line_no]
        ):
            continue
        proofs[wrapper["function"]] = (
            f"_core.cpp:{index + 2} unconditionally calls {call[1]} from "
            f"{match[1]} with {caller['calls']} local PGO entries."
        )
    return proofs


def classify(host, mode, points, generated, rows, dead, observed, locations):
    build = HOST_INFO[host][2] + ("-common" if mode == "common" else "")
    adapters = direct_adapters(generated, rows) if host in ("bill", "fred") else {}
    functions = catalog(pc.ROOT)[1]
    text = generated.read_bytes()
    for symbol, (_, _, refs) in STATIC_TEMPLATES.items():
        require(
            text.count(symbol.encode()) == 1 + len(refs),
            f"changed generated {symbol} usage",
        )
    excluded = {symbol: reason for symbol, _, _, reason in static_exclusions(points)}
    del text
    by_owner = {}
    for row in observed:
        source, line, owner = locations[row["id"]]
        if owner not in functions or owner in by_owner:
            continue
        src, start, end, _ = functions[owner]
        if (
            src == source
            and start <= line <= end
            and (row["entered"] or row["rejected"])
        ):
            by_owner[owner] = (row["id"], row["entered_by"] or row["rejected_by"])
    for i, row in enumerate(rows, 1):
        name = row["function"]
        match = re.search(r"\b__pyx_f_7nvarray_5_core_(_\w+)\(", name)
        owner = match[1] if match else ""
        why = conversion_reason(name, build)
        if (
            "nvarray_paired_compare_block<" in name
            or "nvarray_dense_column_rows<" in name
        ):
            why = comparison_reason(name, points)
        for symbol, reason in excluded.items():
            if symbol + "<" in name:
                why = reason
        if owner in functions:
            src, first, last, _ = functions[owner]
            why = dead.get((src, first), "")
        if why:
            require(int(row["calls"]) == 0, f"{name} contradicts exclusion {why}")
            label = "excluded by source"
        elif int(row["calls"]):
            continue
        elif name in adapters:
            label, why = "unconditional caller", adapters[name]
        elif owner in by_owner:
            label = "local source observation"
            site, node = by_owner[owner]
            why = f"{site} witnessed by {node}"
        elif row.get("static_instructions") == "0":
            require(
                int(row["dynamic_instructions"]) == 0, "PGO instructions without code"
            )
            label = "no static instructions"
            why = "This PGO record contains no standalone executable instructions."
        elif re.search(r"\b__pyx_(?:tp_|obj_|pw_|pf_|g[bto]|getprop_|setprop_)", name):
            label, why = "generated adapter for review", ""
        else:
            label, why = "open", ""
        yield dict(
            record=i,
            function=name,
            source=row["source"],
            line=row["line"],
            generated_line=row["generated_line"],
            status=label,
            evidence=why,
        )
