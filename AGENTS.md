# Optimization policy

## Kernel selection

Use the first level that meets the performance target. Work through these levels in order:

1. **Common (portable).** Improve the shared kernels first. Portable code can benefit from compiler auto-vectorization.
2. **Architecture-specific.** Share the kernel across operating systems on the same architecture, such as ARM64 or x86-64.
3. **Platform-specific.** Share the kernel across architectures on the same operating system, such as Windows, Linux, or macOS.
4. **Architecture/platform-specific.** Specialize for a pairing such as Windows ARM64 only when the broader kernels leave a measured gap.

Benchmark the broader implementation before adding or retaining a narrower one. Remove a specialization when a broader kernel meets the applicable target and preserves correctness. Keep platform or architecture guards as narrow as the underlying dependency requires.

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
