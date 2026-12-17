# nvarray design notes

## Dtype rules

nvarray has three storage types:

| `dtype` | Storage | Public aliases |
| --- | --- | --- |
| `float` | Native float64 | `float64` |
| `int` | Native signed int64 | `int64`, `intp` |
| `bool` | One-byte Boolean | `bool` |

These aliases are Python built-in types, not NumPy dtype objects. Reading an
element returns a Python `float`, `int`, or `bool`. We do not add float32,
complex, object, or structured storage to obtain broader NumPy compatibility.
External data can be converted into one of the three supported types.

### Where to provide `dtype=`

Provide it where choosing a type has a useful purpose:

- **Creation and conversion:** choose the storage type of the resulting array.
- **Accumulation:** choose how values are accumulated, not merely how the final
  answer is stored. This applies to `sum`, `prod`, `nansum`, `cumsum`,
  `cumprod`, `mean`, `var`, and `trace`.
- **Standard deviation:** accept an explicit floating dtype. Integral and
  Boolean accumulator dtypes are rejected, as NumPy cannot store the square
  root back into those accumulator types.
- **Assembly:** `concatenate` and `stack` can select the assembled dtype, subject
  to their casting rule. Supplying both `dtype` and `out` is an error.

Do not add `dtype=` to every arithmetic call simply because NumPy's ufunc
interface exposes it. Ordinary calculations infer their result type; callers
can request an explicit conversion with `astype` or an array conversion call.

### Defaults

| Operation | Default dtype rule |
| --- | --- |
| `array`, `asarray` | Preserve supported array/buffer types; infer from ordinary values |
| Ordinary Python sequences | All Boolean values give `bool`; all integers give `int`; otherwise use `float` |
| Empty ordinary sequences | `float`, unless a dtype is supplied |
| `zeros`, `ones`, `empty`, `eye`, `identity`, `nvarray` | `float` |
| Like constructors | Inherit the input dtype, including when overriding its shape |
| `full` | Infer from the fill value |
| `arange` | `int` when start, stop, and step are integers; otherwise `float` |
| `linspace` | `float` |
| `sum`, `prod`, `nansum`, `cumsum`, `cumprod`, `trace` | Integer and Boolean inputs accumulate as `int`; floating inputs as `float` |
| `mean`, `var`, `std` | `float` |

An explicit accumulator dtype can change the answer. For example, summing
`[1.9, 1.9]` with `dtype=int` accumulates converted integer values and gives
`2`; computing the floating sum and converting its result gives `3`.

Ordinary mixed numeric operations generally promote through
`bool → int → float`. Each operation still has its own result rules:
comparisons and logical operations return Boolean results, and true division
returns floating results. Integer arithmetic does not automatically widen
beyond int64; integer sums and products wrap modulo 2**64.

### Dtype, output storage, and casting

Keep these three choices distinct:

- `dtype` selects the requested calculation or storage type where supported.
- `out` supplies destination storage. Its dtype can differ from the calculated
  result if the call's conversion rules permit it.
- `casting` controls which conversions are allowed on calls exposing it.

For elementwise output conversion, the default is `same_kind`. With our three
storage types, the output rules are:

| Casting rule | Permitted result-to-output conversions |
| --- | --- |
| `no`, `equiv` | Same dtype only |
| `safe`, `same_kind` | Same dtype, `bool → int`, `bool → float`, `int → float` |
| `unsafe` | Any conversion among the three supported types |

This table describes output conversion. Input promotion and operation-specific
loop restrictions also apply. In particular, `safe` is NumPy's casting category;
it does not promise that every int64 value is represented exactly as float64.

Reduction and cumulative outputs permit conversion into their destination
dtype. An output integer array therefore does not replace an explicit integer
accumulator dtype. Some APIs impose stricter rules: `dot` requires the exact
result dtype, and `argmin`/`argmax` reject floating output arrays.

Changing dtype requires new storage. `astype(copy=False)` returns the original
array when its dtype already matches and still allocates when conversion is
needed. `array` and `asarray` with `copy=False` instead reject a required copy,
including a dtype conversion.

See [NUMPY_DIFFERENCES.md](../NUMPY_DIFFERENCES.md) for conversion limitations and
[TODO.md](../TODO.md) for remaining implementation and performance work.

## Performance targets

Run `./bin/python benchmarks/full_benchmark.py` for the full benchmark. It updates
`benchmarks/CURRENT_BENCHMARK_<arch>_<os>_<host>.md` and
`AI Files/BENCHMARK_TARGETS_<arch>_<os>_<host>.md`.

- Normal calls should be at least 1.2× faster than NumPy.
- Known empty-allocation and tiny-creation exceptions may be at most 1.05× slower.
- Array `len()` and byte/list exports (`tobytes`, `tolist` and variants) should
  reach parity with NumPy.
- Check individual cases, including arguments and output layouts; an aggregate
  median or win count does not establish that all targets are met.
- Retain tests, edge cases, benchmarks, documentation, and succinct opening
  docstrings when changing public behavior. Record useful optimization techniques
  in `AI Files/DEVELOPMENT_ISSUES.md` as they are found. Git remains read-only.

For borderline timings, save three full reports from the same unchanged build.
Combine them with `./bin/python "AI Files/tools/benchmark_targets.py" --reports RUN1.md
RUN2.md RUN3.md --output "AI Files/BENCHMARK_TARGET_REPEATS.md"` (one command). The result
uses each backend's median time per case; it does not select the fastest run.

Selected conversion functions and array methods use builtin-style dispatch.
They retain inspectable signatures and ordinary succinct docstrings. Like
NumPy's builtin functions, conversion functions assigned to Python classes do
not bind an instance; unbound native array methods take their receiver
positionally. Bound method arguments and return values are unchanged.
