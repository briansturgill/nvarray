"""Build and probe isolated counters for the paired-column extrema paths."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tempfile

from vectorization_audit import ROOT, source_hashes


def replace(path, old, new):
    text = path.read_text()
    if text.count(old) != 1:
        raise ValueError(f"Extrema instrumentation anchor changed in {path}")
    path.write_text(text.replace(old, new, 1))


def prepare(directory):
    """Keep instrumentation out of the release binary."""
    directory.mkdir(parents=True, exist_ok=False)
    sources = source_hashes(ROOT)
    for name in sources:
        if name.startswith("nvarray/") or name in ("setup.py", "pyproject.toml"):
            dest = directory / name
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(ROOT / name, dest)
    for name in ("README.md", "LICENSE", "MANIFEST.in"):
        shutil.copy2(ROOT / name, directory / name)
    (directory / "sources.json").write_text(json.dumps(sources, indent=2))
    core = directory / "nvarray/_core.pyx"
    prefix = '''
cdef unsigned long long _extrema_work[7]
cdef extern from *:
    """
    static thread_local unsigned long long nv_extrema_attempted = 0;
    static thread_local unsigned long long nv_extrema_replayed = 0;
    static void nv_extrema_reset() {
        nv_extrema_attempted = nv_extrema_replayed = 0;
    }
    """
    unsigned long long nv_extrema_attempted
    unsigned long long nv_extrema_replayed
    void nv_extrema_reset()
'''
    suffix = """
def _extrema_audit_reset():
    for i in range(7):
        _extrema_work[i] = 0
    nv_extrema_reset()

def _extrema_audit_counts():
    return [int(_extrema_work[i]) for i in range(7)] + [
        int(nv_extrema_attempted), int(nv_extrema_replayed)
    ]
"""
    core.write_text(prefix + core.read_text() + suffix)
    path = directory / "nvarray/_binary_math.pxi"
    anchor = (
        "    start = nvarray_strided_extreme_prefix(\n"
        "        ap, bp, target, size, astep, bstep, adjacent, op\n"
        "    )\n"
    )
    replace(
        path,
        anchor,
        anchor + """    _extrema_work[0] += 1
    _extrema_work[1] += start
    _extrema_work[2] += size - start
    _extrema_work[3] += adjacent == 1
    _extrema_work[4] += adjacent == -1
    _extrema_work[5] += output is not None and result is not output
    _extrema_work[6] += result is output
""",
    )
    path = directory / "nvarray/_platform.pxi"
    anchor = "            auto ordered = vdupq_n_u64(UINT64_MAX);\n"
    replace(
        path, anchor, "            nv_extrema_attempted += stop - start;\n" + anchor
    )
    anchor = """                    !(vgetq_lane_u64(ordered, 0) & vgetq_lane_u64(ordered, 1)))) {
                nvarray_extreme_restore_status(before);"""
    replace(
        path,
        anchor,
        anchor.replace(
            "                nvarray_extreme_restore_status(before);",
            "                nv_extrema_replayed += stop - start;\n"
            "                nvarray_extreme_restore_status(before);",
        ),
    )


def probe(directory, common=False):
    """Check actual successful prefixes, scalar tails, replay, and output routing."""
    import numpy as np
    import nvarray as nv
    from nvarray import _core

    if not Path(_core.__file__).resolve().is_relative_to(directory):
        raise RuntimeError("Extrema audit imported the wrong extension")
    if bool(_core._common_kernels) != common:
        raise RuntimeError("Extrema diagnostic kernel mode differs from the requested build")
    arm = (
        platform.machine().lower() in ("aarch64", "arm64") and not _core._common_kernels
    )
    fenv = None
    if sys.platform == "linux" and arm:
        import ctypes

        fenv = ctypes.CDLL(None)
    records = []

    def check(label, func, x, y, expected_counts, out=None):
        expected = getattr(np, func.__name__)(
            np.asarray(x).copy(), np.asarray(y).copy()
        )
        if fenv is not None:
            fenv.feclearexcept(31)
        _core._extrema_audit_reset()
        actual = func(x, y, out=out)
        if out is not None:
            assert actual is out, label
        np.testing.assert_array_equal(actual, expected, err_msg=str(label))
        observed = _core._extrema_audit_counts()
        assert observed == expected_counts, (label, expected_counts, observed)
        records.append(dict(case=label, counts=observed))

    for name in ("minimum", "maximum", "fmin", "fmax"):
        func = getattr(nv, name)
        for length in (63, 64, 127, 128, 129, 511, 512, 513, 1025, 35937):
            for width in (2, 3, 4, 5, 9):
                for layout in ("adjacent", "swapped", "mixed", "reversed", "separate"):
                    a = nv.array(
                        np.linspace(-3, 3, length * width).reshape(length, width)
                    )
                    x, y = a[:, 0], a[:, 1]
                    if layout == "swapped":
                        x, y = y, x
                    elif layout == "mixed":
                        y = y.copy()
                    elif layout == "reversed":
                        x, y = x[::-1], y[::-1]
                    elif layout == "separate":
                        y = a.copy()[:, 1]
                    enters = length >= 64 and (arm or name in ("minimum", "maximum"))
                    prefix = length - length % 8 if arm and length >= 128 else 0
                    for mode in ("allocate", "separate", "left"):
                        out = (
                            None
                            if mode == "allocate"
                            else nv.empty(length) if mode == "separate" else x
                        )
                        counts = [0] * 9
                        if enters:
                            counts = [
                                1,
                                prefix,
                                length - prefix,
                                int(layout in ("adjacent", "reversed")),
                                int(layout == "swapped"),
                                int(mode == "left"),
                                int(mode == "separate"),
                                prefix,
                                0,
                            ]
                        check(
                            [name, length, width, layout, mode], func, x, y, counts, out
                        )
        if arm:
            for position in (0, 7, 511, 512, 513, 1023, 1024):
                values = np.ones((1025, 2))
                values.view(np.uint64)[position, 0] = 0x7FF8000000000012
                a = nv.array(values)
                prefix = position // 512 * 512
                replay = 512 if position < 1024 else 0
                check(
                    [name, "NaN", position],
                    func,
                    a[:, 0],
                    a[:, 1],
                    [1, prefix, 1025 - prefix, 1, 0, 0, 0, prefix + replay, replay],
                )
            if fenv is not None:
                a = nv.ones((1025, 2))
                fenv.feraiseexcept(1)
                _core._extrema_audit_reset()
                func(a[:, 0], a[:, 1])
                counts = _core._extrema_audit_counts()
                assert counts == [1, 0, 1025, 1, 0, 0, 0, 0, 0], (name, counts)
                records.append(dict(case=[name, "prior invalid"], counts=counts))
                fenv.feclearexcept(31)
    evidence = {
        "common": common,
        "binary": hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
        "sources": json.loads((directory / "sources.json").read_text()),
        "script": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "records": records,
    }
    (directory / "extrema-evidence.json").write_text(json.dumps(evidence, indent=2))
    print(f"{len(records)} paired extrema diagnostic cases passed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--common", action="store_true", help="Require the portable zero-prefix fallback"
    )
    parser.add_argument(
        "--probe", type=Path, help="Probe an already compiled diagnostic"
    )
    parser.add_argument(
        "--directory", type=Path, help="Fresh diagnostic build directory"
    )
    args = parser.parse_args()
    if args.probe:
        probe(args.probe.resolve(), args.common)
        return
    directory = args.directory
    if directory is None:
        directory = Path(tempfile.mkdtemp(prefix="extrema-audit-", dir=ROOT / "build"))
        directory.rmdir()
    directory = directory.resolve()
    prepare(directory)
    env = os.environ.copy()
    if sys.platform == "linux":
        for name in ("CFLAGS", "CXXFLAGS"):
            env[name] = (env.get(name, "") + " -O1 -g0").strip()
    if args.common:
        name, flag = ("_CL_", "/D") if sys.platform == "win32" else ("CXXFLAGS", "-D")
        env[name] = f'{env.get(name, "")} {flag}NVARRAY_COMMON_KERNELS'.strip()
    with (directory / "build.log").open("w") as stream:
        subprocess.run(
            [sys.executable, "setup.py", "build_ext", "--inplace", "-j", "2"],
            cwd=directory,
            env=env,
            stdout=stream,
            stderr=subprocess.STDOUT,
            check=True,
        )
    env["PYTHONPATH"] = str(directory)
    subprocess.run(
        [sys.executable, "-B", __file__, "--probe", str(directory),
         *(["--common"] if args.common else [])],
        cwd=directory,
        env=env,
        check=True,
    )
    print(f"Evidence saved in {directory}")


if __name__ == "__main__":
    main()
