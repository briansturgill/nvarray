"""Random sampling through the `random` namespace.

The methods listed here are bound to the top-level random object. They use a
Mersenne Twister of their own, not Python's global random state or NumPy's
sequence. Integer seeds are reduced modulo 2**32; other seed types are converted
using Python's standard-library seeding. A seed gives the same numbers on every
platform. The generator is not cryptographic. A missing
size or empty shape returns a scalar; array shapes are limited to four dimensions.
"""

from ._core import random

seed = random.seed
rand = random.rand
uniform = random.uniform
randint = random.randint

__all__ = ["seed", "rand", "uniform", "randint"]
