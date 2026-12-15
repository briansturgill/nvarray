# nvarray full benchmark (amd64, windows)

Measured on `bill on Windows x86-64` with Clang 21.1.8 and the MSVC linker from the `integration/shared-transcendentals` worktree. Both hosts used the same source archive (SHA-256 prefix `e2a02eb59138`) and NumPy 2.5.5. The benchmark copy adds a Clang target annotation on the runtime-guarded SSE4.1 rounding helper.

**2026-12-14 19:51 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1956/1997**
Median nvarray vs NumPy: **3.12× faster** · Average nvarray vs NumPy: **5.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,185.0 | 12,425.0 | 1.52× slower |
| arctan **NumPy wins** | 1,024 elements | 5,790.5 | 8,537.5 | 1.47× slower |
| power **NumPy wins** | 1,024 elements | 17,964.0 | 25,709.0 | 1.43× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,755.0 | 13,910.0 | 1.43× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,820.0 | 37,685.0 | 1.41× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,245.0 | 12,815.0 | 1.39× slower |
| pow **NumPy wins** | 1,024 elements | 18,389.0 | 25,488.0 | 1.39× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,759.5 | 9,365.0 | 1.39× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,950.0 | 24,700.0 | 1.38× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,800.0 | 23,800.0 | 1.34× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,400.0 | 24,200.0 | 1.32× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,875.0 | 25,480.0 | 1.28× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,900.0 | 22,800.0 | 1.27× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,000.0 | 24,100.0 | 1.27× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,600.0 | 22,400.0 | 1.20× slower |
| arctan2 **NumPy wins** | 1,024 elements | 13,791.5 | 16,396.0 | 1.19× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,800.0 | 17,500.0 | 1.18× slower |
| arccos **NumPy wins** | 1,024 elements | 6,541.6 | 7,717.6 | 1.18× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,310.0 | 1,530.0 | 1.17× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,000.0 | 18,300.0 | 1.14× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,000.0 | 18,300.0 | 1.14× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,795.0 | 8,880.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,740.0 | 24,425.0 | 1.12× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,000.0 | 1.11× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,500.0 | 17,100.0 | 1.10× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 793.3 | 859.9 | 1.08× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,400.0 | 21,900.0 | 1.07× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 791.1 | 844.5 | 1.07× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,900.0 | 21,100.0 | 1.06× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 809.7 | 849.5 | 1.05× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 24,050.0 | 25,100.0 | 1.04× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 808.0 | 842.0 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 5,916.0 | 6,151.5 | 1.04× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 866.8 | 893.1 | 1.03× slower |
| sinh **NumPy wins** | 1,024 elements | 8,805.5 | 8,997.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,240.0 | 10,450.0 | 1.02× slower |
| log **NumPy wins** | 1,024 elements | 5,932.5 | 6,044.5 | 1.02× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,570.0 | 12,740.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.0 | 54.4 | 1.01× slower |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| Output reuse: log10 | 512 × 3, float64 | 8,375.0 | 8,365.0 | 1.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,050.0 | 15,900.0 | 1.01× faster |
| Output reuse: sign | 512 × 3, float64 | 1,490.0 | 1,460.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 15,700.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 231.7 | 224.2 | 1.03× faster |
| asarray | 1,024 elements | 92.5 | 89.5 | 1.03× faster |
| ascontiguousarray | 1,024 elements | 92.5 | 89.5 | 1.03× faster |
| asarray | 3 elements | 92.5 | 89.0 | 1.04× faster |
| ascontiguousarray | 3 elements | 93.5 | 89.0 | 1.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 670.0 | 1.06× faster |
| random.rand | 1,024 elements | 7,283.5 | 6,833.5 | 1.07× faster |
| log1p | 1,024 elements | 7,989.0 | 7,466.0 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 881.9 | 823.3 | 1.07× faster |
| Array protocol: len | 1,024 int64 elements | 54.5 | 50.6 | 1.08× faster |
| Array method: tolist | 3 elements | 133.1 | 123.1 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 13,500.0 | 1.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,328.0 | 19,667.5 | 1.08× faster |
| integer operator.greater | 1,024 elements, int64 | 887.7 | 816.7 | 1.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 892.4 | 816.9 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 11,900.0 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 11,300.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 13,600.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 98.9 | 87.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,585.5 | 2,293.1 | 1.13× faster |
| bincount | 1,024 elements | 1,513.0 | 1,340.0 | 1.13× faster |
| hypot | 1,024 elements | 5,456.2 | 4,805.5 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,013.5 | 14,956.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,810.0 | 78,943.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,420.0 | 6,490.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 335.0 | 291.6 | 1.15× faster |
| divide | 1,024 elements | 1,008.4 | 876.3 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 8,300.0 | 1.17× faster |
| vecdot | 1,024 elements | 917.0 | 779.5 | 1.18× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,836.0 | 65,931.0 | 1.18× faster |
| true divide | 1,024 elements | 993.8 | 841.3 | 1.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 30,400.0 | 25,700.0 | 1.18× faster |
| fmax | 1,024 elements | 879.5 | 741.5 | 1.19× faster |
| exp | 1,024 elements | 5,747.0 | 4,845.0 | 1.19× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,715.0 | 11,540.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,645.0 | 57,524.0 | 1.19× faster |
| Array method: transpose | 3 elements | 261.5 | 218.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| logical not | 1,024 elements | 1,202.0 | 992.4 | 1.21× faster |
| integer not equal | 1,024 elements, int64 | 807.8 | 665.2 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,300.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 890.0 | 720.0 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,015.0 | 11,290.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 184.0 | 1.24× faster |
| expm1 | 1,024 elements | 6,500.0 | 5,216.0 | 1.25× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,250.0 | 14,615.0 | 1.25× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,489.0 | 45,032.0 | 1.25× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,400.0 | 1.26× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 540.0 | 1.26× faster |
| fmin | 1,024 elements | 924.0 | 733.0 | 1.26× faster |
| logical and | 1,024 elements | 1,605.8 | 1,265.1 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| Array method: transpose | 1,024 elements | 268.0 | 209.5 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 125.0 | 1.28× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 7,300.0 | 1.28× faster |
| fmin.different | 1,024 elements | 879.5 | 686.5 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,100.0 | 1.29× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 720.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,750.0 | 2,900.0 | 1.29× faster |
| Output reuse: less | 512 × 3, float64 | 935.0 | 720.0 | 1.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,650.0 | 3,570.0 | 1.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 2,800.0 | 1.30× faster |
| Output reuse: equal | 512 × 3, float64 | 900.0 | 690.0 | 1.30× faster |
| random.seed | seed value | 1,438.0 | 1,099.5 | 1.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.0 | 700.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,230.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,800.0 | 1.32× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 700.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,545.0 | 7,135.0 | 1.34× faster |
| Output reuse: sin | 512 × 3, float64 | 4,910.0 | 3,630.0 | 1.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 650.0 | 480.0 | 1.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,655.5 | 18,927.5 | 1.36× faster |
| integer equal | 1,024 elements, int64 | 774.8 | 570.2 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 1,150.0 | 840.0 | 1.37× faster |
| random.uniform | 1,024 elements | 9,426.5 | 6,882.5 | 1.37× faster |
| integer operator.not equal | 1,024 elements, int64 | 837.1 | 610.6 | 1.37× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 400.0 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,900.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 390.0 | 1.38× faster |
| Output reuse: exp | 512 × 3, float64 | 8,805.0 | 6,350.0 | 1.39× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 770.0 | 1.39× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.5 | 125.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,274.6 | 2,344.5 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,230.0 | 880.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| float64 | scalar 3 | 132.5 | 93.5 | 1.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,300.0 | 17,700.0 | 1.43× faster |
| integer operator.equal | 1,024 elements, int64 | 841.4 | 588.3 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| Output reuse: tan | 512 × 3, float64 | 6,490.0 | 4,480.0 | 1.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,400.0 | 1.45× faster |
| float64 | scalar 1,024 | 135.5 | 93.0 | 1.46× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 350.0 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,835.0 | 4,000.0 | 1.46× faster |
| fromiter | 1,024 elements | 17,699.5 | 12,018.0 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 390.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 2,550.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,800.0 | 1.50× faster |
| log2 | 1,024 elements | 9,089.5 | 6,054.5 | 1.50× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,740.0 | 1,820.0 | 1.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,050.0 | 17,300.0 | 1.51× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 630.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,300.0 | 1.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,425.0 | 2,260.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 2,700.0 | 1.52× faster |
| Array method: reshape | 1,024 elements | 216.8 | 142.2 | 1.52× faster |
| iterable | 1,024 elements | 137.5 | 90.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,600.0 | 5,600.0 | 1.54× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 560.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 2,400.0 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,180.9 | 764.9 | 1.54× faster |
| iterable | 3 elements | 140.0 | 90.5 | 1.55× faster |
| divmod | 1,024 elements | 14,468.0 | 9,321.9 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 8,855.0 | 5,695.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 520.0 | 1.56× faster |
| random.randint | 1,024 elements | 12,236.5 | 7,850.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,500.0 | 5,450.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,000.0 | 5,700.0 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,220.0 | 770.0 | 1.58× faster |
| isfinite | 1,024 elements | 1,061.5 | 666.5 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,290.0 | 2,690.0 | 1.59× faster |
| sqrt out | 512 elements | 880.0 | 550.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 5,800.0 | 1.60× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 810.5 | 502.6 | 1.61× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,145.0 | 17,430.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,978.5 | 1,225.0 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 1,440.0 | 890.0 | 1.62× faster |
| sign | 1,024 elements | 1,546.4 | 955.4 | 1.62× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 500.0 | 1.62× faster |
| maximum | 1,024 elements | 849.5 | 522.9 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| atleast 1d | 3 elements | 302.0 | 185.5 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.5 | 185.0 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 730.0 | 1.63× faster |
| integer minimum | 1,024 elements, int64 | 823.8 | 502.2 | 1.64× faster |
| less equal | 1,024 elements | 723.3 | 439.5 | 1.65× faster |
| interp | 1,024 elements | 8,492.0 | 5,148.5 | 1.65× faster |
| Output reuse: isfinite | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,325.0 | 8,070.0 | 1.65× faster |
| greater | 1,024 elements | 725.6 | 436.7 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,249.0 | 2,543.6 | 1.67× faster |
| equal | 1,024 elements | 726.2 | 434.3 | 1.67× faster |
| less | 1,024 elements | 731.8 | 437.3 | 1.67× faster |
| minimum | 1,024 elements | 820.8 | 489.9 | 1.68× faster |
| not equal | 1,024 elements | 725.0 | 432.1 | 1.68× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,140.0 | 1,860.0 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 1,320.0 | 1.69× faster |
| Output reuse: stack | 512 × 3, float64 | 7,440.0 | 4,395.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| Array method: ravel | 1,024 elements | 149.0 | 87.8 | 1.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 800.0 | 1.70× faster |
| Array method: reshape | 3 elements | 215.4 | 126.4 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| flip | 3 elements | 480.5 | 281.5 | 1.71× faster |
| greater equal | 1,024 elements | 723.4 | 423.0 | 1.71× faster |
| flip | 1,024 elements | 481.0 | 281.0 | 1.71× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| pow | 3 elements | 485.3 | 281.6 | 1.72× faster |
| power | 3 elements | 484.2 | 280.9 | 1.72× faster |
| Output reuse: round | 512 × 3, float64 | 1,635.0 | 940.0 | 1.74× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Array method: ravel | 3 elements | 152.5 | 86.9 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| round.decimals | 1,024 elements | 4,188.5 | 2,352.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,628.7 | 3,714.5 | 1.78× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 420.0 | 1.79× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| around.decimals | 1,024 elements | 4,242.0 | 2,360.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,810.0 | 1,550.0 | 1.81× faster |
| frombuffer.writable | 3 elements | 269.5 | 148.5 | 1.81× faster |
| linalg.norm | 1,024 elements | 1,506.4 | 828.2 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,900.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,800.0 | 1.82× faster |
| multiply | 1,024 elements | 821.4 | 450.5 | 1.82× faster |
| where(condition): 1d | 8 elements | 420.0 | 230.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.0 | 12,200.0 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 3,774.3 | 2,061.2 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| integer negative | 1,024 elements, int64 | 666.6 | 363.5 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,700.0 | 11,800.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,150.0 | 2,800.0 | 1.84× faster |
| sin | 1,024 elements | 4,257.7 | 2,313.0 | 1.84× faster |
| ndim | 1,024 elements | 214.5 | 116.5 | 1.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,145.0 | 14,195.0 | 1.84× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,530.0 | 830.0 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,080.0 | 14,125.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,700.0 | 11,750.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,800.0 | 11,800.0 | 1.85× faster |
| ndim | 3 elements | 213.5 | 115.5 | 1.85× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,710.0 | 925.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,250.0 | 5,000.0 | 1.85× faster |
| nvarray | 3 elements | 189.2 | 102.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,900.0 | 11,800.0 | 1.86× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| logical xor | 1,024 elements | 2,146.8 | 1,154.9 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 780.0 | 1.86× faster |
| subtract | 1,024 elements | 706.5 | 379.9 | 1.86× faster |
| cos | 1,024 elements | 4,296.7 | 2,308.9 | 1.86× faster |
| sin out | 512 elements | 2,950.0 | 1,580.0 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,700.0 | 12,100.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,150.0 | 5,400.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 273.0 | 145.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,350.0 | 10,800.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,800.0 | 12,100.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 5,200.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,995.0 | 14,280.0 | 1.89× faster |
| fromiter | 3 elements | 617.0 | 326.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 2,900.0 | 1.90× faster |
| zeros | 3 elements | 191.5 | 100.9 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| operator.divmod | 1,024 elements | 9,104.5 | 4,786.6 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| right shift | 1,024 elements | 1,912.4 | 1,003.7 | 1.91× faster |
| diagonal | 1 × 3 | 718.5 | 377.0 | 1.91× faster |
| empty | 3 elements | 184.2 | 96.6 | 1.91× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,800.0 | 4,600.0 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 10,700.0 | 1.92× faster |
| trunc | 1,024 elements | 797.0 | 415.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,500.0 | 1.92× faster |
| integer divmod | 1,024 elements, int64 | 9,213.4 | 4,798.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 11,800.0 | 1.92× faster |
| size | 1,024 elements | 254.0 | 132.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 5,300.0 | 1.92× faster |
| zeros | 1,024 elements | 349.5 | 181.4 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,850.0 | 10,300.0 | 1.93× faster |
| ceil | 1,024 elements | 714.5 | 370.6 | 1.93× faster |
| size | 3 elements | 254.5 | 132.0 | 1.93× faster |
| Array method: max | 1,024 elements | 886.9 | 459.8 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,150.0 | 9,400.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 2,900.0 | 1.93× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 580.0 | 1.93× faster |
| var | 1,024 elements | 11,615.5 | 5,993.0 | 1.94× faster |
| trunc | 3 elements | 420.0 | 216.5 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,700.0 | 9,100.0 | 1.95× faster |
| frombuffer | 3 elements | 285.0 | 146.5 | 1.95× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,415.0 | 39,275.0 | 1.95× faster |
| floor | 1,024 elements | 720.3 | 369.7 | 1.95× faster |
| isscalar | 3 elements | 661.0 | 339.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,000.0 | 4,600.0 | 1.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,560.0 | 3,350.0 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,390.0 | 3,260.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,800.0 | 10,100.0 | 1.96× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,490.0 | 760.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| frombuffer | 1,024 elements | 286.0 | 145.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 9,350.0 | 1.97× faster |
| isinf | 1,024 elements | 1,027.0 | 521.5 | 1.97× faster |
| isscalar | 1,024 elements | 647.5 | 328.5 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,650.0 | 8,950.0 | 1.97× faster |
| add | 1,024 elements | 780.9 | 395.6 | 1.97× faster |
| rint | 1,024 elements | 795.5 | 402.5 | 1.98× faster |
| Array method: min | 1,024 elements | 901.7 | 455.7 | 1.98× faster |
| Output reuse: sin | 8 × 3, float64 | 475.0 | 240.0 | 1.98× faster |
| diagonal | 32 × 32 | 748.5 | 378.0 | 1.98× faster |
| Array method: copy | 3 elements | 276.7 | 139.4 | 1.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,120.0 | 36,705.0 | 1.99× faster |
| Array method: flatten | 3 elements | 277.6 | 139.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 4,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 4,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,000.0 | 3,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 850.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| normalize | 1,024 elements | 3,017.4 | 1,505.6 | 2.00× faster |
| arcsinh | 1,024 elements | 18,549.5 | 9,248.5 | 2.01× faster |
| squeeze | 1 × 3 | 393.0 | 195.5 | 2.01× faster |
| operator.right shift | 1,024 elements | 1,945.9 | 967.2 | 2.01× faster |
| copysign | 3 elements | 448.0 | 221.5 | 2.02× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,250.0 | 2,100.0 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 340.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 728.3 | 358.4 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 5,571.6 | 2,734.1 | 2.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,360.0 | 2,630.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,350.0 | 3,600.0 | 2.04× faster |
| unique | 1,024 elements | 13,527.0 | 6,624.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 9,400.0 | 2.04× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,210.0 | 3,040.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,495.0 | 730.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 76,660.0 | 37,325.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,500.0 | 9,000.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,550.0 | 9,500.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| full | 1,024 elements | 1,162.5 | 564.5 | 2.06× faster |
| sinh | 3 elements | 433.0 | 210.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 765.0 | 370.0 | 2.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,110.0 | 11,645.0 | 2.07× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,470.0 | 710.0 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| fabs | 3 elements | 428.0 | 206.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,700.0 | 9,000.0 | 2.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,220.0 | 13,080.0 | 2.08× faster |
| fmax | 3 elements | 473.5 | 227.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| fmin | 3 elements | 484.0 | 231.5 | 2.09× faster |
| nvarray | 1,024 elements | 330.2 | 157.5 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 380.0 | 2.11× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 380.0 | 2.11× faster |
| var | 3 elements | 9,646.5 | 4,579.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,650.0 | 2,200.0 | 2.11× faster |
| atleast 2d | 1,024 elements | 563.5 | 266.5 | 2.11× faster |
| argmax | 1,024 elements | 1,290.0 | 610.0 | 2.11× faster |
| concatenate | 3 elements | 791.0 | 374.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,065.0 | 2,390.0 | 2.12× faster |
| logical or | 1,024 elements | 1,617.9 | 763.3 | 2.12× faster |
| rint | 3 elements | 423.0 | 199.5 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| arcsin | 3 elements | 406.0 | 191.0 | 2.13× faster |
| atleast 2d | 3 elements | 564.5 | 265.5 | 2.13× faster |
| arctan | 3 elements | 424.5 | 199.5 | 2.13× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 540.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,250.0 | 2.13× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,580.0 | 740.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,665.0 | 5,915.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 2,400.0 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| sin out | 8 elements | 430.0 | 200.0 | 2.15× faster |
| square | 3 elements | 463.0 | 215.0 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,750.0 | 810.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,750.0 | 11,900.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 710.0 | 2.17× faster |
| tan | 1,024 elements | 6,246.6 | 2,878.0 | 2.17× faster |
| empty | 1,024 elements | 232.2 | 106.8 | 2.17× faster |
| remainder | 3 elements | 479.6 | 220.5 | 2.18× faster |
| bincount | 3 elements | 430.5 | 197.5 | 2.18× faster |
| cumprod | 1,024 elements | 5,004.6 | 2,295.5 | 2.18× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,400.0 | 37,315.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 2,650.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 2,350.0 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 5,200.0 | 2.19× faster |
| mod | 3 elements | 481.7 | 219.7 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,950.0 | 1,800.0 | 2.19× faster |
| log10 | 3 elements | 413.5 | 188.0 | 2.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 650.0 | 2.20× faster |
| where(condition): 2d | 512 × 2 | 6,445.0 | 2,925.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,400.0 | 2.21× faster |
| expm1 | 3 elements | 423.5 | 191.5 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,900.0 | 11,700.0 | 2.21× faster |
| log | 3 elements | 434.0 | 196.0 | 2.21× faster |
| subtract | 3 elements | 431.6 | 194.9 | 2.21× faster |
| log1p | 3 elements | 410.0 | 185.0 | 2.22× faster |
| array | 3 elements | 377.2 | 170.2 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,490.0 | 670.0 | 2.22× faster |
| log2 | 3 elements | 421.5 | 189.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,850.0 | 11,600.0 | 2.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 1,220.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 650.0 | 2.23× faster |
| integer multiply | 1,024 elements, int64 | 1,079.2 | 483.3 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,250.0 | 11,300.0 | 2.23× faster |
| prod | 1,024 elements | 2,605.5 | 1,166.0 | 2.23× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.0 | 660.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,250.0 | 11,700.0 | 2.24× faster |
| negative | 1,024 elements | 708.7 | 315.6 | 2.25× faster |
| multiply | 3 elements | 433.5 | 192.7 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,950.0 | 2,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,250.0 | 11,200.0 | 2.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,150.0 | 510.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,500.0 | 11,300.0 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,620.0 | 2,490.0 | 2.26× faster |
| add | 3 elements | 425.8 | 188.6 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,550.0 | 2.26× faster |
| deg2rad | 3 elements | 382.9 | 169.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| array split | 1,024 elements | 6,833.0 | 3,021.0 | 2.26× faster |
| left shift | 1,024 elements | 1,615.0 | 712.9 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,750.0 | 9,600.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,250.0 | 2.27× faster |
| Output reuse: clip | 512 × 3, float64 | 2,790.0 | 1,230.0 | 2.27× faster |
| radians | 3 elements | 389.3 | 171.3 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,410.0 | 620.0 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 429.4 | 188.8 | 2.27× faster |
| nanmin | 1,024 elements, finite/NaN | 3,324.0 | 1,460.5 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 2,300.0 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 210.0 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,600.0 | 700.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,650.0 | 9,900.0 | 2.29× faster |
| nanmax | 1,024 elements, finite/NaN | 3,310.5 | 1,446.5 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,700.0 | 9,900.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| degrees | 3 elements | 382.3 | 165.9 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 9,500.0 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,800.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,750.0 | 9,800.0 | 2.32× faster |
| isnan | 3 elements | 439.0 | 189.0 | 2.32× faster |
| exp | 3 elements | 409.0 | 176.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 2,300.0 | 2.33× faster |
| floor divide | 1,024 elements | 15,121.0 | 6,498.7 | 2.33× faster |
| integer remainder | 1,024 elements, int64 | 8,115.6 | 3,487.2 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,750.0 | 750.0 | 2.33× faster |
| empty like | 3 elements | 360.5 | 154.5 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 4,150.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,050.0 | 9,400.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.0 | 9,800.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 4,300.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| fmin.different | 3 elements | 431.0 | 183.0 | 2.36× faster |
| rad2deg | 3 elements | 383.5 | 162.5 | 2.36× faster |
| true divide | 3 elements | 401.3 | 169.9 | 2.36× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,340.0 | 5,640.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,700.0 | 4,100.0 | 2.37× faster |
| integer mod | 1,024 elements, int64 | 8,183.2 | 3,458.4 | 2.37× faster |
| floor divide | 3 elements | 472.6 | 199.5 | 2.37× faster |
| square | 1,024 elements | 825.0 | 348.0 | 2.37× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,470.0 | 620.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,330.0 | 560.0 | 2.38× faster |
| matmul | 1,024 elements | 1,052.5 | 443.1 | 2.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,104.8 | 3,409.0 | 2.38× faster |
| in-place mod | 1,024 elements | 8,800.0 | 3,700.0 | 2.38× faster |
| divide | 3 elements | 423.7 | 178.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,000.0 | 4,200.0 | 2.38× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 210.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,250.0 | 9,300.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| logical xor | 3 elements | 434.4 | 180.9 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,330.0 | 970.0 | 2.40× faster |
| dot | 1,024 elements | 836.4 | 348.0 | 2.40× faster |
| isnan | 1,024 elements | 1,020.5 | 424.0 | 2.41× faster |
| Array method: astype | 1,024 elements | 1,050.4 | 435.7 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 680.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 170.0 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,900.0 | 22,300.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| sqrt out | 8 elements | 440.0 | 180.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,000.0 | 22,800.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,750.0 | 2.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,720.0 | 700.0 | 2.46× faster |
| full like | 1,024 elements | 1,506.5 | 612.5 | 2.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,100.0 | 11,000.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,100.0 | 2.48× faster |
| Output reuse: invert | 512 × 3, int64 | 1,190.0 | 480.0 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 250.0 | 2.48× faster |
| arcsinh | 3 elements | 500.0 | 201.5 | 2.48× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,035.0 | 2,430.0 | 2.48× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 330.0 | 2.48× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 370.0 | 2.49× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,900.0 | 1,970.0 | 2.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 3,050.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,000.0 | 11,600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,250.0 | 500.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| operator.left shift | 1,024 elements | 1,690.8 | 676.2 | 2.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,680.0 | 670.0 | 2.51× faster |
| arctan2 | 3 elements | 461.2 | 183.9 | 2.51× faster |
| integer power | 1,024 elements, int64 | 2,185.5 | 866.9 | 2.52× faster |
| logical or | 3 elements | 451.3 | 178.9 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| isinf | 3 elements | 442.0 | 175.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| interp.periodic | 1,024 elements | 51,589.5 | 20,384.0 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| integer pow | 1,024 elements, int64 | 2,188.0 | 860.3 | 2.54× faster |
| sin | 3 elements | 386.7 | 152.0 | 2.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,208.4 | 474.5 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,700.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 3D vector subtraction | pre-existing rows | 465.6 | 182.1 | 2.56× faster |
| integer divide | 1,024 elements, int64 | 2,612.3 | 1,020.2 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,460.0 | 960.0 | 2.56× faster |
| shape | 1,024 elements | 234.5 | 91.5 | 2.56× faster |
| Array method: astype | 3 elements | 373.0 | 145.4 | 2.57× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,454.9 | 566.6 | 2.57× faster |
| result type | 3 elements | 214.6 | 83.4 | 2.57× faster |
| result type | 1,024 elements | 214.9 | 83.5 | 2.57× faster |
| 2D vector subtraction | pre-existing rows | 464.6 | 180.3 | 2.58× faster |
| signbit | 1,024 elements | 1,004.5 | 389.5 | 2.58× faster |
| where | 1,024 elements | 2,136.6 | 828.1 | 2.58× faster |
| signbit | 3 elements | 435.0 | 168.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,400.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,050.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,100.0 | 7,000.0 | 2.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| floor | 3 elements | 396.3 | 152.9 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,350.0 | 2.59× faster |
| concatenate | 1,024 elements | 1,457.5 | 562.0 | 2.59× faster |
| split | 1,024 elements | 7,990.5 | 3,078.5 | 2.60× faster |
| ceil | 3 elements | 397.2 | 152.9 | 2.60× faster |
| tan | 3 elements | 396.8 | 152.7 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,450.0 | 7,100.0 | 2.60× faster |
| empty like | 1,024 elements | 388.5 | 149.5 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 3D vector addition | pre-existing rows | 467.4 | 179.5 | 2.60× faster |
| isfinite | 3 elements | 439.0 | 168.5 | 2.61× faster |
| arange | 3 elements | 434.8 | 166.8 | 2.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,460.0 | 560.0 | 2.61× faster |
| array split | 3 elements | 6,029.0 | 2,311.0 | 2.61× faster |
| cos | 3 elements | 387.9 | 148.6 | 2.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D vector addition | pre-existing rows | 463.4 | 176.4 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| split | 3 elements | 6,603.5 | 2,508.0 | 2.63× faster |
| 3D vector component-wise multiplication | pre-existing rows | 471.3 | 178.7 | 2.64× faster |
| inner | 1,024 elements | 1,082.5 | 410.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| squared length | 1,024 elements | 916.6 | 346.1 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 464.3 | 175.2 | 2.65× faster |
| column stack | 1,024 elements | 3,450.5 | 1,301.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 2,900.0 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,800.0 | 6,700.0 | 2.66× faster |
| shape | 3 elements | 233.0 | 87.5 | 2.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,600.0 | 11,100.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,625.0 | 8,470.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,755.0 | 1,780.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,050.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| integer positive | 3 elements, int64 | 390.5 | 145.2 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| interp.unordered | 1,024 elements | 37,989.5 | 14,106.5 | 2.69× faster |
| abs | 1,024 elements | 691.4 | 256.1 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,000.0 | 9,600.0 | 2.71× faster |
| integer operator.power | 1,024 elements, int64 | 2,265.2 | 836.1 | 2.71× faster |
| integer true divide | 1,024 elements, int64 | 2,625.9 | 968.6 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,710.0 | 630.0 | 2.71× faster |
| copy | 3 elements | 540.0 | 198.5 | 2.72× faster |
| mod | 1,024 elements | 14,972.5 | 5,501.1 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 9,500.0 | 2.73× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,890.0 | 1,060.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| around.decimals | 3 elements | 2,774.0 | 1,017.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 2,600.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| remainder | 1,024 elements | 14,977.0 | 5,475.7 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| Array method: all | 1,024 elements | 2,503.1 | 912.0 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 432.5 | 157.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 280.0 | 2.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 825.0 | 300.0 | 2.75× faster |
| arccos | 3 elements | 412.2 | 149.6 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 9,500.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,900.0 | 2.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,697.9 | 975.3 | 2.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 2,000.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,850.0 | 2,100.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,250.0 | 6,550.0 | 2.79× faster |
| Array method: flatten | 1,024 elements | 533.4 | 191.4 | 2.79× faster |
| squared distance | 1,024 elements | 1,880.8 | 673.7 | 2.79× faster |
| maximum | 3 elements | 446.6 | 159.9 | 2.79× faster |
| round.decimals | 3 elements | 2,769.5 | 990.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| integer floor divide | 1,024 elements, int64 | 7,956.3 | 2,841.4 | 2.80× faster |
| positive | 3 elements | 398.3 | 142.2 | 2.80× faster |
| minimum | 3 elements | 446.5 | 159.4 | 2.80× faster |
| squeeze | 1 × 16 × 64 | 388.5 | 138.5 | 2.81× faster |
| Array method: copy | 1,024 elements | 538.0 | 191.6 | 2.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,350.0 | 1,900.0 | 2.82× faster |
| transpose | 1 × 3 | 398.5 | 141.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| hypot | 3 elements | 433.5 | 153.7 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,400.0 | 9,000.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,400.0 | 9,000.0 | 2.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,954.0 | 11,674.0 | 2.82× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Array protocol: iter | 1,024 int64 elements | 32,557.0 | 11,478.5 | 2.84× faster |
| operator.divmod | 3 elements | 1,119.5 | 394.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 1,600.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 1,650.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,650.0 | 9,000.0 | 2.85× faster |
| arange | 1,024 elements | 834.0 | 292.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,750.0 | 2.86× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 9,400.0 | 2.86× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer floor divide | 3 elements, int64 | 431.1 | 148.9 | 2.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,015.0 | 350.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,550.0 | 2.90× faster |
| reshape | 1,024 elements | 695.5 | 239.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 8,950.0 | 2.91× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| operator.floordiv | 1,024 elements | 8,109.5 | 2,783.5 | 2.91× faster |
| logical and | 3 elements | 450.8 | 154.6 | 2.92× faster |
| integer equal | 3 elements, int64 | 423.1 | 145.0 | 2.92× faster |
| transpose | 16 × 64 | 411.5 | 141.0 | 2.92× faster |
| integer power | 3 elements, int64 | 423.6 | 145.1 | 2.92× faster |
| integer divmod | 3 elements, int64 | 1,090.0 | 373.0 | 2.92× faster |
| integer less | 3 elements, int64 | 426.1 | 145.8 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| integer not equal | 3 elements, int64 | 435.4 | 148.9 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| operator.matmul | 1,024 elements | 1,153.5 | 392.5 | 2.94× faster |
| left shift | 3 elements | 426.5 | 145.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 1,750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| nonzero | 3 elements | 595.0 | 202.0 | 2.95× faster |
| right shift | 3 elements | 429.9 | 145.9 | 2.95× faster |
| integer less equal | 3 elements, int64 | 425.8 | 144.5 | 2.95× faster |
| bitwise and | 3 elements | 426.8 | 144.6 | 2.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 975.0 | 330.0 | 2.95× faster |
| bitwise xor | 3 elements | 426.6 | 144.3 | 2.96× faster |
| sign | 3 elements | 404.8 | 136.9 | 2.96× faster |
| 3D vector component-wise division | pre-existing rows | 461.4 | 155.9 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,400.0 | 2.96× faster |
| integer pow | 3 elements, int64 | 431.0 | 145.3 | 2.97× faster |
| not equal | 3 elements | 445.9 | 150.1 | 2.97× faster |
| less equal | 3 elements | 446.2 | 149.8 | 2.98× faster |
| integer greater | 3 elements, int64 | 431.2 | 144.4 | 2.99× faster |
| bitwise invert | 3 elements | 383.8 | 128.5 | 2.99× faster |
| absolute | 1,024 elements | 773.3 | 258.8 | 2.99× faster |
| less | 3 elements | 445.8 | 149.1 | 2.99× faster |
| equal | 3 elements | 447.9 | 149.8 | 2.99× faster |
| 2D vector component-wise division | pre-existing rows | 457.1 | 152.8 | 2.99× faster |
| integer greater equal | 3 elements, int64 | 431.3 | 143.8 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| greater | 3 elements | 446.4 | 148.6 | 3.00× faster |
| invert | 3 elements | 386.5 | 128.6 | 3.01× faster |
| Output reuse: subtract | 8 × 3, float64 | 665.0 | 220.0 | 3.02× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 370.0 | 3.03× faster |
| bitwise not | 3 elements | 387.9 | 127.9 | 3.03× faster |
| bitwise or | 3 elements | 441.3 | 145.5 | 3.03× faster |
| integer absolute | 3 elements, int64 | 380.2 | 125.3 | 3.03× faster |
| integer abs | 1,024 elements, int64 | 1,010.6 | 332.9 | 3.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,350.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,200.0 | 5,650.0 | 3.04× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 200.0 | 3.05× faster |
| greater equal | 3 elements | 452.8 | 148.4 | 3.05× faster |
| take | 1,024 elements | 4,474.0 | 1,463.0 | 3.06× faster |
| integer mod | 3 elements, int64 | 447.1 | 145.8 | 3.07× faster |
| integer add | 3 elements, int64 | 415.1 | 134.8 | 3.08× faster |
| integer abs | 3 elements, int64 | 377.4 | 122.5 | 3.08× faster |
| logical not | 3 elements | 392.5 | 127.4 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,090.0 | 10,050.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,550.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,650.0 | 1,500.0 | 3.10× faster |
| count nonzero | 3 elements | 321.0 | 103.5 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,000.0 | 5,800.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,000.0 | 5,800.0 | 3.10× faster |
| integer remainder | 3 elements, int64 | 453.8 | 146.1 | 3.11× faster |
| integer multiply | 3 elements, int64 | 418.1 | 134.6 | 3.11× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,600.0 | 3.11× faster |
| Arguments: index range | 512 × 3, float64 | 29,385.0 | 9,430.0 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 215.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,135.0 | 1,320.0 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| bitwise xor | 1,024 elements | 1,085.7 | 345.2 | 3.15× faster |
| 3D vector unary plus | pre-existing rows | 420.9 | 133.7 | 3.15× faster |
| integer subtract | 3 elements, int64 | 422.5 | 134.1 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| array equal | 1,024 elements | 2,032.5 | 641.5 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,740.0 | 1,180.0 | 3.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,400.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 436.9 | 137.1 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 415.7 | 130.3 | 3.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,150.0 | 2,865.0 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: round | 8 × 3, float64 | 1,220.0 | 380.0 | 3.21× faster |
| array equiv | 1,024 elements | 2,567.5 | 799.0 | 3.21× faster |
| bitwise or | 1,024 elements | 1,101.9 | 342.7 | 3.22× faster |
| integer absolute | 1,024 elements, int64 | 1,076.4 | 331.7 | 3.25× faster |
| bool | scalar 1,024 | 287.5 | 88.5 | 3.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| integer minimum | 3 elements, int64 | 432.5 | 133.0 | 3.25× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 610.0 | 3.26× faster |
| integer operator.power | 3 elements, int64 | 454.0 | 139.0 | 3.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 630.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,240.0 | 4,330.0 | 3.29× faster |
| integer maximum | 3 elements, int64 | 433.9 | 131.8 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 955.0 | 290.0 | 3.29× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,670.0 | 810.0 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| unravel index | 3 elements | 944.5 | 286.0 | 3.30× faster |
| bool | scalar 3 | 292.0 | 88.0 | 3.32× faster |
| bitwise and | 1,024 elements | 1,144.7 | 344.9 | 3.32× faster |
| diag | 3 elements | 1,157.5 | 347.5 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| in-place mod | 3 elements | 1,000.0 | 300.0 | 3.33× faster |
| absolute | 3 elements | 402.8 | 120.4 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,300.0 | 3.35× faster |
| reshape | 3 elements | 728.0 | 217.5 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,150.0 | 3.35× faster |
| integer subtract | 1,024 elements, int64 | 1,106.7 | 330.4 | 3.35× faster |
| sqrt | 3 elements | 398.2 | 118.8 | 3.35× faster |
| copy | 1,024 elements | 878.5 | 262.0 | 3.35× faster |
| argmin | 1,024 elements | 1,390.0 | 414.5 | 3.35× faster |
| operator.floordiv | 3 elements | 483.4 | 143.7 | 3.36× faster |
| integer operator.less | 3 elements, int64 | 465.6 | 138.4 | 3.36× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 205.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| integer add | 1,024 elements, int64 | 1,136.2 | 335.6 | 3.39× faster |
| 3D vector absolute value | pre-existing rows | 393.9 | 116.2 | 3.39× faster |
| Arguments: interp period | 512 elements | 20,760.0 | 6,120.0 | 3.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,650.0 | 3.39× faster |
| integer operator.invert | 3 elements, int64 | 412.1 | 121.3 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.0 | 200.0 | 3.40× faster |
| integer operator.negative | 3 elements, int64 | 415.8 | 122.1 | 3.41× faster |
| Array method: prod | 3 elements | 794.0 | 233.0 | 3.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 3,400.0 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| integer operator.remainder | 3 elements, int64 | 482.0 | 141.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 1,324.0 | 386.0 | 3.43× faster |
| 2D vector absolute value | pre-existing rows | 397.4 | 115.8 | 3.43× faster |
| negative | 3 elements | 402.8 | 117.2 | 3.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 468.2 | 136.0 | 3.44× faster |
| operator.right shift | 3 elements | 477.0 | 138.5 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.less equal | 3 elements, int64 | 479.3 | 138.9 | 3.45× faster |
| broadcast arrays | 3 elements | 1,323.0 | 382.5 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,880.0 | 830.0 | 3.47× faster |
| operator.left shift | 3 elements | 467.9 | 134.6 | 3.48× faster |
| integer operator.equal | 3 elements, int64 | 471.6 | 135.1 | 3.49× faster |
| operator.xor | 1,024 elements | 1,127.0 | 322.7 | 3.49× faster |
| operator.xor | 3 elements | 473.8 | 135.6 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 500.0 | 3.50× faster |
| column stack | 3 elements | 2,210.0 | 630.5 | 3.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 474.7 | 135.4 | 3.51× faster |
| integer operator.greater | 3 elements, int64 | 478.2 | 135.8 | 3.52× faster |
| fliplr | 1,024 elements | 400.0 | 113.5 | 3.52× faster |
| integer negative | 3 elements, int64 | 411.7 | 116.8 | 3.52× faster |
| Array method: sum | 1,024 elements | 932.9 | 264.6 | 3.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: sum | 512 × 3, float64 | 7,135.0 | 2,020.0 | 3.53× faster |
| diag | 32 elements | 1,598.5 | 452.5 | 3.53× faster |
| fliplr | 3 elements | 403.0 | 114.0 | 3.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| integer operator.greater equal | 3 elements, int64 | 478.3 | 135.1 | 3.54× faster |
| integer operator.absolute | 3 elements, int64 | 426.7 | 120.1 | 3.55× faster |
| integer operator.not equal | 3 elements, int64 | 482.2 | 135.7 | 3.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| nonzero | 1,024 elements | 4,687.0 | 1,313.0 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 600.0 | 3.58× faster |
| integer operator.multiply | 3 elements, int64 | 456.2 | 127.3 | 3.58× faster |
| integer operator.add | 3 elements, int64 | 454.2 | 126.7 | 3.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,575.0 | 2,670.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,880.0 | 1,070.0 | 3.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| vstack | 1,024 elements | 3,298.0 | 908.0 | 3.63× faster |
| cumsum | 1,024 elements | 4,258.5 | 1,171.5 | 3.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,208.5 | 332.3 | 3.64× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,480.0 | 680.0 | 3.65× faster |
| integer operator.add | 1,024 elements, int64 | 1,129.6 | 309.6 | 3.65× faster |
| Array method: min | 3 elements | 665.2 | 182.1 | 3.65× faster |
| flatnonzero | 1,024 elements | 5,103.5 | 1,397.0 | 3.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,182.3 | 323.5 | 3.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 450.0 | 3.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 270.0 | 3.67× faster |
| frombuffer.offset | 3 elements | 605.5 | 165.0 | 3.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,202.4 | 327.6 | 3.67× faster |
| frombuffer.offset | 1,024 elements | 608.0 | 165.0 | 3.68× faster |
| integer operator.subtract | 3 elements, int64 | 470.6 | 127.7 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,600.0 | 3.69× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,255.0 | 610.0 | 3.70× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,970.0 | 1,885.0 | 3.70× faster |
| ptp | 1,024 elements | 2,967.0 | 801.5 | 3.70× faster |
| Output reuse: stack | 8 × 3, float64 | 2,630.0 | 710.0 | 3.70× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,520.0 | 680.0 | 3.71× faster |
| array equiv | 3 elements | 1,734.0 | 467.5 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,229.1 | 330.3 | 3.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,800.0 | 3.72× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 185.0 | 3.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,485.0 | 2,540.0 | 3.73× faster |
| distance | 1,024 elements | 2,723.9 | 729.0 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,750.0 | 1,800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,400.0 | 640.0 | 3.75× faster |
| vstack | 3 elements | 2,375.5 | 632.5 | 3.76× faster |
| intp | scalar 1,024 | 329.5 | 87.5 | 3.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,025.0 | 2,130.0 | 3.77× faster |
| sort | 3 elements, non-monotonic | 985.5 | 261.5 | 3.77× faster |
| int64 | scalar 1,024 | 318.5 | 84.5 | 3.77× faster |
| abs | 3 elements | 407.9 | 108.2 | 3.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.5 | 98.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| eye | 32 × 32 | 1,680.5 | 444.0 | 3.78× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,520.0 | 930.0 | 3.78× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| intp | scalar 3 | 321.5 | 84.5 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 1,300.0 | 3.81× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,030.0 | 270.0 | 3.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector negation | pre-existing rows | 428.7 | 112.2 | 3.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,400.0 | 3.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,850.0 | 3,100.0 | 3.82× faster |
| diff | 1,024 elements | 2,694.5 | 704.0 | 3.83× faster |
| Array method: max | 3 elements | 681.6 | 178.0 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: clip | 8 × 3, float64 | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 185.0 | 3.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,300.0 | 3.85× faster |
| moveaxis | 1 × 3 | 2,405.0 | 624.0 | 3.85× faster |
| Array protocol: iter | 3 int64 elements | 598.3 | 155.2 | 3.86× faster |
| random.rand | 3 elements | 700.0 | 181.5 | 3.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 1,800.0 | 3.86× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,085.0 | 540.0 | 3.86× faster |
| stack | 1,024 elements | 3,127.5 | 809.8 | 3.86× faster |
| bitwise invert | 1,024 elements | 1,030.2 | 266.6 | 3.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| moveaxis | 16 × 64 | 2,473.0 | 639.0 | 3.87× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,200.0 | 310.0 | 3.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,570.0 | 660.0 | 3.89× faster |
| amax | 1,024 elements | 1,573.5 | 402.3 | 3.91× faster |
| int64 | scalar 3 | 327.5 | 83.5 | 3.92× faster |
| 3D vector negation | pre-existing rows | 441.6 | 112.2 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| all | 1,024 elements | 3,346.8 | 848.2 | 3.95× faster |
| flatnonzero | 3 elements | 1,115.0 | 281.5 | 3.96× faster |
| invert | 1,024 elements | 1,035.7 | 259.5 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| isneginf | 1,024 elements | 2,710.5 | 675.5 | 4.01× faster |
| amin | 1,024 elements | 1,588.5 | 393.5 | 4.04× faster |
| trace | 32 × 32 | 1,268.0 | 313.5 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,550.0 | 3,100.0 | 4.05× faster |
| bitwise not | 1,024 elements | 1,029.5 | 254.1 | 4.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| unique: return counts | 512 elements | 13,120.0 | 3,230.0 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,100.0 | 4.06× faster |
| diff | 3 elements | 1,993.0 | 490.0 | 4.07× faster |
| Output reuse: take | 512 × 3, float64 | 5,905.0 | 1,450.0 | 4.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 1,900.0 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 922.1 | 224.3 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,400.0 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,475.0 | 1,085.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,650.0 | 3,300.0 | 4.14× faster |
| array equal | 3 elements | 1,566.5 | 377.5 | 4.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 1,900.0 | 4.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,410.0 | 820.0 | 4.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 3,050.0 | 4.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.0 | 3,300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| ix  | 1,024 elements | 2,113.4 | 504.9 | 4.19× faster |
| around | 1,024 elements | 1,705.0 | 406.5 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 2,900.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 987.4 | 233.6 | 4.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,405.0 | 805.0 | 4.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 968.5 | 228.9 | 4.23× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 969.3 | 228.5 | 4.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 970.2 | 228.7 | 4.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,460.0 | 1,050.0 | 4.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Array method: any | 3 elements | 1,532.5 | 360.5 | 4.25× faster |
| 2D vector addition | indexed row, tuple as left operand | 977.9 | 229.9 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,490.0 | 1,055.0 | 4.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,405.0 | 800.0 | 4.26× faster |
| Arguments: index range | 8 × 3, float64 | 2,300.0 | 540.0 | 4.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 530.0 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 630.0 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 976.1 | 227.9 | 4.28× faster |
| identity | 2 × 2 | 1,851.0 | 431.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,555.0 | 1,060.0 | 4.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,950.0 | 1,150.0 | 4.30× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,980.0 | 1,620.0 | 4.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 893.2 | 207.1 | 4.31× faster |
| positive | 1,024 elements | 834.6 | 192.8 | 4.33× faster |
| rollaxis | 1 × 3 | 753.5 | 174.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,410.0 | 325.0 | 4.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 989.2 | 227.5 | 4.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 3,400.0 | 4.35× faster |
| rollaxis | 16 × 64 | 755.5 | 173.5 | 4.35× faster |
| cross | 1,024 × 3 | 26,382.5 | 6,045.0 | 4.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,250.0 | 2,800.0 | 4.38× faster |
| ix  | 3 elements | 2,140.4 | 486.7 | 4.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,000.0 | 4.40× faster |
| integer operator.invert | 1,024 elements, int64 | 1,080.9 | 245.5 | 4.40× faster |
| divmod | 3 elements | 1,164.2 | 263.6 | 4.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,950.0 | 2,700.0 | 4.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,012.2 | 228.6 | 4.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,000.0 | 4.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,000.0 | 4.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,200.0 | 3,200.0 | 4.44× faster |
| eye | 2 × 2 | 1,533.5 | 345.5 | 4.44× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,008.1 | 226.8 | 4.44× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,016.4 | 228.6 | 4.45× faster |
| stack | 3 elements | 2,281.9 | 512.8 | 4.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,100.0 | 4.45× faster |
| trace | 1 × 3 | 1,273.0 | 285.5 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,028.1 | 230.1 | 4.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,750.0 | 3,300.0 | 4.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,100.0 | 2,700.0 | 4.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 937.0 | 208.6 | 4.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,965.0 | 660.0 | 4.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,035.6 | 230.3 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| Arguments: take clip | 512 × 3, float64 | 6,210.0 | 1,380.0 | 4.50× faster |
| Output reuse: var | 512 × 3, float64 | 28,485.0 | 6,320.0 | 4.51× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,930.0 | 1,535.0 | 4.51× faster |
| meshgrid | two 32-element vectors | 13,115.5 | 2,895.5 | 4.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,550.0 | 3,200.0 | 4.55× faster |
| count nonzero | 1,024 elements | 1,059.5 | 232.5 | 4.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,045.0 | 2,860.0 | 4.56× faster |
| broadcast to | 3 elements | 2,297.0 | 500.0 | 4.59× faster |
| expand dims | 1,024 elements | 1,487.0 | 323.5 | 4.60× faster |
| take | 3 elements | 1,046.0 | 227.5 | 4.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 2,900.0 | 4.60× faster |
| rad2deg | 1,024 elements | 2,047.6 | 442.8 | 4.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,980.0 | 860.0 | 4.63× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 988.4 | 213.5 | 4.63× faster |
| Arguments: std correction | 512 × 3, float64 | 28,930.0 | 6,245.0 | 4.63× faster |
| degrees | 1,024 elements | 2,050.9 | 442.2 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,000.0 | 3,000.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| identity | 32 × 32 | 2,286.5 | 488.5 | 4.68× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 380.0 | 4.68× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,390.0 | 510.0 | 4.69× faster |
| isposinf | 1,024 elements | 3,339.0 | 711.5 | 4.69× faster |
| ravel multi index | 3 elements | 1,111.0 | 236.5 | 4.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,100.0 | 3,000.0 | 4.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,850.0 | 5,500.0 | 4.70× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 240.0 | 4.71× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,720.0 | 6,300.0 | 4.72× faster |
| round | 1,024 elements | 1,660.7 | 351.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 2,700.0 | 4.74× faster |
| Output reuse: std | 512 × 3, float64 | 29,020.0 | 6,120.0 | 4.74× faster |
| broadcast to | 1,024 elements | 2,333.0 | 490.5 | 4.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,850.0 | 2,700.0 | 4.76× faster |
| broadcast shapes | 3 elements | 1,315.5 | 276.0 | 4.77× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,720.0 | 360.0 | 4.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,600.0 | 4,300.0 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,250.0 | 4.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,340.0 | 1,320.0 | 4.80× faster |
| integer positive | 1,024 elements, int64 | 950.8 | 197.6 | 4.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 2,900.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| broadcast shapes | 1,024 elements | 1,337.0 | 276.0 | 4.84× faster |
| Output reuse: amax | 512 × 3, float64 | 15,630.0 | 3,215.0 | 4.86× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,770.0 | 6,120.0 | 4.86× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,450.0 | 4,400.0 | 4.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,150.0 | 2,900.0 | 4.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,300.0 | 4.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,080.0 | 630.0 | 4.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 500.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,450.0 | 500.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,450.0 | 500.0 | 4.90× faster |
| expand dims | 3 elements | 1,560.5 | 318.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,950.0 | 600.0 | 4.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,210.0 | 650.0 | 4.94× faster |
| Output reuse: amin | 512 × 3, float64 | 16,000.0 | 3,220.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 2,400.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,010.0 | 1,200.0 | 5.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,026.1 | 204.2 | 5.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,195.0 | 5,600.0 | 5.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 260.0 | 5.04× faster |
| hstack | 1,024 elements | 2,285.5 | 452.2 | 5.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,750.0 | 4,300.0 | 5.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 4,200.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,350.0 | 1,250.0 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,050.0 | 600.0 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,410.0 | 670.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,100.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,100.0 | 5.12× faster |
| unique: return index | 512 elements | 15,590.0 | 3,040.0 | 5.13× faster |
| Output reuse: radians | 512 × 3, float64 | 2,670.0 | 520.0 | 5.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,645.0 | 5,575.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,100.0 | 5.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,390.0 | 270.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| determinant | 32 × 32 | 10,618.0 | 2,056.4 | 5.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 761.0 | 147.2 | 5.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,950.0 | 2,300.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 500.0 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 250.0 | 5.20× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 3,900.0 | 5.21× faster |
| 2D vector addition | existing row, tuple as left operand | 764.4 | 146.5 | 5.22× faster |
| Output reuse: mean | 512 × 3, float64 | 10,360.0 | 1,985.0 | 5.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| Arguments: var correction | 512 × 3, float64 | 28,605.0 | 5,475.0 | 5.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,360.0 | 260.0 | 5.23× faster |
| integer operator.positive | 1,024 elements, int64 | 995.7 | 189.9 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,550.0 | 3,900.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,850.0 | 4,900.0 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 3,900.0 | 5.28× faster |
| ones | 1,024 elements | 1,206.3 | 228.3 | 5.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 3,900.0 | 5.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| linalg.det | 32 × 32 | 10,861.0 | 2,047.3 | 5.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,750.0 | 3,900.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: searchsorted right | 8 elements | 1,120.0 | 210.0 | 5.33× faster |
| interp.unordered | 3 elements | 948.5 | 177.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 550.0 | 5.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 802.6 | 149.6 | 5.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 950.0 | 5.37× faster |
| Array protocol: repr | 1,024 int64 elements | 32,642.0 | 6,063.6 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 1,150.0 | 5.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| integer divide | 3 elements, int64 | 980.9 | 180.1 | 5.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,140.0 | 760.0 | 5.45× faster |
| 3D vector addition | existing row, tuple as left operand | 809.7 | 148.6 | 5.45× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 743.4 | 136.2 | 5.46× faster |
| integer true divide | 3 elements, int64 | 986.9 | 180.0 | 5.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,360.0 | 430.0 | 5.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,315.0 | 5,340.0 | 5.49× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 753.2 | 137.2 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| interp | 3 elements | 1,065.5 | 193.5 | 5.51× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,435.0 | 620.0 | 5.54× faster |
| where | 3 elements | 931.7 | 168.1 | 5.54× faster |
| Array method: mean | 1,024 elements | 2,830.0 | 510.5 | 5.54× faster |
| linspace: dtype=int64 | 512 samples | 7,540.0 | 1,360.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 3,850.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| 2D vector addition | existing row, tuple as right operand | 751.3 | 133.8 | 5.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 768.4 | 136.7 | 5.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,235.0 | 575.0 | 5.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 756.4 | 134.2 | 5.64× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,630.0 | 1,350.0 | 5.65× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,575.0 | 1,340.0 | 5.65× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 790.0 | 139.7 | 5.65× faster |
| repeat | 3 elements | 1,047.5 | 185.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 1,200.0 | 5.67× faster |
| matmul | 3 elements | 926.5 | 163.5 | 5.67× faster |
| full | 3 elements | 865.5 | 152.5 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,560.0 | 450.0 | 5.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,975.0 | 1,050.0 | 5.69× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,815.0 | 1,020.0 | 5.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 792.5 | 138.8 | 5.71× faster |
| vecdot | 3 elements | 871.5 | 152.5 | 5.71× faster |
| full like | 3 elements | 1,161.0 | 202.5 | 5.73× faster |
| clip | 1,024 elements | 2,846.0 | 495.2 | 5.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 798.6 | 138.9 | 5.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| indices | 32 × 32 | 3,893.0 | 672.5 | 5.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,130.0 | 195.0 | 5.79× faster |
| array | 1,024 elements | 35,688.5 | 6,156.1 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 500.0 | 5.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 575.0 | 5.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 791.1 | 136.1 | 5.81× faster |
| copysign | 1,024 elements | 2,918.5 | 502.0 | 5.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 763.8 | 131.3 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,500.0 | 4,200.0 | 5.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,440.0 | 760.0 | 5.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,160.0 | 540.0 | 5.85× faster |
| 3D vector addition | existing row, tuple as right operand | 794.7 | 135.8 | 5.85× faster |
| repeat | 1,024 elements | 6,882.5 | 1,176.0 | 5.85× faster |
| Arguments: unique equal nan | 512 elements | 13,545.0 | 2,310.0 | 5.86× faster |
| ones like | 1,024 elements | 1,672.0 | 284.0 | 5.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,200.0 | 1,220.0 | 5.90× faster |
| outer | 1,024 elements | 16,698.0 | 2,826.0 | 5.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 3,700.0 | 5.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,350.0 | 3,600.0 | 5.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,020.0 | 340.0 | 5.94× faster |
| Array method: sum | 3 elements | 641.8 | 108.0 | 5.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| Output reuse: prod | 512 × 3, float64 | 6,420.0 | 1,070.0 | 6.00× faster |
| meshgrid | two 3-element vectors | 11,764.5 | 1,944.5 | 6.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 705.0 | 6.09× faster |
| linspace: dtype=float64 | 512 samples | 6,030.0 | 990.0 | 6.09× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 822.4 | 134.9 | 6.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 2,050.0 | 6.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,700.0 | 11,890.0 | 6.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 800.0 | 6.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,210.0 | 1,990.0 | 6.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,200.0 | 6.17× faster |
| 2D vector cross product | pre-existing rows | 473.2 | 76.6 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,950.0 | 800.0 | 6.19× faster |
| argmax | 3 elements | 1,050.5 | 169.5 | 6.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 450.0 | 6.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 450.0 | 6.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| searchsorted | 1,024 elements | 15,832.5 | 2,526.5 | 6.27× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,140.0 | 11,710.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,350.0 | 1,000.0 | 6.35× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,125.0 | 10,045.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 500.0 | 6.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,045.2 | 163.3 | 6.40× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,400.0 | 1,460.0 | 6.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 3,500.0 | 6.46× faster |
| deg2rad | 1,024 elements | 2,025.9 | 312.2 | 6.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 670.0 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 200.0 | 6.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 200.0 | 6.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 2,000.0 | 6.50× faster |
| argmin | 3 elements | 1,187.0 | 182.5 | 6.50× faster |
| integer operator.matmul | 3 elements, int64 | 954.5 | 146.2 | 6.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,655.0 | 10,640.0 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 800.0 | 6.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,950.0 | 600.0 | 6.58× faster |
| argsort | 3 elements, non-monotonic | 1,305.5 | 198.0 | 6.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,000.0 | 6.60× faster |
| radians | 1,024 elements | 2,049.0 | 309.9 | 6.61× faster |
| linspace: dtype=bool | 512 samples | 7,150.0 | 1,080.0 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| Array method: any | 1,024 elements | 2,432.0 | 365.0 | 6.66× faster |
| isclose | 1,024 elements | 19,201.5 | 2,881.5 | 6.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 750.0 | 6.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| Array protocol: contains | 1,024 int64 elements | 2,315.2 | 344.8 | 6.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 900.0 | 6.72× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,375.0 | 2,880.0 | 6.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 180.0 | 6.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,485.0 | 2,870.0 | 6.79× faster |
| around | 3 elements | 1,191.0 | 175.0 | 6.81× faster |
| sum | 1,024 elements | 1,697.5 | 248.5 | 6.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 900.0 | 6.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 900.0 | 6.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Array method: mean | 3 elements | 2,390.5 | 345.5 | 6.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.0 | 900.0 | 6.94× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 180.0 | 6.94× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 950.0 | 6.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,995.0 | 430.0 | 6.97× faster |
| Array method: all | 3 elements | 1,340.7 | 191.6 | 7.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,800.0 | 1,400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 900.0 | 7.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,730.0 | 670.0 | 7.06× faster |
| zeros like: dtype=int | 512 elements | 1,415.0 | 200.0 | 7.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,470.0 | 490.0 | 7.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,070.0 | 430.0 | 7.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 700.0 | 7.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,625.0 | 920.0 | 7.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 900.0 | 7.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,810.0 | 250.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,185.0 | 3,610.0 | 7.25× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 200.0 | 7.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 900.0 | 7.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 900.0 | 7.33× faster |
| Output reuse: sum | 8 × 3, float64 | 1,990.0 | 270.0 | 7.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 500.0 | 7.40× faster |
| searchsorted | 3 elements | 1,095.0 | 147.5 | 7.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,820.0 | 240.0 | 7.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,815.0 | 500.0 | 7.63× faster |
| operator.matmul | 3 elements | 979.5 | 127.5 | 7.68× faster |
| linspace: endpoint=False | 512 samples | 5,000.0 | 650.0 | 7.69× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,320.0 | 430.0 | 7.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,480.0 | 320.0 | 7.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,400.0 | 180.0 | 7.78× faster |
| inner | 3 elements | 988.0 | 126.5 | 7.81× faster |
| linspace: retstep=True | 512 samples | 5,575.0 | 710.0 | 7.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 900.0 | 7.89× faster |
| fabs | 1,024 elements | 2,698.0 | 341.0 | 7.91× faster |
| Output reuse: amax | 8 × 3, float64 | 2,220.0 | 280.0 | 7.93× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,845.0 | 610.0 | 7.94× faster |
| zeros like | 1,024 elements | 1,353.5 | 170.3 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 550.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,560.0 | 570.0 | 8.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,095.0 | 760.0 | 8.02× faster |
| ravel multi index | 1,024 elements | 6,323.0 | 788.0 | 8.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Output reuse: prod | 8 × 3, float64 | 1,950.0 | 240.0 | 8.12× faster |
| Output reuse: amin | 8 × 3, float64 | 2,195.0 | 270.0 | 8.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,050.0 | 250.0 | 8.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,060.0 | 860.0 | 8.21× faster |
| prod | 3 elements | 1,423.0 | 173.0 | 8.23× faster |
| ones like | 3 elements | 1,323.5 | 160.0 | 8.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,660.0 | 200.0 | 8.30× faster |
| linspace | 1,024 elements | 6,044.0 | 725.3 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| std | 1,024 elements | 12,105.5 | 1,442.0 | 8.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,940.0 | 350.0 | 8.40× faster |
| argwhere | 1,024 elements | 7,127.4 | 845.4 | 8.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| round | 3 elements | 1,117.5 | 131.2 | 8.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,770.0 | 560.0 | 8.52× faster |
| cumsum | 3 elements | 1,612.0 | 189.0 | 8.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 210.0 | 8.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| indices | 2 × 2 | 2,634.0 | 306.0 | 8.61× faster |
| mean | 1,024 elements | 3,251.0 | 374.5 | 8.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 3,835.0 | 440.0 | 8.72× faster |
| random.uniform | 3 elements | 2,058.5 | 235.5 | 8.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,555.0 | 1,205.0 | 8.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,450.0 | 620.0 | 8.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,750.0 | 540.0 | 8.80× faster |
| diagflat | 32 elements | 4,871.0 | 552.5 | 8.82× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,665.0 | 6,275.0 | 8.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,700.0 | 3,000.0 | 8.90× faster |
| Output reuse: all | 8 × 3, float64 | 2,150.0 | 240.0 | 8.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| ones | 3 elements | 934.4 | 103.0 | 9.07× faster |
| Output reuse: any | 8 × 3, float64 | 2,190.0 | 240.0 | 9.12× faster |
| hstack | 3 elements | 1,656.7 | 180.9 | 9.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,250.0 | 6,670.0 | 9.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,600.0 | 9.19× faster |
| linspace: dtype=int64 | 8 samples | 6,255.0 | 680.0 | 9.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,565.0 | 6,360.0 | 9.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,035.0 | 220.0 | 9.25× faster |
| isneginf | 3 elements | 1,537.5 | 166.0 | 9.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,790.0 | 3,525.0 | 9.30× faster |
| clip | 3 elements | 2,028.8 | 217.9 | 9.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,665.0 | 6,325.0 | 9.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,790.0 | 6,020.0 | 9.43× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,825.0 | 6,205.0 | 9.48× faster |
| outer | 3 elements | 2,103.0 | 221.5 | 9.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,760.0 | 6,280.0 | 9.52× faster |
| Arguments: unique options | 512 elements | 33,175.0 | 3,470.0 | 9.56× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,505.0 | 575.0 | 9.57× faster |
| dot | 3 elements | 703.3 | 73.2 | 9.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,730.0 | 180.0 | 9.61× faster |
| tile | 1,024 elements | 3,313.5 | 343.5 | 9.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 3D vector dot product | pre-existing rows | 687.4 | 70.8 | 9.71× faster |
| unique: return index | 8 elements | 5,350.0 | 550.0 | 9.73× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,450.0 | 6,110.0 | 9.73× faster |
| Arguments: interp period | 8 elements | 10,555.0 | 1,080.0 | 9.77× faster |
| amin | 3 elements | 1,337.7 | 136.1 | 9.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,500.0 | 3,000.0 | 9.83× faster |
| any | 3 elements | 2,178.5 | 220.5 | 9.88× faster |
| 2D vector dot product | pre-existing rows | 705.5 | 70.7 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 9,685.0 | 940.0 | 10.30× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,080.0 | 200.0 | 10.40× faster |
| zeros like | 3 elements | 1,159.7 | 111.4 | 10.41× faster |
| ptp | 3 elements | 2,467.0 | 235.5 | 10.48× faster |
| diagflat | 3 elements | 4,370.5 | 416.5 | 10.49× faster |
| allclose | 1,024 elements | 21,928.0 | 2,072.5 | 10.58× faster |
| linspace: dtype=float64 | 8 samples | 5,410.0 | 510.0 | 10.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,055.0 | 1,890.0 | 10.61× faster |
| interp.periodic | 3 elements | 11,385.0 | 1,072.0 | 10.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,175.0 | 1,890.0 | 10.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,495.0 | 510.0 | 10.77× faster |
| amax | 3 elements | 1,329.8 | 123.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 1,500.0 | 10.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,470.0 | 1,970.0 | 10.90× faster |
| 3D vector squared length | pre-existing rows | 778.2 | 71.4 | 10.90× faster |
| cumprod | 3 elements | 1,461.5 | 133.7 | 10.93× faster |
| squared length | 3 elements | 783.2 | 71.1 | 11.02× faster |
| 2D vector squared length | pre-existing rows | 779.4 | 70.5 | 11.06× faster |
| sum | 3 elements | 1,366.9 | 122.8 | 11.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,300.0 | 11.15× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,370.0 | 390.0 | 11.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,440.0 | 390.0 | 11.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,240.0 | 280.0 | 11.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,500.0 | 11.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,510.0 | 470.0 | 11.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,645.0 | 140.0 | 11.75× faster |
| linspace: dtype=bool | 8 samples | 5,790.0 | 490.0 | 11.82× faster |
| unravel index | 1,024 elements | 15,390.5 | 1,297.0 | 11.87× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,260.0 | 190.0 | 11.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,550.0 | 210.0 | 12.14× faster |
| isposinf | 3 elements | 2,027.5 | 166.5 | 12.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,370.0 | 270.0 | 12.48× faster |
| nansum | 1,024 elements, finite/NaN | 10,295.5 | 820.0 | 12.56× faster |
| linspace: endpoint=False | 8 samples | 4,540.0 | 360.0 | 12.61× faster |
| mean | 3 elements | 2,727.5 | 213.0 | 12.81× faster |
| linspace: retstep=True | 8 samples | 4,870.0 | 380.0 | 12.82× faster |
| nansum | 3 elements, finite/NaN | 4,282.0 | 332.5 | 12.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 322,675.0 | 24,860.0 | 12.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,300.0 | 13.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,450.0 | 1,300.0 | 13.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,550.0 | 1,000.0 | 13.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.0 | 1,000.0 | 13.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,330.0 | 1,260.0 | 13.75× faster |
| tile | 3 elements | 2,706.0 | 194.0 | 13.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,650.0 | 1,000.0 | 14.65× faster |
| all | 3 elements | 2,034.8 | 136.3 | 14.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,650.0 | 900.0 | 15.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 900.0 | 15.44× faster |
| roll | 1,024 elements | 8,234.5 | 528.0 | 15.60× faster |
| linalg.norm | 3 elements | 1,348.9 | 84.4 | 15.98× faster |
| linalg.det | 3 × 3 | 2,955.6 | 184.8 | 15.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,450.0 | 900.0 | 16.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,600.0 | 900.0 | 16.22× faster |
| 3D vector squared distance | pre-existing rows | 1,295.1 | 79.8 | 16.23× faster |
| determinant | 3 × 3 | 3,004.8 | 185.1 | 16.23× faster |
| distance | 3 elements | 1,979.8 | 121.3 | 16.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,940.0 | 180.0 | 16.33× faster |
| 2D vector squared distance | pre-existing rows | 1,278.7 | 77.9 | 16.41× faster |
| 3D vector length (norm) | pre-existing rows | 1,387.6 | 84.4 | 16.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 900.0 | 16.44× faster |
| squared distance | 3 elements | 1,293.7 | 78.3 | 16.52× faster |
| 3D vector distance | pre-existing rows | 1,996.7 | 120.8 | 16.53× faster |
| Output reuse: mean | 8 × 3, float64 | 4,340.0 | 260.0 | 16.69× faster |
| 2D vector distance | pre-existing rows | 1,976.9 | 118.4 | 16.70× faster |
| 2D vector length (norm) | pre-existing rows | 1,396.1 | 82.4 | 16.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 300.0 | 17.00× faster |
| random.randint | 3 elements | 4,921.0 | 288.0 | 17.09× faster |
| any | 1,024 elements | 3,798.5 | 221.0 | 17.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,540.0 | 205.0 | 17.27× faster |
| unique: axis=0, return counts | 512 × 2 | 239,815.0 | 13,615.0 | 17.61× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,550.0 | 200.0 | 17.75× faster |
| argwhere | 3 elements | 2,377.9 | 133.2 | 17.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 700.0 | 18.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,000.0 | 700.0 | 18.57× faster |
| unique: axis=0, return index | 512 × 2 | 255,665.0 | 13,665.0 | 18.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 700.0 | 18.93× faster |
| Output reuse: var | 8 × 3, float64 | 10,790.0 | 570.0 | 18.93× faster |
| roll | 3 elements | 7,291.5 | 382.0 | 19.09× faster |
| Output reuse: any | 512 × 3, float64 | 9,235.0 | 480.0 | 19.24× faster |
| Output reuse: std | 8 × 3, float64 | 11,195.0 | 580.0 | 19.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,315.0 | 14,365.0 | 19.44× faster |
| nanmin | 3 elements, finite/NaN | 2,886.5 | 147.5 | 19.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,700.0 | 700.0 | 19.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,800.0 | 700.0 | 19.71× faster |
| 3D vector normalization | pre-existing rows | 2,294.9 | 116.0 | 19.78× faster |
| nanmax | 3 elements, finite/NaN | 2,919.0 | 147.5 | 19.79× faster |
| normalize | 3 elements | 2,243.3 | 112.2 | 19.99× faster |
| 2D vector normalization | pre-existing rows | 2,278.6 | 113.9 | 20.01× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,640.0 | 2,930.0 | 20.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,250.0 | 600.0 | 20.42× faster |
| unique: return counts | 8 elements | 9,640.0 | 470.0 | 20.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 700.0 | 20.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,725.0 | 2,870.0 | 20.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,245.0 | 2,825.0 | 20.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,575.0 | 2,820.0 | 21.13× faster |
| Array protocol: contains | 3 int64 elements | 1,778.9 | 84.1 | 21.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,510.0 | 260.0 | 21.19× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,690.0 | 740.0 | 21.20× faster |
| linspace | 3 elements | 4,815.5 | 226.7 | 21.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 600.0 | 21.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,950.0 | 220.0 | 22.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,575.0 | 2,550.0 | 22.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 600.0 | 23.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,270.0 | 770.0 | 23.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 500.0 | 23.80× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,825.0 | 2,260.0 | 24.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,035.0 | 2,250.0 | 24.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 500.0 | 24.60× faster |
| Arguments: unique equal nan | 8 elements | 9,480.0 | 380.0 | 24.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,000.0 | 600.0 | 25.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,100.0 | 600.0 | 25.17× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,945.0 | 430.0 | 25.45× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,080.0 | 2,250.0 | 25.81× faster |
| Arguments: var correction | 8 × 3, float64 | 10,650.0 | 410.0 | 25.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,300.0 | 500.0 | 26.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,600.0 | 500.0 | 27.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,600.0 | 500.0 | 27.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,605.0 | 420.0 | 27.63× faster |
| Arguments: unique options | 8 elements | 18,030.0 | 640.0 | 28.17× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,855.0 | 380.0 | 28.57× faster |
| Arguments: std correction | 8 × 3, float64 | 11,265.0 | 390.0 | 28.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,410.0 | 390.0 | 29.26× faster |
| unique | 3 elements | 7,500.0 | 226.6 | 33.10× faster |
| std | 3 elements | 10,222.5 | 274.5 | 37.24× faster |
| isclose | 3 elements | 15,269.5 | 390.5 | 39.10× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,725.0 | 790.0 | 54.08× faster |
| unique: axis=0, return index | 8 × 2 | 32,745.0 | 590.0 | 55.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,485.0 | 830.0 | 60.83× faster |
| unique: axis=0, return counts | 8 × 2 | 39,250.0 | 600.0 | 65.42× faster |
| allclose | 3 elements | 17,367.5 | 234.5 | 74.06× faster |
| 3D vector cross product | pre-existing rows | 17,399.0 | 119.2 | 145.96× faster |
| cross | 3 elements | 18,139.0 | 115.3 | 157.32× faster |
| Array protocol: repr | 3 int64 elements | 21,902.5 | 108.7 | 201.49× faster |
| coplanar | 4 points | 23,493.5 | 67.5 | 348.05× faster |
| coplanar | 1,024 points | 1,352,878.5 | 1,774.5 | 762.40× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
2D layout, reduction, masked-output, reflected-operator, assignment,
and CAD-style cases use 20 single-call benchmark rounds. The 2D
finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment
New option cases use 20 rounds of 10 calls, with inputs and output buffers
prepared outside timing; labels identify the options being exercised.
Protocol pickle rows time dumps; unpickle rows time loads of a prepared payload.
Argument cases use sizes 8 and 512 and 20 rounds of 10 calls; fixture
preparation is outside timing. fromiter includes a fresh iterator per call.
destination copies are prepared outside timing; some operations include
view creation. Short operations can be sensitive to timer resolution.
The added integer operator and function cases are marked `int64`; the original
`add`, `subtract`, and `multiply` cases use float64 inputs. Existing
bitwise, shift, `operator.floordiv`, and `operator.divmod` cases use int64.
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.
