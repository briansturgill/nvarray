"""Source-bound dead call paths for the December audit.

Only private, single-definition helpers qualify. Scan every token occurrence
in the reviewed inventory, including address-taking and indirect references.
A surviving occurrence disqualifies a helper. Never infer absence from a
zero hit count. The caller separately checks for contradicting observations.
"""

import ast
from collections import defaultdict
from functools import lru_cache
from io import StringIO
import re
import tokenize

from path_build_routes import PLATFORM, REDUCTIONS, build_routes, reviewed, selection
from path_contour_check import BINARY, OPERATORS, require
from path_inventory import sources
from path_site_proofs import build_constants, constant_guards, _constant_condition

DISPATCH = "nvarray/_binary_dispatch.pxi"
INDEX = "nvarray/_indexing_kernels.pxi"


# Static C++ templates in the embedded platform code. Each tuple gives the
# complete definition interval and all literal references outside it.
STATIC_TEMPLATES = {
    "nvarray_norm_positive_sum": (2309, 2348, (2361, 2362, 8201)),
    "nvarray_round_common": (3028, 3081, (3110, 3329, 8355)),
    "nvarray_directed_round_subunit": (3185, 3239, (3333, 3334, 3336, 3337)),
    "nvarray_axis0_extreme_common": (6175, 6191, (6302, 6303)),
    "nvarray_norm_extreme_bits": (2487, 2505, (2516, 2517)),
}


def static_exclusions(points):
    for name, (start, end, lines) in STATIC_TEMPLATES.items():
        directives = []
        for line in lines:
            disabled = [
                p["line"]
                for p in points
                if p["source"] == PLATFORM
                and p.get("selected") is False
                and "directive" in p
                and p["line"] < line <= p["last"]
            ]
            if not disabled:
                break
            directives.append(f"{line} under {disabled[-1]}")
        else:
            yield (
                name,
                start,
                end,
                (
                    f"Every reference to static {name} lies in an inactive "
                    "directive in _platform.pxi at " + ", ".join(directives) + "."
                ),
            )


def private_functions(text, source):
    """Return the inclusive lexical limits of simple top-level Cython helpers."""
    if not source.endswith(".pxi"):
        return
    lines = text.splitlines()
    for n, line in enumerate(lines, 1):
        m = re.match(r"^cdef (?:inline )?[A-Za-z0-9_* ]+?\s*(_[A-Za-z0-9_]+)\(", line)
        if not m or re.search(r"\b(public|api|extern|class)\b", line):
            continue
        # Never extend into the next declarator or across an unindented comment.
        last = n
        while last < len(lines):
            t = lines[last]
            if t and not t[0].isspace() and not t.startswith(")"):
                break
            last += 1
        yield m[1], n, last


def statements(text):
    tokens = []
    for token in tokenize.generate_tokens(StringIO(text).readline):
        if token.type == tokenize.NEWLINE:
            if tokens:
                yield tokens
            tokens = []
        elif token.type not in (
            tokenize.COMMENT,
            tokenize.INDENT,
            tokenize.DEDENT,
            tokenize.NL,
            tokenize.ENDMARKER,
        ):
            tokens.append(token)


def skip_operands(expression, flags):
    """Find call names following a decisive operand of a Python Boolean operator."""
    if not isinstance(expression, ast.BoolOp):
        return
    stop = isinstance(expression.op, ast.Or)
    for index, node in enumerate(expression.values):
        yield from skip_operands(node, flags)
        if _constant_condition(node, flags) is stop:
            for other in expression.values[index + 1 :]:
                for token in ast.walk(other):
                    if isinstance(token, ast.Name) and isinstance(token.ctx, ast.Load):
                        yield token.id, token.lineno
            return


@lru_cache(maxsize=1)
def catalog(root):
    files = {p.relative_to(root).as_posix(): p.read_text() for p in sources(root)}
    for symbol, (start, end, calls) in STATIC_TEMPLATES.items():
        refs = [
            (file, i)
            for file, text in files.items()
            if symbol in text
            for i, line in enumerate(text.splitlines(), 1)
            for _ in range(line.count(symbol))
        ]
        lines = files[PLATFORM].splitlines()
        require(
            refs == [(PLATFORM, n) for n in (start, *calls)]
            and lines[start - 1].strip().startswith("static ")
            and lines[end - 1] == "    }",
            f"changed template or caller for {symbol}",
        )
    definitions = defaultdict(list)
    references = defaultdict(list)
    conditions = []
    returns = {}
    for src, text in files.items():
        require(
            "##" not in text, "review token pasting before using literal references"
        )
        for name, first, last in private_functions(text, src):
            definitions[name].append((src, first, last))
        if not src.endswith(".pxi") or "NVARRAY_" not in text:
            continue
        lines = text.splitlines(keepends=True)
        groups = list(statements(text))
        for group, following in zip(groups, groups[1:]):
            keyword = group[0]
            if keyword.string not in ("if", "elif") or group[-1].string != ":":
                continue
            line, col = keyword.start
            if (
                keyword.string == "if"
                and col == 4
                and following[0].string in ("return", "raise")
                and following[0].start[1] == 8
            ):
                returns[src, line] = following[-1].end[0]
            if not any(t.string.startswith("NVARRAY_") for t in group):
                continue
            raw = "".join(lines[line - 1 : group[-1].end[0]])
            raw = raw[: raw.rfind(":")].strip()[len(keyword.string) :].strip()
            try:
                tree = ast.parse(raw, mode="eval").body
            except SyntaxError:
                continue
            if isinstance(tree, ast.BoolOp):
                conditions.append((src, line, tree))
    for src, text in files.items():
        for number, line in enumerate(text.splitlines(), 1):
            for name in re.findall(r"\b[_a-zA-Z]\w*\b", line):
                if name in definitions:
                    references[name].append((src, number))
    unique = {}
    for name, defs in definitions.items():
        if len(defs) != 1:
            continue
        src, first, last = defs[0]
        occurrences = references[name].copy()
        occurrences.remove((src, first))
        if occurrences:
            unique[name] = (src, first, last, occurrences)
    return files, unique, conditions, returns


def proof_regions(root, points, common):
    files, functions, conditions, returns = catalog(root)
    require(
        reviewed(root, set(files)),
        "source inventory differs from the reviewed 54 files",
    )
    flags = build_constants(root, files, points, common)
    require(flags.get("NVARRAY_IEEE_BINARY64") is True, "missing binary64 branch")
    excluded, fixed = constant_guards(root, files, flags)
    extra, truth = build_routes(root, set(files), points)
    excluded.update(extra)
    fixed.update(truth)
    dead = {loc: v[0] for loc, v in excluded.items() if len(loc) == 2 and not v[1]}
    proof = {}
    guards = {}

    def omit(src, first, last, reason):
        for n in range(first, last + 1):
            dead.setdefault((src, n), reason)
            proof.setdefault((src, n), reason)

    def guard(src, n, value, reason, column=0):
        guards[src, n, column] = (value, reason)

    guard(
        INDEX,
        42,
        False,
        "The memoryview format is an immutable string. A Boolean '?' format "
        "returns from _index_array at _indexing_kernels.pxi:34-37 before "
        "the fallback tests the same local again.",
    )
    for _, start, end, reason in static_exclusions(points):
        omit(PLATFORM, start, end, reason)
    if selection(points, [(108, 115, "if"), (116, 120, "else")]) == (False, True):
        require(common, "unexpected vector math stub")
        reason = (
            "_platform.pxi:120 unconditionally returns false for vector math "
            "on the common build. The first check returns zero."
        )
        for line, last in (
            (3464, 3894),
            (3960, 4091),
            (4467, 4507),
            (4768, 4800),
            (4804, 4826),
        ):
            guard(PLATFORM, line, True, reason)
            omit(PLATFORM, line + 1, last, reason)
        guard(
            "nvarray/_arithmetic_kernels.pxi",
            814,
            False,
            "The first operand calls the constant false at _platform.pxi:120.",
        )
    # For the caller analysis only, skip specifically the later operands.
    suppressed = {}
    for src, line, tree in conditions:
        for symbol, relative in skip_operands(tree, flags):
            loc = src, line + relative - 1
            if (
                len(
                    re.findall(
                        r"\b" + re.escape(symbol) + r"\b",
                        files[src].splitlines()[loc[1] - 1],
                    )
                )
                == 1
            ):
                tokens = sorted({
                    v.id
                    for v in ast.walk(tree)
                    if isinstance(v, ast.Name) and v.id in flags
                })
                suppressed[symbol, *loc] = (
                    f"{src}:{line} short-circuits with "
                    + ", ".join(f"{k}={int(flags[k])}" for k in tokens)
                )
    for src, first, last, refs in functions.values():
        for (f, line), end in returns.items():
            if f == src and first < line <= last and (f, line) in fixed and end < last:
                omit(
                    src,
                    end + 1,
                    last,
                    f"{fixed[f,line]} The top-level exit ends at {src}:{end}.",
                )
    # Local directive selection proves which functions can return true.
    division = selection(
        points, [(8634, 8636, "if"), (8637, 8638, "elif"), (8639, 8640, "else")]
    )
    defer = selection(
        points,
        [
            (8593, 8598, "if"),
            (8599, 8600, "else"),
            (8605, 8606, "if"),
            (8607, 8608, "else"),
        ],
    )
    columns = selection(points, [(9114, 9119, "if"), (9120, 9121, "else")])
    if division == (False, False, True):
        reason = "_platform.pxi:8640 returns false in this build."
        guard(OPERATORS, 93, False, reason)
        omit(OPERATORS, 94, 98, reason)
        guard(DISPATCH, 735, False, reason)
    if defer == (False, True, False, True):
        reason = "_platform.pxi:8608 delegates to the constant zero at 8600."
        guard(DISPATCH, 739, False, reason)
        if columns == (False, True):
            reason += (
                " The column gate at 9121 is therefore false. The final operand at "
                "_reductions.pxi:3266 excludes the integer variance layout."
            )
            for n, end in ((3379, 3393), (3600, 3606)):
                guard(REDUCTIONS, n, False, reason)
                omit(REDUCTIONS, 3388 if n == 3379 else 3601, end, reason)
    scan = selection(
        points, [(10282, 10294, "if"), (10295, 10307, "elif"), (10308, 10309, "else")]
    )
    if scan == (False, False, True):
        guard(BINARY, 6927, True, "The scan at _platform.pxi:10309 returns zero.")
    elif scan in ((True, False, False), (False, True, False)):
        reason = (
            "For size >= 16, the scan at _platform.pxi:10281 consumes at least eight "
            "lanes or returns -1. The AVX2 call at 10297 requires 64 and processes "
            "blocks of 16 or returns -1. Neither route can leave inner zero."
        )
        guard(BINARY, 6912, False, reason)
        omit(BINARY, 6922, 6926, reason)
    guard(
        BINARY,
        7274,
        True,
        (
            "The floating input block at 7146 returns by 7263. With a "
            "nonfloating input, promotion at 6854 requires a floating lower "
            "bound for middle_kind to be FLOAT at 7270."
        ),
        29,
    )
    # Propagate only proven whole-body exclusions, never a rejected outer
    # condition which might itself call this helper.
    pending = dict(functions)
    while True:
        found = []
        for name, (src, first, last, refs) in pending.items():
            reasons = [dead.get(loc) or suppressed.get((name, *loc)) for loc in refs]
            if not all(reasons):
                continue
            callers = ", ".join(f"{f}:{n}" for f, n in refs)
            reason = (
                f"All references to private {name} are excluded at {callers}. "
                + " ".join(dict.fromkeys(reasons))
            )
            omit(src, first, last, reason)
            found.append(name)
        if not found:
            break
        for name in found:
            del pending[name]
    # The row wrapper is static, with one Cython extern declaration and
    # one direct call, exclusively in the gated x64 packed-mask helper.
    if (INDEX, 797) in dead:
        token = "nvarray_pack_bool_mask_rows_x64"
        refs = sorted(
            (s, n)
            for s, text in files.items()
            for n, line in enumerate(text.splitlines(), 1)
            if token in line
        )
        require(
            refs == [(INDEX, 797), (PLATFORM, 11013), (PLATFORM, 13395)],
            "row mask caller changed",
        )
        omit(
            PLATFORM,
            11013,
            11021,
            "The sole row packer call at _indexing_kernels.pxi:797 is excluded. "
            + dead[INDEX, 797],
        )
    return proof, guards
