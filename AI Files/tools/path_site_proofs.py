"""Source-bound proofs for sites without a runtime branch counter."""

from hashlib import sha256

# Match the entire source file and an exact passing test. A changed source
# or missing witness leaves the site open for review.
PROOFS = {
    "nvarray/__init__.py/<module>/loop/09841e6901fa593c/1": (
        "e0e3be23bd0a0097bbee8f66dc24a7137031733451d0e852a15273e9b0786a1a",
        "tests/test_metadata_paths.py::test_package_documentation_metadata",
        "The import-time comprehension builds the package documentation mapping. The test checks every callable export and the resulting mapping.",
    ),
    "nvarray/arrays.py/<module>/loop/720fad24f5074300/1": (
        "c9263c43274748ccd6c056959e8b794eb305a5af80d9df9a1eca77bb28a0ba73",
        "tests/test_metadata_paths.py::test_array_documentation_metadata",
        "The import-time comprehension creates four alias entries. The test checks the resulting metadata, including each alias.",
    ),
    "nvarray/_creation.pxi/nvarray_unit_range_prefix/loop/43c93e23c18abf5e/1": (
        "0133358ad6dc142698b6ff74735ea1dc76b58f87da06e06732feadcd8f91d969",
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
    from tokenize import COMMENT, DEDENT, ENDMARKER, INDENT, NAME, NEWLINE, NL, OP, generate_tokens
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
        statements = []
        first_token = True
        for token in generate_tokens(StringIO(text).readline):
            start, indent = token.start
            logical_start = first_token
            if token.type == NEWLINE:
                first_token = True
            elif first_token and token.type not in (INDENT, DEDENT, NL, COMMENT, ENDMARKER):
                # Use logical lines so a continuation, string or comment cannot
                # impersonate a sibling branch or end an excluded suite.
                margin = len(token.line[:indent].expandtabs())
                statements.append((start, margin, token.string))
                first_token = False
            if (
                condition is None
                and logical_start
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

        # A constant-true if or elif prevents all subsequent arms of the
        # same chain from running. Stop at the first unrelated statement.
        statements.append((len(lines) + 1, -1, ""))
        for i, (line, indent, keyword) in enumerate(statements):
            reason = always_true.get((source, line))
            if keyword not in ("if", "elif") or not reason:
                continue
            alternate = None
            for next_line, margin, word in statements[i + 1:]:
                if margin > indent:
                    continue
                if margin == indent and word in ("elif", "else"):
                    if alternate is None:
                        alternate = next_line
                    continue
                if alternate is not None:
                    for number in range(alternate, next_line):
                        excluded[source, number] = (reason + " The later arms cannot run.", False)
                break
    return excluded, always_true


# These functions reject before entering the reviewed repeated-operand
# implementation when the compile-time reorder capability returns false.
REORDER_SOURCE = "f45beccb13b05e456f1c130165f4c85b5f6ff86231edfde8e81cbd031e13f5c3"
REORDER_GUARDS = {
    "nvarray/_arithmetic_kernels.pxi": (
        "552a5b43f3b280f3f0b63d6750f77f45c3d944b636c71db5c0fe62fcab14684a",
        "_broadcast_repeated_float_divmod_output",
    ),
    "nvarray/_operator_kernels.pxi": (
        "e1917cee01872fed90a1c7c7cdcee0bc253d7ee1b7121588d437c3cee0418ab5",
        "_packed_repeated_float_broadcast",
    ),
    "nvarray/_binary_math.pxi": (
        "aed132c0761122c28e5e9ba4a50b7ba0ce1e939038fc62ce787fde0c6637873d",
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


BINARY_SOURCE = "aed132c0761122c28e5e9ba4a50b7ba0ce1e939038fc62ce787fde0c6637873d"
ARITHMETIC_SOURCE = "552a5b43f3b280f3f0b63d6750f77f45c3d944b636c71db5c0fe62fcab14684a"
UNARY_CALLERS = {
    "nvarray/_array.pxi": "be2167d1f3b9b9e7450d6a0499a7e0d0d8698ae29fe0e6a4f0c773d9eb3c8d32",
    "nvarray/_unary_math.pxi": "97468519f9d3e5c569344f2bdcc51b3beede63e340610ceff0bca52349038b45",
}


def binary64_width_witness(root, markers, taken, rejected):
    """Identify a successful size comparison inside this binary."""
    source = "nvarray/_binary_math.pxi"
    path = root / source
    if not path.is_file() or sha256(path.read_text().encode()).hexdigest() != BINARY_SOURCE:
        return ""
    for i, marker in enumerate(markers):
        if (marker["source"] == source and marker["line"] == 470 and marker.get("evaluated")
                and marker["statement"] == "if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):"
                and i not in rejected and i+1 in taken):
            return f"{taken[i+1]} at _binary_math.pxi:470"
    return ""


DIVIDE_SOURCES = {
    "nvarray/_division.pxi": "2ca327ce4f59f9ea859d739453be53c98fb7e23c85a0203bf220eafc387d9c30",
    "nvarray/_indexing_kernels.pxi": "31657fa8bc262b1cdcb84eac0d604656fce018ba0f36cf8bf24a788673e38e50",
    "nvarray/_operator_kernels.pxi": "e1917cee01872fed90a1c7c7cdcee0bc253d7ee1b7121588d437c3cee0418ab5",
}


# A reverse scalar fallback depends on every wrapper that can supply out.
# Pin the callers as well as the implementation and check for new references.
BINARY_CALLERS = {
    **DIVIDE_SOURCES,
    "nvarray/_binary_math.pxi": BINARY_SOURCE,
    "nvarray/_array.pxi": "be2167d1f3b9b9e7450d6a0499a7e0d0d8698ae29fe0e6a4f0c773d9eb3c8d32",
    "nvarray/_assembly.pxi": "0925a2a1c9e09639d280737871f985c437ba3feca6d68090ebb37c4925e3d4a1",
    "nvarray/_binary_dispatch.pxi": "c4635c8a4081ed6095230288dc3ec205b767492215714e4269016c5827e1ffb9",
    "nvarray/_predicates.pxi": "152438c12fe3336166cccd4d1fdd00269f6d67e5556555ee7402b221a6a02bcb",
    "nvarray/_shape.pxi": "5f44fb32ea20ae469adcbb2f210f3a1d043671dade388ba080b0465da20c93a7",
    "nvarray/_vector.pxi": "ebf7cd4b71e2a09256178e2128c42716047d612ab72fcfe92a988152a38c63e2",
    "nvarray/_conversion.pxi": "4db9bb86ce22de44ea0c575798a8888feb276aabdb90d87d358d78d51f0f618a",
}


def binary_guards(root, sources, width_witness):
    """Return only decisions implied by all reviewed callers or earlier returns."""
    import re

    if not all(name in sources and sha256((root / name).read_text().encode()).hexdigest() == digest
               for name, digest in BINARY_CALLERS.items()):
        return {}
    references = re.compile(
        r"\b(?:_binary|_binary_special|_strided_float_scalar_output|_strided_float_arrays_output|"
        r"_strided_float_division_rows|_strided_float_scalar_rows|_output_needs_temporary)\b")
    for path in (root / "nvarray").rglob("*"):
        if (path.suffix in (".pxi", ".pyx", ".pxd", ".h", ".cpp") and path.name != "_core.cpp"
                and path.relative_to(root).as_posix() not in BINARY_CALLERS
                and references.search(path.read_text())):
            return {}

    decisions = {}
    dispatch = "nvarray/_binary_dispatch.pxi"
    operator = "nvarray/_operator_kernels.pxi"
    special = "nvarray/_binary_math.pxi"
    reason = ("The only top-level _binary_special calls, at _binary_math.pxi:2849-2955, "
              "pass 0 (fmax), 1 (fmin) or 2 (copysign). The recursive output fallback "
              "at 2564 forwards that same op. The branch at 2679 returns for all three.")
    decisions[special, 2679] = True, reason
    for line in (2743, 2746, 2749, 2757):
        decisions[special, line] = None, reason
    scalar_left = (
        "Only the public wrappers in _binary_math.pxi:4744-5804 pass an output to _binary. "
        "They return through _store_result for a scalar left operand. The other callers "
        "omit out. The only reverse assignment after shift dispatch is at "
        "_binary_dispatch.pxi:2190 and requires a Python scalar on the left.")
    for line in (970, 1482, 2679, 2687, 2695, 2779):
        decisions[dispatch, line] = False, scalar_left
    for line in (2780, 2782, 2784, 2786):
        decisions[dispatch, line] = None, scalar_left
    scalar_rows = (scalar_left + " The only other _strided_float_scalar_output caller is "
                   "_division.pxi:406. Its scalar-left case already returned at 363.")
    for line in (1560, 1567, 1574, 1580):
        decisions[operator, line] = False, scalar_rows
    for line in (1561, 1568, 1575, 1581, 1582, 1585):
        decisions[operator, line] = None, scalar_rows

    nonempty = ("All callers check size first in _binary_dispatch.pxi at 1312, 2048, 2593, "
                "2625, 3107 and 3222, and in _division.pxi at 441, 469, 652 and 760.")
    for line in (1498, 1548, 1613, 1658):
        decisions[operator, line] = False, nonempty
    decisions[dispatch, 1779] = False, (
        "The only wrappers passing out use _output_fallback at _operator_kernels.pxi:3304-3313. "
        "A different shape either raises or is handled by _store_result before _binary.")
    decisions[dispatch, 1818] = True, (
        "Comparison opcodes 8-13 are supported for every kind pair. Mixed types return "
        "at _operator_kernels.pxi:2837 or 2883. Equal types reach 3135 and skip the "
        "arithmetic-only rejections at 2911, 2935, 3004 and 3009-3021.")
    decisions[dispatch, 1981] = True, (
        "The caller requires unequal non-float kinds and op 0-2, 6, 7 or 15. "
        "_operator_kernels.pxi:2838-2883 handles exactly this combination and returns true.")
    comparison = ("The earlier comparison branch at _binary_dispatch.pxi:1801-1819 has "
                  "the same output and ownership requirements and accepts every comparison. "
                  "The remaining mixed branch only handles op 0-2.")
    for line in (1955, 1958):
        decisions[dispatch, line] = True, comparison
    decisions[dispatch, 3409] = False, (
        "The preceding elif at _binary_dispatch.pxi:3407 accepts either floating kind for every op.")
    decisions[dispatch, 3491] = True, (
        "_contiguous_float_binary rejects op > 3 and non-float results at "
        "_operator_kernels.pxi:1325. Such a successful result requires op 3 or a "
        "floating operand, which sets float_errors at _binary_dispatch.pxi:3445.")
    if width_witness:
        decisions["nvarray/_division.pxi", 192] = False, (
            "Only _division.pxi:768 passes a possibly noncontiguous output. The earlier "
            "strided branch at 602-632 would return if both input spans were disjoint. "
            "For contiguous float inputs and aligned float output addresses (_conversion.pxi:165-175) the bounds "
            "test at 192 implies disjoint spans. Width confirmed by " + width_witness)
    return decisions


REDUCE_SOURCES = {
    "nvarray/_reductions.pxi": "8b00a50a97a4f958a889704231a694e0467ab23d81749beff05e69a5e0d9517c",
    "nvarray/_determinant.pxi": "7b8f732907a225176b3bb04d47e3bf0583d5a49941a54ba09c31a5032aea2e61",
    "nvarray/_platform.pxi": "f45beccb13b05e456f1c130165f4c85b5f6ff86231edfde8e81cbd031e13f5c3",
    **{f"nvarray/{name}.pxi": BINARY_CALLERS[f"nvarray/{name}.pxi"]
       for name in ("_array", "_predicates", "_shape", "_indexing_kernels")},
}


def reduction_guards(root, sources):
    """All calls use one of six operations on arrays of positive rank."""
    import re

    if not all(name in sources and sha256((root / name).read_text().encode()).hexdigest() == digest
               for name, digest in REDUCE_SOURCES.items()):
        return {}
    for path in (root / "nvarray").rglob("*"):
        if (path.suffix in (".pxi", ".pyx", ".pxd") and path.relative_to(root).as_posix() not in REDUCE_SOURCES
                and re.search(r"\b_reduce\b", path.read_text())):
            return {}
    source = "nvarray/_reductions.pxi"
    reason = (
        "The reviewed callers in _array, _determinant, _predicates, _reductions and _shape "
        "pass operations 0 through 5. Operations 4 and 5 return at 932-1047. "
        "The one-to-four dimensional inputs (_platform.pxi:13687-13716, _indexing_kernels.pxi:1607-1617) "
        "with ax < 0 and rank > 1 return at 1269-1353. Thus ax >= 0 or rank == 1. "
        "After 1366 and 1393 handle 0 and 3, only 1 and 2 remain at 1396.")
    guards = {(source, 1396): (True, reason)}
    for line in (1411, 1412, 1413, 1415, 1417, 1419, 1430, 1432, 1434):
        guards[source, line] = None, reason
    return guards


def return_guards(root, sources, width_witness=""):
    """Prove paths cut off by unconditional returns in the reviewed source."""
    import re

    def current(source, digest):
        return source in sources and sha256((root / source).read_text().encode()).hexdigest() == digest

    decisions = binary_guards(root, sources, width_witness)
    decisions.update(reduction_guards(root, sources))
    operators = "nvarray/_operator_kernels.pxi"
    indexing = "nvarray/_indexing_kernels.pxi"
    if all(current(name, BINARY_CALLERS[name]) for name in (operators, indexing)):
        decisions[operators, 26] = False, (
            "The strided branch at _operator_kernels.pxi:12 requires a noncontiguous "
            "operand. Lines 15-20 require rank one. For a single axis, "
            "_indexing_kernels.pxi:1709-1715 returns false only for a dimension "
            "greater than one. The exact builtin scalar conversions cannot resize it.")
    array = "nvarray/_array.pxi"
    if current(array, BINARY_CALLERS[array]):
        for line, axis in ((3729, 2), (3757, 3)):
            decisions[array, line] = False, (
                f"_new_array sets step {axis} to 1 at _array.pxi:{line - 1}. "
                "The dimension is a nonnegative Py_ssize_t. Zero short-circuits "
                "the test and PY_SSIZE_T_MAX divided by a positive dimension "
                "is at least 1.")
    source = "nvarray/_assembly.pxi"
    if all(current(name, BINARY_CALLERS[name]) for name in (source, "nvarray/_operator_kernels.pxi")):
        for early, repeated in ((725, 732), (1678, 1692)):
            decisions[source, repeated] = False, (
                f"_assembly.pxi:{early} already raised for simultaneous dtype and out. "
                "Neither local has been reassigned.")
        decisions[source, 1280] = False, (
            "Only an exact nvarray passes 1254-1256. Repeating _normalize_out at 1279 "
            "preserves it because _operator_kernels.pxi:3282-3287 unwraps only tuples.")
        direct = (
            "With no dtype or out, a nonempty exact list or tuple of equal-shape, same-kind "
            "exact arrays of rank under four and a valid exact integer axis passes 1245-1275. "
            "Equal kinds always cast at _operator_kernels.pxi:3296. Without out there is "
            "no later None return, even for empty or strided arrays. For unchanged inputs "
            "the call at 1688 has already returned at 1690 or raised.")
        decisions[source, 1739] = False, (
            "The vector helper at 1738 requires precisely such arrays of rank one, "
            "count two or three and axis 1 or -1 at 1045-1066. " + direct)
        for line in (1807, 1811, 1814):
            decisions[source, line] = None, (
                "Reaching the loop else at 1804 requires all these conditions with a "
                "leading axis at 1789-1803. " + direct)
    source = "nvarray/_division.pxi"
    if all(current(name, digest) for name, digest in DIVIDE_SOURCES.items()):
        decisions[source, 382] = True, "The None case returned at _division.pxi:381."
        decisions[source, 386] = False, (
            "A non-float output has already failed or returned via _output_fallback "
            "at _division.pxi:356 and _operator_kernels.pxi:3304-3313.")
        reason = ("An exact float on the left satisfies _is_scalar_input at "
                  "_indexing_kernels.pxi:1593-1597. With an output, _division.pxi:354-363 "
                  "returns before line 390. Only line 392 could change fast_reverse from false.")
        for number in (390, 479, 519, 555, 569):
            decisions[source, number] = False, reason
        decisions[source, 556] = None, reason
        decisions[source, 854] = True, (
            "The empty output returned at _division.pxi:823-824. No later statement changes size.")
        if width_witness:
            decisions[source, 758] = False, (
                "For a noncontiguous output and distinct owned inputs the two storage checks "
                "return true at _division.pxi:126-131. With nonzero size and matching float "
                "shapes the earlier strided-output branch at 602-632 has already returned. "
                "Width confirmed by " + width_witness)

    source = "nvarray/_binary_math.pxi"
    if current(source, BINARY_SOURCE):
        reason = ("The float input branch at _binary_math.pxi:7146 returns at or before "
                  "line 7263, leaving only integer and Boolean inputs in the final clip loop.")
        decisions[source, 7265] = False, reason
        decisions[source, 7271] = True, reason

    if width_witness and current(source, BINARY_SOURCE) and current("nvarray/_platform.pxi", REORDER_SOURCE):
        # The same condition must have succeeded in this particular binary.
        # The alternate implementations still need review on other builds.
        binary64 = ("The binary64 test at _binary_math.pxi:2298 returns for both signs "
                    "of zero before the portable copysign fallback. Confirmed by " + width_witness)
        for line in (2304, 2305, 2306):
            decisions[source, line] = None, binary64
        predicates = "nvarray/_predicates.pxi"
        if current(predicates, BINARY_CALLERS[predicates]):
            reason = ("For float storage the test at _predicates.pxi:406-408 selects the "
                      "bitwise predicate implementation for both layouts. Other storage "
                      "kinds take the earlier branch. Confirmed by " + width_witness)
            for line in (423, 424, 428, 430, 432, 434, 436):
                decisions[predicates, line] = None, reason
        arithmetic = "nvarray/_arithmetic_kernels.pxi"
        if current(arithmetic, ARITHMETIC_SOURCE):
            reason = ("The exponent classification at _arithmetic_kernels.pxi:747 selects "
                      "the bitwise branch. The numeric comparisons are confined to its "
                      "else clause. Confirmed by " + width_witness)
            for line in (760, 762, 764, 766, 768):
                decisions[arithmetic, line] = None, reason
        clip = ("The non-NaN bound tests at _binary_math.pxi:6901-6908 and 6999-7004 "
                "are identical once binary64 is established. The earlier arm handles every "
                "such pair and the later elif cannot run. Width confirmed by " + width_witness)
        decisions[source, 6999] = False, clip
        for line in (7005, 7008, 7009, 7010, 7011):
            decisions[source, line] = None, clip
        common = ("Only op 0 or 2 reaches _binary_dispatch.pxi:2149. In binary64 builds "
                  "_platform.pxi:8739-8752 accepts both and always returns true. "
                  "Width confirmed by " + width_witness)
        dispatch = "nvarray/_binary_dispatch.pxi"
        if current(dispatch, BINARY_CALLERS[dispatch]):
            decisions[dispatch, 2149] = False, common
            for line in (2152, 2153, 2156):
                decisions[dispatch, line] = None, common
        # The enum at _platform.pxi:13595-13598 defines the three storage
        # kinds. int64_t and uint64_t have the same width on these builds.
        where = ("where returns for Boolean masks with matching kinds at 6273, "
                 "mixed kinds at 6329 and numeric masks with numeric values at 6377. "
                 "Only a numeric mask over Boolean values remains. Width confirmed by "
                 + width_witness)
        decisions[source, 6425] = True, where
        for number in range(6455, 6481):
            decisions[source, number] = None, where

        if not any(re.search(r"\b_math_binary\b", (root / name).read_text())
                   for name in sources if name != source and name.endswith((".pxi", ".pyx", ".pxd", ".h", ".cpp"))):
            binary = ("The only _math_binary callers supply 0-4. Operations 2 and 3 return "
                      "at 1920-1924. For 0, 1 and 4, _broadcast_math_native at 1416-1493 "
                      "always succeeds on this build. Width confirmed by " + width_witness)
            decisions[source, 1947] = True, binary
            for number in range(1951, 1986):
                decisions[source, number] = None, binary

    source = "nvarray/_unary_math.pxi"
    # An additional caller could introduce a new operation even if the
    # callee and the existing wrappers are byte-for-byte unchanged.
    if all(current(name, digest) for name, digest in UNARY_CALLERS.items()) and not any(
        re.search(r"\b_math_unary\b", (root / name).read_text())
        for name in sources if name not in UNARY_CALLERS and name.endswith((".pxi", ".pyx", ".pxd", ".h", ".cpp"))
    ):
        reason = ("Every _math_unary caller supplies 0–7, 9 or 10. Operation 0 returns by "
                  "_unary_math.pxi:1303. The test at 1304 accepts every remaining operation "
                  "and returns by 1354.")
        decisions[source, 1304] = True, reason
        for number in range(1356, 1388):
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


PACKED_SOURCE = "nvarray/_parallel_elementwise.pxi"
PACKED_HASH = "282b01e52a6acfeeb05af817e7ff1c6fac6d11c5239d176828bc9e9ccca373bd"


def packed_process_proofs(build, hashes, flags, inventory, routes):
    """Check GCC's local process lambda against the enum and completed jobs."""
    import re

    if (build != "x86_64-linux" or hashes.get(PACKED_SOURCE) != PACKED_HASH
            or not flags.get("NVARRAY_X64_SSE2") or not flags.get("NVARRAY_PARALLEL_ELEMENTWISE")):
        return {}
    pattern = re.compile(
        r"nvarray_parallel::kernel<(1?[0-9])>\(char const\*, char const\*, char\*, long\)::"
        r"\{lambda\(double const\*, double\*, long\)#1\}::operator\(\)\(double const\*, double\*, long\) const"
    )
    proofs = {}
    for row in inventory:
        symbol = row["function"]
        if row["source"] != PACKED_SOURCE or str(row["line"]) != "261":
            continue
        match = pattern.fullmatch(symbol)
        if not match:
            continue
        op = int(match[1])
        if op < 18:
            if int(row["calls"]):
                raise ValueError(f"Compiler hit contradicts packed operation guard for {symbol}")
            proofs[symbol] = (
                "guard excluded",
                f"_parallel_elementwise.pxi:29-36 assigns operation {op} outside sqrt (18) "
                "and floor (19). Only those two enter the process block at line 256.",
            )
            continue
        name = ("sqrt", "floor")[op - 18]
        job = routes.get(op, "")
        if re.fullmatch(rf"packed\.json\.gz#[0-9]+/{name}/[1-9][0-9]*", job):
            proofs[symbol] = (
                "source expression via caller",
                f"george2-native/{job} completed every chunk. The {name} branch must "
                "call process at _parallel_elementwise.pxi:266 before testing completion. "
                "The separate lambda counter remains zero.",
            )
    return proofs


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


SEARCH_SOURCE = "cb8fff6298e9ee596855f5511eb17f305dab930ab8e92ef8a32eef9d88d82890"


def histogram_modes(points):
    """Read both arms of each compiled helper before using a build exclusion."""
    def selection(source, first, fallback):
        pair = [(p["line"], p.get("directive"), p.get("selected")) for p in points
                if p["source"] == source and p["line"] in (first, fallback)]
        if (len(pair) == 2 and pair[0][:2] == (first, "if") and pair[1][:2] == (fallback, "else")
                and type(pair[0][2]) is bool and pair[1][2] is not pair[0][2]
                and type(pair[1][2]) is bool):
            return pair[0][2]

    small = selection("nvarray/_search.pxi", 1331, 1377)
    vector = selection("nvarray/_platform.pxi", 249, 277)
    if small is not None and vector is not None:
        return not small, vector


def histogram_exclusions(root, sources, points, common):
    """Match disabled histogram helpers to their local Cython call sites."""
    search, platform = "nvarray/_search.pxi", "nvarray/_platform.pxi"
    modes = histogram_modes(points)
    if (modes is None or modes[0] != common or not all(
            name in sources and sha256((root / name).read_text().encode()).hexdigest() == digest
            for name, digest in ((search, SEARCH_SOURCE), (platform, REORDER_SOURCE)))):
        return {}
    excluded = {}

    def reject(guard, first, last, reason):
        excluded[search, guard] = reason, True
        for line in range(first, last + 1):
            excluded[search, line] = reason, False

    if common:
        reject(1507, 1513, 1517, "The selected _search.pxi:1377-1378 stub returns false for small bins.")
    if not modes[1]:
        reject(1534, 1544, 1554, "The selected _platform.pxi:277-278 stub returns zero for integer min/max.")
    reorder = [(p["line"], p["directive"], p.get("selected")) for p in points
               if p["source"] == platform and 8945 <= p["line"] <= 8953 and "directive" in p]
    if (all(type(value) is bool for _, _, value in reorder)
            and reorder == [(8945, "if", False), (8947, "elif", False), (8949, "elif", False),
                            (8951, "elif", False), (8953, "else", True)]):
        reason = "The local reorder check returns false at _platform.pxi:8953-8954. "
        reject(1467, 1484, 1488, reason + "_search.pxi:1313-1315 rejects the small weighted histogram.")
        period = reason + "The period starts at zero and the only assignment at 1519 returns zero at 1225."
        reject(1520, 1521, 1521, period)
        reject(1569, 1572, 1572, period)
    return excluded
