import sys

from Cython.Build import cythonize
from setuptools import Extension, setup

thread_flags = ["-pthread"] if sys.platform == "linux" else []
cpp_flags = ["/std:c++17"] if sys.platform == "win32" else ["-std=c++17"]

setup(
    packages=["nvarray"],
    package_data={"nvarray": ["*.pyx", "*.pxi"]},
    ext_modules=cythonize(
        [
            Extension(
                "nvarray._core",
                ["nvarray/_core.pyx"],
                depends=[
                    "nvarray/_arm64_libm.h",
                    "nvarray/_arm64_libm_data.h",
                    "nvarray/_windows_trig.h",
                    "nvarray/_x64_libm_simd.h",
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
