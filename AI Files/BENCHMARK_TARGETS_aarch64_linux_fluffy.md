# Benchmark target status

2168/2221 comparisons meet their target in the current full run.

**Run started** 2026-12-16 20:53 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 0.713× | ≥1.2× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 0.755× | ≥1.2× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 0.772× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.779× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 0.786× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.786× | ≥1.2× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 0.798× | ≥1.2× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 0.813× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.824× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.943× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.953× | ≥1.2× faster |
| asarray | 1,024 elements | 0.957× | ≥1.2× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 0.973× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.983× | ≥1.2× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 0.999× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.999× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.002× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.017× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.019× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.023× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.025× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 1.032× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.035× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.036× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.038× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.039× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.046× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.051× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.065× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.072× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.087× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.114× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.118× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.128× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.142× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.143× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.144× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.153× | ≥1.2× faster |
| zeros | 1,024 elements | 1.157× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.159× | ≥1.2× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 1.178× | ≥1.2× faster |
| asarray | 3 elements | 0.936× | small creation: ≤1.05× slower |
| Array method: tolist | 3 elements | 0.987× | parity |
| Array method: transpose | 3 elements | 1.189× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.192× | ≥1.2× faster |
