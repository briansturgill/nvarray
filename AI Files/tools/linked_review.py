"""Check linked Linux inline definitions and a second group of compile-time arms."""

from collections import Counter
import argparse
from functools import partial
import re

from export_review import BASE as PRIOR
from path_build_routes import PLATFORM, OPERATORS
from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory
from row_review import validate

BASE = PRIOR.parent / "linked-1224"
PINS = {
    "combined": (
        "2914f29f8a78ac2caf6aab5c14114dbee19bceea5d33215b98ffa679a06dcc6b",
        "083f83b1019ca3d830845da2ef636ec5c886fead4baec89d1c5e18bf63114a92",
        "2914f29f8a78ac2caf6aab5c14114dbee19bceea5d33215b98ffa679a06dcc6b",
    ),
    "contour": (
        "ca2fe1d54553a709151dc1266f35f35c70db14bd0d820d70073d96649e94e147",
        "36480e6edb2675b85047346dc092bce84454c999b5d9ee3de2935807e785dbeb",
        "ca2fe1d54553a709151dc1266f35f35c70db14bd0d820d70073d96649e94e147",
    ),
}
SYMBOLS = {
    "combined/fluffy-symbols.json": "85504895857ac2c101fac9ece84358a969195afccdc7aa32c48bebf89c71c7fc",
    "combined/george2-symbols.json": "43731798b54257d604d0aae077517dc30c40e0e3b6d60d29a2c98a3250972acd",
    "contour/fluffy-symbols.json": "fc4842432fb337b0bf8d5120ba22497de68578b7fab1b0d3fc369ec803c6fc9c",
    "contour/george2-symbols.json": "42d769ccc3e13f8ceb19da3d30052576072551cfa2d20782067c3146aa42a87f",
}

MANGLED = "_Z26nvarray_quiet_extreme_bitsmmiPm"
FUNCTION = (
    "nvarray_quiet_extreme_bits(unsigned long, unsigned long, int, unsigned long*)"
)
BITWISE = "Only _binary_dispatch.pxi:640 and 663 can enter nvarray_owned_integer_binary. Site 640 requires op 1. The native NEON, Windows ARM64 or SSE2 guard at 660 routes the remaining bitwise operations to _array_bitwise at 661, bypassing 663. Consequently only the subtraction specialization can run here."
REPEAT = "All nvarray_repeat_double_period callers are disabled. At _arithmetic_kernels.pxi:395,695,1347-1348 a period requires native Windows x64, Darwin or the native-only _periodic_divmod_float call at 1609. The hypot caller at _binary_math.pxi:1565 requires ARM64 kernels. The span at _division.pxi:910 equals size. At _platform.pxi:3535,4028,4387,4498,4662,4687,4945 the enclosing provider blocks are disabled."
INPLACE = "The only remainder entry to _inplace_integer_scalar is _array.pxi:2165-2168. Neither ARM64 kernels nor x64 SSE2 is selected. The indirect bitwise method at 2182-2201 accepts only 6, 7 and 15."


def rules(points, current, common, host):
    offset = 0 if current else -2
    result = {}
    if not common:
        line, last = {
            "fluffy": (7, 8),
            "theburrow": (7, 8),
            "fred": (12, 13),
            "bill": (58, 62),
            "george2": (58, 62),
        }[host]
        validate(points, "nvarray/_kernels/platform.h", [(line, last, "if", True)])
        validate(points, "nvarray/_kernels/sorting.cpp", [(463, 485, "if", True)])
        for n in (339, 350, 341, 342, 351, 352):
            result[OPERATORS, n, 0] = (True if n in (339, 350) else None, BITWISE)
        result["nvarray/_kernels/sorting.cpp", 478, 0] = (
            True,
            "The sole caller _search.pxi:2415-2429 passes only INT or FLOAT. FLOAT (0) returns at sorting.cpp:470-477. Only INT (1) remains.",
        )
    else:
        validate(
            points,
            PLATFORM,
            [
                (1047, 1066, "elif", True),
                (3482, 3890, "elif", False),
                (3991, 4087, "elif", False),
                (4487, 4501, "if", False),
                (4608, 4664, "if", False),
                (4667, 4689, "if", False),
                (4925, 4946, "if", False),
                (5047, 5048, "else", True),
                (10308 + offset, 10309 + offset, "else", True),
            ],
        )
        validate(points, "nvarray/_division.pxi", [(865, 872, "if", False)])
        result[PLATFORM, 4603, 0] = (None, REPEAT)
        for n in (380, 387):
            result[OPERATORS, n, 0] = (False, INPLACE)
        result[OPERATORS, 2106, 0] = (
            False,
            "nvarray_contains_nan_neon returns zero in the selected portable arm.",
        )
        result["nvarray/_predicates.pxi", 97, 0] = (
            True,
            "Every tile has height 1 through 16. done starts at zero. The sole assignment at 94 calls nvarray_float_predicate, whose portable 128-element threshold at _platform.pxi:1047-1051 returns zero for every such tile.",
        )
        result["nvarray/_unary_math.pxi", 304, 0] = (
            False,
            "start begins at zero at 220. In the reversed branch at 282, nvarray_cached_scalar_libm selects the zero stub at _platform.pxi:5047 and nvarray_reversed_vector_libm returns zero at 4804 with vector math disabled.",
        )
    if common or host == "fred":
        validate(points, PLATFORM, [(10339 + offset, 10340 + offset, "else", True)])
        result[OPERATORS, 2123, 0] = (
            False,
            "nvarray_contains_nan_strided_neon uses NEON or x64 SSE2. Neither arm is enabled here. The selected fallback returns zero even for nonempty steps of plus or minus two.",
        )
    return result


def verify_symbols(symbols):
    require(
        Counter((kind, n) for addr, size, kind, n in symbols) == Counter({
            ("W", MANGLED): 1,
            ("b", "__gcov0." + MANGLED): 2,
            ("d", "__gcov_." + MANGLED): 2,
        }),
        "wrong linked symbols",
    )
    require(
        len({int(row[0], 16) for row in symbols}) == 5
        and all(int(row[1], 16) > 0 for row in symbols),
        "symbol addresses",
    )


def inline_proof(raw, host, mode, root, info, label):
    path = host + "-symbols.json"
    data = BASE / label / path
    require(pc.sha(data) == SYMBOLS[label + "/" + path], "symbol capture")
    record = pc.document(data)[mode]
    require(record["binary"] == info["binary"], "other Linux binary")
    verify_symbols(record["symbols"])
    counts = []
    for unit in ("_core", "arithmetic"):
        relative = mode + "/native-coverage/" + unit + ".gcov.json.gz"
        require(pc.sha(root / relative) == info["inputs"][relative], "gcov source")
        matches = [
            (file["file"], fn)
            for file in pc.document(root / relative)["files"]
            for fn in file["functions"]
            if fn["name"] == MANGLED
        ]
        require(len(matches) == 1, "ambiguous inline function")
        path, fn = matches[0]
        require(
            path.endswith("nvarray/_kernels/arithmetic.h")
            and fn["demangled_name"] == FUNCTION
            and (fn["start_line"], fn["end_line"], fn["blocks"]) == (7, 22, 4),
            "wrong inline function",
        )
        counts.append(fn["execution_count"])
    candidates = [
        (i, int(r["calls"])) for i, r in enumerate(raw, 1) if r["function"] == FUNCTION
    ]
    require(
        counts[0] > 0
        and counts[1] == 0
        and sorted(v for _, v in candidates) == sorted(counts),
        "conflicting inline counts",
    )
    return next(i for i, n in candidates if not n), (
        "duplicate inline counter",
        f"nm reports one weak definition and two separate gcov counter sets for {MANGLED}. The same arithmetic.h:7-22 definition has {counts[0]} calls in _core and zero in arithmetic. This is one linked function. Keep both unit records and assign no additional calls.",
    )


def compiler(raw, common, name, root, info, *, label):
    host, mode = name.split("-")
    out = {}
    for i, r in enumerate(raw, 1):
        fn = r["function"]
        proof = None
        if common and re.match(
            r"^(?:void (?:__cdecl )?)?nvarray_repeat_double_period\(", fn
        ):
            proof = REPEAT
        if not common and re.match(
            r"^void (?:__cdecl )?nvarray_owned_integer_binary_loop<(6|7|15)>\(", fn
        ):
            proof = BITWISE
        if proof:
            require(int(r["calls"]) == 0, ("observed excluded function", name, fn))
            out[i] = "excluded by callers", proof
    if host in ("fluffy", "george2"):
        i, proof = inline_proof(raw, host, mode, root, info, label)
        out[i] = proof
    return out


def review(current, write=False):
    return review_inventory(
        current,
        write,
        PRIOR,
        PRIOR,
        BASE,
        PINS,
        rules,
        partial(compiler, label="combined" if current else "contour"),
        carry_calls=True,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
