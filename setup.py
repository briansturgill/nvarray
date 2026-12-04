from Cython.Build import cythonize
from setuptools import Extension, setup


setup(
    packages=[],
    ext_modules=cythonize(
        [Extension("nvarray", ["nvarray.pyx"], language="c++",
                   extra_compile_args=["-O3", "-march=native"])],
        compiler_directives={
            "language_level": 3,
            "boundscheck": False,
            "wraparound": False,
        },
    ),
)
