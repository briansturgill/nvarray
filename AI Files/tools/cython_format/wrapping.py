"""Optional Black-assisted wrapping, guarded by exact Cython token equality."""

from __future__ import annotations

import ast
from dataclasses import dataclass, field
import io
import tokenize

from .formatter import (
    FormatError, _controls, _cython_tokens, _parse, _prepare_parse, _tokens,
    format_source,
)


@dataclass
class WrapReport:
    wrapped: int = 0
    retained: list[tuple[int, str]] = field(default_factory=list)


_LAYOUT = {tokenize.INDENT, tokenize.DEDENT, tokenize.NEWLINE, tokenize.NL, tokenize.ENDMARKER}
_SIMPLE = (ast.Assign, ast.AnnAssign, ast.AugAssign, ast.Expr, ast.Return, ast.Raise, ast.Assert)


def _significant(source: str) -> list[tokenize.TokenInfo]:
    return [t for t in _tokens(source) if t.type not in _LAYOUT]


def _remove_added_commas(original: str, formatted: str) -> str:
    """Allow Black's layout comma only if removing it restores exact tokens."""
    expected = _significant(original)
    actual = _significant(formatted)
    index = 0
    removals = []
    for i, t in enumerate(actual):
        if index < len(expected) and (t.type, t.string) == (expected[index].type, expected[index].string):
            index += 1
        elif (
            t.type == tokenize.OP and t.string == "," and index < len(expected)
            and expected[index].type == tokenize.OP and expected[index].string in {")", "]", "}"}
            and i + 1 < len(actual) and actual[i + 1].string == expected[index].string
        ):
            removals.append(t)
        else:
            raise FormatError("Black requires changes to non-layout tokens")
    if index != len(expected):
        raise FormatError("Black removed non-layout tokens")
    lines = formatted.splitlines(keepends=True)
    for t in reversed(removals):
        row = t.start[0] - 1
        lines[row] = lines[row][:t.start[1]] + lines[row][t.end[1]:]
    return "".join(lines)


def _black_statement(source: str, width: int, black) -> str:
    tree = ast.parse(source)
    if len(tree.body) != 1 or not isinstance(tree.body[0], _SIMPLE):
        raise FormatError("not an independent simple Python statement")
    formatted = black.format_str(
        source, mode=black.Mode(line_length=width, string_normalization=False, magic_trailing_comma=False),
    )
    result = _remove_added_commas(source, formatted)
    if ast.dump(tree, include_attributes=False) != ast.dump(ast.parse(result), include_attributes=False):
        raise FormatError("Black changes Python statement semantics")
    if _cython_tokens(source) != _cython_tokens(result):
        raise FormatError("Black changes Cython statement tokens")
    return result


def wrap_source(source: str, suffix: str = ".pyx", line_length: int = 88) -> tuple[str, WrapReport]:
    """Format safe simple statements; explicitly report long statements retained."""
    try:
        import black
    except ImportError as exc:
        raise FormatError("--wrap requires optional Black in the selected environment or PYTHONPATH") from exc
    if line_length < 20:
        raise FormatError("line length must be at least 20")
    source = format_source(source, suffix)
    newline = "\r\n" if "\r\n" in source else "\n"
    source = source.replace("\r\n", "\n")
    tokens = _tokens(source)
    lines = source.splitlines(keepends=True)
    protected = _controls(tokens, lines)
    report = WrapReport()
    edits = []
    group = []
    for t in tokens:
        if t.type not in {tokenize.INDENT, tokenize.DEDENT, tokenize.ENDMARKER}:
            group.append(t)
        if t.type != tokenize.NEWLINE:
            continue
        significant = [x for x in group if x.type not in _LAYOUT and x.type != tokenize.COMMENT]
        if not significant:
            group = []
            continue
        start, end = significant[0].start[0], t.end[0]
        statement_tokens = [x for x in group if start <= x.start[0] <= end]
        group = []
        if not any(len(line.rstrip("\n")) > line_length for line in lines[start - 1:end]):
            continue
        content = "".join(lines[start - 1:end])
        indent = lines[start - 1][:significant[0].start[1]]
        reason = None
        if any(n in protected for n in range(start, end + 1)):
            reason = "format-controlled region"
        elif any(x.type == tokenize.COMMENT for x in statement_tokens):
            reason = "statement contains comments"
        elif any(
            x.start[0] != x.end[0] or tokenize.tok_name.get(x.type, "").startswith(("FSTRING", "TSTRING"))
            for x in significant
        ):
            reason = "multiline or interpolated string"
        elif "\t" in indent or "\\\n" in content:
            reason = "tabs or explicit continuation"
        elif any(x.type == tokenize.OP and x.string == ";" for x in significant):
            reason = "semicolon-separated statements"
        elif line_length - len(indent) < 20:
            reason = "insufficient width after indentation"
        if reason is not None:
            report.retained.append((start, reason))
            continue
        # Strip only the enclosing suite's indent, never literal string contents.
        dedented = "".join(line[len(indent):] if line.startswith(indent) else line for line in lines[start - 1:end])
        had_newline = dedented.endswith("\n")
        try:
            result = _black_statement(dedented, line_length - len(indent), black)
            if _black_statement(result, line_length - len(indent), black) != result:
                raise FormatError("Black-assisted layout is not idempotent")
        except (SyntaxError, ValueError, FormatError, black.InvalidInput) as exc:
            report.retained.append((start, str(exc).splitlines()[0]))
            continue
        if not had_newline:
            result = result.removesuffix("\n")
        result = "".join(indent + line if line.strip() else line for line in result.splitlines(keepends=True))
        if result != content:
            edits.append((start - 1, end, result))
            report.wrapped += 1
        if any(len(line) > line_length for line in result.splitlines()):
            report.retained.append((start, "Black cannot fit an indivisible token or unchanged expression"))

    # Include long comments that never belonged to a statement in the report.
    covered = {n for start, end, _ in edits for n in range(start + 1, end + 1)}
    for t in tokens:
        if t.type == tokenize.COMMENT and not lines[t.start[0] - 1][:t.start[1]].strip():
            if len(lines[t.start[0] - 1].rstrip("\n")) > line_length and t.start[0] not in covered:
                report.retained.append((t.start[0], "standalone comment"))
    for start, end, result in reversed(edits):
        lines[start:end] = [result]
    result = "".join(lines)
    if _cython_tokens(source) != _cython_tokens(result):
        raise FormatError("wrapping changes full-file Cython tokens; no output")
    before = [(t.type, t.string) for t in _tokens(source) if t.type != tokenize.NL]
    after = [(t.type, t.string) for t in _tokens(result) if t.type != tokenize.NL]
    if before != after:
        raise FormatError("wrapping changes full-file Python tokens; no output")
    parse_source, _ = _prepare_parse(result, _tokens(result))
    _parse(parse_source, suffix)
    return result.replace("\n", newline), report


def wrap_bytes(data: bytes, suffix: str = ".pyx", line_length: int = 88) -> tuple[bytes, WrapReport]:
    try:
        encoding, _ = tokenize.detect_encoding(io.BytesIO(data).readline)
        source = data.decode(encoding)
        if source.encode(encoding) != data:
            raise FormatError("source encoding is not byte-round-trippable")
        result, report = wrap_source(source, suffix, line_length)
        return result.encode(encoding), report
    except (SyntaxError, UnicodeError, LookupError) as exc:
        raise FormatError(f"cannot decode or encode source: {exc}") from exc
