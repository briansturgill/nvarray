# Transcendental reference data and timings

Follow the [qualification guide](../TRANSCENDENTAL_HANDOFF.md) to build the
rounding helper and run the reference checker, range benchmark, and common
transcendental profile from a checkout of this branch.

| File | Coverage |
| --- | --- |
| `trig-reference.npz` | `sin`, `cos`, and `tan` |
| `reference-corpus.npz` | Inverse trig, hyperbolic and inverse hyperbolic, exponential and logarithm variants, and `power` |
| `fast-range-corpus.npz` | Inputs focused on the shared fast ranges, including reversed 2D views and aliased outputs |

These are the ARM64 qualification inputs and expected binary64 bit patterns.
Each file holds its input arrays, the nearest-even result bits, and the XOR
differences for toward-zero, upward, and downward rounding. The checker reads
these NumPy fixtures directly. Its trig check reports the exceptional-value
differences separately.

The [summary](reports/summary.txt) and [wide-range timings](reports/wide-results.md)
cover Linux and Windows ARM64. The report files preserve the three native
runs, the common run, and the per-platform target summaries.
