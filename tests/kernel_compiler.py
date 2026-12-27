"""Find the compiler that builds nvarray here, and compile kernels with it."""

import os
import platform
import re
import shlex
import shutil
import subprocess
import sys
import sysconfig
from pathlib import Path

import pytest

KERNELS = Path(__file__).parent.parent / "nvarray" / "_kernels"
RECORDS = Path(__file__).parent / "vectorized_loops"
MACHINE = {"amd64": "x86_64", "arm64": "aarch64"}.get(
    platform.machine().lower(), platform.machine().lower()
)
# x86-64 has a second set of loops, for AVX2. Elsewhere the portable ones are all.
BUILDS = ("portable", "avx2") if MACHINE == "x86_64" else ("portable",)


class Compiler:
    """The compiler that builds nvarray here."""

    def __init__(self) -> None:
        """Find the compiler and its version, or raise LookupError."""
        self.environment = dict(os.environ)
        if sys.platform == "win32":
            self._find_msvc()
            return
        command = os.environ.get("CXX") or sysconfig.get_config_var("CXX") or "c++"
        self.command = shlex.split(command)
        if not shutil.which(self.command[0]):
            raise LookupError(f"no compiler named {self.command[0]}")
        defined = subprocess.run(
            [*self.command, "-dM", "-E", "-x", "c++", os.devnull],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        macros = dict(re.findall(r"#define (\w+) (.*)", defined))
        if "__clang__" in macros:
            self.kind = "clang"
            self.name = (
                "apple-clang" if "__apple_build_version__" in macros else "clang"
            )
            self.version = macros["__clang_major__"]
        else:
            self.kind = self.name = "gcc"
            self.version = macros["__GNUC__"]

    def _find_msvc(self) -> None:
        """Ask setuptools, which knows where Visual Studio lives."""
        import setuptools  # noqa: F401
        from distutils.ccompiler import new_compiler

        found = new_compiler(compiler="msvc")
        try:
            found.initialize()
        except Exception as error:
            raise LookupError(str(error)) from error
        self.kind = self.name = "msvc"
        self.command = [found.cc]
        self.environment["PATH"] = found._paths
        for name, folders in (
            ("INCLUDE", type(found).include_dirs),
            ("LIB", type(found).library_dirs),
        ):
            old = self.environment.get(name, "")
            self.environment[name] = os.pathsep.join([*folders, old])
        banner = subprocess.run(
            self.command, capture_output=True, text=True, env=self.environment
        ).stderr
        self.version = re.search(r"\d+\.\d+", banner)[0]

    @property
    def record(self) -> str:
        """Return the name for what is on record about this compiler."""
        return f"{self.name}-{self.version}-{MACHINE}.txt"

    def sources(self, build: str) -> list[Path]:
        """Return the kernel files that a build has something in."""
        return [
            path
            for path in sorted(KERNELS.glob("*.cpp"))
            # These hold something only where MSVC builds for AVX2.
            if not path.stem.endswith("_wide")
            or (self.kind == "msvc" and build == "avx2")
        ]

    def compile(self, source: Path, target: Path, build: str, *extra: str) -> str:
        """Compile one kernel file as setup.py does and return what is printed."""
        if self.kind == "msvc":
            flags = "/nologo /c /O2 /DNDEBUG /MD /EHsc /std:c++17".split()
            if source.stem.endswith("_wide"):
                flags.append("/arch:AVX2")
            flags.append(f"/Fo{target}")
        else:
            flags = "-c -std=c++17 -O3 -DNDEBUG -fPIC -fno-math-errno -ffp-contract=off".split()
            flags += ["-o", str(target)]
        flags += [
            f"-DNVARRAY_COMMON_KERNELS={int(build == 'portable')}",
            f"-I{sysconfig.get_paths()['include']}",
        ]
        return self.run(*flags, *extra, str(source))

    def link(self, objects: list[Path], program: Path) -> None:
        """Link compiled kernels into a program."""
        files = [str(path) for path in objects]
        if self.kind == "msvc":
            python = Path(sys.base_prefix) / "libs"
            self.run("/nologo", *files, f"/Fe{program}", "/link", f"/LIBPATH:{python}")
        else:
            self.run(*files, "-o", str(program))

    def run(self, *arguments: str) -> str:
        """Run the compiler and return what it prints."""
        done = subprocess.run(
            [*self.command, *arguments],
            capture_output=True,
            text=True,
            errors="replace",
            env=self.environment,
        )
        assert done.returncode == 0, done.stdout + done.stderr
        return done.stdout


def compiler_or_skip(records: Path) -> Compiler:
    """Return the compiler, or skip a test where there is none or it is a new one."""
    try:
        found = Compiler()
    except LookupError as error:
        pytest.skip(str(error))
    if not (records / found.record).exists():
        pytest.skip(f"no record for this compiler yet: {found.record}")
    return found
