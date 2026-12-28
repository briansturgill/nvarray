"""Catch kernel loops that a compiler has stopped turning into vector code.

Each compiler says which loops it made vectors of. `vectorized_loops/` keeps what
it said when the loops were last looked at, and this test fails when one is lost.

After a change that is meant to lose or rename a loop, look at the report and then
write a new record:

    python tests/test_vectorized_loops.py --update
"""

import os
import re
import subprocess
import sys
import tempfile
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import pytest

from kernel_compiler import BUILDS, KERNELS, Compiler, compiler_or_skip

RECORDS = Path(__file__).parent / "vectorized_loops"

# One vectorized loop: its kernel file, its text, and the function it ended up in.
Loop = tuple[str, str, str]


def report(compiler: Compiler, source: Path, build: str) -> dict[Loop, int]:
    """Compile one kernel file and count its vectorized loops."""
    with tempfile.TemporaryDirectory() as folder:
        output, target = Path(folder) / "report", Path(folder) / "kernel.obj"
        if compiler.kind == "msvc":
            found = _read_msvc(
                compiler.compile(source, target, build, "/Qvec-report:2")
            )
        elif compiler.kind == "gcc":
            wanted = f"-fdump-tree-vect-optimized={output}"
            compiler.compile(source, target, build, wanted)
            found = _read_gcc(_text(output))
        else:
            wanted = f"-foptimization-record-file={output}"
            passes = "-foptimization-record-passes=loop-vectorize"
            compiler.compile(source, target, build, wanted, passes)
            found = _read_clang(_text(output))
    # Loops of the standard library come and go with its version.
    return Counter(
        (source.name, _loop_text(Path(file).name, line), _plain_name(function))
        for function, file, line in found
        if Path(file).resolve().parent == KERNELS.resolve()
    )


def report_all(compiler: Compiler, build: str) -> dict[Loop, int]:
    """Compile every kernel file, several at a time."""
    total: Counter[Loop] = Counter()
    with ThreadPoolExecutor(os.cpu_count()) as pool:
        for loops in pool.map(
            lambda source: report(compiler, source, build), compiler.sources(build)
        ):
            total.update(loops)
    return total


def _text(path: Path) -> str:
    """Return a report, which is missing where there was nothing to say."""
    return path.read_text(errors="replace") if path.exists() else ""


def _read_gcc(text: str) -> set[tuple[str, str, int]]:
    """Read a -fdump-tree-vect-optimized file."""
    found, function = set(), ""
    for line in text.splitlines():
        if line.startswith(";; Function"):
            function = re.search(r"\((\S+?)[,)]", line)[1]
        elif match := re.match(r"(.+?):(\d+):\d+: optimized: loop vectorized", line):
            found.add((function, match[1], int(match[2])))
    return _demangle(found)


def _read_clang(text: str) -> set[tuple[str, str, int]]:
    """Read an optimization record, a stream of small YAML documents."""
    found = set()
    for remark in text.split("--- !")[1:]:
        if remark.startswith("Passed"):
            place = re.search(r"File: '?(.+?)'?,\s+Line: (\d+)", remark)
            function = re.search(r"^Function:\s+(\S+)", remark, re.MULTILINE)[1]
            found.add((function.strip("'\""), place[1], int(place[2])))
    return _demangle(found)


def _read_msvc(text: str) -> set[tuple[str, str, int]]:
    """Read what /Qvec-report:2 prints."""
    found, function = set(), ""
    for line in text.splitlines():
        if line.startswith("--- Analyzing function:"):
            function = line.partition(":")[2].strip()
        elif match := re.match(r"(.+?)\((\d+)\) ?: info C5001", line):
            found.add((function, match[1], int(match[2])))
    return found


def _demangle(found: set[tuple[str, str, int]]) -> set[tuple[str, str, int]]:
    """Give functions the names that are in the source."""
    names = sorted(
        {re.sub(r"\.(part|constprop|isra|cold)\.\d+", "", f[0]) for f in found}
    )
    # Apple puts one more underscore in front.
    asked = [re.sub(r"^__Z", "_Z", name) for name in names]
    plain = subprocess.run(
        ["c++filt"], input="\n".join(asked), capture_output=True, text=True, check=True
    ).stdout.splitlines()
    shown = dict(zip(names, plain))
    return {
        (shown[re.sub(r"\.(part|constprop|isra|cold)\.\d+", "", name)], file, line)
        for name, file, line in found
    }


def _plain_name(function: str) -> str:
    """Shorten a full signature to a name and its template arguments."""
    for noise in (
        "(anonymous namespace)::",
        "`anonymous namespace'::",
        "`anonymous-namespace'::",
    ):
        function = function.replace(noise, "")
    function = re.sub(r"\b(struct|enum|class|__cdecl|static)\s+", "", function)
    # MSVC numbers its lambdas, and writes 1 for true and a space in ">>".
    function = re.sub(r"<lambda_\w+>", "lambda", function).replace("> >", ">>")
    # The arguments start at the first parenthesis outside the angle brackets.
    depth = 0
    for at, letter in enumerate(function):
        depth += (letter == "<") - (letter == ">")
        if letter == "(" and not depth:
            function = function[:at]
            break
    # A return type may come first.
    depth = 0
    for at in range(len(function) - 1, -1, -1):
        depth += (function[at] == ">") - (function[at] == "<")
        if function[at] == " " and not depth:
            function = function[at + 1 :]
            break
    for wide, short in (
        ("unsigned char", "bool"),
        ("__int64", "int"),
        ("long long", "int"),
        ("long", "int"),
        ("true", "1"),
        ("false", "0"),
    ):
        function = re.sub(rf"\b{wide}\b", short, function)
    return re.sub(r",\s*", ", ", function)


_SOURCES: dict[str, list[str]] = {}


def _loop_text(file: str, line: int) -> str:
    """Return a loop as it is written, because line numbers move."""
    if file not in _SOURCES:
        _SOURCES[file] = (KERNELS / file).read_text(encoding="utf-8").splitlines()
    lines = _SOURCES[file]
    text = lines[line - 1].strip()
    # The first line of a plain counting loop says nothing about it.
    for following in lines[line : line + 3]:
        if len(text) > 100 or text.endswith((";", "}")):
            break
        text += " " + following.strip()
    return f"{file}: {text}"


def _write(path: Path, builds: dict[str, dict[Loop, int]]) -> None:
    """Write a record, one line for each loop in each function."""
    rows = [
        f"# Loops that {path.stem} makes vectors of. Written by",
        "#     python tests/test_vectorized_loops.py --update",
    ]
    for build, loops in builds.items():
        groups: dict[tuple[str, str], list[str]] = defaultdict(list)
        for (source, text, function), count in sorted(loops.items()):
            groups[source, text].append(function + (f" x{count}" if count > 1 else ""))
        for (source, text), functions in groups.items():
            rows += ["", f"[{build}] {source} | {text}"]
            rows += [f"    {function}" for function in functions]
    path.parent.mkdir(exist_ok=True)
    path.write_text("\n".join(rows) + "\n", encoding="utf-8", newline="\n")


def _read(path: Path, build: str) -> dict[Loop, int]:
    """Read back one build of a record."""
    loops: dict[Loop, int] = {}
    source = text = ""
    wanted = False
    for line in path.read_text(encoding="utf-8").splitlines():
        if line.startswith("["):
            wanted = line.startswith(f"[{build}] ")
            source, _, text = line.partition("] ")[2].partition(" | ")
        elif wanted and line.startswith("    "):
            function, _, count = line.strip().partition(" x")
            loops[source, text, function] = int(count or 1)
    return loops


def _lost(before: dict[Loop, int], after: dict[Loop, int]) -> list[str]:
    """Describe the loops of `before` that `after` has lost.

    A loop with new text is only a loss where its function now has fewer in all.
    Two builds of one compiler can disagree on whether to put a function into the one
    that calls it, so a loop may also move out of a function that has none left.
    """
    had: Counter[tuple[str, str]] = Counter()
    has: Counter[tuple[str, str]] = Counter()
    for loops, total in ((before, had), (after, has)):
        for (source, _, function), count in loops.items():
            total[source, function] += count
    moved = {loop[:2] for loop in after if loop not in before}
    groups: dict[tuple[str, str], list[str]] = defaultdict(list)
    for (source, text, function), count in sorted(before.items()):
        if (source, text) in moved and not has[source, function]:
            continue
        if after.get((source, text, function), 0) < count and (
            has[source, function] < had[source, function] or _is_written(text)
        ):
            groups[source, text].append(function)
    return [
        f"{source} | {text}\n    " + "\n    ".join(functions)
        for (source, text), functions in groups.items()
    ]


def _is_written(text: str) -> bool:
    """Return True if a loop still has the same text somewhere in its file."""
    file, _, loop = text.partition(": ")
    path = KERNELS / file
    return path.exists() and loop in " ".join(path.read_text(encoding="utf-8").split())


@pytest.mark.parametrize("build", BUILDS)
def test_loops_are_still_vectorized(build: str) -> None:
    compiler = compiler_or_skip(RECORDS)
    before = _read(RECORDS / compiler.record, build)
    assert before, f"{compiler.record} has no {build} loops"
    lost = _lost(before, report_all(compiler, build))
    assert not lost, (
        f"{compiler.name} {compiler.version} no longer makes vectors of these loops,"
        " or they were renamed:\n\n" + "\n".join(lost)
    )


def test_a_loop_may_move_between_functions() -> None:
    file, loop = "move.cpp", "move.cpp: for (; i < size; ++i) to[i] = from[-i];"
    apart, inside = (file, loop, "scatter_places<bool>"), (
        file,
        loop,
        "nvarray_scatter",
    )
    assert not _lost({inside: 1}, {apart: 1})
    assert not _lost({apart: 1}, {inside: 1})
    assert _lost({inside: 1}, {})
    # The function still has other loops, so this one didn't move with it.
    other = (file, "move.cpp: another loop", "nvarray_scatter")
    assert _lost({inside: 1, other: 1}, {apart: 1, other: 1})


def main() -> None:
    """Compare with the record, or write a new one."""
    compiler = Compiler()
    record = RECORDS / compiler.record
    builds = {build: report_all(compiler, build) for build in BUILDS}
    for build, loops in builds.items():
        print(f"{record.stem}, {build}: {sum(loops.values())} vector loops")
        if record.exists():
            lost = _lost(_read(record, build), loops)
            print("Lost:\n" + "\n".join(lost) if lost else "None lost")
    if "--update" in sys.argv[1:]:
        _write(record, builds)
        print(f"Wrote {record}")


if __name__ == "__main__":
    main()
