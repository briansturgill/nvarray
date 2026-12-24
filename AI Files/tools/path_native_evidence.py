"""Local compiler decisions and matching hits in distinct builds."""

import re

from path_build_routes import ARITHMETIC, math_routes


def other_hits(table, key, build):
    """Do not create empty hits while reporting an earlier zero-count record."""
    return table.get(key, set()) - {build}


def validation_skipped(build, name):
    """Match only the conditional int64 validation visitor or its own lambda."""
    gcc = build.removesuffix("-common") in ("aarch64-linux", "x86_64-linux")
    clang = build.removesuffix("-common") == "arm64-darwin"
    if not gcc and not clang:
        return False
    parent = re.search(
        r"nvarray_convert_numpy_buffer<([^,<>]+),\s*([^,<>]+),\s*(?:true|false)>"
        r"\(Py_buffer const\*, [^()]*\)::",
        name,
    )
    if not parent:
        return False
    # GCC numbers the two lambdas #1 and #2. Apple Clang calls them
    # 'lambda' and 'lambda0'. The second is the unconditional conversion.
    suffix = name[parent.end() :]
    first = (
        "{lambda(char const*, long, long, long)#1}"
        if gcc
        else "'lambda'(char const*, long, long, long)"
    )
    if not suffix.startswith(first):
        return False
    source, target = (item.strip() for item in parent.groups())
    integer = "long" if gcc else "long long"
    unsigned = "unsigned " + integer
    if target not in {"unsigned char", "double", integer} or source not in {
        "float",
        "double",
        integer,
        unsigned,
        "int",
        "unsigned int",
        "short",
        "unsigned short",
        "signed char",
        "unsigned char",
    }:
        return False
    return target != integer or source not in {"float", "double", unsigned}


def column_selection(points):
    """Read the active scalar-row comparison branch for this translation unit."""
    expected = [
        (706, 721, "if"),
        (708, 709, "if"),
        (710, 711, "elif"),
        (712, 713, "else"),
    ]
    rows = [
        p
        for p in points
        if p["source"] == ARITHMETIC and p["line"] in (706, 708, 710, 712)
    ]
    if [(p["line"], p.get("last"), p.get("directive")) for p in rows] != expected:
        return None
    if (
        any(type(p.get("selected")) is not bool for p in rows)
        or not rows[0]["selected"]
    ):
        return None
    return {(True, False, False): "gcc-x64", (False, False, True): "other"}.get(
        tuple(p["selected"] for p in rows[1:])
    )


def column_exclusion(selection, name):
    if selection is None:
        return None
    if selection == "gcc-x64" and re.search(
        r"\bnvarray_paired_compare_block<2[012], true, [234]>\(", name
    ):
        return (
            "The selected arithmetic.cpp:708-709 branch requires count > 4 or op < 20. "
            "This scalar-row specialization fixes the width at 2, 3 or 4 and op at 20, 21 or 22."
        )
    if selection in ("gcc-x64", "other") and re.search(
        r"\bnvarray_dense_column_rows<0, (?:0|false), unsigned char,", name
    ):
        return (
            "The only comparison entry at _operator_kernels.pxi:2185,2330 requires width >= 2. "
            "arithmetic.cpp:806-810 selects fixed widths 2 through 4 separately. The remaining "
            "widths exceed 4, so the scalar-row branch at 706-721 returns before line 753. "
            "The outer broadcast at 766 uses the other template argument."
        )
    return None


def checked_exclusions(points, inventory):
    selection = column_selection(points)
    proofs = {}
    for row in inventory:
        name = row["function"]
        if reason := column_exclusion(selection, name):
            if int(row["calls"]):
                raise ValueError(f"compiler hit contradicts column guard for {name}")
            proofs[name] = ("guard excluded", reason)
    # Only the op=3 unary range test uses this signed reinterpretation.
    # The power eligibility calls select op=0.
    sorting_off = [
        p
        for p in points
        if p["source"] == "nvarray/_kernels/sorting.cpp"
        and p["line"] == 325
        and p.get("last") == 355
        and p.get("selected") is False
    ]
    if math_routes(points) == (True, False, False) and len(sorting_off) == 1:
        for row in inventory:
            name = row["function"]
            if (
                row["source"] == "nvarray/_x64_libm_simd.h"
                and row["line"] == "45"
                and name
                == "nvarray_x64_libm_simd::vreinterpretq_s64_f64(double __vector(2))"
            ):
                if int(row["calls"]):
                    raise ValueError(
                        "compiler hit contradicts unsigned power eligibility route"
                    )
                proofs[name] = (
                    "guard excluded",
                    "_arm64_libm.h:193-194 uses this signed reinterpretation only for op 3. "
                    "Neither unary direction selects this provider. Power calls eligible_unary<0>.",
                )
    return proofs


def clang_column_exclusions(points, inventory):
    """Link the first Apple Clang lambda only to its excluded column provider."""
    if column_selection(points) != "other":
        return {}
    branches = [
        (p["line"], p.get("last"), p.get("directive"), p.get("selected"))
        for p in points
        if p["source"] == ARITHMETIC and p["line"] in (726, 733, 740)
    ]
    if branches != [
        (726, 732, "if", False),
        (733, 738, "elif", False),
        (740, 751, "if", False),
    ]:
        return {}
    proofs = {}
    for row in inventory:
        name = row["function"]
        if row["source"] != ARITHMETIC or not re.fullmatch(
            r"void nvarray_strided_row_loop<0, (?:8|9|1[0-3]|2[0-2]), false, unsigned char>"
            r"\(double const\*, unsigned char\*, double const\*(?:, long){8}\)"
            r"::'lambda'\(double, double\)::operator\(\)\(double, double\) const",
            name,
        ):
            continue
        # Use the actual nested template argument to distinguish the outer
        # broadcast's 'lambda0' even though both operators have the same type.
        argument = name.split("::operator()")[0]
        providers = [
            r
            for r in inventory
            if r["source"] == ARITHMETIC and (", " + argument + ">(") in r["function"]
        ]
        if len(providers) != 1 or not column_exclusion(
            "other", providers[0]["function"]
        ):
            continue
        if int(row["calls"]) or int(providers[0]["calls"]):
            raise ValueError("compiler hit contradicts excluded scalar-row lambda")
        proofs[name] = (
            "guard excluded",
            "The first lambda at arithmetic.cpp:723 feeds only the width-zero scalar-row "
            "provider at 753 on this build. The width guard at 712 returns before it. "
            "The outer broadcast at 766 uses the separately emitted lambda0.",
        )
    return proofs
