# Optimization policy

## Kernel selection

Keep `tolist()` and `tolistoftuples()` as public Python interoperability
methods. Library internals must use buffers, typed storage, or direct
element access. Ask the maintainer before adding an internal call to
either export method. Tests and benchmarks may exercise the public exports.

Use the broadest implementation that preserves correctness and meets the applicable performance target. Start by improving and benchmarking the shared portable kernel, including what the compiler can achieve through auto-vectorization. Evaluate portable improvements separately from specialization work.

When the portable kernel leaves a measured gap, choose which scope to try first based on the source of the potential gain.

- **Architecture-specific.** Use an instruction set or another architecture feature and share the kernel across operating systems on that architecture.
- **Platform-specific.** Use an operating-system library or API and share the kernel across architectures on that platform.

Specialize for an **architecture/platform pairing** only when broader implementations leave a measured gap and the improvement depends on both. Benchmark the broader implementation before adding or retaining a narrower one. Remove a specialization when a broader kernel meets the applicable target and preserves correctness. Keep platform or architecture guards as narrow as the underlying dependency requires.

## Measurement and verification

- Before changing a kernel, read [the development notes](AI%20Files/DEVELOPMENT_ISSUES.md) and the latest native and common reports for the current machine. Measure a baseline if the reports do not represent the current checkout.
- Check individual cases against the repository's [benchmark targets](AI%20Files/tools/benchmark_targets.py). The usual target is 1.2× NumPy, with documented exceptions and a 1.25× target for specified Windows x86-64 math operations. Empty allocation may take up to 5% longer than NumPy at any size. Other measured non-small array creation cases must exceed 1.2× on every architecture and platform. Identity conversions and `copy=False` calls keep their own benchmark targets.
- Repeat borderline timings on the same machine using an unchanged build. Compare the median time for each backend and keep the fixtures and thresholds fixed when evaluating an optimization. Preserve results and relevant floating-point behavior, views, strides, and aliasing.
- Record worthwhile techniques in [AI Files/DEVELOPMENT_ISSUES.md](AI%20Files/DEVELOPMENT_ISSUES.md) as soon as they are discovered. Include the platform, compiler, measured cases, before-and-after timings, and any limits or failed experiments that matter for future work.
- At the end of each optimization session, run the full functional suite and both full benchmarks from the final checkout with the project's Python environment. Run the timed benchmarks sequentially.

  ```text
  python -m pytest -q
  python -m benchmarks.full_benchmark
  python -m benchmarks.full_benchmark --common
  ```

  The common benchmark command builds with `NVARRAY_COMMON_KERNELS`. If the runner cannot build on a target, verify a common-kernel build with equivalent full fixtures when available. Report any run that could not be completed and the specific blocker. Report remaining target misses alongside the native and common results.

## Public API changes

When adding, removing, or changing a public function, method, or argument:

- Update all affected tests and benchmarks in the same change. Remove obsolete cases and update benchmark inputs, expected results, and report labels as needed.
- Add benchmarks for public calls and operations when coverage is missing.
- Check the behavior of each affected argument within reason. Cover representative valid inputs, defaults, relevant edge cases, and invalid inputs or argument combinations that should raise an error.
- Update the affected documentation and docstrings. Start each public callable's docstring with a succinct standalone sentence describing what the call does. pdoc3 uses this opening sentence in the API reference.
