"""Independent marker and work expectations for allocation and histogram probes.

Pairs count entries and rejections in that order. Cython loops have only
an entry counter. A zero means that even evaluating the guard is unexpected.
"""

from itertools import product

ARRAY = "nvarray/_array.pxi"
CREATION = "nvarray/_creation.pxi"
PLATFORM = "nvarray/_platform.pxi"
SEARCH = "nvarray/_search.pxi"
YES, NO = (1, 0), (0, 1)


def allocation_decisions():
    """Bind overflow to the first failing stride or length multiplication."""
    shared = (3692, 3694, 3701, 3721)
    rank3 = (3726, 3729, 3732, 3736, 3739)
    rank4 = (3749, 3757, 3760, 3763, 3767, 3770, 3773)
    guards = (733, *shared, 3696, 3707, 3709, 3711, 3715, 3718, *rank3, 3743, *rank4)
    empty = dict.fromkeys(guards, (0, 0))
    empty[CREATION, 164] = (0, 0)
    empty[PLATFORM, 13695] = (0,)
    empty[PLATFORM, 13700] = empty[PLATFORM, 13703] = (0, 0)
    required = {}
    # The four original case IDs describe the same overflow shapes.
    for key, target in (("3655", rank3[-1]), ("3679", rank4[3]), ("3686", rank4[5]),
                        ("3689", rank4[6]), *((str(i), i) for i in range(0, -6, -1))):
        checks = required[key] = empty.copy()
        checks[CREATION, 164] = YES if target == 0 else NO
        if target == 0:
            continue
        ndim = -target if target < 0 else (3 if target == 3739 else 4)
        checks[PLATFORM, 13695] = (ndim,)
        if -4 <= target < 0:
            checks[PLATFORM, 13700] = (1, ndim - 1)
            continue
        checks[PLATFORM, 13700] = (0, ndim)
        checks[PLATFORM, 13703] = YES if ndim == 5 else NO
        if ndim == 5:
            continue
        checks.update(dict.fromkeys(shared, NO))
        if ndim == 3:
            checks[3721] = YES
            path = rank3
        else:
            checks[3743] = YES
            path = rank4
        checks.update(dict.fromkeys(path[: path.index(target)], NO))
        checks[target] = YES

    # Linspace adds one dimension to the broadcast shape. A four-dimensional
    # result also needs a rank-three step array. A fifth axis fails in _set_layout.
    four = required["rank-four"] = empty.copy()
    four.update(dict.fromkeys(shared, (0, 2)))
    four.update(dict.fromkeys(rank3 + rank4, NO))
    four[3721], four[3743] = (1, 1), YES
    five = required["rank-five"] = empty.copy()
    five.update(dict.fromkeys(shared + (3743,), NO))
    five[733] = YES
    work = dict.fromkeys(required, (0, 0, 0, 0))
    work["rank-four"] = (2, 24, 0, 0)
    return required, work


def bincount_decisions(common, vector):
    """Distinguish an early packed return, ARM scan and ordered scalar validation."""
    names = ["minimum", "negative-minimum", "scalar", "matrix"]
    names += [
        f"{route}-{case}"
        for route, case in product(
            ("tiny", "general", "strided"), ("valid", "negative", "overflow")
        )
    ]
    names += [
        f"packed-{n}-{case}"
        for n, case in product(
            (31, 32, 33, 63, 64, 65), ("valid", "padded", "negative", "overflow")
        )
    ]
    empty = dict.fromkeys(
        (
            1333,
            1355,
            1366,
            1371,
            1437,
            1442,
            1454,
            1455,
            1459,
            1507,
            1534,
            1544,
            1547,
            1551,
            1553,
            1558,
            1560,
            1588,
            1590,
        ),
        (0, 0),
    )
    empty.update(dict.fromkeys((1440, 1545, 1556, 1586), (0,)))
    empty.update(
        dict.fromkeys(((PLATFORM, n) for n in (252, 253, 254, 261, 265, 270)), (0, 0))
    )
    required = {}
    work = dict.fromkeys(names, (0, 0, 0, 0))
    for name in names:
        checks = required[name] = empty.copy()
        parts = name.split("-")
        route, case = parts[0], parts[-1]
        size = int(parts[1]) if route == "packed" else 3
        negative, overflow = case == "negative", case == "overflow"
        bad = negative or overflow
        # Both extremes are present in the final pair. The first determines
        # which exception is required, regardless of the scan direction.
        count = size - int(bad)
        if route == "tiny":
            checks[1437] = YES
            checks[1440] = (count,)
            checks[1442] = (int(bad), count - int(bad))
            if not bad:
                work[name] = (1, 65 * 8, 0, 0)
                continue
        checks[1454] = NO if name == "minimum" else YES
        checks[1455] = YES if route in ("scalar", "matrix") else NO
        if route == "scalar":
            work[name] = (1, 8, 0, 1)
            continue
        if route == "matrix":
            continue
        checks[1459] = NO
        if name == "negative-minimum":
            checks[1437], checks[1459] = NO, YES
            continue
        if not bad:
            bins = 7 if name == "minimum" else 65 if case == "padded" else min(5, size)
            work[name] = (2, 48, 0, 0) if route == "general" else (1, bins * 8, 0, 0)

        if route == "general":
            loop, lower, upper = 1586, 1588, 1590
        else:
            checks[1507] = NO
            if not common and size >= 64:
                checks[1333] = YES if bad else NO
                if not bad:
                    checks[1507] = YES
                    checks[1355], checks[1366], checks[1371] = (
                        (size // 4, 1),
                        (size % 4, 1),
                        (64, 1),
                    )
                    continue
            checks[1534] = NO
            if vector and size >= 32:
                blocks, tail = divmod(size, 8)
                checks[1534] = YES
                checks[PLATFORM, 252] = checks[PLATFORM, 261] = (4, 1)
                checks[PLATFORM, 253] = (blocks, 1)
                checks[PLATFORM, 254] = (4 * blocks, blocks)
                checks[PLATFORM, 265] = (8, 4)
                checks[PLATFORM, 270] = (tail, 1)
                checks[1544] = YES if bad else NO
                if not bad:
                    checks[1553] = NO if case == "padded" else YES
                    continue
                loop, lower, upper = 1545, 1547, 1551
            else:
                loop, lower, upper = 1556, 1558, 1560
        checks[loop] = (count,)
        checks[lower] = (int(negative), count - int(negative))
        checks[upper] = (int(overflow), count - int(bad))
    return required, work


def indexing_decisions():
    """Check mixed index shapes, whole-pair validation and all scatter writes."""
    guards = (
        92,
        122,
        125,
        156,
        159,
        161,
        173,
        174,
        176,
        1194,
        1202,
        1216,
        1226,
        1230,
        1250,
        1252,
        1254,
        1261,
        1263,
        1268,
        1269,
        1533,
        1546,
        1549,
        1550,
        1556,
        1581,
    )
    empty = dict.fromkeys(guards, (0, 0))
    empty.update(dict.fromkeys((1203, 1206, 1245, 1256, 1557, 1569, 1584), (0,)))
    required, work = {}, {}
    # Expanded components, inserted axes, basic dimensions, output elements.
    mixed = {
        "ellipsis": (3, 0, 1, 8),
        "multiple": (0, 0, 0, 0),
        "axis": (4, 1, 3, 40),
        "excess": (6, 3, 5, 0),
        "boolean": (2, 0, 0, 0),
        "negative": (3, 0, 1, 10),
        "low": (2, 0, 0, 0),
        "high": (2, 0, 0, 0),
        "separated": (4, 1, 2, 10),
        "mixed": (3, 0, 1, 6),
    }
    for name, (parts, axes, basic, size) in mixed.items():
        checks = required[name] = empty.copy()
        # Each index list occupies 16 bytes. The ellipsis and separated
        # routes allocate one extra two-index buffer. Each result needs
        # eight bytes per offset and eight bytes per output element.
        lists = 2 if name == "separated" else 1
        copies = lists + int(name in ("ellipsis", "separated"))
        work[name] = (copies + 2 * bool(size), 16 * (copies + size), 0, 0)
        checks[1194] = NO
        if name == "multiple":
            checks[92] = (1, 1)
            continue
        if name == "ellipsis":
            checks[92] = NO
        checks[122], checks[125] = (axes, parts - axes), (0, parts - axes)
        if name in ("boolean", "ellipsis", "negative", "low", "high", "mixed"):
            checks[156] = YES if name == "boolean" else NO
            if name == "boolean":
                continue
            checks[159] = YES if name in ("ellipsis", "negative", "low") else NO
            checks[161] = YES if name in ("low", "high") else NO
            if name in ("low", "high"):
                continue
        saved = min(4, basic)
        checks[173] = (saved, basic - saved)
        checks[174] = (axes, saved - axes)
        checks[176] = YES if name == "excess" else NO
        if size:
            checks[1202], checks[1206] = NO, (size,)

    # Both keys initially consume three axes. Only the callback can
    # reduce the rank before the next component is processed.
    for changed in (False, True):
        name = "slice-reinit" if changed else "slice-stop"
        checks = required[name] = empty.copy()
        checks[1194] = checks[105] = NO
        checks[122] = (0, 2 if changed else 3)
        checks[125] = (1, 1) if changed else (0, 3)
        checks[151] = YES if changed else (2, 0)
        if not changed:
            checks[173], checks[174] = (2, 0), (0, 2)
            checks[176] = checks[1202] = NO
            checks[1206] = (3,)
        work[name] = (2 if changed else 3, 56, 0, 0)

    for case in (
        "int",
        "float",
        "bool",
        "broadcast",
        "empty",
        "row-low",
        "row-high",
        "col-low",
        "col-high",
        "rank",
        "alias",
        "cast",
    ):
        name = "scatter-" + case
        checks = required[name] = empty.copy()
        work[name] = (0, 0, 0, 0)
        checks[1216] = NO
        checks[1226] = YES if case == "rank" else NO
        if case != "rank":
            checks[1230] = YES if case in ("alias", "cast") else NO
        if case in ("rank", "alias", "cast"):
            checks[1533] = checks[176] = checks[1546] = NO
            checks[122] = checks[125] = (0, 2)
            # The rank-two row index broadcasts to 4x4. Aliasing requires
            # one four-element snapshot in addition to the offsets.
            n = 16 if case == "rank" else 4
            alias = int(case == "alias")
            work[name] = (1 + alias, 8 * (n + alias * 4), 0, 0)
            if case == "cast":
                checks[1549] = checks[1581] = NO
                checks[1584] = (n,)
            else:
                checks[1549] = YES
                checks[1550] = YES if alias else NO
                checks[1556], checks[1569] = NO, (n,)
            continue
        checks[1533] = YES
        if case == "empty":
            continue
        rows, cols = 2 - int(case == "row-high"), 2 + int(case == "col-low")
        checks[1245] = (4,)
        checks[1250], checks[1252] = (rows, 4 - rows), (cols, 4 - cols)
        if case.startswith(("row-", "col-")):
            checks[1254], checks[1533] = (1, 3), NO
            continue
        checks[1254], checks[1256] = (0, 4), (4,)
        checks[1261], checks[1263] = checks[1250], checks[1252]
        checks[1268] = (4, 0) if case == "broadcast" else (0, 4)
        checks[1269] = (4, 0) if case == "bool" else (0, 4)
    return required, work


def conversion_decisions():
    """Check sharing, indexed dtype inference, validation order and copy work."""
    required, work = {}, {}

    def add(case, checks, size=0, sets=0):
        required[case] = checks
        work[case] = (int(bool(size)), size, 0, sets)

    for case in ("typed-int", "typed-bool", "wrong-int", "wrong-bool"):
        valid = case.startswith("typed")
        integer = case in ("typed-int", "wrong-bool")
        add(case, {
            113: YES, 125: NO, 131: YES if integer else NO,
            132 if integer else 148: NO if valid else YES,
            167: YES if valid else (0, 0),
        })
    for kind, size in (("int", 8), ("bool", 1), ("other", 8)):
        add("empty-" + kind, {953: YES, 956: NO if kind == "other" else YES,
                              967: (0,), 983: (0,)}, size)
    for kind in ("bool", "int", "float"):
        # A float terminates inference on the first value. The subsequent
        # copy must still visit both elements.
        count = 1 if kind == "float" else 2
        change = int(kind != "bool")
        add("infer-" + kind, {
            953: NO, 967: (count,), 969: (change, count - change),
            971: YES if kind == "float" else (0, 2), 983: (2,),
        }, 2 if kind == "bool" else 16, 2)
    add("complex", {951: YES, 973: YES, 983: (0,)})
    add("rank-five", {871: (5,), 872: (1, 4)})
    add("nested-leaf", {890: (2,), 891: (1, 1)})
    add("subclass", {1138: NO, 1147: YES, 1149: YES})
    add("indexed-no-copy", {1196: YES, 983: (0,)})
    add("indexed-copy", {1196: NO, 961: YES, 967: (0,), 983: (2,)}, 16, 2)
    for case in ("empty-integer", "small-integer", "float-buffer"):
        empty = case == "empty-integer"
        add(case, {
            1201: YES, 1205: YES, 566: NO if empty else YES,
            333: (0, 0) if empty else (3, 1), 983: (0,),
            521: YES if case == "float-buffer" else NO,
        }, 8 if empty else 24)
    add("rank-five-buffer", {1210: YES, 684: YES, 1222: NO})
    # This is measured per-element Python work, not an optimization target.
    add("named-cast", {693: (2, 0), 1205: NO, 333: (0, 0), 983: (3,)}, 24, 3)
    add("contiguous-scalar", {1249: YES}, 8)
    add("contiguous-strided", {1249: NO, 1252: NO}, 48)
    add("copy-scalar", {1260: NO, 1263: NO})
    return required, work
