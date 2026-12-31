import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from Cython.Build import cythonize
from setuptools import Extension, setup
from setuptools.command.build_ext import build_ext


def alignment(compiler) -> list[str]:
    """Return the flags that keep a function's speed from depending on its place.

    With GCC on x86-64, code that hasn't changed can otherwise run 10% to 40% slower
    after a change elsewhere. It makes no difference on ARM, and MSVC has no such flag.
    """
    if compiler.compiler_type != "unix":
        return []
    command = getattr(compiler, "compiler_so_cxx", None) or compiler.compiler_so
    try:
        macros = subprocess.run(
            [*command, "-dM", "-E", "-x", "c++", os.devnull],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
    except (OSError, subprocess.CalledProcessError):
        return []
    names = set(re.findall(r"#define (\w+)", macros))
    if "__GNUC__" not in names or "__clang__" in names or "__x86_64__" not in names:
        return []
    return ["-falign-functions=64", "-falign-loops=32"]


def use_clang(compiler, plat_name: str) -> list[str]:
    """Build with the Clang that comes with Visual Studio, and return its flags.

    Its loops are faster than those of Microsoft's compiler, which is used where Clang
    isn't installed.
    """
    if not compiler.initialized:
        compiler.initialize(plat_name)
    arch = "ARM64" if plat_name == "win-arm64" else "x64"
    # cl.exe is somewhere below VC/Tools/MSVC, and Clang next to that.
    tools = next((p for p in Path(compiler.cc).parents if p.name == "Tools"), Path())
    folder = tools / "Llvm" / arch / "bin"
    clang, linker = folder / "clang-cl.exe", folder / "lld-link.exe"
    if not (clang.is_file() and linker.is_file()):
        if os.environ.get("NVARRAY_REQUIRE_CLANG"):
            raise RuntimeError("Clang for Visual Studio isn't installed, and the wheels need it.")
        print("Clang for Visual Studio isn't installed. Building with Microsoft's compiler.")
        return []
    compiler.cc, compiler.linker = str(clang), str(linker)
    # Clang doesn't know Microsoft's whole-program build.
    for name in ("compile_options", "ldflags_shared", "ldflags_shared_debug"):
        options = getattr(compiler, name)
        options[:] = [x for x in options if x not in ("/GL", "/LTCG")]
    # What Python's own flags and `cpp_flags` say on the other systems.
    wanted = ("O3", "fwrapv", "fstrict-aliasing", "fno-math-errno", "ffp-contract=off")
    return [f"/clang:-{flag}" for flag in wanted]


class IncrementalBuildExt(build_ext):
    """Recompile only stale translation units before linking the extension."""

    def build_extension(self, ext):
        compiler = self.compiler
        sources = sorted(ext.sources)
        objects = compiler.object_filenames(sources, output_dir=self.build_temp)
        force = self.force
        compile_sources = compiler.compile
        original_depends = ext.depends
        flags = (
            use_clang(compiler, self.plat_name)
            if compiler.compiler_type == "msvc"
            else alignment(compiler)
        )
        ext.extra_compile_args = [*ext.extra_compile_args, *flags]

        # Invalidate objects when switching compiler, flags, or kernel mode.
        stamp = Path(self.build_temp) / f"{ext.name}-build-config"
        stamp.parent.mkdir(parents=True, exist_ok=True)
        config = repr((
            sys.version,
            sys.executable,
            compiler.compiler_type,
            getattr(compiler, "cc", None),
            self.debug,
            [getattr(compiler, name, None) for name in compiler.executables],
            compiler.include_dirs,
            compiler.library_dirs,
            sources,
            ext.define_macros,
            ext.undef_macros,
            ext.include_dirs,
            ext.libraries,
            ext.library_dirs,
            ext.runtime_library_dirs,
            ext.extra_objects,
            ext.extra_compile_args,
            ext.extra_link_args,
            {
                name: os.environ.get(name)
                for name in (
                    "CC",
                    "CXX",
                    "CFLAGS",
                    "CPPFLAGS",
                    "CXXFLAGS",
                    "LDFLAGS",
                    "CL",
                    "_CL_",
                    "LINK",
                    "INCLUDE",
                    "LIB",
                    "CPATH",
                    "CPLUS_INCLUDE_PATH",
                    "LIBRARY_PATH",
                    "SDKROOT",
                    "MACOSX_DEPLOYMENT_TARGET",
                )
            },
        ))
        if not stamp.exists() or stamp.read_text(encoding="utf-8") != config:
            stamp.write_text(config, encoding="utf-8")

        # Only local quoted includes are relevant to project source edits.
        # Traverse them conservatively, including conditional includes.
        include_pattern = re.compile(r'^\s*#\s*include\s*"([^"]+)"', re.MULTILINE)

        def dependencies(source, seen):
            path = Path(source).resolve()
            if path in seen:
                return
            seen.add(path)
            for name in include_pattern.findall(path.read_text(encoding="utf-8")):
                for directory in (path.parent, Path("nvarray")):
                    header = directory / name
                    if header.is_file():
                        dependencies(header, seen)
                        break

        stale = []
        all_dependencies = {stamp}
        for source, obj in zip(sources, objects):
            inputs = {stamp}
            dependencies(source, inputs)
            all_dependencies.update(inputs)
            target = Path(obj)
            if (
                force
                or not target.exists()
                or any(
                    path.stat().st_mtime_ns > target.stat().st_mtime_ns
                    for path in inputs
                )
            ):
                stale.append((source, target))

        def compile_changed(sources, **kwargs):
            def compile_one(item):
                source, target = item
                target.unlink(missing_ok=True)
                options = dict(kwargs)
                if self.plat_name == "win-amd64" and source.endswith("_wide.cpp"):
                    # Only run on machines that have AVX2.
                    options["extra_postargs"] = [
                        *(kwargs.get("extra_postargs") or ()),
                        "/arch:AVX2",
                    ]
                try:
                    compile_sources([source], **options)
                except BaseException:
                    target.unlink(missing_ok=True)
                    raise

            # MSVC configures its compiler instance lazily. Use serial calls
            # there, and let Unix toolchains compile independent objects in parallel.
            if self.parallel and self.parallel > 1 and compiler.compiler_type == "unix":
                with ThreadPoolExecutor(max_workers=self.parallel) as pool:
                    list(pool.map(compile_one, stale))
            else:
                for item in stale:
                    compile_one(item)
            return objects

        ext.depends = sorted(
            set(original_depends) | {str(path) for path in all_dependencies}
        )
        compiler.compile = compile_changed
        # Also relink when a previous build left a missing or newer object.
        extension = Path(self.get_ext_fullpath(ext.name))
        self.force = (
            force
            or bool(stale)
            or (
                extension.exists()
                and any(
                    Path(obj).stat().st_mtime_ns > extension.stat().st_mtime_ns
                    for obj in objects
                )
            )
        )
        try:
            super().build_extension(ext)
        finally:
            compiler.compile = compile_sources
            ext.depends = original_depends
            self.force = force


# Nothing reads errno after a math function, and without it sqrt is one instruction.
# A product is rounded before it is added, or the last bits would vary by machine.
cpp_flags = (
    ["/std:c++17"]
    if sys.platform == "win32"
    else ["-std=c++17", "-fno-math-errno", "-ffp-contract=off"]
)
kernel_sources = sorted(str(path) for path in Path("nvarray/_kernels").glob("*.cpp"))
kernel_headers = sorted(str(path) for path in Path("nvarray/_kernels").glob("*.h"))

setup(
    packages=["nvarray", "nvarray._kernels"],
    package_data={
        "nvarray": ["*.pyx", "*.pxi"],
        "nvarray._kernels": ["*.cpp", "*.h"],
    },
    cmdclass={"build_ext": IncrementalBuildExt},
    ext_modules=cythonize(
        [
            Extension(
                "nvarray._core",
                ["nvarray/_core.pyx", *kernel_sources],
                depends=kernel_headers,
                language="c++",
                extra_compile_args=cpp_flags,
            )
        ],
        compiler_directives={
            "language_level": 3,
            "boundscheck": False,
            "wraparound": False,
        },
    ),
)
