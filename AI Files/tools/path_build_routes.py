"""Local build selections and reviewed caller chains for the coverage ledger."""

from hashlib import sha256

PLATFORM = "nvarray/_platform.pxi"
LIBM = "nvarray/_arm64_libm.h"
TRIG = "nvarray/_windows_trig.h"
ARITHMETIC = "nvarray/_kernels/arithmetic.cpp"
DETERMINANT = "nvarray/_determinant.pxi"
REDUCTIONS = "nvarray/_reductions.pxi"
SEARCH = "nvarray/_search.pxi"
OPERATORS = "nvarray/_operator_kernels.pxi"
DIVMOD = "nvarray/_arithmetic_kernels.pxi"

# All 54 files in the reviewed source inventory, including the Cython entry
# points and native headers. A new caller anywhere invalidates the review.
REVIEW = "10117a013fd54ccdae68f0e4b97f94a8c8e7d1861e33316a9db882354da3910a"


def reviewed(root, sources):
    from path_inventory import sources as inventory

    if len(sources) != 54 or sources != {
        p.relative_to(root).as_posix() for p in inventory(root)
    }:
        return False
    digest = sha256()
    for name in sorted(sources):
        text = (root / name).read_text()
        digest.update(f"{name} {sha256(text.encode()).hexdigest()}\n".encode())
    return digest.hexdigest() == REVIEW


def selection(points, branches):
    """Require an unambiguous directive record with the expected extent per arm."""
    lines = {line for line, last, directive in branches}
    rows = [p for p in points if p["source"] == PLATFORM and p["line"] in lines]
    if [(p["line"], p.get("last"), p.get("directive")) for p in rows] != branches:
        return None
    if not all(type(p.get("selected")) is bool for p in rows):
        return None
    return tuple(p["selected"] for p in rows)


def math_routes(points):
    """Resolve header inclusion and both orientations of the paired unary call."""
    flags = selection(
        points,
        [
            (1605, 1608, "if"),
            (1609, 1611, "elif"),
            (1619, 1624, "if"),
            (1622, 1623, "if"),
            (1625, 1626, "else"),
            (1654, 1655, "if"),
            (3465, 3472, "if"),
            (3466, 3469, "if"),
            (3473, 3481, "elif"),
            (4805, 4812, "if"),
            (4806, 4809, "if"),
            (4813, 4821, "elif"),
        ],
    )
    if flags is None:
        return None
    arm, x64, kernels, darwin, stub, libmvec = flags[:6]
    if (
        arm
        and x64
        or kernels == stub
        or (arm or darwin)
        and not kernels
        or sum((arm, x64, darwin, libmvec)) > 1
    ):
        return None
    if not (flags[6:9] == flags[9:] == (darwin or libmvec, darwin, arm or x64)):
        return None
    trig = arm or x64 or darwin
    return (kernels or x64 or libmvec), trig, (flags[7] or flags[8])


def reorder_disabled(points):
    selected = selection(
        points,
        [
            (8945, 8946, "if"),
            (8947, 8948, "elif"),
            (8949, 8950, "elif"),
            (8951, 8952, "elif"),
            (8953, 8954, "else"),
        ],
    )
    if selected is None or sum(selected) != 1:
        return None
    return selected[-1]


def period_selected(points):
    rows = [p for p in points if p["source"] == SEARCH and p["line"] == 3217]
    if (
        len(rows) == 1
        and rows[0].get("directive") == "if"
        and rows[0].get("last") == 3220
    ):
        value = rows[0].get("selected")
        if type(value) is bool:
            return value


def build_routes(root, sources, points):
    """Return excluded regions and fixed guards, never synthetic hits."""
    excluded, fixed = {}, {}
    if not reviewed(root, sources):
        return excluded, fixed

    def region(source, first, last, reason):
        for line in range(first, last + 1):
            excluded[source, line] = reason, False

    def blocked(source, guard, first, last, reason):
        # The guard itself may have been evaluated and rejected.
        excluded[source, guard] = reason, True
        region(source, first, last, reason)

    modes = math_routes(points)
    if modes is not None:
        math, trig, unary = modes
        if not trig:
            region(
                TRIG,
                1,
                len((root / TRIG).read_text().splitlines()),
                "All _windows_trig.h includes in _platform.pxi:1605-1624 are inactive.",
            )
        if not math and not trig:
            region(
                LIBM,
                1,
                len((root / LIBM).read_text().splitlines()),
                "Neither _platform.pxi:1605-1624,1654-1655 nor _windows_trig.h includes this header here.",
            )
        elif not unary:
            reason = (
                "Neither direction calls the paired unary implementation at "
                "_platform.pxi:3468,3479,4808,4819. Power has its own dispatch."
            )
            # eligible_unary, outside_unary and exact_binary_powers also serve power.
            for first, last in ((156, 190), (220, 226), (235, 329)):
                region(LIBM, first, last, reason)

    columns = selection(
        points,
        [
            (8593, 8598, "if"),
            (8599, 8600, "else"),
            (9114, 9119, "if"),
            (9120, 9121, "else"),
        ],
    )
    if columns == (False, True, False, True):
        reason = (
            "The column check at _platform.pxi:9121 returns the zero "
            "from nvarray_can_defer_divide at 8600."
        )
        blocked(REDUCTIONS, 1465, 1474, 1484, reason)
        blocked(REDUCTIONS, 1504, 1509, 1516, reason)

    if period_selected(points) is False:
        blocked(
            SEARCH,
            3272,
            3273,
            3279,
            "Without the scan at _search.pxi:3217-3220 the period helper returns zero at 3222.",
        )

    if not reorder_disabled(points):
        return excluded, fixed

    prefix = "The local reorder check at _platform.pxi:8953-8954 returns false. "
    reason = prefix + "The in-place column path returns at _operator_kernels.pxi:162."
    fixed[OPERATORS, 155] = reason
    region(OPERATORS, 163, 180, reason)
    reason = (
        prefix
        + "Both bounded_mixed calls short-circuit on the flag set at _operator_kernels.pxi:2486-2502."
    )
    for line in (2504, 2573):
        blocked(OPERATORS, line, line + 1, line + 5, reason)
    region(DIVMOD, 1066, 1140, reason)
    region(
        DIVMOD,
        1002,
        1065,
        prefix + "The only caller returns at _arithmetic_kernels.pxi:1158.",
    )

    reason = prefix + "column_rows is false at _reductions.pxi:1606-1615."
    blocked(REDUCTIONS, 1689, 1690, 1724, reason)
    blocked(
        REDUCTIONS,
        1789,
        1790,
        1795,
        prefix + "The three-column variance shortcut requires reordering.",
    )

    # Follow every external entry into the arithmetic translation unit. The
    # repeated-row, column and broadcast implementations share static callees.
    # Clip (814-834) and matched pairs (1339-1377) have independent callers.
    reason = prefix + (
        "The repeated, column and broadcast entries return before the calls in "
        "_operator_kernels.pxi:179,2337-2415 and _binary_math.pxi:1264-1396."
    )
    for first, last in ((55, 813), (835, 1338), (1379, 1457)):
        region(ARITHMETIC, first, last, reason)
    region(
        ARITHMETIC,
        1458,
        1530,
        prefix
        + "Both short column callers require column_rows at _reductions.pxi:1689.",
    )
    region(
        ARITHMETIC,
        1531,
        1930,
        prefix
        + (
            "Both bounded divmod entries depend on _arithmetic_kernels.pxi:1157 "
            "or bounded_mixed at _operator_kernels.pxi:2501."
        ),
    )

    reason = (
        prefix
        + "The ordinary singular norm returns at _determinant.pxi:952 before all Gram and Jacobi calls."
    )
    fixed[DETERMINANT, 939] = reason
    region(DETERMINANT, 953, 1065, reason)
    region(DETERMINANT, 779, 915, reason)
    reason = (
        prefix + "The normalized workspace flag at _determinant.pxi:245-247 is false."
    )
    for guard, last in ((270, 273), (294, 313), (356, 357)):
        blocked(DETERMINANT, guard, guard + 1, last, reason)
    reason = (
        prefix
        + "The norm shortcuts at _determinant.pxi:1401,1435,1483,1576 require reordering."
    )
    for guard, first, last in (
        (1401, 1408, 1434),
        (1435, 1443, 1482),
        (1483, 1489, 1575),
        (1576, 1582, 1595),
    ):
        blocked(DETERMINANT, guard, first, last, reason)
    region(
        DETERMINANT,
        1069,
        1343,
        reason
        + " These blocks contain all callers of the short and integral norm helpers.",
    )

    reason = prefix + "The slope cache at _search.pxi:1969 stays disabled."
    blocked(SEARCH, 1974, 1982, 1985, reason)
    blocked(SEARCH, 1986, 1987, 1987, reason)
    blocked(SEARCH, 2095, 2096, 2099, reason)
    region(SEARCH, 1894, 1945, reason + " The only two-query call at 1982 is bypassed.")
    reason = (
        prefix
        + "The weighted period check at _search.pxi:1225 returns zero before the scan."
    )
    fixed[SEARCH, 1225] = reason
    region(
        SEARCH, 1226, 1267, reason + " The only period consumer at 1569 short-circuits."
    )
    reason = (
        prefix
        + "The small histogram helper at _search.pxi:1313-1315 returns false before the two loop calls."
    )
    fixed[SEARCH, 1313] = reason
    region(SEARCH, 1276, 1309, reason)
    region(SEARCH, 1316, 1328, reason)
    return excluded, fixed
