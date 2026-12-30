# nvarray - Native Vectorized Array
## The simple array Python should have had builtin.


[Documentation](https://briansturgill.github.io/nvarray/index.html)&nbsp;&nbsp;&nbsp;&nbsp;[Differences from NumPy](https://briansturgill.github.io/nvarray/NUMPY_DIFFERENCES.md)


**nvarray** is a Cython-backed, NumPy-style array library for Python native objects. It is not intended to replace NumPy; it has a very different focus.

It is well known that if you try to write loop-style code
using NumPy and Python, it runs very slowly. The mere
act of indexing is slow.  NumPy forces you to use their
types, causing havoc in mixed code and lots of type conversion.

## nvarray features

* It only talks to Python native objects: `float`, `int`, and `bool`.
* Handles the get/set index and assignment operators 2-3
  times faster than NumPy.
* Has 200 or so of NumPy-like functions, methods and ops.
  When appropriate, they are vectorized.
* Over 90% of our functions, methods, and ops are faster than
  NumPy. We're simpler, making it possible to be faster.
* Is able to exchange data in a 'zero-copy' manner data with
  NumPy and other `nvarray`=based arrays.
* The `out=` argument is present on all methods/functions
  of NumPy that we have implemented. We don't necessarily
  implement all of a function or methods arguments.

## nvarray doesn't have...

* The biggest of Big Data tools
* Multi-threaded BLAS/LAPACK linear algebra.
* The kinds of things SciPy does.
* Complex Numbers.

## Who should use nvarray.

* People who do math on long tables a lot.
  - Computational Geometry / CAD
  - Engineers and Scientist (that don't heavily use complex.)
* People that need to move data around in a non-sequential
  manner.
  - Computational Geometry / CAD
  - Engineers and Scientist (that don't heavily use complex.)
* In short anyone who needs to do both styles of computation.

## Sharing a read-only view

Use `readonly_view()` to share an array without copying its elements.
It preserves the shape, dtype and strides, including on sliced arrays.
Writes through the original or another writable alias remain visible.
Use `copy()` when you need independent storage.

```python
import nvarray as nv

points = nv.array([[1., 2.], [3., 4.]])
contour = points.readonly_view()
points[0, 0] = 5.
assert contour.readonly and contour[0, 0] == 5.
```

# REMEMBER

You are not locked into one package:

```python
import numpy as np
import nvarray as nv
from scipy.ndimage import gaussian_filter1d

# NumPy: Read one height measurement per line.
data = np.loadtxt("surface.txt")

# SciPy: Calculate a smoothed reference surface.
reference = gaussian_filter1d(data, sigma=2)

# Share both arrays with nvarray, without copying.
height = nv.asarray(data)
smooth = nv.asarray(reference)

# Vectorized math: Identify potential defects.
deviation = height - smooth
defective = deviation * deviation > 0.3**2

# Python loop: Repair consecutive defective measurements
# by interpolating between neighboring good measurements.
i = 1
while i < len(height) - 1:
    if not defective[i]:
        i += 1
        continue

    left = i - 1

    while i < len(height) and defective[i]:
        i += 1

    if i == len(height) or defective[left]:
        continue

    right = i
    slope = (height[right] - height[left]) / (right - left)

    for j in range(left + 1, right):
        height[j] = height[left] + slope * (j - left)

# Share the repaired heights with NumPy or SciPy without copying.
a = np.asarray(height)
```

The [surface repair](https://github.com/briansturgill/nvarray/blob/main/examples/repair_surface.md),
[3D scan-path simplification](https://github.com/briansturgill/nvarray/blob/main/examples/simplify_scan_path.md),
[mesh island removal](https://github.com/briansturgill/nvarray/blob/main/examples/remove_mesh_islands.md), and
[heat conduction](https://github.com/briansturgill/nvarray/blob/main/examples/solve_heat_rods.md) examples include demo data, a runtime backend switch, and timings for both backends.

## Installation

To install:

```sh
pip install nvarray
```
We support Windows/ARM, Windows/Intel, Linux/Arm, Linux/Intel, and MacOS/ARM precompiled.

People on other platforms and those who just wish to do so can use pip to compile it yourself. You will need Cython and C++.

## Vectorized transcendental math

By default, nvarray uses the platform's scalar math routines for
transcendental functions. Set the environment variable `NVARRAY_VECTOR_MATH=1`
to always enable the faster vector kernels. In
that mode, the last few bits can vary from the default result.

Or in Python, `nvarray.set_vector_math(True)` enables vector math for
subsequent operations. Pass `False` to restore scalar math. The environment
variable supplies the initial process-wide setting, and each operation keeps
the setting it reads at entry.

Use `with nvarray.vector_math(True):` to enable it temporarily in the
current Python context. The prior setting resumes when the block exits.
`nvarray.get_vector_math()` returns the setting for the current context.
