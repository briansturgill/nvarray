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


def constant_guards(root, sources, constants):
    """Find Cython guards whose truth is fixed by verified build constants.

    Return excluded bodies and always-true outer guards. Unknown expressions
    remain unknown, including Cython-only syntax.
    """
    import ast
    from io import StringIO
    from tokenize import COMMENT, NAME, NL, OP, generate_tokens

    excluded = {}
    always_true = {}
    for source in sources:
        if not source.endswith(".pxi"):
            continue
        text = (root / source).read_text()
        if not any(name in text for name in constants):
            continue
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
                    used = sorted(set(parts) & constants.keys())
                    if not used:
                        continue
                    try:
                        expression = ast.parse(" ".join(parts), mode="eval").body
                    except SyntaxError:
                        continue
                    value = _constant_condition(expression, constants)
                    if value is None:
                        continue
                    assignment = ", ".join(
                        f"{name}={int(constants[name])}" for name in used
                    )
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


# Both functions reject before entering the reviewed repeated-operand
# implementation when the compile-time reorder capability returns false.
REORDER_SOURCE = "021fe440659460ed9b6d1076c1fab95406cff6fc664502d301e0beb5f994a2fd"
REORDER_GUARDS = {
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
    """Map unreachable bodies following the two proven early returns."""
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
            if lines[i].strip() == "or not nvarray_can_reorder_float_elements()"
        )
        assert (
            lines[guard + 1].strip() == "):"
            and lines[guard + 2].strip() == "return False"
        )
        reason = (
            f"The locally selected reorder capability at _platform.pxi:{fallback} "
            f"returns false. {owner} returns at {source}:{guard + 3} before these bodies."
        )
        for i in range(guard + 3, len(lines)):
            if lines[i].strip() and not lines[i].startswith((" ", "#")):
                break
            excluded[source, i + 1] = (reason, False)
    return excluded
