"""Native, NumPy-style arrays for small vectors and batch operations.

Arrays contain native float64, int64, or Boolean values and have one to four
dimensions. Scalars are returned as Python `float`, `int`, or `bool`. Complex
and structured dtypes are not supported.

Basic indexing and the `T` property share storage when they produce arrays;
advanced indexing copies. Iteration traverses the first axis. Arrays export
Python buffers, so compatible NumPy arrays can share their storage without a
copy. NumPy or SciPy may still copy when converting dtype or layout.
An exported view retains its original storage if the nvarray is reinitialized.
Boolean operations treat every nonzero byte as true without changing the input.

This is not a complete implementation of NumPy or the Python Array API.
Scalar Boolean indexing, batched `@`, NumPy dtype objects, ufunc dispatch and
NumPy's configurable `seterr` policy are not implemented. See the category
modules for API details and limitations.
"""

__version__ = "0.5.0"

from . import arithmetic as _arithmetic
from . import arrays as _arrays
from . import creation as _creation
from . import indexing as _indexing
from . import linear_algebra as _linear_algebra
from . import logic as _logic
from . import reductions as _reductions
from . import shape_manipulation as _shape_manipulation
from .arrays import *
from .creation import *
from .shape_manipulation import *
from .indexing import *
from .arithmetic import *
from .logic import *
from .reductions import *
from .linear_algebra import (
    coplanar, cross, determinant, distance, dot, inner, linalg, matmul,
    normalize, outer, squared_distance, squared_length, vecdot,
)
from .random_sampling import random
from ._core import builtins, itertools, math, numbers, operator, sys, warnings

__all__ = [
    *_arrays.__all__, *_creation.__all__, *_shape_manipulation.__all__,
    *_indexing.__all__, *_arithmetic.__all__, *_logic.__all__,
    *_reductions.__all__,
    *(name for name in _linear_algebra.__all__ if name not in ("det", "norm")),
    "linalg", "random", "builtins", "itertools", "math", "numbers", "operator",
    "sys", "warnings",
]

# Category pages own the API reference; the package still re-exports it.
__pdoc__ = {name: False for name in __all__ if callable(globals()[name])}
