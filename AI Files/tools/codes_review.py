"""Verify internal operation codes and source invariants at the remaining typed guards."""

import argparse

from layout_review import BASE as PRIOR
from layout_counts import BASE as COUNTERS
from path_build_routes import PLATFORM
from portable_review import review_inventory
from row_review import validate

BASE = PRIOR.parent / "codes-1224"
PINS = {
    "combined": (
        "642d36c54d5476404372d1fc4d7006f486a9c98f0d0ef8b38927f9f1aa961fc7",
        "8d347acf2b3a6956a24d933273681fb17cdcc1f27ba823e7b445e265539da8a4",
        "cecde4079cc013fe121ea81dde788ac53a6be2f1a11daedc23c88c35db4f5c0c",
    ),
    "contour": (
        "f828f29ce4238f5e016a3c50262e05ab91e6858436f391e4e8ed2a7905345871",
        "a7b8f32cbe6aaa64e79bf7dccd1d57d73147685380b3771d64af9152ec5b13e5",
        "ad7de3d558a7e500b80c2456f27c2343dce9aaa3d5860055e5a524c1554dd512",
    ),
}
KINDS = "The only storage kinds are FLOAT (0), INT (1) and BOOL (2). In _assembly_cast_row the first two cases return through the preceding arms of the same if/elif chain. The third case exhausts the remaining kind."
LOGICAL = "At _binary_math.pxi:541-543 check_array is true for op 2 and for every check_scalar_if_true case (op 0 and not reverse). The branch at 546 returns when neither check applies."
NATIVE = "All calls to _logical_float_binary at 3304 and 3538 carry op 0, 1 or 2 from logical_and, logical_or or logical_xor. The first arm at 416 consumes 2. Both binary64 tests use the same enabled platform macro and the same eight-byte double and uint64_t ABI."


def rules(points, current, common, host):
    arm = {
        "fluffy": (37, 40, "if"),
        "george2": (37, 40, "if"),
        "fred": (49, 53, "elif"),
        "bill": (49, 53, "elif"),
        "theburrow": (41, 48, "elif"),
    }[host]
    validate(points, "nvarray/_kernels/platform.h", [(*arm, True)])
    out = {}

    def add(module, line, direction, reason, column=0):
        out["nvarray/_" + module + ".pxi", line, column] = direction, reason

    for line in (436, 464, 473, 492):
        add("assembly", line, True, KINDS)
    add(
        "arithmetic_kernels",
        1379,
        False,
        "All calls to _divmod in _binary_math.pxi:5818-5896 pass None, an exact two-element tuple checked at 5822-5823, or the newly built pair at 5886. Tuple subclasses are not used directly.",
    )
    add(
        "array",
        1307,
        True,
        "For rank one, both steps equal to one at 1305 require nonsingleton last dimensions. Assignment broadcasting at 1183 then requires equal lengths. Both arrays are contiguous and the int-to-float case has returned already at 1303.",
    )
    add(
        "array",
        3299,
        False,
        "_broadcast_rows_init at _operator_kernels.pxi:889-893 sets inner to the final target dimension and step_b to zero for length one. The enclosing guard at _array.pxi:3283-3287 requires step_b == 1. Consequently inner_bytes cannot be eight.",
    )
    add(
        "array",
        3300,
        None,
        "The loop requires inner_bytes == 8. A target last dimension of one forces step_b == 0 at _operator_kernels.pxi:892, excluded by _array.pxi:3283-3287.",
    )
    add(
        "binary_dispatch",
        600,
        True,
        "The sole _strided_float_2d_arithmetic call at _binary_dispatch.pxi:1235-1255 requires op <= 2. The internal arithmetic codes are nonnegative and the preceding arms handle 0 and 1.",
    )
    add("binary_math", 421, True, NATIVE)
    add(
        "binary_math",
        554,
        False,
        LOGICAL + " Inside the first branch check_array is false, excluding op 2.",
        32,
    )
    add("binary_math", 572, False, LOGICAL + " Neither check applies to op 1.")
    add("binary_math", 576, True, LOGICAL + " Reaching this loop implies check_array.")
    add(
        "binary_math",
        1427,
        False,
        "_math_binary has only the codes 0 through 4 at _binary_math.pxi:2052,2085,2260,2283,2285,3868. Codes 2 and 3 return at 1920-1924 before the only _broadcast_math_native call at 1947.",
    )
    add(
        "binary_math",
        2494,
        True,
        "_direct_rank_one_fextreme is called with 0 or 1 at 2853 and 2892. The other caller, _binary_special, has only codes 0, 1 and 2 and returns for 2 at 2599-2609 before 2610.",
    )
    if common:
        first = 12390 if current else 12388
        validate(points, PLATFORM, [(first, first + 1, "else", True)])
        add(
            "binary_math",
            2514,
            True,
            f"nvarray_fextreme_pair_neon selects the constant -1 fallback at _platform.pxi:{first+1}. Native floating-point controls are separate.",
        )
    add(
        "search",
        3160,
        True,
        "The early return at 3147 excludes calls that request neither indices nor inverse. At least one of them is requested thereafter. _unique_vector_options starts with the values and appends one item per requested option at 3045-3052. The axis-specific alternatives return or raise.",
        27,
    )
    out["nvarray/_kernels/sorting.cpp", 644, 0] = (
        False,
        "The sole caller at _search.pxi:2415,2433-2445 requires 16 <= n <= 256 and storage_kind != BOOL. It passes n and storage_kind unchanged.",
    )
    return out


def review(current, write=False):
    return review_inventory(
        current,
        write,
        PRIOR,
        COUNTERS,
        BASE,
        PINS,
        rules,
        lambda *args: {},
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
