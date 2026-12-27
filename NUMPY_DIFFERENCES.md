# Differences from NumPy

## Array shapes and indexing

- nvarray supports up to four dimensions. This limit also applies to results
  from broadcasting, indexing, stacking, and dot products.
- Advanced indexing supports integer arrays and Boolean masks. Scalar Boolean
  indices are unsupported, and some NumPy indexing patterns are unavailable.
- Use the standalone function `where(condition, x, y)` for conditional selection.

## Data types and compatibility

- `arange` converts each computed value to the output dtype. For example,
  `arange(0, 2, 0.6, dtype=int)` returns `[0, 0, 1, 1]`. NumPy converts the
  effective step to an integer and produces four zeros. Boolean ranges of
  more than two elements are allowed and convert each value to its truth
  value. Use Python types or the supported string spellings for `dtype`.
  An integer zero in the first addition preserves the other operand's
  zero sign.
  Supply ordinary Python scalar values for range arguments. Convert
  foreign array inputs through `asarray` at the interoperability boundary.

- The supported data types are `bool`, `int64`, and `float64`. Complex numbers,
  structured dtypes used by upstream STL code, and `float32` mesh output are
  unsupported.
- Dtype arguments accept Python `float`, `int`, `bool`, the supported
  string spellings, and `None` wherever that default is supported. NumPy
  dtype objects and NumPy scalar classes raise TypeError, including at
  the `asarray` boundary. nvarray implements part of the Python Array API
  standard. NumPy ufunc dispatch is outside its scope.
- SciPy and SDF substitution runs are compatibility and performance probes
  for supported operations. The public interface follows nvarray's own
  supported contract.

## Copies, views, and serialization

- `astype(copy=False)` returns the original array when the dtype matches and
  makes a copy when conversion is needed. Array conversion and `reshape` with
  `copy=False` raise an error if they would need a copy. Some strided arrays
  that NumPy can reshape as views require a copy in nvarray.
- Serialization can traverse values in C, F, or A order. Array constructors
  and reshaping use C order. `flatten` always makes an independent C-order copy.
- `stack` chooses the byte strides of a new result using the input layouts,
  including the order of axes within each plane. An explicit `out` keeps its
  strides. Other assembly operations can still differ from NumPy. For two
  column-major matrices, `concatenate`, `hstack`, `vstack` and `column_stack`
  can produce row-major results. This affects whether a later C-order
  reshape can avoid a copy.
- `a.readonly_view()` shares the data, shape, dtype and strides of `a`.
  It has the effect of NumPy's `v = a.view()` followed by
  `v.setflags(write=False)`. Existing writable aliases retain their access.
- `broadcast_arrays` and dense `meshgrid(copy=False)` return read-only
  broadcast views. A stepped or reversed input to `meshgrid(copy=False)`
  or `ix_` can be copied before the result views are formed. Do not rely
  on later changes to that input appearing in the result.
- `isnan`, `isinf`, `isfinite`, `signbit`, `isneginf`, and `isposinf` default to
  row-major results. Pass `order="K"` to preserve the layout of a
  column-major contiguous input. Other input layouts produce row-major
  results. When supplied, `out` determines the result layout.
- `order="K"` also applies to `absolute`, `negative`, `square`, `sqrt`,
  `floor`, `invert`, `add`, `subtract`, `multiply`, `divide`, the six
  comparisons, `logical_not`, `logical_and`, `logical_or`, `logical_xor`,
  `bitwise_and`, `bitwise_or`, and `bitwise_xor`.
  These calls use column-major allocation for compatible nvarrays or NumPy
  ndarrays. Binary calls require matching column-major shapes or a
  column-major array paired with a Python scalar. All other inputs use the
  default row-major allocation. A supplied `out` determines the layout.

## Writing results with `out=`

- Elementwise operations accept a writable nvarray or a one-item tuple
  containing one. The output shape can be larger if the result broadcasts to
  it. `divmod` accepts a pair of outputs whose memory must be disjoint. Use
  `None` for either result to have nvarray allocate it.
- The default casting rule is `same_kind`. The other accepted rules are
  `no`, `equiv`, `safe`, and `unsafe`. The three supported dtypes limit which
  elementwise implementations nvarray can select compared with NumPy's ufuncs.
- Reductions, cumulative operations, `take`, `dot`, concatenation, and
  stacking require a writable nvarray with the exact result shape. A scalar
  reduction cannot use `out=` because nvarray has no 0-D arrays. Use
  `keepdims=True` to keep reduced axes and write the result to an array.
- Some operations write directly to the output, while others use a temporary
  array. If a warning is treated as an exception, an output written directly
  may already have changed. If a temporary was needed because the input and
  output overlap, the exception may prevent the result from being copied back.

## Numerical results and warnings

- Power and remainder on Boolean inputs return `int64`. NumPy returns
  `int8`, which nvarray does not support.
- `sign` and zero-decimal `round` retain Boolean input values and dtype.
  `round` rejects nonzero decimal places for Boolean input.
- Floating-point `power` has specializations for the scalar exponents
  `0`, `1`, `2`, `-1`, and `0.5`. General floating-point powers use C's
  `pow` by default.
- By default, nvarray uses the platform's scalar math routines for
  exponential, logarithmic, trigonometric, and hyperbolic functions. This
  matches NumPy where it uses the same scalar routines. NumPy may choose
  different kernels depending on the build, dtype, and CPU.
- Set `NVARRAY_VECTOR_MATH=1` before importing nvarray to enable its vector
  kernels for eligible inputs, or call `nvarray.set_vector_math(True)`
  after import. `with nvarray.vector_math(True):` overrides the setting
  within the current Python context. The same kernels run on every platform.
  The last few bits can differ from the default ones, but not with the
  array's size or layout.
- `astype(int)` skips per-value checks for NaN, infinity, and values outside
  the integer range. The result is undefined for these inputs. nvarray emits
  a `RuntimeWarning` if the hardware reports an invalid conversion.
- `sum`, `prod`, `cumsum`, `cumprod`, `dot`, `matmul` and `inner` give no
  warning when they overflow. The result is infinite or NaN.
- `sum`, `mean` and the products add in an order of their own, so the last
  few bits can differ from NumPy's.
- A descending `sort` puts NaNs first. `clip` needs at least one bound.
- `power` of a signaling NaN and 0, or of 1 and a signaling NaN, is NaN. NumPy
  can give 1. Ordinary NaNs give 1 in both.
- A NaN result can have other bits than NumPy's. A Boolean array always
  holds zeros and ones. Other nonzero bytes in a Boolean buffer become one.
- `random` with a seed gives the same numbers on every platform. They are
  not NumPy's.
- nvarray does not implement NumPy's `seterr` settings. Other domain warnings,
  numerical edge cases, and optional arguments can also behave differently.
- Like NumPy, standard deviation rejects an explicitly requested integer
  dtype because its square root cannot be stored in the integer accumulator.
- `argsort` preserves the input order of equal values by default. NumPy's
  default sort can choose a different permutation. In periodic `interp`,
  sample positions that become equal after taking the remainder are
  ordered stably in nvarray. When their values differ the interpolated
  results can differ too.
- When positive and negative zero tie in `amin`, `amax`, `nanmin` or
  `nanmax`, nvarray kept the first tied sign in the
  [tested cases](AI%20Files/NUMPY_CONTRACT_AUDIT.md#a-tied-zero-can-change-sign-on-the-same-machine).
  NumPy's result can vary with the machine, strides and length.

## Linear algebra

- Batched matrix multiplication with `@` is unsupported.
- Matrix norms that depend on singular values use Jacobi rotations in nvarray
  and LAPACK in NumPy, so rounding may differ. nvarray rejects matrices with
  NaN or infinity and raises an error if the calculation fails to converge.

## Positional and keyword arguments

- `sum` and `mean` accept `keepdims` positionally. Pass `dtype` and `out` by
  keyword.
- `linalg.norm` accepts `axis` and `keepdims` positionally. Pass `ord` by
  keyword.
- `unique` accepts `return_inverse` and `axis` positionally. Pass
  `return_index` and `return_counts` by keyword.
- Prefer named options when sharing code between the two libraries.
  Several reductions put `keepdims` where NumPy expects `out` or `dtype`.
  The third argument of `std` and `var` is `ddof`. The fourth argument of
  `take` is `mode`, and the third argument of `vecdot` is `axis`.
  Elementwise inputs named `value`, `left` and `right` in nvarray are
  frequently positional-only in NumPy.

## NumPy references

[Array creation](https://numpy.org/doc/stable/reference/routines.array-creation.html),
[math](https://numpy.org/doc/stable/reference/routines.math.html),
[logic](https://numpy.org/doc/stable/reference/routines.logic.html),
[linear algebra](https://numpy.org/doc/stable/reference/routines.linalg.html),
[array manipulation](https://numpy.org/doc/stable/reference/routines.array-manipulation.html),
[set routines](https://numpy.org/doc/stable/reference/routines.set.html), and
[broadcasting](https://numpy.org/doc/stable/user/basics.broadcasting.html).
