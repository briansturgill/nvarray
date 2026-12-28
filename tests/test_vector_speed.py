"""Catch kernels that gain nothing from being vector code any more.

A compiler can make a vector of a loop and make it slower. This builds the kernels
twice, with vector code and without, times both, and compares the gain with the one
in `vector_speed/`. Only a clear miss counts, and only if timing it again a few times
gives much the same.

A short loop can take twice as long just because of where it ends up in the program.
So the kernels are linked in three different orders, and the best time counts.

After a change that is meant to change the gain, write a new record:

    python tests/test_vector_speed.py --update
"""

import os
import re
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import pytest

from kernel_compiler import BUILDS, KERNELS, Compiler, compiler_or_skip

RECORDS = Path(__file__).parent / "vector_speed"
# Reading arrays from outside needs the rest of Python. The library has vectors of its own.
OTHERS = {"conversion", "library"}

Gains = dict[str, float]
# Some programs with vector code, and as many without.
Programs = tuple[list[Path], list[Path]]


def build_both(compiler: Compiler, build: str, folder: Path) -> Programs:
    """Build the timing programs with vector code and without."""
    jobs = []
    for name in ("vectors", "plain"):
        where = folder / name
        where.mkdir()
        for path in [*KERNELS.iterdir(), Path(__file__).parent / "kernel_speed.cpp"]:
            text = path.read_text(encoding="utf-8")
            if name == "plain":
                text = _without_vectors(compiler, text)
            (where / path.name).write_text(text, encoding="utf-8")
        sources = [p.name for p in compiler.sources(build) if p.stem not in OTHERS]
        for source in [*sources, "kernel_speed.cpp"]:
            jobs.append((where / source, (where / source).with_suffix(".obj")))
    # GCC's pragmas are gone from the plain copy, so these reach every loop.
    extra = {"gcc": ["-fno-tree-vectorize", "-fno-tree-slp-vectorize"]}.get(
        compiler.kind, ["-fno-vectorize", "-fno-slp-vectorize"]
    )

    def compile_one(job: tuple[Path, Path]) -> None:
        flags = (
            []
            if compiler.kind == "msvc"
            else ["-falign-functions=64", "-falign-loops=64"]
        )
        if flags and job[0].parent.name == "plain":
            flags += extra
        compiler.compile(*job, build, *flags)

    with ThreadPoolExecutor(os.cpu_count()) as pool:
        list(pool.map(compile_one, jobs))
    return _link(compiler, folder / "vectors"), _link(compiler, folder / "plain")


def _link(compiler: Compiler, folder: Path) -> list[Path]:
    """Link what was compiled in three orders."""
    objects = sorted(folder.glob("*.obj"))
    middle = len(objects) // 2
    orders = [objects, objects[::-1], objects[middle:] + objects[:middle]]
    programs = [folder / f"speed{i}.exe" for i in range(len(orders))]
    for order, program in zip(orders, programs):
        compiler.link(order, program)
    return programs


def _without_vectors(compiler: Compiler, text: str) -> str:
    """Take out what asks for vector code, or ask for none."""
    if compiler.kind == "msvc":
        # It has no option for this, only a word before each loop with a counter.
        # It allows none in a constexpr function, so those are left as they are.
        loop = r"\bfor \((?![^;=]*\s:\s)"
        plain, done = "", 0
        for start, stop in _constexpr_functions(text):
            plain += re.sub(loop, "__pragma(loop(no_vector)) for (", text[done:start])
            plain += text[start:stop]
            done = stop
        return plain + re.sub(loop, "__pragma(loop(no_vector)) for (", text[done:])
    text = re.sub(r"(?m)^#pragma GCC optimize.*$", "", text)
    return text.replace("vectorize(assume_safety)", "vectorize(disable)")


def _constexpr_functions(text: str) -> list[tuple[int, int]]:
    """Find where each constexpr function starts and stops."""
    found: list[tuple[int, int]] = []
    head = r"(?<!if )constexpr [^;={}]*\([^;{}]*\)[^;{}]*\{"
    for match in re.finditer(head, text):
        if found and match.start() < found[-1][1]:
            continue
        stop, depth = match.end(), 1
        while depth:
            depth += (text[stop] == "{") - (text[stop] == "}")
            stop += 1
        found.append((match.start(), stop))
    return found


def gains(programs: Programs, names: list[str] = []) -> Gains:
    """Time the programs in turn and return how many times faster vectors are."""
    best: list[dict[str, float]] = [{}, {}]
    # Windows looks for Python's own library along the PATH.
    path = os.pathsep.join([sys.base_prefix, os.environ.get("PATH", "")])
    for pair in zip(*programs):
        for program, times in zip(pair, best):
            printed = subprocess.run(
                [str(program), *names],
                capture_output=True,
                text=True,
                check=True,
                env={**os.environ, "PATH": path},
            ).stdout
            for line in printed.splitlines():
                name, spent = line.split("\t")
                times[name] = min(float(spent), times.get(name, float("inf")))
    # One compiler sees through a loop or two and then there is nothing to time.
    return {
        name: best[1][name] / spent
        for name, spent in best[0].items()
        if spent >= 1 and best[1][name] >= 1
    }


def _missed(before: Gains, now: Gains) -> list[str]:
    """Name what has clearly lost its gain. Where there was hardly any, nothing can be lost."""
    return [
        name
        for name, gain in now.items()
        if before.get(name, 0) >= 1.5 and gain < min(1.15, 0.6 * before[name])
    ]


def lost_gains(programs: Programs, before: Gains) -> list[str]:
    """Describe the misses that every new timing agrees with."""
    first = last = gains(programs)
    names = _missed(before, first)
    for _ in range(4):
        if not names:
            break
        # A busy machine can be slow for a while. A lost vector stays lost.
        time.sleep(2)
        last = gains(programs, names)
        names = [
            name
            for name in _missed(before, last)
            if 0.75 < first[name] / last[name] < 1.33
        ]
    return [
        f"{name}: {before[name]:.1f}x, now {first[name]:.1f}x and {last[name]:.1f}x"
        for name in names
    ]


def _read(path: Path, build: str) -> Gains:
    """Read back one build of a record."""
    rows = (line.split("\t") for line in path.read_text(encoding="utf-8").splitlines())
    return {row[1]: float(row[2]) for row in rows if row[0] == build}


def _write(path: Path, builds: dict[str, Gains]) -> None:
    """Write a record, one line for each timing."""
    rows = [
        f"# How many times faster {path.stem} is with vector code. Written by",
        "#     python tests/test_vector_speed.py --update",
    ]
    for build, found in builds.items():
        rows += [f"{build}\t{name}\t{gain:.2f}" for name, gain in found.items()]
    path.parent.mkdir(exist_ok=True)
    path.write_text("\n".join(rows) + "\n", encoding="utf-8", newline="\n")


@pytest.mark.parametrize("build", BUILDS)
def test_vectors_still_pay(build: str, tmp_path: Path) -> None:
    compiler = compiler_or_skip(RECORDS)
    before = _read(RECORDS / compiler.record, build)
    lost = lost_gains(build_both(compiler, build, tmp_path), before)
    assert not lost, "Vector code no longer pays:\n" + "\n".join(lost)


def main() -> None:
    """Show what gains the least, compare with the record, or write a new one."""
    import tempfile

    compiler = Compiler()
    record = RECORDS / compiler.record
    builds = {}
    for build in BUILDS:
        with tempfile.TemporaryDirectory() as folder:
            programs = build_both(compiler, build, Path(folder))
            found = builds[build] = gains(programs)
            order = sorted(found, key=found.get)
            print(
                f"{record.stem}, {build}: {len(order)} timings, the usual gain is"
                f" {found[order[len(order) // 2]]:.1f}x. The least:"
            )
            for name in order[:15]:
                print(f"    {found[name]:.2f}x  {name}")
            if record.exists():
                lost = lost_gains(programs, _read(record, build))
                print("Lost:\n" + "\n".join(lost) if lost else "None lost")
    if "--update" in sys.argv[1:]:
        _write(record, builds)
        print(f"Wrote {record}")


if __name__ == "__main__":
    main()
