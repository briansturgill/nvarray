# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-18 09:24 MST on **imac.local**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2283/2291**
Output reuse at or above 2.0× NumPy: **215/272**
Median nvarray vs NumPy: **3.59× faster** · Average nvarray vs NumPy: **5.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| pow **NumPy wins** | 1,024 elements | 7,671.9 | 7,784.1 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,672.2 | 7,782.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.9 | 60.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.2 | 60.5 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.0 | 13,250.0 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 60.0 | 60.1 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 60.1 | 60.0 | 1.00× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,966.1 | 9,895.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,208.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,699.6 | 6,625.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.0 | 21,833.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,125.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,618.9 | 10,460.6 | 1.02× faster |
| arctan2 | 1,024 elements | 6,865.7 | 6,757.8 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,875.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,042.4 | 11,800.1 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,608.6 | 6,465.4 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 12,458.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,708.5 | 1.02× faster |
| arcsinh | 1,024 elements | 7,279.6 | 7,096.9 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,167.3 | 6,001.3 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,209.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 11,750.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,083.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.6 | 207.2 | 1.03× faster |
| arcsin | 1,024 elements | 4,541.1 | 4,396.4 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 10,000.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,422.7 | 5,225.5 | 1.04× faster |
| log1p | 1,024 elements | 4,593.7 | 4,417.6 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,958.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,979.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| arccos | 1,024 elements | 4,174.5 | 3,984.6 | 1.05× faster |
| tan | 1,024 elements | 3,562.4 | 3,383.0 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,782.2 | 5,490.6 | 1.05× faster |
| Array method: reshape | 1,024 elements | 143.8 | 136.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,209.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,604.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 8,833.5 | 1.07× faster |
| sinh | 1,024 elements | 3,506.7 | 3,279.6 | 1.07× faster |
| arctan | 1,024 elements | 3,991.9 | 3,727.9 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,916.6 | 3,649.6 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,145.2 | 4,775.6 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,699.2 | 4,330.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 6,833.0 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.3 | 4,286.7 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 207.4 | 190.5 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,834.0 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,652.8 | 4,264.6 | 1.09× faster |
| log10 | 1,024 elements | 3,583.4 | 3,269.8 | 1.10× faster |
| exp | 1,024 elements | 2,762.4 | 2,516.8 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.7 | 76.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| log2 | 1,024 elements | 3,310.6 | 2,999.1 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,477.7 | 4,051.5 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.8 | 1.11× faster |
| log | 1,024 elements | 3,255.0 | 2,942.9 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,109.2 | 10,877.9 | 1.11× faster |
| expm1 | 1,024 elements | 3,243.1 | 2,912.5 | 1.11× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,561.7 | 3,190.2 | 1.12× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,247.5 | 5,578.1 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,717.5 | 3,306.8 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,702.5 | 46,760.1 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,204.3 | 58,706.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,546.3 | 51,277.7 | 1.14× faster |
| sin | 1,024 elements | 2,773.9 | 2,422.5 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,542.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.5 | 1.15× faster |
| cos | 1,024 elements | 2,852.4 | 2,466.2 | 1.16× faster |
| sin out | 512 elements | 1,775.0 | 1,533.3 | 1.16× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,719.6 | 5,772.4 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,267.1 | 37,766.3 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 157.0 | 132.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.6 | 1,051.8 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.5 | 1.20× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,720.3 | 3,081.6 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,098.5 | 89,092.3 | 1.21× faster |
| Array method: transpose | 1,024 elements | 161.4 | 132.3 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,629.1 | 88,777.6 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.3 | 81.7 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,112.0 | 15,550.1 | 1.23× faster |
| Array method: reshape | 3 elements | 143.6 | 115.6 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,875.6 | 11,169.7 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 81.7 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 416.0 | 1.25× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,096.4 | 11,114.5 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 91.7 | 1.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,562.1 | 2,794.1 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,562.0 | 2,791.2 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.7 | 133.5 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.1 | 99.5 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 711.8 | 532.6 | 1.34× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,554.6 | 4,146.1 | 1.34× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 364.9 | 272.3 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 834.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 109.0 | 80.3 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.4 | 71.5 | 1.36× faster |
| Array method: ravel | 3 elements | 97.5 | 71.5 | 1.36× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.4 | 1,075.3 | 1.38× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,828.1 | 4,221.4 | 1.38× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,552.8 | 2,555.2 | 1.39× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,801.3 | 7,761.3 | 1.39× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,950.5 | 4,245.8 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.5 | 1.41× faster |
| float64 | scalar 1,024 | 86.4 | 61.4 | 1.41× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,977.3 | 7,754.4 | 1.42× faster |
| zeros | 1,024 elements | 244.1 | 171.9 | 1.42× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,410.5 | 5,913.9 | 1.42× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,448.5 | 5,920.3 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,939.9 | 4,154.4 | 1.43× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,930.1 | 4,142.4 | 1.43× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,444.8 | 5,894.1 | 1.43× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 297.4 | 207.0 | 1.44× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,085.7 | 4,224.3 | 1.44× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,983.9 | 4,136.4 | 1.45× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,564.1 | 5,919.0 | 1.45× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,562.0 | 5,893.9 | 1.45× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,082.9 | 4,184.3 | 1.45× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,526.2 | 5,840.7 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,622.6 | 1,106.1 | 1.47× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,677.4 | 5,910.7 | 1.47× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,157.2 | 4,175.5 | 1.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,090.5 | 4,123.5 | 1.48× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,777.5 | 5,936.7 | 1.48× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,708.1 | 5,883.9 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,719.1 | 5,880.9 | 1.48× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,754.2 | 5,878.2 | 1.49× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.2 | 200.1 | 1.49× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,761.0 | 5,843.6 | 1.50× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,835.7 | 5,882.7 | 1.50× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,884.1 | 5,900.8 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,402.2 | 929.1 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,870.3 | 5,875.8 | 1.51× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,917.7 | 5,900.7 | 1.51× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 276.7 | 182.4 | 1.52× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,890.8 | 5,845.3 | 1.52× faster |
| sqrt | 1,024 elements | 597.5 | 392.5 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,660.8 | 1,089.8 | 1.52× faster |
| nvarray | 1,024 elements | 242.1 | 157.9 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 541.0 | 1.54× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 285.6 | 183.9 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 562.5 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| iterable | 1,024 elements | 93.2 | 58.5 | 1.59× faster |
| iterable | 3 elements | 93.3 | 58.2 | 1.60× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,625.9 | 7,875.3 | 1.60× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 268.8 | 166.3 | 1.62× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.3 | 169.3 | 1.63× faster |
| maximum | 1,024 elements | 498.3 | 305.3 | 1.63× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 257.7 | 157.6 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,390.5 | 3,281.9 | 1.64× faster |
| sqrt out | 512 elements | 431.2 | 262.5 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.2 | 162.3 | 1.66× faster |
| minimum | 1,024 elements | 499.2 | 300.3 | 1.66× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.2 | 161.7 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,289.5 | 6,728.2 | 1.68× faster |
| empty | 1,024 elements | 145.1 | 85.6 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,323.8 | 779.8 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 437.5 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 604.5 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,472.2 | 1,433.3 | 1.72× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 458.0 | 1.73× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,532.1 | 3,197.9 | 1.73× faster |
| Array method: copy | 1,024 elements | 332.1 | 191.0 | 1.74× faster |
| empty | 3 elements | 119.6 | 68.7 | 1.74× faster |
| frombuffer.writable | 3 elements | 147.0 | 84.2 | 1.75× faster |
| zeros | 3 elements | 126.7 | 72.2 | 1.75× faster |
| sin out | 8 elements | 270.9 | 154.2 | 1.76× faster |
| nvarray | 3 elements | 127.6 | 72.5 | 1.76× faster |
| Array method: flatten | 1,024 elements | 338.7 | 192.2 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.6 | 165.3 | 1.77× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,020.8 | 570.5 | 1.79× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 395.5 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 529.4 | 295.2 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| bitwise and | 1,024 elements | 450.2 | 246.8 | 1.82× faster |
| bitwise or | 1,024 elements | 448.7 | 245.9 | 1.82× faster |
| bitwise xor | 1,024 elements | 449.6 | 245.9 | 1.83× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,933.5 | 7,072.8 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| concatenate | 1,024 elements | 704.3 | 379.2 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,080.2 | 1,119.8 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 156.1 | 83.9 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 379.0 | 203.5 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 437.5 | 1.88× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 391.3 | 208.5 | 1.88× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,526.0 | 2,930.3 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,952.8 | 32,319.5 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,339.1 | 1,238.6 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,145.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,166.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 433.4 | 1.89× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,082.0 | 51,418.6 | 1.91× faster |
| add | 1,024 elements | 456.4 | 238.9 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 389.3 | 203.4 | 1.91× faster |
| arcsinh | 3 elements | 260.2 | 135.1 | 1.93× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 736.7 | 382.0 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.6 | 202.8 | 1.93× faster |
| divide | 1,024 elements | 485.1 | 251.2 | 1.93× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 394.1 | 203.9 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.8 | 240.3 | 1.93× faster |
| true divide | 1,024 elements | 486.0 | 251.1 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.6 | 241.7 | 1.94× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 394.8 | 203.5 | 1.94× faster |
| right shift | 1,024 elements | 493.0 | 254.0 | 1.94× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,540.4 | 2,852.2 | 1.94× faster |
| operator.xor | 1,024 elements | 469.2 | 241.5 | 1.94× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,537.0 | 2,848.3 | 1.94× faster |
| subtract | 1,024 elements | 456.3 | 234.6 | 1.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 312.5 | 1.95× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.1 | 149.4 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.5 | 430.4 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 862.4 | 440.4 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 739.9 | 377.6 | 1.96× faster |
| size | 3 elements | 146.1 | 74.4 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.7 | 147.8 | 1.97× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 409.7 | 208.3 | 1.97× faster |
| size | 1,024 elements | 146.0 | 73.9 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 869.4 | 440.0 | 1.98× faster |
| left shift | 1,024 elements | 463.0 | 234.2 | 1.98× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 771.4 | 388.3 | 1.99× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 770.7 | 387.5 | 1.99× faster |
| divmod | 1,024 elements | 5,206.9 | 2,613.8 | 1.99× faster |
| operator.right shift | 1,024 elements | 502.5 | 251.9 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,084.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| Output reuse: ceil | 512 × 3, float64 | 390.4 | 194.9 | 2.00× faster |
| arcsin | 3 elements | 248.5 | 123.9 | 2.01× faster |
| Output reuse: divide | 512 × 3, float64 | 631.4 | 314.8 | 2.01× faster |
| ndim | 1,024 elements | 121.7 | 60.1 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.1 | 150.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,571.3 | 774.6 | 2.03× faster |
| arctan2 | 3 elements | 266.2 | 131.2 | 2.03× faster |
| Arguments: empty like shape | 8 × 3, float64 | 265.5 | 130.8 | 2.03× faster |
| ndim | 3 elements | 122.2 | 60.2 | 2.03× faster |
| Output reuse: rint | 512 × 3, float64 | 383.5 | 188.9 | 2.03× faster |
| Output reuse: tan | 8 × 3, float64 | 276.5 | 136.1 | 2.03× faster |
| Output reuse: cos | 8 × 3, float64 | 265.8 | 130.6 | 2.04× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,046.6 | 1,496.8 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 986.6 | 484.4 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,104.5 | 2.04× faster |
| Output reuse: add | 512 × 3, float64 | 551.2 | 270.2 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 4,441.7 | 2,175.0 | 2.04× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 318.9 | 156.0 | 2.04× faster |
| operator.left shift | 1,024 elements | 475.1 | 232.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 264.7 | 129.2 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,578.9 | 770.5 | 2.05× faster |
| arange | 1,024 elements | 425.7 | 207.6 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 886.3 | 431.9 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,334.5 | 1,137.2 | 2.05× faster |
| log1p | 3 elements | 248.3 | 120.5 | 2.06× faster |
| frombuffer | 1,024 elements | 164.7 | 79.8 | 2.06× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 317.8 | 153.9 | 2.06× faster |
| expm1 | 3 elements | 246.1 | 119.1 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 788.4 | 381.4 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 405.6 | 195.6 | 2.07× faster |
| sinh | 3 elements | 245.8 | 118.5 | 2.07× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 858.6 | 413.9 | 2.07× faster |
| frombuffer | 3 elements | 165.4 | 79.7 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 294.7 | 142.0 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 351.1 | 2.08× faster |
| arctan | 3 elements | 248.1 | 119.3 | 2.08× faster |
| Array method: copy | 3 elements | 171.6 | 82.4 | 2.08× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 285.9 | 137.1 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 317.5 | 152.2 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,643.3 | 787.6 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 490.8 | 235.1 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,644.5 | 787.6 | 2.09× faster |
| log2 | 3 elements | 245.6 | 117.5 | 2.09× faster |
| invert | 1,024 elements | 400.7 | 191.6 | 2.09× faster |
| log | 3 elements | 245.2 | 117.2 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 318.1 | 152.0 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 727.4 | 347.3 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 317.8 | 151.6 | 2.10× faster |
| Array method: flatten | 3 elements | 177.2 | 84.4 | 2.10× faster |
| arccos | 3 elements | 236.9 | 112.7 | 2.10× faster |
| log10 | 3 elements | 246.2 | 117.1 | 2.10× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| exp | 3 elements | 244.1 | 115.8 | 2.11× faster |
| multiply | 1,024 elements | 457.2 | 216.4 | 2.11× faster |
| tan | 3 elements | 237.6 | 112.4 | 2.11× faster |
| negative | 1,024 elements | 411.7 | 194.7 | 2.11× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.2 | 174.9 | 2.12× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 292.1 | 138.0 | 2.12× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 293.4 | 138.6 | 2.12× faster |
| integer add | 1,024 elements, int64 | 449.6 | 212.3 | 2.12× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 324.6 | 153.2 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 798.7 | 376.5 | 2.12× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 291.8 | 137.5 | 2.12× faster |
| trunc | 1,024 elements | 411.6 | 193.8 | 2.12× faster |
| reshape | 1,024 elements | 417.6 | 196.0 | 2.13× faster |
| cos | 3 elements | 237.6 | 111.5 | 2.13× faster |
| bitwise not | 1,024 elements | 406.9 | 190.7 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 154.2 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 705.1 | 328.8 | 2.14× faster |
| square | 1,024 elements | 418.0 | 194.9 | 2.14× faster |
| integer abs | 1,024 elements, int64 | 405.9 | 189.2 | 2.15× faster |
| Array method: astype | 3 elements | 209.0 | 97.4 | 2.15× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 141.7 | 2.15× faster |
| integer subtract | 1,024 elements, int64 | 448.2 | 207.2 | 2.16× faster |
| integer absolute | 1,024 elements, int64 | 406.3 | 187.7 | 2.16× faster |
| empty like | 3 elements | 184.9 | 85.4 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,333.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,687.5 | 4,458.0 | 2.17× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,554.5 | 1,635.1 | 2.17× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 323.2 | 148.5 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 723.2 | 331.9 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,354.5 | 4,291.0 | 2.18× faster |
| bitwise invert | 1,024 elements | 412.4 | 189.1 | 2.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,159.6 | 1,904.4 | 2.18× faster |
| Array protocol: unpickle | 3 int64 elements | 1,922.6 | 878.9 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,708.0 | 4,437.5 | 2.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 350.5 | 160.2 | 2.19× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 324.3 | 148.2 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 921.2 | 420.9 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 552.7 | 252.4 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,354.5 | 4,270.5 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 415.6 | 189.7 | 2.19× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 359.6 | 164.0 | 2.19× faster |
| absolute | 1,024 elements | 413.0 | 188.3 | 2.19× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 322,557.5 | 146,841.6 | 2.20× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 24,220.6 | 11,000.9 | 2.20× faster |
| floor | 1,024 elements | 408.2 | 185.4 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 317.2 | 144.0 | 2.20× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 99,760.8 | 45,261.5 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,110.8 | 6,399.4 | 2.21× faster |
| sin | 3 elements | 237.1 | 107.5 | 2.21× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 331.1 | 150.0 | 2.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.3 | 101.0 | 2.21× faster |
| rint | 1,024 elements | 407.1 | 184.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 556.3 | 251.3 | 2.21× faster |
| isinf | 1,024 elements | 394.5 | 178.2 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 958.3 | 432.6 | 2.22× faster |
| isnan | 1,024 elements | 394.0 | 177.6 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.2 | 127.2 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.0 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 266.9 | 120.1 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.9 | 269.9 | 2.22× faster |
| atleast 1d | 1,024 elements | 162.6 | 73.1 | 2.22× faster |
| atleast 1d | 3 elements | 162.5 | 73.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 207.6 | 93.2 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 408.6 | 183.4 | 2.23× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 332.5 | 149.2 | 2.23× faster |
| integer maximum | 1,024 elements, int64 | 507.6 | 227.7 | 2.23× faster |
| fmax | 1,024 elements | 510.3 | 228.5 | 2.23× faster |
| random.rand | 1,024 elements | 3,770.6 | 1,687.4 | 2.23× faster |
| integer minimum | 1,024 elements, int64 | 507.7 | 227.2 | 2.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,137.5 | 954.2 | 2.24× faster |
| abs | 1,024 elements | 415.5 | 185.4 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 511.9 | 228.2 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 782.1 | 348.6 | 2.24× faster |
| fmin | 1,024 elements | 510.9 | 227.5 | 2.25× faster |
| integer equal | 1,024 elements, int64 | 430.3 | 191.4 | 2.25× faster |
| ceil | 1,024 elements | 413.9 | 184.1 | 2.25× faster |
| integer less | 1,024 elements, int64 | 430.1 | 191.3 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 430.2 | 191.3 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 467.1 | 207.7 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 359.3 | 159.7 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 790.2 | 351.2 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.0 | 328.6 | 2.25× faster |
| Output reuse: floor divide | 8 × 3, float64 | 479.7 | 213.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,985.7 | 879.9 | 2.26× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.0 | 707.6 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 965.7 | 426.9 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 435.8 | 191.9 | 2.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.5 | 203.7 | 2.28× faster |
| integer greater | 1,024 elements, int64 | 435.4 | 191.3 | 2.28× faster |
| Column-major output: add | 16 × 8, int64, transposed | 361.1 | 158.6 | 2.28× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 358.2 | 157.3 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 358.6 | 157.4 | 2.28× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 375.0 | 2.28× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 359.6 | 157.7 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,994.8 | 873.5 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 613.6 | 268.4 | 2.29× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 359.0 | 157.0 | 2.29× faster |
| Column-major output: add | 16 × 8, float64, transposed | 370.3 | 161.7 | 2.29× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 362.3 | 158.2 | 2.29× faster |
| shape | 1,024 elements | 136.1 | 59.4 | 2.29× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 359.9 | 157.0 | 2.29× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 388.0 | 169.2 | 2.29× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 363.1 | 158.3 | 2.29× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.2 | 164.2 | 2.30× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 358.7 | 156.1 | 2.30× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 542.0 | 235.7 | 2.30× faster |
| Arguments: interp period | 512 elements | 9,354.2 | 4,066.7 | 2.30× faster |
| power | 3 elements | 273.3 | 118.7 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 733.1 | 318.4 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 347.0 | 150.7 | 2.30× faster |
| concatenate | 3 elements | 403.9 | 175.4 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 717.0 | 311.2 | 2.30× faster |
| shape | 3 elements | 136.4 | 59.2 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 731.6 | 317.5 | 2.30× faster |
| integer not equal | 1,024 elements, int64 | 441.1 | 191.3 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 930.3 | 403.3 | 2.31× faster |
| interp.periodic | 1,024 elements | 22,066.0 | 9,557.9 | 2.31× faster |
| pow | 3 elements | 273.4 | 118.3 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 735.7 | 317.4 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 737.1 | 317.7 | 2.32× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 369.5 | 159.2 | 2.32× faster |
| copysign | 3 elements | 261.6 | 112.6 | 2.32× faster |
| integer divmod | 1,024 elements, int64 | 2,228.5 | 958.2 | 2.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 368.9 | 158.6 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 395.8 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,020.5 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 531.1 | 228.1 | 2.33× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 371.6 | 159.5 | 2.33× faster |
| Output reuse: radians | 8 × 3, float64 | 223.9 | 96.1 | 2.33× faster |
| fmin.different | 1,024 elements | 491.3 | 210.8 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,250.0 | 2.33× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 187.5 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 744.1 | 318.7 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.7 | 178.9 | 2.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 326.2 | 139.7 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.5 | 158.1 | 2.34× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,132.3 | 3,044.2 | 2.34× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,583.5 | 4,943.8 | 2.34× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,581.2 | 4,939.7 | 2.34× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.7 | 156.4 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 418.0 | 178.2 | 2.35× faster |
| Output reuse: divmod | 8 × 3, float64 | 767.6 | 327.2 | 2.35× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.4 | 189.8 | 2.35× faster |
| integer operator.less | 1,024 elements, int64 | 445.3 | 189.7 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,250.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 377.0 | 160.4 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 694.3 | 295.3 | 2.35× faster |
| Column-major output: square | 16 × 8, float64, transposed | 335.4 | 142.6 | 2.35× faster |
| operator.divmod | 1,024 elements | 2,245.3 | 952.9 | 2.36× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.4 | 156.3 | 2.36× faster |
| isfinite | 1,024 elements | 380.7 | 161.5 | 2.36× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.8 | 156.0 | 2.36× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,579.1 | 4,906.5 | 2.36× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,582.4 | 4,907.7 | 2.36× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,631.8 | 4,927.3 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 261.1 | 2.36× faster |
| integer operator.equal | 1,024 elements, int64 | 448.8 | 189.9 | 2.36× faster |
| Column-major output: less | 16 × 8, float64, transposed | 368.8 | 156.0 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 618.8 | 261.4 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.5 | 190.3 | 2.37× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 331.6 | 140.0 | 2.37× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,570.8 | 4,882.2 | 2.37× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,634.6 | 4,906.9 | 2.37× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,579.2 | 4,880.2 | 2.37× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 370.4 | 156.1 | 2.37× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,632.5 | 4,899.0 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,967.8 | 828.6 | 2.37× faster |
| integer operator.greater | 1,024 elements, int64 | 450.8 | 189.8 | 2.38× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,629.9 | 4,895.8 | 2.38× faster |
| count nonzero | 16,384 values, packed bool | 756.7 | 318.3 | 2.38× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 371.2 | 156.1 | 2.38× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,634.2 | 4,891.8 | 2.38× faster |
| squared length | 16,384 values, packed bool | 756.6 | 317.9 | 2.38× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,644.1 | 4,891.1 | 2.38× faster |
| isnan | 3 elements | 243.7 | 102.3 | 2.38× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,746.0 | 6,602.0 | 2.39× faster |
| operator.floordiv | 1,024 elements | 1,617.7 | 678.0 | 2.39× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 337.8 | 141.5 | 2.39× faster |
| isfinite | 3 elements | 243.2 | 101.8 | 2.39× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 397.2 | 166.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,185.6 | 912.3 | 2.40× faster |
| signbit | 3 elements | 235.3 | 98.2 | 2.40× faster |
| fromiter | 3 elements | 360.5 | 150.4 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 738.3 | 307.9 | 2.40× faster |
| isinf | 3 elements | 243.7 | 101.6 | 2.40× faster |
| integer operator.invert | 1,024 elements, int64 | 416.4 | 173.5 | 2.40× faster |
| Array method: min | 1,024 elements | 477.6 | 198.9 | 2.40× faster |
| Array method: max | 1,024 elements | 476.4 | 198.4 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.2 | 189.8 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,916.0 | 3,708.0 | 2.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 323.7 | 134.6 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 477.5 | 198.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,979.5 | 3,729.5 | 2.41× faster |
| array | 3 elements | 224.0 | 93.0 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 258.1 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 482.9 | 199.8 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,848.2 | 21,424.4 | 2.42× faster |
| Arguments: bincount weights | 8 elements | 339.8 | 140.3 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.7 | 257.5 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 973.5 | 401.9 | 2.42× faster |
| operator.divmod | 3 elements | 612.2 | 252.4 | 2.43× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 338.8 | 139.5 | 2.43× faster |
| signbit | 1,024 elements | 365.1 | 150.2 | 2.43× faster |
| integer floor divide | 3 elements, int64 | 255.1 | 104.9 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 642.9 | 264.3 | 2.43× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 698.7 | 287.2 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,976.6 | 811.7 | 2.44× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 338.3 | 138.9 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,916.0 | 2.44× faster |
| normalize | 1,024 elements | 1,477.5 | 606.5 | 2.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,006.7 | 6,966.4 | 2.44× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,011.6 | 6,968.2 | 2.44× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,635.6 | 21,529.6 | 2.44× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,309.8 | 1,762.4 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,562.5 | 3,500.0 | 2.45× faster |
| reshape | 3 elements | 429.7 | 175.6 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 493.5 | 201.5 | 2.45× faster |
| integer mod | 3 elements, int64 | 256.0 | 104.4 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.5 | 3,541.0 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,138.9 | 9,022.7 | 2.45× faster |
| integer remainder | 3 elements, int64 | 256.1 | 104.3 | 2.46× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,059.0 | 6,132.1 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,917.0 | 2.46× faster |
| Arguments: fromiter count | 8 Python integers | 428.3 | 174.3 | 2.46× faster |
| count nonzero | 3 elements | 166.5 | 67.7 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 727.2 | 295.6 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 245.2 | 99.6 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.7 | 317.4 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.6 | 317.1 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 730.6 | 296.4 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 256.0 | 2.47× faster |
| degrees | 3 elements | 231.8 | 93.9 | 2.47× faster |
| rad2deg | 3 elements | 231.8 | 93.9 | 2.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,062.8 | 6,502.4 | 2.47× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,694.4 | 5,136.3 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,875.0 | 2.47× faster |
| deg2rad | 3 elements | 229.4 | 92.7 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,127.5 | 6,514.2 | 2.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 698.3 | 281.7 | 2.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 404.2 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 636.7 | 256.2 | 2.49× faster |
| copysign | 1,024 elements | 707.6 | 284.7 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.0 | 259.1 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 437.5 | 2.49× faster |
| transpose | 16 × 64 | 243.8 | 98.0 | 2.49× faster |
| transpose | 1 × 3 | 243.0 | 97.6 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 792.6 | 317.7 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 793.9 | 318.0 | 2.50× faster |
| radians | 3 elements | 231.5 | 92.7 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.1 | 253.9 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 684.9 | 274.1 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 616.3 | 246.5 | 2.50× faster |
| empty like | 1,024 elements | 212.7 | 85.0 | 2.50× faster |
| copy | 1,024 elements | 459.8 | 183.4 | 2.51× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 406.4 | 162.1 | 2.51× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,399.3 | 557.9 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,464.6 | 583.3 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 678.7 | 270.2 | 2.51× faster |
| Array protocol: pickle | 3 int64 elements | 2,846.7 | 1,132.7 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.5 | 3,812.5 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 679.0 | 270.0 | 2.51× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,825.4 | 6,681.9 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 755.9 | 300.1 | 2.52× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,437.0 | 6,126.9 | 2.52× faster |
| around.decimals | 1,024 elements | 1,949.0 | 773.3 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,167.3 | 859.7 | 2.52× faster |
| round.decimals | 1,024 elements | 1,974.9 | 782.7 | 2.52× faster |
| invert | 3 elements | 234.0 | 92.6 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 692.1 | 273.8 | 2.53× faster |
| bitwise invert | 3 elements | 232.6 | 92.0 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.4 | 251.3 | 2.53× faster |
| unravel index | 3 elements | 472.1 | 186.5 | 2.53× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 395.4 | 156.2 | 2.53× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 398,493.5 | 157,323.6 | 2.53× faster |
| bincount | 3 elements | 242.5 | 95.7 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 357.7 | 141.1 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,169.3 | 855.3 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 361.7 | 142.6 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 361.8 | 142.6 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.2 | 100.5 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,087.1 | 1,215.5 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 706.1 | 278.0 | 2.54× faster |
| integer divmod | 3 elements, int64 | 610.4 | 240.2 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,167.3 | 852.2 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 543.6 | 213.4 | 2.55× faster |
| column stack | 1,024 elements | 1,889.7 | 741.6 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 543.9 | 213.3 | 2.55× faster |
| bitwise not | 3 elements | 232.6 | 91.1 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 518.6 | 203.1 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,895.5 | 3,875.0 | 2.55× faster |
| integer abs | 3 elements, int64 | 229.5 | 89.8 | 2.56× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,679.2 | 6,132.1 | 2.56× faster |
| rint | 3 elements | 237.1 | 92.7 | 2.56× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,875.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 735.8 | 286.9 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,102.5 | 1,209.3 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,334.0 | 4,417.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.7 | 225.6 | 2.57× faster |
| hypot | 3 elements | 257.8 | 100.2 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,213.7 | 860.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,212.2 | 859.4 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 749.8 | 291.2 | 2.57× faster |
| integer absolute | 3 elements, int64 | 231.1 | 89.7 | 2.58× faster |
| minimum | 3 elements | 260.5 | 101.1 | 2.58× faster |
| maximum | 3 elements | 261.8 | 101.5 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,291.0 | 4,375.0 | 2.58× faster |
| squared distance | 1,024 elements | 986.5 | 381.9 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 531.8 | 205.5 | 2.59× faster |
| square | 3 elements | 244.9 | 94.6 | 2.59× faster |
| atleast 2d | 1,024 elements | 312.8 | 120.8 | 2.59× faster |
| logical and | 3 elements | 264.4 | 102.1 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 264.8 | 102.2 | 2.59× faster |
| atleast 2d | 3 elements | 313.1 | 120.8 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.0 | 275.4 | 2.59× faster |
| isscalar | 1,024 elements | 473.6 | 182.5 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.1 | 260.1 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 676.4 | 260.4 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,081.9 | 1,185.9 | 2.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.0 | 131.5 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 579.3 | 222.7 | 2.60× faster |
| integer negative | 3 elements, int64 | 229.8 | 88.3 | 2.60× faster |
| sign | 3 elements | 237.8 | 91.3 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.3 | 256.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 700.8 | 268.6 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 693.0 | 265.3 | 2.61× faster |
| squared length | 128 values, packed bool | 154.9 | 59.3 | 2.61× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,834.7 | 1,084.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 699.9 | 267.6 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.4 | 256.2 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 700.8 | 267.6 | 2.62× faster |
| sign | 1,024 elements | 979.5 | 373.3 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 733.7 | 279.5 | 2.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,520.9 | 5,912.5 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 744.1 | 282.9 | 2.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,595.9 | 5,929.2 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.5 | 792.0 | 2.63× faster |
| result type | 3 elements | 134.7 | 51.2 | 2.63× faster |
| result type | 1,024 elements | 134.7 | 51.2 | 2.63× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,266.7 | 481.2 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 791.0 | 2.63× faster |
| isscalar | 3 elements | 469.3 | 178.2 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,624.3 | 616.5 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.5 | 2.64× faster |
| linalg.norm | 1,024 elements | 819.3 | 310.2 | 2.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,785.4 | 5,970.8 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,094.4 | 1,170.2 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.6 | 216.8 | 2.65× faster |
| integer maximum | 3 elements, int64 | 254.8 | 96.3 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,687.5 | 4,417.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,354.5 | 4,291.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 529.8 | 200.2 | 2.65× faster |
| unravel index | 1,024 elements | 1,886.5 | 712.7 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 4,312.5 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 529.5 | 200.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,100.6 | 792.6 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 697.3 | 263.0 | 2.65× faster |
| 2D vector absolute value | pre-existing rows | 236.5 | 89.2 | 2.65× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 253.0 | 95.4 | 2.65× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,241.8 | 1,975.7 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 581.9 | 219.2 | 2.65× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 244.8 | 92.2 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 634.1 | 238.8 | 2.66× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 578.5 | 217.7 | 2.66× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 810.8 | 305.1 | 2.66× faster |
| integer minimum | 3 elements, int64 | 255.4 | 96.1 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 701.3 | 263.7 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 218.8 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 585.4 | 219.7 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 584.3 | 219.2 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.7 | 215.2 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.5 | 215.5 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 686.7 | 257.5 | 2.67× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,330.7 | 6,116.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 3,916.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 704.4 | 263.7 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.9 | 253.9 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.5 | 4,375.0 | 2.68× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.9 | 214.4 | 2.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 387.5 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 585.0 | 218.4 | 2.68× faster |
| searchsorted | 1,024 elements | 8,123.3 | 3,031.4 | 2.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.3 | 94.8 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 215.8 | 2.68× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,869.3 | 4,423.7 | 2.68× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 701.7 | 261.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 5,000.0 | 2.68× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,876.9 | 4,425.6 | 2.68× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,664.8 | 620.3 | 2.68× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,521.1 | 7,269.3 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.5 | 215.0 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 741.5 | 276.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,583.0 | 3,937.5 | 2.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.3 | 86.4 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,083.0 | 3,750.0 | 2.69× faster |
| Output reuse: negative | 8 × 3, float64 | 210.7 | 78.3 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 656.8 | 243.8 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,649.1 | 612.0 | 2.69× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 663.7 | 246.2 | 2.70× faster |
| ix  | 1,024 elements | 1,301.2 | 482.6 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,395.5 | 4,958.5 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 584.8 | 216.1 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,042.0 | 3,708.5 | 2.71× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.4 | 146.0 | 2.71× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,992.3 | 735.6 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 232.9 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 591.0 | 218.1 | 2.71× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.8 | 674.1 | 2.71× faster |
| vstack | 1,024 elements | 1,500.2 | 553.5 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.7 | 234.5 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.8 | 860.8 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,938.0 | 3,291.5 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.2 | 250.0 | 2.72× faster |
| Output reuse: mean | 512 × 3, float64 | 5,184.7 | 1,905.4 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,825.7 | 670.8 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,829.1 | 671.6 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.6 | 231.1 | 2.72× faster |
| sqrt | 3 elements | 228.1 | 83.7 | 2.73× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,802.5 | 661.4 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,062.5 | 4,791.5 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.4 | 230.8 | 2.73× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 816.8 | 299.5 | 2.73× faster |
| diag | 32 elements | 886.7 | 325.1 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 703.9 | 258.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.5 | 4,333.5 | 2.73× faster |
| trunc | 3 elements | 246.6 | 90.3 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.4 | 230.8 | 2.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,043.9 | 1,114.3 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 724.9 | 265.3 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.2 | 257.8 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 598.8 | 218.9 | 2.74× faster |
| absolute | 3 elements | 235.0 | 85.9 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 600.4 | 219.4 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 633.1 | 231.1 | 2.74× faster |
| abs | 3 elements | 236.3 | 86.2 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 721.2 | 263.0 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 737.6 | 268.9 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,917.0 | 3,250.0 | 2.74× faster |
| Arguments: tobytes order | 512 × 3, float64 | 870.8 | 316.6 | 2.75× faster |
| column stack | 3 elements | 1,090.3 | 396.3 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 237.3 | 86.2 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.9 | 217.9 | 2.75× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 552.2 | 200.5 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,708.5 | 4,250.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 607.4 | 220.4 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.0 | 208.7 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,999.0 | 724.1 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.9 | 212.2 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 747.1 | 270.3 | 2.76× faster |
| fabs | 3 elements | 243.4 | 87.9 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,966.5 | 710.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,063.0 | 4,709.0 | 2.77× faster |
| Output reuse: concatenate | 8 × 3, float64 | 533.2 | 192.2 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 611.0 | 219.7 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 749.5 | 269.5 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,084.0 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.2 | 229.3 | 2.78× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.2 | 141.9 | 2.79× faster |
| ix  | 3 elements | 1,287.4 | 462.2 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,035.8 | 730.7 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.1 | 230.1 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 706.1 | 253.3 | 2.79× faster |
| flip | 3 elements | 270.2 | 96.8 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.6 | 227.2 | 2.79× faster |
| fmin | 3 elements | 271.1 | 97.0 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.6 | 229.5 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.6 | 258.9 | 2.80× faster |
| flip | 1,024 elements | 271.6 | 96.9 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 592.4 | 211.3 | 2.80× faster |
| negative | 3 elements | 235.4 | 83.9 | 2.81× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,888.1 | 3,166.3 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,556.2 | 554.2 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.3 | 227.2 | 2.81× faster |
| nonzero | 3 elements | 338.0 | 120.3 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.8 | 205.1 | 2.81× faster |
| fmax | 3 elements | 270.8 | 96.2 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.4 | 885.9 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.8 | 884.4 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.8 | 886.4 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 733.2 | 259.8 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,004.9 | 710.3 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,959.0 | 694.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.8 | 884.1 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.3 | 883.8 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 587.6 | 208.0 | 2.83× faster |
| integer pow | 1,024 elements, int64 | 1,814.8 | 640.5 | 2.83× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,744.5 | 3,789.3 | 2.84× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 250.0 | 2.84× faster |
| Array method: astype | 1,024 elements | 645.5 | 227.5 | 2.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 595.0 | 209.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| 3D vector component-wise division | pre-existing rows | 266.4 | 93.6 | 2.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,734.2 | 960.3 | 2.85× faster |
| integer power | 1,024 elements, int64 | 1,814.9 | 637.2 | 2.85× faster |
| diagonal | 1 × 3 | 404.5 | 142.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,666.5 | 3,042.0 | 2.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,152.5 | 404.2 | 2.85× faster |
| diagonal | 32 × 32 | 405.8 | 142.3 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 266.6 | 93.4 | 2.85× faster |
| around.decimals | 3 elements | 1,435.8 | 502.5 | 2.86× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,007.0 | 3,501.2 | 2.86× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,010.4 | 3,500.3 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 1,041.0 | 2.86× faster |
| squeeze | 1 × 3 | 198.8 | 69.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 758.1 | 264.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.5 | 791.0 | 2.87× faster |
| arange | 3 elements | 258.1 | 89.9 | 2.87× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 672.4 | 234.2 | 2.87× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 583.2 | 202.8 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 4,542.0 | 2.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 593.1 | 205.7 | 2.88× faster |
| operator.floordiv | 3 elements | 273.7 | 94.9 | 2.88× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 871.5 | 302.1 | 2.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 594.4 | 205.9 | 2.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 242.5 | 84.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,541.0 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 586.3 | 202.5 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 712.2 | 245.8 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 710.6 | 245.1 | 2.90× faster |
| integer positive | 3 elements, int64 | 232.8 | 80.2 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 737.6 | 253.9 | 2.91× faster |
| Output reuse: right shift | 512 × 3, int64 | 593.5 | 204.2 | 2.91× faster |
| bool | scalar 1,024 | 165.1 | 56.8 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 430.0 | 147.8 | 2.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 531.6 | 182.6 | 2.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 596.7 | 204.6 | 2.92× faster |
| logical xor | 3 elements | 258.2 | 88.5 | 2.92× faster |
| in-place power | 1,024 elements | 729.5 | 250.0 | 2.92× faster |
| positive | 3 elements | 234.7 | 80.4 | 2.92× faster |
| bool | scalar 3 | 165.0 | 56.5 | 2.92× faster |
| Array method: sum | 1,024 elements | 575.1 | 196.9 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 715.7 | 244.8 | 2.92× faster |
| round.decimals | 3 elements | 1,436.7 | 491.4 | 2.92× faster |
| logical not | 3 elements | 237.7 | 81.3 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,437.6 | 1,175.3 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.6 | 232.7 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,277.7 | 776.0 | 2.94× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,022.0 | 1,029.3 | 2.94× faster |
| fliplr | 3 elements | 234.2 | 79.7 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.1 | 81.6 | 2.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 695.6 | 236.3 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 713.9 | 242.5 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 696.6 | 236.6 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.9 | 231.9 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| fliplr | 1,024 elements | 233.9 | 79.4 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,770.5 | 4,333.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.9 | 881.7 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 882.7 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.9 | 881.5 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,602.7 | 881.5 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,479.5 | 4,562.5 | 2.95× faster |
| Output reuse: clip | 512 × 3, float64 | 2,170.6 | 734.2 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,285.0 | 772.1 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,608.4 | 881.2 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,050.3 | 2,718.5 | 2.96× faster |
| random.uniform | 1,024 elements | 5,104.5 | 1,723.7 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,521.0 | 4,562.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 695.0 | 234.4 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,854.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,333.0 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 770.5 | 2.97× faster |
| matmul | 1,024 elements | 655.7 | 220.4 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 621.1 | 208.5 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 705.4 | 236.5 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 241.8 | 81.0 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,835.3 | 949.2 | 2.99× faster |
| broadcast arrays | 3 elements | 749.0 | 250.3 | 2.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.3 | 236.5 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.3 | 226.9 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| dot | 1,024 elements | 506.2 | 168.7 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 722.0 | 240.6 | 3.00× faster |
| broadcast arrays | 1,024 elements | 748.1 | 249.2 | 3.00× faster |
| determinant | 32 × 32 | 4,790.8 | 1,593.2 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.8 | 227.4 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.8 | 226.9 | 3.01× faster |
| Output reuse: maximum | 512 × 3, float64 | 921.0 | 306.0 | 3.01× faster |
| add | 3 elements | 258.1 | 85.7 | 3.01× faster |
| Output reuse: minimum | 512 × 3, float64 | 922.1 | 306.0 | 3.01× faster |
| floor | 3 elements | 235.4 | 78.1 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.4 | 229.7 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 244.4 | 81.0 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 728.3 | 241.3 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.8 | 228.8 | 3.02× faster |
| linalg.det | 32 × 32 | 4,810.9 | 1,592.8 | 3.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,325.0 | 1,431.7 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 697.1 | 230.3 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 722.3 | 238.6 | 3.03× faster |
| Output reuse: floor | 8 × 3, float64 | 209.5 | 69.2 | 3.03× faster |
| logical or | 3 elements | 264.3 | 87.3 | 3.03× faster |
| true divide | 3 elements | 252.1 | 83.2 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.8 | 225.6 | 3.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.1 | 855.1 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,590.5 | 854.5 | 3.03× faster |
| divide | 3 elements | 251.6 | 82.9 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.6 | 856.4 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 694.8 | 228.8 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,167.0 | 4,334.0 | 3.04× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 609.8 | 200.7 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 693.2 | 227.9 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 4,312.5 | 3.04× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,521.0 | 1,812.5 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,209.6 | 725.3 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.9 | 852.2 | 3.05× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.5 | 70.6 | 3.05× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 613.5 | 200.9 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 791.0 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| integer operator.absolute | 3 elements, int64 | 243.1 | 79.4 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 724.3 | 236.5 | 3.06× faster |
| subtract | 3 elements | 257.1 | 83.9 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.8 | 848.0 | 3.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 933.3 | 304.2 | 3.07× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,911.6 | 4,860.2 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,604.0 | 1,500.0 | 3.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 591.6 | 3.07× faster |
| multiply | 3 elements | 259.1 | 84.3 | 3.07× faster |
| floor divide | 3 elements | 267.4 | 87.0 | 3.07× faster |
| ceil | 3 elements | 235.3 | 76.5 | 3.08× faster |
| Output reuse: abs | 8 × 3, float64 | 211.5 | 68.7 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.8 | 149.4 | 3.08× faster |
| Arguments: full like shape | 512 × 3, float64 | 954.2 | 308.3 | 3.10× faster |
| Output reuse: sign | 8 × 3, float64 | 217.9 | 70.4 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,806.6 | 906.7 | 3.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 461.6 | 149.1 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,808.8 | 907.2 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,395.5 | 3,667.0 | 3.11× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,766.9 | 5,385.8 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 730.8 | 234.4 | 3.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,784.0 | 5,383.0 | 3.12× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,903.2 | 3,175.8 | 3.12× faster |
| diff | 1,024 elements | 1,357.9 | 435.1 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,538.1 | 812.5 | 3.12× faster |
| integer power | 3 elements, int64 | 254.2 | 81.3 | 3.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,540.4 | 812.2 | 3.13× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,193.5 | 7,093.6 | 3.13× faster |
| integer pow | 3 elements, int64 | 255.3 | 81.4 | 3.14× faster |
| Output reuse: invert | 8 × 3, int64 | 204.2 | 65.1 | 3.14× faster |
| Arguments: ones like shape | 512 × 3, float64 | 954.2 | 304.2 | 3.14× faster |
| diag | 3 elements | 655.2 | 208.3 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 749.0 | 238.0 | 3.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,084.6 | 2,248.9 | 3.15× faster |
| random.rand | 3 elements | 353.8 | 112.3 | 3.15× faster |
| integer less equal | 3 elements, int64 | 256.4 | 81.2 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.5 | 1,437.5 | 3.16× faster |
| integer add | 3 elements, int64 | 254.3 | 80.4 | 3.16× faster |
| integer greater equal | 3 elements, int64 | 257.0 | 80.8 | 3.18× faster |
| distance | 1,024 elements | 1,303.6 | 409.8 | 3.18× faster |
| hypot | 1,024 elements | 2,276.0 | 714.8 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 727.5 | 228.2 | 3.19× faster |
| integer not equal | 3 elements, int64 | 255.8 | 80.1 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,011.6 | 2,820.8 | 3.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 295.9 | 3.20× faster |
| integer less | 3 elements, int64 | 255.8 | 80.0 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,333.5 | 3,542.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,321.9 | 725.6 | 3.20× faster |
| integer equal | 3 elements, int64 | 256.1 | 80.0 | 3.20× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,863.1 | 3,392.9 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| inner | 1,024 elements | 617.1 | 192.3 | 3.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 792.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,063.6 | 2,822.6 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,397.8 | 435.3 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 245.4 | 76.4 | 3.21× faster |
| 3D vector unary plus | pre-existing rows | 246.4 | 76.7 | 3.21× faster |
| integer greater | 3 elements, int64 | 257.0 | 79.9 | 3.22× faster |
| integer operator.positive | 3 elements, int64 | 245.8 | 76.4 | 3.22× faster |
| sort | 3 elements, non-monotonic | 531.6 | 165.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 336.1 | 104.3 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 7,506.3 | 2,329.2 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 335.7 | 104.1 | 3.22× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,930.1 | 3,387.8 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,562.5 | 3,583.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 916.0 | 3.23× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 630.0 | 195.0 | 3.23× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 612.1 | 189.3 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.0 | 4,084.0 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 3,500.0 | 3.24× faster |
| eye | 32 × 32 | 982.7 | 303.4 | 3.24× faster |
| bitwise and | 3 elements | 256.6 | 79.1 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,567.9 | 791.2 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,399.4 | 431.1 | 3.25× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 598.1 | 184.2 | 3.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 304.1 | 3.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.1 | 316.7 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.7 | 824.9 | 3.25× faster |
| array | 1,024 elements | 20,039.0 | 6,164.9 | 3.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,443.7 | 1,058.4 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 825.8 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.6 | 109.9 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.1 | 824.2 | 3.26× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,329.9 | 6,551.1 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,689.1 | 825.8 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,167.0 | 4,042.0 | 3.26× faster |
| bitwise or | 3 elements | 255.7 | 78.4 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.2 | 823.9 | 3.26× faster |
| bitwise xor | 3 elements | 256.7 | 78.7 | 3.26× faster |
| less | 3 elements | 262.0 | 80.3 | 3.26× faster |
| integer multiply | 3 elements, int64 | 253.7 | 77.7 | 3.27× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,386.8 | 6,549.6 | 3.27× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,956.1 | 904.7 | 3.27× faster |
| stack | 1,024 elements | 1,583.4 | 484.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 916.5 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,121.4 | 952.1 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 3,583.0 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,125.5 | 953.0 | 3.28× faster |
| fmin.different | 3 elements | 252.0 | 76.8 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 14,010.8 | 4,267.7 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,718.1 | 826.5 | 3.29× faster |
| less equal | 3 elements | 262.1 | 79.6 | 3.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.6 | 61.5 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,686.5 | 815.1 | 3.30× faster |
| equal | 3 elements | 262.4 | 79.6 | 3.30× faster |
| greater | 3 elements | 262.5 | 79.6 | 3.30× faster |
| Output reuse: square | 8 × 3, float64 | 208.2 | 63.1 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,720.1 | 824.2 | 3.30× faster |
| greater equal | 3 elements | 263.5 | 79.8 | 3.30× faster |
| not equal | 3 elements | 262.9 | 79.6 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 958.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 750.0 | 3.31× faster |
| count nonzero | 1,024 elements | 512.2 | 154.8 | 3.31× faster |
| 3D vector negation | pre-existing rows | 248.2 | 75.0 | 3.31× faster |
| logical and | 1,024 elements | 1,060.0 | 320.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 917.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,937.5 | 3,895.5 | 3.32× faster |
| right shift | 3 elements | 253.1 | 76.2 | 3.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,291.5 | 3.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 390.6 | 117.5 | 3.32× faster |
| integer subtract | 3 elements, int64 | 254.8 | 76.6 | 3.33× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,226.5 | 969.7 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,108.1 | 332.8 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 390.6 | 117.2 | 3.33× faster |
| positive | 1,024 elements | 635.4 | 190.5 | 3.34× faster |
| 2D vector negation | pre-existing rows | 248.2 | 74.4 | 3.34× faster |
| cumprod | 1,024 elements | 4,478.6 | 1,340.6 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 3,542.0 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,020.5 | 3,896.0 | 3.34× faster |
| squared length | 1,024 elements | 531.2 | 158.8 | 3.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 959.1 | 286.7 | 3.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.9 | 67.8 | 3.35× faster |
| hstack | 1,024 elements | 1,145.1 | 342.1 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.0 | 958.0 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 3,500.0 | 3.36× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,160.8 | 10,170.8 | 3.36× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 387.0 | 115.2 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 3,500.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 704.4 | 209.0 | 3.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 508.4 | 3.38× faster |
| left shift | 3 elements | 255.5 | 75.6 | 3.38× faster |
| 3D vector subtraction | pre-existing rows | 271.6 | 80.3 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 506.2 | 3.38× faster |
| copy | 3 elements | 290.9 | 85.9 | 3.39× faster |
| remainder | 3 elements | 269.2 | 79.4 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 357.5 | 105.4 | 3.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,083.6 | 2,086.1 | 3.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 747.0 | 219.7 | 3.40× faster |
| vecdot | 1,024 elements | 621.7 | 182.7 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,839.2 | 2,597.2 | 3.40× faster |
| Array method: prod | 3 elements | 441.5 | 129.7 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 875.0 | 3.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,863.6 | 2,600.6 | 3.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,864.4 | 2,600.6 | 3.41× faster |
| 3D vector addition | pre-existing rows | 276.5 | 81.1 | 3.41× faster |
| int64 | scalar 3 | 194.1 | 56.9 | 3.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,951.0 | 571.3 | 3.42× faster |
| variable-count repeat | 8 elements, float64, reversed | 854.5 | 250.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 937.5 | 3.42× faster |
| mod | 3 elements | 270.7 | 79.1 | 3.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.5 | 61.8 | 3.42× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.5 | 80.5 | 3.42× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.3 | 61.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| int64 | scalar 1,024 | 193.6 | 56.5 | 3.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,898.8 | 2,597.0 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,175.3 | 633.8 | 3.43× faster |
| rollaxis | 1 × 3 | 395.6 | 115.1 | 3.44× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,119.7 | 1,488.2 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,791.5 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,666.0 | 1,645.5 | 3.44× faster |
| flatnonzero | 3 elements | 584.8 | 169.8 | 3.44× faster |
| 2D vector subtraction | pre-existing rows | 270.4 | 78.5 | 3.44× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 564.3 | 163.6 | 3.45× faster |
| integer operator.less equal | 3 elements, int64 | 273.6 | 79.3 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,767.6 | 2,830.1 | 3.45× faster |
| operator.matmul | 1,024 elements | 670.6 | 194.3 | 3.45× faster |
| rollaxis | 16 × 64 | 398.3 | 115.3 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,188.0 | 1,791.0 | 3.46× faster |
| Output reuse: add | 8 × 3, float64 | 354.1 | 102.3 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 937.5 | 3.47× faster |
| integer operator.greater equal | 3 elements, int64 | 273.2 | 78.8 | 3.47× faster |
| integer operator.equal | 3 elements, int64 | 272.5 | 78.5 | 3.47× faster |
| logical not | 1,024 elements | 635.8 | 183.1 | 3.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,960.3 | 564.5 | 3.47× faster |
| 2D vector addition | pre-existing rows | 275.4 | 79.3 | 3.47× faster |
| Array method: min | 3 elements | 378.2 | 108.8 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,084.0 | 1,750.0 | 3.48× faster |
| integer operator.not equal | 3 elements, int64 | 273.4 | 78.6 | 3.48× faster |
| integer operator.greater | 3 elements, int64 | 272.3 | 78.2 | 3.48× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,130.2 | 1,759.9 | 3.48× faster |
| less | 1,024 elements | 667.6 | 191.6 | 3.48× faster |
| greater equal | 1,024 elements | 670.2 | 192.2 | 3.49× faster |
| less equal | 1,024 elements | 669.3 | 191.9 | 3.49× faster |
| not equal | 1,024 elements | 667.9 | 191.4 | 3.49× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 209.0 | 3.49× faster |
| greater | 1,024 elements | 670.2 | 192.0 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,699.5 | 2,490.4 | 3.49× faster |
| integer operator.less | 3 elements, int64 | 272.8 | 78.0 | 3.50× faster |
| equal | 1,024 elements | 670.5 | 191.6 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,625.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,750.0 | 3.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 250.0 | 3.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.2 | 60.6 | 3.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,564.1 | 1,017.4 | 3.50× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.3 | 78.3 | 3.50× faster |
| intp | scalar 3 | 194.2 | 55.4 | 3.51× faster |
| Array method: max | 3 elements | 382.8 | 109.2 | 3.51× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,020.5 | 291.0 | 3.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,965.3 | 560.1 | 3.51× faster |
| eye | 2 × 2 | 685.9 | 195.4 | 3.51× faster |
| intp | scalar 1,024 | 194.8 | 55.4 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,645.5 | 3.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,195.3 | 904.3 | 3.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,202.0 | 904.6 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,497.6 | 704.7 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,208.0 | 1,750.0 | 3.55× faster |
| vstack | 3 elements | 1,179.8 | 332.4 | 3.55× faster |
| diff | 3 elements | 1,157.5 | 325.9 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,755.7 | 494.1 | 3.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.7 | 57.6 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 270.8 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.0 | 1,625.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,730.8 | 484.0 | 3.58× faster |
| Array protocol: iter | 3 int64 elements | 422.3 | 117.9 | 3.58× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,451.8 | 404.9 | 3.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| Output reuse: rint | 8 × 3, float64 | 202.4 | 56.4 | 3.59× faster |
| full | 1,024 elements | 671.3 | 186.8 | 3.59× faster |
| operator.right shift | 3 elements | 271.0 | 75.4 | 3.59× faster |
| Output reuse: positive | 8 × 3, float64 | 214.5 | 59.6 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,502.1 | 695.0 | 3.60× faster |
| integer operator.add | 3 elements, int64 | 271.6 | 75.4 | 3.60× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,864.3 | 1,348.3 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 308.3 | 3.61× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,075.3 | 1,127.2 | 3.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,154.2 | 595.8 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,165.5 | 598.6 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,551.8 | 704.4 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,972.3 | 543.9 | 3.63× faster |
| where | 1,024 elements | 1,046.8 | 288.3 | 3.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.3 | 74.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 583.0 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,874.9 | 6,541.7 | 3.65× faster |
| logical xor | 1,024 elements | 969.3 | 265.5 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,895.8 | 6,535.4 | 3.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,647.3 | 997.4 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,583.0 | 3.66× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,839.7 | 502.7 | 3.66× faster |
| operator.left shift | 3 elements | 270.9 | 74.0 | 3.66× faster |
| Output reuse: round | 512 × 3, float64 | 753.8 | 205.7 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 933.3 | 254.5 | 3.67× faster |
| operator.xor | 3 elements | 274.2 | 74.7 | 3.67× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.2 | 56.9 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,562.5 | 3.68× faster |
| integer operator.multiply | 3 elements, int64 | 271.6 | 73.8 | 3.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.8 | 74.1 | 3.68× faster |
| Array method: any | 3 elements | 720.6 | 195.5 | 3.69× faster |
| trace | 32 × 32 | 698.6 | 189.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,750.0 | 3.69× faster |
| Output reuse: divide | 8 × 3, float64 | 344.9 | 93.4 | 3.69× faster |
| array equiv | 3 elements | 925.8 | 250.7 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,542.0 | 1,770.5 | 3.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,816.7 | 491.6 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 220.8 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,601.7 | 2,325.5 | 3.70× faster |
| full like | 1,024 elements | 762.2 | 206.0 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,143.8 | 579.2 | 3.70× faster |
| integer operator.subtract | 3 elements, int64 | 269.9 | 72.9 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,352.8 | 1,175.2 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,613.6 | 2,323.6 | 3.71× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,852.6 | 3,466.4 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,729.5 | 1,541.5 | 3.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,231.3 | 600.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 1,437.5 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,520.5 | 1,750.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,437.5 | 1,458.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,541.5 | 3.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,243.8 | 333.3 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 792.0 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,431.2 | 6,531.3 | 3.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 1,208.0 | 3.74× faster |
| Output reuse: positive | 512 × 3, float64 | 748.5 | 199.7 | 3.75× faster |
| Output reuse: amax | 512 × 3, float64 | 6,584.8 | 1,756.6 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,562.5 | 1,750.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,493.8 | 6,525.0 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,443.8 | 1,450.0 | 3.75× faster |
| count nonzero | 128 values, packed bool | 155.3 | 41.3 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,564.9 | 947.4 | 3.76× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 797.9 | 212.0 | 3.76× faster |
| identity | 32 × 32 | 1,225.8 | 325.6 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 542.0 | 3.77× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,464.5 | 1,450.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.7 | 691.1 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,458.0 | 3.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,668.7 | 706.2 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,962.6 | 3,954.4 | 3.78× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.3 | 55.1 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.7 | 882.5 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.1 | 882.5 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.5 | 881.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.2 | 880.5 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.9 | 880.2 | 3.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,758.9 | 723.6 | 3.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,741.6 | 1,241.6 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.5 | 1,500.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.5 | 1,417.0 | 3.82× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 443.9 | 116.1 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,845.9 | 2,836.3 | 3.82× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,957.1 | 1,556.9 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,916.0 | 1,542.0 | 3.84× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 654.8 | 170.6 | 3.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 792.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,041.5 | 792.0 | 3.84× faster |
| array equiv | 1,024 elements | 1,386.6 | 360.9 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,083.5 | 1,583.0 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,162.5 | 6,543.8 | 3.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,690.4 | 699.1 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,396.6 | 361.7 | 3.86× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,835.9 | 7,193.5 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,354.2 | 6,547.9 | 3.87× faster |
| array equal | 3 elements | 794.7 | 205.2 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,668.5 | 947.1 | 3.87× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 663.6 | 171.2 | 3.88× faster |
| logical or | 1,024 elements | 1,060.7 | 273.5 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,324.9 | 6,525.0 | 3.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 349.4 | 89.9 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,590.2 | 2,464.0 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 689.8 | 177.2 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,885.4 | 741.2 | 3.89× faster |
| Arguments: take clip | 8 × 3, float64 | 709.1 | 181.9 | 3.90× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 562,718.9 | 144,289.3 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.3 | 822.6 | 3.90× faster |
| Output reuse: multiply | 8 × 3, float64 | 353.1 | 90.5 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,342.4 | 856.1 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,485.4 | 6,520.9 | 3.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,336.4 | 853.5 | 3.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,346.0 | 855.6 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,649.9 | 2,463.9 | 3.92× faster |
| Array method: all | 1,024 elements | 1,059.7 | 270.4 | 3.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,226.6 | 822.8 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,857.3 | 726.4 | 3.93× faster |
| integer true divide | 3 elements, int64 | 527.1 | 134.0 | 3.93× faster |
| integer divide | 3 elements, int64 | 528.9 | 134.3 | 3.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 356.7 | 90.5 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.4 | 848.0 | 3.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.7 | 170.3 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 792.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,583.5 | 3.95× faster |
| ones | 1,024 elements | 701.5 | 177.6 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 959.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.5 | 848.0 | 3.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,254.9 | 822.6 | 3.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 391.6 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.2 | 145.0 | 3.97× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,806.5 | 3,477.1 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,542.0 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,676.5 | 1,176.0 | 3.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,039.9 | 764.3 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.2 | 144.5 | 3.98× faster |
| Arguments: index range | 512 × 3, float64 | 16,822.9 | 4,225.0 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.0 | 144.4 | 3.98× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 458.3 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 656.4 | 164.7 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.3 | 168.9 | 3.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,680.4 | 1,173.7 | 3.99× faster |
| array equal | 1,024 elements | 1,257.0 | 315.0 | 3.99× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,053.2 | 3,019.9 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,077.1 | 1,021.2 | 3.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.6 | 554.1 | 3.99× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,267.1 | 817.9 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,080.4 | 1,021.3 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,082.8 | 1,021.8 | 4.00× faster |
| interp.unordered | 3 elements | 521.5 | 130.5 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 582.8 | 145.8 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 479.5 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 542.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 792.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 145.5 | 4.00× faster |
| ravel multi index | 3 elements | 609.1 | 152.3 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 791.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,333.0 | 1,583.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 541.5 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 458.0 | 4.00× faster |
| Output reuse: prod | 512 × 3, float64 | 3,773.7 | 942.7 | 4.00× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,496.1 | 13,600.8 | 4.01× faster |
| trace | 1 × 3 | 691.0 | 172.4 | 4.01× faster |
| repeat | 1,024 elements | 1,267.1 | 315.6 | 4.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 360.3 | 89.6 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 587.4 | 145.8 | 4.03× faster |
| Output reuse: minimum | 8 × 3, float64 | 362.6 | 89.9 | 4.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.0 | 1,125.0 | 4.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,059.9 | 757.5 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.9 | 112.5 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 875.0 | 4.05× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,566.8 | 386.7 | 4.05× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,583.4 | 390.5 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,333.0 | 4.06× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 688.5 | 169.1 | 4.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 542.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.5 | 542.0 | 4.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 623.0 | 152.8 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,541.8 | 15,815.5 | 4.08× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 443.0 | 108.5 | 4.08× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 443.3 | 108.5 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 458.5 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,915.4 | 712.6 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.8 | 162.8 | 4.11× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,191.9 | 2,467.6 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 711.8 | 171.9 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.2 | 162.1 | 4.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 542.0 | 4.15× faster |
| Output reuse: copysign | 512 × 3, float64 | 944.2 | 227.2 | 4.16× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,618.6 | 10,976.4 | 4.16× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 434.9 | 104.5 | 4.16× faster |
| in-place bitwise and | 3 elements | 520.5 | 125.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 710.6 | 170.3 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.0 | 459.0 | 4.17× faster |
| squared length | 128 values, stepped bool | 202.9 | 48.6 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 1,125.0 | 4.18× faster |
| meshgrid | two 32-element vectors | 6,394.7 | 1,527.8 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,417.0 | 1,292.0 | 4.19× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,934.5 | 1,414.7 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 688.8 | 164.1 | 4.20× faster |
| cumsum | 1,024 elements | 4,471.0 | 1,064.9 | 4.20× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 615.9 | 146.6 | 4.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,083.0 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,372.7 | 325.8 | 4.21× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.3 | 125.5 | 4.22× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,961.3 | 2,835.8 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 459.0 | 4.22× faster |
| Arguments: take wrap | 8 × 3, float64 | 726.0 | 171.9 | 4.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,478.8 | 823.6 | 4.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 686.4 | 162.4 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 524.6 | 124.0 | 4.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,477.5 | 821.6 | 4.23× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 812.3 | 191.9 | 4.23× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 536.1 | 126.6 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 206.7 | 48.8 | 4.24× faster |
| around | 1,024 elements | 798.5 | 188.5 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,849.2 | 4,685.6 | 4.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,130.3 | 266.5 | 4.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.5 | 1,458.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 1,083.0 | 4.27× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 542.7 | 126.8 | 4.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,543.1 | 825.5 | 4.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,614.3 | 2,467.1 | 4.30× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 539.0 | 125.2 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 696.1 | 161.6 | 4.31× faster |
| round | 1,024 elements | 788.3 | 183.0 | 4.31× faster |
| argmax | 1,024 elements | 1,300.5 | 301.4 | 4.31× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,843.0 | 11,543.6 | 4.32× faster |
| Array protocol: iter | 1,024 int64 elements | 20,087.1 | 4,639.6 | 4.33× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 533.6 | 123.1 | 4.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,696.9 | 2,467.4 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 209.0 | 48.2 | 4.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 542.8 | 125.0 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 206.4 | 47.5 | 4.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.5 | 43.6 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 704.8 | 161.8 | 4.36× faster |
| interp | 3 elements | 522.4 | 119.9 | 4.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 544.8 | 124.9 | 4.36× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,912.9 | 1,583.7 | 4.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,599.6 | 824.5 | 4.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 204.8 | 46.9 | 4.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 760.1 | 173.5 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 548.8 | 125.1 | 4.39× faster |
| identity | 2 × 2 | 921.7 | 209.8 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,381.2 | 2,133.8 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.2 | 42.3 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 358.3 | 4.41× faster |
| 3D vector addition | indexed row, tuple as left operand | 567.0 | 128.6 | 4.41× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 559.7 | 126.8 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 583.5 | 4.43× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,390.8 | 314.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| indices | 32 × 32 | 2,069.2 | 466.9 | 4.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 375.0 | 4.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 562.7 | 126.9 | 4.43× faster |
| floor divide | 1,024 elements | 5,139.3 | 1,157.7 | 4.44× faster |
| divmod | 3 elements | 607.3 | 136.8 | 4.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 565.4 | 127.0 | 4.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,936.4 | 883.8 | 4.45× faster |
| integer operator.true divide | 3 elements, int64 | 545.2 | 122.4 | 4.45× faster |
| Arguments: ones like shape | 8 × 3, float64 | 775.6 | 174.1 | 4.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,326.9 | 746.7 | 4.46× faster |
| Array method: mean | 1,024 elements | 1,386.5 | 311.1 | 4.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 575.9 | 129.2 | 4.46× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,509.3 | 8,860.8 | 4.46× faster |
| Output reuse: var | 512 × 3, float64 | 12,893.5 | 2,890.4 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 676.3 | 151.4 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 677.2 | 151.4 | 4.47× faster |
| Output reuse: argmin | 8 × 3, float64 | 575.3 | 128.6 | 4.47× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 325.4 | 72.6 | 4.48× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,762.2 | 838.2 | 4.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 566.9 | 126.3 | 4.49× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,675.0 | 594.9 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,627.9 | 360.3 | 4.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,882.0 | 859.1 | 4.52× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 567.2 | 125.5 | 4.52× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,566.8 | 1,671.0 | 4.53× faster |
| Output reuse: not equal | 512 × 3, float64 | 915.3 | 202.1 | 4.53× faster |
| Output reuse: std | 512 × 3, float64 | 13,394.1 | 2,953.5 | 4.53× faster |
| Arguments: searchsorted right | 8 elements | 630.2 | 138.7 | 4.54× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,992.0 | 5,499.8 | 4.54× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 837.2 | 184.2 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 627.8 | 138.0 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 632.6 | 138.8 | 4.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 790.6 | 173.4 | 4.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,896.2 | 854.5 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,962.5 | 1,087.5 | 4.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,078.1 | 893.5 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,187.5 | 917.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 632.5 | 138.3 | 4.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.1 | 126.4 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 633.5 | 138.2 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,652.0 | 578.1 | 4.59× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,422.7 | 1,834.1 | 4.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,064.6 | 2,843.7 | 4.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,666.0 | 579.1 | 4.60× faster |
| Arguments: var correction | 512 × 3, float64 | 13,022.9 | 2,825.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 629.1 | 136.4 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 629.6 | 136.4 | 4.62× faster |
| ptp | 1,024 elements | 1,535.6 | 332.1 | 4.62× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,958.3 | 2,791.7 | 4.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,770.8 | 1,458.4 | 4.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 747.8 | 160.8 | 4.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,695.3 | 578.1 | 4.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,008.1 | 858.7 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| Arguments: index range | 8 × 3, float64 | 1,255.1 | 268.5 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,558.3 | 545.9 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,173.5 | 463.4 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 624.4 | 133.1 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 624.5 | 133.1 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 627.8 | 133.8 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,029.8 | 858.2 | 4.70× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,298.9 | 276.6 | 4.70× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,560.4 | 2,887.5 | 4.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 958.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.5 | 541.0 | 4.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,007.8 | 851.9 | 4.70× faster |
| Arguments: std correction | 512 × 3, float64 | 13,481.2 | 2,862.5 | 4.71× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,468.8 | 2,856.2 | 4.72× faster |
| prod | 1,024 elements | 2,163.9 | 458.7 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,410.2 | 722.7 | 4.72× faster |
| where | 3 elements | 521.7 | 110.4 | 4.73× faster |
| bincount | 1,024 elements | 1,554.9 | 329.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| broadcast shapes | 1,024 elements | 761.6 | 161.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,562.0 | 541.5 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 959.0 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,231.3 | 470.9 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.0 | 4.74× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,287.5 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| broadcast shapes | 3 elements | 767.4 | 161.5 | 4.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,508.8 | 737.6 | 4.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,067.9 | 643.6 | 4.77× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,536.8 | 1,160.5 | 4.77× faster |
| full | 3 elements | 495.3 | 103.8 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 541.0 | 4.78× faster |
| vecdot | 3 elements | 480.5 | 100.6 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,410.2 | 713.4 | 4.78× faster |
| in-place mod | 3 elements | 500.0 | 104.5 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 2,062.5 | 4.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,380.4 | 497.1 | 4.79× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,194.3 | 2,950.0 | 4.81× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,663.0 | 8,649.9 | 4.82× faster |
| ones like | 1,024 elements | 882.8 | 183.2 | 4.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,812.5 | 583.5 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| matmul | 3 elements | 517.7 | 106.9 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,347.8 | 2,136.7 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,076.5 | 632.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 625.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 667.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 734.4 | 150.7 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 166.7 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 995.9 | 4.88× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 636.4 | 130.3 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.3 | 91.9 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.0 | 90.2 | 4.89× faster |
| Output reuse: less | 512 × 3, float64 | 914.6 | 187.0 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 736.8 | 150.6 | 4.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 914.7 | 186.9 | 4.89× faster |
| full like | 3 elements | 602.6 | 123.1 | 4.90× faster |
| Output reuse: greater | 512 × 3, float64 | 915.0 | 186.7 | 4.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 916.0 | 186.9 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 459.0 | 4.90× faster |
| stack | 3 elements | 1,233.9 | 251.6 | 4.90× faster |
| zeros like | 1,024 elements | 790.3 | 161.1 | 4.91× faster |
| Output reuse: equal | 512 × 3, float64 | 915.5 | 186.5 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.7 | 92.2 | 4.91× faster |
| zeros like: dtype=int | 512 elements | 818.7 | 166.7 | 4.91× faster |
| moveaxis | 16 × 64 | 1,574.6 | 320.3 | 4.92× faster |
| moveaxis | 1 × 3 | 1,576.9 | 320.3 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,667.0 | 4.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.5 | 718.3 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,361.5 | 884.4 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| Arguments: bincount weights | 512 elements | 1,627.0 | 329.2 | 4.94× faster |
| 2D vector addition | existing row, tuple as right operand | 455.4 | 92.1 | 4.94× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,739.8 | 1,159.8 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.0 | 89.7 | 4.95× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,312.6 | 3,901.3 | 4.95× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,267.7 | 255.9 | 4.95× faster |
| all | 1,024 elements | 1,445.1 | 291.3 | 4.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 562.5 | 4.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.4 | 90.9 | 4.97× faster |
| Array method: sum | 3 elements | 382.4 | 76.8 | 4.98× faster |
| fromiter | 1,024 elements | 11,804.3 | 2,367.2 | 4.99× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 1,687.5 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 459.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.8 | 91.0 | 5.00× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,350.0 | 6,070.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.5 | 916.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.0 | 1,979.5 | 5.03× faster |
| remainder | 1,024 elements | 5,224.9 | 1,037.6 | 5.04× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 580.3 | 115.2 | 5.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.5 | 562.5 | 5.04× faster |
| mod | 1,024 elements | 5,226.2 | 1,037.4 | 5.04× faster |
| 2D vector addition | existing row, tuple as left operand | 456.0 | 90.5 | 5.04× faster |
| Output reuse: hypot | 8 × 3, float64 | 394.1 | 78.2 | 5.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 541.0 | 5.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 420.9 | 5.05× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 686,936.2 | 135,942.0 | 5.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,161.3 | 427.1 | 5.06× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.4 | 91.9 | 5.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 584.0 | 5.07× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,112.9 | 2,983.4 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,917.5 | 772.9 | 5.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,493.7 | 885.7 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.2 | 93.4 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 500.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,820.7 | 1,930.3 | 5.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,495.9 | 883.6 | 5.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.2 | 93.3 | 5.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,668.8 | 5,793.8 | 5.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 625.0 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 584.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.5 | 91.2 | 5.14× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,257.6 | 3,747.2 | 5.14× faster |
| 3D vector addition | existing row, tuple as right operand | 479.1 | 93.2 | 5.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 542.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 676.8 | 131.2 | 5.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 541.0 | 5.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 676.1 | 130.9 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 584.0 | 5.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 318.7 | 61.6 | 5.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,585.8 | 885.6 | 5.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.4 | 92.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| repeat | 3 elements | 575.6 | 110.9 | 5.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.6 | 92.4 | 5.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 3D vector addition | existing row, tuple as left operand | 479.8 | 92.0 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 583.0 | 5.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 583.0 | 5.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,784.7 | 724.6 | 5.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| Output reuse: stack | 8 × 3, float64 | 1,490.8 | 285.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,668.5 | 699.7 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,193.7 | 5,752.1 | 5.25× faster |
| sum | 1,024 elements | 1,040.1 | 198.0 | 5.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,821.7 | 536.9 | 5.26× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,593.1 | 303.1 | 5.26× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,581.9 | 300.9 | 5.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 459.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,834.0 | 536.4 | 5.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,344.4 | 254.2 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 496.1 | 93.7 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 301.5 | 56.8 | 5.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,547.9 | 291.6 | 5.31× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,602.4 | 301.5 | 5.31× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,591.2 | 299.2 | 5.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,681.2 | 6,135.4 | 5.33× faster |
| integer true divide | 1,024 elements, int64 | 1,571.9 | 294.7 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.3 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.0 | 1,792.0 | 5.35× faster |
| integer divide | 1,024 elements, int64 | 1,572.6 | 294.0 | 5.35× faster |
| flatnonzero | 1,024 elements | 2,632.7 | 491.6 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| clip | 1,024 elements | 1,888.5 | 352.1 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 541.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 270.5 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,207.8 | 224.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 391.7 | 5.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.4 | 381.2 | 5.41× faster |
| Output reuse: greater | 8 × 3, float64 | 363.9 | 67.3 | 5.41× faster |
| Output reuse: less | 8 × 3, float64 | 364.5 | 67.4 | 5.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 363.5 | 67.2 | 5.41× faster |
| Output reuse: equal | 8 × 3, float64 | 363.6 | 67.2 | 5.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 364.2 | 67.3 | 5.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,033.3 | 6,100.0 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| nonzero | 1,024 elements | 2,385.5 | 439.5 | 5.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 362.7 | 66.8 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,453.5 | 267.3 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 666.2 | 122.1 | 5.46× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 437.5 | 80.1 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 541.5 | 5.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,466.1 | 267.5 | 5.48× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 555.5 | 101.1 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 292.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,227.9 | 767.6 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,227.5 | 767.3 | 5.51× faster |
| meshgrid | two 3-element vectors | 5,836.8 | 1,057.8 | 5.52× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 438.2 | 79.4 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.5 | 459.0 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,386.7 | 972.7 | 5.54× faster |
| random.randint | 1,024 elements | 8,497.3 | 1,534.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 458.0 | 5.55× faster |
| amax | 1,024 elements | 912.7 | 164.4 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,041.6 | 366.7 | 5.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,407.3 | 968.6 | 5.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,806.3 | 502.1 | 5.59× faster |
| ravel multi index | 1,024 elements | 3,633.9 | 649.6 | 5.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,562.5 | 458.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,583.7 | 283.0 | 5.60× faster |
| amin | 1,024 elements | 917.8 | 163.8 | 5.60× faster |
| argwhere | 1,024 elements | 3,750.7 | 669.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 459.0 | 5.63× faster |
| broadcast to | 3 elements | 1,412.5 | 250.8 | 5.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,645.5 | 292.0 | 5.64× faster |
| interp.unordered | 1,024 elements | 52,937.4 | 9,385.7 | 5.64× faster |
| broadcast to | 1,024 elements | 1,419.0 | 251.2 | 5.65× faster |
| zeros like: dtype=bool | 512 elements | 754.1 | 133.3 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.2 | 395.8 | 5.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,704.2 | 650.0 | 5.70× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 125.0 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 125.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.5 | 584.6 | 5.74× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 83.5 | 5.74× faster |
| Array method: any | 1,024 elements | 1,130.2 | 196.6 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,686.1 | 814.7 | 5.75× faster |
| linspace: dtype=float64 | 512 samples | 2,995.8 | 520.8 | 5.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 687.5 | 5.76× faster |
| Output reuse: stack | 512 × 3, float64 | 6,071.6 | 1,052.5 | 5.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,245.9 | 562.5 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,834.0 | 5.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,647.9 | 285.5 | 5.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 287.5 | 5.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,174.0 | 547.9 | 5.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 459.0 | 5.81× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 329.4 | 56.6 | 5.82× faster |
| tile | 1,024 elements | 1,888.1 | 324.4 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 458.0 | 5.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 283.4 | 5.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 458.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 329.4 | 56.3 | 5.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,329.6 | 226.9 | 5.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 333.0 | 5.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 459.0 | 5.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,795.8 | 304.1 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 458.0 | 5.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,195.3 | 202.1 | 5.91× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.0 | 250.0 | 5.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 715.3 | 120.8 | 5.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,209.8 | 204.1 | 5.93× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,871.1 | 9,763.0 | 5.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 418.3 | 70.5 | 5.93× faster |
| searchsorted | 3 elements | 579.4 | 97.6 | 5.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 418.7 | 70.5 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 437.5 | 73.6 | 5.94× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 418.4 | 70.2 | 5.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,006.3 | 1,175.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 6,584.9 | 1,103.1 | 5.97× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 437.5 | 73.2 | 5.98× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,112.9 | 12,222.4 | 5.98× faster |
| array split | 1,024 elements | 3,547.5 | 592.7 | 5.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 993.6 | 166.0 | 5.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 994.0 | 166.0 | 5.99× faster |
| split | 1,024 elements | 3,884.1 | 648.6 | 5.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 229.5 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 437.2 | 72.9 | 6.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,675.0 | 279.2 | 6.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 158.3 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,329.1 | 221.0 | 6.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.0 | 6.02× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,194.2 | 197.9 | 6.03× faster |
| rad2deg | 1,024 elements | 1,273.4 | 210.1 | 6.06× faster |
| degrees | 1,024 elements | 1,272.8 | 210.0 | 6.06× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 428.1 | 70.6 | 6.06× faster |
| deg2rad | 1,024 elements | 1,274.6 | 210.2 | 6.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.9 | 71.9 | 6.08× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,675.3 | 2,248.9 | 6.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 250.0 | 6.08× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 428.1 | 70.3 | 6.09× faster |
| expand dims | 3 elements | 928.3 | 152.4 | 6.09× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 446.5 | 73.1 | 6.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 208.0 | 6.11× faster |
| radians | 1,024 elements | 1,273.6 | 208.5 | 6.11× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 712.7 | 116.6 | 6.11× faster |
| expand dims | 1,024 elements | 928.6 | 151.9 | 6.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 500.0 | 6.13× faster |
| isneginf | 1,024 elements | 1,162.2 | 189.7 | 6.13× faster |
| take | 3 elements | 595.2 | 97.1 | 6.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 312.5 | 6.13× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,021.8 | 4,718.7 | 6.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,374.0 | 385.8 | 6.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.5 | 375.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,458.5 | 236.3 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,406.2 | 389.6 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,308.6 | 211.3 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,039.1 | 973.0 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,040.4 | 973.0 | 6.21× faster |
| inner | 3 elements | 477.4 | 76.9 | 6.21× faster |
| argmax | 3 elements | 609.7 | 98.2 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 895.8 | 144.2 | 6.21× faster |
| around | 3 elements | 611.6 | 98.4 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,333.0 | 375.0 | 6.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 334.0 | 6.24× faster |
| operator.matmul | 3 elements | 521.2 | 83.5 | 6.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 459.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 625.0 | 6.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,217.4 | 194.2 | 6.27× faster |
| Array method: mean | 3 elements | 1,197.5 | 190.4 | 6.29× faster |
| hstack | 3 elements | 828.1 | 131.5 | 6.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,772.3 | 440.2 | 6.30× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.6 | 50.8 | 6.33× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,998.0 | 1,579.2 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,338.2 | 685.1 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 250.0 | 6.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 418.0 | 65.8 | 6.35× faster |
| Output reuse: right shift | 8 × 3, int64 | 418.0 | 65.8 | 6.35× faster |
| argmin | 3 elements | 615.5 | 96.8 | 6.36× faster |
| array split | 3 elements | 3,087.7 | 485.6 | 6.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 333.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 209.0 | 6.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.2 | 329.2 | 6.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| split | 3 elements | 3,443.3 | 535.8 | 6.43× faster |
| linspace: dtype=int64 | 512 samples | 3,752.0 | 583.4 | 6.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 835.6 | 129.2 | 6.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 836.3 | 129.2 | 6.47× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,187.5 | 337.5 | 6.48× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,066.7 | 473.0 | 6.48× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.5 | 168.1 | 6.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 853.5 | 131.5 | 6.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,489.2 | 536.8 | 6.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,486.3 | 536.0 | 6.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 459.0 | 6.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,097.5 | 472.3 | 6.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,775.0 | 1,185.4 | 6.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,203.6 | 182.1 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 362.6 | 54.6 | 6.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,907.7 | 738.9 | 6.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,214.6 | 783.4 | 6.66× faster |
| dot | 3 elements | 363.8 | 54.5 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 876.8 | 131.2 | 6.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,629.5 | 1,290.9 | 6.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,141.8 | 469.2 | 6.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,152.1 | 320.8 | 6.71× faster |
| 2D vector dot product | pre-existing rows | 362.4 | 53.9 | 6.72× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,553.7 | 229.8 | 6.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,510.4 | 370.8 | 6.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 811.2 | 119.8 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,554.3 | 229.0 | 6.79× faster |
| diagflat | 32 elements | 2,568.7 | 378.2 | 6.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,541.0 | 667.0 | 6.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,542.3 | 667.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,152.8 | 462.6 | 6.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 834.6 | 122.4 | 6.82× faster |
| mean | 1,024 elements | 1,587.6 | 231.6 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| ones | 3 elements | 539.1 | 78.4 | 6.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 375.0 | 6.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 375.0 | 6.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 667.0 | 6.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,063.7 | 729.0 | 6.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,070.1 | 728.6 | 6.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 645.5 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.8 | 245.8 | 6.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,097.2 | 156.9 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 291.0 | 7.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,198.9 | 738.8 | 7.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,223.8 | 740.4 | 7.06× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 629.1 | 7.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 209.0 | 7.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,771.0 | 250.0 | 7.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 834.0 | 7.09× faster |
| Arguments: unique options | 512 elements | 20,316.7 | 2,860.4 | 7.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 187.5 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 416.0 | 7.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,715.1 | 240.5 | 7.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 250.0 | 7.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,479.5 | 625.0 | 7.17× faster |
| fabs | 1,024 elements | 1,294.7 | 180.6 | 7.17× faster |
| unique: return index | 8 elements | 2,600.0 | 362.5 | 7.17× faster |
| round | 3 elements | 599.7 | 83.5 | 7.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| ones like | 3 elements | 717.7 | 99.5 | 7.21× faster |
| isclose | 1,024 elements | 9,673.4 | 1,336.5 | 7.24× faster |
| Output reuse: all | 512 × 3, float64 | 4,422.2 | 609.9 | 7.25× faster |
| 3D vector squared length | pre-existing rows | 385.2 | 53.0 | 7.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,104.3 | 151.6 | 7.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.1 | 54.7 | 7.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 208.0 | 7.31× faster |
| linspace: dtype=bool | 512 samples | 3,381.2 | 462.5 | 7.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,303.6 | 587.4 | 7.33× faster |
| squared length | 3 elements | 388.7 | 52.9 | 7.35× faster |
| 2D vector squared length | pre-existing rows | 386.4 | 52.3 | 7.39× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.8 | 54.0 | 7.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,104.0 | 417.0 | 7.44× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.6 | 48.8 | 7.47× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 167.0 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 417.0 | 7.49× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 170,974.9 | 22,795.5 | 7.50× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 398.0 | 7.54× faster |
| allclose | 1,024 elements | 10,740.9 | 1,423.9 | 7.54× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,144.7 | 151.6 | 7.55× faster |
| unique: return index | 512 elements | 13,620.8 | 1,800.0 | 7.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,018.7 | 1,579.1 | 7.61× faster |
| outer | 3 elements | 1,086.4 | 142.6 | 7.62× faster |
| argmin | 1,024 elements | 1,304.2 | 170.9 | 7.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.5 | 458.3 | 7.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 250.0 | 7.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 563.3 | 73.3 | 7.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,154.2 | 149.7 | 7.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 375.0 | 7.72× faster |
| linspace: dtype=float64 | 8 samples | 2,608.3 | 337.5 | 7.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,829.5 | 876.6 | 7.79× faster |
| cumsum | 3 elements | 863.0 | 110.5 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 416.0 | 7.81× faster |
| isposinf | 1,024 elements | 1,482.0 | 189.5 | 7.82× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 570,420.4 | 72,930.3 | 7.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 250.0 | 7.83× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,619.5 | 4,288.3 | 7.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 542.0 | 7.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 375.0 | 7.89× faster |
| Arguments: interp period | 8 elements | 5,363.8 | 678.9 | 7.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,979.0 | 250.0 | 7.92× faster |
| random.uniform | 3 elements | 1,093.9 | 137.9 | 7.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,510.3 | 441.4 | 7.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| Output reuse: amax | 8 × 3, float64 | 1,187.8 | 148.5 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 187.5 | 8.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,037.5 | 2,629.2 | 8.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,472.8 | 183.9 | 8.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 208.0 | 8.01× faster |
| Output reuse: round | 8 × 3, float64 | 569.7 | 71.1 | 8.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,083.9 | 135.1 | 8.02× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 375.0 | 8.05× faster |
| take | 1,024 elements | 2,902.7 | 358.6 | 8.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,812.0 | 1,458.0 | 8.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,099.7 | 258.7 | 8.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,470.8 | 304.2 | 8.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,443.7 | 300.0 | 8.15× faster |
| 3D vector squared distance | pre-existing rows | 628.9 | 77.2 | 8.15× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,674.3 | 204.7 | 8.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.2 | 150.0 | 8.19× faster |
| squared distance | 3 elements | 626.1 | 76.4 | 8.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 333.0 | 8.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,800.0 | 341.6 | 8.20× faster |
| linspace: retstep=True | 512 samples | 2,837.5 | 345.8 | 8.21× faster |
| outer | 1,024 elements | 8,737.5 | 1,064.4 | 8.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 167.0 | 8.23× faster |
| indices | 2 × 2 | 1,506.9 | 183.0 | 8.23× faster |
| var | 1,024 elements | 5,167.2 | 626.1 | 8.25× faster |
| std | 1,024 elements | 5,405.3 | 654.2 | 8.26× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,530.1 | 668.9 | 8.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 417.0 | 8.29× faster |
| isneginf | 3 elements | 811.4 | 97.8 | 8.30× faster |
| linspace: endpoint=False | 512 samples | 2,645.9 | 318.8 | 8.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 500.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,889.2 | 1,786.3 | 8.34× faster |
| zeros like | 3 elements | 633.5 | 75.7 | 8.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 417.0 | 8.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.5 | 8.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,429.1 | 645.8 | 8.41× faster |
| cumprod | 3 elements | 801.8 | 95.0 | 8.44× faster |
| linspace: dtype=bool | 8 samples | 2,762.5 | 325.0 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 626.0 | 73.6 | 8.51× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.2 | 8.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,716.6 | 200.7 | 8.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 375.0 | 8.55× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 303,552.2 | 35,381.8 | 8.58× faster |
| Output reuse: amin | 8 × 3, float64 | 1,180.3 | 135.2 | 8.73× faster |
| linspace: retstep=True | 8 samples | 2,437.5 | 279.2 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| diagflat | 3 elements | 2,276.8 | 260.7 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 167.0 | 8.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 167.0 | 8.74× faster |
| Arguments: index memoryview | 8 × 3, float64 | 958.3 | 109.5 | 8.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,667.0 | 1,333.0 | 8.75× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 403.9 | 46.0 | 8.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,118.5 | 127.2 | 8.79× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.0 | 8.81× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,165.5 | 1,491.8 | 8.83× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 404.2 | 45.8 | 8.83× faster |
| linspace: endpoint=False | 8 samples | 2,258.4 | 254.1 | 8.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,118.1 | 125.4 | 8.92× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 808.5 | 90.6 | 8.92× faster |
| ptp | 3 elements | 1,340.0 | 149.3 | 8.98× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,033.8 | 115.1 | 8.98× faster |
| Output reuse: any | 512 × 3, float64 | 4,107.3 | 456.7 | 8.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 208.0 | 9.01× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.6 | 616.7 | 9.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 209.0 | 9.07× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,137.8 | 235.4 | 9.08× faster |
| interp.periodic | 3 elements | 5,323.4 | 585.4 | 9.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,150.1 | 2,210.5 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 666.0 | 9.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,146.0 | 666.0 | 9.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 334.0 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.0 | 667.0 | 9.24× faster |
| prod | 3 elements | 855.5 | 92.5 | 9.25× faster |
| 3D vector distance | pre-existing rows | 951.9 | 102.5 | 9.29× faster |
| distance | 3 elements | 955.2 | 102.4 | 9.33× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,309.2 | 140.2 | 9.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 885.9 | 94.6 | 9.36× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 130,667.8 | 13,905.4 | 9.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,096.9 | 116.7 | 9.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 292.0 | 9.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,162.5 | 229.1 | 9.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,901.7 | 307.0 | 9.45× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,175.2 | 124.3 | 9.45× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,319.1 | 139.2 | 9.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,104.6 | 116.4 | 9.49× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,177.1 | 229.2 | 9.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.5 | 437.5 | 9.52× faster |
| any | 3 elements | 1,099.1 | 115.4 | 9.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,451.7 | 151.7 | 9.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,375.0 | 666.0 | 9.57× faster |
| linspace | 1,024 elements | 2,957.6 | 308.4 | 9.59× faster |
| Array method: all | 3 elements | 637.2 | 66.2 | 9.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 889.7 | 92.3 | 9.64× faster |
| 2D vector distance | pre-existing rows | 952.5 | 98.8 | 9.64× faster |
| nansum | 1,024 elements, finite/NaN | 4,179.0 | 433.2 | 9.65× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,533.8 | 158.3 | 9.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 666.0 | 9.70× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,060.4 | 312.5 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,375.0 | 645.5 | 9.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,563.1 | 157.7 | 9.91× faster |
| Output reuse: take | 512 × 3, float64 | 3,851.7 | 387.3 | 9.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 167.0 | 9.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 417.0 | 9.99× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 98,430.5 | 9,842.1 | 10.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 879.9 | 87.5 | 10.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,563.7 | 154.7 | 10.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,598.1 | 158.0 | 10.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,165.1 | 114.9 | 10.14× faster |
| Output reuse: take | 8 × 3, float64 | 980.6 | 96.6 | 10.15× faster |
| clip | 3 elements | 1,169.1 | 115.1 | 10.16× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 12,240.7 | 1,195.0 | 10.24× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,577.7 | 153.0 | 10.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,770.8 | 1,233.3 | 10.35× faster |
| isposinf | 3 elements | 1,033.9 | 97.3 | 10.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,531.2 | 1,179.1 | 10.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,508.3 | 1,170.9 | 10.68× faster |
| roll | 1,024 elements | 3,498.9 | 325.9 | 10.74× faster |
| linalg.norm | 3 elements | 673.7 | 61.7 | 10.92× faster |
| 3D vector length (norm) | pre-existing rows | 674.6 | 61.7 | 10.93× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,597.8 | 145.7 | 10.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,663.9 | 151.7 | 10.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,670.7 | 151.7 | 11.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,302.1 | 658.3 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 673.7 | 60.7 | 11.10× faster |
| sum | 3 elements | 861.1 | 77.5 | 11.11× faster |
| amax | 3 elements | 831.2 | 74.8 | 11.11× faster |
| squared length | 16,384 values, stepped bool | 5,451.1 | 488.7 | 11.15× faster |
| amin | 3 elements | 826.7 | 74.1 | 11.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,334.0 | 208.0 | 11.22× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,024.3 | 90.6 | 11.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,708.5 | 500.0 | 11.42× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,320.3 | 4,274.6 | 11.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.5 | 500.0 | 11.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,574.5 | 135.9 | 11.59× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,731.7 | 407.5 | 11.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 500.0 | 11.67× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,236.6 | 105.0 | 11.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,020.6 | 86.0 | 11.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,806.3 | 1,241.6 | 11.93× faster |
| random.randint | 3 elements | 2,247.0 | 187.7 | 11.97× faster |
| interp | 1,024 elements | 4,955.7 | 405.6 | 12.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 500.0 | 12.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.8 | 120.9 | 12.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,187.5 | 500.0 | 12.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,208.0 | 500.0 | 12.42× faster |
| mean | 3 elements | 1,389.6 | 110.7 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 459.0 | 12.66× faster |
| any | 1,024 elements | 1,488.9 | 117.1 | 12.71× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,923.8 | 150.8 | 12.76× faster |
| linalg.det | 3 × 3 | 1,408.9 | 110.4 | 12.76× faster |
| determinant | 3 × 3 | 1,415.7 | 110.4 | 12.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 250.0 | 13.00× faster |
| Output reuse: mean | 8 × 3, float64 | 1,989.3 | 152.8 | 13.02× faster |
| all | 3 elements | 1,063.6 | 81.2 | 13.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,156.1 | 87.5 | 13.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 250.0 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,145.5 | 459.0 | 13.39× faster |
| Output reuse: isneginf | 8 × 3, float64 | 764.8 | 57.0 | 13.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,687.5 | 2,285.4 | 13.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,230.1 | 166.0 | 13.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,230.5 | 166.0 | 13.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,858.4 | 137.5 | 13.52× faster |
| sum | 16,384 values, packed bool | 4,728.3 | 348.4 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,658.3 | 2,258.3 | 13.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,745.3 | 128.1 | 13.62× faster |
| unique: return counts | 8 elements | 4,370.8 | 320.8 | 13.62× faster |
| sum | 128 values, packed bool | 1,259.9 | 91.5 | 13.77× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,453.2 | 105.2 | 13.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 250.0 | 13.84× faster |
| argwhere | 3 elements | 1,258.7 | 90.7 | 13.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,410.5 | 100.4 | 14.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 229.5 | 14.16× faster |
| tile | 3 elements | 1,633.9 | 115.3 | 14.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,959.0 | 208.0 | 14.23× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 60,919.5 | 4,277.3 | 14.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,577.1 | 531.2 | 14.26× faster |
| linspace | 3 elements | 2,295.2 | 158.7 | 14.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 375.0 | 14.50× faster |
| normalize | 3 elements | 1,074.8 | 74.1 | 14.50× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,640.6 | 181.9 | 14.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 209.0 | 14.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,458.0 | 375.0 | 14.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,103.4 | 144.0 | 14.61× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,019.6 | 138.0 | 14.63× faster |
| roll | 3 elements | 3,330.2 | 226.7 | 14.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,695.8 | 2,287.5 | 14.73× faster |
| 3D vector normalization | pre-existing rows | 1,105.3 | 74.7 | 14.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,470.9 | 1,829.1 | 15.02× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,541.7 | 1,833.4 | 15.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,025.0 | 2,260.4 | 15.05× faster |
| 2D vector normalization | pre-existing rows | 1,104.0 | 73.3 | 15.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 209.0 | 15.15× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,793.8 | 1,808.3 | 15.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,729.2 | 437.5 | 15.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,770.5 | 375.0 | 15.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,908.3 | 1,804.2 | 15.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,320.3 | 148.8 | 15.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.5 | 354.5 | 15.98× faster |
| Output reuse: var | 8 × 3, float64 | 4,947.5 | 304.5 | 16.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,831.6 | 418.1 | 16.34× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,488.2 | 152.0 | 16.37× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,684.0 | 767.2 | 16.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 208.0 | 16.62× faster |
| Arguments: unique options | 8 elements | 7,378.3 | 443.2 | 16.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,785.0 | 1,662.9 | 16.71× faster |
| Arguments: unique equal nan | 8 elements | 4,283.3 | 255.1 | 16.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,277.1 | 1,564.5 | 16.80× faster |
| random.seed | seed value | 1,520.4 | 90.5 | 16.80× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,325.0 | 1,566.7 | 16.80× faster |
| nanmax | 3 elements, finite/NaN | 1,534.5 | 91.2 | 16.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,111.1 | 302.0 | 16.92× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.5 | 292.0 | 16.98× faster |
| nanmin | 3 elements, finite/NaN | 1,527.0 | 89.3 | 17.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 292.0 | 17.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 989.0 | 57.3 | 17.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,668.7 | 1,537.5 | 17.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,250.2 | 300.4 | 17.48× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,004.2 | 1,514.6 | 17.83× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,094.6 | 617.5 | 17.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.0 | 292.0 | 18.69× faster |
| Arguments: var correction | 8 × 3, float64 | 5,061.2 | 269.3 | 18.79× faster |
| Array protocol: contains | 3 int64 elements | 971.2 | 50.8 | 19.12× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,645.5 | 292.0 | 19.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,993.9 | 258.2 | 19.34× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,475.0 | 687.5 | 19.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,886.1 | 147.1 | 19.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,408.9 | 264.6 | 20.44× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,414.1 | 502.5 | 20.72× faster |
| unique: return counts | 512 elements | 7,477.1 | 350.0 | 21.36× faster |
| Arguments: std correction | 8 × 3, float64 | 5,368.5 | 242.5 | 22.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,272.9 | 102.5 | 22.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,301.5 | 238.5 | 22.23× faster |
| unique | 3 elements | 3,583.0 | 152.8 | 23.45× faster |
| nansum | 3 elements, finite/NaN | 2,148.8 | 91.5 | 23.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,529.9 | 147.1 | 24.00× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,149.4 | 159.5 | 26.02× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,156.7 | 150.5 | 27.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 176,477.0 | 6,308.3 | 27.98× faster |
| unique | 1,024 elements | 13,585.8 | 483.9 | 28.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,913.6 | 1,328.4 | 28.54× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,471.1 | 359.1 | 29.16× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,941.7 | 587.5 | 30.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,612.3 | 505.2 | 30.90× faster |
| unique: axis=0, return index | 8 × 2 | 12,993.7 | 412.5 | 31.50× faster |
| unique: axis=0, return counts | 512 × 2 | 128,943.7 | 3,925.0 | 32.85× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,145.0 | 840.8 | 33.47× faster |
| unique: axis=0, return counts | 8 × 2 | 14,664.6 | 420.9 | 34.84× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,508.4 | 4,108.4 | 35.42× faster |
| std | 3 elements | 4,654.3 | 122.9 | 37.87× faster |
| isclose | 3 elements | 7,471.2 | 192.8 | 38.75× faster |
| unique: axis=0, return index | 512 × 2 | 138,312.5 | 3,406.2 | 40.61× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 60,635.6 | 1,383.6 | 43.82× faster |
| var | 3 elements | 4,443.3 | 95.6 | 46.48× faster |
| allclose | 3 elements | 8,388.3 | 122.7 | 68.36× faster |
| cross | 3 elements | 9,534.6 | 79.4 | 120.08× faster |
| 3D vector cross product | pre-existing rows | 9,564.5 | 79.4 | 120.46× faster |
| Array protocol: repr | 3 int64 elements | 9,924.4 | 80.9 | 122.67× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,322.3 | 131.9 | 191.98× faster |
| coplanar | 4 points | 11,796.8 | 49.7 | 237.36× faster |
| coplanar | 1,024 points | 709,203.3 | 1,081.8 | 655.58× faster |
| get vector math | Python setting | — | 47.1 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 853.9 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
