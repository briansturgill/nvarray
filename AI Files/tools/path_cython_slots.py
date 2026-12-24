"""Review the generated adapters in the four MSVC profiles.

All line references are to the archived output of the profiled Cython build.
A proof applies to a source expression or a protocol test. Standalone
compiler counts and machine-code coverage stay unchanged.
"""

from collections import defaultdict
import gzip
from hashlib import sha256
import re

BINARY = "dab72cf1d02cc85e7ffdb9e304996aa33b03087cab69e015ca09d1357f98b954"
BINARIES = {
    "amd64-windows-common": BINARY,
    "amd64-windows": "fbc19d5c072173aa86916256a8c317cdd050cabf74d81ea4494734f6cebc486d",
    "arm64-windows": "da9d2cc7c9fb351b9c5a287b6791eb12a2fca8388386d2c4ad76ba4ff2d1d52c",
    "arm64-windows-common": "e5e1f4eb9ac829ede9f07e4efbf4afa36b2a26e7f6e3ff1aaa439261287d10eb",
}
GENERATED = "54d21ee2e6dc52ceaadef7a491f51aa16d5bf4d7af150aaaff4ef79f6d50538e"
ARRAY_TESTS = "be92dc73171e1f05c17ed73566f83be208650f788412e48bd2e3ea0a2de19d64"
LENGTH_TEST = "tests/test_array.py::test_iteration_length_and_reversal"
MODULE = "7nvarray_5_core_"
ARRAY = MODULE + "7nvarray_"


def generated_matches(binary, path):
    """Require the reviewed translation unit for this exact profiling binary."""
    if binary not in BINARIES.values():
        return False
    with gzip.open(path, "rb") as stream:
        return sha256(stream.read()).hexdigest() == GENERATED


def mandatory_calls():
    """Yield each unconditional caller and wrapper with the two PGO locations."""
    props = ("shape", "ndim", "size", "dtype", "strides", "readonly", "T")
    for i, (prop, line) in enumerate(
        zip(props, (39559, 39620, 39701, 39772, 39843, 40103, 40205), strict=True)
    ):
        yield (
            "__pyx_getprop_" + ARRAY + prop,
            701421 + 4 * i,
            f"__pyx_pw_{ARRAY}{len(prop)}{prop}_1__get__",
            line,
            701421 + 4 * i,
        )
    yield (
        "__pyx_mp_subscript_" + MODULE + "nvarray",
        700906,
        "__pyx_pw_" + ARRAY + "21__getitem__",
        43713,
        700906,
    )
    yield (
        "__pyx_mp_subscript_" + MODULE + "_ReverseSequence",
        702125,
        "__pyx_pw_" + MODULE + "16_ReverseSequence_5__getitem__",
        85347,
        702125,
    )
    yield (
        "__pyx_tp_dealloc_" + MODULE + "_Storage",
        700650,
        "__pyx_pw_" + MODULE + "8_Storage_1__dealloc__",
        36311,
        700656,
    )


def slot_proofs(build, binary, path, rows, sources, results):
    """Match unambiguous local records only, with a positive witness per route."""
    if binary != BINARIES.get(build) or not generated_matches(binary, path):
        return {}
    label = "Bill" if build.startswith("amd64") else "Fred"
    label += " common" if build.endswith("-common") else " native"
    # The translation unit is identical. ARM64 PGO records the first
    # instruction inside several bodies and the line preceding retain.
    # Bind each mapping to the exact profiling binary above.
    locations = {}
    if build.startswith("arm64"):
        locations = {
            700650: 700654,
            701114: 701116,
            45667: 45672,
            17372: 17373,
            17376: 17377,
            17388: 17387,
        }
        if build.endswith("-common"):
            locations[62259] = 62281
    symbols = defaultdict(list)
    for row in rows:
        match = re.search(
            r"__cdecl (__pyx_\w+|nvarray_large_buffer_cache::~?\w+)\(", row["function"]
        )
        if match:
            symbols[match[1]].append(row)

    def record(name, line, hit, source="nvarray/_core.cpp"):
        if len(symbols[name]) != 1:
            return None
        row = symbols[name][0]
        if (
            row["generated_source"] == source
            and row["generated_line"] == str(locations.get(line, line))
            and (int(row["calls"]) > 0 if hit else row["calls"] == "0")
        ):
            return row
        return None

    proofs = {}
    for caller, location, wrapper, line, call in mandatory_calls():
        parent = record(caller, location, True)
        target = record(wrapper, line, False)
        if parent and target:
            proofs[target["function"]] = (
                "source expression via caller",
                f"{label} PGO counted {parent['calls']} calls to {caller}. "
                f"The generated body calls this wrapper unconditionally at _core.cpp:{call}.",
            )

    # A hit in either conditional adapter alone would not prove its branch.
    # Each static implementation has just three references in this translation
    # unit (prototype, sole call in the wrapper, definition).
    for name, number, line, slot, entry in (
        ("__setitem__", 23, 45660, "mp_ass_subscript", 700922),
        ("__pow__", 79, 62252, "nb_power", 701114),
    ):
        caller = f"__pyx_{slot}_{MODULE}nvarray"
        wrapper = f"__pyx_pw_{ARRAY}{number}{name}"
        impl = f"__pyx_pf_{ARRAY}{number-1}{name}"
        target = record(wrapper, line, False)
        callee = record(impl, line + 7, True)
        if target and callee and record(caller, entry, True):
            proofs[target["function"]] = (
                "source expression via callee",
                f"{label} PGO hit {caller} and counted {callee['calls']} calls to {impl}. "
                f"Its only call site is in this wrapper at _core.cpp:{line}.",
            )

    if sources.get("tests/test_array.py") == ARRAY_TESTS and all(
        results.get(f"{LENGTH_TEST}[{dtype}]") == "passed"
        for dtype in ("float", "int", "bool")
    ):
        wrapper = record("__pyx_pw_" + ARRAY + "11__len__", 41752, False)
        impl = record("__pyx_pf_" + ARRAY + "10__len__", 41782, False)
        if wrapper and impl:
            for target in (wrapper, impl):
                proofs[target["function"]] = (
                    "tested protocol slot",
                    f"{label} PGO passed all three {LENGTH_TEST} cases asserting len(a) == 4. "
                    "Both length slots select the same wrapper at _core.cpp:701550,701554,701623,701636. "
                    "It calls the implementation at 41748. Both standalone counts remain zero.",
                )

    # The generated unit defines no user-written constructor for this class.
    # Lifetime evidence does not establish a call to the separate constructor.
    prefix = "nvarray_large_buffer_cache::"
    ctor = record(prefix + "nvarray_large_buffer_cache", 0, False, "")
    if ctor and all(
        record(prefix + name, line, True, "")
        for name, line in (
            ("~nvarray_large_buffer_cache", 17372),
            ("take", 17376),
            ("retain", 17388),
        )
    ):
        proofs[ctor["function"]] = (
            "generated runtime",
            "Implicit C++ default constructor for the thread-local cache at _core.cpp:17363-17400. "
            "The only member initializers zero count and bytes. Local PGO hit take, retain and the "
            "destructor. Separate constructor execution is unverified.",
        )
    return proofs


def kernel_proofs(build, binary, path, rows, profile):
    """Verify mandatory source expressions in the profiled native translation unit."""
    if build not in ("amd64-windows", "arm64-windows"):
        return {}
    if binary != BINARIES[build] or not generated_matches(binary, path):
        return {}
    entries = defaultdict(list)
    for row in rows:
        entries[row["function"]].append(row)

    def record(symbol, location):
        records = entries[symbol]
        if len(records) == 1:
            row = records[0]
            if row["generated_source"] == "" and row["generated_line"] == str(location):
                return int(row["calls"])
        return None

    proofs = {}
    if build == "amd64-windows":
        prefix = "bool __cdecl nvarray_vecdot_product_tree"
        args = "(double const *, double const *, __int64, double *)"
        for direction, suffix, location in ((1, "", 15548), (-1, "_reversed", 15608)):
            wrapper = prefix + suffix + args
            callee = prefix + f"_x64<{direction}>" + args
            calls = record(callee, 15480)
            if record(wrapper, location) == 0 and calls and calls > 0:
                proofs[wrapper] = (
                    "source expression via callee",
                    f"Bill native PGO recorded {calls} calls to the direction {direction} "
                    f"specialization. Its only call site is this wrapper at _core.cpp:{location}.",
                )
        return proofs

    bucket = "int __cdecl nvarray_pair_bucket(double const *)"
    sort = (
        "bool __cdecl nvarray_bucket_sort_pairs_impl<double>"
        "(double const *, __int64, __int64, __int64, __int64 *)"
    )
    calls = record(sort, 7221)
    if record(bucket, 7210) == 0 and calls and calls > 0:
        proofs[bucket] = (
            "source expression via caller",
            f"Fred native PGO counted {calls} double pair sort calls. The only caller at "
            "_search.pxi:2781 requires at least 64 rows. The first iteration evaluates "
            "both double buckets at _platform.pxi:5889-5890 before testing their values.",
        )
    invalid = (
        "union __n128 __cdecl nvarray_int_divmod_exceptions(union __n128, union __n128)"
    )
    quotient = (
        "__int64 __cdecl nvarray_int_divmod_loop<1, 0, 0>"
        "(__int64 const *, __int64 const *, __int64 *, __int64 *, __int64, __int64)"
    )
    calls = record(quotient, 9932)
    if record(invalid, 9923) == 0 and calls and calls > 0:
        proofs[invalid] = (
            "source expression via caller",
            f"Fred native PGO counted {calls} non-reflected quotient calls. The sole entry "
            "at _platform.pxi:8471-8474 requires size >= 32. The first four elements "
            "require both exception checks at lines 8432-8433 before a possible break.",
        )
    helper = (
        "union __n128 __cdecl nvarray_remainder_ineligible(union __n128, union __n128)"
    )
    parent = "int __cdecl nvarray_remainder_same_sign(double const *, double const *, double *, __int64)"
    test = "tests/test_perf_kernels.py::test_windows_arm64_contiguous_remainder_matches_scalar_status[normal]"
    # The mode check can return early. The generated unit pairs the evaluation
    # at 12744 with the body counter at 12745 in this exact PGO binary.
    visits = profile["markers"].get(test, {}).get("12745")
    calls = record(parent, 3472)
    if (
        record(helper, 3462) == 0
        and calls
        and calls > 0
        and profile["results"].get(test) == "passed"
        and type(visits) is int
        and visits > 0
    ):
        proofs[helper] = (
            "source expression via caller",
            f"Fred native PGO counted {calls} same-sign remainder calls. {test} recorded "
            f"{visits} iterations at _platform.pxi:2386 after the mode check. Each evaluates "
            "both eligibility expressions at lines 2387-2388.",
        )
    return proofs
