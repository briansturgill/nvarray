"""Conservative, token-preserving formatting for Cython source files."""

from __future__ import annotations

import io
import re
import token
import tokenize

from Cython.Compiler import Errors
from Cython.Compiler.Scanning import PyrexScanner, StringSourceDescriptor
from Cython.Compiler.TreeFragment import StringParseContext, parse_from_strings


class FormatError(Exception):
    """Source cannot be formatted safely."""


_INCLUDE = re.compile(
    r"""^[ \t]*include[ \t]+(?:'[^'\r\n]*'|"[^"\r\n]*")[ \t]*(?:\#.*)?$"""
)
_CONTROL = re.compile(
    r"(?:^#\s*|[;#]\s*)(?:fmt:\s*(off|on|skip)|yapf:\s*(disable|enable))(?=$|[\s;#])",
    re.IGNORECASE,
)
_BINARY = {"=", "==", "!=", "<=", ">=", "+=", "-=", "*=", "/=", "//=", "%=", "&=", "|=", "^=", ">>=", "<<=", "**="}
_IGNORED = {tokenize.INDENT, tokenize.DEDENT, tokenize.NEWLINE, tokenize.NL, tokenize.ENDMARKER}


def _tokens(source: str) -> list[tokenize.TokenInfo]:
    try:
        return list(tokenize.generate_tokens(io.StringIO(source).readline))
    except (tokenize.TokenError, IndentationError, SyntaxError) as exc:
        raise FormatError(f"cannot tokenize source: {exc}") from exc


def _controls(tokens: list[tokenize.TokenInfo], lines: list[str]) -> set[int]:
    protected: set[int] = set()
    off = False
    statement_start = 1
    skip_lines: set[int] = set()
    depth = 0
    for t in tokens:
        line = t.start[0]
        if t.type == tokenize.OP:
            if t.string in "([{":
                depth += 1
            elif t.string in ")]}":
                depth -= 1
        if t.type == tokenize.COMMENT:
            if re.search(r"(?:^#\s*|[;#]\s*)autopep8:\s*(?:off|on)\b", t.string, re.IGNORECASE):
                raise FormatError(f"line {line}: autopep8 format controls are unsupported")
            matches = list(_CONTROL.finditer(t.string))
            if len(matches) > 1:
                raise FormatError(f"line {line}: multiple format controls in one comment")
            if matches:
                action = (matches[0].group(1) or matches[0].group(2)).lower()
                action = {"disable": "off", "enable": "on"}.get(action, action)
                if action == "skip":
                    skip_lines.add(line)
                else:
                    if depth or lines[line - 1][: t.start[1]].strip():
                        raise FormatError(f"line {line}: fmt: {action} must be a standalone comment outside brackets")
                    if (action == "off") == off:
                        raise FormatError(f"line {line}: unmatched or nested fmt: {action}")
                    off = action == "off"
                    protected.add(line)
        if off:
            protected.add(line)
        if t.type == tokenize.NEWLINE:
            if any(statement_start <= n <= t.end[0] for n in skip_lines):
                protected.update(range(statement_start, t.end[0] + 1))
            statement_start = t.end[0] + 1
    if off:
        raise FormatError("unclosed fmt: off")
    protected.update(skip_lines)
    return protected


def _prepare_parse(source: str, tokens: list[tokenize.TokenInfo]) -> tuple[str, set[int]]:
    lines = source.splitlines(keepends=True)
    included: set[int] = set()
    first: dict[int, tokenize.TokenInfo] = {}
    for t in tokens:
        if t.type == tokenize.NAME and t.string in {"DEF", "IF", "ELIF", "ELSE"}:
            raise FormatError(f"line {t.start[0]}: Cython compile-time statements are unsupported")
        if t.type not in _IGNORED and t.type != tokenize.COMMENT:
            first.setdefault(t.start[0], t)
    for line, t in first.items():
        if t.type != tokenize.NAME:
            continue
        if t.string == "include":
            content = lines[line - 1].removesuffix("\n")
            if not _INCLUDE.fullmatch(content):
                raise FormatError(f"line {line}: unsupported include; expected a standalone literal include")
            indent = content[: len(content) - len(content.lstrip(" \t"))]
            lines[line - 1] = indent + "pass" + ("\n" if lines[line - 1].endswith("\n") else "")
            included.add(line)
    return "".join(lines), included


def _parse(source: str, suffix: str) -> None:
    with Errors.local_errors(ignore=True) as errors:
        try:
            parse_from_strings("cython_format", source, level="module_pxd" if suffix == ".pxd" else None)
        except Exception as exc:
            raise FormatError(f"Cython parser rejected source: {exc}") from exc
        if errors:
            raise FormatError(f"Cython parser rejected source: {errors[0]}")


def _cython_tokens(source: str) -> list[tuple[str, str]]:
    context = StringParseContext("cython_format")
    scope = context.find_module("cython_format", need_pxd=False)
    with Errors.local_errors(ignore=True) as errors:
        try:
            scanner = PyrexScanner(
                io.StringIO(source), StringSourceDescriptor("cython_format", source),
                scope=scope, context=context, source_encoding="UTF-8",
            )
            result = []
            while True:
                result.append((scanner.sy, scanner.systring))
                if scanner.sy == "EOF":
                    break
                scanner.next()
        except Exception as exc:
            raise FormatError(f"Cython scanner rejected source: {exc}") from exc
        if errors:
            raise FormatError(f"Cython scanner rejected source: {errors[0]}")
        return result


def _signature(tokens: list[tokenize.TokenInfo]) -> list[tuple[int, str]]:
    return [(t.type, t.string) for t in tokens]


def format_source(source: str, suffix: str = ".pyx") -> str:
    """Format Unicode source while preserving its original newline convention."""
    if suffix not in {".pyx", ".pxi", ".pxd"}:
        raise FormatError(f"unsupported extension: {suffix}")
    if "\r" in source.replace("\r\n", ""):
        raise FormatError("bare CR line endings are unsupported")
    if "\r\n" in source and "\n" in source.replace("\r\n", ""):
        raise FormatError("mixed LF and CRLF line endings are unsupported")
    newline = "\r\n" if "\r\n" in source else "\n"
    source = source.replace("\r\n", "\n")
    tokens = _tokens(source)
    lines = source.splitlines(keepends=True)
    protected = _controls(tokens, lines)
    parse_source, includes = _prepare_parse(source, tokens)
    protected.update(includes)
    _parse(parse_source, suffix)
    cython_before = _cython_tokens(source)

    edits: list[tuple[int, int, int, str]] = []
    previous = None
    previous_in_string = False
    brackets: list[str] = []
    fstring_depth = 0
    for t in tokens:
        name = token.tok_name.get(t.type, "")
        starts_string = name in {"FSTRING_START", "TSTRING_START"}
        if starts_string:
            fstring_depth += 1
        in_string = fstring_depth > 0
        if name in {"FSTRING_END", "TSTRING_END"}:
            fstring_depth -= 1
        if t.type in _IGNORED or t.type == tokenize.COMMENT:
            previous = None
            previous_in_string = False
            continue
        if (previous is not None and (not in_string or (starts_string and fstring_depth == 1))
                and not previous_in_string and t.start[0] == previous.end[0]):
            line = t.start[0]
            gap = lines[line - 1][previous.end[1]:t.start[1]]
            if line not in protected and not gap.strip() and all(c in " \t" for c in gap):
                left, right = previous.string, t.string
                desired = None
                if right == ",":
                    desired = ""
                elif left == "," and right not in ")]}":
                    desired = " "
                elif left in _BINARY or right in _BINARY:
                    op = left if left in _BINARY else right
                    # Black uses compact keyword/default arguments. Keep annotations conservative.
                    desired = "" if op == "=" and brackets and brackets[-1] == "(" else " "
                if desired is not None and gap != desired:
                    edits.append((line - 1, previous.end[1], t.start[1], desired))
        if t.type == tokenize.OP:
            if t.string in "([{":
                brackets.append(t.string)
            elif t.string in ")]}" and brackets:
                brackets.pop()
        previous = t
        previous_in_string = in_string and fstring_depth > 0

    for line, start, end, replacement in reversed(edits):
        lines[line] = lines[line][:start] + replacement + lines[line][end:]
    result = "".join(lines)
    after_tokens = _tokens(result)
    if _signature(tokens) != _signature(after_tokens):
        raise FormatError("formatting would change Python tokenization")
    if cython_before != _cython_tokens(result):
        raise FormatError("formatting would change Cython tokenization")
    parse_result, after_includes = _prepare_parse(result, after_tokens)
    if includes != after_includes:
        raise FormatError("formatting would change include statements")
    _parse(parse_result, suffix)
    return result.replace("\n", newline)


def format_bytes(data: bytes, suffix: str = ".pyx") -> bytes:
    """Respect PEP 263 source encoding and preserve a UTF-8 BOM."""
    try:
        encoding, _ = tokenize.detect_encoding(io.BytesIO(data).readline)
        source = data.decode(encoding)
        if source.encode(encoding) != data:
            raise FormatError("source encoding is not byte-round-trippable")
        return format_source(source, suffix).encode(encoding)
    except (SyntaxError, UnicodeError, LookupError) as exc:
        raise FormatError(f"cannot decode or encode source: {exc}") from exc
