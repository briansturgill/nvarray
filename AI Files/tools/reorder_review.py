"""Check the portable floating-point reordering boundary and predicate callers."""

import argparse
import re
from access_review import BASE as PRIOR
from access_counts import BASE as COUNTERS
from path_build_routes import PLATFORM, OPERATORS, REDUCTIONS, DETERMINANT
from path_contour_check import require
from portable_review import review_inventory
from row_review import validate
from quotient_review import X64

BASE = PRIOR.parent / "reorder-1224"
PINS = {
    "combined": (
        "6f1a6a406b3edee67171552bdcaa8ec711ad65e03e0fbc7b97e36e1ef2859a84",
        "013f2fb8bb74a39a682f3921797a41690760b56a270b4c714f15be021f46d1d3",
        "7481b374b4f5873284eb5fff995640c7678506770dc7dd5a77ca3766e60aae4e",
    ),
    "contour": (
        "4224683823909fe239c5f84fd608a54ad4029feb25ec1413fc332b19634f1d5c",
        "6d2d99c11be38de576454a4879490f214f241d0a94bd747009e3753fe91dc9d6",
        "6aa59b23646d48741b699b86579a0a6b83232c54213cca0031f0e9e67dd3f460",
    ),
}

FIXED = ("fred", "theburrow", "bill")
EXCLUDED = "This portable build selects the final else in nvarray_can_reorder_float_elements, which returns false. "
DIVMOD = "The guard at _arithmetic_kernels.pxi:1157 exits before _broadcast_bounded_float_divmod and the repeated division rows."
BROADCAST = "The initial guard in _packed_repeated_float_broadcast at _operator_kernels.pxi:2216-2238 exits before the dense column, strided compare and arithmetic calls at 2337,2351,2376,2411,2415. These are the only public routes into the row arithmetic templates."
EXTREME = "The initial guard in _packed_repeated_float_extreme at _binary_math.pxi:1198-1210 exits before processing rows."
SINE = "The assignment at _unary_math.pxi:1467-1472 short-circuits before _bounded_integer_sine_repeats, and _cached_integer_sine_span is only called if that assignment was true."
SQRT = "In _unary_math.pxi:844-845 and 1524-1529 both non-unit steps require permission to reorder. The other calls pass unit step."
VAR = "The sole call to nvarray_three_float_variance in the short-row reduction requires permission to reorder for op 7 or 8."
MEAN = "The portable branch of nvarray_axis1_int64_mean exits before the eight-lane loop for any rounding mode."
CAST = "The two calls at _array.pxi:1483,1495 and the native conversion call at _conversion.pxi:307 require NVARRAY_X64_SSE2."
REVERSE = "At _predicates.pxi:233-238 all portable builds take the finite predicate, and only native ARM builds can take the following reversed float predicate."
PREFIX = (
    REVERSE
    + " Both routes precede and intercept every step -1 call before the zero-prefix test at 239-240."
)


def rules(points, current, common, host):
    offset = 0 if current else -2
    disabled = common and host in FIXED
    validate(
        points,
        PLATFORM,
        [
            (8945 + offset, 8946 + offset, "if", not common and host in X64),
            (8947 + offset, 8948 + offset, "elif", not common and host == "fred"),
            (
                8949 + offset,
                8950 + offset,
                "elif",
                not common and host in ("fluffy", "theburrow"),
            ),
            (8951 + offset, 8952 + offset, "elif", common and host not in FIXED),
            (8953 + offset, 8954 + offset, "else", disabled),
        ],
    )
    if not disabled:
        return {}
    fixed = {}

    def add(source, lines, truth, explain):
        for n in lines:
            key = (
                source,
                n + (offset if source == PLATFORM else 0),
                {4471: 23, 2955: 27, 2956: 27}.get(n, 0),
            )
            fixed[key] = truth, EXCLUDED + explain

    arithmetic = "nvarray/_arithmetic_kernels.pxi"
    dispatch = "nvarray/_binary_dispatch.pxi"
    math = "nvarray/_binary_math.pxi"
    unary = "nvarray/_unary_math.pxi"
    add(arithmetic, [1157], True, DIVMOD)
    add(arithmetic, [1225], False, DIVMOD)
    add(dispatch, [3448], False, DIVMOD)
    add(math, [4471], False, DIVMOD)
    add(dispatch, [2035], True, BROADCAST)
    add(OPERATORS, [2216], True, BROADCAST)
    add(OPERATORS, [2785], False, BROADCAST)
    add(math, [1431, 3325], False, BROADCAST)
    add(math, [1198], True, EXTREME)
    add(math, [1429, 2167], False, EXTREME)
    add(
        math,
        [4355, 4432],
        False,
        "This conjunction requires nvarray_can_reorder_float_elements.",
    )
    add(
        OPERATORS,
        [2895],
        False,
        "Packed division requires nvarray_can_reorder_float_elements.",
    )
    add(
        OPERATORS,
        [2955, 2956],
        False,
        "For floating add or multiply, packed starts false at 2784. Only division at 2895 or a matching Fortran output at 2904 can set it, and both require permission to reorder floats.",
    )
    add(
        DETERMINANT,
        [431],
        False,
        "The grouping guard explicitly requires permission to reorder.",
    )
    add(
        DETERMINANT,
        [435],
        None,
        "The guard at _determinant.pxi:431 prevents grouped work.",
    )
    add(PLATFORM, [10078], True, MEAN)
    add(PLATFORM, [10081, 10085, 10086, 10087, 10089, 10090, 10094], None, MEAN)
    add(REDUCTIONS, [3217 if current else 3218], False, MEAN)
    add(REDUCTIONS, [128], None, VAR)
    add(unary, [1399, 1401, 1403, 1424, 1427, 1429], None, SINE)
    add(unary, [1473, 1505], False, SINE)
    add(unary, [1524], False, SQRT)
    add(PLATFORM, [7961], False, SQRT)
    add(PLATFORM, [7963], None, SQRT)
    return fixed


def reason(symbol, common, host):
    if common or host not in X64:
        if re.match(
            r"^(?:(?:long|__int64) (?:__cdecl )?)?nvarray_cast_int64_prefix\(", symbol
        ):
            return CAST
        if re.match(
            r"^(?:(?:long|__int64) (?:__cdecl )?)?nvarray_reversed_isnan_zero_prefix\(",
            symbol,
        ):
            return PREFIX
    if (common or host in X64) and re.match(
        r"^(?:(?:long|__int64) (?:__cdecl )?)?nvarray_reversed_float_predicate\(",
        symbol,
    ):
        return REVERSE
    if not common or host not in FIXED:
        return ""
    if re.match(r"^\?\?\$nvarray_row_arithmetic_value@", symbol):
        return EXCLUDED + BROADCAST
    if re.match(
        r"^(?:long|__int64) (?:__cdecl )?nvarray_sqrt_compiler_vectorized<-?2>\(",
        symbol,
    ):
        return EXCLUDED + SQRT
    if re.match(r"^(?:void (?:__cdecl )?)?nvarray_three_float_variance\(", symbol):
        return EXCLUDED + VAR
    m = re.match(
        r"^(?:(?:int|void) (?:__cdecl )?)?__pyx_f_7nvarray_5_core__(bounded_integer_sine_repeats|cached_integer_sine_span|broadcast_bounded_float_divmod)\(",
        symbol,
    )
    if m:
        return EXCLUDED + (DIVMOD if "divmod" in m[1] else SINE)
    return ""


def compiler(raw, common, name, root, info):
    out = {}
    for i, r in enumerate(raw, 1):
        proof = reason(r["function"], common, name.split("-")[0])
        if proof:
            require(int(r["calls"]) == 0, (name, i, "observed exclusion"))
            out[i] = "excluded by callers", proof
    return out


def review(current, write=False):
    return review_inventory(
        current, write, PRIOR, COUNTERS, BASE, PINS, rules, compiler, carry_calls=True
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
