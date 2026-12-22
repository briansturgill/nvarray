"""Count generated Cython helper expressions inside a single native call on Linux.

Build only in a fresh directory. Start from the generated C++ of the
ordinary build. Each counter is thread-local and applies to one expression,
including a macro expansion if Cython emitted a fast path.
"""

import argparse
from collections import defaultdict
import hashlib
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import sysconfig

from path_generated import LOCATION, PYTHON, loop_python
from path_inventory import ROOT


def end_call(text, start):
    depth = 1
    quote = None
    escaped = False
    for i in range(start, len(text)):
        char = text[i]
        if quote:
            if escaped:
                escaped = False
            elif char == "\\":
                escaped = True
            elif char == quote:
                quote = None
        elif char in ("'", '"'):
            quote = char
        elif char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
            if depth == 0:
                return i + 1
    raise ValueError("multiline generated call requires review")


def instrument(line, records, tag, number):
    inserts = defaultdict(list)
    for match in PYTHON.finditer(line):
        start = match.start()
        if match[1] in ("_get", "_set"):
            start = line.rfind("((struct __pyx_vtabstruct_", 0, start)
            if start < 0 or not line[: match.start()].endswith("->__pyx_vtab)->"):
                raise ValueError("unrecognized generated storage call")
        end = end_call(line, match.end())
        index = len(records)
        records.append(dict(source=tag[0], line=tag[1], helper=match[1], cpp=number))
        inserts[start].append(f"(nv_probe[{index}]++, ")
        inserts[end].append(")")
    for offset in sorted(inserts, reverse=True):
        line = line[:offset] + "".join(inserts[offset]) + line[offset:]
    return line


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def build(source, target):
    source, target = source.resolve(), target.resolve()
    if sys.platform != "linux":
        raise ValueError(
            "This supplementary probe uses the Linux compiler configuration"
        )
    target.mkdir(parents=True)
    package = target / "nvarray"
    shutil.copytree(
        source / "nvarray",
        package,
        ignore=shutil.ignore_patterns("*.so", "*.pyd", "_core.cpp", "__pycache__"),
    )
    locations = {(r["source"], r["line"]) for r in loop_python(source)}
    generated = source / "nvarray/_core.cpp"
    tag = None
    records, lines = [], []
    for number, line in enumerate(generated.read_text().splitlines(keepends=True), 1):
        if match := LOCATION.search(line):
            tag = match.group(1), int(match.group(2))
        elif tag in locations and not line.lstrip().startswith(("*", "#", "/*")):
            line = instrument(line, records, tag, number)
        lines.append(line)
    assert {(r["source"], r["line"]) for r in records} == locations
    cpp = package / "_core.cpp"
    prefix = f"static thread_local unsigned long long nv_probe[{len(records)}];\n"
    prefix += 'extern "C" unsigned long long* nv_probe_data() {return nv_probe;}\n'
    cpp.write_text(prefix + "".join(lines))
    binary = package / ("_core" + sysconfig.get_config_var("EXT_SUFFIX"))
    flags = shlex.split(sysconfig.get_config_var("CXX")) + [
        "-std=c++17",
        "-DNDEBUG",
        "-fno-strict-overflow",
        "-O2",
        "-fPIC",
        "-pthread",
        "-I" + sysconfig.get_path("include"),
        "-Invarray",
        "-shared",
        "nvarray/_core.cpp",
        *sorted(
            str(f.relative_to(target)) for f in (package / "_kernels").glob("*.cpp")
        ),
        "-o",
        str(binary.relative_to(target)),
    ]
    evidence = dict(
        compiler=flags,
        generated=sha(generated),
        instrumented=sha(cpp),
        script=sha(Path(__file__)),
        records=records,
    )
    print(
        len(locations),
        "source positions,",
        len(records),
        "generated expressions",
        flush=True,
    )
    subprocess.run(flags, cwd=target, check=True)
    evidence["binary"] = sha(binary)
    evidence["sources"] = {
        str(f.relative_to(target)): sha(f)
        for f in sorted(package.rglob("*"))
        if f.is_file() and f not in (cpp, binary)
    }
    (target / "loop-build.json").write_text(json.dumps(evidence, indent=2) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("--source", type=Path, default=ROOT)
    args = parser.parse_args()
    build(args.source, args.target)
