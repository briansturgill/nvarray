from pathlib import Path
import os
import subprocess
import sys

from setuptools.command.build_ext import build_ext


COMMON_KERNELS = os.environ.get("NVARRAY_COMMON_KERNELS") == "1"


TRIG_SOURCES = [
    "nvarray/_probe_trig.c",
    "nvarray/_probe_transcendental.c",
    "nvarray/_coremath/log/log.c",
    "nvarray/_coremath/log10/log10.c",
    "nvarray/_coremath/log2/log2.c",
    "nvarray/_coremath/log1p/log1p.c",
    "nvarray/_coremath/exp/exp.c",
    "nvarray/_coremath/expm1/expm1.c",
    "nvarray/_coremath/asin/asin.c",
    "nvarray/_coremath/asinh/asinh.c",
    "nvarray/_coremath/atan/atan.c",
    "nvarray/_coremath/sinh/sinh.c",
    "nvarray/_coremath/acos/acos.c",
    "nvarray/_coremath/atan2/atan2.c",
    "nvarray/_coremath/pow/pow.c",
    *(f"nvarray/_probe_core_{op}.c" for op in ("sin", "cos", "tan")),
    "nvarray/_probe_core_tan_fma.c",
]
TRIG_HEADERS = [
    "nvarray/_probe_trig.h",
    "nvarray/_probe_transcendental.h",
    "nvarray/_bounded_transcendental.inc",
    "nvarray/_bounded_transcendental_data.h",
    "nvarray/_bounded_transcendental_log_data.h",
    "nvarray/_exp_reduction_data.h",
    "nvarray/_coremath/log/dint.h",
    "nvarray/_coremath/log10/dint.h",
    "nvarray/_coremath/atan2/tint.h",
    "nvarray/_coremath/pow/pow.h",
    "nvarray/_coremath/pow/dint.h",
    "nvarray/_coremath/pow/qint.h",
    "nvarray/_probe_trig_data.h",
    "nvarray/_probe_quartic_data.h",
    "nvarray/_probe_core_tan.c",
]


class TrigBuildExt(build_ext):
    def build_extension(self, ext):
        flags = ["-O3", "-frounding-math", "-ffp-contract=off", "-DCORE_MATH_SUPPORT_ERRNO"]
        if self.compiler.compiler_type == "msvc":
            if not self.compiler.initialized:
                self.compiler.initialize(self.plat_name)
            targets = {"win-arm64": "aarch64-windows-msvc", "win-amd64": "x86_64-windows-msvc"}
            target = targets[self.plat_name]
            if COMMON_KERNELS:
                flags.append("-DNVARRAY_COMMON_KERNELS=1")
            includes = [
                argument
                for directory in self.compiler.include_dirs
                for argument in ("-isystem", directory)
            ]
            temp = Path(self.build_temp) / "trig"
            temp.mkdir(parents=True, exist_ok=True)
            objects = []
            for source in TRIG_SOURCES:
                obj = temp / (Path(source).stem + ".obj")
                subprocess.run(
                    [sys.executable, "-m", "ziglang", "cc", "-target", target,
                     "-std=gnu11", "-fno-stack-protector", *flags, *includes,
                     "-c", source, "-o", str(obj)],
                    check=True,
                )
                objects.append(str(obj))
        else:
            objects = self.compiler.compile(
                TRIG_SOURCES, output_dir=self.build_temp, extra_postargs=flags,
                macros=ext.define_macros, depends=TRIG_HEADERS,
            )
        ext.extra_objects = objects
        ext.depends = [*ext.depends, *TRIG_SOURCES, *TRIG_HEADERS, *objects]
        super().build_extension(ext)


from Cython.Build import cythonize
from setuptools import Extension, setup

setup(
    cmdclass={"build_ext": TrigBuildExt},
    exclude_package_data={"nvarray": ["_probe_*", "_coremath/*/*", "_bounded_transcendental*", "_exp_reduction_data.h"]},
    packages=["nvarray"],
    package_data={"nvarray": ["*.pyx", "*.pxi"]},
    ext_modules=cythonize(
        [
            Extension(
                "nvarray._core",
                ["nvarray/_core.pyx"],
                define_macros=[("NVARRAY_COMMON_KERNELS", "1")] if COMMON_KERNELS else [],
                depends=[
                    "nvarray/_arm64_libm.h",
                    "nvarray/_arm64_libm_data.h",
                    "nvarray/_windows_trig.h",
                ],
                language="c++",
            )
        ],
        compiler_directives={
            "language_level": 3,
            "boundscheck": False,
            "wraparound": False,
        },
    ),
)
