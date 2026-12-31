# Differences from NumPy

For people who know NumPy. Most code works the same in both, and this page
lists what doesn't. It was checked against NumPy 2.5. In the examples, `nv` is
nvarray and `np` is NumPy.

## Options need their names

Only the inputs go by position. Anything else raises a `TypeError`, never a wrong
answer, and the named form works in NumPy too.

| NumPy also allows | nvarray |
|---|---|
| `a.sum(0)`, `a.max(1)` | `a.sum(axis=0)`, `a.max(axis=1)` |
| `zeros(3, int)`, `array(x, float)` | `zeros(3, dtype=int)`, `array(x, dtype=float)` |
| `random.randint(0, 10, 5)` | `random.randint(0, 10, size=5)` |
| `expand_dims(a, 0)` | `expand_dims(a, axis=0)` |
| `concatenate((a, b), 1)` | `concatenate((a, b), axis=1)` |
| `add(a, b, c)` | `add(a, b, out=c)` |

## Why NumPy's types stay outside

nvarray works with Python numbers, lists, tuples and its own arrays, and gives
the same back. If NumPy's types could mix in, you would quietly get NumPy
numbers and slow indexing back, so nvarray raises `TypeError` instead. There are
two ways in:

- **One number:** `float(x)` or `int(x)`.
- **A whole array or buffer:** `nv.asarray(x)`, which shares the memory if it
  can, or `nv.array(x)`, which copies. This is also the way in for Pillow,
  pandas, PyTorch, `memoryview` and the like.

```python
n = np.array([1.0, 2.0])
a + n                    # TypeError
a + nv.asarray(n)        # works
a * n[0]                 # TypeError: n[0] is an np.float64
a * float(n[0])          # works
```

The same goes for an index, an axis, a shape or a count: `a[int(n)]`, not `a[n]`,
when `n` is an `np.int64`. `True` and `False` don't count as 1 and 0 there.

With the NumPy array on the left, NumPy does the work: `n + a` gives a NumPy
array and no error.

## The ones you will meet first

- **Single values are plain Python.** `a[0]`, `a.sum()` and `nv.sqrt(4)` return
  a Python `float`, `int` or `bool`, never a NumPy scalar.
- **There are no arrays without dimensions.** `nv.array(5)` returns the number 5.
- **There are three data types:** `float` (64 bits), `int` (64 bits) and `bool`.
  Other real number types are converted, so a `float32` array is copied to
  `float64`.
- **Arrays have at most four dimensions.**
- **`reshape` copies more often.** Writing to a reshaped slice may not change the
  original. See [Copies and views](#copies-and-views).
- **Many methods exist only as functions.** Write `nv.std(a)`, not `a.std()`.

## Single values

- Python's rules apply to a value once it is out of the array. `a[0] / 0` raises
  `ZeroDivisionError`, where NumPy warns and gives `inf`. A Python `int` grows as
  needed, so `a[0] * 4` can't overflow. Whole arrays still behave as in NumPy:
  they warn when dividing by zero, and integers wrap around.
- A value has no `.dtype`, `.shape` or `.item()`. It is already what `.item()`
  would give you.
- Indexing, `squeeze`, `reshape(())` and `zeros(())` also return a plain value
  when no dimensions are left.
- A reduction to a single value can't use `out=`. Use `keepdims=True`, which
  gives an array.

## Data types

- `a.dtype` is the Python type itself. Test `a.dtype == float`. Comparing it
  with the string `"float64"` is always false.
- `dtype=` takes `float`, `int`, `bool`, or the strings `"float"`, `"float64"`,
  `"int"`, `"int64"` and `"bool"`. NumPy's types, such as `np.float64`, and
  short codes, such as `"f8"`, raise `TypeError`. `nv.float64` and `nv.int64`
  are other names for `float` and `int`.
- Text is never read as a number. `nv.array("12")` and `nv.sqrt("4")` raise
  `TypeError`.
- There are no complex numbers, strings, dates, objects or structured types.
- An integer that doesn't fit in 64 bits, signed, raises `OverflowError`. NumPy
  may switch to `uint64` or to Python objects.

## Bools

Bools take boolean operators and comparisons, and nothing else. Anything else
raises `TypeError`, and so does a single `True` or `False` in a calculation.

- `& | ^ ~` work on bools, but `& | ^` don't mix a bool with a number.
  `logical_and`, `logical_or`, `logical_xor` and `logical_not` take both.
- `+ - * / // % ** << >>` and `divmod` refuse a bool on either side.
- Math functions refuse bools too: `sqrt`, `sin`, `floor`, `round`, `abs`,
  `maximum`, `clip` and the like, and also `prod`, `cumprod`, `min`, `max`, `ptp`,
  `var` and `std`.
- Counting works: `sum`, `mean`, `cumsum` and `count_nonzero`. So do `any`, `all`,
  `argmax`, sorting, masks as an index, and matrix products such as `weights @ mask`.
- Bools and numbers don't mix in an array either. Storing a number in a bool array
  raises `TypeError`, and so does storing a bool in an array of numbers. So do
  `nv.array([True, 2])`, and `concatenate`, `stack`, `where` and the like when they
  get both. To convert, name the type: `nv.array([True, 2], dtype=int)` works, and
  so does `mask.astype(int)`. A bool array takes nothing but bools, so
  `mask[0] = None` raises too.

| Instead of | Write |
| --- | --- |
| `x * mask` | `nv.where(mask, x, 0.0)` |
| `mask + mask2` | `mask \| mask2`, or `mask.astype(int) + mask2.astype(int)` to count |
| `mask * mask2` | `mask & mask2` |
| `mask.max()`, `mask.min()` | `mask.any()`, `mask.all()` |
| `mask & 1` | `nv.logical_and(mask, 1)` |
| `mask[0] = 1` | `mask[0] = True` |
| `mask[:] = x` | `mask[:] = x != 0` |
| `x[:] = mask` | `x[:] = mask.astype(float)` |
| `nv.where(test, x, False)` | `nv.where(test, x, 0.0)` |

## Making arrays

- `array` and `asarray` take numbers, nested lists and tuples of numbers, and
  whole arrays, but not a list of arrays. Use `nv.stack([a, b])` for that. For a
  `range` use `nv.arange`, and for a generator use `nv.fromiter`.
- `arange` with a fractional step and `dtype=int` computes each value first and
  then cuts it off. `nv.arange(0, 2, 0.6, dtype=int)` is `[0, 0, 1, 1]`. NumPy
  cuts off the step instead and gives `[0, 0, 0, 0]`.
- `random` has only `rand`, `randint`, `uniform` and `seed`. The same seed gives
  the same numbers on every platform, but not NumPy's numbers.

## Indexing and comparing

- Slices, integer lists, masks, `...` and `None` work as in NumPy. A single
  `True` or `False` as an index doesn't. An index must be an `int`, so objects
  with `__index__` raise `TypeError`.
- `a == None` and `a == "text"` raise an error. NumPy returns an array of
  `False`. Use `a is None`.
- Printing an array shows every element, however large it is.

## Copies and views

- `asarray` shares memory with a NumPy array of `float64`, `int64` or `bool`, in
  both directions: a change in one shows in the other. Any other type is copied,
  so changes don't come back.
- `reshape` and `ravel` share memory only if the elements are contiguous in row
  order. Slices with gaps and transposed arrays are copied, even where NumPy can
  return a view:

  ```python
  a = nv.arange(6.0)[::2]
  b = a.reshape(3, 1)
  b[0, 0] = 9.0        # a[0] is still 0.0. With NumPy it would be 9.0.
  ```

  Pass `copy=False` to get an error instead of a copy.
- `broadcast_arrays` and `meshgrid(copy=False)` return read-only arrays.
  `meshgrid(copy=False)` and `ix_` copy an input that is a slice with a step.
- There is no `view()` or `setflags()`. `a.readonly_view()` returns a read-only
  view of the same memory, and `a.readonly` tells whether an array can be
  written to.

## Arguments

- The names and their order are NumPy's, so code that names its options works in
  both. Options nvarray doesn't have are left out, and using one raises
  `TypeError`.
- A method with a single argument doesn't need the name: `a.astype(int)`,
  `a.tobytes("C")`. Neither does `transpose(a, (1, 0, 2))`.
- `arange`, `linspace` and `eye` take their numbers by position, as in
  `linspace(0, 1, 5)` and `eye(3, 4)`. So do `clip(a, 0, 1)` and `round(a, 2)`.
- `dtype` in `fromiter` and `axis` in `expand_dims` and `rollaxis` need their names
  too, even though you can't leave them out.
- `keepdims` accepts only `True` or `False`. NumPy also accepts `1` and `0`.

## Functions and methods

- Many NumPy functions are missing, such as `tanh`, `cosh`, `median`, `isin`,
  `pad` and `tril`. You can call NumPy's own on an nvarray. `np.tanh(a)` works and
  returns a NumPy array.
- The array methods for calculating are `sum`, `mean`, `min`, `max`, `prod`,
  `any` and `all`. `std`, `argmax`, `round`, `clip`, `dot`, `sort` and the like
  are functions only. `sort` always returns a new array.
- There is no `nv.max` or `nv.min`. Use `nv.amax` and `nv.amin`, or the methods.
- Only `sum`, `mean`, `nansum`, `count_nonzero` and `linalg.norm` take several
  axes at once. Other reductions take one axis, or `None` for all.
- `where=` and `initial=` don't exist. The function `nv.where` does.
- `out=` must be an nvarray. Wrap a NumPy array with `nv.asarray(result)` and the
  numbers are written straight into it, if its type is `float64`, `int64` or
  `bool`.
- `sort` and `argsort` always keep equal values in their original order. NumPy
  does so only with `kind="stable"`. With `descending=True`, NaNs come first.
  NumPy puts them last.
- `unique` works on the whole array or on `axis=0`.
- `clip` needs at least one bound.
- `cross` also takes vectors with two components, which NumPy no longer does.
- `std` doesn't accept `dtype=int`.

## Linear algebra

- `@` and `matmul` take vectors and matrices, not stacks of matrices.
- `linalg` has only `norm` and `det`. For `solve`, `inv` and the rest, call NumPy
  or SciPy. They can read an nvarray without copying it.
- The matrix norms `ord=2`, `ord=-2` and `ord="nuc"` raise `ValueError` if the
  matrix holds NaN or infinity.

## Rounding and warnings

- The last few digits can differ from NumPy's in dot products, matrix products,
  norms and determinants, because the steps are done in another order. This can
  also happen in `sum`, `mean`, `var` and `std` of slices.
- `sin`, `exp`, `log` and similar functions can also differ in the last few
  digits, depending on the platform. `nv.set_vector_math(True)` makes them faster,
  and then they differ more often.
- Warnings are ordinary Python `RuntimeWarning`s. `np.errstate` and `np.seterr`
  have no effect on them. Use Python's `warnings` module.
- `sum`, `mean`, `prod`, `cumsum`, `cumprod`, `dot`, `matmul` and `inner` don't
  warn when they overflow. The result is `inf` or NaN.

## Memory layout

This matters only if you pass arrays to code that expects column order (Fortran
order).

- There is no `order=` when creating, copying, flattening or reshaping. New
  arrays are in row order. `asarray` keeps the layout of the array it shares.
  Only `tobytes`, `unravel_index` and `ravel_multi_index` accept `order="F"`.
- Results are in row order too, where NumPy follows the layout of its inputs.
  `stack` is the exception and follows them as NumPy does.

## NumPy references

[Array creation](https://numpy.org/doc/stable/reference/routines.array-creation.html),
[math](https://numpy.org/doc/stable/reference/routines.math.html),
[logic](https://numpy.org/doc/stable/reference/routines.logic.html),
[linear algebra](https://numpy.org/doc/stable/reference/routines.linalg.html),
[array manipulation](https://numpy.org/doc/stable/reference/routines.array-manipulation.html),
[set routines](https://numpy.org/doc/stable/reference/routines.set.html), and
[broadcasting](https://numpy.org/doc/stable/user/basics.broadcasting.html).
