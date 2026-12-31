Read RULES.md first. Where this file and RULES.md disagree, RULES.md wins.

# Building from source

You need a C++17 compiler, Python 3.12 or newer with its headers, and a venv. From the checkout:

```text
python -m pip install "setuptools>=75" "Cython>=3.1" pytest pytest-benchmark "numpy<2.6" manifold3d==3.5.5
python setup.py build_ext --inplace
python -m pytest -q
```

Rebuild after every change to a `.pyx`, `.pxi`, `.cpp` or `.h` file, or Python loads the old extension.

# Optimization policy

## Kernel selection

Keep `tolist()` and `tolistoftuples()` as public Python interoperability
methods. Library internals must use buffers, typed storage, or direct
element access. Ask the maintainer before adding an internal call to
either export method. Tests and benchmarks may exercise the public exports.

Start with the shared portable loop. If a call is slow, find out why first. If it takes a bad route or lacks a shortcut, fix that in plain code.

Add native code only when the loop itself is the problem and the speed justifies it, above all where a call is more than 1.2x slower than NumPy. Keep it all in `nvarray/_kernels/native.h`. The portable loop stays as its fallback and its tail. One native loop should serve as many operations as it can. If it isn't clearly faster in the built nvarray, take it out again.

## Speed priorities

Two things come before everything else. They make or break nvarray.

1. Vector calls mixed with ordinary Python loops, on arrays of mostly under 1,000 elements and often under 100. Looping, lookup, indexing and returning a result must be as fast as possible. Aim for at least 4× NumPy.
2. The ndarray interface: the way to and from Manifold, SciPy, NumPy and other compiled code must be as fast as possible, in both directions. nvarray is where people change their arrays element by element.

Small arrays matter most, around 40 points and up to about 200 elements. Next come arrays of 1,500 to 150,000 numbers, the usual size of a 3D model.

Don't accept a speedup for large arrays if it slows small ones.

## Measurement and verification

- Before changing a kernel, read the latest relevant benchmark reports for the current machine. Measure a baseline if the reports do not represent the current checkout.
- Check individual cases against the repository's [benchmark targets](AI%20Files/tools/benchmark_targets.py). The usual target is 1.2× NumPy, with documented exceptions and a 1.25× target for specified Windows x86-64 math operations. Empty allocation may take up to 5% longer than NumPy at any size. Other measured non-small array creation cases must exceed 1.2× on every architecture and platform. Identity conversions and `copy=False` calls keep their own benchmark targets.
- Repeat borderline timings on the same machine using an unchanged build. Compare the median time for each backend and keep the fixtures and thresholds fixed when evaluating an optimization. Preserve results and relevant floating-point behavior, views, strides, and aliasing.
- Output reuse rows use a 2.0× NumPy speed target.
- Group all benchmark comparisons below 2.0× NumPy for optimization triage with `AI Files/tools/benchmark_targets.py --triage`.
- Skip scalar-default transcendental target misses when choosing optimization work. Keep them in benchmark reports and target counts.
- Skip target misses for `empty` and the `nvarray` constructor when choosing optimization work. Keep both in benchmark reports and target counts.
- Skip array protocol `len()` when choosing optimization work. Keep its parity target and report its timings.
- Skip pickle and astype comparisons when choosing optimization work. Keep their benchmark rows and target counts.
- During development, rebuild after native edits and run focused pytest selections for the changed operation and its callers. Run the full functional suite before committing or after changing shared headers.
- When a loop changes, run `tests/test_vectorized_loops.py` and `tests/test_vector_speed.py`. They catch a loop that stopped vectorizing or a call that got slow.
- Both compare with a record for each compiler version and CPU, in `tests/vectorized_loops/` and `tests/vector_speed/`. A compiler without a record is skipped. After changing a loop on purpose, or for a new compiler, read the report first and make sure nothing was lost. Then write new records on a quiet machine:

  ```text
  python tests/test_vectorized_loops.py --update
  python tests/test_vector_speed.py --update
  ```

- After every optimization, run the speed check on bill, in `aiagent_files/speed-check`, with the Python of `aiagent_files/pickle-check/venv-new`. It takes about 15 minutes. It builds the checkout it is given on all five systems and compares it with v0.9.6, with the last measured commit and with NumPy. `limits.py` holds the versions and the limits. Nothing else may be using the machines meanwhile. Explain or fix every call that `failures.tsv` lists as slower than the last measured commit.

  ```text
  python check.py <checkout>
  ```

- At the end of each optimization session, run the full functional suite and the native full benchmark from the final checkout with the project's Python environment.

  ```text
  python -m pytest -q
  python -m benchmarks.full_benchmark
  ```

  To check the portable loops too, add `--common --verify-common` to the second. It makes its own build.

  Report any run that could not be completed and the specific blocker. Report remaining target misses alongside the native results.

## Public API changes

Python numbers, lists, tuples and nvarrays go in and out; native data stays
inside. NumPy's types never come in. Buffers of other libraries, NumPy arrays
included, enter only through `array()` and `asarray()`, and `frombuffer()` reads
raw bytes. A single NumPy number must become a Python one first, with `float()`
or `int()`, and text is never read as a number. Everything else raises
`TypeError`, inside lists too. This is on purpose: once NumPy's types mix in,
people quietly get slow indexing and NumPy numbers back. Don't loosen it. An
index, axis, shape or count must be an `int`, not `np.int64`, `True` or another
object with `__index__`. Read them with `_whole()`. Dtype
arguments accept Python float, int, bool, supported strings and None wherever
allowed.
Bools take boolean operators and comparisons, nothing else. `mask + 1`,
`x * mask`, `sin(mask)` and `mask.max()` raise `TypeError`, although NumPy allows
them. This is on purpose too, so don't make them work because NumPy does. The
rule is in `RULES.md`, and `tests/test_bool_rule.py` tests it. Nor do bools and
numbers mix in an array: `mask[0] = 1`, `x[0] = True` and `array([True, 2])` raise
too. `tests/test_bools_and_numbers.py` tests that.
NumPy dtype objects and NumPy scalar classes are rejected. Use NumPy as a reference
for the shared supported behavior. Workload substitution adapters are test
infrastructure and do not define new public API requirements.

Ask the maintainer directly and obtain approval before restoring any
deliberately removed function, argument, or behavior. Check the list below
and the current public signatures first. Historical
audits and NumPy signatures can describe features intentionally excluded here.

Left out on purpose:

- The `where=` argument. The function `where` stays.
- Complex numbers, with `real`, `imag`, `conjugate`, `iscomplex` and `iscomplexobj`.
- The arguments `sig`/`signature`, `initial`, `subok`, `device`, `like` and `stable`, and a precomputed mean.
- `axisa`, `axisb` and `axisc` of `cross`, `ndmin` and `ndmax` of `array`, `sorted` of `unique`, `sorter` of `searchsorted`, and `axes` of `matmul`.
- NumPy arrays, as operands, indices or values to assign, and NumPy numbers.
- Arrays with no dimensions, so a reduction to one number can't take `out=`. Use `keepdims=True` where there is one.

`API.pyi` defines the public API, and only the maintainer changes it. If `tests/test_api_file.py` fails, fix the code, or ask. Never edit or generate `API.pyi` to make the test pass. `AI Files/PUBLIC_API_COVERAGE.csv` is something else: it follows the code and only tracks which arguments have tests.

Signatures copy NumPy's:

- NumPy's argument names, in NumPy's order. Options nvarray doesn't have are left out.
- Every option needs its name, `axis=`, `out=` and `dtype=` included, even where it can't be left out. Put it after `*`.
- Only inputs go by position, as in `add(x, y)`, `arange(0, 10, 2)` or `clip(a, 0, 1)`. A method with a single argument takes it either way, as in `a.astype(int)`. The axes of `transpose` are the one exception.
- No `**kwargs`. Write out every argument.

Name the options in our own code, tests and examples too.

The public API is settled. Ask the maintainer before adding, removing or renaming a function or argument.

When adding, removing, or changing a public function, method, or argument:

- Update all affected tests and benchmarks in the same change. Remove obsolete cases and update benchmark inputs, expected results, and report labels as needed.
- Add benchmarks for public calls and operations when coverage is missing.
- Check the behavior of each affected argument within reason. Cover representative valid inputs, defaults, relevant edge cases, and invalid inputs or argument combinations that should raise an error.
- Update the affected documentation and docstrings. Start each public callable's docstring with a succinct standalone sentence describing what the call does. pdoc3 uses this opening sentence in the API reference.
