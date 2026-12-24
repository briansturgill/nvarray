"""Check the remaining worker templates, dispatch bounds and portable entry points."""

import argparse
import re

from path_build_routes import selection
from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory
from quotient_review import BASE as DIVISION, X64
from team_counts import kernel_id
from wake_review import BASE as PRIOR
from wake_counts import BASE as COUNTERS

BASE = PRIOR.parent / "workers-1224"
PINS = {
    "contour": (
        "5fcd20506e8867f97051ee4965a5f0012768a6a64bd8dc2df25864c97e0ff81a",
        "7877a0a363e3cdb27b5f368e402fb549929b9fee6ddd0130cf3d8a828e8a8ae6",
        "81b33a64db4c90c554965375b2617c4f90d755cdd6aa7de72c483dba0556400c",
    ),
    "combined": (
        "7bc27104a7636a5140f60302fc34f45e44a0febffaee011b558ee490e0e25156",
        "2e43288a3293cbc0543007ab12aa260208888d36fa8ce0ee17946939daf524b0",
        "f90543483a6722c6191f5b6058454bb0bcece061495750874500f10049cd228c",
    ),
}
SOURCE = "nvarray/_parallel_elementwise.pxi"
DISABLED = "The portable flag at _parallel_elementwise.pxi:26 disables all worker calls. Both power norm callers also require a native build or enabled workers at _determinant.pxi:666,1630."
SERIAL = "The only caller at _binary_math.pxi:4237-4246 requires size >= 128 and not ordered. The assignment at 4210 is true at that size on this NEON build."
POWER = "Job.scalar_power defaults to false at _parallel_elementwise.pxi:472. The only assignment of true is guarded by !NVARRAY_X64_SSE2 at 860. The selected fallback at 871 returns without dispatch."
AVX = "On this AVX2 host a reversed isnan or isfinite span eligible for parallel dispatch has length >= 32768. At _predicates.pxi:218-224 the AVX2 prefix takes every full group of 16, handles the tail locally and returns before 228. The selected function at _platform.pxi:5421-5426 returns a positive prefix. The CPU feature result is cached and confirmed by 48 fused blocks and positive AVX2 calls."
LAMBDA = "The only invocations of the local process lambda at _parallel_elementwise.pxi:266,269 are inside the floor and sqrt arm for operations 19 and 18. This is a separate counter from the enclosing kernel."
WRAPPER = re.compile(
    r"^(?:bool )?(?:__cdecl )?nvarray_(serial_packed_commutative|parallel_(?:elementwise|predicate|scatter_cast|sqrt_step_two|power_norm))\("
)
LOCAL = re.compile(
    r"^nvarray_parallel::kernel<(\d+)>\(char const\*, char const\*, char\*, long\)::\{lambda\(double const\*, double\*, long\)#1\}::operator\(\)\(double const\*, double\*, long\) const$"
)


def validate(points, common, host):
    active = not common
    x64 = active and host in X64
    arm = active and not x64
    blocks = [
        (3, 24, "if", active),
        (25, 26, "else", common),
        (55, 744, "if", active),
        (81, 211, "if", arm),
        (212, 277, "elif", x64),
        (484, 485, "if", active and host == "fred"),
        (486, 487, "else", active and host != "fred"),
        (751, 757, "if", active),
        (765, 790, "if", active),
        (797, 815, "if", active),
        (823, 835, "if", active),
        (844, 851, "if", active),
        (860, 870, "if", arm),
        (871, 872, "else", not arm),
    ]
    numbers = {i for i, *_ in blocks}
    actual = [
        (p["line"], p.get("last"), p.get("directive"), p.get("selected"))
        for p in points
        if p["source"] == SOURCE and p["line"] in numbers
    ]
    require(
        actual == blocks and all(type(x[3]) is bool for x in actual),
        "worker build arms",
    )
    if x64:
        require(
            selection(
                points, [(5366, 5408, "if"), (5411, 5429, "if"), (5421, 5426, "if")]
            )
            == (True, True, True),
            "missing AVX2 predicate",
        )
    if host in ("fluffy", "theburrow") and active:
        neon = [
            p
            for p in points
            if p["source"] == "nvarray/_kernels/platform.h" and p["line"] == 7
        ]
        require(len(neon) == 1 and neon[0]["selected"] is True, "wrong NEON build")


def rules(points, current, common, host):
    validate(points, common, host)
    if common:
        return {}
    fixed = {}

    def add(lines, truth, reason):
        for n in lines:
            fixed[SOURCE, n, 0] = truth, reason

    add(
        [766],
        False,
        "Every caller requires size >= 32768. See _binary_dispatch.pxi:919-921, _binary_math.pxi:4217-4224,4359-4364,4660-4665 and _predicates.pxi:554-568,712-728.",
    )
    add(
        [824],
        False,
        "The sole caller at _indexing_kernels.pxi:1501-1505 requires n >= 8 and n * width >= 16384 and passes n as rows.",
    )
    if host in ("fluffy", "theburrow"):
        add([755], None, SERIAL)
    if host in X64:
        add(
            [222],
            False,
            "The serial wrapper requires at least 128 elements at _binary_math.pxi:4241. The other entries require at least 32768 elements split five ways with a chunk size rounded down to a multiple of 64 at _parallel_elementwise.pxi:638-639. The last part takes the remaining elements. Both exceed eight after rounding down to four.",
        )
        add(
            [273],
            True,
            "In the x86-64 kernel, operations 0-3 and 17 exit at 219-232, 4-7 and 16 use 233-244, 8-13 use 245-255 and 18-19 use 256-269. Only 14 and 15 reach 272 and 14 selects the preceding arm.",
        )
        add([512], False, POWER)
        add([436, 440, 448, 451, 453, 454, 515], None, POWER)
    return fixed


def reason(symbol, host, common):
    wrapper = WRAPPER.match(symbol)
    if wrapper and common:
        return DISABLED
    if common:
        return ""
    if (
        host in ("fluffy", "theburrow")
        and wrapper
        and wrapper[1] == "serial_packed_commutative"
    ):
        return SERIAL
    if host in X64:
        if kernel_id(symbol) in (21, 25):
            return AVX
        match = LOCAL.fullmatch(symbol)
        if match and int(match[1]) in range(18):
            return LAMBDA
        if re.match(
            r"^(?:void )?(?:__cdecl )?nvarray_parallel::scalar_power_(?:terms|norm_rows)\(",
            symbol,
        ):
            return POWER
    return ""


def compiler(raw, common, name, root, info):
    host = name.split("-")[0]
    if host in X64 and not common:
        require(
            any(
                "nvarray_isnan_avx2<" in r["function"] and int(r["calls"]) > 0
                for r in raw
            ),
            "missing AVX2 calls",
        )
    out = {}
    for i, r in enumerate(raw, 1):
        proof = reason(r["function"], host, common)
        if proof:
            require(int(r["calls"]) == 0, (name, "observed worker", i))
            out[i] = "excluded by callers", proof
    return out


def review(current, write=False):
    label = "combined" if current else "contour"
    calls = pc.document(DIVISION / label / "manifest.json")
    for h in X64:
        require(calls["checks"][h + "-native"]["fused"] == 48, "changed CPU support")
    return review_inventory(
        current, write, PRIOR, COUNTERS, BASE, PINS, rules, compiler
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
