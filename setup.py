import os
import re
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from Cython.Build import cythonize
from setuptools import Extension, setup
from setuptools.command.build_ext import build_ext


class IncrementalBuildExt(build_ext):
    """Recompile only stale translation units before linking the extension."""

    def build_extension(self, ext):
        compiler = self.compiler
        sources = sorted(ext.sources)
        objects = compiler.object_filenames(sources, output_dir=self.build_temp)
        force = self.force
        compile_sources = compiler.compile
        original_depends = ext.depends

        # Invalidate objects when switching compiler, flags, or kernel mode.
        stamp = Path(self.build_temp) / f"{ext.name}-build-config"
        stamp.parent.mkdir(parents=True, exist_ok=True)
        config = repr((
            sys.version,
            sys.executable,
            compiler.compiler_type,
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
                try:
                    compile_sources([source], **kwargs)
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


thread_flags = ["-pthread"] if sys.platform == "linux" else []
cpp_flags = ["/std:c++17"] if sys.platform == "win32" else ["-std=c++17"]
kernel_sources = sorted(str(path) for path in Path("nvarray/_kernels").glob("*.cpp"))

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
                depends=[
                    "nvarray/_arm64_libm.h",
                    "nvarray/_arm64_libm_data.h",
                    "nvarray/_windows_trig.h",
                    "nvarray/_x64_libm_simd.h",
                    "nvarray/_kernels/platform.h",
                    "nvarray/_kernels/avx2.h",
                    "nvarray/_kernels/sorting.h",
                ],
                language="c++",
                extra_compile_args=thread_flags + cpp_flags,
                extra_link_args=thread_flags,
            )
        ],
        compiler_directives={
            "language_level": 3,
            "boundscheck": False,
            "wraparound": False,
        },
    ),
)
