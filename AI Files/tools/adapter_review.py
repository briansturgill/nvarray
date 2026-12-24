"""Verify generated type slots and the selected reduction fallbacks on both revisions."""

import argparse
from hashlib import sha256
import re

from mirror_counts import BASE as COUNTERS
from mirror_review import BASE as PRIOR
from path_build_routes import selection
from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory

BASE = PRIOR.parent / "adapters-1224"
PINS = {
    "contour": (
        "0c982500812c6e8d4de8b8df4a3625090ede7e3d3fe5f7c75ff32c1d0abc5345",
        "e2dffe47645187cc0f05f2a90545b63ddaae443469faf3c0443a245cc4021cc1",
        "537ef810842f3cc594d44a0a0ff15193073068982cfc77c69915820bb7358ac9",
    ),
    "combined": (
        "9ee4845866b27c5a7a8ddab1af19f689c1a3bbaa477b9349dc7949d3b15423a3",
        "2b01ae44e79927dfc5df35cba57c07da1d440702e65ed33565110a1e9e2a730e",
        "c054ac8789636244bf3f84be6a354d023c3925b7e13d3bd5621168af88f3e386",
    ),
}

# Each of the 15 reviewed definitions is identical in all 20 generated files.
# Keep the Python method bodies, array indexing slots and pickle hooks separate.
SLOT = (
    r"__pyx_tp_(?:new_7nvarray_5_core_(?:_Storage|_NativeRandom|__pyx_defaults[12]?)"
    r"|(?:init|traverse|clear)_7nvarray_5_core_(?:_QArrayIterator|_ReverseSequence)"
    r"|clear_7nvarray_5_core___pyx_defaults[12]?"
    r"|vectorcall_7nvarray_5_core__QArrayIterator)"
)
DEFINITION = re.compile(
    r"^static (?:int |PyObject \*)(" + SLOT + r")\([^;\n]+\) \{\n(.*?)^\}$", re.M | re.S
)
SYMBOL = re.compile(r"^(?:[\w *]+\s+)?(" + SLOT + r")\(")
REASONS = {
    "new": "Forwards allocation to Cython's vectorcall constructor.",
    "init": "Forwards arguments to the separately counted initializer.",
    "traverse": "Visits the type and retained object references for cyclic GC.",
    "clear": "Releases references held by the iterator, sequence or function defaults.",
    "vectorcall": "Forwards construction to the allocator and separately counted initializer, with type and error handling.",
}


def definitions(text):
    bodies = {}
    locations = {}
    for m in DEFINITION.finditer(text):
        key = m[1]
        require(key not in bodies, ("duplicate slot", key))
        bodies[key] = sha256(m[0].encode()).hexdigest()
        locations[key] = text.count("\n", 0, m.start()) + 1
    digest = sha256(repr(sorted(bodies.items())).encode()).hexdigest()
    require(
        len(bodies) == 15
        and digest
        == "dcbcd0147fbe009510780e14ada92402e936efe65b089bcb2eee7b764cddfe35",
        "changed generated type slots",
    )
    return {
        k: (
            f"_core.cpp:{locations[k]} ({v}). "
            + REASONS[k.removeprefix("__pyx_tp_").split("_")[0]]
        )
        for k, v in bodies.items()
    }


def slots(raw, common, name, root, info):
    path = name.split("-")[1] + "/nvarray/_core.cpp"
    require(pc.sha(root / path) == info["inputs"][path], "changed generated file")
    known = definitions((root / path).read_text(encoding="utf-8"))
    result = {}
    for i, r in enumerate(raw, 1):
        match = SYMBOL.match(r["function"])
        if match and not int(r["calls"]):
            result[i] = ("generated type adapter", known[match[1]])
    return result


def reductions(points, current, common, host):
    shift = 0 if current else -2

    def arms(branches):
        return selection(
            points,
            [
                (n + shift, end + shift, kind) if n >= 6516 else (n, end, kind)
                for n, end, kind in branches
            ],
        )

    fixed = {}

    def add(lines, direction, reason):
        for n in lines:
            fixed[
                "nvarray/_reductions.pxi",
                n if current or n < 2586 else n + 1,
                26 if n == 722 else 0,
            ] = direction, reason

    strided = arms([
        (9363, 9376, "if"),
        (9377, 9421, "elif"),
        (9422, 9467, "elif"),
        (9468, 9469, "else"),
    ])
    if not common:
        arm = host in ("fluffy", "theburrow")
        require(
            strided == (host == "fred", arm, host in ("bill", "george2"), False),
            "wrong strided implementation",
        )
        if host != "fred":
            reason = f"The selected stride loop at _platform.pxi:{(9377 if arm else 9422)+shift} can return zero only for sizes below eight. Its caller requires n >= 8 at _reductions.pxi:717. Success and NaN return 1 or 2."
            add([721], False, reason)
            add([722, 723, 725, 726, 727], None, reason)
        return fixed
    require(strided == (False, False, False, True), "wrong portable stride loop")
    require(
        arms([
            (6362, 6367, "if"),
            (6368, 6382, "elif"),
            (6383, 6385, "elif"),
            (6386, 6387, "else"),
        ])
        == (False, False, False, True),
        "wrong portable extreme",
    )
    require(
        arms([(6516, 6555, "if"), (6556, 6582, "elif")]) == (False, False),
        "unexpected argument kernel",
    )
    add(
        [719],
        False,
        f"nvarray_strided_float_extreme returns 0 at _platform.pxi:{9469+shift}.",
    )
    add([1239], True, "nvarray_extreme_neon returns 0 at _platform.pxi:6387.")
    arg = f"Both SIMD arms of nvarray_arg_extreme_neon are disabled. The return at _platform.pxi:{6584+shift} is zero, so _reductions.pxi:2551 returns directly."
    add([2550], True, arg)
    add([2552], None, arg)
    col = f"The column gate returns zero at _platform.pxi:{9121+shift} via {8600+shift}. Thus fuse_float_truth is false at _reductions.pxi:1930. sum_boolean_matrix requires INT output and the cast at 1952-1953 eliminates FLOAT input for BOOL output."
    add([1485], False, col)
    add([1486, 1489], None, col)
    add(
        [1762, 2976, 3009],
        True,
        f"The build disables NVARRAY_ARM64_KERNELS and NVARRAY_X64_SSE2 at _platform.pxi:1625 and platform.h:63. The guarded matrix calls at _reductions.pxi:1759,{2966+int(not current)},{2998+int(not current)} cannot change the initial status of -1.",
    )
    return fixed


def review(current, write=False):
    return review_inventory(
        current, write, PRIOR, COUNTERS, BASE, PINS, reductions, slots
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
