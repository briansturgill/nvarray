# NumPy transcendental result consistency

The probe passed explicitly typed NumPy float64 and float32 inputs to 16 ufuncs. Each dtype had 16 ordinary cases and three huge-angle trig cases, with 4,096 values per case. Ordinary first arguments spanned 0.05 to 0.9. Second arguments spanned 0.3 to 1.8. The huge-angle range was ±1e100 for float64 and ±1e20 for float32.

The comparisons used a contiguous array as the reference for NumPy scalars, one-element arrays, step-two and reversed views, the last element of a 17-element array, in-place output, masked output, and arrays with the sampled inputs separated by padding. In the padded-array test, the immediate neighbor was negative zero, NaN, infinity, a huge finite value, or the smallest positive subnormal. The comparison examined the same finite target value in the same position.

| Environment | NumPy | Float64 bit differences within NumPy | Float32 bit differences within NumPy |
| --- | --- | ---: | ---: |
| Fluffy WSL ARM64 | 2.5.5 | 0 / 1,011,712 | 0 / 1,011,712 |
| Fred WSL ARM64 | 2.5.5 | 0 / 1,011,712 | 0 / 1,011,712 |
| Fred Windows ARM64 | 2.5.5 | 0 / 1,011,712 | 0 / 1,011,712 |
| Bill WSL x86-64 | 2.5.5 | 0 / 1,011,712 | 0 / 1,011,712 |
| Bill Windows x86-64 | 2.5.4 | 0 / 1,011,712 | 0 / 1,011,712 |
| Theburrow macOS ARM64 | 2.5.5 | 0 / 1,011,712 | 0 / 1,011,712 |

## NumPy compared with native scalar math

The probe called the host's glibc libm, Windows UCRT, or Apple libSystem directly for each value. All sampled float64 results matched the host scalar results. The table gives ordinary float32 mismatches out of 4,096 and the maximum distance in representable float32 steps.

| Environment | sin | cos | log | exp |
| --- | ---: | ---: | ---: | ---: |
| Fluffy WSL ARM64 | 184 / 1 | 259 / 1 | 0 / 0 | 0 / 0 |
| Fred WSL ARM64 | 184 / 1 | 259 / 1 | 0 / 0 | 0 / 0 |
| Fred Windows ARM64 | 184 / 1 | 259 / 1 | 0 / 0 | 0 / 0 |
| Bill WSL x86-64 | 184 / 1 | 259 / 1 | 873 / 3 | 1,562 / 2 |
| Bill Windows x86-64 | 134 / 1 | 254 / 1 | 874 / 3 | 1,562 / 2 |
| Theburrow macOS ARM64 | 180 / 1 | 259 / 1 | 0 / 0 | 0 / 0 |

Every other sampled float32 case matched native scalar math. On Bill WSL, disabling NumPy's optional x86 dispatch tiers in a separate process changed the four ordinary float32 cases above and made them match glibc scalar results. Layouts and batch sizes still matched within that process. [NumPy CPU dispatch documentation](https://numpy.org/doc/stable/reference/simd/build-options.html#runtime-dispatch)

Fluffy and Fred WSL matched array bits across all 38 sampled cases. The probe covered finite target values. Floating-point flags, errno, and NaN payloads in the target were outside this test.
