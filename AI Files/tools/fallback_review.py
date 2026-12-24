"""Reconcile portable-only gaps and the caller restrictions shared across platforms."""

import argparse
import re
from path_build_routes import PLATFORM
from portable_review import review_inventory
from private_review import BASE as PRIOR
from path_contour_check import require
from row_review import validate

BASE = PRIOR.parent / "fallback-1224"
PINS = {
    "combined": (
        "f7c835d9261ff815e3ea430e2b3b2d0e0e52c402798a0cb2f9120504357ae77d",
        "722f39abe37d8b6713e34706083daaba592d2273ec802541322b93138535faf4",
        "f7c835d9261ff815e3ea430e2b3b2d0e0e52c402798a0cb2f9120504357ae77d",
    ),
    "contour": (
        "047eefd49448ead4178aee6bebe6dd182428f0a81e6bf2db838c54e898cc4046",
        "52bb2b3ee9c25b66e35795f419eb279cfba65ff55a4a58ec479e8e357765a300",
        "047eefd49448ead4178aee6bebe6dd182428f0a81e6bf2db838c54e898cc4046",
    ),
}

INTEGER = "The only calls with op 0 or 16-17 require not NVARRAY_COMMON_KERNELS. See _array.pxi:1926-1937,2060-2078 and _binary_math.pxi:4703-4717,5371-5377,5418-5424. The indirect _bitwise caller accepts only 6, 7 and 15."
DEFER = "Both calls to _deferred_float_divide at _binary_dispatch.pxi:739-740 and 785 on the non-SSE2 path require nvarray_can_defer_contiguous_divide. It returns zero through nvarray_can_defer_divide on this build."
DIVIDE = "The two nvarray_divide_without_warning calls at _binary_dispatch.pxi:735 and 784 require either nvarray_can_divide_without_warning or nvarray_can_defer_contiguous_divide. Both return zero in the selected arms at _platform.pxi:8639-8640 and 8607-8608,8599-8600. Calls to nvarray_divide_deferred_neon require this route or _deferred_float_divide."
VECTORS = "The selected common arm at _platform.pxi:120 makes nvarray_vector_math_enabled false. Both reversed entry points return before nvarray_copy_reversed_for_vector at 4503,4823."
SQUARE_ROOT = "The vector_int_sqrt assignment at _unary_math.pxi:1475-1480 needs a native ARM build or enabled parallel workers. The other caller at _parallel_elementwise.pxi:426 is inside the disabled worker block."
FLOAT_DIV = "All three nvarray_float_division callers at _arithmetic_kernels.pxi:404-413,1574-1594,1612-1618 require an ARM math, Darwin, Windows x64 or x64 libmvec provider. None is selected."
POSITIVE = "The only call at _binary_math.pxi:1724-1737 is inside the NVARRAY_AARCH64_GLIBC_239 arm. This build disables it."
STACK = "The callers at _assembly.pxi:1086-1090,1154-1158 require NEON, Windows ARM64 or Windows x64. Neither portable nor GCC x86-64 selects these."
INRANGE = "Both bounded integer variance paths in _reductions.pxi require _bounded_integer_row_variance_layout, hence nvarray_can_reorder_float_columns. The selected portable arm returns nvarray_can_defer_divide, which is zero."


def rules(points, current, common, host):
    glibc = host == "fluffy" and not common
    validate(points, PLATFORM, [(1628, 1635, "if", glibc), (1629, 1634, "if", glibc)])
    if not common:
        return {}
    off = 0 if current else -2
    validate(
        points,
        PLATFORM,
        [
            (4445, 4461, "if", True),
            *(
                (i + off, j + off, "else", True)
                for i, j in [(7491, 7492), (7565, 7566), (8607, 8608), (8639, 8640)]
            ),
        ],
    )
    validate(points, "nvarray/_division.pxi", [(865, 872, "if", False)])
    validate(points, "nvarray/_vector.pxi", [(880, 881, "else", True)])
    validate(points, "nvarray/_kernels/sorting.cpp", [(463, 485, "if", False)])
    fixed = {}

    def add(module, line, truth, why):
        fixed[f"nvarray/_{module}.pxi", line, 0] = truth, why

    for n in (635, 657):
        add("binary_dispatch", n, False, INTEGER)
    add("binary_dispatch", 709, None, DEFER)
    add(
        "binary_math",
        564,
        None,
        "The only assignment to start in the selected arm at _binary_math.pxi:559 calls nvarray_logical_not_neon. It returns zero via the portable branch. The other assignment requires Windows ARM64.",
    )
    add(
        "division",
        910,
        False,
        "The block at _division.pxi:865-872 is disabled. nvarray_divide_span returns size unchanged.",
    )
    add(
        "operator_kernels",
        2540,
        False,
        "The first conjunct requires Windows scalar libm, native ARM libm, Darwin ARM64 or glibc x64 pow. All these platform providers are disabled.",
    )
    add(
        "platform",
        13677 if current else 13676,
        True,
        "The selected branch of nvarray_reverse_copy_prefix returns zero. For _copy_reversed_bytes the assembly and predicate paths exclude portable builds. Indexing requires selected == size after rejecting zero. Shape, array and conversion each require at least 16 elements.",
    )
    add("platform", 14538 if current else 14537, None, FLOAT_DIV)
    add(
        "search",
        2418,
        False,
        "The selected portable arm at sorting.cpp:486 returns false from nvarray_sort16_columns.",
    )
    add("unary_math", 1521, False, SQUARE_ROOT)
    add(
        "vector",
        915,
        False,
        "Neither ARM nor x86 branch is enabled. The selected else at _vector.pxi:880-881 returns false.",
    )
    return fixed


REASONS = {
    "int64_add": INTEGER,
    "divide_without_warning": DIVIDE,
    "divide_deferred_neon": DEFER + " " + DIVIDE,
    "copy_reversed_for_vector": VECTORS,
    "int64_sqrt_step_two": SQUARE_ROOT,
    "int64_in_range": INRANGE,
    "reversed_bool_arithmetic": "The only call at _operator_kernels.pxi:1806-1812 requires NEON, Windows ARM64 or x64 SSE2.",
    "float_division": FLOAT_DIV,
}


def reason(symbol, common, host):
    if common and re.match(
        r"^(?:void __cdecl )?__pyx_f_7nvarray_5_core__deferred_float_divide\(", symbol
    ):
        return DEFER
    m = re.match(
        r"^(?:(?:void|bool|long|int|__int64) (?:__cdecl )?)?nvarray_(\w+)\(", symbol
    )
    if not m:
        return ""
    if m[1] == "positive_normal" and (common or host != "fluffy"):
        return POSITIVE
    if m[1] == "stack_vector_words" and (common or host == "george2"):
        return STACK
    return REASONS.get(m[1], "") if common else ""


def compiler(raw, common, name, root, info):
    out = {}
    for i, r in enumerate(raw, 1):
        proof = reason(r["function"], common, name.split("-")[0])
        if proof:
            require(int(r["calls"]) == 0, (name, i, "observed fallback", r["function"]))
            if r.get("static_instructions") == "0":
                continue  # Already accounted for in compiler_proofs.
            out[i] = "excluded by callers", proof
    return out


def review(current, write=False):
    return review_inventory(
        current, write, PRIOR, PRIOR, BASE, PINS, rules, compiler, carry_calls=True
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
