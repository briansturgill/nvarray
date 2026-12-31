# Release notes

## Latest Version

Added totuples() makes an nvarray into a (possibly nested) tuple.
Using tuples much faster way to use 2 and 3 point vectors.
Faster sort.

Changes that may affect your code. Each raises `TypeError`, and `NUMPY_DIFFERENCES.md` says what to write instead:

- Bools take no math: `mask + 1`, `x * mask`, `sin(mask)`, `mask.max()`. Use `&`, `|`, `^` and `~`, or `mask.astype(int)`.
- Bools and numbers don't mix in an array: `mask[0] = 1`, `x[0] = True`, `array([True, 2])`, `where(mask, x, False)`. Name the type to convert, as in `array([True, 2], dtype=int)`.
- A bool array takes only bools. `mask[0] = None` stored `False` before.
- Options need their names: `a.sum(axis=0)`, not `a.sum(0)`. The names and their order are NumPy's.
- `keepdims` takes only `True` or `False`.
- NumPy numbers and other libraries' arrays have to be converted first, with `float()`, `int()` or `asarray`. A dtype is `float`, `int` or `bool`, not `np.float64`. An index, axis, shape or count must be an `int`.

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
