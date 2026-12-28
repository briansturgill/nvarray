"""The array type, metadata, and dtype aliases.

Arrays store native float64, int64, or Boolean values and have one to four
dimensions. `float64`, `int64`, `intp`, and `bool` are Python type aliases,
not NumPy dtype objects. `inf`, `nan`, `pi`, and `newaxis` are convenience
constants.

Pickle round trips preserve shape and dtype and restore independent, writable
C-order storage. With protocol 5 and `buffer_callback`, storage stays out of the
pickle, and the restored array shares the buffers given to `loads`. Native byte payloads include their byte order for cross-endian
restoration. Earlier value-based pickles remain readable. A subclass keeps its
class and added attributes.
"""

from ._core import (
    bool,
    copy,
    float64,
    inf,
    int64,
    intp,
    iterable,
    nan,
    ndim,
    newaxis,
    nvarray,
    pi,
    result_type,
    shape,
    size,
)

__all__ = [
    "nvarray",
    "copy",
    "shape",
    "ndim",
    "size",
    "iterable",
    "result_type",
    "float64",
    "int64",
    "intp",
    "bool",
    "inf",
    "nan",
    "newaxis",
    "pi",
]

__pdoc__ = {name: False for name in ("bool", "float64", "int64", "intp")}
__pdoc__.update({
    "inf": "Positive floating-point infinity.",
    "nan": "A floating-point value representing NaN.",
    "pi": "The circle constant π as a Python float.",
    "newaxis": "Insert a singleton axis when indexing.",
})
