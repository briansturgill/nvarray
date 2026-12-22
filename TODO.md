# Agreed API work

Reconstructed from the decisions in this conversation. Git remains read-only.
Each completion includes tests, benchmarks, and documentation. The accompanying
coverage checklist links the executable evidence.

## Implemented

- [x] Accept advanced non-tuple sequences and nested tuple indices; fix empty Boolean masks.
- [x] Add `flatten` (a copy).
- [x] Support order for external serialization; keep internal storage C ordered.
- [x] Add shape overrides to the four like constructors.
- [x] Add missing accumulator dtypes and `cumprod`.
- [x] Add copy controls to array conversion, casting, and reshaping.
- [x] Add `correction` as a synonym for `ddof` on variance and standard deviation.
- [x] Add descending sorting.
- [x] Add NaN-equality control to unique.
- [x] Add `prepend` and `append` to `diff`.
- [x] Add `min` and `max` synonyms to `clip`.
- [x] Complete NumPy-compatible output arguments on shared calls; synchronize casting and shape rules.

## Verified existing work

- [x] Confirm axis/axes and keepdims decisions are implemented (vecdot included; matmul axes excluded).
- [x] Confirm equal_nan support and pickle support.
- [x] Confirm removal of where arguments and other agreed removals.

## Intentionally excluded

Keep the standalone `where` selection and index function. The `where=`
keyword has been removed. Complex storage is outside the project scope.
Keep `real`, `imag`, `conjugate`, `iscomplex` and `iscomplexobj` out of the
public API. Ask the maintainer directly before reversing these decisions.

Do not add sig/signature, initial, subok, device, like, precomputed mean,
stable, cross axisa/axisb/axisc, ndmin/ndmax, unique sorted, or searchsorted
sorter. NumPy arrays must be converted explicitly before use as indices.

## Blockers and follow-up

- Scalar reduction outputs remain unavailable: nvarray has no zero-dimensional
  arrays. Use keepdims=True where available. Implementing zero-dimensional
  storage would require a separate change throughout indexing and buffer export.
- New generic output paths reuse destination storage but can allocate an
  intermediate result. Existing exact-shape/dtype direct kernels remain in use.
  Removing these temporaries is follow-up optimization work, not a missing
  output argument.
- Casting covers the supported native bool/int64/float64 types. NumPy's other
  ufunc loop dtypes and dispatch mechanisms remain outside the API.
- `flatten` uses C traversal. External byte serialization supports C/F/A;
  internal allocation and reshaping remain C ordered.


## Performance work

- [x] Use native NaN-aware unique grouping and avoid sorting NaN permutations
  when only values/counts are requested.
- [x] Write matching contiguous fmax/fmin/copysign outputs directly, retaining
  safe fallbacks for conversions, broadcast expansion, and hazardous overlaps.
- [x] Optimize contiguous multidimensional unary and scalar-shift outputs.
- [x] Fuse short float64 vecdot cores, including axis/axes and keepdims cases.
- [x] Remove per-row heap allocation and coordinate overhead from short-axis sorts.
- [x] Avoid scalar-array allocation solely for output dtype inference.
- [x] Scan integer/Boolean membership directly and route integer row sequences
  with a full trailing slice through native row gathering.
- [x] Serialize pickle payloads as native bytes with byte-order metadata;
  test reconstruction and retain the earlier value-based reader.
- [x] Add direct unary/predicate, scalar arithmetic/logical, compatible divmod,
  short-axis reduction, and matrix-output paths with overlap-safe fallbacks.
- [x] Convert native stack/concatenate inputs directly into final storage;
  optimize difference rows, cumulative dtype paths, and sparse grids.
- [x] Optimize memoryview row indices, Fortran byte export, and integer repr.
- [x] Reduce layout/axis/size and callable-binding overhead while preserving
  inspectable signatures and succinct docstrings.
- [x] Track individual benchmark targets and repeat-run medians.
- [x] Vectorize forward scalar shifts and extend screened sine/cosine inputs;
  simplify reversed contiguous mask fills and reuse flatten copy headers.
- [x] Reuse native rank-one/two transpose layouts after axis validation.
- [x] Stabilize integer unary/matrix traversal and float sign-bit kernels;
  reuse matching-dtype concatenate copy kernels for validated outputs.
- [ ] Eliminate remaining intermediate results in unsupported layout/cast
  combinations and remaining generic reduction outputs where useful.
- [ ] Resolve remaining per-case target misses in the host-specific
  `AI Files/BENCHMARK_TARGETS_*.md` reports and `AI Files/BENCHMARK_TARGET_REPEATS.md`.
- [ ] Revisit floating power when a suitable vector backend exists. The
  installed ARM libmvec has vector atan2 but no vector pow entry point.

The current benchmark report includes these cases. This pass improves the
common paths; not every argument/layout combination meets the normal
performance targets yet.

Latest ARM verification: 11,283 tests pass. Three unchanged-build full runs meet
1,987/2,009 individual targets using per-backend medians; 22 misses remain
explicitly open in AI Files/BENCHMARK_TARGET_REPEATS.md. The latest raw run wins
2,003/2,009 NumPy comparisons with a 2.11x overall median. See the final ARM
validation notes in AI Files/DEVELOPMENT_ISSUES.md for remaining limits and next steps.
