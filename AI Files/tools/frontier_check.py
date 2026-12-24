"""Check call results and derive dispatch counts from the public input fixtures."""

from collections import Counter
from hashlib import sha256
from pathlib import Path

import numpy as np

from frontier_calls import clips, clip_input, digest, divisions, masks, mask_input
from path_contour_check import BINARY, NONE, OPERATORS, PLATFORM, Trace, require

INDEX = "nvarray/_indexing_kernels.pxi"
DISPATCH = "nvarray/_binary_dispatch.pxi"


def branch(value, visits=1):
    return (visits, 0) if value else (0, visits)


def split(taken, visits):
    return (taken, visits - taken)


def prefix(mask):
    """Predict the first nonempty 64 or 16 byte block, then the short tail."""
    n = mask.size
    i = 0
    counts = dict.fromkeys((10964, 10970, 10972, 10974, 10976, 10977), NONE)
    for width, loop, test in (
        (64, 10964, 10970),
        (16, 10972, 10974),
        (1, 10976, 10977),
    ):
        available = (n - i) // width
        if available:
            hits = np.flatnonzero(mask[i : i + width * available])
            if hits.size:
                clean = int(hits[0]) // width
                counts[loop] = (clean + 1, 0)
                counts[test] = (1, clean)
                return i + clean * width if width > 1 else i, counts
        counts[loop] = (available, 1)
        counts[test] = (0, available)
        i += available * width
    return n, counts


class Review(Trace):
    def __init__(self, points, host, mode):
        super().__init__(points, host, mode)
        self.native = mode == "native"
        self.x86 = host in ("bill", "george2")
        self.issues = []
        self.subjects = []
        self.routes = Counter()

    def packed(self, mask, width, step, count):
        flat = mask.ndim == 1
        rows, columns = (1, mask.size) if flat else mask.shape
        groups = rows * ((columns + 15) // 16)
        heap = groups > 256
        off = 0
        if heap and flat:
            off, counts = prefix(mask)
            self.check(PLATFORM, counts)
        else:
            self.check(
                PLATFORM,
                dict.fromkeys((10964, 10970, 10972, 10974, 10976, 10977), NONE),
            )
        pack = off < mask.size
        copy = flat and count == mask.size
        self.check(
            INDEX,
            {
                776: branch(not flat),
                780: branch(heap),
                781: branch(flat, int(heap)),
                783: branch(not pack, int(heap and flat)),
                786: branch(False, int(heap and pack)),
                788: branch(bool(off), int(heap and pack)),
                796: branch(flat, int(pack)),
                799: branch(not count, int(pack)),
                803: branch(copy, int(count > 0)),
                804: branch(step == 1, int(copy)),
                808: branch(flat, int(count > 0 and not copy)),
                823: branch(heap, int(pack)),
            },
        )
        # Consecutive full-width rows share a single packing loop.
        by_row = not flat and columns % 16 != 0
        calls = rows if by_row else int(pack)
        n = columns if by_row else mask.size - off
        blocks, tail = divmod(n, 16)
        gather = int(count > 0 and not copy)
        self.check(
            PLATFORM,
            {
                10991: (blocks * calls, calls),
                10998: branch(tail > 0, calls),
                11000: (tail * calls, calls if tail else 0),
                11015: branch(not by_row, int(not flat)),
                11018: (rows, 1) if by_row else NONE,
                11030: (groups * gather, rows * gather),
                11033: (count * gather, groups * gather),
                11053: (rows, 1) if gather and not flat else NONE,
                11064: branch(width == 1, gather * int(flat)),
                11065: branch(step == 1, gather * int(flat and width == 1)),
                11068: branch(step == 1, gather * int(flat and width == 8)),
                11078: branch(width == 1, gather * int(not flat)),
            },
        )

    def mask(self, mask, step, itemsize):
        n = mask.size
        count = int(np.count_nonzero(mask))
        flat = mask.ndim == 1
        rows, cols = (1, n) if flat else mask.shape
        contiguous = step == 1
        narrow = itemsize == 1
        xgate = self.native and self.x86 and n >= 32
        packed = xgate and (flat or cols >= 16)
        arm = (
            self.native
            and not self.x86
            and ((contiguous and n >= 96) or (not flat and n >= 32))
        )
        short = (
            self.native
            and not packed
            and not arm
            and not flat
            and not narrow
            and 16 <= n <= 128
        )
        scalar = not (packed or arm or short)
        snapshot = arm and n > 4096
        self.check(
            INDEX,
            {
                902: branch(False),
                905: branch(False),
                907: branch(False),
                912: branch(xgate),
                915: branch(contiguous, int(xgate)),
                (916, 22): branch(step == -1, int(xgate and not contiguous)),
                918: branch(packed, int(xgate)),
                920: branch(True, int(packed)),
                922: branch(arm, int(not packed)),
                926: branch(short, int(not packed and not arm)),
                938: (n if scalar else 0,),
                941: branch(not count, int(scalar)),
                878: (rows if short else 0,),
                880: (n if short else 0,),
                881: split(count, n) if short else NONE,
                885: branch(bool(count), int(short)),
                735: branch(not snapshot, int(arm)),
                743: branch(bool(count), int(arm)),
                744: branch(contiguous, int(arm and count > 0)),
            },
        )
        if packed:
            self.routes["x64 packed"] += 1
            self.packed(mask, itemsize, step, count)
        else:
            self.check(INDEX, {776: NONE, 780: NONE, 796: NONE, 823: NONE})
            self.check(PLATFORM, {10964: NONE, 10991: NONE, 11018: NONE, 11030: NONE})
        if arm and count:
            blocks, tail = divmod(cols, 8)
            hits = int(np.count_nonzero(mask.reshape(rows, cols)[:, blocks * 8 :]))
            self.check(
                PLATFORM,
                {
                    11110: (rows, 1),
                    11114: (rows * blocks, rows),
                    11118: (count - hits, rows * blocks),
                    11130: (rows * tail, rows),
                    11131: split(hits, rows * tail),
                    11144: branch(narrow),
                },
            )
            self.routes["ARM gather"] += 1
        else:
            self.check(PLATFORM, {11110: NONE, 11114: NONE, 11118: NONE, 11130: NONE})
        if scalar and count:
            self.routes["scalar gather"] += 1
            self.check(
                INDEX,
                {
                    944: branch(not flat),
                    950: branch(narrow),
                    953 if narrow else 978: branch(not flat),
                },
            )
            if flat:
                line = 966 if narrow else 991
                self.check(
                    INDEX,
                    {
                        line: (n,),
                        line + 1: split(count, n),
                        line + 4: branch(contiguous, count),
                    },
                )
            else:
                line = 954 if narrow else 979
                self.check(
                    INDEX,
                    {
                        line: (rows,),
                        line + 1: (n,),
                        line + 2: split(count, n),
                        line + 7: (rows - 1, 1),
                    },
                )
        self.finish(1 + int(snapshot), max(1, count) * itemsize + int(snapshot) * n)

    def divide(self, n, kind, flush):
        array = kind in ("array", "first", "last")
        zero = kind not in ("scalar", "array")
        direct = array and self.native and not flush
        fallback = array and not direct
        visits = (1 if kind == "first" else n) if fallback else 0
        self.check(
            OPERATORS,
            {
                75: branch(not array),
                76: branch(zero, int(not array)),
                88: (n if kind == "scalar" else 0,),
                92: branch(True, int(array)),
                93: branch(direct, int(array)),
                95: branch(zero, int(direct)),
                99: (visits,),
                100: split(int(fallback and zero), visits),
                108: branch(False, int(fallback and not zero)),
                112: (n if fallback and not zero else 0,),
            },
        )
        alloc = 0
        if not zero and direct:
            self.routes["direct division"] += 1
            self.work[:5] = [1, n, 1, n // 8 * 8, n % 8]
        elif not zero and fallback:
            self.routes["scalar division"] += 1
        elif zero and not array:
            self.work[:2] = [1, 1]
            alloc = 1
        elif zero:
            deferred = direct and not self.x86 and n >= 32
            self.check(DISPATCH, {739: branch(deferred, int(n >= 32))})
            alloc = 1 if deferred else 2 if n == 1 else 3
            checks = 2 if deferred else (2 if n == 1 else 4) + int(direct)
            self.work[:2] = [checks, checks * n]
        self.finish(alloc, alloc * 8 * n)

    def clip(self, x, direction, flavor):
        n = x.size
        lower, upper = direction != "high", direction != "low"
        both = lower and upper
        nan = flavor == "nan-bound"
        both_finite = both and not nan
        single = not nan and not both
        self.check(
            BINARY,
            {
                6883: branch(True),
                7017: branch(False, int(not both_finite or flavor in ("quiet", "signaling"))),
                6891: branch(lower),
                6896: branch(upper),
                6901: branch(both_finite),
                6957: branch(single and lower, int(not both_finite)),
                6978: branch(single and upper, int(nan or (single and upper))),
                6965: (n if single and lower else 0,),
                6986: (n if single and upper else 0,),
            },
        )
        if nan:
            self.check(
                BINARY,
                {
                    6999: branch(False),
                    6614: branch(True),
                    6615: branch(lower),
                    6617: branch(True, int(not lower)),
                    6626: (0,),
                    6642: (n,),
                    6651: NONE,
                },
            )
        elif single:
            low = 0.0 if flavor == "tie" else -2.0
            high = -0.0 if flavor == "tie" else 2.0
            # A NaN lane is temporarily replaced with the bound.
            with np.errstate(invalid="ignore"):
                take = int(
                    np.count_nonzero((x <= low if lower else x >= high) | np.isnan(x))
                )
            self.check(
                BINARY, {(6974 if lower else 6995, 25 if lower else 26): split(take, n)}
            )
        else:
            has_nan = flavor in ("quiet", "signaling")
            fast = not self.native and n >= 16 and flavor == "finite"
            prefix = n // 8 * 8 if self.native else 0
            early = has_nan and prefix == n
            clipped = 0 if self.x86 and flavor == "tie" else prefix
            self.check(
                BINARY,
                {
                    6912: branch(fast),
                    6922: (n if fast else 0,),
                    6927: branch(not early, int(not fast)),
                    6928: (n - prefix if not fast and not early else 0,),
                    6936: branch(not has_nan, int(not fast and not early)),
                    6938: (n - clipped if not has_nan and not fast else 0,),
                    6943: (n if has_nan else 0,),
                },
            )
        self.finish(1, n * 8)

    def mixed(self, kind, lower):
        self.check(
            BINARY,
            {
                6883: branch(False),
                7146: branch(True),
                7238: (2,),
                7240: (12,),
                7243: branch(lower, 12),
                7251: branch(not lower, 12),
                (7244, 33): branch(kind is float, 12 if lower else 0),
                (7252, 34): branch(kind is float, 0 if lower else 12),
            },
        )
        self.finish(1, 96)

    def validate(self, data, expected_binary, mode):
        here = Path(__file__).parent
        require(
            data["mode"] == mode
            and data["binary"] == expected_binary
            and data["driver"] == digest(here / "frontier_calls.py")
            and data["control"] == digest(here / "frontier_control.c")
            and len(bytes.fromhex(data["helper"])) == 32,
            "wrong driver or build",
        )
        iterator = iter(data["records"])

        def case(
            name,
            expected,
            *,
            flush=False,
            warning=False,
            signaling=False,
            quiet_bound=False,
        ):
            row = next(iterator, None)
            require(
                row is not None and row["case"] == name and row["status"] == "passed",
                name + " missing",
            )
            require(
                row["shape"] == list(expected.shape)
                and row["dtype"] == expected.dtype.name
                and row["digest"] == sha256(expected.tobytes()).hexdigest(),
                name + " result",
            )
            alerts = (
                [["RuntimeWarning", "divide by zero encountered in divide"]]
                if warning
                else []
            )
            require(
                row["warnings"] == alerts and row["flush"] == int(flush),
                name + " control",
            )
            require(
                type(row["invalid"]) is int and row["invalid"] in (0, 1),
                name + " invalid reading",
            )
            if quiet_bound and row["invalid"]:
                self.issues.append(name)
            else:
                require(row["invalid"] == int(signaling), name + " invalid flag")
            if self.traced:
                self.begin(row)
                self.subjects.append(
                    dict(node="frontier/" + name, markers=self.markers, status="passed")
                )
            else:
                require(
                    "markers" not in row and "work" not in row, name + " traced release"
                )

        for rows, width, step, pattern in masks():
            mask = mask_input(rows, width, pattern)
            indices = np.flatnonzero(mask)
            first = np.arange(rows)[:, None] * abs(step) * width
            offsets = np.arange(width) * step + (
                abs(step) * width - 1 if step < 0 else 0
            )
            selected = (first + offsets).ravel()[indices]
            for dtype in (bool, int, float):
                expected = (
                    selected % 3 != 1 if dtype is bool else selected.astype(dtype)
                )
                case(f"mask-{rows}-{width}-{step}-{pattern}-{dtype.__name__}", expected)
                if self.traced:
                    self.mask(mask, step, expected.itemsize)
        for n, direction, flavor in clips():
            x, low, high = clip_input(n, direction, flavor)
            expected = x.copy()
            for i in range(n):
                if np.isnan(x[i]):
                    continue
                if low is not None and not expected[i] > low:
                    expected[i] = low
                if high is not None and not expected[i] < high:
                    expected[i] = high
            case(
                f"clip-{n}-{direction}-{flavor}",
                expected,
                signaling=flavor == "signaling",
                quiet_bound=flavor == "nan-bound",
            )
            if self.traced:
                self.clip(x, direction, flavor)
        for kind in (int, float):
            for lower in (True, False):
                x = np.arange(-6.0, 6.0).reshape(2, 6)[:, ::-1]
                bound = np.array([1, 2, 3, 2, 1, 4])
                lo, hi = (kind(-1), bound) if lower else (-bound, kind(1))
                case(
                    f"mixed-{kind.__name__}-{lower}", np.minimum(np.maximum(x, lo), hi)
                )
                if self.traced:
                    self.mixed(kind, lower)
        for n, kind, flush, error in divisions():
            expected = np.resize(np.array([-8.0, 4.0, -2.0, 1.0]), n)
            zero = kind not in ("array", "scalar")
            if not error:
                if kind == "array" or kind in ("first", "last"):
                    rhs = np.resize(np.array([-2.0, 4.0]), n)
                    if zero:
                        rhs[0 if kind == "first" else -1] = -0.0
                else:
                    rhs = {"scalar": 2.0, "positive-zero": 0.0, "negative-zero": -0.0}[
                        kind
                    ]
                with np.errstate(divide="ignore"):
                    expected /= rhs
            case(
                f"divide-{n}-{kind}-{flush}-{error}",
                expected,
                flush=flush,
                warning=zero and not error,
            )
            if self.traced:
                self.divide(n, kind, flush)
        require(
            next(iterator, None) is None and len(data["records"]) == 739,
            "wrong case set",
        )
        return self.subjects
