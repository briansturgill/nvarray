"""Expected outcomes and work for public edge cases and paired asinh."""

from path_build_routes import PLATFORM, SEARCH
from path_probe_checks import CREATION, YES, NO

SHAPE = "nvarray/_shape.pxi"

ASINH_SIZES = dict(
    short=15,
    small=16,
    large=17,
    mixed=23,
    zero=19,
    tiny=19,
    outside=19,
    late=129,
    disabled=19,
)
ASINH_CASES = {
    direction + "-" + pattern
    for direction in ("forward", "reverse")
    for pattern in ASINH_SIZES
}
ASINH_TARGETS = (183, 187, 210, 213, 215, 263, 269, 271, 273, 285, 290, 300, 311, 322)


def asinh_visits(case, selected):
    direction, pattern = case.split("-")
    size = ASINH_SIZES[pattern]
    # Counters are evaluations and entries, including terminating loop tests.
    visits = dict.fromkeys(ASINH_TARGETS, (0, 0))
    if not selected or pattern == "disabled":
        return visits
    if size < 16:
        if direction == "reverse":
            visits[311] = (1, 1)
        return visits
    visits[311] = (1, 0)
    visits[322] = (1, int(pattern in ("outside", "late")))
    blocks, tail = divmod(size, 4)
    early = int(pattern == "late")
    visits[210] = (blocks + 1 - early, blocks)
    visits[213] = (blocks, early)
    if early:
        return visits
    visits[215] = (tail + 1, tail)
    if pattern == "outside":
        return visits
    blocks, tail = divmod(size, 8)
    visits[285] = (blocks + 1, blocks)
    visits[300] = (tail + 1, tail)
    fallback = blocks if pattern in ("tiny", "zero") else 0
    visits[290] = (blocks, fallback)
    # An eight-element block holds four pairs. Track small, large and mixed
    # pairs separately from the scalar or all-zero pairs.
    small, large, mixed = {
        "small": (4, 0, 0),
        "large": (0, 4, 0),
        "mixed": (2, 1, 1),
        "zero": (1, 0, 1),
        "tiny": (1, 1, 1),
    }[pattern]
    vectors = blocks * (small + large + mixed)
    if fallback:
        visits[269] = (5 * blocks, 4 * blocks)
        visits[271] = (4 * blocks, vectors)
        visits[273] = (4 * blocks - vectors, blocks if pattern == "zero" else 0)
    visits[263] = (vectors, vectors)
    visits[183] = (vectors, blocks * small)
    visits[187] = (blocks * (large + mixed), blocks * large)
    return visits


def asinh_decisions(selected):
    """Convert evaluation and entry pairs into entries and rejections."""
    required, work = {}, {}
    for name in ASINH_CASES:
        visits = asinh_visits(name, selected)
        required[name] = {
            line: (entered, total - entered)
            for line, (total, entered) in visits.items()
        }
        work[name] = (1, 8 * ASINH_SIZES[name.split("-")[1]], 0, 0)
    return required, work


def public_decisions(common, reorder):
    """Count branch outcomes and allocations independently of the fixture generator."""
    required, work, columns = {}, {}, {}

    def add(name, checks, allocations=0, size=0, sets=0):
        assert name not in required
        required[name] = {(source, line): hits for line, hits in checks.items()}
        work[name] = (allocations, size, 0, sets)

    source = CREATION
    add("negative-length", {6: YES})
    add("index-length", {21: YES}, 1, 32)
    add("negative-full", {289: YES, 297: YES})
    add("boolean-fill", {289: YES}, 1, 6, 1)
    # The scalar conversion, explicit dtype, and shape override each have
    # separate decisions, including the condition in the return expression.
    for fn, scalar, converted, typed, override in (
        ("zeros_like", 183, 185, 187, 179),
        ("ones_like", 260, 262, 264, 256),
        ("empty_like", 234, 236, 238, 230),
        ("full_like", 341, 344, 346, 337),
    ):
        columns[source, scalar] = 22
        columns[source, typed] = columns[source, override] = 31
        add(fn + "-scalar", {scalar: YES, converted: YES, typed: NO})
        add(fn + "-typed", {scalar: YES, converted: YES, typed: YES})
        fill = int(fn != "empty_like")
        add(fn + "-override", {override: YES}, 1, 48, fill)
        add(fn + "-shaped", {override: NO} if fill else {225: YES}, 1, 6, fill)
        checks = {scalar: NO, converted: NO}
        if not fill:
            checks[242] = YES
        add(fn + "-list", checks, 2, 32, int(fn == "full_like"))
    columns[source, 242] = 38
    add("empty_like-preserve", {242: NO}, 2, 32)
    add("empty_like-string", {225: NO}, 1, 16)

    source = PLATFORM
    add("grid-empty", {13703: YES})
    source = SHAPE
    for line, column in ((89, 26), (278, 31), (512, 37), (640, 25), (1311, 32)):
        columns[source, line] = column
    add("broadcast-rank", {21: (5,), 27: YES})
    add("broadcast-empty", {65: YES})
    add("broadcast-contract", {65: NO, 67: YES})
    add("broadcast-single", {82: NO})
    add("broadcast-alias", {82: YES, 89: YES})
    add("grid-rank", {245: YES})
    add("grid-sparse", {247: NO, 278: YES}, 6, 64)
    add("grid-float", {247: YES, 253: (2,)}, 1, 32)
    add("transpose-one", {342: YES, 344: YES})
    add("transpose-two", {358: YES})
    add("transpose-invalid", {354: YES})
    add("expand-rank", {444: YES})
    add("squeeze-middle", {484: (3,), 485: (2, 1)})
    add("squeeze-none", {475: NO, 479: NO})
    add("flip-list", {512: NO}, 1, 32)
    add("flip-empty", {554: NO})
    add("roll-vector", {640: YES}, 1, 32)
    add("roll-multi", {682: YES, 698: (1, 1)}, 1, 96)
    add("roll-repeat", {684: YES, 698: (1, 1)}, 1, 96)
    add("roll-axis", {684: YES, 698: (0, 2)}, 1, 96)
    add("diff-scalar", {1242: YES}, 1, 8, 1)
    add("diff-empty", {1242: NO, 1290: (1,)}, 1, 8)
    add("diag-index", {1311: NO})
    add("diag-min", {1394: YES})
    add("diag-max", {1394: NO, 1396: YES})
    add("trace-nolines", {1486: YES}, 1, 8)
    add("trace-noitems", {1486: YES, 1353: YES}, 1, 24)
    add("tile-negative", {1624: NO, 1650: YES})
    add("tile-rank", {1652: YES})
    add("tile-limit", {1600: YES})

    # Invalid repeats must stop while validating the counts. A successful
    # repeat emits seven or four elements per row, with no Python indexing.
    add("repeat-vector-negative", {1929: (3,), 1931: (1, 2)})
    add("repeat-vector-overflow", {1929: (2,), 1933: (1, 1)})
    add("repeat-vector-large", {1929: (4,), 1942: NO, 1956: (3, 1)}, 1, 56)
    add("repeat-vector-sparse", {1929: (4,), 1942: YES, 1956: (1, 1)}, 1, 32)
    add("repeat-matrix-negative", {1855: (3,), 1857: (1, 2)})
    add("repeat-matrix-overflow", {1855: (2,), 1859: (1, 1)})
    add("repeat-matrix-large", {1806: (12,), 1855: (4,)}, 1, 168)
    add("repeat-matrix-sparse", {1806: (12,), 1855: (4,)}, 1, 96)
    add("repeat-length", {2083: YES})
    add("repeat-kind", {2075: YES})
    add("repeat-wide", {1855: (3,), 2111: YES})
    add("repeat-limit", {2031: YES})
    add("take-clip", {2258: YES, 2307: (3,), 2319: (3, 0)}, 1, 72)
    add("take-wrap", {2256: YES, 2307: (3,), 2317: (3, 0)}, 1, 72)
    add("take-invalid-mode", {2258: NO, 2640: YES})
    add("take-bool", {2293: YES, 2295: YES, 2297: NO}, 1, 9)
    add("take-bad-bool", {2293: YES, 2295: YES, 2297: YES}, 1, 24)
    add("take-big", {2315: YES}, 1, 8)
    add("take-index", {2312: YES, 2665: YES}, 1, 16, 2)
    add("take-empty", {2249: YES, 2670: YES}, 2, 16)
    add("take-rank", {2568: YES}, 1, 8)

    source = SEARCH
    # A bad second index permits only two visits. Test both fast singleton
    # layouts and both general directions.
    for name, loop, guard in (
        ("row-C", 917, 919),
        ("column-F", 924, 926),
        ("row-F", 946, 948),
        ("column-C", 931, 933),
    ):
        add("unravel-" + name, {loop: (4,), guard: (0, 4)}, 2, 64)
        add("unravel-bad-" + name, {loop: (2,), guard: (1, 1)}, 2, 32)
    for order in ("C", "F"):
        add("unravel-middle-" + order, {888: YES, 823: (4,)}, 3, 96)
    add("unravel-four-C", {936: (16,), 940: (8, 4)}, 4, 128)
    add("unravel-four-F", {951: (16,), 955: (4, 8)}, 4, 128)
    add("unravel-mask", {903: YES}, 3, 48)
    add("unravel-order", {883: YES})
    add("ravel-negative", {969: (1, 3), 1029: (4,)}, 3, 48)
    add("ravel-wide", {1165: (131,), 1167: (262,)}, 1, 1048)
    add("ravel-raise", {1165: (2,), 1167: (3,), 1172: (1, 2)}, 3, 48)
    add("sort-scalar", {2303: YES}, 1, 8, 1)
    add("nonzero-scalar", {498: YES})
    columns[source, 2679] = 44
    columns[source, 3160] = 27
    add(
        "unique-float-sorted",
        {2655: (5,), 2659: (1, 4), 2664: NO, 2676: (5,), 2678: (3, 2), 2679: (1, 2)},
        2,
        64,
    )
    add(
        "unique-float-unsorted",
        {2655: (5,), 2659: (1, 4), 2664: YES, 2667: YES, 2669: (2,), 2670: (1, 1)},
        2,
        72,
    )
    add("unique-float-nozero", {2655: (4,), 2664: YES, 2667: NO}, 2, 56)
    add("unique-int-sorted", {2683: (4,), 2687: NO, 2693: (5,), 2694: (3, 2)}, 2, 64)
    add("unique-int-unsorted", {2683: (1,), 2687: YES, 2693: (0,)}, 2, 72)
    add("unique-nan-only", {3064: (4,), 3075: NO}, 2, 40)
    # Native builds recognize the period of four. The common helper
    # returns zero and the full 320-element vector is sorted.
    length = 320 if common else 4
    for suffix, groups in (("", 3), ("-zero", 4)):
        add(
            "unique-period" + suffix,
            {
                3270: YES,
                3272: NO if common else YES,
                3273: (0 if common else 4,),
                2655: (length,),
            },
            2,
            8 * (length + groups),
        )
    add("unique-long", {3270: YES, 3272: NO, 2655: (263,)}, 2, 4208)
    add("unique-nan-row", {3156: YES}, 2, 56)
    add("unique-nan-index", {3160: YES}, 3, 80)
    add("unique-nan-count", {3064: (2,), 3075: NO}, 3, 32)
    add("interp-scalar", {2134: YES})
    add("interp-matrix", {2134: NO, 2138: YES})
    for name in ("nan", "inf"):
        checks = {
            1974: YES if reorder else NO,
            1919: (68 if reorder else 0,),
            1997: (0 if reorder else 68,),
        }
        if reorder:
            checks[1921] = (17, 51) if name == "nan" else (0, 68)
            if name == "inf":
                checks[1936] = checks[1938] = (17, 0)
        elif name == "nan":
            checks[2002] = (17, 51)
        else:
            checks[2103] = checks[2105] = (17, 0)
        add("interp-" + name, checks, 1, 544)
    return required, work, columns
