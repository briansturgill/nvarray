"""Array creation and buffer interoperability.

The four like-constructors accept shape overrides. Allocated storage is
C ordered; subclass and allocation-order options are not implemented.
`array` and `asarray` accept copy=True, False, or None. False requires sharing
existing native storage or a compatible buffer; list conversion must allocate.

`asarray` can share compatible typed buffers, preserving their shape,
strides, and read-only status. `frombuffer` instead interprets a contiguous
buffer as a one-dimensional sequence of bytes in the requested dtype.
Both `array` and `asarray` also read objects that offer their numbers with
`__array_interface__`, `__dlpack__` or `__array__` instead of a buffer.
No other function takes such objects, and none takes a single NumPy number:
convert that with `float()` or `int()`.
"""

from ._core import (
    arange,
    array,
    asarray,
    ascontiguousarray,
    empty,
    empty_like,
    eye,
    frombuffer,
    fromiter,
    full,
    full_like,
    identity,
    linspace,
    ones,
    ones_like,
    zeros,
    zeros_like,
)

__all__ = [
    "array",
    "asarray",
    "ascontiguousarray",
    "frombuffer",
    "fromiter",
    "zeros",
    "zeros_like",
    "ones",
    "ones_like",
    "empty",
    "empty_like",
    "full",
    "full_like",
    "eye",
    "identity",
    "arange",
    "linspace",
]
