"""Check the tests themselves. Run from the checkout, before a release.

    python tests/check_the_tests.py unreached    # lines no test runs
    python tests/check_the_tests.py faults       # break something: do the tests notice?

Both work on copies in a temporary folder, and look at the shared loops in
nvarray/_kernels. They need GCC or Clang, and gcov for the first. Speed is not looked at:
test_vectorized_loops.py and test_vector_speed.py do that.
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from functools import partial
from pathlib import Path
from typing import NamedTuple

ROOT = Path(__file__).resolve().parent.parent
KERNELS = Path("nvarray", "_kernels")
# Threads run on any machine, however few processors it has.
THREADS = "-DNVARRAY_LEAST_PROCESSORS=1"
# These two compile the loops themselves, or time them.
LEFT_OUT = ("test_vectorized_loops.py", "test_vector_speed.py", "test_benchmark.py")
GCOV = "xcrun llvm-cov gcov" if sys.platform == "darwin" else "gcov"

# These find most faults in a few seconds.
FIRST = ("test_rare_paths.py", "test_native_loops.py", "test_perf_kernels.py")


class Fault(NamedTuple):
    """One wrong turn in the source, and what it stands for."""

    what: str
    file: str
    right: str
    wrong: str


# `right` has to be in the file exactly once.
FAULTS = [
    Fault("shifts of 63 and more", "calculate.cpp", "uint(b) > 63 ? 63", "uint(b) > 63 ? 62"),
    Fault("a NaN is false", "calculate.cpp", "*static_cast<const uint *>(number) << 1;", "*static_cast<const double *>(number) > 0;"),
    Fault("bools that are not equal", "compare.cpp", "return byte(a ^ b);", "return byte(a | b);"),
    Fault("tail after the native larger or smaller", "extreme.cpp", "out + done, size - done)", "out + done, size - done - 1)"),
    Fault("no overflow for the lowest number // -1", "divmod.cpp", "volatile double big = 1e308,", "volatile double big = 1,"),
    Fault("last batch of // is one short", "divmod.cpp", "size - start < batch ? size - start : batch;", "size - start < batch ? size - start - (size > 300) : batch;"),
    Fault("NaN hidden by a later number", "fold.cpp", "if (is_nan(here)) break;", ""),
    Fault("wrong block for argmax", "fold.cpp", "a += place * step, size -= place;", "a += place * step, size -= place, place += size == 512;"),
    Fault("last zero for the first", "fold.cpp", "if (*answer == 0) *answer = first_zero(source, dims, ndim);", "if (*answer == 0) *answer = 0.0;"),
    Fault("sums added up in another order", "fold.cpp", "((part[0] + part[1]) + (part[2] + part[3])) + ((part[4] + part[5]) + (part[6] + part[7]))", "((part[0] + part[2]) + (part[1] + part[3])) + ((part[4] + part[5]) + (part[6] + part[7]))"),
    Fault("later column wins a tie", "native.h", "const auto test = wins<Largest>(A(), top[p * Vectors + v], top[v]);", "const auto test = wins<!Largest>(A(), top[v], top[p * Vectors + v]);"),
    Fault("rows left over in argmax", "native.h", "for (Py_ssize_t i = Parts * part; i < rows; ++i)", "for (Py_ssize_t i = Parts * part + 1; i < rows; ++i)"),
    Fault("reversed columns the wrong way", "native.h", "out_step = -out_step, step = 1;", "step = 1;"),
    Fault("last bytes of a short copy", "move.cpp", "static_cast<char *>(to) + bytes - Half, last, Half", "static_cast<char *>(to) + bytes - Half, last, Half - 1"),
    Fault("two bytes changed about", "move.cpp", "x = (x >> 32) | (x << 32);", ""),
    Fault("dirty bools", "choose.cpp", "((from[i] < 1 ? from[i] : 1) & mask[i])", "(from[i] & mask[i])"),
    Fault("infinity close to anything", "choose.cpp", "answer[i] = PAIRS_CHOOSE(size_y[i] <= DBL_MAX, answer[i], 0.0);", ";"),
    Fault("tail of a product", "product.cpp", "for (Py_ssize_t i = whole; i < size; ++i)", "for (Py_ssize_t i = whole + 1; i < size; ++i)"),
    Fault("odd rows of a matrix product", "product.cpp", "for (; count; --count, ++factors", "for (; count > 1; --count, ++factors"),
    Fault("rounding lost from a norm", "norm.cpp", "lost[k] += (before - (after - added)) + (term - added);", ""),
    Fault("-0.0 before 0.0", "sort.cpp", "if (!(bits << 1)) return sign;", ""),
    Fault("equal numbers change places", "sort.cpp", "at && key(x) < key(to[at - 1])", "at && key(x) <= key(to[at - 1])"),
    Fault("one byte of a long sort", "sort.cpp", "shift < 64; shift += 8", "shift < 56; shift += 8"),
    Fault("near place not moved back", "search.cpp", "place[k] += low;", ";"),
    Fault("NaN beside an infinity", "search.cpp", "if (y != y && y0 == y1) y = y0;", ""),
    Fault("infinite half floats", "conversion.cpp", "std::numeric_limits<double>::infinity()", "65536.0"),
    Fault("index past the end", "places.cpp", "uint64_t(indices[i]) >= total", "uint64_t(indices[i]) > total"),
    Fault("other bytes than one in a mask", "places.cpp", "(((eight[0] & most) + most) | eight[0]) >> 7 & low", "eight[0] & low"),
    Fault("no room for eight places", "places.cpp", "done + 8 <= count ? 8", "done + 7 <= count ? 8"),
    Fault("one infinity for the other", "single.cpp", "question<native::minus_infinity,", "question<native::plus_infinity,"),
    Fault("a worker's warning is lost", "threads.cpp", "completed[i].flags = float_status();", "completed[i].flags = 0;"),
    Fault("last part of a job for threads", "threads.cpp", "part == workers ? job.size - from : job.chunk", "job.chunk"),
]  # fmt: skip


def checkout(folder: Path) -> Path:
    """Copy what a build and the tests need."""
    ignored = shutil.ignore_patterns(
        "__pycache__", "_core.cpp", "*.so", "*.pyd", "*.html", "build"
    )
    for name in ("nvarray", "tests", "benchmarks", "AI Files"):
        shutil.copytree(ROOT / name, folder / name, ignore=ignored)
    for file in ROOT.iterdir():
        if file.is_file():
            shutil.copy2(file, folder / file.name)
    return folder


def build(folder: Path, flags: str, linker: str = "") -> bool:
    """Build nvarray there. Say what went wrong if it doesn't."""
    environment = {**os.environ, "CXXFLAGS": flags, "LDFLAGS": linker}
    done = subprocess.run(
        [sys.executable, "setup.py", "build_ext", "--inplace", "-j2"],
        cwd=folder,
        env=environment,
        capture_output=True,
        text=True,
    )
    if done.returncode:
        print("\n".join(done.stderr.splitlines()[-15:]))
    return not done.returncode


def failure(folder: Path, *tests: str, stop: bool = True) -> str:
    """Run tests there, and return the name of the first that fails, or nothing."""
    options = ["-q", "--benchmark-disable", *(["-x"] if stop else [])]
    done = subprocess.run(
        [sys.executable, "-m", "pytest", *options, *tests],
        cwd=folder,
        env={**os.environ, "PYTHONPATH": str(folder)},
        capture_output=True,
        text=True,
    )
    if done.returncode in (0, 5):
        return ""
    found = re.search(r"^(?:FAILED|ERROR) (.*?)(?: - .*)?$", done.stdout, re.MULTILINE)
    return found[1] if found else f"pytest stopped with {done.returncode}"


def test_files(folder: Path) -> list[str]:
    """List the test files, the most telling first, and then the largest."""
    files = [f for f in (folder / "tests").glob("test_*.py") if f.name not in LEFT_OUT]
    files.sort(key=lambda file: (file.name not in FIRST, -file.stat().st_size))
    return [f"tests/{file.name}" for file in files]


def unreached(jobs: int) -> int:
    """Print the lines of the shared loops that the tests run in no build."""
    counts: dict[tuple[str, int], int] = defaultdict(int)
    source: dict[tuple[str, int], str] = {}
    for common in (False, True):
        with tempfile.TemporaryDirectory(prefix="nvarray-unreached-") as name:
            folder = checkout(Path(name).resolve())
            flags = f"-O1 --coverage -fno-inline {THREADS}"
            print(
                "Building with counters,", "common loops only" if common else "native"
            )
            if not build(
                folder,
                f"{flags} -DNVARRAY_COMMON_KERNELS=1" if common else flags,
                "--coverage",
            ):
                return 2
            files = test_files(folder)
            with ThreadPoolExecutor(jobs) as pool:
                parts = [files[n::jobs] for n in range(jobs) if files[n::jobs]]
                run = partial(failure, folder, stop=False)
                failed = [f for f in pool.map(lambda part: run(*part), parts) if f]
            if failed:
                # Not a fault in nvarray: Apple Clang compares differently with counters.
                print("With counters in, these fail:", *failed, sep="\n  ")
            for data in folder.rglob("*.gcda"):
                # Clang's own program takes the same arguments.
                listing = subprocess.run(
                    [
                        *os.environ.get("GCOV", GCOV).split(),
                        "-t",
                        "-o",
                        str(data),
                        str(data),
                    ],
                    cwd=folder,
                    capture_output=True,
                    text=True,
                ).stdout
                file = ""
                for line in listing.splitlines():
                    count, _, rest = line.partition(":")
                    number, _, text = rest.partition(":")
                    if text.startswith("Source:"):
                        file = text[7:]
                    elif "_kernels" in file and number.strip().isdigit():
                        count = count.strip().rstrip("*")
                        if count and count != "-":
                            place = Path(file).name, int(number)
                            counts[place] += 0 if count[0] in "#=" else 1
                            source[place] = text.strip()
    if not counts:
        print("gcov found nothing. Set GCOV to the one that belongs to the compiler.")
        return 2
    missed = sorted(place for place, count in counts.items() if not count)
    print(
        f"\nThe tests run {len(counts) - len(missed)} of {len(counts)} lines. Not these:"
    )
    for place in missed:
        print(f"{place[0]}:{place[1]}: {source[place]}")
    return 0


def faults(jobs: int, wanted: str) -> int:
    """Put in one fault at a time, and list those that every test lets pass."""
    chosen = [fault for fault in FAULTS if wanted in fault.what or wanted == fault.file]
    for fault in chosen:
        if (ROOT / KERNELS / fault.file).read_text().count(fault.right) != 1:
            print(f"{fault.file} has changed: look at the fault '{fault.what}' again")
            return 2
    flags = f"-O1 {THREADS}"
    with tempfile.TemporaryDirectory(prefix="nvarray-faults-") as name:
        first = checkout(Path(name).resolve() / "0")
        print("Building, and running the tests without a fault")
        if not build(first, flags):
            return 2
        files = test_files(first)
        with ThreadPoolExecutor(jobs) as pool:
            parts = [files[n::jobs] for n in range(jobs) if files[n::jobs]]
            failed = [
                f for f in pool.map(lambda part: failure(first, *part), parts) if f
            ]
        if failed:
            print("The tests have to pass first:", *failed, sep="\n  ")
            return 2
        copies = [first]
        for n in range(1, jobs):
            # With the times of the files, so that only what changes is built again.
            copies.append(Path(shutil.copytree(first, first.parent / str(n))))

        def try_one(fault: Fault) -> tuple[Fault, str]:
            folder = copies.pop()
            file = folder / KERNELS / fault.file
            text = file.read_text()
            file.write_text(text.replace(fault.right, fault.wrong))
            try:
                if not build(folder, flags):
                    return fault, "it does not compile"
                # Worker threads can be too busy to take part, so a miss gets a second try.
                found = failure(folder, *files) or failure(folder, *files[: len(FIRST)])
                return fault, found
            finally:
                file.write_text(text)
                copies.append(folder)

        passed = 0
        with ThreadPoolExecutor(jobs) as pool:
            for fault, found in pool.map(try_one, chosen):
                passed += not found
                print(
                    f"{'caught' if found else 'MISSED'}  {fault.what}: {found or 'no test failed'}",
                    flush=True,
                )
    print(f"\n{len(chosen) - passed} of {len(chosen)} faults were caught.")
    return int(passed > 0)


def main() -> int:
    """Read the command line."""
    parser = argparse.ArgumentParser(description="Check nvarray's tests.")
    parser.add_argument("what", choices=("unreached", "faults"))
    parser.add_argument("--jobs", type=int, default=min(4, os.cpu_count() or 1))
    parser.add_argument(
        "--only", default="", help="part of a fault's name, or its file"
    )
    given = parser.parse_args()
    if sys.platform == "win32":
        parser.error("this needs GCC or Clang")
    return (
        unreached(given.jobs)
        if given.what == "unreached"
        else faults(given.jobs, given.only)
    )


if __name__ == "__main__":
    sys.exit(main())
