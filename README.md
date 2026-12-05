# nvarray

**nvarray** is a Cython-backed, NumPy-style array library for native `float64`,
`int64`, and Boolean data, with no NumPy runtime dependency.

It implements the NumPy operations used by
[the upstream SDF inventory](../sdf_analysis.md); NumPy is only needed for
tests and benchmark comparisons.

## Build and test

This directory is also the project virtual environment:

```sh
./bin/python -m pip install -e '.[test]'
./bin/python -m pytest -q --benchmark-disable
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 ./bin/python -m pytest -q tests/test_benchmark.py --benchmark-only
```

For the full comparison chart, run:

```sh
./bin/python full_benchmark.py
```

This benchmarks the public functions and array methods on small and
1,024-element inputs, along with the existing vector and tuple comparisons.
The `logical_or` case uses distinct arrays with mixed truth values.
It writes `~/Downloads/nvarray_full_benchmark.md`, replacing the previous chart.
Rows are ranked by nvarray versus `lin_math`, or versus NumPy where `lin_math`
has no equivalent; the chart identifies the comparison used for each row.

For the small-vector comparison with `tests/lin_math.py`, run:

```sh
./bin/python -m pytest -q tests/test_benchmark.py -k 'linear_math_comparison or linear_math_tuple_comparison' --benchmark-only
```

For row indexing on its own, run:

```sh
./bin/python -m pytest -q tests/test_benchmark.py -k row_index_comparison --benchmark-only
```

The row/row cases use pre-existing nvarray and NumPy row views. The row/tuple
cases measure both pre-existing rows and indexing a row inside the timed
operation; the indexed lin_math baseline indexes a tuple of rows too. Inputs
are prepared outside the timed operations, which return their normal nvarray,
NumPy array, scalar, or tuple results without conversion. The NumPy 2D cross
product uses its scalar formula because NumPy 2.5 no longer accepts 2D vectors
in `numpy.cross`. The squared-distance case uses nvarray's fused
`squared_distance` operation; NumPy uses subtraction followed by `dot`.
The separate row-index benchmark returns a shared nvarray or NumPy view, or
an existing tuple for lin_math; it does not include subsequent arithmetic.

The build requires a C++ compiler, Cython, and setuptools; tests and benchmarks additionally
require pytest, pytest-benchmark, NumPy, and Manifold. They are declared in `pyproject.toml`.
The extension is built with GCC/Clang `-O3 -march=native`, so its binary is
optimized for the build machine and may not run on other CPUs. Cython bounds
and negative-index wraparound checks are disabled in the generated code.

```python
import nvarray as q

points = q.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
distance = q.linalg.norm(points - [1.0, 0.0, 0.0], axis=1)
assert points[0, 2] == 3.0
```

For equal-length one-dimensional vectors, `q.squared_distance(a, b)` returns
the squared Euclidean distance. For small float vectors it avoids allocating
the temporary array required by subtracting first and then taking its dot product.
`q.distance(a, b)`, `q.squared_length(v)`, and `q.normalize(v)` provide the
other vector operations. Normalization returns a float nvarray using the vector
divided by its Euclidean length, like Microsoft `Vector3.Normalize`. Zero
vectors produce NaNs and an invalid-value warning. The direct length calculation
can overflow or underflow for extreme finite inputs; nvarray uses float64 rather
than Microsoft `Vector3`'s float32.
Squared lengths of Boolean vectors count their true elements.

`q.positive(a)` and `+a` return a copy, like NumPy; Boolean inputs are not
supported. `q.coplanar(points)` follows Piecad's `Geom.coplanar`: fewer than
four points are coplanar, and otherwise the first three determine the normal
with an absolute tolerance of `1e-12`. In particular, collinear first points
produce a zero normal.

`q.linalg.det(a)` (also available as `q.determinant(a)`) accepts square matrices
and batches of matrices within nvarray's four-dimensional limit. A single
matrix returns a Python float; a batch returns a float nvarray. It uses
partial-pivoting elimination with a stack-backed path for matrices up to 3×3
and scaled determinant accumulation. Larger upper-triangular matrices with
finite normal or zero entries and nonzero diagonals skip elimination.
It does not support complex values or
use NumPy's LAPACK implementation, so rounding and non-finite edge cases can
differ. NaN input produces NaN and an invalid-value warning.

For a zero-copy, read-only view of a compatible Python buffer, use
`q.from_buffer(buffer)`. It accepts native float64 buffers with one to four
dimensions and aligned, direct strides, including noncontiguous slices.
The view retains the exported buffer and reflects changes made through the
original owner. To copy just the position columns of a Manifold mesh:

```python
properties = q.from_buffer(mesh.vert_properties)
points = properties[:, :3].copy()
```

`points` owns writable, contiguous storage. `q.array` remains a copying
constructor.

Arrays store homogeneous native `float` (64-bit double), `int` (signed 64-bit),
or `bool` values. Built-in dtype objects are recognized before string aliases.
Owned arrays of up to three elements store their values
inside their shared storage object, without a separate data allocation.
One-dimensional lists and tuples of Python floats have a direct construction path.
Where supported by the runtime, Cython reuses a small number of released array
and storage objects; released external buffers are not retained.
`nvarray(*dimensions, dtype=...)` creates a zero-filled
one-to-four-dimensional array. Scalar inputs to `array`, scalar indexing,
reductions, and scalar-valued operations return native Python `float`, `int`, or
`bool` values. Basic indexing and `.T` share storage when they return arrays,
while advanced indexing makes a copy. Iteration traverses the first axis,
yielding scalars for one-dimensional arrays and views for higher dimensions.
`tolist()` returns Python scalars at the leaves, including for strided views.
`copy()` and `tobytes()` copy
data in logical C order directly into their result, including for strided views.
Assignment handles overlapping
views and broadcasts values. `reshape` to an empty shape returns a Python scalar;
other reshapes and `ravel` share contiguous storage and copy noncontiguous input.
Float addition, subtraction, and multiplication use a contiguous fast path
for matching array shapes or scalar operands. Contiguous float division also
uses a native path when the divisors are nonzero; matching-shape arrays use
NEON on AArch64. Nonzero checks for stride-two divisors also use NEON on
AArch64, with a portable fallback. Zero divisors and masked operations use
the general path unless a strided or output fast path described below applies.
Addition also has direct loops for matching contiguous float/integer or
float/Boolean arrays. Addition, subtraction, multiplication, comparisons, and
integer and Boolean bitwise operations have overlap-safe output paths
for compatible matching-type contiguous inputs; Boolean masks, including
broadcast and strided masks and operands, are also supported for these
operations. Matching contiguous float addition, subtraction, and multiplication,
and those operations with a numeric scalar (for at least four elements), can
write directly to a contiguous `out`. Matching contiguous integer and Boolean
bitwise operations, integer floor division, and scalar float division can also
write directly; hazardous overlaps use a temporary. One-dimensional strided
integer floor division and scalar float division also write directly when
their inputs and output have separate owned storage. Contiguous scalar integer
arithmetic, bitwise operations, and floor division, scalar float remainder and
power, and matching contiguous float power can write directly with compatible
contiguous outputs.
Guarded direct-output paths also cover scalar and broadcast comparisons,
mixed float/integer/Boolean arithmetic and comparisons, and mixed integer/Boolean
bitwise operations, including Boolean masks. They require a contiguous output
and use the existing fallback when the relevant storage may overlap.
Matching contiguous float division has a similar unmasked output path,
including zero divisors; on AArch64 it uses NEON with special handling for
zero and NaN numerators. It writes directly to `out` when overlap permits,
and uses a temporary for hazardous overlap. Masked float division can write
directly for matching or broadcast array inputs and float scalars. Matching
contiguous integer inputs can also divide directly into a separate contiguous
float output. Strided float scalar and matching-array arithmetic and division,
including zero divisors, use row-wise paths for selected layouts. These include
Boolean broadcast masks, strided outputs, and disjoint external-buffer inputs.
Unmasked broadcast float division also uses row-wise paths. Safe exact-view
aliases may be written directly; potentially hazardous overlaps and unsupported
layouts retain the general paths. A warning treated as an exception can leave a
direct output modified; hazardous overlaps use a temporary and may not be
copied back when a warning raises.
Power and remainder use direct loops for matching contiguous float64 or int64
arrays and for contiguous arrays with compatible Python scalars.
For scalar exponents `0`, `1`, `2`, `-1`, and `0.5`, float power uses the
corresponding constant, identity, multiplication, reciprocal, and square-root
operations as NumPy does. Results can differ from an array exponent.
`floor_divide` and `//` use direct loops for matching contiguous float64 or
int64 arrays, matching one-dimensional strided int64 arrays, and contiguous
arrays with compatible Python scalars. Integer division by a scalar power of
two uses shifts while retaining floor-division and overflow behavior.
`divmod` computes both results together, with direct loops for the same cases.
Matching float or integer arrays also use row loops for strided and broadcast
power, remainder, floor division, and `divmod`.
Strided integer arrays with compatible Python scalars also use row loops for true and
floor division, remainder, power, shifts, and `divmod`; strided float scalar
power and floor division use row loops as well.
Contiguous integer arrays use direct in-place loops for scalar power, bitwise
operations, and shifts.
Small matching contiguous float vectors also avoid general dispatch overhead.
Contiguous float transcendental functions and matching-array `hypot` and
`arctan2` avoid per-element indexing overhead. Matching one-dimensional float
views also use direct strided loops; other strided and broadcast inputs use
native row loops for float, integer, and Boolean types.
On AArch64 with glibc 2.39 or newer, `arctan2(a, a)` can fill a result for
contiguous positive normal float inputs. Contiguous `tan` inputs whose absolute
values lie between 2**-10 and 1 can use the system vector math library when
available under round-to-nearest; results can differ from scalar C `tan` by
several ULPs. Other inputs, rounding modes, and platforms use the scalar path.
Strided unary math, angle conversion, negation, inversion, and logical NOT
also use native row loops when no output or mask is specified.
When paired with a nvarray, Python scalar
operands are handled directly in the elementwise arithmetic operators rather
than first converted to arrays. Integer scalar addition, subtraction, and
multiplication also use native row loops for multidimensional strided arrays
and compatible strided outputs; hazardous overlaps retain a temporary.
Float, integer, and Boolean scalar comparisons and matching-type
float, integer, and Boolean array comparisons use native loops, including
strided scalar and broadcast array comparisons where the types are compatible.
Integer and Boolean arrays use native loops for bitwise AND, OR, and XOR,
including mixed types and broadcast arrays, as well as Python scalars.
Broadcast loops advance outer offsets incrementally and specialize scalar rows.
Broadcast arithmetic, comparisons, extrema, logical operations, shifts, and
divmod also traverse rows; common type combinations use specialized inner loops.
Mixed float/integer and float/Boolean broadcast addition, subtraction,
multiplication, comparisons, extrema, and logical operations also use native
row loops.
Float arithmetic can dispatch directly when one input already has the broadcast
shape, including matching strided arrays, and checks reusable inputs for NaNs
or zero divisors. Subtracting a contiguous three-element float vector from a
contiguous three-column float matrix uses a specialized broadcast loop.
Matching contiguous integer arrays use NEON shifts on AArch64, with a portable
fallback on other platforms.
Strided operands of those types use specialized loops for the same operations.
Logical binary operations use native loops for contiguous arrays with Python
scalar operands; matching-shape contiguous arrays also use direct loops.
Matching-shape contiguous float arrays use NEON for elementwise `minimum` and
`maximum` on AArch64, with a portable fallback. Float, integer, and Boolean
arrays paired with Python scalars use direct extrema loops, including mixed
types and multidimensional strided views. Float scalar comparisons use NEON
on AArch64 for larger rows.
`where` uses native row loops for strided and broadcast operands, including
mixed value types and Boolean, integer, or float conditions. Matching float
and integer values, mixed-type values, and Boolean values with numeric
conditions use AArch64 NEON for selected layouts; portable builds use scalar
loops. Selected float bits, including NaN payloads, are preserved. Min/max
reductions use native loops for contiguous and strided arrays, including
individual axes and multidimensional whole-array reductions. Integer and
Boolean extrema use row-wise reduction; Boolean extrema short-circuit.
Length-one axes copy their values without changing floating-point bits.
On AArch64, integer extrema and strided float axis extrema use NEON for larger
slices. Float slices containing NaNs retain sequential reduction semantics,
as do strided multidimensional whole-array float reductions.
`all` uses native short-circuiting loops for whole-array and axis reductions,
including multidimensional strided arrays. Whole-array and axis sums also use
native loops. Contiguous floating-point sums of 32 or more values use blocked
pairwise accumulation, so their rounding and exceptional results can differ
from sequential sums; shorter and strided sums accumulate sequentially.
Contiguous float vector dot products of 32 or more elements use multiple
accumulators, so rounding and exceptional results can differ from sequential
accumulation. On AArch64, vectors of 256 or more elements use NEON with a
different accumulation order; other platforms use the portable path. Shorter
and strided inputs retain the sequential path. This also applies to vector
`matmul`, `squared_length`, and the dot step in
`squared_distance` and `distance`.
On AArch64, contiguous float `logical_and` and min/max reductions use NEON
with portable fallbacks; logical AND also has a specialized self-operand path.
Contiguous `sqrt`, `round`, and `sign` use native loops. On AArch64, float
`round`, `sign`, and square roots of nonnegative floats use NEON; negative
square-root inputs (including negative zero) and NaNs use the scalar path.
For contiguous finite float inputs of magnitude at most `1e150`, whole-array
`linalg.norm` combines native squaring and summation without an intermediate
array; other inputs retain the general path.
Short float vectors within the same magnitude bound use a direct `degrees`
path. Short float-to-integer casts also use a direct path when their magnitudes
are below `2**63`; other values retain the general path.
Contiguous reshapes to two nonnegative integer dimensions use a direct view path.
Contiguous negation, bitwise inversion, absolute value, floor, and ceil also use
native loops; absolute value also handles strided inputs directly. On AArch64,
step-2 float absolute value uses NEON gathers, with a portable fallback elsewhere.
Unmasked positive copies the input, while masked operations retain the general paths.
Indexing the first axis with a Python integer uses a fast path, including for
strided views; individual two-dimensional rows reuse their known layout.
A two-dimensional row slice with a one-dimensional integer column list or
array also uses a direct copy path; other advanced indices use the general
indexing path. In-place addition,
subtraction, multiplication, and division also have direct paths for contiguous
float arrays with Python numeric scalars or matching contiguous float arrays.
Contiguous integer addition, subtraction, and multiplication and Boolean
addition and multiplication have direct paths for compatible scalars and arrays.
Overlapping operands and exceptional division use the general path when needed.
Cross products of individual 2D or 3D float vectors use a direct path for
finite inputs of magnitude at most `1e150`; other inputs retain the general
path and its floating-point warnings.
Matching-shape contiguous batches of 3D float vectors use a similar path,
with NEON on AArch64 and a portable fallback.
For 2D and 3D float vectors, elementwise arithmetic and the default vector
norm also use direct paths for finite values up to that magnitude. Division
additionally requires divisor magnitudes of at least `1e-150`. Arithmetic
accepts matching float vectors, tuples of floats, and float scalars; strided
vectors are supported. Other inputs and masked or output operations continue
through the general paths. Small-vector `normalize` uses the same guarded
native norm and division paths.
Negation and absolute value also have direct paths for small float vectors.
Dot products of one-dimensional arrays use a direct scalar-result path.
Two-dimensional contiguous float matrix products compute up to eight output
columns at a time while accumulating each output in input order.
Float matrix-vector products with inner dimension two or three and float
matrix products with three inner dimensions and three output columns also
have direct paths for strided inputs. Other two-dimensional mixed-type and
strided matrix products use native loops with sequential accumulation.
One-dimensional results use their known contiguous stride and size directly,
reducing allocation overhead for operations such as 3D cross products.
`stack` directly copies matching contiguous arrays of the same dtype for any
valid axis. Stacking two or three matching one-dimensional arrays as columns
also copies strided inputs directly, as does stacking matching strided arrays
on the first axis; other strided and mixed-dtype inputs retain the general path.
`hstack` copies same-dtype one-dimensional nvarray inputs directly, including
strided inputs, and also copies compatible multidimensional inputs
directly. Mixed dtypes and other layouts use the general path.
For 10,000 floats, separate benchmark runs measured array division at 85.1 µs
before and 6.7 µs after this path, versus 2.5 µs for NumPy. Array-by-scalar
division measured 44.7 µs before and 2.3 µs after, versus 2.4 µs for NumPy.
Same-dtype casts use direct copies except for float arrays containing NaNs;
Boolean conversions use native row loops. `astype(int)` converts float arrays
using native loops, including strided rows, with vectorized contiguous
conversion when supported by the compiler. It does not check each value for
NaN, infinity, or integer overflow: converting such values has undefined behavior.
When the hardware reports an invalid conversion, nvarray emits a `RuntimeWarning`.
`astype` allocates its result without zero-filling because every element is written
before the result is returned.

For 10,000 contiguous float64 values, one 30-round benchmark measured
`astype(int)` at 4.25 µs, versus 5.1 µs with separate range-check and conversion
passes, 349.5 µs before the native path, and 2.4 µs for NumPy. GCC reported
16-byte vectorization of the fused range-check and conversion loop.
In a subsequent 12-sample comparison of 3,000 casts per sample, removing result
zero-filling reduced the median from 4.03 µs to 3.34 µs; NumPy measured 2.10 µs.
Removing per-element range checks later measured 2.70 µs against NumPy's 2.30 µs
in a 30-round run. These figures are from separate runs.

Integer `arange` uses a native fill loop when its inputs and intermediate values
fit int64; other inputs use the general path. For 10,000 integers, a 30-round
benchmark measured 4.1 µs, versus 325.4 µs before this path and 3.7 µs for NumPy.
`ones` uses a native fill without first zeroing the result. For 10,000 float64
values, a 30-round benchmark measured 2.65 µs, versus 221.2 µs before the native
fill and 2.80 µs for NumPy. GCC vectorized the float and integer fill loops.
`argwhere` counts nonzero elements and writes coordinates directly into its
result; contiguous one-dimensional float arrays use a specialized native loop.
For 10,000 nonzero float64 values, a 30-round benchmark measured 7.55 µs,
versus approximately 1,482 µs before the native path and 24.04 µs for NumPy.
For 10,000 floats with half the values randomly nonzero, replacing the
conditional write with a branchless write reduced the median from 28.71 µs to
7.59 µs in separate runs.
`radians` and `degrees` use native angle conversion loops, with vectorized
contiguous paths for float, integer, and Boolean inputs. `deg2rad` and `rad2deg`
are aliases for `radians` and `degrees`, respectively. Results use float64;
when hardware reports overflow in `degrees`, it emits a `RuntimeWarning`.
For 10,000 float64 values,
30-round benchmarks measured a `radians` median of 2.60 µs, versus 677.50 µs
before the native path and 9.50 µs for NumPy. In a separate seven-sample
comparison, `degrees` measured 2.35 µs versus 9.56 µs for NumPy.
For flat `unique` without inverse indices, native loops handle Boolean and
already-sorted inputs; unsorted numeric inputs use C++ `sort` and `unique`.
Axis-based and inverse requests use the general path.
For 10,000 sorted distinct float64 values, 30-round
benchmarks measured a median of 17.4 µs, versus 3,504.9 µs before the native
path and 139.5 µs for NumPy. In separate measurements on 10,000 shuffled
distinct float64 values, a C++ prototype took 435.2 µs versus 460.9 µs with a
Python set and 156.1 µs for NumPy. For random integers, the prototype took
362.2 µs versus 523.1 µs with a Python set and 654.3 µs for NumPy.
`minimum` and `maximum` have native paths for matching contiguous float or
integer arrays and compatible scalar-shaped operands. For 10,000 floats,
separate alternating measurements of array operands took about 45.3 to 6.5 µs
for `maximum` and 41.1 to 6.4 µs for `minimum`; NumPy `maximum` took 3.2 µs.
Scalar float comparisons on 10,000 elements improved from about 46.1 to 1.7 µs;
NumPy measured 1.4 µs.

`clip` applies both bounds in one pass, with a direct path for contiguous float
arrays and scalar bounds. Strided float and integer inputs with scalar bounds,
and float inputs with broadcast array bounds, use native row loops. One-sided
bounds also use SIMD when possible. For
10,000 floats, separate measurements of a single bound improved from about
5.2–5.3 µs to 4.8 µs. Separate 30-round runs measured
8.9 µs with SIMD versus 10.1 µs for the previous scalar loop and 88.4 µs for
the previous two-pass implementation; NumPy measured 4.2 µs. On the IEEE
binary64 SIMD paths for `clip` and `minimum`/`maximum`, invalid exceptions
from signaling NaNs in the left input are raised after the loop, rather than at
the individual element. Built-in `float`, `int`, and `bool` `clip` bounds are
read directly without temporary arrays. In a separate alternating
25-round measurement with 10,000 floats and Python float bounds, `clip` took
6.18 µs versus 8.56 µs before removing the temporary arrays.

## Implemented SDF inventory

The functions below implement the forms used in the inventory, **not all
NumPy signatures or behavior**:

| Category | Operations |
|:---------|:-----------|
| Creation and types | `array`, `empty`, `ones`, `zeros`, `zeros_like`, `arange`, `linspace`, `result_type` |
| Elementwise | `abs`, `absolute`, `add`, `arccos`, `arctan2`, `bitwise_and`, `bitwise_invert`, `bitwise_not`, `bitwise_or`, `bitwise_xor`, `ceil`, `clip`, `cos`, `deg2rad`, `degrees`, `divide`, `divmod`, `equal`, `floor`, `floor_divide`, `greater`, `greater_equal`, `hypot`, `invert`, `left_shift`, `less`, `less_equal`, `logical_and`, `logical_not`, `logical_or`, `logical_xor`, `maximum`, `minimum`, `mod`, `multiply`, `negative`, `not_equal`, `positive`, `pow`, `power`, `rad2deg`, `radians`, `remainder`, `right_shift`, `round`, `sign`, `sin`, `sqrt`, `subtract`, `tan`, `true_divide`, `where` |
| Reductions and products | `all`, `amax`, `sum`, `dot`, `matmul`, `cross`, `linalg.norm`, `linalg.det`, `determinant`, `distance`, `squared_distance`, `squared_length`, `normalize`, `coplanar` |
| Indexing and assembly | `argwhere`, `hstack`, `ix_`, `stack`, `unique` |
| Array methods | `astype`, `max`, `min`, `reshape`, `tobytes`, `tolist` |
| Operators | arithmetic including `//`, comparisons, integer/Boolean `&`, `|`, `^`, `~`, `<<`, `>>`, in-place arithmetic and bitwise operations, `divmod`, `@` for vectors and matrices, basic and supported advanced indexing |

The named elementwise arithmetic, comparison, bitwise, and unary operators
support `out` and `where`; masked-off operations are not evaluated. Without
`out`, masked elements are zero-filled. An `out` array may have a compatible
broadcast shape and a compatible dtype for these operators except `divide`,
which requires the exact broadcast shape and a float dtype. Some `out` paths
write directly when overlap permits; others use a temporary. Matrix multiplication and other elementwise functions
do not generally support these options. Only the three-argument form of `where`
is implemented. Reductions accept one integer axis or `None`, and `keepdims`.
For nonzero divisors, `floor_divide` and `//` use Python-compatible floating-point
floor division; `divmod` returns the quotient and remainder. Shifts require
integer or Boolean operands and return integer arrays, including for Boolean
inputs. Since nvarray stores only
`int64`, Boolean floor-division and shift results are `int64`; NumPy may use
`int8` for Boolean-array operands.
`linspace` has scalar endpoints; `round` has no
`decimals` or `out` argument. `unique` supports `axis=None` or `axis=0` and
`return_inverse`, but rejects NaN values. `empty` returns uninitialized array
storage; write every element before reading it. An empty shape returns a zero scalar.
When `divide` has no `out`, masked-off elements are zero-filled instead of
NumPy's unspecified uninitialized values.

## Limits

- At most four dimensions, including results of broadcasting, indexing,
  stacking, and dot products. The complete original SDF program has not been
  validated as a drop-in replacement.
- Structured dtypes, `float32`, other NumPy dtypes, and SciPy interoperability
  are not implemented. In particular, the upstream STL structured dtype and
  mesh `float32` output are outside this project's scope.
- Scalar Boolean indices and batched `@` are explicitly unsupported. Advanced
  indexing covers integer and Boolean arrays, but is not a claim of full NumPy
  indexing compatibility.
- Boolean-only power and remainder return `int64`, since NumPy's `int8`
  result dtype is not supported. NumPy's configurable `seterr` policy is not
  implemented. Floating-point `power` uses C `pow` except for the scalar
  exponent special cases described above; results for array exponents can
  differ from NumPy depending on layout.
  Other floating-point domain warnings, numerical corner cases, and optional
  parameters are not guaranteed to match.
- This is not a complete implementation of the Python Array API standard.
  It does not export its own NumPy-compatible buffers or expose dtype objects.

Reference semantics: NumPy's documentation for
[creation](https://numpy.org/doc/stable/reference/routines.array-creation.html),
[math](https://numpy.org/doc/stable/reference/routines.math.html),
[logic](https://numpy.org/doc/stable/reference/routines.logic.html),
[linear algebra](https://numpy.org/doc/stable/reference/routines.linalg.html),
[array manipulation](https://numpy.org/doc/stable/reference/routines.array-manipulation.html),
[set routines](https://numpy.org/doc/stable/reference/routines.set.html), and
[broadcasting](https://numpy.org/doc/stable/user/basics.broadcasting.html).

## pytest-benchmark

The benchmark suite compares both libraries for every currently exposed module
function, the array constructor, operators, methods, and selected Python
container operations. These are representative cases, not exhaustive
dtype, shape, layout, or argument coverage. Some constructor benchmarks differ
semantically: nvarray zero-initializes its result while NumPy's `ndarray`
constructor leaves it uninitialized.

On Linux WSL2 aarch64, Python 3.15.2 and NumPy 2.5.5, medians from
pytest-benchmark before and after the contiguous fast path were:

| Workload | Before | After |
|:---------|-------:|------:|
| nvarray contiguous float addition, 300,000 elements | 1.420 ms | 0.091 ms |
| nvarray strided float addition, 150,000 elements | 0.702 ms | 0.702 ms |
| nvarray box SDF, 100,000 points | 10.775 ms | 8.527 ms |
| NumPy contiguous float addition, 300,000 elements | 0.087 ms | 0.077 ms |
| NumPy box SDF, 100,000 points | 3.126 ms | 3.151 ms |

GCC reported vectorizing all nine contiguous arithmetic loops using 16-byte
vectors. Input construction is excluded, and results are checked against NumPy.
Timings are from one run of each build and may vary.
These historical timings predate the current scalar-returning indexing behavior.

For individual Python-level `a[i] *= 3` updates on 10,000 floats initialized to
`1, 2, ..., 10000`, pytest-benchmark measured these medians over 100 rounds:

| Backend | Before scalar fast path | After |
|:--------|-----------------------:|------:|
| NumPy | 1.178 ms | 1.188 ms |
| nvarray | 10.626 ms | 0.662 ms |

Each round starts with a fresh copy; copying is outside the timed section.
The timed loop includes Python iteration and multiplication as well as array
indexing, and NumPy and nvarray return different scalar types.

With the same inputs and methodology, runs compared individual updates with
the whole-array operation `a *= 3`, before and after the direct in-place path:

| Backend | Individual updates after | Whole-array before | Whole-array after |
|:--------|-------------------------:|-------------------:|------------------:|
| NumPy | 1,181.5 µs | 2.4 µs | 2.4 µs |
| nvarray | 668.5 µs | 252.8 µs | 2.2 µs |

Before the direct in-place path, nvarray copied a temporary result back through
the general assignment path. GCC reported vectorizing the new in-place loop
using 16-byte vectors. These timings do not isolate SIMD execution.

For the same inputs and 100-round methodology, separate runs compared
`a *= 3` with `a = a * 3`, which allocates a new array:

| Backend | In-place | Reassigned before scalar fast path | Reassigned after |
|:--------|---------:|-----------------------------------:|-----------------:|
| NumPy | 2.4 µs | 2.8 µs | 2.8 µs |
| nvarray | 2.2 µs | 4.5 µs | 3.2 µs |

### Operator and method benchmarks

The per-operation benchmarks use 10,000 elements, 30 rounds, and two warmups.
Results are checked against NumPy; input construction and, for mutations, a
fresh copy per round are outside the timed section. Binary operators use a
scalar operand, bitwise operations use integers, and `@` is a vector dot
product. Reflected operators put the scalar on the left and use values 1–4.
Methods operate on
float arrays; `astype` converts to integers. Slice assignment uses overlapping
views. These are medians in microseconds from one Linux WSL2 aarch64 run,
before the direct Python-scalar path above.

| Operation | NumPy µs | nvarray µs |
|:----------|---------:|-----------:|
| add | 2.60 | 4.20 |
| subtract | 2.60 | 4.40 |
| multiply | 2.60 | 4.10 |
| divide | 2.70 | 46.60 |
| modulo | 44.25 | 70.50 |
| power | 64.00 | 104.70 |
| less | 2.10 | 56.00 |
| less or equal | 2.00 | 51.90 |
| equal | 2.10 | 51.95 |
| not equal | 2.20 | 51.95 |
| greater | 2.10 | 46.10 |
| greater or equal | 2.00 | 46.20 |
| bitwise and | 2.60 | 44.10 |
| bitwise or | 2.60 | 44.10 |
| negative | 2.30 | 22.95 |
| absolute | 2.25 | 22.40 |
| invert | 2.30 | 42.70 |
| matrix multiply (`@`) | 5.30 | 82.90 |
| reflected add | 2.65 | 4.10 |
| reflected subtract | 2.70 | 4.20 |
| reflected multiply | 2.60 | 4.20 |
| reflected divide | 2.80 | 49.00 |
| reflected modulo | 46.10 | 72.85 |
| reflected power | 63.80 | 99.70 |
| reflected bitwise and | 2.60 | 44.40 |
| reflected bitwise or | 2.60 | 46.60 |
| scalar index read | 0.40 | 0.40 |
| slice read | 0.50 | 1.30 |
| overlapping slice assignment | 3.90 | 4.20 |
| in-place add, scalar | 2.20 | 2.10 |
| in-place add, array | 2.90 | 2.50 |
| in-place subtract, scalar | 2.20 | 2.00 |
| in-place subtract, array | 2.80 | 2.50 |
| in-place multiply, scalar | 2.20 | 2.10 |
| in-place multiply, array | 3.20 | 2.80 |
| in-place divide, scalar | 2.60 | 2.10 |
| in-place divide, array | 2.70 | 5.40 |
| copy | 2.20 | 27.80 |
| astype | 2.50 | 331.90 |
| reshape | 0.50 | 1.30 |
| ravel | 0.40 | 1.40 |
| transpose | 0.40 | 0.60 |
| sum | 2.40 | 25.80 |
| min | 1.90 | 27.40 |
| max | 1.70 | 27.30 |
| all | 2.50 | 24.35 |
| tolist | 72.50 | 4902.01 |
| tobytes | 2.10 | 30.00 |

Before optimization, nvarray's in-place add and subtract took approximately
253–254 µs, array multiply 252 µs, and divide 285–298 µs. Overlapping slice
assignment took 266 µs in the preceding run. Other slow operations above do not
necessarily have the same temporary-and-copy issue.

Additional in-place integer and Boolean benchmarks, from a later run:

| Operation | NumPy µs | nvarray µs |
|:----------|---------:|-----------:|
| integer add, scalar | 2.60 | 2.20 |
| integer add, array | 2.70 | 2.60 |
| integer subtract, scalar | 2.50 | 2.10 |
| integer subtract, array | 2.70 | 2.60 |
| integer multiply, scalar | 3.90 | 3.50 |
| integer multiply, array | 3.80 | 3.70 |
| Boolean add, scalar | 6.20 | 0.75 |
| Boolean add, array | 0.80 | 0.70 |
| Boolean multiply, scalar | 5.90 | 0.70 |
| Boolean multiply, array | 0.80 | 0.70 |

After optimizing assignment but before the direct integer and Boolean paths,
the nvarray timings in this table were approximately 45–49 µs per operation.
The earlier Boolean inputs were all true; the current benchmark alternates
true and false.

After removing temporary Python-scalar arrays from the general operator path,
representative 10,000-element medians were:

| Operation | Layout | NumPy µs | nvarray µs |
|:----------|:-------|---------:|-----------:|
| float multiply | contiguous | 2.70 | 3.00 |
| float multiply | strided | 4.60 | 42.40 |
| float divide | contiguous | 2.70 | 39.40 |
| float divide | strided | 4.65 | 44.50 |
| float less-than | contiguous | 2.00 | 44.05 |
| float less-than | strided | 5.60 | 47.50 |
| integer multiply | contiguous | 4.20 | 44.70 |
| integer multiply | strided | 5.50 | 45.35 |
| integer bitwise or | contiguous | 2.80 | 44.80 |
| integer bitwise or | strided | 5.50 | 45.30 |
| Boolean bitwise or | contiguous | 5.30 | 44.60 |
| Boolean bitwise or | strided | 5.30 | 44.80 |

These are from one run of 30 rounds. Except for contiguous float addition,
subtraction, and multiplication, these cases still use the general arithmetic
loop rather than a dedicated contiguous SIMD fast path.

### Python container operations

These medians are from one run, sorted by percentage difference relative to
NumPy. Iteration consumes 10,000 elements or 10,000 three-element rows into a
zero-length deque; row construction and validation are outside the timing.
Membership scans a 10,000-element float array. Length and iterator creation
use a 10,000-element array; truth testing uses a one-element array. Scalar
write repeatedly assigns the same value to an existing element.

| Operation | NumPy µs | nvarray µs | Difference |
|:----------|---------:|-----------:|-----------:|
| membership, last element | 2.800 | 2.000 | −29% |
| membership, absent | 2.800 | 2.000 | −29% |
| forward iteration, rows | 399.207 | 9,528.948 | +2,287% |
| reverse iteration, rows | 408.106 | 9,304.043 | +2,180% |
| truth | 0.057 | 0.139 | +145% |
| reverse iteration, strided | 210.303 | 284.205 | +35% |
| forward iteration, contiguous | 206.000 | 276.850 | +34% |
| forward iteration, strided | 216.750 | 284.949 | +31% |
| reverse iteration, contiguous | 205.453 | 269.955 | +31% |
| length | 0.057 | 0.058 | +1% |
| iterator creation | 0.071 | 0.071 | +1% |
| scalar write | 0.066 | 0.054 | −18% |

Positive differences mean nvarray is slower. The membership timings use a
vectorized native scan; without the native scan, Python's sequence fallback
constructed an array result for every inspected element and took roughly 3.6 ms.
Other timings are historical and predate the current scalar-returning indexing behavior.
Iteration includes Python iterator and scalar-object overhead, and NumPy and
nvarray yield different scalar types. Very short timings and percentages can
vary significantly between runs.

After an earlier change to scalar indexing, a single run measured
individual updates at 4.380 ms for nvarray versus 1.189 ms for NumPy, and
contiguous iteration at 518 µs versus 211 µs. Membership of a missing element
took 3.193 ms versus 2.900 µs. NumPy yields scalar objects in these workloads,
and these timings reflect the earlier nvarray implementation rather than its
current scalar-returning behavior.
With direct first-axis indexing, separate 30-round measurements of 10,000 rows
improved from 9.45 ms to 0.95 ms forward and 9.43 ms to 0.95 ms reverse;
NumPy measured 0.39 ms and 0.42 ms in the latter run. Rows remain views.

## Earlier fast-math experiment

On Linux WSL2 aarch64, Python 3.15.2 and NumPy 2.5.5, the box-distance
benchmark with 100,000 points gave these results:

| Backend | Time |
|:--------|-----:|
| NumPy | 3.15 ms |
| nvarray without fast-math | 10.78 ms |
| nvarray with fast-math | 9.91 ms |
| Python | 52.63 ms |

Each timing is the median of per-process medians of five runs: three processes
per nvarray build, alternated, and six for NumPy and Python. Both nvarray builds
used `-O3 -march=native`. The fast-math build was experimental and is no longer
the default: it produced incorrect NaN and signed-zero results. Input
construction is excluded; finite output values are checked against NumPy. This
is one workload on one machine, not a general performance claim.
Fourteen original upstream 3D primitive evaluators were also compared at 125
points against NumPy; complete mesh generation was not tested with nvarray.
