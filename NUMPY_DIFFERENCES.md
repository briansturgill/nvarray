# Limits

- At most four dimensions, including results of broadcasting, indexing,
  stacking, and dot products. The complete original SDF program has not been
  validated as a drop-in replacement.
- Structured dtypes, `float32`, other NumPy dtypes, and a NumPy-free SciPy
  port are not implemented. In particular, the upstream STL structured dtype
  and mesh `float32` output are outside this project's scope.
- Scalar Boolean indices and batched `@` are explicitly unsupported. Advanced
  indexing covers integer and Boolean arrays, but is not a claim of full NumPy
  indexing compatibility.
- Boolean-only power and remainder return `int64`, since NumPy's `int8`
  result dtype is not supported. NumPy's configurable `seterr` policy is not
  implemented. Floating-point `power` uses C `pow`, except for scalar
  exponents `0`, `1`, `2`, `-1`, and `0.5`; results for array exponents can
  differ from NumPy depending on layout. Other floating-point domain warnings,
  numerical corner cases, and optional parameters are not guaranteed to match.
- Converting floating-point values to integers with `astype(int)` does not
  check each value for NaN, infinity, or integer overflow; converting such
  values has undefined behavior. A `RuntimeWarning` is emitted when hardware
  reports an invalid conversion.
- Elementwise `out=` supports writable native arrays, one-item tuples, and
  expanded broadcast shapes. Casting defaults to `same_kind`, with `no`,
  `equiv`, `safe`, and `unsafe` also accepted. The three native dtypes limit
  NumPy's wider ufunc loop-selection behavior. New output paths can allocate
  temporaries; existing direct-output kernels are retained. `divmod` accepts
  disjoint output pairs with None entries for newly allocated results.
- Reductions, cumulative operations, `take`, `dot`, `outer`, concatenation,
  and stacking require exact output shapes and writable native destinations.
  Use `keepdims=True` to obtain array results from full reductions. Scalar
  reduction outputs cannot use out because native arrays have no 0-D shape.
- `astype(copy=False)` avoids a copy only when the dtype matches. Array
  conversion and reshape copy=False instead reject a required copy. Reshape
  can require a copy for strided layouts NumPy is able to reshape as a view.
- Serialization supports C, F, and A byte traversal; internal allocation and
  reshaping remain C ordered. `flatten` makes an independent C-order copy.
- Standard deviation with explicit integral dtype is rejected, matching
  NumPy's inability to store its square root into integral accumulators.
- Conditional selection uses standalone `where(condition, x, y)`.
- A warning treated as an exception can leave a directly written output
  modified; when a temporary is used for hazardous overlaps, it may not be
  copied back when a warning raises.
- This is not a complete implementation of the Python Array API standard.
  It does not expose NumPy dtype objects or implement NumPy ufunc dispatch.
- `sum` and `mean` preserve their original positional `keepdims` argument;
  their `dtype` and `out` options are keyword-only. `linalg.norm`
  likewise keeps positional `axis` and `keepdims`, with keyword-only `ord`.
  `unique` retains positional `return_inverse` and `axis`, with
  `return_index` and `return_counts` keyword-only. Scalar reduction output
  arrays are unavailable because nvarray does not support 0-D arrays.
- Singular-value-based matrix norms use Jacobi rotations rather than LAPACK;
  rounding can differ from NumPy. They reject non-finite matrices and raise
  an error if the iteration fails to converge.

Reference semantics: NumPy's documentation for
[creation](https://numpy.org/doc/stable/reference/routines.array-creation.html),
[math](https://numpy.org/doc/stable/reference/routines.math.html),
[logic](https://numpy.org/doc/stable/reference/routines.logic.html),
[linear algebra](https://numpy.org/doc/stable/reference/routines.linalg.html),
[array manipulation](https://numpy.org/doc/stable/reference/routines.array-manipulation.html),
[set routines](https://numpy.org/doc/stable/reference/routines.set.html), and
[broadcasting](https://numpy.org/doc/stable/user/basics.broadcasting.html).
