from Cython.Build import cythonize
from setuptools import Extension, setup


setup(
    packages=["nvarray"],
    package_data={"nvarray": ["*.pyx", "*.pxi"]},
    ext_modules=cythonize(
        [Extension("nvarray._core", ["nvarray/_core.pyx"], language="c++")],
        compiler_directives={
            "language_level": 3,
            "boundscheck": False,
            "wraparound": False,
        },
    ),
)
