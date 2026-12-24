"""Reconcile the bounded block callers with the selected templates and CPU feature tests."""

import argparse
import re
from path_build_routes import selection
from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory
from quotient_review import BASE as PRIOR, WINDOWS, X64
from quotient_counts import BASE as COUNTERS

BASE = PRIOR.parent / "division-1224"
PINS = {
    "contour": (
        "5d6028a87e24a327f9e4709be2a1b965b2967344c536b3b028743f670b778353",
        "7019b14b49698ee7cc707f3a0029f50df939301dd5dba2c692d5ccab851c8ce5",
        "8d986113958fa85129e1c063af33904307f8930d8494f60696b8e0c921d0c9ca",
    ),
    "combined": (
        "85f1799fba732387fcef66c7808156b1152c5e9844834bca7ea9a76fc015a41e",
        "5efaa402fbf631c92995161f5d9560da8df6cd2730014c04fdeb8d87addc9575",
        "fec0f66d350cc86de38f3be0f6d779d2a0306d67d8313fe3aaa10b05ecdded0f",
    ),
}
ARITH = "nvarray/_kernels/arithmetic.cpp"
PLATFORM = "nvarray/_platform.pxi"
WINDOWS_FLAG = "At arithmetic.cpp:1821-1832 the selected Microsoft branch returns false unless inexact is set. The remaining calls cannot take the preserve_inexact=true path at 1858,1867,1870."
FUSED = "The only subtraction block calls at arithmetic.cpp:1874-1885 are below the fused branch."


def fused_reason(host):
    if host in X64:
        return (
            FUSED
            + " On this host the recorded fused calls require the AVX2 and FMA feature tests at arithmetic.cpp:1795. The results come from cached CPU feature bits in _kernels/avx2.h:7-23 and _x64_libm_simd.h:19-30. No operand or floating-point flag controls those bits. This conclusion applies only to the profiled CPU."
        )
    return (
        FUSED
        + " The selected ARM arm at arithmetic.cpp:1796-1797 sets fused to constant true."
    )


def verify_arms(points, current, common, host):
    active = not common or host != "theburrow"
    x64 = not common and host in X64
    arm = not common and host not in X64
    arms = [
        (1607, 1641, "if", arm),
        (1642, 1670, "elif", x64),
        (1771, 1897, "if", active),
        (1794, 1795, "if", x64),
        (1796, 1797, "elif", arm),
        (1798, 1799, "else", active and common),
        (1821, 1832, "if", host in WINDOWS),
        (1863, 1872, "if", not common),
    ]
    wanted = {n for n, *_ in arms}
    selected = [
        (p["line"], p.get("last"), p.get("directive"), p.get("selected"))
        for p in points
        if p["source"] == ARITH and p["line"] in wanted
    ]
    require(
        selected == arms and all(type(t[3]) is bool for t in selected),
        "wrong bounded division build",
    )
    shift = 0 if current else -1
    expected = [
        (14427, 14429, "if"),
        (14430, 14433, "elif"),
        (14511, 14514, "if"),
        (14515, 14520, "elif"),
        (14521, 14523, "elif"),
        (14524, 14528, "elif"),
        (14529, 14530, "else"),
    ]
    actual = selection(points, [(n + shift, end + shift, k) for n, end, k in expected])
    require(
        actual
        == tuple(
            not common and flag
            for flag in (
                host in ("fluffy", "theburrow"),
                host == "george2",
                host == "fred",
                host == "theburrow",
                host == "fluffy",
                host == "bill",
            )
        )
        + (common or host == "george2",),
        "wrong same-sign build",
    )


def decisions(points, current, common, host):
    verify_arms(points, current, common, host)
    result = {}

    def add(lines, truth, reason, file=ARITH):
        for n in lines:
            key = file, n - int(not current and file == PLATFORM), 0
            require(key not in result, "duplicate division rule")
            result[key] = truth, reason

    if not common or host in ("fluffy", "george2"):
        add(
            [1773],
            False,
            "The direct call at _arithmetic_kernels.pxi:1031 uses 2 <= width <= 512 and positive count <= 512 // width. Both mixed callers at arithmetic.cpp:1926-1929 enforce the same bound at 1908.",
        )
    if common:
        if host in ("fluffy", "george2"):
            add(
                [1672, 1679, 1681, 1684, 1693, 1697, 1700, 1703],
                None,
                "The only fused block calls are under the disabled SIMD guard at arithmetic.cpp:1863-1872.",
            )
        return result
    add([1864], True, fused_reason(host))
    add([1874, 1875, 1876, 1879, 1883], None, fused_reason(host))
    if host in WINDOWS:
        add([1839], False, WINDOWS_FLAG)
        add([1857, 1866, 1869], True, WINDOWS_FLAG)
        add(
            [1841, 1845, 1846, 1679, 1681, 1693, 1697, 1700, 1703]
            + ([1619, 1621] if host == "fred" else [1654, 1656]),
            None,
            WINDOWS_FLAG + " The constexpr sites are body-entry markers.",
        )
    if host not in X64:
        first = 14511 - int(not current)
        msg = f"The selected same-sign callers at _platform.pxi:{first}-{first+12} and {first-84}-{first-82} "
        if host == "fred":
            reason = (
                msg
                + "use the default bounded=false and compute_quotient=true parameters. The separate remainder-only entry is disabled."
            )
            add(
                [14260, 14278, 14288, 14313, 14334, 14340, 14350],
                False,
                reason,
                PLATFORM,
            )
            add([14264, 14290, 14294, 14318], None, reason, PLATFORM)
        else:
            add([14278, 14313], True, msg + "all set bounded=true.", PLATFORM)
            if host == "fluffy":
                reason = (
                    msg
                    + "combine a scalar divisor for quotient work with a remainder-only vector call. The glibc branch always screens the end. The vector call continues before the quotient and inexact tests."
                )
                add([14288], True, reason, PLATFORM)
                add([14340, 14350], False, reason, PLATFORM)
    return result


def compiler(raw, common, name, root, info):
    if common:
        return {}
    host = name.split("-")[0]
    if host in X64:
        require(
            any(
                "nvarray_fused_divmod_block<" in r["function"] and int(r["calls"]) > 0
                for r in raw
            ),
            "no profiled fused block",
        )
    proof = {}
    for i, r in enumerate(raw, 1):
        sym = r["function"]
        match = re.match(r"^(?:void )?(?:__cdecl )?nvarray_(\w+)<([^<>]+)>\(", sym)
        if not match:
            continue
        if match[1] == "bounded_divmod_block":
            reason = fused_reason(host)
        elif (
            host in WINDOWS
            and match[1] in ("fused_divmod_block", "below_divisor_block")
            and match[2] in ("1, 1", "0, 1")
        ):
            reason = WINDOWS_FLAG
        else:
            continue
        require(int(r["calls"]) == 0, ("unexpected block", name, i))
        proof[i] = ("excluded by callers", reason)
    return proof


def review(current, write=False):
    label = "combined" if current else "contour"
    measured = pc.document(PRIOR / label / "manifest.json")
    for h in X64:
        require(
            measured["checks"][h + "-native"]["fused"] == 48,
            "missing diagnostic feature evidence",
        )
    return review_inventory(
        current, write, PRIOR, COUNTERS, BASE, PINS, decisions, compiler
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
