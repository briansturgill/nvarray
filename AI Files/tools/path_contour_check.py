"""Check actual branch directions, loop lengths and allocations for contour calls."""

from collections import defaultdict
from hashlib import sha256
from itertools import product
import json
from pathlib import Path

from path_build_routes import (
    ARITHMETIC,
    OPERATORS,
    PLATFORM,
    REDUCTIONS,
    SEARCH,
    reorder_disabled,
)
from path_probe_checks import ARRAY, YES, NO

CONVERSION = "nvarray/_conversion.pxi"
BINARY = "nvarray/_binary_math.pxi"
NONE = (0, 0)
# All source files, functional tests, benchmark fixtures and instrumentation.
SOURCE = "d9220928c7bdd3be7ac895bd30b95b229c61eaadfbb17b8e9359707e79f44df3"
# Directive choices are checked locally and differ by build.
MARKERS = "abb34c93f1fe2c46e6f4fb4ac982128e0bbdc8d50a86e5348c2d06a502f0083d"


def fingerprint(value):
    return sha256(json.dumps(value, sort_keys=True).encode()).hexdigest()


def require(condition, message):
    if not condition:
        raise ValueError(message)


class Trace:
    def __init__(self, points, host, mode):
        self.host, self.mode = host, mode
        self.windows = host in ("bill", "fred")
        self.traced = mode != "release"
        if not self.traced:
            return
        require(
            fingerprint(
                [{k: v for k, v in p.items() if k != "selected"} for p in points]
            )
            == MARKERS,
            "changed instrumentation or source positions",
        )
        self.neon = mode == "native" and host in ("fluffy", "theburrow")
        self.reorder = mode == "native" or host in ("fluffy", "george2")
        require(
            reorder_disabled(points) is (not self.reorder), "wrong reorder directives"
        )
        self.indices = defaultdict(list)
        self.limit = len(points)
        for i, point in enumerate(points):
            location = point["source"], point["line"], point.get("column", 0)
            if location == (PLATFORM, 6596, 0):
                require(point["selected"] is self.neon, "wrong NaN copy selection")
            self.indices[location].append(str(i))

    def begin(self, row):
        self.name = row.get("case", row.get("node"))
        self.markers = row["markers"]
        require(
            self.markers
            and all(
                k.isdecimal() and 0 <= int(k) < self.limit and type(v) is int and v > 0
                for k, v in self.markers.items()
            ),
            f"{self.name} invalid markers",
        )
        self.observed = row["work"]
        self.work = [0] * 34

    def check(self, source, counts):
        """A pair counts entries and rejections. Singletons count loop bodies."""
        for key, expected in counts.items():
            line, column = key if isinstance(key, tuple) else (key, 0)
            ids = self.indices[source, line, column]
            visits = tuple(self.markers.get(i, 0) for i in ids)
            if len(visits) == 2:
                visits = (visits[1], visits[0] - visits[1])
            require(
                visits == expected,
                f"{self.name} {source}:{line} {visits} expected {expected}",
            )

    def finish(self, allocations=0, size=0, sets=0):
        self.work[30:] = [allocations, size, 0, sets]
        require(
            self.observed == self.work,
            f"{self.name} work {self.observed} expected {self.work}",
        )

    def sparse(self, n, indices):
        count = len(indices)
        selected = n >= 128 and count <= n // 32
        scalar = 0 if selected else min(indices[-1] + 2, n)
        self.check(SEARCH, {559: YES, 362: YES if selected else NO, 369: (scalar,)})
        # Each nonempty block except the last runs to completion. The final
        # hit can end either the last block or the scalar remainder early.
        end = indices[-1] + 1
        tail = max(0, end - (n // 32) * 32)
        blocks = (end - tail + 31) // 32
        active = {i // 32 for i in indices if i < 32 * blocks}
        hits = sum(i < 32 * blocks for i in indices)
        lanes = 32 * len(active) - (0 if tail else 32 * blocks - end)
        early = int(tail == 0)
        counts = {
            273: (blocks, 1 - early),
            276: (blocks - len(active), len(active)),
            277: (lanes, len(active) - early),
            278: (hits, lanes - hits),
            280: (early, hits - early),
            284: (tail, 1 - early),
            285: (count - hits, tail - count + hits),
        }
        self.check(SEARCH, counts if selected else dict.fromkeys(counts, NONE))
        self.finish(1, count * 8)

    def truth(self, n, step, zero, temporary=False):
        fast = n >= 32 and abs(step) == 1
        reverse = fast and step == -1
        blocks = (n + 63) // 64 if reverse else 0
        found = int(reverse and zero)
        lanes = ((n - 1) % 64 + 1) * found
        self.check(
            REDUCTIONS,
            {
                674: YES,
                675: YES if fast else NO,
                677: (0 if fast else n,),
                2447: (int(fast and not reverse), int(reverse)),
                2452: (blocks, int(reverse) - found),
                2454: (found, blocks - found),
                2455: (lanes, 0),
                2456: (found, lanes - found),
            },
        )
        self.finish(int(temporary), n if temporary else 0)

    def extreme(self, size, payload):
        copied = size >= 4
        signal = int(copied and payload == "signal")
        nan = int(copied and payload != "normal")
        groups = size // 8 if self.neon and copied else 0
        self.check(
            BINARY,
            {
                1746: YES,
                1755: YES if copied else NO,
                1757: (signal, int(copied) - signal),
            },
        )
        self.check(
            PLATFORM,
            {
                6601: (groups, int(self.neon and copied)),
                6602: (4 * groups, groups),
                6613: (size - 8 * groups, 1) if copied else NONE,
                9513: (int(copied) - nan, nan),
                9514: (size * nan, nan - signal),
                9518: (signal, size * nan - signal),
            },
        )
        self.finish(1, size * 8)

    def repeated(self, rows, width, op, prepared=False):
        size = rows * width
        packed = self.reorder and size >= 16 and width <= 4 and op != "truediv"
        self.check(
            OPERATORS, {2216: NO if packed else YES, 2410: YES if packed else NONE}
        )
        self.check(
            ARITHMETIC,
            {
                194: (rows, 1) if packed else NONE,
                195: (size, rows) if packed else NONE,
                56: (size if packed and op == "add" else 0,),
                58: (size if packed and op == "mul" else 0,),
            },
        )
        if packed:
            self.work[5:7] = 1, size
        if op == "truediv":
            self.work[:5] = 1, width, rows, 0, size
        self.finish(1 if prepared else 2, 8 * (size + (0 if prepared else width)))

    def assign(self, rows, width, kind):
        rejected = kind == "reverse" or width > 4
        checks = 0 if rejected else width
        mixed = int(not rejected and kind == "mixed")
        special = int(not rejected and kind == "infinite")
        direct = not rejected and not mixed and not special
        self.check(
            ARRAY,
            {
                1342: YES if direct else NO,
                3185: YES if rejected else NO,
                3194: (checks,),
                3195: (mixed, checks - mixed),
                3198: (special, checks - mixed - special),
                **{
                    line: (rows if direct and width == w else 0,)
                    for w, line in enumerate((3205, 3208, 3211), 2)
                },
            },
        )
        self.finish(int(not direct), 0 if direct else width * 8, int(kind == "mixed"))

    def column(self, rows, name):
        update = name != "same column"
        writeback = name != "bound column add"
        n = rows // 2
        self.check(
            ARRAY,
            {
                1073: YES if writeback else NONE,
                3221: NO if writeback else NONE,
                3247: YES if writeback else NONE,
                3248: (n if writeback else 0,),
            },
        )
        self.check(
            OPERATORS,
            {
                30: YES if update else NONE,
                31: (n if update else 0,),
                36: NO if update else NONE,
                39: (n if update else 0,),
            },
        )
        self.finish()


def check_edges(data, binary, trace):
    script = Path(__file__).with_name("path_contour_edges.py")
    require(
        data["script"] == sha256(script.read_bytes()).hexdigest()
        and data["binary"] == binary,
        "stale edge script or binary",
    )
    require(
        data["common"] is (trace.mode == "common") and data["traced"] is trace.traced,
        "wrong edge build",
    )
    stream = iter(data["records"])

    def case(name):
        row = next(stream, {})
        require(row.get("case") == name, f"expected {name}")
        if trace.traced:
            trace.begin(row)
        else:
            require(
                "markers" not in row and "work" not in row,
                "release contains diagnostics",
            )
        return row

    for rank, readonly, copy in product(range(1, 5), (True, False), (False, None)):
        case(f"indirect-{rank}-{readonly}-{copy}")
        if trace.traced:
            trace.check(
                CONVERSION,
                {
                    167: YES if rank == 1 else NO,
                    168: YES if rank == 1 else NONE,
                    197: NONE if rank == 1 else YES,
                    (1214, 47): NO if readonly else YES,
                    1219: YES if copy is False else NO,
                    1222: NONE if copy is False else NO,
                },
            )
            trace.finish(*((0, 0, 0) if copy is False else (1, 48, 6)))
    for n, ix in (
        (127, [0, 1, 63]),
        (128, [0, 1, 63, 127]),
        (128, [0, 1, 63, 95, 127]),
        (129, [0, 1, 63, 128]),
        (159, [0, 1, 63, 158]),
        (160, [0, 1, 63, 95, 159]),
    ):
        case(f"sparse-{n}-{len(ix)}")
        if trace.traced:
            trace.sparse(n, ix)
    for n, step, zero in product((31, 32, 65, 129), (1, -1, 2), (True, False)):
        case(f"all-{n}-{step}-{zero}")
        if trace.traced:
            trace.truth(n, step, zero)
    for rows, width in ((7, 2), (8, 2), (5, 3), (6, 3), (3, 4), (4, 4), (4, 5)):
        for op in ("add", "mul", "truediv"):
            case(f"{op}-{rows}-{width}")
            if trace.traced:
                trace.repeated(rows, width, op)
        for kind in ("float", "mixed", "reverse", "infinite"):
            case(f"assign-{kind}-{rows}-{width}")
            if trace.traced:
                trace.assign(rows, width, kind)
    for size, payload, fn in product(
        (3, 4, 7, 8, 9, 17), ("normal", "quiet", "signal"), ("minimum", "maximum")
    ):
        row = case(f"{fn}-{size}-{payload}")
        expected = (16 if trace.windows else 1) if payload == "signal" else 0
        require(row["invalid"] == expected, f"wrong invalid flag {row['case']}")
        if trace.traced:
            trace.extreme(size, payload)
    require(next(stream, None) is None, "extra edge case")
    return len(data["records"])


def check_chart(records, trace):
    from benchmarks.bulk_paths import contour_cases

    by_node = {r["node"]: r for r in records}
    require(len(by_node) == len(records), "duplicate chart node")
    count = 0
    for item in contour_cases():
        op, n, width = item
        node = f"benchmarks.bulk_paths[{item.name}-{n}-{item.inputs}]"
        row = by_node[node]
        trace.begin(row)
        result = row["result"]
        if op == "flatnonzero sparse":
            indices = range(0, n, 499)
            require(
                result == dict(dtype="int64", shape=[len(indices)], strides=[8]), node
            )
            trace.sparse(n, indices)
        elif op == "isfinite all":
            require(result == "True", node)
            trace.truth(n, 1, False, temporary=True)
        else:
            shape, strides = [n, width], [8 * width, 8]
            if op == "bound column add":
                shape, strides = [n // 2], [16]
            elif op == "minimum identical":
                shape = [n // 2, 2]
            require(result == dict(dtype="float64", shape=shape, strides=strides), node)
            if op.startswith(("add ", "multiply ")):
                trace.repeated(
                    n, width, "mul" if op.startswith("multiply") else "add", "row" in op
                )
            elif op in ("assign row", "fill rows"):
                trace.assign(1 if op == "assign row" else n, width, "float")
            elif op == "minimum identical":
                trace.extreme(n, "normal")
            elif op in ("readonly_view", "read-only buffer"):
                direct = op == "readonly_view"
                trace.check(ARRAY, {1396: NO if direct else NONE})
                trace.check(
                    CONVERSION,
                    {196: (0 if direct else 2,), 197: NONE if direct else (0, 2)},
                )
                trace.finish()
            else:
                trace.column(n, op)
        count += 1
    for n in (3, 1024):
        node = f"tests/test_full_benchmark.py::test_full_operation_benchmark[method.readonly_view-{n}]"
        row = by_node[node]
        require(row["result"] == dict(dtype="float64", shape=[n], strides=[8]), node)
        trace.begin(row)
        trace.check(ARRAY, {1396: NO})
        trace.finish()
        count += 1
    require(count == 63, "incomplete contour chart")
    return count
