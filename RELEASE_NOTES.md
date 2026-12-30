# Release notes

## Latest Version

Added totuples() makes an nvarray into a (possibly nested) tuple.
Using tuples much faster way to use 2 and 3 point vectors.
Faster sort.

## v0.9.11

- Slices of small arrays take less than half the time they did in 0.9.10.
- In-place math on small arrays, such as `a += 1.5` or `p[1:3] *= 2`, is about three times as fast.
- pandas, shapely, Pillow, PyTorch and JAX take nvarrays directly, and `asarray` reads theirs.
- NumPy arrays come in faster, above all 32-bit and unsigned ones such as mesh triangles.
- Pickling keeps subclasses, and can pass on large arrays without copying them.
- Large arrays on Linux are faster to create.
- On ARM Linux, `clip`, `maximum`, `minimum` and `sign` on large arrays are about three times as fast as in the 0.9.10 wheels.
- Threads are off on ARM, where they made times uneven.
- Fixed: `array` crashed Python when given a ctypes array.
- Fixed: a pandas Series was read by its labels instead of its order.

Changes that may affect your code:

- Pickles made with protocol 5, the default from Python 3.14 on, can't be read by nvarray 0.9.10 or older.
- `asarray` now shares a pandas Series instead of copying it, so the result may be read-only.
