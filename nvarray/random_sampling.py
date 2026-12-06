"""Random sampling through the `random` namespace.

The methods listed here are bound to the top-level random object. They use an
independent C++ `std::mt19937` engine and uniform distributions, not Python's
global random state or NumPy's sequence. Integer seeds are reduced modulo 2**32;
other seed types are converted using Python's standard-library seeding. The
engine is standardized, but distribution sequences can differ between C++
standard-library implementations. The generator is not cryptographic. A missing
size or empty shape returns a scalar; array shapes are limited to four dimensions.
"""

from ._core import random

seed = random.seed
rand = random.rand
uniform = random.uniform
randint = random.randint

__all__ = ["seed", "rand", "uniform", "randint"]
