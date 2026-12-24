"""Verify output reuse, packed work, scalar tails and matrix fallback decisions."""

from path_build_routes import ARITHMETIC, DETERMINANT, OPERATORS, PLATFORM, REDUCTIONS, SEARCH
from path_build_routes import reorder_disabled
from path_probe_checks import NO, YES

ARRAY = "nvarray/_array.pxi"
PREDICATES = "nvarray/_predicates.pxi"
CONVERSION = "nvarray/_conversion.pxi"
SHAPE = "nvarray/_shape.pxi"
SOURCES = {
    "nvarray/_array.pxi": "be2167d1f3b9b9e7450d6a0499a7e0d0d8698ae29fe0e6a4f0c773d9eb3c8d32",
    "nvarray/_shape.pxi": "5f44fb32ea20ae469adcbb2f210f3a1d043671dade388ba080b0465da20c93a7",
    "nvarray/_conversion.pxi": "4db9bb86ce22de44ea0c575798a8888feb276aabdb90d87d358d78d51f0f618a",
    "nvarray/_operator_kernels.pxi": "e1917cee01872fed90a1c7c7cdcee0bc253d7ee1b7121588d437c3cee0418ab5",
    "nvarray/_search.pxi": "cb8fff6298e9ee596855f5511eb17f305dab930ab8e92ef8a32eef9d88d82890",
    "nvarray/_reductions.pxi": "8b00a50a97a4f958a889704231a694e0467ab23d81749beff05e69a5e0d9517c",
    "nvarray/_kernels/arithmetic.cpp": "99aa82c4ef31774efd4ea47a25c6c312e9c7afb8c4b078cbeefa4683344beee1",
    "nvarray/_platform.pxi": "f45beccb13b05e456f1c130165f4c85b5f6ff86231edfde8e81cbd031e13f5c3",
    "nvarray/_predicates.pxi": "152438c12fe3336166cccd4d1fdd00269f6d67e5556555ee7402b221a6a02bcb",
    "nvarray/_determinant.pxi": "7b8f732907a225176b3bb04d47e3bf0583d5a49941a54ba09c31a5032aea2e61",
    "nvarray/_binary_math.pxi": "aed132c0761122c28e5e9ba4a50b7ba0ce1e939038fc62ce787fde0c6637873d",
}


def workload_decisions(common, x64, reorder, neon):
    required, work = {}, {}

    def add(name, src, decisions, count=0, size=0):
        required[name] = {
            ((src, k) if isinstance(k, int) else k): v for k, v in decisions.items()
        }
        counters = work[name] = [0] * 34
        counters[30:32] = count, size
        return counters

    for n, width in ((40, 2), (47, 2), (48, 2), (31, 3), (32, 3)):
        size = n * width
        packed = reorder
        for kind in ("prepared", "tuple"):
            extra = int(kind == "tuple")
            counters = add(f"{kind}-{n}-{width}", OPERATORS, {
                2216: NO if packed else YES, 2410: YES if packed else (0, 0),
                (ARITHMETIC, 194): (n, 1) if packed else (0, 0),
                (ARITHMETIC, 195): (size, n) if packed else (0, 0),
                (ARITHMETIC, 56): (size if packed else 0,),
            }, 1 + extra, 8 * (size + extra * width))
            if packed:
                counters[5:7] = 1, size

    for n in (40, 1000, 10000):
        for op in ("same", "slice", "bound"):
            writeback = op != "bound"
            update = op != "same"
            add(f"{op}-{n}-2", ARRAY, {
                1073: YES if writeback else (0, 0), 3067: (0, 0),
                3221: NO if writeback else (0, 0), 3248: (n // 2 if writeback else 0,),
                (OPERATORS, 31): (n // 2 if update else 0,),
                (OPERATORS, 39): (n // 2 if update else 0,),
            })
        for op in ("shift", "reverse"):
            add(f"{op}-{n}-2", ARRAY, {
                1073: NO, 3221: YES, 3067: YES, 1205: NO, 1273: YES, 3080: (0, 0),
            }, 1, 8 * (n // 2))
        add(f"matrix-{n}-2", ARRAY, {3067: NO, 3080: YES, 1205: YES, 1273: (0, 0)})
        add(f"readonly-{n}-2", ARRAY, {1028: YES, 1170: YES, 1273: (0, 0)})
    add("assign-40-2", ARRAY, {1062: YES, 1342: YES, 3194: (2,), 3205: (1,)})
    add("fill-40-2", ARRAY, {1062: NO, 1342: YES, 3194: (2,), 3205: (40,)})
    add("view-40-2", CONVERSION, {196: (2,), 1146: YES})
    add("broadcast-40-2", SHAPE, {48: (2,), 52: (2, 0)})

    for n in (2048, 4096, 10000, 16384):
        # Each hit is in a separate block. The last hit ends the scan immediately.
        hits = 1 + (n - 1) // 499
        last = 499 * (hits - 1)
        block = 256 if common else 1024
        groups, tail = divmod(n, block)
        start = 165 if common else 147 if x64 else 131
        blocks = last // 32 + 1
        lanes = 32 * (hits - 1) + last % 32 + 1
        checks = {
            78: YES, start: (groups, 1), 362: YES, 273: (blocks, 0),
            276: (blocks - hits, hits), 277: (lanes, hits - 1), 278: (hits, lanes - hits),
            280: (1, hits - 1), 284: (0, 0), 369: (0,),
        }
        if common:
            checks[174] = (tail, 1)
            checks[168] = (groups * 256, groups * 16)
        else:
            checks[start + 3] = (groups * 64, groups * 16)
            checks[start + (10 if x64 else 9)] = (tail // 16, 1)
            checks[174] = (tail % 16, 1)
        add(f"sparse-{n}-2", SEARCH, checks, 1, hits * 8)

        checks = {674: YES, 675: YES, 677: (0,), 2447: YES}
        if common:
            checks[PREDICATES, 51] = (n, 1)
        elif x64:
            checks[PLATFORM, 935] = (n // 8, 1)
            checks[PLATFORM, 937] = (n // 2, n // 8)
        else:
            pairs = n // 16 * 8 if n < 8192 else n // 256 * 128
            checks[PLATFORM, 646] = (pairs, pairs // 4)
        add(f"finite-{n}-2", REDUCTIONS, checks, 1, n)
        add(f"minimum-{n}-2", PLATFORM, {
            9513: YES, 9514: (0, 0),
            6601: (n // 8, 1) if neon else (0, 0),
            6602: (n // 2, n // 8) if neon else (0, 0),
            6613: (0 if neon else n, 1),
        }, 1, 8 * n)

    for case in ("triangular", "pivot", "infinite", "invalid", "underflow"):
        triangular = case in ("triangular", "underflow")
        invalid = case == "invalid"
        infinite = int(case == "infinite")
        pivots = 1 if invalid else 16
        # The first off-diagonal infinity produces 0 * infinity in the
        # first elimination. A finite non-triangular matrix completes sum(i²).
        updates = 0 if triangular else 1 if invalid else sum(i*i for i in range(16))
        inspected = 2 if invalid else 1 if case == "pivot" else 256
        reject = int(not triangular)
        add(f"det-{case}", SEARCH, {
            3339: YES, 3342: (inspected,), 3345: (reject, inspected - reject),
            3353: (reject, (16 if inspected == 256 else 1) - reject),
            3355: (reject, 1 - reject), 3360: (pivots,),
            3383: (infinite, pivots - infinite), 3394: (updates,),
            3396: (int(invalid), updates - int(invalid)),
            3399: (infinite, int(not invalid) - infinite),
            3404: (0, 0) if invalid or infinite else YES if case == "underflow" else NO,
        })
    add("norm-rank", DETERMINANT, {1359: NO, 1361: NO, 1367: (0, 0)})
    add("norm-axes", DETERMINANT, {1359: (0, 0), 1367: YES})
    add("norm-empty", DETERMINANT, {1359: NO, 1361: YES, 1367: NO, 1371: YES})

    for case, queries in (("sorted", 63), ("unordered", 31), ("initial", 1), ("source", 0)):
        ordered = case == "sorted"
        source_bad = int(not queries)
        query_bad = int(not ordered and queries != 0)
        add(f"search-{case}", SEARCH, {
            1677: NO, 1703: (source_bad, 30 if source_bad else 63),
            1713: (1 - source_bad, source_bad), 1715: (queries,),
            1717: (query_bad, queries - query_bad), 1727: YES if ordered else NO,
            1729: (64 if ordered else 0,), 1740: (0 if ordered else 64,),
        }, 1, 512)

    for case in ("empty", "row", "end", "middle"):
        empty = case == "empty"
        end = case == "end"
        checks = {3422: (0, 0), 3424: (0, 0)}
        if not common:
            checks = {
                3422: NO if empty else YES, 3424: NO if empty else YES,
                3431: (1, 15) if end else (0, 16) if case == "middle" else (0, 0),
                3439: (0, 0) if end else YES if x64 and not empty else NO,
                3446: (0, 0) if empty or end or x64 else (1, 65),
            }
        if empty and not common:
            add("variance-empty", REDUCTIONS, checks, 1, 8)
        else:
            size = 56 if empty else 6400 if case == "row" else 7168
            counters = add(f"variance-{case}", REDUCTIONS, checks, 7, size)
            counters[:2] = 2, 2
            if not empty and reorder:
                counters[16:18] = 1, 256
    return required, work


def workload_issues(data, binary, points, profile):
    from path_coverage import isolated_issues
    from path_workload_edges import cases

    disabled = reorder_disabled(points)
    if disabled is None:
        return ["missing workload reorder selection"], []
    decisions, counts = workload_decisions(
        profile.endswith("-common"), profile.startswith(("bill-", "george2-")), not disabled,
        profile in ("fluffy-native", "theburrow-native"),
    )
    errors, subjects = isolated_issues(
        data, binary, points, "workload_edges", cases(), decisions, None, SOURCES,
        {(REDUCTIONS, 3422): 44, (CONVERSION, 1146): 25}, {}, {k: tuple(v[30:]) for k, v in counts.items()},
    )
    if errors:
        return errors, []
    for row in data["records"]:
        if row["work"] != counts[row["case"]]:
            return [f"unexpected work for {row['case']}"], []
    return [], subjects
