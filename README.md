# nvarray

THIS IS NOT REALLY READY FOR PUBLIC USE YET. FEEL FREE TO LOOK AROUND.

**nvarray** is a Cython-backed, NumPy-style array library for native `float64`,
`int64`, and Boolean data, with no NumPy runtime dependency.

It implements NumPy-style operations used by SDF and small-vector workloads.

## Installation

To install from a source distribution, use Python 3.12 or newer and a C++
compiler:

```sh
python -m pip install ./nvarray-0.5.0.tar.gz
```

## Usage

```python
import nvarray as q

points = q.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
distance = q.linalg.norm(points - [1.0, 0.0, 0.0], axis=1)
assert points[0, 2] == 3.0
```

For a shared typed-buffer view, use `q.asarray(buffer)`. It preserves the
buffer's shape, strides, and read-only status; use
`q.asarray(memoryview(buffer).toreadonly())` to request a read-only view.
`q.frombuffer` instead interprets contiguous bytes as a one-dimensional array.
The former public `from_buffer` helper is now private.

## API documentation

The API reference is organized by category. Public names remain available
directly from `nvarray`; category modules re-export the same functions.
See [the generated reference](docs/nvarray/index.html).

For build instructions, benchmarks, and implementation notes, see
[DEVELOPMENT_ISSUES.md](DEVELOPMENT_ISSUES.md).
