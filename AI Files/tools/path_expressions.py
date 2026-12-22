"""Locate Cython conditional expressions and comprehension filters.

Token positions distinguish an expression's condition from an if statement,
including conditions that continue on subsequent physical lines. C++ code
embedded in a Cython string is a STRING token and is deliberately skipped.
"""

from io import StringIO
import re
from tokenize import COMMENT, ENDMARKER, NAME, NL, NEWLINE, OP, generate_tokens
from typing import NamedTuple


class ExpressionCondition(NamedTuple):
    line: int
    column: int
    start: tuple[int, int]
    end: tuple[int, int]
    text: str


def expression_conditions(text):
    """Yield expression conditions in source order, retaining token columns."""
    lines = text.splitlines(keepends=True)
    tokens = [
        t
        for t in generate_tokens(StringIO(text).readline)
        if t.type not in (COMMENT, NL)
    ]
    depth = 0
    depths = []
    for token in tokens:
        depths.append(depth)
        if token.type == OP:
            if token.string in ("(", "[", "{"):
                depth += 1
            elif token.string in (")", "]", "}"):
                depth -= 1
    for index, token in enumerate(tokens):
        if token.type != NAME or token.string != "if":
            continue
        line, column = token.start
        leading = not lines[line - 1][:column].strip()
        if leading and depths[index] == 0:
            continue
        start = tokens[index + 1].start
        for following in range(index + 1, len(tokens)):
            item = tokens[following]
            if depths[following] < depths[index] or (
                depths[following] == depths[index]
                and (
                    item.type in (NEWLINE, ENDMARKER)
                    or item.type == NAME
                    and item.string in ("else", "for", "if")
                    or item.type == OP
                    and item.string in (",", ":", ";", ")", "]", "}")
                )
            ):
                end = item.start
                if start >= end:
                    break
                if start[0] == end[0]:
                    condition = lines[start[0] - 1][start[1] : end[1]]
                else:
                    condition = (
                        lines[start[0] - 1][start[1] :]
                        + "".join(lines[start[0] : end[0] - 1])
                        + lines[end[0] - 1][: end[1]]
                    )
                yield ExpressionCondition(
                    line, 0 if leading else column + 1, start, end, condition.strip()
                )
                break


def statement_conditions(text):
    """Map multiline Cython if/elif statements to their terminating colon.

    A tokenized scan handles calls, subscripts, literal punctuation and
    explicit continuation. Embedded C++ strings remain single tokens.
    """
    lines = text.splitlines()
    depth = 0
    current = None
    for token in generate_tokens(StringIO(text).readline):
        if token.type == NAME and token.string in ("if", "elif") and depth == 0:
            line, column = token.start
            if not lines[line - 1][:column].strip():
                current = line
        if token.type != OP:
            continue
        if token.string == ":" and depth == 0 and current is not None:
            if token.start[0] != current:
                yield current, token.start[0]
            current = None
        elif token.string in ("(", "[", "{"):
            depth += 1
        elif token.string in (")", "]", "}"):
            depth -= 1


class ComprehensionLoop(NamedTuple):
    line: int
    column: int
    end: tuple[int, int]
    text: str


def comprehension_loops(text):
    """Locate generator and comprehension iterables before any filters."""
    tokens = [
        t
        for t in generate_tokens(StringIO(text).readline)
        if t.type not in (COMMENT, NL)
    ]
    depth = 0
    depths = []
    for token in tokens:
        depths.append(depth)
        if token.type == OP:
            if token.string in ("(", "[", "{"):
                depth += 1
            elif token.string in (")", "]", "}"):
                depth -= 1
    lines = text.splitlines(keepends=True)
    for index, token in enumerate(tokens):
        if token.type != NAME or token.string != "for" or depths[index] == 0:
            continue
        line, column = token.start
        found_in = False
        for following in range(index + 1, len(tokens)):
            item = tokens[following]
            if depths[following] < depths[index]:
                break
            if depths[following] != depths[index]:
                continue
            if item.type == NAME and item.string == "in" and not found_in:
                found_in = True
                continue
            if not found_in:
                continue
            if (
                item.type in (NEWLINE, ENDMARKER)
                or (item.type == NAME and item.string in ("else", "for", "if"))
                or (item.type == OP and item.string in (",", ":", ";", ")", "]", "}"))
            ):
                end = item.start
                if line == end[0]:
                    clause = lines[line - 1][column : end[1]]
                else:
                    clause = (
                        lines[line - 1][column:]
                        + "".join(lines[line : end[0] - 1])
                        + lines[end[0] - 1][: end[1]]
                    )
                yield ComprehensionLoop(line, column + 1, end, clause.strip())
                break


def native_inline_guard_column(line):
    """Return the column of an if statement used as a native for body."""
    match = re.match(r"^\s*for\s*\(.*\)\s+(if\s*\()", line)
    return match.start(1) + 1 if match else None
