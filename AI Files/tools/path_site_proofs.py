"""Source-bound proofs for sites without a runtime branch counter."""

from hashlib import sha256

# Match the entire source file and an exact passing test. A changed source
# or missing witness leaves the site open for review.
PROOFS = {
    "nvarray/__init__.py/<module>/loop/09841e6901fa593c/1": (
        "04f5968b8be5326e0bcdf43f74268f33e9df3f7513f421bf4d12217599430992",
        "tests/test_metadata_paths.py::test_package_documentation_metadata",
        "The import-time comprehension builds the package documentation mapping. The test checks every callable export and the resulting mapping.",
    ),
    "nvarray/arrays.py/<module>/loop/720fad24f5074300/1": (
        "c9263c43274748ccd6c056959e8b794eb305a5af80d9df9a1eca77bb28a0ba73",
        "tests/test_metadata_paths.py::test_array_documentation_metadata",
        "The import-time comprehension creates four alias entries. The test checks the resulting metadata, including each alias.",
    ),
    "nvarray/_creation.pxi/nvarray_unit_range_prefix/loop/43c93e23c18abf5e/1": (
        "5f394a9fbf0a56d83c7b8dab4bc7ca614285cae82004792e73b53931779b5d5d",
        "tests/test_arange.py::test_arange_stop[float-576-package]",
        "The loop initializes the static constexpr unit-range table. The compiler evaluates the initializer at translation time; the range pilot independently checks the runtime prefix copy.",
    ),
}


def source_proof(root, site, tests):
    proof = PROOFS.get(site["id"])
    if proof is None:
        return ""
    digest, witness, reason = proof
    source = root / site["source"]
    if (
        not source.is_file()
        or sha256(source.read_text().encode()).hexdigest() != digest
    ):
        return ""
    if tests["results"].get(witness) != "passed":
        return ""
    return f"{reason} Witness {witness}"


def _constant_condition(node, constants):
    """Return a proven Boolean value or None for an unknown expression."""
    import ast

    if isinstance(node, ast.Name):
        return constants.get(node.id)
    if isinstance(node, ast.Constant) and type(node.value) is bool:
        return node.value
    if (isinstance(node, ast.Compare) and len(node.ops) == 1
            and isinstance(node.ops[0], (ast.Eq, ast.NotEq))
            and "equal_binary64_width" in constants):
        def operand(expr):
            if (isinstance(expr, ast.Call) and isinstance(expr.func, ast.Name)
                    and expr.func.id == "sizeof" and not expr.keywords
                    and len(expr.args) == 1 and isinstance(expr.args[0], ast.Name)):
                return expr.args[0].id

        if {operand(node.left), operand(node.comparators[0])} == {"double", "uint64_t"}:
            return isinstance(node.ops[0], ast.Eq) == constants["equal_binary64_width"]
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.Not):
        value = _constant_condition(node.operand, constants)
        return None if value is None else not value
    if isinstance(node, ast.BoolOp):
        values = [_constant_condition(value, constants) for value in node.values]
        if isinstance(node.op, ast.And):
            return (
                False
                if False in values
                else True if all(v is True for v in values) else None
            )
        if isinstance(node.op, ast.Or):
            return (
                True
                if True in values
                else False if all(v is False for v in values) else None
            )
    return None


def common_exclusions(root, sources, common):
    """Prove Cython bodies excluded by the verified common-kernel build flag."""
    excluded, _ = constant_guards(root, sources, {"NVARRAY_COMMON_KERNELS": common})
    return excluded


def build_constants(root, sources, markers, common):
    """Read literal flag definitions from locally selected preprocessor branches.

    Only definitions with an observed enclosing branch are eligible. Conflicting,
    nonliteral, redefined or unobserved definitions leave a flag unknown.
    The caller validates the source inventory and binary identity.
    """
    import re
    from collections import defaultdict

    definitions = defaultdict(set)
    uncertain = set()
    branches = defaultdict(list)
    for point in markers:
        if "directive" in point and "last" in point and "selected" in point:
            branches[point["source"]].append(point)
    pattern = re.compile(r"^\s*#\s*(define|undef)\s+(NVARRAY_[A-Z0-9_]+)\b(.*)$")
    for source in sources:
        if not source.endswith((".h", ".cpp", ".pxi", ".pyx")):
            continue
        for number, line in enumerate((root / source).read_text().splitlines(), 1):
            match = pattern.match(line)
            if match is None:
                continue
            directive, name, value = match.groups()
            if directive != "define" or value.strip() not in ("0", "1"):
                uncertain.add(name)
                continue
            containing = [
                p for p in branches[source] if p["line"] < number <= p["last"]
            ]
            if not containing:
                uncertain.add(name)
            elif all(p["selected"] for p in containing):
                definitions[name].add(value.strip() == "1")
    flags = {
        name: next(iter(values))
        for name, values in definitions.items()
        if len(values) == 1 and name not in uncertain
    }
    flags["NVARRAY_COMMON_KERNELS"] = common
    return flags


def constant_guards(root, sources, constants, width_witness=""):
    """Find Cython guards whose truth is fixed by verified build constants.

    Return excluded bodies and always-true outer guards. Unknown expressions
    remain unknown, including Cython-only syntax.
    """
    import ast
    from io import StringIO
    from tokenize import COMMENT, NAME, NL, OP, generate_tokens
    from path_expressions import expression_conditions

    def evaluate(parts):
        used = sorted(set(parts) & constants.keys())
        width = bool(width_witness and "sizeof" in parts)
        if not used and not width:
            return None, ""
        try:
            expression = ast.parse(" ".join(parts), mode="eval").body
        except SyntaxError:
            return None, ""
        facts = constants
        evidence = [f"{name}={int(constants[name])}" for name in used]
        if width:
            facts = dict(constants, equal_binary64_width=True)
            evidence.append(f"equal double and uint64_t widths witnessed by {width_witness}")
        return _constant_condition(expression, facts), ", ".join(evidence)

    excluded = {}
    always_true = {}
    for source in sources:
        if not source.endswith(".pxi"):
            continue
        text = (root / source).read_text()
        if not any(name in text for name in constants) and not (width_witness and "sizeof" in text):
            continue
        # Expression guards share lines with statements and other expressions.
        # Only the condition at this token column receives the proof.
        for condition in expression_conditions(text):
            if not any(name in condition.text for name in constants) and not (
                    width_witness and "sizeof" in condition.text):
                continue
            parts = [t.string for t in generate_tokens(StringIO("(" + condition.text + ")").readline)
                     if t.type not in (COMMENT, NL)]
            value, assignment = evaluate(parts)
            if value is None:
                continue
            key = source, condition.line, condition.column
            reason = (f"{assignment} makes the expression at {source}:{condition.line}, "
                      f"column {condition.column} {str(value).lower()}.")
            if value:
                always_true[key] = reason
            else:
                excluded[key] = (reason, True)
        lines = text.splitlines()
        condition = None
        depth = 0
        for token in generate_tokens(StringIO(text).readline):
            start, indent = token.start
            if (
                condition is None
                and depth == 0
                and token.type == NAME
                and token.string in ("if", "elif")
                and not lines[start - 1][:indent].strip()
            ):
                condition = (start, indent, [])
                continue
            if token.type == OP:
                if token.string == ":" and depth == 0 and condition is not None:
                    first, margin, parts = condition
                    condition = None
                    value, assignment = evaluate(parts)
                    if value is None:
                        continue
                    reason = f"{assignment} makes the guard at {source}:{first} {str(value).lower()}."
                    if value:
                        always_true[source, first] = reason
                        continue
                    # A one-line suite has no nested physical source lines.
                    if lines[start - 1][token.end[1] :].split("#", 1)[0].strip():
                        excluded.setdefault((source, first), (reason, True))
                        continue
                    for line in range(start + 1, len(lines) + 1):
                        raw = lines[line - 1]
                        if (
                            raw.strip()
                            and not raw.lstrip().startswith("#")
                            and len(raw) - len(raw.lstrip()) <= margin
                        ):
                            break
                        excluded[source, line] = (reason, False)
                    excluded.setdefault((source, first), (reason, True))
                    continue
                if token.string in ("(", "[", "{"):
                    depth += 1
                elif token.string in (")", "]", "}"):
                    depth -= 1
            if condition is not None and token.type not in (COMMENT, NL):
                condition[2].append(token.string)
    return excluded, always_true


# These functions reject before entering the reviewed repeated-operand
# implementation when the compile-time reorder capability returns false.
REORDER_SOURCE = "021fe440659460ed9b6d1076c1fab95406cff6fc664502d301e0beb5f994a2fd"
REORDER_GUARDS = {
    "nvarray/_arithmetic_kernels.pxi": (
        "c5e165514e2a5cbfd8b487e52451908ea0d95d080d2b2e31ccea118dcc6ea405",
        "_broadcast_repeated_float_divmod_output",
    ),
    "nvarray/_operator_kernels.pxi": (
        "5551c9d1cf4b032e5d7b1f8dd586bc2298e6985478d756ece40bd5d305d82b66",
        "_packed_repeated_float_broadcast",
    ),
    "nvarray/_binary_math.pxi": (
        "a615bee94da5272e7d80e49455d06fc9e3466ccf9e17e841be13e6ce153c3973",
        "_packed_repeated_float_extreme",
    ),
}


def reorder_exclusions(root, markers):
    """Map unreachable bodies following the proven early returns."""
    platform = root / "nvarray/_platform.pxi"
    text = platform.read_text()
    if sha256(text.encode()).hexdigest() != REORDER_SOURCE:
        return {}
    lines = text.splitlines()
    start = lines.index(
        "    static bool nvarray_can_reorder_float_elements() noexcept {"
    )
    end = next(i for i in range(start + 1, len(lines)) if lines[i] == "    }")
    fallback = next(i + 1 for i in range(start, end) if lines[i].strip() == "#else")
    if lines[fallback].strip() != "return false;" or not any(
        point["source"] == "nvarray/_platform.pxi"
        and point["line"] == fallback
        and point.get("directive") == "else"
        and point.get("selected") is True
        for point in markers
    ):
        return {}
    excluded = {}
    for source, (digest, owner) in REORDER_GUARDS.items():
        text = (root / source).read_text()
        if sha256(text.encode()).hexdigest() != digest:
            continue
        lines = text.splitlines()
        first = next(
            i
            for i, line in enumerate(lines)
            if line.startswith("cdef bint " + owner + "(")
        )
        guard = next(
            i
            for i in range(first, len(lines))
            if lines[i].strip() in (
                "or not nvarray_can_reorder_float_elements()",
                "if a._ndim == 0 or b._ndim == 0 or not nvarray_can_reorder_float_elements():",
            )
        )
        exit_line = guard + (1 if lines[guard].endswith(":") else 2)
        assert lines[exit_line].strip() == "return False"
        reason = (
            f"The locally selected reorder capability at _platform.pxi:{fallback} "
            f"returns false. {owner} returns at {source}:{exit_line + 1} before these bodies."
        )
        for i in range(exit_line + 1, len(lines)):
            if lines[i].strip() and not lines[i].startswith((" ", "#")):
                break
            excluded[source, i + 1] = (reason, False)
    return excluded


BINARY_SOURCE = "a615bee94da5272e7d80e49455d06fc9e3466ccf9e17e841be13e6ce153c3973"
UNARY_CALLERS = {
    "nvarray/_array.pxi": "89117c02dee7c88c8fe7e3fc209609b5d54437d7589ea7ff99aa1413a40444d6",
    "nvarray/_unary_math.pxi": "d9e45e12347ed5a3d7a469564239615facae61b17e8473bbcf54042dd1638828",
}


def binary64_width_witness(root, markers, taken, rejected):
    """Identify a successful size comparison inside this binary."""
    source = "nvarray/_binary_math.pxi"
    path = root / source
    if not path.is_file() or sha256(path.read_text().encode()).hexdigest() != BINARY_SOURCE:
        return ""
    for i, marker in enumerate(markers):
        if (marker["source"] == source and marker["line"] == 444 and marker.get("evaluated")
                and marker["statement"] == "if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):"
                and i not in rejected and i+1 in taken):
            return f"{taken[i+1]} at _binary_math.pxi:444"
    return ""


DIVIDE_SOURCES = {
    "nvarray/_division.pxi": "04ca9dcdc43c717a7ad1f1f808bd0e1000ba070732f30f5064c05e4bba3224e8",
    "nvarray/_indexing_kernels.pxi": "e91129a58dc494c6112d29657f8d1642621d1bbbb8c7d1d0b01f95c8b145f395",
    "nvarray/_operator_kernels.pxi": "5551c9d1cf4b032e5d7b1f8dd586bc2298e6985478d756ece40bd5d305d82b66",
}


def return_guards(root, sources, width_witness=""):
    """Prove paths cut off by unconditional returns in the reviewed source."""
    import re

    def current(source, digest):
        return source in sources and sha256((root / source).read_text().encode()).hexdigest() == digest

    decisions = {}
    source = "nvarray/_division.pxi"
    if all(current(name, digest) for name, digest in DIVIDE_SOURCES.items()):
        decisions[source, 382] = True, "The None case returned at _division.pxi:381."
        decisions[source, 386] = False, (
            "A non-float output has already failed or returned via _output_fallback "
            "at _division.pxi:356 and _operator_kernels.pxi:3087-3096.")
        reason = ("An exact float on the left satisfies _is_scalar_input at "
                  "_indexing_kernels.pxi:1589-1593. With an output, _division.pxi:354-363 "
                  "returns before line 390. Only line 392 could change fast_reverse from false.")
        for number in (390, 479, 519, 555, 569):
            decisions[source, number] = False, reason
        decisions[source, 556] = None, reason

    source = "nvarray/_binary_math.pxi"
    if current(source, BINARY_SOURCE):
        reason = ("The float input branch at _binary_math.pxi:6730 returns at or before "
                  "line 6824, leaving only integer and Boolean inputs in the final clip loop.")
        decisions[source, 6826] = False, reason
        decisions[source, 6832] = True, reason

    if width_witness and current(source, BINARY_SOURCE) and current("nvarray/_platform.pxi", REORDER_SOURCE):
        # The enum at _platform.pxi:13494-13497 defines the three storage
        # kinds. int64_t and uint64_t have the same width on these builds.
        where = ("where returns for Boolean masks with matching kinds at 6001, "
                 "mixed kinds at 6057 and numeric masks with numeric values at 6105. "
                 "Only a numeric mask over Boolean values remains. Width confirmed by "
                 + width_witness)
        decisions[source, 6153] = True, where
        for number in range(6183, 6209):
            decisions[source, number] = None, where

        if not any(re.search(r"\b_math_binary\b", (root / name).read_text())
                   for name in sources if name != source and name.endswith((".pxi", ".pyx", ".pxd", ".h", ".cpp"))):
            binary = ("The only _math_binary callers supply 0-4. Operations 2 and 3 return "
                      "at 1799-1803. For 0, 1 and 4, _broadcast_math_native at 1292-1368 "
                      "always succeeds on this build. Width confirmed by " + width_witness)
            decisions[source, 1826] = True, binary
            for number in range(1830, 1865):
                decisions[source, number] = None, binary

    source = "nvarray/_unary_math.pxi"
    # An additional caller could introduce a new operation even if the
    # callee and the existing wrappers are byte-for-byte unchanged.
    if all(current(name, digest) for name, digest in UNARY_CALLERS.items()) and not any(
        re.search(r"\b_math_unary\b", (root / name).read_text())
        for name in sources if name not in UNARY_CALLERS and name.endswith((".pxi", ".pyx", ".pxd", ".h", ".cpp"))
    ):
        reason = ("Every _math_unary caller supplies 0–7, 9 or 10. Operation 0 returns by "
                  "_unary_math.pxi:1246. The test at 1247 accepts every remaining operation "
                  "and returns by 1297.")
        decisions[source, 1247] = True, reason
        for number in range(1299, 1331):
            decisions[source, number] = None, reason
    return decisions


# An optimized compiler can remove a separate call to an inline intrinsic.
# Only list expressions mandatory for the named specialization. The report
# preserves all of the original symbol counts, including the zeroes.
INLINE_HEADERS = {
    "nvarray/_arm64_libm.h": "1a930e7e7a7dc198826254c5aaba8808d4dc82c1ec84a92fdbd49275f96676cd",
    "nvarray/_windows_trig.h": "3d0e8cd3e132f6c7d1834e8f75d66f660c1a365e66f86209c592b4d972f92764",
    "nvarray/_x64_libm_simd.h": "6053dedbec846adc900ccc623f576cc1a3b90554b5df097b42ee8474a1e4d954",
}
INLINE_CALLS = (
    ("nvarray_arm64_libm::outside_unary<3>", "_arm64_libm.h:193-197",
     ("vreinterpretq_s64_f64", "vbslq_u64")),
    ("nvarray_arm64_libm::asinh_pair", "_arm64_libm.h:180-182", ("vcgeq_f64",)),
    ("nvarray_arm64_libm::scalar_unary_input<3>", "_arm64_libm.h:236-242", ("vcltq_u64",)),
    ("nvarray_arm64_libm::expm1_pair", "_arm64_libm.h:127-145",
     ("vrndaq_f64", "vreinterpretq_u64_s64", "vcvtq_s64_f64")),
    ("nvarray_windows_trig::inverse_sine_pair<1>", "_windows_trig.h:37-42",
     ("vabsq_f64", "vcleq_f64", "vbslq_f64", "vsqrtq_f64")),
    ("nvarray_windows_trig::atan2_pair", "_windows_trig.h:96-109",
     ("vcgtq_f64", "vdivq_f64", "vcltzq_f64", "veorq_u64")),
    ("nvarray_windows_trig::trig_pair<3>", "_windows_trig.h:114-138", ("vtstq_u64", "vfmsq_f64")),
    ("nvarray_windows_trig::run_zero_block<1, 0>", "_windows_trig.h:230-235", ("vceqzq_f64",)),
)


def inline_callers(build, hashes, inventory):
    """Link source expressions to an executed local MSVC specialization."""
    import re

    if build != "amd64-windows" or any(hashes.get(k) != v for k, v in INLINE_HEADERS.items()):
        return {}
    callers = {}
    for parent, location, helpers in INLINE_CALLS:
        # MSVC demangled records include the return type and calling convention.
        pattern = re.compile(r"\b__cdecl " + re.escape(parent) + r"\(")
        rows = [r for r in inventory if pattern.search(r["function"])]
        if len(rows) == 1 and int(rows[0]["calls"]) > 0:
            for helper in helpers:
                callers["nvarray_x64_libm_simd::" + helper] = (
                    f"{parent} has {rows[0]['calls']} local compiler calls. The selected "
                    f"specialization evaluates this expression at {location}. The standalone "
                    "counter remains zero. Instruction selection is unverified."
                )
    return callers
