from Cython.Build import cythonize
from setuptools import Extension, setup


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
