"""Review zero-hit native function records against source and other builds.

The ledger deliberately retains open instances and distinguishes an exact
symbol hit in another build from a source-proven excluding guard.
Run after refreshing the compiler coverage CSVs.
"""

import argparse
import csv
import io
import json
import runpy
import re
from pathlib import Path
from collections import defaultdict, Counter

from path_native_evidence import checked_exclusions, other_hits, validation_skipped

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument(
    "--check", action="store_true", help="fail on ledger drift or open function records"
)
parser.add_argument("--manifest", type=Path, help="read only the named path coverage run")
args = parser.parse_args()
root = Path(__file__).resolve().parents[1] / "vectorization-audit"
inventories = {}
capabilities = {}
predicate_routes = {}
packed_routes = {}
unary_routes = {}
local_decisions = {}
object_decisions = {}
if args.manifest:
    from path_coverage import (HOSTS, MODES, ROOT, artifact_issues, dispatch_issues, packed_issues,
                               document, read, sha, source_hashes)
    from path_site_proofs import binary_guards, build_constants

    root = args.manifest.resolve().parent
    run = document(args.manifest)
    problems = artifact_issues(run, root)
    if problems:
        raise SystemExit("\n".join(problems))
    current = source_hashes(ROOT)
    from path_build_routes import reviewed
    from path_inventory import sources
    from path_quotient_check import quotient_issues, quotient_proofs
    from path_unary_check import unary_issues, unary_proofs
    from path_rounding_check import rounding_issues, rounding_proofs
    from path_compiler_calls import arithmetic_proofs, avx_callers, selector_proofs
    verified_sources = reviewed(ROOT, {p.relative_to(ROOT).as_posix() for p in sources(ROOT)})
    required_builds = {f"{host}-{mode}" for host in HOSTS for mode in MODES}
    if set(run["profiles"]) != required_builds:
        raise SystemExit("Incomplete path coverage matrix")
    profiles, quarantined = {}, set()
    for key, info in sorted(run["profiles"].items()):
        for file in ("audit-results.json.gz", "native-functions.csv.gz", "path-tests.json.gz"):
            name = f"{key}/{file}"
            if run["files"].get(name) != sha(root / name):
                raise SystemExit(f"Missing or changed {name}")
        record = document(root / key / "audit-results.json.gz")
        if (record["source_hashes"] != current or record["pytest_exit"] or
                record["common_kernels"] != key.endswith("-common") or
                record["build"]["host"].lower() != info["node"].lower()):
            raise SystemExit(f"Stale or mismatched compiler profile {key}")
        build = info["platform"] + ("-common" if record["common_kernels"] else "")
        if build in inventories:
            raise SystemExit(f"Duplicate compiler profile {build}")
        profiles[build] = key
        points = document(root / key / "path-sites.json.gz")
        common = record["common_kernels"]
        flags = build_constants(ROOT, {p["source"] for p in points}, points, common)
        issues, routes, subjects = dispatch_issues(
            document(root / key / "dispatch.json.gz"), record["build"]["sha256"],
            points, common, None if common else document(root / key / "workers.json.gz"))
        if issues:
            raise SystemExit(f"{key} predicate verification failed: {issues[:5]}")
        capabilities[build] = flags
        predicate_routes[build] = routes
        if not common:
            issues, packed_routes[build], _, _ = packed_issues(
                document(root / key / "packed.json.gz"), record["build"]["sha256"], points, flags)
            if issues:
                raise SystemExit(f"{key} packed verification failed: {issues[:5]}")
        unary = "nvarray/_unary_kernels.pxi"
        if current.get(unary) == "ffe2a867265a8a18d0825d913e458b7246f5b12740bbb62f5941ddbb45c6b203":
            positions = {p["line"]: str(i) for i, p in enumerate(points)
                         if p["source"] == unary and not p.get("evaluated")}
            for op, label in ((0, "negative"), (1, "abs"), (3, "positive")):
                for subject in subjects:
                    if not subject["node"].endswith(f"::test_dispatch[sequence-{label}]"):
                        continue
                    marks = subject["markers"]
                    counts = {313: 1, 155: 1, (156 + op): 1, 138: 0, 141: 0, 123: 2, 126: 6}
                    if all(line in positions and marks.get(positions[line], 0) == n
                           for line, n in counts.items()):
                        unary_routes[build, op] = subject["node"]
                        break
        if key.split("-")[0] in ("fred", "bill"):
            compiler = document(root / key / "pgo-audit-results.json.gz")
            if (compiler["source_hashes"] != current or compiler["build"]["sha256"] != info["compiler_binary"]
                    or compiler["build"]["host"].lower() != info["node"].lower()
                    or compiler["common_kernels"] != record["common_kernels"]
                    or compiler["pytest_exit"] != info["compiler_status"]):
                raise SystemExit(f"Stale PGO profile {key}")
            if compiler["pytest_exit"]:
                quarantined.add(build)
        inventories[build] = read(root / key / "native-functions.csv.gz")
        issues, calls = quotient_issues(root / key, info, current, points)
        if issues:
            raise SystemExit(f"{key} quotient verification failed: {issues}")
        issues, row_cases = unary_issues(
            document(root / key / "unary_rows.json.gz"), record["build"]["sha256"], points)
        if issues:
            raise SystemExit(f"{key} unary row verification failed: {issues}")
        issues, round_cases = rounding_issues(root / key, info, current, points)
        if issues:
            raise SystemExit(f"{key} worker verification failed: {issues}")
        if verified_sources:
            local_decisions[build] = checked_exclusions(points, inventories[build])
            if key == "theburrow-native":
                from path_native_evidence import clang_column_exclusions
                local_decisions[build].update(clang_column_exclusions(points, inventories[build]))
            local_decisions[build].update(unary_proofs(key, inventories[build], row_cases))
            local_decisions[build].update(rounding_proofs(key, inventories[build], round_cases))
            if key == "george2-native":
                local_decisions[build].update(selector_proofs(ROOT, points, inventories[build]))
                object_decisions.update(avx_callers(root / key, points, inventories[build], calls))
            if calls:
                local_decisions[build].update(quotient_proofs(key, inventories[build]))
else:
    for path in sorted(root.glob("native-functions-*.csv")):
        inventories[path.stem.removeprefix("native-functions-")] = list(
            csv.DictReader(path.open())
        )
blocked = {name: inventories.pop(name) for name in sorted(quarantined)} if args.manifest else {}
supplemental = {}
llvm_arm64 = root / "windows-arm64-llvm/functions.csv"
if not args.manifest and llvm_arm64.is_file():
    supplemental["arm64-windows-clang"] = list(csv.DictReader(llvm_arm64.open()))
sancov_arm64 = root / "windows-arm64-msvc/sancov-functions.csv"
msvc_arm64_hits = (
    {r["mangled"] for r in csv.DictReader(sancov_arm64.open()) if int(r["calls"])}
    if not args.manifest and sancov_arm64.is_file()
    else set()
)
hits = defaultdict(set)
for build, rows in (inventories | supplemental).items():
    for r in rows:
        if int(r["calls"]):
            hits[r["function"]].add(build)


# Cython's generated internal identifiers uniquely name the fused instance;
# MSVC omits the parameter list in its XML. Simple explicit template
# arguments are likewise stable across demanglers and LP64/LLP64 spelling.
# Keep other symbol families on exact matching.
def semantic_symbol(symbol, build):
    match = re.search(r"((?:__pyx_fuse_[0-9_]+)?__pyx_f_7nvarray_5_core_\w+)", symbol)
    if match:
        return match.group(1)
    match = re.search(r"(nvarray_[\w:]+)<([^<>{}]+)>", symbol)
    if match and "lambda" not in symbol:
        name, args = match.groups()
        args = re.sub(r"\b(?:__int64|long long)\b", "int64", args)
        if "windows" not in build:
            args = re.sub(r"\blong\b", "int64", args)
        args = re.sub(r"\btrue\b", "1", args)
        args = re.sub(r"\bfalse\b", "0", args)
        return name + "<" + re.sub(r"\s+", "", args) + ">"
    return None


semantic_hits = defaultdict(set)
for build, rows in (inventories | supplemental).items():
    for row in rows:
        key = semantic_symbol(row["function"], build)
        if key and int(row["calls"]):
            semantic_hits[key].add(build)


def plain_native_name(symbol):
    # Match a non-template function's qualified name before its parameter list.
    # Exclude overloaded names within each inventory below.
    match = re.search(r"\b(nvarray_\w+(?:::\w+)*)$", symbol.split("(", 1)[0].strip())
    return match.group(1) if match else None


plain_names = defaultdict(lambda: defaultdict(set))
plain_hits = defaultdict(set)
for build, rows in (inventories | supplemental).items():
    for row in rows:
        key = plain_native_name(row["function"])
        if key:
            plain_names[key][build].add(row["function"])
            if int(row["calls"]):
                plain_hits[key].add(build)

# MSVC emits conversion and validation visitors from the same parent
# templates. Check both emitted and called counts on each MSVC build.
# The older profile reports use abbreviated names; pgomgr's detailed
# output contains full demangled signatures with ABI calling conventions.
VISITOR_PATTERN = re.compile(
    r"nvarray_visit_numpy_rows<([^,]+),\s*([01]),\s*(?:class )?<lambda_"
)
PARENT_PATTERN = re.compile(
    r"nvarray_convert_numpy_buffer<([^,]+),\s*([^,]+),\s*([01])>"
)
VISITOR_SOURCE = "4db9bb86ce22de44ea0c575798a8888feb276aabdb90d87d358d78d51f0f618a"
visitor_review_current = not args.manifest or current.get("nvarray/_conversion.pxi") == VISITOR_SOURCE
visitor_counts = {}
for build, rows in inventories.items():
    if "windows" not in build:
        continue
    emitted, called, expected_emitted, expected_called = (Counter() for _ in range(4))
    for row in rows:
        symbol = row["function"]
        hit = int(row["calls"]) > 0
        visitor = VISITOR_PATTERN.search(symbol)
        if visitor:
            key = visitor[1].strip(), visitor[2]
            emitted[key] += 1
            called[key] += hit
        parent = PARENT_PATTERN.search(symbol)
        if parent and "lambda" not in symbol:
            source, target = parent[1].strip(), parent[2].strip()
            key = source, "0" if target == "unsigned char" else "1"
            validation = source, "1"
            expected_emitted[key] += 1
            expected_emitted[validation] += 1
            if hit:
                expected_called[key] += 1
                if target == "__int64" and source in ("double", "float", "unsigned __int64"):
                    expected_called[validation] += 1
        if re.search(r"nvarray_copy_numpy_half<[01]>", symbol) and "lambda" not in symbol:
            key = "unsigned short", "1"
            expected_emitted[key] += 1
            expected_called[key] += hit
    visitor_counts[build] = emitted, called, expected_emitted, expected_called


# Source-derived rules. Other-platform function hits alone do not prove a
# missed branch is inaccessible on the reviewed build.
REVIEWED_ARITHMETIC_SOURCES = {
    "nvarray/_kernels/arithmetic.h": "769c63b1a6b113edea045e8a69d51cff103695390ddefd9546730afefe90a3e0",
    "nvarray/_kernels/arithmetic.cpp": "99aa82c4ef31774efd4ea47a25c6c312e9c7afb8c4b078cbeefa4683344beee1",
    "nvarray/_platform.pxi": "855284519da758d237eb3e5c410caa324b6a017ab4119977938fab61081afdcb",
    "nvarray/_parallel_elementwise.pxi": "282b01e52a6acfeeb05af817e7ff1c6fac6d11c5239d176828bc9e9ccca373bd",
    "nvarray/_arm64_libm.h": "1a930e7e7a7dc198826254c5aaba8808d4dc82c1ec84a92fdbd49275f96676cd",
    "nvarray/_kernels/platform.h": "93f10345f6c2f2b229dc5592b292eddde8348f8ef3c5d0377277a599cb43a9b3",
}
arithmetic_review_current = bool(args.manifest) and all(
    current.get(source) == digest for source, digest in REVIEWED_ARITHMETIC_SOURCES.items()
)
binary_review_current = not args.manifest or (
    arithmetic_review_current and bool(binary_guards(ROOT, current, ""))
)


# These repeated-operand C++ families are reached through the four calls
# in _packed_repeated_float_broadcast. That function rejects the call when
# nvarray_can_reorder_float_elements() is false. The only additional
# dense-column helper caller is compiled under the GCC ARM NEON guard.
# Check the actual selected preprocessor branch of each diagnostic binary.
REPEATED_SOURCE = "6dd5e280489e3946a27190907e73e143b448ef4b5d42e5474a3e1cb5129b042b"
REPEATED_FAMILIES = re.compile(
    r"\bnvarray_(?:repeated_row_arithmetic|repeated_row_loop|repeated_row_dispatch|"
    r"try_dense_column_broadcast|strided_broadcast_compare|strided_repeated_row_arithmetic|"
    r"strided_row_loop|strided_row_dispatch|strided_compare_dispatch|dense_column_rows|"
    r"block_repeated|block_repeated_strided|block_arithmetic|column_compare_checked|"
    r"column_compare_checked_dispatch|column_division_checked|outer_logical|row_arithmetic_value)\b"
)
# The extrema entry has the same reorder guard and its own exclusive
# C++ dispatch family. Check its source hash independently.
EXTREMA_SOURCE = "a4e2fe677ab6d09de451a9bd198d5e23cddf176c9218f40b2f2fcb9cd177737c"
EXTREMA_FAMILIES = re.compile(
    r"\bnvarray_(?:strided_broadcast_extreme|strided_extreme_dispatch|"
    r"strided_extreme_loop|dense_column_extreme|paired_column_extreme|"
    r"packed_row_extreme|stepped_row_extreme(?:_dispatch|_width|_avx2|_sse2|_neon)?)\b"
)
no_reorder = set()
no_reorder_extrema = set()
if arithmetic_review_current and current.get("nvarray/_operator_kernels.pxi") == REPEATED_SOURCE:
    platform_lines = (ROOT / "nvarray/_platform.pxi").read_text().splitlines()
    start = platform_lines.index("    static bool nvarray_can_reorder_float_elements() noexcept {")
    end = next(i for i in range(start + 1, len(platform_lines)) if platform_lines[i] == "    }")
    fallback = next(i + 1 for i in range(start, end) if platform_lines[i].strip() == "#else")
    assert platform_lines[fallback].strip() == "return false;"
    for build, profile in profiles.items():
        if build not in inventories:
            continue
        points = document(root / profile / "path-sites.json.gz")
        if any(point["source"] == "nvarray/_platform.pxi" and point["line"] == fallback
               and point.get("directive") == "else" and point.get("selected") is True
               for point in points):
            if not any(int(row["calls"]) and REPEATED_FAMILIES.search(row["function"])
                       for row in inventories[build]):
                no_reorder.add(build)
            if current.get("nvarray/_binary_math.pxi") == EXTREMA_SOURCE and not any(
                int(row["calls"]) and EXTREMA_FAMILIES.search(row["function"])
                for row in inventories[build]
            ):
                no_reorder_extrema.add(build)


def dispatch_review(build, symbol):
    """Explain compiler misses using independently checked local dispatch evidence."""
    flags = capabilities[build]
    match = re.fullmatch(r"nvarray_parallel::kernel<([0-9]+)>", symbol)
    if match and (witness := packed_routes.get(build, {}).get(int(match[1]))):
        return ("observed in diagnostic",
                f"{profiles[build]}/{witness} verified all chunks, accepted the worker result "
                "and checked the complete destination. The original suite counter remains zero.")
    match = re.fullmatch(r"nvarray_unary_output_rows_(?:op<double,([013])>|loop<double,([013]),0,0,0>)", symbol)
    if match and (witness := unary_routes.get((build, int(match[1] or match[2])))):
        return ("observed in diagnostic",
                f"{profiles[build]}/{witness} took the double switch arm and generic stride loop. "
                "It checked both rows, six writes and the intervening untouched elements.")
    if (re.fullmatch(r"nvarray_paired_compare_block<\d+,1,[234]>", symbol) and
            (flags.get("NVARRAY_ARM_NEON") or flags.get("NVARRAY_MSVC_ARM64"))):
        return ("guard excluded",
                "The scalar-row caller at arithmetic.cpp:706-716 requires count > 4 "
                "on this ARM build, while the fixed width sets count to 2, 3 or 4.")
    if flags.get("NVARRAY_X64_SSE2") and symbol in (
            "nvarray_parallel::scalar_power_terms", "nvarray_parallel::scalar_power_norm_rows"):
        return ("guard excluded",
                "The only job setting scalar_power is excluded by !NVARRAY_X64_SSE2 "
                "at _parallel_elementwise.pxi:860. Both calls require this field at line 512.")
    match = re.fullmatch(r"nvarray_parallel::predicate_kernel<([0-5]),([01])>", symbol)
    if match:
        op, reverse = int(match[1]), match[2] == "1"
        route, witness = predicate_routes[build].get((op, reverse), (None, None))
        if route == "worker":
            return ("observed in diagnostic",
                    f"{profiles[build]}/{witness} verified the result and all worker chunks "
                    "for this operation and direction. The original suite counter remains zero.")
        if route == "avx2 prefix" and reverse and op in (0, 2):
            return ("guard excluded",
                    f"{profiles[build]}/{witness} took AVX2. On this CPU, _platform.pxi:5422-5425 "
                    "returns a positive multiple of 16 for every eligible reversed length "
                    ">= 32768. _predicates.pxi:220-224 returns before parallel dispatch.")

    match = re.match(r"nvarray_block_repeated_strided<([0-3]),", symbol)
    if match and (match[1] != "3" or all(flags.get(name) is False for name in
            ("NVARRAY_X64_SSE2", "NVARRAY_MSVC_ARM64", "NVARRAY_DARWIN_ARM64"))):
        return ("guard excluded",
                "The only call at arithmetic.cpp:700 requires op >= 8 or a platform-enabled "
                "op 3 division. This specialization fails both tests.")
    if symbol.startswith("nvarray_bounded_divmod_block<") and (
            flags.get("NVARRAY_ARM_NEON") or flags.get("NVARRAY_MSVC_ARM64")):
        return ("guard excluded",
                "arithmetic.cpp:1797 selects fused=true. All reductions use the fused "
                "provider before the bounded subtraction branch.")
    if "windows" in build and re.fullmatch(
            r"nvarray_(?:bounded_divmod_block<[01],1,1|(?:fused_divmod|below_divisor)_block<[01],1)>",
            symbol):
        return ("guard excluded",
                "The MSVC probe at arithmetic.cpp:1820-1831 returns false if inexact stays "
                "clear. Only calls with inexact set reach the block dispatch.")
    if re.fullmatch(r"nvarray_arm64_libm::log_pair<[34579]>", symbol):
        return ("guard excluded",
                "_arm64_libm.h:258-264 returns the selected unary provider before log_pair.")
    if "darwin" not in build and re.fullmatch(r"nvarray_arm64_libm::scalar_unary_block<2,[01]>", symbol):
        return ("guard excluded",
                "_arm64_libm.h:238-241 selects exact log2 powers on Apple only. "
                "All other op 2 masks are zero at the sole call in run_unary.")

    if flags.get("NVARRAY_X64_SSE2") is False:
        if (symbol == "nvarray_cast_int64_prefix" and visitor_review_current and
                current.get("nvarray/_array.pxi") ==
                "e8c9435a033fbd40cd52f7ec373102fa716a56a9e12fd4228252d663a1cacb3e"):
            return ("platform dispatch",
                    "Both _array.pxi:1458,1470 and _conversion.pxi:307 require NVARRAY_X64_SSE2.")
        if symbol == "nvarray_disjoint_int_extreme_x64" and current.get("nvarray/_binary_math.pxi") == EXTREMA_SOURCE:
            return ("platform dispatch", "_binary_math.pxi:1640 requires NVARRAY_X64_SSE2.")
    if (symbol == "nvarray_vector_atan2_scalar" and current.get("nvarray/_binary_math.pxi") == EXTREMA_SOURCE
            and flags.get("NVARRAY_MSVC_ARM64") is False and flags.get("NVARRAY_MSVC_X64") is False):
        return ("platform dispatch", "_binary_math.pxi:2228 requires MSVC ARM64 or MSVC x64.")


if arithmetic_review_current:
    for build, rows in inventories.items():
        for row in rows:
            if not int(row["calls"]):
                continue
            name = row["function"]
            symbol = semantic_symbol(name, build) or plain_native_name(name)
            result = dispatch_review(build, symbol) if symbol else None
            if result and result[0] in ("guard excluded", "platform dispatch"):
                raise SystemExit(f"{build} compiler hit contradicts dispatch proof for {symbol}")


inline_witnesses = {}
process_proofs = {}
slot_witnesses = {}
if args.manifest:
    from path_site_proofs import inline_callers, packed_process_proofs
    from path_cython_slots import slot_proofs, kernel_proofs

    for local_build, rows in inventories.items():
        key = profiles[local_build]
        if key.startswith(("bill-", "fred-")):
            profile = document(root/key/"pgo-path-tests.json.gz")
            binary = run["profiles"][key]["compiler_binary"]
            generated = root/key/"pgo-generated.cpp.gz"
            slot_witnesses[local_build] = slot_proofs(
                local_build, binary, generated, rows, current, profile["results"])
            if verified_sources and local_build not in quarantined:
                local_decisions[local_build].update(
                    kernel_proofs(local_build, binary, generated, rows, profile))
                local_decisions[local_build].update(arithmetic_proofs(
                    local_build, run["profiles"][key], root / key, rows, profile,
                    document(root / key / "path-sites.json.gz")))
            del profile
        inline_witnesses[local_build] = inline_callers(local_build, current, rows)
        process_proofs[local_build] = packed_process_proofs(
            local_build, current, capabilities[local_build], rows, packed_routes.get(local_build, {})
        )


def review(build, r):
    name, source = r["function"], r["source"]
    if proof := object_decisions.get(id(r)):
        return proof
    if proof := local_decisions.get(build, {}).get(name):
        return proof
    if proof := slot_witnesses.get(build, {}).get(name):
        return proof
    if proof := process_proofs.get(build, {}).get(name):
        return proof
    caller = inline_witnesses.get(build, {}).get(plain_native_name(name))
    if caller:
        return "source expression via caller", caller
    if arithmetic_review_current:
        symbol = semantic_symbol(name, build) or plain_native_name(name)
        if symbol and (result := dispatch_review(build, symbol)):
            return result
    if build in no_reorder and REPEATED_FAMILIES.search(name):
        return ("guard excluded",
                "The locally selected nvarray_can_reorder_float_elements branch returns false. "
                "The sole repeated-operand dispatch rejects this input before entering the C++ providers. "
                "The additional GCC ARM NEON dense-column caller is excluded on this build.")
    if build in no_reorder_extrema and EXTREMA_FAMILIES.search(name):
        return ("guard excluded",
                "The locally selected reorder capability returns false. "
                "The sole _packed_repeated_float_extreme dispatch rejects before entering the C++ extrema provider.")
    # The manifest has already checked the exact source hashes. The
    # ordinary template branches can emit unused specializations at -O1.
    if arithmetic_review_current and build in ("aarch64-linux", "arm64-darwin"):
        match = re.search(r"nvarray_ordered_arithmetic_(?:pair|packed)<(\d+)", name)
        if match and int(match[1]) > 3:
            return ("guard excluded",
                    "The platform dispatcher selects operations 0 through 3. "
                    "The parallel kernel's arithmetic branch selects only those "
                    "operations and maps square to multiply (2).")
        match = re.search(r"nvarray_double_compare_loop_neon<(\d+)>", name)
        if match and not 8 <= int(match[1]) <= 13:
            return ("guard excluded",
                    "Both the platform comparison switch and the parallel "
                    "comparison branch select only operation codes 8 through 13.")
        match = re.search(r"nvarray_quiet_predicate_compare<(\d+),", name)
        if match and int(match[1]) not in (0, 1):
            return ("guard excluded",
                    "The sole caller in nvarray_float_predicate_neon requires op 0 or 1.")
        # The 16-byte store lambda belongs to sign, finite and NaN/inf
        # branches. Signed-infinity predicates use the separate 8-byte store.
        if re.search(r"nvarray_float_predicate_neon<[45], (?:false|true)>.*(?:__Uint8x16_t|__simd128_uint8_t)", name) and "lambda" in name:
            return ("guard excluded",
                    "All store_16 call sites require operation 0, 1, 2 or 3. "
                    "Operations 4 and 5 use nvarray_store_bool_masks in the 8-element loop.")
        if re.search(r"nvarray_arm64_libm::log_pair<[34579]>", name):
            return ("guard excluded",
                    "unary_pair returns the exp, log1p, expm1, sinh or asinh "
                    "provider before the log_pair call for these operations.")
    if arithmetic_review_current and build == "aarch64-linux" and source == "nvarray/_kernels/arithmetic.cpp":
        if re.search(r"nvarray_paired_compare_block<(?:20|21|22), true, [234]>", name):
            return ("guard excluded",
                    "The GCC ARM64 scalar-row caller requires count > 4 and op < 20.")
        match = re.search(r"nvarray_dense_column_rows<([234]), true, .*?\{lambda\(double, double\)#1\}", name)
        if match:
            return ("guard excluded",
                    "The first nvarray_strided_row_loop lambda selects the true "
                    "dense-column provider on GCC ARM64 only at count >= 8. "
                    "This fixed width is 2, 3 or 4. The outer broadcast has a separate lambda.")
        if re.search(r"nvarray_dense_column_rows<0, true, unsigned char, nvarray_strided_row_loop<0, (?:8|9|10|11|12|13),", name) and "{lambda(double, double)#1}" in name:
            return ("guard excluded",
                    "The GCC ARM64 comparison branch returns through "
                    "nvarray_paired_compare_block when count > 4. The following "
                    "true dense-column branch requires count >= 8.")
    if arithmetic_review_current and build == "amd64-windows" and re.search(
            r"nvarray_paired_compare_block<\d+, 1, [234]>", name):
        return ("guard excluded",
                "The MSVC scalar-row caller requires count > 4. "
                "The fixed width is 2, 3 or 4 and determines count.")
    if arithmetic_review_current and build in ("x86_64-linux", "amd64-windows") and re.search(
            r"nvarray_stepped_row_extreme_avx2<\d+, (?:true|false|0|1), -?1, [234]>", name):
        return ("guard excluded",
                "The caller requires columns >= 5 and the fixed-width dispatch "
                "selects this specialization only at columns 2, 3 or 4.")
    if build == "arm64-windows" and "mangled" in r and r["mangled"] in msvc_arm64_hits:
        return (
            "executed in native build",
            "The identical MSVC ARM64 mangled symbol has a nonzero compiler-inserted sanitizer edge counter in the separate final-source full suite.",
        )
    if "windows" in build and "static_instructions" in r:
        if int(r["static_instructions"]) == 0:
            return (
                "compiler omitted",
                "MSVC PGO reports zero static instructions for this record. No separate executable function body is represented in this profile.",
            )
        if (
            re.search(r"__cdecl (?:std::|__Pyx_|_Py)", name)
            or (name.startswith("??$") and "@std@@" in name)
            or re.search(
                r"::(?:~?(?:PowerLogCache|nvarray_assignment_cast|Job|nvarray_storage_pin|nvarray_vector_math_scope))\(void\)",
                name,
            )
            or (re.search(r"<lambda_[^>]+>::<lambda_[^>]+>\(", name) and "nvarray_parallel::Team" in name)
        ):
            return (
                "generated runtime",
                "Compiler-generated Cython or C++ standard-library helper instantiated with an nvarray type. Retained in the inventory outside the vector kernel families.",
            )
    if visitor_review_current and validation_skipped(build, name):
        return (
            "guard excluded",
            "_conversion.pxi:410-420 invokes the first (validation) visitor only for floating or uint64 inputs converting to int64. The conversion visitor is a separate lambda.",
        )
    if build in visitor_counts and visitor_review_current:
        visitor = VISITOR_PATTERN.search(name)
        if visitor:
            key = visitor[1].strip(), visitor[2]
            emitted, called, expected_emitted, expected_called = visitor_counts[build]
            if emitted[key] == expected_emitted[key] and called[key] == expected_called[key]:
                return (
                    "guard excluded",
                    f"_conversion.pxi:410-428,454: group {key} has {emitted[key]} emitted visitors and {called[key]} executed, exactly matching conversion and validation parent dispatch.",
                )
            return (
                "open",
                "MSVC visitor counts do not reconcile with parent template dispatch; inspect PDB call attribution.",
            )
    if build == "arm64-windows" and "static_instructions" in r:
        match = re.search(r"nvarray_double_compare_loop_neon<(\d+)>", name)
        if match and not 8 <= int(match[1]) <= 13:
            return (
                "guard excluded",
                "_platform.pxi:1329-1334 dispatches only comparison operations 8 through 13.",
            )
        match = re.search(r"nvarray_parallel::arithmetic_pair<(\d+)>", name)
        if match and int(match[1]) > 3:
            return (
                "guard excluded",
                "_parallel_elementwise.pxi:88-102 selects arithmetic_pair only for operations 0 through 3; square uses multiply (2).",
            )
        if re.search(r"nvarray_arm64_libm::log_pair<[34579]>", name):
            return (
                "guard excluded",
                "_arm64_libm.h:258-264 returns the exp, log1p, expm1, sinh or asinh provider before log_pair for these operations.",
            )
        if "nvarray_arm64_libm::scalar_unary_block<2, 1>" in name:
            return (
                "guard excluded",
                "_arm64_libm.h:238-245 selects scalar fallback for exact binary powers of log2 on Apple only; on Windows the op 2 scalar-input mask is always zero.",
            )
        if "nvarray_load_where_pair<0>" in name:
            return (
                "guard excluded",
                "_platform.pxi:10685 uses a preloaded scalar pair for RightStep == 0, so nvarray_load_where_pair<0> is not called.",
            )
        if binary_review_current and "nvarray_add_contiguous_edges" in name:
            return (
                "platform dispatch",
                "_binary_math.pxi:4233-4234 and 4607 via 4714-4718 require x64 SSE2.",
            )
    if (
        re.search(r"__pyx_(?:tp_|sq_|specialmethod_|gb_|unpickle_)", name)
        or "__reduce_cython__" in name
        or "__setstate_cython__" in name
        or "__pyx_unpickle_" in name
        or "__defaults__" in name
        or "CYTHON_UNUSED_VAR" in name
        or "QArrayIterator_1__init__" in name
        or "QArrayIterator___init__" in name
    ):
        return (
            "generated runtime",
            "Cython object lifecycle, protocol adapter, pickle/default wrapper or generator machinery. Outside the vector kernel inventory; retain the zero record.",
        )
    if "_typed_buffer_layout_without_strides" in name:
        return (
            "guard excluded",
            "_conversion.pxi requests PyBUF_FULL[_RO]; a compliant multidimensional strided exporter provides strides. Null-stride fallback remains defensive.",
        )
    if (
        "nvarray_convert_numpy" in name
        or "nvarray_load_numpy_word" in name
        or "nvarray_visit_numpy_rows" in name
    ):
        if re.search(
            r"nvarray_convert_numpy_(?:row|buffer)<(?:double,\s*double|(?:long(?: long)?|__int64),\s*(?:long(?: long)?|__int64|unsigned char)),\s*(?:false|0)[,>]",
            name,
        ):
            return (
                "guard excluded",
                "_copy_numpy_data uses native payload copies for identical native float64/int64; typed buffer astype handles native int64 to bool. _conversion.pxi:678.",
            )
        if re.search(
            r"nvarray_convert_numpy_(?:row|buffer|endian)<(?:signed char|unsigned char),[^,>]+,\s*(?:true|1)[,>]",
            name,
        ) or re.search(
            r"nvarray_load_numpy_word<(?:signed char|unsigned char),\s*(?:true|1)>",
            name,
        ):
            return (
                "guard excluded",
                "_conversion.pxi:437 only calls swapped conversion if sizeof(Source)>1.",
            )
        if re.search(
            r"nvarray_convert_numpy_row<[^,]+,\s*unsigned char,\s*(?:true|false|0|1),\s*-1>",
            name,
        ):
            return (
                "guard excluded",
                "_conversion.pxi:427 dispatches negative strides to the generic stride template for Boolean targets.",
            )
        if re.search(
            r"nvarray_(?:visit_numpy_rows|convert_numpy_buffer).*(?:nvarray_convert_numpy_buffer<)(?:double,\s*double|long,\s*(?:long|unsigned char)),\s*false>",
            name,
        ):
            return (
                "guard excluded",
                "_copy_numpy_data bypasses these same native representation / native int-to-bool conversion templates.",
            )
    if "nvarray_unary_output_rows" in name or "nvarray_output_unary_value" in name:
        if (
            re.search(r"<double,\s*2[,>]|<unsigned char,\s*[03][,>]", name)
            or ("nvarray_output_unary_value<2>" in name and name.startswith("double "))
            or (
                re.search(r"nvarray_output_unary_value<[03]>", name)
                and name.startswith("unsigned char ")
            )
        ):
            return (
                "guard excluded",
                "_unary_kernels.pxi typed output loop emits all op/type combinations; float invert and Boolean negative/positive are rejected by public unary dispatch.",
            )
    if "_floor_ceil" in name and ("fuse_1" in name or "fuse_2" in name):
        return (
            "guard excluded",
            "floor/ceil nonfloat public dispatch returns array(value); direct float output requires FLOAT. _unary_math.pxi:2004,2039.",
        )
    if (
        "nvarray_cumulative_transposed<unsigned char, unsigned char" in name
        or "nvarray_cumulative_transposed<unsigned char,unsigned char" in name
    ):
        return (
            "guard excluded",
            "_cumulative group_slices requires kind != BOOL in _shape.pxi:1070.",
        )
    if "nvarray_count_adjacent_truth" in name and "unsigned char" in name:
        return (
            "guard excluded",
            "Boolean count_nonzero takes sum for nontrivial axes; any uses the any_value path which rejects this counting kernel. _search.pxi.",
        )
    if "nvarray_directed_round_" in name and re.search(r"<10,\s*1>", name):
        return (
            "guard excluded",
            "Forward truncation uses separate contiguous truncation helper; directed-round op 10 reached for reversed spans. _unary_math.pxi, _platform.pxi:3303.",
        )
    if "nvarray_norm_guard_loop<true>" in name and build == "aarch64-linux":
        return (
            "guard excluded",
            "Little-endian native ARM norm abs/square uses normal_bound or abs_sum_bound; alternate template only on other builds. _platform.pxi:2390.",
        )
    if "nvarray_common_commutative" in name and "common" not in build:
        return (
            "platform dispatch",
            "_platform.pxi and _operator_kernels.pxi shared paired-NaN correction is common-build only.",
        )
    if "nvarray_ordered_x64_arithmetic" in name and (build != "x86_64-linux"):
        return (
            "platform dispatch",
            "_platform.pxi ordered arithmetic uses the native x64 GCC/Clang instruction path.",
        )
    if "_ordered_float_without_nan" in name and "windows" not in build:
        return (
            "platform dispatch",
            "_search.pxi:1638 ordered-native shortcut is Windows-only.",
        )
    if "nvarray_reversed_finite_predicate" in name and "common" not in build:
        return (
            "platform dispatch",
            "_predicates.pxi:209 uses this helper only in the common build.",
        )
    if "nvarray_reversed_isnan_zero_prefix" in name and build in {
        "aarch64-linux",
        "arm64-darwin",
    }:
        return (
            "platform dispatch",
            "_predicates.pxi:211 selects native ARM reversed predicate before the non-ARM fallback.",
        )
    if ("nvarray_quiet_scalar_common_prefix" in name and arithmetic_review_current
            and any(capabilities[build].get(flag) for flag in
                    ("NVARRAY_ARM_NEON", "NVARRAY_MSVC_ARM64", "NVARRAY_X64_SSE2"))):
        return (
            "platform dispatch",
            "_platform.pxi:13873-13877 compiles only a return of -1 on this build. "
            "The calls at _binary_math.pxi:142 and 146 cannot enter the common prefix.",
        )
    if re.search(
        r"nvarray_numpy_fits_int64<(?:signed char|unsigned char|short|unsigned short|int|unsigned int|__int64|long(?: long)?),",
        name,
    ):
        return (
            "guard excluded",
            "_conversion.pxi:412 invokes validation only for floating sources or uint64 when destination is int64.",
        )
    if re.search(
        r"nvarray_search_(?:ordered_block|is_ordered)<double,\s*(?:long(?: long)?|__int64|unsigned char)",
        name,
    ) or re.search(
        r"nvarray_search_ordered_block<double,\s*double,\s*(?:long(?: long)?|__int64|unsigned char)",
        name,
    ):
        return (
            "guard excluded",
            "_kernels/search.cpp:91-100 permits grouped float search only when both source and query are double; generated mixed-type ordered templates are unreachable.",
        )
    if re.search(r"nvarray_predicate_stride_two<[345]>", name):
        return "guard excluded", "_predicates.pxi:62 dispatch requires op <= 2."
    if re.search(r"nvarray_arm64_libm::scalar_unary_block<[01],", name):
        return (
            "guard excluded",
            "_arm64_libm.h:241 makes the scalar-lane guard identically false for log/log10.",
        )
    if "nvarray_ordered_common_tail" in name and build != "aarch64-linux":
        return (
            "platform dispatch",
            "_platform.pxi common GCC AArch64-only ordered-tail guard.",
        )
    if "nvarray_logical_xor_scalar_neon" in name and build != "arm64-windows":
        return (
            "platform dispatch",
            "_platform.pxi:7023 MSVC ARM64-only scalar logical XOR.",
        )
    if "nvarray_remainder_same_sign" in name and build != "arm64-windows":
        return (
            "platform dispatch",
            "_platform.pxi:2417 MSVC ARM64-only remainder provider.",
        )
    if "nvarray_vecdot_product_tree_reversed" in name and build != "amd64-windows":
        return (
            "platform dispatch",
            "_predicates.pxi:1696 and _platform.pxi:14557 MSVC x64-only reversed product tree.",
        )
    if binary_review_current and build == "amd64-windows":
        for symbol, proof in {
            "_direct_float_vector_extreme": "_binary_math.pxi:2034 and 2067 require ARM64 kernels.",
            "_direct_packed_add_output": "_binary_math.pxi:4693 requires ARM NEON.",
            "_direct_float_vector_arithmetic": "_binary_math.pxi:4724, 4783 and 4838 require ARM64 kernels.",
            "_direct_short_float_power": "_binary_math.pxi:5119 requires ARM64 or x64 libmvec (glibc in _platform.pxi:1640-1648).",
            "nvarray_owned_integer_binary_loop<15>": "_binary_dispatch.pxi:660-663 routes bitwise operations to SSE2.",
            "nvarray_owned_integer_binary_loop<6>": "_binary_dispatch.pxi:660-663 routes bitwise operations to SSE2.",
            "nvarray_owned_integer_binary_loop<7>": "_binary_dispatch.pxi:660-663 routes bitwise operations to SSE2.",
            "nvarray_packed_arithmetic_flags": "_binary_dispatch.pxi:16 and _binary_math.pxi:4157, 4214 and 4693 require ARM NEON.",
        }.items():
            if symbol in name:
                return "platform dispatch", proof
    if "amd64-windows" == build:
        for symbol, proof in {
            "nvarray_common_packed_divide": "_platform.pxi common GCC AArch64-only packed division guard",
            "nvarray_scale_float_status": "_unary_math.pxi:2204 ARM64 scale status guard",
            "nvarray_gather_bool_mask": "_indexing_kernels.pxi:922 ARM64 gather dispatch calls this helper",
            "nvarray_contiguous_float_extreme": "_reductions.pxi:1238 requires extreme_status==0 and n>=64; native x64 SSE2 extrema returns 1 or 2 for all n>=8",
            "nvarray_nan_free_exponent_prefix": "_platform.pxi:1107 is disabled on MSVC; the contiguous extrema fallback is also bypassed by native SSE2",
            "nvarray_pack_short_bool_mask_neon": "_platform.pxi:10985 native ARM64 mask pack guard",
            "nvarray_truncate_to_int_neon": "_platform.pxi:281 native ARM64 truncation guard",
            "nvarray_norm_guard_neon": "_platform.pxi:2264 native ARM64 norm guard",
            "nvarray_int64_pair_period": "_platform.pxi:4567 ARM64 or glibc libmvec guard",
            "nvarray_small_float_arithmetic_domain": "_platform.pxi:4728 ARM64 small-vector guard",
            "nvarray_small_float_power_domain": "_platform.pxi:4775 ARM64 or glibc libmvec guard",
            "nvarray_int64_compare_reversed": "_platform.pxi:5634 ARM64 comparison guard",
            "nvarray_copy_check_nan": "_platform.pxi:6564 ARM NEON guard",
            "nvarray_int64_true_divide_neon": "_platform.pxi:8583 ARM64 division guard",
            "nvarray_add_quiet_neon": "_platform.pxi GCC ARM64 addition guard",
            "nvarray_positive_normal": "_platform.pxi:9333 ARM NEON guard",
            "nvarray_concatenate_reversed_3_2": "_platform.pxi ARM64 reversed assembly guard",
            "nvarray_gather_short_reversed_mask_neon": "_platform.pxi:11028 ARM64 mask gather guard",
            "nvarray_scatter_mask_short_native": "_platform.pxi:11037 ARM64 mask scatter guard",
            "nvarray_bounded_array_remainder": "_platform.pxi Darwin or glibc vector library guard",
            "nvarray_mixed_ge_three_rows": "_platform.pxi ARM64 mixed row guard",
            "nvarray_darwin_remainder_columns": "_arithmetic_kernels.pxi:326 Darwin ARM64 guard",
            "_gather_bool_mask_neon": "_indexing_kernels.pxi:922 ARM native gather guard",
            "_scatter_short_exact_mask": "_array.pxi:998 ARM64 mask scatter guard",
            "_fresh_directed_rounding": "_unary_math.pxi:2029 ARM64 directed rounding guard",
            "nvarray_reversed_float_predicate": "_predicates.pxi:211 ARM64 reversed predicate guard",
            "nvarray_glibc_libm_small": "_platform.pxi:3932 glibc AArch64 2.39 guard",
            "nvarray_common_fextreme": "_platform.pxi:12033 common AArch64 guard",
            "nvarray_norm_abs_sum_neon": "_platform.pxi:2386 native ARM64 guard",
        }.items():
            if symbol in name:
                return "platform dispatch", proof
    if build == "arm64-darwin":
        if re.search(
            r"nvarray_arm64_libm::(?:run_unary|scalar_unary_block)<[012],\s*true>", name
        ):
            return (
                "guard excluded",
                "_unary_math.pxi:298-299 calls reversed vector libm on Darwin only for op 3 through 9. Reversed log/log10/log2 use existing scalar traversal.",
            )
        if "apple_sparse_unary<-1, true>" in name:
            return (
                "guard excluded",
                "_platform.pxi:2039 selects Positive=true only for log/log10/log2; _unary_math.pxi:298-299 excludes these op codes from Darwin reversed vector libm.",
            )
        if "nvarray_cast_int64_prefix" in name:
            return (
                "platform dispatch",
                "_platform.pxi:5579 requires x64 AVX2 variable-shift kernel support.",
            )
        if binary_review_current and "nvarray_vector_atan2_scalar" in name:
            return (
                "platform dispatch",
                "_binary_math.pxi:2228 calls the scalar atan2 vector helper only on MSVC ARM64/x64.",
            )
    if build == "arm64-darwin" and "nvarray_disjoint_int_extreme_x64" in name:
        return (
            "platform dispatch",
            "_platform.pxi:6707 x64-only disjoint integer extrema kernel.",
        )
    if "power_cached_pair" in name and build in {
        "x86_64-linux",
        "amd64-windows",
        "arm64-darwin",
    }:
        return (
            "platform dispatch",
            "_platform.pxi:4819 passes a verified base period only for NVARRAY_ARM64_LIBM. The libmvec, Darwin, and MSVC x64 branches call power with its default zero period.",
        )
    if alternatives := other_hits(hits, name, build):
        return (
            "executed in other build",
            ", ".join(sorted(alternatives))
            + "; identical recorded symbol has a hit. Review local dispatch before claiming exclusion.",
        )
    key = semantic_symbol(name, build)
    alternatives = other_hits(semantic_hits, key, build)
    if alternatives:
        return (
            "executed in other build",
            ", ".join(sorted(alternatives))
            + "; same Cython identifier or explicit template instantiation after ABI/demangler normalization. Local guard still needs review.",
        )
    if "windows" in build:
        key = plain_native_name(name)
        if key and all(len(names) == 1 for names in plain_names[key].values()):
            alternatives = other_hits(plain_hits, key, build)
            if alternatives:
                return (
                    "executed in other build",
                    ", ".join(sorted(alternatives))
                    + "; matching unique non-template native function name. Local dispatch still needs review.",
                )
    return (
        "open",
        "No executed matching symbol or proven excluding guard; needs local source/dispatch review.",
    )


fields = ["build", "source", "line", "function", "status", "reason", "other_build_hits"]
counts = Counter()
with io.StringIO(newline="") as f:
    w = csv.DictWriter(f, fields, lineterminator="\n")
    w.writeheader()
    for build, rows in blocked.items():
        for row in rows:
            counts[build, "quarantined"] += 1
            w.writerow(dict(build=build, source=row["source"], line=row["line"],
                            function=row["function"], status="quarantined",
                            reason="Separate PGO binary failed numerical tests. See the failure list."))
    for build, rows in inventories.items():
        for row in rows:
            if not int(row["calls"]):
                status, reason = review(build, row)
                counts[build, status] += 1
                name = row["function"]
                peers = other_hits(hits, name, build) | other_hits(
                    semantic_hits, semantic_symbol(name, build), build
                )
                if status == "executed in other build" and not peers:
                    peers = other_hits(plain_hits, plain_native_name(name), build)
                    if not peers:
                        raise ValueError(f"No matching compiler hit for {build} {name}")
                w.writerow(
                    dict(
                        build=build,
                        source=row["source"],
                        line=row["line"],
                        function=row["function"],
                        status=status,
                        reason=reason,
                        other_build_hits=", ".join(sorted(peers)),
                    )
                )
    ledger = f.getvalue()
path = root / "native-function-review.csv"
if args.check:
    if not path.is_file() or path.read_text().replace("\r\n", "\n") != ledger.replace(
        "\r\n", "\n"
    ):
        raise SystemExit("Native function review ledger needs regeneration")
else:
    path.write_text(ledger)
for (build, status), count in sorted(counts.items()):
    print(build, status, count)
if args.check and args.manifest:
    required = set((root.parent / "required-audit-cases.txt").read_text().splitlines())
    for build, key in profiles.items():
        results = document(root / key / "path-tests.json.gz")["results"]
        missing = required - set(results)
        if missing:
            raise SystemExit(f"{build} missing required tests: {sorted(missing)}")
        print(build, sum(results[node] != "passed" for node in required), "required tests without passes")
    if blocked or any(status in ("open", "executed in other build") for _, status in counts):
        raise SystemExit("Native function review has unresolved records")
elif args.check:
    audit_tool = Path(__file__).with_name("vectorization_audit.py")
    checkout = root.parents[1]
    current_hashes = runpy.run_path(str(audit_tool))["source_hashes"](checkout)
    stale = False
    evidence_files = {
        build: (
            root / "audit-results.json"
            if build == "aarch64-linux"
            else root / f"audit-results-{build}.json"
        )
        for build in inventories
    }
    if not args.manifest and llvm_arm64.is_file():
        evidence_files["arm64-windows-clang"] = llvm_arm64.with_name("audit-results.json")
    if not args.manifest and sancov_arm64.is_file():
        evidence_files["arm64-windows-sancov"] = sancov_arm64.with_name("sancov-audit-results.json")
        evidence_files["arm64-windows-sancov-noinline"] = sancov_arm64.with_name("sancov-noinline-audit-results.json")
    for build, evidence in evidence_files.items():
        if not evidence.is_file():
            print(build, "missing source-hash evidence")
            stale = True
            continue
        result = json.loads(evidence.read_text())
        if result["pytest_exit"]:
            print(build, "profile has failing tests")
            stale = True
        saved = result["source_hashes"]
        changed = {
            name
            for name in saved.keys() | current_hashes.keys()
            if saved.get(name) != current_hashes.get(name)
        }
        if changed:
            stale = True
            print(
                build,
                "source/test changes require a refreshed profile:",
                ", ".join(sorted(changed)),
            )
    if stale:
        raise SystemExit("Native function review has stale compiler profiles")
    required_path = root / "required-audit-cases.txt"
    if not required_path.is_file():
        raise SystemExit("Required audit test manifest is missing")
    required = set(required_path.read_text().splitlines())
    groups = set()
    for path in (root / "test-groups").glob("*.txt"):
        groups.update(
            line
            for line in path.read_text().splitlines()
            if line.startswith("tests/test_vectorization_audit.py::")
        )
    missing = required - groups
    if missing:
        raise SystemExit(
            f"Missing required audit tests from group evidence: {sorted(missing)}"
        )
    if any(status in ("open", "executed in other build") for _, status in counts):
        raise SystemExit("Native function review has unresolved records")
