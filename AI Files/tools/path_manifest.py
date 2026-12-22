"""Freeze collected evidence for the five-host path audit.

This command records hashes. Run path_coverage.py against its output to
independently verify the compiled source identities and measurement joins.
"""
import argparse
import json
from pathlib import Path

from path_coverage import EVIDENCE, HOSTS, MODES, ROOT, RUN_TOOLS, sha, document


HOST_INFO = {
    "fluffy": ("aarch64_linux_fluffy", "fluffy", "aarch64-linux"),
    "fred": ("arm64_windows_fred", "fred", "arm64-windows"),
    "bill": ("amd64_windows_bill", "bill", "amd64-windows"),
    "theburrow": ("arm64_darwin_imac.local", "imac.local", "arm64-darwin"),
    "george2": ("x86_64_linux_george2", "george2", "x86_64-linux"),
}
DERIVED = {"summary.json", "bindings.csv.gz", "site-review.csv.gz", "skips.csv.gz"}


def manifest(base):
    profiles = {}
    for host in HOSTS:
        suffix, node, platform = HOST_INFO[host]
        for mode in MODES:
            name = f"{host}-{mode}"
            folder = base / name
            report = (ROOT / "AI Files/benchmarks" / f"CURRENT_BENCHMARK_{suffix}.csv"
                      if mode == "native" else folder / "samples.json.gz")
            compiler = "pgo" if host in ("bill", "fred") else "llvm" if host == "theburrow" else "gcov"
            profile = "pgo-" if compiler == "pgo" and mode == "native" else ""
            audit = document(folder / "audit-results.json.gz")
            coverage = document(folder / f"{profile}audit-results.json.gz")
            release = document(folder / "samples.json.gz")
            profiles[name] = dict(report=report.name, report_sha256=sha(report), node=node, platform=platform,
                                  release=release["build"]["sha256"], diagnostic=audit["build"]["sha256"],
                                  compiler=compiler, compiler_binary=coverage["build"]["sha256"],
                                  compiler_status=coverage["pytest_exit"])
    files = {p.relative_to(base).as_posix(): sha(p) for p in sorted(base.rglob("*"))
             if p.is_file() and p.name not in DERIVED and p.name not in ("manifest.json", "PROGRESS.md",
                "native-function-review.csv") and "review" not in p.relative_to(base).parts
             and "__pycache__" not in p.parts}
    tools = {key: sha(ROOT/"AI Files/tools"/key) for key in RUN_TOOLS}
    history = {"required-audit-cases.txt": sha(base.parent/"required-audit-cases.txt")}
    for host in HOSTS:
        name = f"continued-pattern/{host}-full-final.csv"
        history[name] = sha(base.parent/name)
    return dict(schema=1, profiles=profiles, tools=tools, files=files, history=history)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path, nargs="?", default=EVIDENCE)
    parser.add_argument("--replace", action="store_true")
    args = parser.parse_args()
    result = manifest(args.base.resolve())
    path = args.base / "manifest.json"
    with path.open("w" if args.replace else "x") as output:
        json.dump(result, output, indent=2)
        output.write("\n")
    print(path, len(result["profiles"]), "profiles,", len(result["files"]), "artifacts")
