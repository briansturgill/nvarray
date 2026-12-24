"""Check the direct, overlapping and deliberately deferred unary destinations."""

from path_probe_checks import YES, NO

KERNELS = "nvarray/_unary_kernels.pxi"
MATH = "nvarray/_unary_math.pxi"
OPERATORS = "nvarray/_operator_kernels.pxi"
DIVISION = "nvarray/_division.pxi"
UNARY = "ffe2a867265a8a18d0825d913e458b7246f5b12740bbb62f5941ddbb45c6b203"


def unary_decisions():
    """Count guard outcomes, loop bodies and work independently of the driver."""
    required, work = {}, {}
    for op, switch, temporary in (
        ("negative", 156, 20),
        ("abs", 157, 26),
        ("positive", 159, 29),
    ):
        for width in (7, 8, 9):
            size = 2 * width
            for mode in ("same", "overlap", "disjoint", "deferred"):
                if mode == "deferred" and op == "positive":
                    continue
                name = f"{op}-{width}-{mode}"
                counts = work[name] = [0] * 34
                checks = required[name] = {}
                direct = mode == "disjoint" and op != "positive"
                overlap = mode == "overlap"
                rows = not direct and not overlap
                deferred = mode == "deferred"
                # Destination normalization and the direct strided math bypass.
                checks[OPERATORS, 3283] = (
                    3 if mode == "disjoint" or op == "positive" else 4,
                    0,
                )
                for line in (3547, 3613, 3659):
                    checks[OPERATORS, line] = (
                        (0, 0)
                        if line == 3659 and op == "positive"
                        else YES if deferred else NO
                    )
                checks[OPERATORS, 3665] = (
                    NO
                    if direct
                    else (
                        YES
                        if op != "positive" and mode in ("same", "overlap")
                        else (0, 0)
                    )
                )
                checks[MATH, 1637] = (2 if direct else 0,)
                checks[MATH, 1655] = (size if direct and op == "abs" else 0,)
                checks[MATH, 1658] = (size if direct and op == "negative" else 0,)
                if direct:
                    counts[22:24] = 2, size
                # A reversed overlapping destination must use a temporary. An
                # exact alias is safe, but its two strides are both negative.
                checks[250] = (0, 0) if direct else NO if overlap else YES
                checks[DIVISION, 143] = (
                    YES if mode == "same" else NO if overlap else (0, 0)
                )
                checks[269] = (0, 0) if direct else YES if overlap else NO
                checks[277] = (2 if overlap else 0,)
                for line in (20, 26, 29):
                    checks[line] = (size if overlap and line == temporary else 0,)
                if overlap:
                    counts[8:10] = 2, size
                    counts[30:32] = 1, size * 8
                # Require the double arm, operation, both stride decisions and
                # terminating loop tests. Each row ends with a failed column test.
                checks[313] = YES if rows else (0, 0)
                checks[195] = checks[155] = (int(rows),)
                for line in range(156, 160):
                    checks[line] = (int(rows and switch == line),)
                fixed = rows and mode != "same" and width == 8
                checks[138] = (0, 0) if not rows else YES if fixed else NO
                checks[141] = (
                    (0, 0) if not rows or fixed else NO if mode == "same" else YES
                )
                checks[123] = (2, 1) if rows else (0, 0)
                checks[126] = (size, 2) if rows else (0, 0)
    return required, work


def unary_issues(data, binary, points):
    from path_coverage import isolated_issues
    from path_site_proofs import BINARY_CALLERS, UNARY_CALLERS
    from path_unary_rows import cases

    required, work = unary_decisions()
    digests = {KERNELS: UNARY, **UNARY_CALLERS, **BINARY_CALLERS}
    errors, subjects = isolated_issues(
        data, binary, points, "unary_rows", cases(), required, KERNELS, digests, {}, {}
    )
    if errors:
        return errors, []
    for row in data["records"]:
        name = row["case"]
        if row["work"] != work[name] or row.get("reads") != (
            4 if name.endswith("-deferred") else 0
        ):
            return [f"incorrect unary destination or work for {name}"], []
    return [], subjects


def unary_proofs(profile, inventory, subjects):
    """Record the synthetic fallback separately from ordinary public dispatch."""
    by_case = {s["node"].split("[")[-1].rstrip("]"): s["node"] for s in subjects}
    proofs = {}
    for op, name in enumerate(("negative", "abs")):
        for width, sizes in ((8, (8,)), (0, (7, 9))):
            cases = [f"{name}-{n}-deferred" for n in sizes]
            if not all(case in by_case for case in cases):
                continue
            symbol = f"nvarray_unary_output_rows_loop<double, {op}, -2, 2, {width}>"
            for row in inventory:
                if not row["function"].startswith(
                    ("void " + symbol + "(", "void __cdecl " + symbol + "(")
                ):
                    continue
                proofs[row["function"]] = (
                    "observed in diagnostic",
                    f"{profile}/{by_case[cases[0]]} used a synthetic tuple subclass to decline "
                    "three direct checks. The double switch and stride guards selected this loop "
                    "for two rows. Ordinary disjoint outputs bypass it. The suite count remains zero.",
                )
    return proofs
