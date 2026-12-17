# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-16 17:33 MST on **imac.local**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2103/2125**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.09× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 357.9 | 459.8 | 1.28× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,562.1 | 6,546.5 | 1.18× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,566.9 | 6,502.1 | 1.17× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 375.4 | 430.6 | 1.15× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 395.6 | 434.6 | 1.10× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 401.7 | 430.0 | 1.07× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,713.1 | 8,925.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 300.0 | 306.3 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 37.3 | 38.0 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.2 | 2,801.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.6 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.8 | 60.8 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,886.2 | 9,003.5 | 1.01× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,567.3 | 5,638.1 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,705.6 | 8,777.7 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,877.5 | 8,949.8 | 1.01× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 6,070.0 | 6,108.3 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,076.9 | 6,115.2 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,983.3 | 1.00× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,949.6 | 5,963.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 59.8 | 59.8 | same speed |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,074.0 | 6,065.2 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,960.0 | 10,930.6 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 11,875.0 | 11,837.5 | 1.00× faster |
| asarray | 1,024 elements | 60.2 | 59.8 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,041.6 | 9,970.8 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,130.4 | 6,062.5 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,855.8 | 8,682.7 | 1.02× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,871.0 | 8,695.8 | 1.02× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,857.7 | 8,671.5 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,882.9 | 8,676.5 | 1.02× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,291.3 | 2,229.8 | 1.03× faster |
| Array method: tolist | 3 elements | 110.6 | 107.1 | 1.03× faster |
| Array method: reshape | 1,024 elements | 143.5 | 138.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.3 | 205.2 | 1.04× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,537.1 | 3,377.5 | 1.05× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 331.5 | 310.8 | 1.07× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 333.8 | 312.9 | 1.07× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 335.2 | 311.3 | 1.08× faster |
| Column-major output: square | 16 × 8, float64, transposed | 332.7 | 308.5 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 204.3 | 187.7 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 459.0 | 1.09× faster |
| Array method: tolist | 1,024 elements | 12,070.4 | 10,908.7 | 1.11× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 333.1 | 300.6 | 1.11× faster |
| Array method: tobytes | 3 elements | 82.3 | 74.2 | 1.11× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 332.1 | 297.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,816.2 | 45,874.6 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,197.3 | 58,253.3 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,820.2 | 51,458.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,241.7 | 37,784.6 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,229.9 | 1,035.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 89.6 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 408.3 | 337.5 | 1.21× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,373.3 | 1,128.3 | 1.22× faster |
| Array method: transpose | 1,024 elements | 155.8 | 127.7 | 1.22× faster |
| Array method: reshape | 3 elements | 143.4 | 117.5 | 1.22× faster |
| Array method: transpose | 3 elements | 156.5 | 128.1 | 1.22× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,519.8 | 4,488.7 | 1.23× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,552.3 | 4,496.9 | 1.23× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,516.5 | 7,687.9 | 1.24× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,734.0 | 8,562.9 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,183.3 | 4,925.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 91.6 | 1.27× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.6 | 8,325.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,629.2 | 5,152.1 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.6 | 131.2 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 916.5 | 708.0 | 1.29× faster |
| arcsinh | 1,024 elements | 7,263.5 | 5,586.7 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,667.0 | 16,625.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 130.6 | 100.0 | 1.31× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,434.6 | 1,831.9 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,895.5 | 16,458.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 566.7 | 1.34× faster |
| Array method: ravel | 3 elements | 97.5 | 72.7 | 1.34× faster |
| Array method: ravel | 1,024 elements | 97.5 | 72.7 | 1.34× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,064.8 | 7,435.2 | 1.35× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,068.7 | 7,432.5 | 1.35× faster |
| zeros | 1,024 elements | 236.2 | 173.3 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,447.2 | 1,057.2 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,283.4 | 11,116.7 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,320.8 | 11,093.7 | 1.38× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 12,860.6 | 9,272.5 | 1.39× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,257.1 | 1,615.4 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,291.0 | 5,208.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,627.1 | 11,156.2 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 61.9 | 1.41× faster |
| float64 | scalar 1,024 | 87.3 | 61.9 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 220.8 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 216.7 | 1.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 318.7 | 220.8 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,024.7 | 1,387.3 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,459.0 | 5,083.0 | 1.47× faster |
| Output reuse: arctan | 8 × 3, float64 | 325.0 | 220.9 | 1.47× faster |
| Output reuse: expm1 | 8 × 3, float64 | 308.3 | 208.3 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,667.0 | 1,125.0 | 1.48× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,831.7 | 3,248.1 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 334.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 750.0 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 306.3 | 204.1 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 551.2 | 366.2 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 4,916.0 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.8 | 212.5 | 1.51× faster |
| iterable | 1,024 elements | 96.9 | 64.0 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 225.0 | 1.52× faster |
| nvarray | 1,024 elements | 241.0 | 158.4 | 1.52× faster |
| sqrt | 1,024 elements | 587.2 | 384.6 | 1.53× faster |
| iterable | 3 elements | 97.1 | 63.5 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 306.3 | 200.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,667.0 | 1,084.0 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.4 | 216.7 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,329.1 | 854.2 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 6,000.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 318.8 | 202.0 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 1,900.1 | 1,197.9 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,604.5 | 4,792.0 | 1.59× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 677.1 | 426.0 | 1.59× faster |
| maximum | 1,024 elements | 494.5 | 310.6 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,154.2 | 720.8 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,937.5 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.9 | 2,350.0 | 1.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 765.4 | 476.5 | 1.61× faster |
| empty | 1,024 elements | 146.3 | 90.4 | 1.62× faster |
| minimum | 1,024 elements | 495.8 | 305.4 | 1.62× faster |
| log | 1,024 elements | 3,247.3 | 2,000.2 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,208.5 | 5,666.5 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 266.7 | 1.64× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 336.5 | 204.2 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.4 | 1.66× faster |
| empty | 3 elements | 118.2 | 71.2 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 625.0 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,841.7 | 1.67× faster |
| array | 3 elements | 218.6 | 130.2 | 1.68× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 362.3 | 215.6 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,700.0 | 2,191.7 | 1.69× faster |
| Column-major output: add | 16 × 8, float64, transposed | 357.3 | 211.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 334.5 | 197.3 | 1.70× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 356.5 | 210.2 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| ndim | 3 elements | 120.2 | 70.6 | 1.70× faster |
| ndim | 1,024 elements | 120.6 | 70.8 | 1.70× faster |
| log2 | 1,024 elements | 3,302.1 | 1,937.5 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 336.1 | 195.9 | 1.72× faster |
| zeros | 3 elements | 128.9 | 75.1 | 1.72× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,584.2 | 6,739.8 | 1.72× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,580.6 | 6,734.6 | 1.72× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,590.0 | 6,737.7 | 1.72× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,587.7 | 6,732.9 | 1.72× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,592.9 | 6,735.4 | 1.72× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,587.9 | 6,730.6 | 1.72× faster |
| nvarray | 3 elements | 127.1 | 73.6 | 1.73× faster |
| Output reuse: radians | 8 × 3, float64 | 266.6 | 154.1 | 1.73× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,089.2 | 6,405.8 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 8,958.0 | 5,166.5 | 1.73× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 334.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 334.0 | 1.75× faster |
| trunc | 3 elements | 236.7 | 135.2 | 1.75× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 252.1 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,458.0 | 2,542.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| frombuffer.writable | 3 elements | 140.6 | 80.0 | 1.76× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,287.5 | 3,005.4 | 1.76× faster |
| isinf | 1,024 elements | 392.7 | 222.9 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 80.0 | 1.77× faster |
| isnan | 1,024 elements | 391.9 | 221.5 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,009.9 | 1,700.4 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,937.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,542.0 | 1.77× faster |
| sqrt out | 512 elements | 450.0 | 254.2 | 1.77× faster |
| multiply | 1,024 elements | 451.4 | 254.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 150.0 | 1.78× faster |
| Output reuse: invert | 512 × 3, int64 | 431.3 | 241.6 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,167.0 | 1.79× faster |
| log10 | 1,024 elements | 3,574.2 | 2,000.4 | 1.79× faster |
| add | 1,024 elements | 455.2 | 254.7 | 1.79× faster |
| concatenate | 1,024 elements | 693.1 | 387.5 | 1.79× faster |
| cos | 1,024 elements | 2,849.5 | 1,590.3 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,167.0 | 5,667.0 | 1.79× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 357.1 | 199.0 | 1.79× faster |
| Column-major output: add | 16 × 8, int64, transposed | 357.5 | 199.2 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 245.8 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 445.9 | 248.1 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,569.0 | 13,655.8 | 1.80× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 357.7 | 198.7 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 377.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 570.8 | 316.7 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,208.0 | 5,104.5 | 1.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 5,125.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,187.5 | 1,209.0 | 1.81× faster |
| subtract | 1,024 elements | 453.9 | 250.1 | 1.81× faster |
| logical not | 1,024 elements | 622.9 | 343.1 | 1.82× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 9,916.5 | 5,458.5 | 1.82× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 362.5 | 199.2 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,767.5 | 1,509.8 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,168.8 | 12,078.7 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.6 | 320.8 | 1.84× faster |
| remainder | 3 elements | 261.0 | 141.2 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 292.0 | 1.85× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 365.6 | 197.1 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,167.0 | 1.86× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.0 | 196.7 | 1.86× faster |
| Array method: copy | 3 elements | 169.2 | 90.9 | 1.86× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 365.6 | 196.2 | 1.86× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,042.0 | 6,458.0 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 435.5 | 233.4 | 1.87× faster |
| Output reuse: rint | 512 × 3, float64 | 435.5 | 233.3 | 1.87× faster |
| Column-major output: less | 16 × 8, float64, transposed | 366.5 | 196.2 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,437.5 | 2,375.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,437.5 | 2,375.0 | 1.87× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.8 | 195.2 | 1.87× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 366.7 | 195.4 | 1.88× faster |
| divide | 1,024 elements | 482.0 | 255.4 | 1.89× faster |
| true divide | 1,024 elements | 483.0 | 255.5 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,166.5 | 5,375.0 | 1.89× faster |
| Array method: flatten | 3 elements | 172.2 | 91.0 | 1.89× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 233.3 | 1.89× faster |
| bitwise or | 1,024 elements | 438.3 | 231.4 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| bitwise and | 1,024 elements | 440.2 | 231.5 | 1.90× faster |
| mod | 3 elements | 267.1 | 140.4 | 1.90× faster |
| trunc | 1,024 elements | 407.3 | 213.7 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 429.2 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 429.2 | 1.91× faster |
| right shift | 1,024 elements | 494.7 | 258.1 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.6 | 240.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,104.5 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,352.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| sinh | 1,024 elements | 3,497.5 | 1,806.3 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 721.9 | 372.7 | 1.94× faster |
| fromiter | 3 elements | 353.3 | 182.3 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,458.0 | 4,875.0 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 558.3 | 287.5 | 1.94× faster |
| size | 3 elements | 145.0 | 74.6 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 533.4 | 1.95× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 729.5 | 375.0 | 1.95× faster |
| left shift | 1,024 elements | 464.1 | 238.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 452.1 | 231.4 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.3 | 2,408.3 | 1.95× faster |
| size | 1,024 elements | 145.2 | 74.2 | 1.96× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 189.5 | 1.96× faster |
| empty like | 3 elements | 181.9 | 92.7 | 1.96× faster |
| sin out | 8 elements | 262.5 | 133.4 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| arcsinh | 3 elements | 252.1 | 127.7 | 1.97× faster |
| operator.right shift | 1,024 elements | 506.3 | 256.2 | 1.98× faster |
| expm1 | 1,024 elements | 3,252.7 | 1,645.6 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 568.8 | 287.5 | 1.98× faster |
| Arguments: fromiter count | 8 Python integers | 433.3 | 218.8 | 1.98× faster |
| fabs | 3 elements | 234.6 | 118.3 | 1.98× faster |
| arccos | 1,024 elements | 4,169.5 | 2,097.0 | 1.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.5 | 424.6 | 1.99× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,625.0 | 5,833.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 916.0 | 459.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 479.5 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,227.0 | 3,116.7 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 395.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.4 | 154.2 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 416.5 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| square | 1,024 elements | 405.6 | 202.3 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,604.0 | 6,250.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,352.1 | 2,154.1 | 2.02× faster |
| copy | 1,024 elements | 442.7 | 218.5 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 158.3 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.1 | 364.2 | 2.03× faster |
| operator.left shift | 1,024 elements | 480.6 | 236.6 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.4 | 228.8 | 2.03× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,175.6 | 4,997.9 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.5 | 228.5 | 2.04× faster |
| arcsin | 3 elements | 240.6 | 118.1 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 204.2 | 2.04× faster |
| operator.xor | 1,024 elements | 470.8 | 230.4 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 431.9 | 211.2 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,609.6 | 786.7 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 533.3 | 260.4 | 2.05× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 829.4 | 404.6 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 512.5 | 250.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 433.6 | 211.1 | 2.05× faster |
| integer less equal | 1,024 elements, int64 | 433.8 | 211.1 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,617.5 | 787.1 | 2.06× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 202.1 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 435.5 | 211.1 | 2.06× faster |
| floor | 1,024 elements | 393.1 | 190.5 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,833.3 | 2,825.0 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 435.9 | 211.0 | 2.07× faster |
| logical xor | 3 elements | 251.8 | 121.8 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 887.5 | 429.1 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,645.9 | 2.07× faster |
| arctan | 1,024 elements | 3,984.0 | 1,922.5 | 2.07× faster |
| sqrt out | 8 elements | 237.5 | 114.6 | 2.07× faster |
| negative | 1,024 elements | 397.0 | 191.5 | 2.07× faster |
| floor divide | 3 elements | 261.4 | 126.0 | 2.07× faster |
| integer add | 1,024 elements, int64 | 445.9 | 214.9 | 2.07× faster |
| power | 1,024 elements | 7,676.5 | 3,699.1 | 2.08× faster |
| pow | 1,024 elements | 7,675.6 | 3,698.0 | 2.08× faster |
| sin out | 512 elements | 1,739.5 | 837.5 | 2.08× faster |
| true divide | 3 elements | 247.1 | 118.8 | 2.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,875.0 | 5,708.0 | 2.08× faster |
| divmod | 1,024 elements | 5,145.7 | 2,465.4 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 441.4 | 211.3 | 2.09× faster |
| Array method: astype | 3 elements | 208.9 | 100.0 | 2.09× faster |
| divide | 3 elements | 244.4 | 116.9 | 2.09× faster |
| abs | 1,024 elements | 398.4 | 190.5 | 2.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,083.5 | 6,250.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| Arguments: transpose axes | 512 × 3, float64 | 322.9 | 154.1 | 2.10× faster |
| radians | 3 elements | 222.8 | 106.1 | 2.10× faster |
| reshape | 1,024 elements | 406.5 | 193.3 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| log1p | 3 elements | 241.5 | 114.6 | 2.11× faster |
| arange | 1,024 elements | 418.1 | 198.4 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 2,823.9 | 1,340.0 | 2.11× faster |
| Arguments: transpose axes | 8 × 3, float64 | 325.0 | 154.2 | 2.11× faster |
| invert | 1,024 elements | 399.2 | 189.3 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 375.0 | 2.11× faster |
| bitwise invert | 1,024 elements | 398.0 | 188.6 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| deg2rad | 3 elements | 224.0 | 106.0 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.1 | 179.2 | 2.12× faster |
| logical or | 3 elements | 254.6 | 120.3 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 714.6 | 337.5 | 2.12× faster |
| arctan2 | 1,024 elements | 6,891.4 | 3,254.1 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 403.7 | 190.4 | 2.12× faster |
| rint | 1,024 elements | 402.7 | 189.8 | 2.12× faster |
| bitwise not | 1,024 elements | 403.0 | 189.4 | 2.13× faster |
| concatenate | 3 elements | 388.3 | 182.1 | 2.13× faster |
| absolute | 1,024 elements | 402.0 | 188.3 | 2.13× faster |
| integer add | 3 elements, int64 | 249.6 | 116.9 | 2.14× faster |
| ceil | 1,024 elements | 398.1 | 186.4 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,209.0 | 2.14× faster |
| integer positive | 1,024 elements, int64 | 405.6 | 189.7 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 292.0 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 448.9 | 209.7 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 597.9 | 279.1 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 448.3 | 209.2 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 407.4 | 189.9 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.9 | 209.1 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 504.8 | 235.1 | 2.15× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 505.4 | 235.0 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,204.2 | 1,950.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.3 | 209.2 | 2.16× faster |
| log2 | 3 elements | 238.7 | 110.4 | 2.16× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,333.0 | 6,166.5 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 270.5 | 125.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,768.7 | 816.7 | 2.17× faster |
| sinh | 3 elements | 240.4 | 111.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,625.0 | 750.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 454.2 | 209.1 | 2.17× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,054.2 | 2.18× faster |
| log10 | 3 elements | 238.5 | 109.4 | 2.18× faster |
| where(condition): 1d | 8 elements | 254.2 | 116.6 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,541.0 | 4,375.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.6 | 209.6 | 2.18× faster |
| Output reuse: remainder | 8 × 3, float64 | 518.8 | 237.5 | 2.18× faster |
| expm1 | 3 elements | 237.7 | 108.8 | 2.18× faster |
| frombuffer | 3 elements | 162.7 | 74.4 | 2.19× faster |
| frombuffer | 1,024 elements | 162.5 | 74.2 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,584.0 | 4,375.0 | 2.19× faster |
| Array method: min | 1,024 elements | 464.2 | 211.6 | 2.19× faster |
| integer abs | 1,024 elements, int64 | 414.4 | 188.8 | 2.19× faster |
| arctan | 3 elements | 241.5 | 110.0 | 2.20× faster |
| Array method: max | 1,024 elements | 463.5 | 211.0 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 275.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,250.0 | 4,208.0 | 2.20× faster |
| fmax | 1,024 elements | 509.2 | 231.5 | 2.20× faster |
| log | 3 elements | 238.3 | 108.3 | 2.20× faster |
| fmin | 1,024 elements | 510.0 | 231.5 | 2.20× faster |
| Output reuse: divmod | 8 × 3, float64 | 808.4 | 366.7 | 2.20× faster |
| log1p | 1,024 elements | 4,582.9 | 2,078.1 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,291.0 | 4,208.0 | 2.21× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 605.8 | 274.2 | 2.21× faster |
| integer operator.add | 1,024 elements, int64 | 465.2 | 210.4 | 2.21× faster |
| exp | 3 elements | 236.5 | 106.9 | 2.21× faster |
| Arguments: index range | 512 × 3, float64 | 17,154.2 | 7,750.0 | 2.21× faster |
| integer multiply | 3 elements, int64 | 253.7 | 114.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.5 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 989.5 | 445.8 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.0 | 750.0 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.3 | 127.5 | 2.22× faster |
| integer subtract | 3 elements, int64 | 252.2 | 113.4 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,292.0 | 2.23× faster |
| empty like | 1,024 elements | 209.2 | 94.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 416.1 | 186.8 | 2.23× faster |
| Arguments: bincount weights | 8 elements | 343.8 | 154.2 | 2.23× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 362.5 | 162.5 | 2.23× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 625.8 | 280.0 | 2.23× faster |
| copysign | 3 elements | 257.5 | 115.2 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 90.2 | 2.24× faster |
| tan | 1,024 elements | 3,557.0 | 1,590.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,776.9 | 1,686.5 | 2.24× faster |
| Output reuse: square | 8 × 3, float64 | 252.1 | 112.5 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 579.1 | 258.4 | 2.24× faster |
| integer floor divide | 1,024 elements, int64 | 1,575.2 | 702.0 | 2.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,125.0 | 941.7 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 254.2 | 112.5 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 423.3 | 187.3 | 2.26× faster |
| operator.floordiv | 1,024 elements | 1,574.2 | 694.1 | 2.27× faster |
| operator.divmod | 3 elements | 609.0 | 267.8 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.2 | 408.3 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 427.0 | 187.5 | 2.28× faster |
| degrees | 3 elements | 224.1 | 98.4 | 2.28× faster |
| logical and | 1,024 elements | 1,040.8 | 457.0 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 375.0 | 2.28× faster |
| rad2deg | 3 elements | 222.4 | 97.4 | 2.28× faster |
| shape | 1,024 elements | 136.9 | 59.8 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 421.1 | 183.5 | 2.29× faster |
| integer pow | 3 elements, int64 | 248.9 | 108.4 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 258.4 | 112.5 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| fmin.different | 1,024 elements | 481.9 | 209.6 | 2.30× faster |
| atleast 1d | 1,024 elements | 162.5 | 70.6 | 2.30× faster |
| atleast 1d | 3 elements | 162.7 | 70.6 | 2.30× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,103.5 | 6,987.5 | 2.30× faster |
| shape | 3 elements | 136.5 | 59.2 | 2.31× faster |
| arctan2 | 3 elements | 260.2 | 112.8 | 2.31× faster |
| integer power | 3 elements, int64 | 249.0 | 107.9 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| signbit | 3 elements | 230.8 | 99.8 | 2.31× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 949.4 | 410.4 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 333.0 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,188.2 | 945.4 | 2.31× faster |
| vstack | 1,024 elements | 1,471.7 | 635.8 | 2.31× faster |
| Output reuse: var | 512 × 3, float64 | 12,927.1 | 5,575.0 | 2.32× faster |
| integer divmod | 3 elements, int64 | 588.3 | 253.6 | 2.32× faster |
| operator.divmod | 1,024 elements | 2,202.1 | 948.8 | 2.32× faster |
| Array method: all | 1,024 elements | 1,065.5 | 458.8 | 2.32× faster |
| Output reuse: negative | 8 × 3, float64 | 252.1 | 108.4 | 2.33× faster |
| isfinite | 1,024 elements | 379.0 | 162.9 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| signbit | 1,024 elements | 359.6 | 154.4 | 2.33× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 752.1 | 322.9 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| isinf | 3 elements | 239.2 | 101.9 | 2.35× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 13,795.8 | 5,864.4 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,839.6 | 5,454.2 | 2.35× faster |
| isnan | 3 elements | 238.3 | 101.0 | 2.36× faster |
| Output reuse: invert | 8 × 3, int64 | 245.9 | 104.2 | 2.36× faster |
| reshape | 3 elements | 405.2 | 171.7 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 791.5 | 334.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 334.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 333.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| isfinite | 3 elements | 238.5 | 100.2 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,008.4 | 422.9 | 2.38× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,656.7 | 9,060.6 | 2.39× faster |
| Arguments: var correction | 512 × 3, float64 | 13,018.7 | 5,443.8 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,960.4 | 5,416.7 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,791.0 | 3,666.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 834.0 | 2.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| integer maximum | 3 elements, int64 | 253.7 | 105.7 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 833.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 833.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,604.5 | 1,917.0 | 2.40× faster |
| copy | 3 elements | 281.9 | 117.3 | 2.40× faster |
| integer operator.invert | 1,024 elements, int64 | 416.6 | 173.3 | 2.40× faster |
| Output reuse: std | 512 × 3, float64 | 13,389.6 | 5,568.7 | 2.40× faster |
| tan | 3 elements | 228.8 | 95.1 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,625.0 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 260.7 | 108.0 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,172.9 | 900.0 | 2.41× faster |
| right shift | 3 elements | 254.2 | 105.1 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,541.5 | 1,875.0 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| count nonzero | 3 elements | 167.5 | 69.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 292.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 292.0 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 259.4 | 106.6 | 2.43× faster |
| integer minimum | 3 elements, int64 | 254.4 | 104.5 | 2.43× faster |
| integer operator.add | 3 elements, int64 | 274.2 | 112.6 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,450.0 | 5,522.9 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.5 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 512.5 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,458.0 | 3,458.0 | 2.45× faster |
| square | 3 elements | 236.7 | 96.7 | 2.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 102.1 | 2.45× faster |
| left shift | 3 elements | 256.1 | 104.4 | 2.45× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 100.0 | 2.46× faster |
| Output reuse: isfinite | 8 × 3, float64 | 256.2 | 104.1 | 2.46× faster |
| maximum | 3 elements | 254.0 | 102.9 | 2.47× faster |
| hypot | 3 elements | 250.3 | 101.4 | 2.47× faster |
| transpose | 16 × 64 | 238.5 | 96.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,458.5 | 3,417.0 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| unravel index | 3 elements | 467.1 | 188.3 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 272.6 | 109.8 | 2.48× faster |
| Arguments: std correction | 512 × 3, float64 | 13,460.5 | 5,420.8 | 2.48× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,417.0 | 3,792.0 | 2.48× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,387.5 | 558.3 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 429.2 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,958.0 | 5,208.0 | 2.49× faster |
| column stack | 1,024 elements | 1,864.2 | 749.2 | 2.49× faster |
| normalize | 1,024 elements | 1,490.2 | 598.0 | 2.49× faster |
| arccos | 3 elements | 228.4 | 91.6 | 2.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,523.0 | 5,420.9 | 2.49× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 568.3 | 227.7 | 2.50× faster |
| integer mod | 3 elements, int64 | 249.6 | 100.0 | 2.50× faster |
| integer remainder | 3 elements, int64 | 249.7 | 100.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 729.5 | 292.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 729.5 | 292.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 667.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,900.8 | 760.2 | 2.50× faster |
| copysign | 1,024 elements | 704.0 | 281.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,437.5 | 3,771.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 666.0 | 2.50× faster |
| transpose | 1 × 3 | 241.7 | 96.5 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 261.8 | 104.5 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,083.0 | 1,229.5 | 2.51× faster |
| unique: return counts | 512 elements | 7,329.1 | 2,920.9 | 2.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.1 | 260.4 | 2.51× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.1 | 88.8 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 254.3 | 101.2 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 270.4 | 107.6 | 2.51× faster |
| logical and | 3 elements | 255.2 | 101.5 | 2.51× faster |
| bincount | 3 elements | 234.6 | 93.3 | 2.51× faster |
| integer negative | 3 elements, int64 | 230.1 | 91.4 | 2.52× faster |
| round.decimals | 1,024 elements | 1,966.5 | 780.4 | 2.52× faster |
| rint | 3 elements | 230.8 | 91.5 | 2.52× faster |
| bitwise and | 3 elements | 249.3 | 98.8 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 875.0 | 2.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 652.1 | 258.3 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 792.0 | 2.53× faster |
| minimum | 3 elements | 258.7 | 102.4 | 2.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.1 | 258.3 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 312.5 | 2.53× faster |
| sin | 3 elements | 228.1 | 89.8 | 2.54× faster |
| sign | 1,024 elements | 956.4 | 376.2 | 2.54× faster |
| bitwise or | 3 elements | 251.8 | 98.9 | 2.55× faster |
| Arguments: interp period | 512 elements | 9,450.0 | 3,708.3 | 2.55× faster |
| squared distance | 1,024 elements | 980.0 | 384.4 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,083.0 | 1,208.0 | 2.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.4 | 258.3 | 2.56× faster |
| Output reuse: fabs | 8 × 3, float64 | 266.7 | 104.2 | 2.56× faster |
| result type | 3 elements | 131.7 | 51.4 | 2.56× faster |
| cos | 3 elements | 231.5 | 90.3 | 2.56× faster |
| around.decimals | 1,024 elements | 1,937.1 | 754.6 | 2.57× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 292.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,145.5 | 4,334.0 | 2.57× faster |
| sign | 3 elements | 228.7 | 88.9 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,041.5 | 792.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 792.0 | 2.58× faster |
| Output reuse: clip | 512 × 3, float64 | 2,225.0 | 862.5 | 2.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,792.0 | 3,792.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 854.5 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 854.5 | 2.58× faster |
| integer equal | 3 elements, int64 | 252.5 | 97.7 | 2.58× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 640.0 | 247.5 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 679.2 | 262.5 | 2.59× faster |
| atleast 2d | 1,024 elements | 310.8 | 120.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,125.0 | 4,291.0 | 2.59× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,833.0 | 3,792.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| atleast 2d | 3 elements | 310.2 | 119.6 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,083.0 | 1,187.5 | 2.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 564.6 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 229.2 | 2.60× faster |
| not equal | 3 elements | 257.8 | 99.1 | 2.60× faster |
| bitwise xor | 3 elements | 257.5 | 98.9 | 2.60× faster |
| integer not equal | 3 elements, int64 | 255.7 | 98.2 | 2.60× faster |
| integer less | 3 elements, int64 | 255.7 | 98.1 | 2.61× faster |
| integer less equal | 3 elements, int64 | 253.9 | 97.4 | 2.61× faster |
| integer abs | 3 elements, int64 | 234.2 | 89.7 | 2.61× faster |
| integer greater equal | 3 elements, int64 | 256.5 | 98.1 | 2.61× faster |
| invert | 3 elements | 227.5 | 87.0 | 2.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| positive | 3 elements | 226.5 | 86.5 | 2.62× faster |
| bitwise not | 3 elements | 226.0 | 86.3 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 333.5 | 2.62× faster |
| less | 3 elements | 256.5 | 97.7 | 2.63× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 787.1 | 299.8 | 2.63× faster |
| integer absolute | 3 elements, int64 | 235.8 | 89.8 | 2.63× faster |
| bitwise invert | 3 elements | 227.0 | 86.4 | 2.63× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 333.0 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| linalg.norm | 1,024 elements | 817.5 | 310.1 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,208.0 | 4,250.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 292.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,229.5 | 3,875.0 | 2.64× faster |
| sqrt | 3 elements | 221.7 | 83.8 | 2.65× faster |
| unravel index | 1,024 elements | 1,877.9 | 709.6 | 2.65× faster |
| equal | 3 elements | 256.5 | 96.9 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 834.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,208.5 | 4,229.5 | 2.65× faster |
| isscalar | 1,024 elements | 472.1 | 178.1 | 2.65× faster |
| less equal | 3 elements | 257.7 | 97.2 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,375.0 | 5,042.0 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 398.0 | 150.0 | 2.65× faster |
| greater | 3 elements | 257.7 | 97.1 | 2.65× faster |
| isscalar | 3 elements | 471.0 | 177.3 | 2.66× faster |
| arcsin | 1,024 elements | 4,507.3 | 1,695.4 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,104.5 | 1,167.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 750.0 | 2.67× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,333.5 | 875.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 4,292.0 | 2.67× faster |
| greater equal | 3 elements | 257.2 | 96.3 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.0 | 4,333.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,225.0 | 1,954.2 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 3,833.0 | 2.67× faster |
| integer greater | 3 elements, int64 | 257.0 | 96.1 | 2.67× faster |
| operator.right shift | 3 elements | 275.6 | 103.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,118.3 | 3,032.1 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 791.0 | 2.69× faster |
| operator.left shift | 3 elements | 276.5 | 102.7 | 2.69× faster |
| nonzero | 3 elements | 337.3 | 125.2 | 2.69× faster |
| integer power | 1,024 elements, int64 | 1,780.6 | 660.9 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,833.5 | 3,645.5 | 2.70× faster |
| diag | 32 elements | 893.8 | 331.0 | 2.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.9 | 91.7 | 2.70× faster |
| 3D vector absolute value | pre-existing rows | 229.0 | 84.7 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,916.5 | 3,666.0 | 2.70× faster |
| power | 3 elements | 270.5 | 100.0 | 2.71× faster |
| integer positive | 3 elements, int64 | 232.2 | 85.8 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.0 | 4,875.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,781.1 | 656.9 | 2.71× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.8 | 145.9 | 2.71× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.9 | 145.9 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,229.5 | 4,875.0 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 875.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,709.0 | 3,208.5 | 2.71× faster |
| Array method: sum | 1,024 elements | 567.9 | 209.2 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| operator.floordiv | 3 elements | 263.6 | 97.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,854.5 | 4,729.5 | 2.72× faster |
| abs | 3 elements | 229.9 | 84.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| fmax | 3 elements | 266.0 | 97.7 | 2.72× faster |
| fmin | 3 elements | 266.0 | 97.7 | 2.72× faster |
| integer operator.power | 1,024 elements, int64 | 1,793.1 | 658.4 | 2.72× faster |
| column stack | 3 elements | 1,066.3 | 391.2 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,833.5 | 4,708.0 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,479.2 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,802.0 | 660.9 | 2.73× faster |
| pow | 3 elements | 271.0 | 99.3 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 916.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 916.0 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,801.7 | 657.5 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.1 | 2.74× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 12,107.1 | 4,415.8 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,668.8 | 608.4 | 2.74× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 12,110.8 | 4,415.2 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,670.8 | 608.3 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 459.0 | 167.0 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,437.5 | 1,250.0 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,584.0 | 4,208.5 | 2.75× faster |
| flip | 1,024 elements | 267.5 | 97.1 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,854.5 | 3,208.5 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,167.0 | 2.76× faster |
| flip | 3 elements | 267.9 | 96.9 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.0 | 708.0 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 231.1 | 83.4 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,541.5 | 917.0 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 265.9 | 95.9 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 866.6 | 312.5 | 2.77× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 350.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,541.0 | 916.0 | 2.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,491.7 | 537.5 | 2.78× faster |
| negative | 3 elements | 227.5 | 81.9 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,083.5 | 750.0 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,814.7 | 653.1 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,458.5 | 3,041.5 | 2.78× faster |
| absolute | 3 elements | 227.8 | 81.9 | 2.78× faster |
| vstack | 3 elements | 1,144.8 | 411.3 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 792.0 | 2.79× faster |
| Array method: astype | 1,024 elements | 652.6 | 234.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 209.0 | 2.79× faster |
| arange | 3 elements | 254.2 | 91.1 | 2.79× faster |
| diagonal | 1 × 3 | 405.2 | 145.2 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 291.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 291.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,500.0 | 3,041.0 | 2.80× faster |
| diagonal | 32 × 32 | 406.5 | 145.4 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 208.5 | 2.80× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.5 | 96.3 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 833.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| operator.xor | 3 elements | 274.7 | 98.0 | 2.80× faster |
| logical not | 3 elements | 226.6 | 80.4 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 708.0 | 2.82× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,233.7 | 6,795.6 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 389.6 | 137.5 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,834.0 | 1,000.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 274.6 | 96.8 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 274.6 | 96.8 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 273.8 | 96.5 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,541.0 | 895.5 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.7 | 96.8 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 274.2 | 96.5 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 274.8 | 96.5 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 270.5 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 275.3 | 96.6 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,056.2 | 720.9 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.5 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 238.1 | 83.3 | 2.86× faster |
| floor divide | 1,024 elements | 5,038.2 | 1,758.0 | 2.87× faster |
| ix  | 1,024 elements | 1,304.9 | 454.2 | 2.87× faster |
| round.decimals | 3 elements | 1,418.3 | 492.9 | 2.88× faster |
| floor | 3 elements | 227.4 | 79.0 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| bool | scalar 3 | 164.2 | 56.9 | 2.89× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.0 | 2.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.7 | 533.3 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 833.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 229.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,958.0 | 4,458.5 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 393.8 | 135.4 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,018.7 | 350.0 | 2.91× faster |
| ceil | 3 elements | 228.2 | 78.3 | 2.91× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,218.7 | 1,447.3 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,458.0 | 2.92× faster |
| bool | scalar 1,024 | 165.4 | 56.7 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,400.0 | 479.2 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 833.0 | 2.93× faster |
| squeeze | 1 × 3 | 193.3 | 66.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 895.5 | 2.93× faster |
| stack | 1,024 elements | 1,595.9 | 544.4 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,583.0 | 4,292.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,583.0 | 4,291.5 | 2.93× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,268.7 | 2,137.5 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,666.5 | 1,250.0 | 2.93× faster |
| around.decimals | 3 elements | 1,433.8 | 488.7 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 235.6 | 80.3 | 2.93× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 291.0 | 2.94× faster |
| random.uniform | 1,024 elements | 5,068.7 | 1,723.3 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.6 | 81.7 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 242.7 | 82.4 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.0 | 792.0 | 2.95× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 135.4 | 2.95× faster |
| matmul | 1,024 elements | 660.3 | 223.2 | 2.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 316.7 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,247.9 | 420.8 | 2.97× faster |
| dot | 1,024 elements | 504.9 | 170.1 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 243.2 | 81.9 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 239.5 | 80.6 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 4,459.0 | 2.97× faster |
| integer operator.positive | 3 elements, int64 | 244.0 | 82.1 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,458.0 | 1,500.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 4,458.0 | 2.97× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 597.5 | 201.0 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.9 | 612.5 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 875.0 | 2.98× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,108.3 | 2,716.7 | 2.98× faster |
| array equiv | 3 elements | 907.7 | 304.0 | 2.99× faster |
| diag | 3 elements | 644.6 | 215.8 | 2.99× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,416.5 | 1,812.0 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 209.0 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 209.0 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 209.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 959.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 667.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 133.4 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,875.0 | 4,292.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| ix  | 3 elements | 1,309.4 | 436.4 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 133.3 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| add | 3 elements | 252.7 | 84.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,395.5 | 1,458.0 | 3.01× faster |
| fliplr | 1,024 elements | 230.8 | 76.5 | 3.02× faster |
| Array method: min | 3 elements | 371.5 | 123.0 | 3.02× faster |
| fliplr | 3 elements | 230.2 | 76.2 | 3.02× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,417.0 | 1,792.0 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 854.5 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 725.0 | 239.5 | 3.03× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,334.0 | 770.5 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,875.0 | 4,250.0 | 3.03× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 537.5 | 3.03× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 262.5 | 3.03× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,366.9 | 7,030.0 | 3.04× faster |
| broadcast arrays | 3 elements | 740.8 | 243.7 | 3.04× faster |
| broadcast arrays | 1,024 elements | 737.9 | 242.7 | 3.04× faster |
| Array method: max | 3 elements | 370.2 | 121.6 | 3.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,542.0 | 834.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,652.1 | 541.6 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,292.0 | 750.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,635.4 | 533.3 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 854.5 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 854.5 | 3.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 987.5 | 320.9 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 989.5 | 320.8 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,416.0 | 459.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| diff | 1,024 elements | 1,326.9 | 429.8 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 917.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 916.5 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| linalg.det | 32 × 32 | 4,852.5 | 1,563.2 | 3.10× faster |
| determinant | 32 × 32 | 4,852.7 | 1,563.2 | 3.10× faster |
| equal | 1,024 elements | 658.1 | 211.8 | 3.11× faster |
| inner | 1,024 elements | 610.8 | 196.5 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.5 | 750.0 | 3.11× faster |
| eye | 32 × 32 | 984.8 | 316.3 | 3.11× faster |
| Array method: prod | 3 elements | 430.4 | 137.9 | 3.12× faster |
| 3D vector negation | pre-existing rows | 239.5 | 76.6 | 3.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 812.5 | 3.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,089.6 | 347.9 | 3.13× faster |
| fmin.different | 3 elements | 242.1 | 77.3 | 3.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,120.8 | 677.1 | 3.13× faster |
| greater | 1,024 elements | 661.0 | 210.9 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 917.0 | 3.14× faster |
| hypot | 1,024 elements | 2,272.7 | 724.1 | 3.14× faster |
| array | 1,024 elements | 20,030.8 | 6,365.5 | 3.15× faster |
| multiply | 3 elements | 251.3 | 79.8 | 3.15× faster |
| sort | 3 elements, non-monotonic | 522.9 | 165.6 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 691.7 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| not equal | 1,024 elements | 670.6 | 211.8 | 3.17× faster |
| subtract | 3 elements | 254.9 | 80.5 | 3.17× faster |
| less | 1,024 elements | 671.6 | 211.8 | 3.17× faster |
| less equal | 1,024 elements | 672.6 | 211.7 | 3.18× faster |
| greater equal | 1,024 elements | 672.9 | 211.7 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.1 | 300.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 917.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 917.0 | 3.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,177.1 | 2,254.2 | 3.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,146.0 | 3,500.0 | 3.18× faster |
| distance | 1,024 elements | 1,314.6 | 412.7 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| Output reuse: positive | 512 × 3, float64 | 783.3 | 245.8 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,042.0 | 3,458.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,427.1 | 2,325.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 979.2 | 306.3 | 3.20× faster |
| frombuffer.offset | 3 elements | 318.5 | 99.6 | 3.20× faster |
| 2D vector negation | pre-existing rows | 239.3 | 74.8 | 3.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,083.3 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 319.4 | 99.6 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,229.0 | 3,500.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,792.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 2,791.0 | 3.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,258.4 | 2,254.2 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,133.3 | 662.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.0 | 917.0 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,167.0 | 3,458.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,958.0 | 4,000.0 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,958.5 | 4,000.0 | 3.24× faster |
| logical xor | 1,024 elements | 955.9 | 295.0 | 3.24× faster |
| Output reuse: round | 512 × 3, float64 | 810.4 | 250.0 | 3.24× faster |
| hstack | 1,024 elements | 1,154.8 | 356.2 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 834.0 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 834.0 | 3.25× faster |
| squared length | 1,024 elements | 521.1 | 160.3 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 833.0 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 833.0 | 3.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 959.0 | 3.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,125.0 | 958.0 | 3.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.2 | 300.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 229.5 | 3.27× faster |
| moveaxis | 1 × 3 | 1,556.0 | 476.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,389.5 | 1,342.8 | 3.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,008.4 | 3.27× faster |
| count nonzero | 1,024 elements | 514.4 | 156.9 | 3.28× faster |
| positive | 1,024 elements | 616.9 | 188.1 | 3.28× faster |
| moveaxis | 16 × 64 | 1,566.5 | 477.1 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,191.7 | 362.5 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,604.0 | 3,833.0 | 3.29× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,250.0 | 1,291.0 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,643.7 | 802.1 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,792.0 | 2,667.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,708.0 | 3,854.5 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 13,792.5 | 4,182.5 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,167.0 | 958.0 | 3.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 958.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,792.0 | 542.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,645.5 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,158.3 | 350.0 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 3,458.5 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,833.0 | 2,666.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,833.0 | 2,666.0 | 3.31× faster |
| array equiv | 1,024 elements | 1,378.7 | 416.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 416.0 | 125.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,521.0 | 3,459.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.5 | 125.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,005.0 | 899.8 | 3.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,545.8 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,562.5 | 3,458.5 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,562.5 | 3,458.0 | 3.34× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 362.5 | 108.3 | 3.35× faster |
| array equal | 3 elements | 776.3 | 231.9 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,208.0 | 958.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,375.0 | 708.0 | 3.35× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.3 | 375.0 | 3.36× faster |
| flatnonzero | 3 elements | 585.6 | 174.4 | 3.36× faster |
| vecdot | 1,024 elements | 609.0 | 181.2 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,108.4 | 329.2 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 625.0 | 3.37× faster |
| 2D vector addition | pre-existing rows | 268.3 | 79.3 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| 3D vector addition | pre-existing rows | 268.5 | 79.3 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| rollaxis | 16 × 64 | 387.7 | 114.4 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.0 | 209.0 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 208.5 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 208.0 | 3.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 208.0 | 3.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,191.7 | 641.7 | 3.42× faster |
| eye | 2 × 2 | 679.0 | 198.7 | 3.42× faster |
| rollaxis | 1 × 3 | 389.0 | 113.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| trace | 32 × 32 | 687.7 | 200.6 | 3.43× faster |
| all | 1,024 elements | 1,464.9 | 427.3 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 583.0 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 667.0 | 3.44× faster |
| random.rand | 3 elements | 380.4 | 110.6 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,541.6 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 520.5 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 750.0 | 3.44× faster |
| operator.matmul | 1,024 elements | 665.2 | 193.1 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,959.0 | 1,729.5 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,166.0 | 917.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,716.0 | 496.9 | 3.45× faster |
| int64 | scalar 1,024 | 191.7 | 55.4 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,020.5 | 583.0 | 3.47× faster |
| intp | scalar 3 | 192.7 | 55.6 | 3.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.0 | 625.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 708.0 | 3.47× faster |
| full | 1,024 elements | 653.5 | 187.7 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 562.5 | 3.48× faster |
| int64 | scalar 3 | 193.8 | 55.6 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,667.0 | 1,625.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,959.0 | 1,708.5 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,792.0 | 3.49× faster |
| 3D vector subtraction | pre-existing rows | 264.8 | 75.8 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,125.0 | 1,750.0 | 3.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 250.0 | 3.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.1 | 76.6 | 3.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 833.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,504.2 | 429.2 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 208.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 520.5 | 3.52× faster |
| intp | scalar 1,024 | 195.4 | 55.4 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,583.5 | 1,583.0 | 3.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 625.0 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 415.2 | 117.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,452.1 | 1,824.2 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,583.0 | 729.5 | 3.54× faster |
| diff | 3 elements | 1,119.0 | 316.0 | 3.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 917.0 | 3.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 916.5 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,062.5 | 1,709.0 | 3.55× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.1 | 75.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,917.0 | 1,667.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 833.0 | 3.55× faster |
| logical or | 1,024 elements | 1,041.4 | 293.2 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.2 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 187.5 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 187.5 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,959.0 | 833.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,708.5 | 1,042.0 | 3.56× faster |
| 2D vector subtraction | pre-existing rows | 263.5 | 74.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 608.3 | 170.8 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,729.5 | 1,604.5 | 3.57× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,979.5 | 834.0 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,979.5 | 833.0 | 3.58× faster |
| divmod | 3 elements | 601.3 | 168.1 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.0 | 1,000.0 | 3.58× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,454.1 | 6,541.7 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,333.0 | 1,208.5 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 612.5 | 170.8 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 708.5 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 812.5 | 3.59× faster |
| array equal | 1,024 elements | 1,245.2 | 346.7 | 3.59× faster |
| Output reuse: equal | 8 × 3, float64 | 404.2 | 112.5 | 3.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 404.2 | 112.5 | 3.59× faster |
| Output reuse: greater | 8 × 3, float64 | 404.2 | 112.5 | 3.59× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 467.5 | 130.0 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 834.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| full like | 1,024 elements | 751.2 | 208.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 750.0 | 208.0 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,375.0 | 6,468.7 | 3.61× faster |
| isneginf | 1,024 elements | 1,143.8 | 316.5 | 3.61× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 469.6 | 129.8 | 3.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 437.5 | 120.9 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,583.5 | 1,542.0 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 834.0 | 3.62× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 468.1 | 129.2 | 3.62× faster |
| Arguments: take clip | 8 × 3, float64 | 725.0 | 200.0 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 833.0 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,531.3 | 420.8 | 3.64× faster |
| Array method: any | 3 elements | 707.9 | 194.4 | 3.64× faster |
| Arguments: index tuple | 8 × 3, float64 | 941.7 | 258.4 | 3.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,520.5 | 2,333.0 | 3.65× faster |
| where | 1,024 elements | 1,048.9 | 286.8 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,333.5 | 1,458.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,833.0 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,562.5 | 2,333.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,270.5 | 1,708.0 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,637.5 | 1,804.2 | 3.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 916.5 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,802.1 | 487.5 | 3.70× faster |
| identity | 32 × 32 | 1,215.2 | 328.7 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,708.5 | 1,542.0 | 3.70× faster |
| trace | 1 × 3 | 686.2 | 185.2 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,334.0 | 1,709.0 | 3.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 708.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 584.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,709.0 | 1,000.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 583.5 | 3.71× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,167.0 | 583.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 583.0 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,027.1 | 6,447.9 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,291.5 | 1,687.5 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 404.2 | 108.4 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,542.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,016.6 | 6,439.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,375.0 | 1,708.0 | 3.73× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 459.6 | 123.1 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,292.0 | 1,417.0 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,650.0 | 441.7 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 167.0 | 3.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 167.0 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 406.3 | 108.4 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,709.0 | 1,520.5 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.6 | 134.6 | 3.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 895.5 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,813.0 | 1,542.0 | 3.77× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,520.8 | 1,462.5 | 3.77× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 430.8 | 114.0 | 3.78× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,512.5 | 1,458.4 | 3.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,416.0 | 1,167.0 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,916.0 | 770.5 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.5 | 3.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,645.8 | 1,222.9 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,627.1 | 6,479.2 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 212.5 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.0 | 959.0 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 24,762.6 | 6,466.7 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,583.5 | 1,458.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 497.0 | 129.6 | 3.83× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,042.0 | 792.0 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,083.0 | 1,583.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,292.0 | 1,375.0 | 3.85× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 875.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,625.0 | 1,458.0 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,918.8 | 6,452.1 | 3.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,459.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,062.5 | 792.0 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.9 | 132.6 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.1 | 132.3 | 3.87× faster |
| stack | 3 elements | 1,249.4 | 322.5 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 530.0 | 136.7 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,041.0 | 1,042.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,042.0 | 1,042.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,395.5 | 875.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,837.5 | 987.5 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,022.9 | 6,433.3 | 3.89× faster |
| expand dims | 3 elements | 908.5 | 233.5 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 518.8 | 133.3 | 3.89× faster |
| ones | 1,024 elements | 705.8 | 181.3 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,541.7 | 395.8 | 3.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,083.0 | 791.0 | 3.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 875.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,020.5 | 1,542.0 | 3.90× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,086.7 | 7,185.2 | 3.91× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 822.9 | 210.4 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,625.0 | 2,459.0 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,041.0 | 1,542.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,042.0 | 1,541.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.1 | 136.2 | 3.92× faster |
| expand dims | 1,024 elements | 909.6 | 231.7 | 3.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 443.7 | 113.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,437.5 | 875.0 | 3.93× faster |
| repeat | 1,024 elements | 1,257.7 | 319.8 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 245.8 | 3.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,741.7 | 1,204.1 | 3.94× faster |
| integer true divide | 3 elements, int64 | 530.6 | 134.5 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 750.0 | 3.95× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,743.8 | 1,202.1 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.7 | 130.1 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,145.5 | 542.0 | 3.96× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,881.3 | 1,737.5 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,042.0 | 1,020.5 | 3.96× faster |
| broadcast shapes | 3 elements | 753.3 | 189.2 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.0 | 127.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.1 | 133.9 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,417.0 | 854.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.5 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,569.2 | 392.3 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 635.4 | 158.3 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.2 | 128.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| broadcast shapes | 1,024 elements | 761.3 | 189.4 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.0 | 132.3 | 4.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 834.0 | 4.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 187.5 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,627.1 | 404.1 | 4.03× faster |
| ravel multi index | 3 elements | 603.5 | 149.8 | 4.03× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.9 | 125.8 | 4.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,614.6 | 400.0 | 4.04× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.4 | 1,510.4 | 4.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 834.0 | 4.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,042.0 | 750.0 | 4.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 667.0 | 4.06× faster |
| integer divide | 3 elements, int64 | 545.8 | 134.4 | 4.06× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,390.0 | 342.1 | 4.06× faster |
| around | 1,024 elements | 784.4 | 192.9 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.4 | 131.9 | 4.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,188.0 | 2,500.0 | 4.08× faster |
| round | 1,024 elements | 756.4 | 185.2 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 525.7 | 128.2 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,042.0 | 1,959.0 | 4.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,316.3 | 4,696.5 | 4.11× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 233.3 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,100.2 | 15,521.3 | 4.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 536.2 | 129.5 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 233.3 | 4.14× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,208.0 | 2,459.0 | 4.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 968.7 | 233.3 | 4.15× faster |
| argmax | 1,024 elements | 1,295.4 | 311.9 | 4.15× faster |
| fromiter | 1,024 elements | 11,787.3 | 2,835.8 | 4.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,645.5 | 875.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,312.5 | 1,271.0 | 4.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 231.2 | 4.18× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,567.7 | 374.8 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| cumsum | 1,024 elements | 4,464.2 | 1,066.3 | 4.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.1 | 191.6 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,541.5 | 604.5 | 4.20× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,250.0 | 1,959.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,459.0 | 583.0 | 4.22× faster |
| Array method: mean | 1,024 elements | 1,359.0 | 321.7 | 4.22× faster |
| Array method: sum | 3 elements | 375.0 | 88.7 | 4.23× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,377.0 | 795.8 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.8 | 487.5 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,016.7 | 475.0 | 4.25× faster |
| identity | 2 × 2 | 905.4 | 213.1 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.5 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 779.2 | 183.3 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,645.5 | 854.5 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 584.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 584.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,458.0 | 1,041.0 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,250.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 19,853.3 | 4,625.5 | 4.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,084.0 | 1,417.0 | 4.29× faster |
| ptp | 1,024 elements | 1,503.3 | 350.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,042.0 | 708.0 | 4.30× faster |
| interp.unordered | 3 elements | 497.1 | 115.6 | 4.30× faster |
| array split | 1,024 elements | 3,486.0 | 809.6 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,993.7 | 462.5 | 4.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| Arguments: ones like shape | 8 × 3, float64 | 791.7 | 183.3 | 4.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.0 | 916.0 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 125.0 | 4.33× faster |
| in-place right shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,389.6 | 320.8 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,083.0 | 709.0 | 4.35× faster |
| indices | 32 × 32 | 2,058.3 | 473.3 | 4.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,281.3 | 754.2 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,275.0 | 750.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 334.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.5 | 4.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,917.0 | 667.0 | 4.37× faster |
| interp | 3 elements | 496.5 | 113.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,104.5 | 708.5 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| meshgrid | two 3-element vectors | 5,855.4 | 1,334.2 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.0 | 4.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,334.0 | 2,125.0 | 4.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,583.5 | 1,041.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 208.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,417.0 | 1,000.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,208.5 | 500.0 | 4.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.5 | 895.5 | 4.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 791.5 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 291.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 562.5 | 4.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 834.0 | 4.45× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,507.5 | 8,885.4 | 4.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 459.0 | 4.45× faster |
| integer operator.true divide | 3 elements, int64 | 554.8 | 124.6 | 4.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,141.7 | 929.1 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,417.0 | 542.0 | 4.46× faster |
| split | 1,024 elements | 3,873.5 | 863.5 | 4.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,084.0 | 687.5 | 4.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,084.0 | 687.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,625.0 | 584.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 166.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,520.5 | 1,000.0 | 4.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,959.0 | 875.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 708.0 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,991.6 | 1,100.0 | 4.54× faster |
| broadcast to | 1,024 elements | 1,388.8 | 305.2 | 4.55× faster |
| array split | 3 elements | 3,047.5 | 669.4 | 4.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.5 | 750.0 | 4.56× faster |
| broadcast to | 3 elements | 1,388.8 | 304.4 | 4.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 441.3 | 96.7 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,666.0 | 583.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 145.5 | 4.58× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,746.5 | 10,630.0 | 4.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,083.4 | 454.2 | 4.59× faster |
| 2D vector subtraction | existing row, tuple as left operand | 439.6 | 95.8 | 4.59× faster |
| prod | 1,024 elements | 2,154.6 | 469.2 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 479.5 | 4.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 750.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 542.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 916.0 | 4.62× faster |
| 2D vector addition | existing row, tuple as right operand | 442.5 | 95.8 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.5 | 4.62× faster |
| matmul | 3 elements | 513.4 | 111.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,937.5 | 2,145.5 | 4.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 583.5 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,335.5 | 287.5 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 428.9 | 92.3 | 4.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,812.5 | 604.5 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,710.4 | 1,441.6 | 4.65× faster |
| bincount | 1,024 elements | 1,550.0 | 332.7 | 4.66× faster |
| split | 3 elements | 3,368.1 | 722.1 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.0 | 625.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 770.5 | 4.68× faster |
| zeros like: dtype=float | 512 elements | 800.0 | 170.8 | 4.68× faster |
| ones like | 1,024 elements | 876.0 | 186.9 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 440.3 | 93.6 | 4.70× faster |
| take | 3 elements | 578.3 | 122.9 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 443.8 | 94.3 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| where | 3 elements | 511.4 | 108.6 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 437.5 | 92.8 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.0 | 4.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 750.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,516.7 | 320.8 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 312.5 | 4.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.0 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 435.5 | 4.75× faster |
| full like | 3 elements | 586.5 | 123.5 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,558.3 | 537.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| repeat | 3 elements | 542.1 | 113.7 | 4.77× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,676.0 | 8,738.3 | 4.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 584.0 | 4.78× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,231.3 | 466.7 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 209.0 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| full | 3 elements | 489.6 | 102.1 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,079.2 | 6,687.5 | 4.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.1 | 94.4 | 4.80× faster |
| 3D vector addition | existing row, tuple as right operand | 465.8 | 97.0 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.9 | 90.1 | 4.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.0 | 875.0 | 4.81× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,831.9 | 1,418.5 | 4.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 463.7 | 96.0 | 4.83× faster |
| vecdot | 3 elements | 463.3 | 95.8 | 4.84× faster |
| zeros like: dtype=int | 512 elements | 806.2 | 166.7 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,833.0 | 584.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| zeros like | 1,024 elements | 787.2 | 162.2 | 4.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 467.3 | 96.0 | 4.87× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 457.0 | 93.8 | 4.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,431.2 | 6,650.0 | 4.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 187.5 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 463.8 | 94.7 | 4.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,250.0 | 459.0 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 461.5 | 94.1 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 466.1 | 95.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,458.5 | 500.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.0 | 541.0 | 4.93× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,762.5 | 560.5 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 583.3 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 291.5 | 4.93× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,895.8 | 991.7 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| sum | 1,024 elements | 1,042.0 | 210.7 | 4.95× faster |
| mod | 1,024 elements | 5,126.0 | 1,034.7 | 4.95× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,870.9 | 575.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,916.0 | 584.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,375.0 | 875.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.5 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,041.0 | 208.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| integer operator.matmul | 3 elements, int64 | 497.0 | 98.9 | 5.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 542.0 | 5.04× faster |
| remainder | 1,024 elements | 5,128.8 | 1,017.2 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,667.0 | 1,916.5 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,139.6 | 5,770.8 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 584.0 | 5.07× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 591.7 | 116.7 | 5.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,437.5 | 875.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 458.5 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,208.3 | 433.4 | 5.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,458.5 | 875.0 | 5.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 667.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| amin | 1,024 elements | 909.8 | 176.4 | 5.16× faster |
| amax | 1,024 elements | 912.9 | 176.8 | 5.16× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 150.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,584.0 | 500.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,616.7 | 312.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,760.4 | 5,706.3 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,792.0 | 1,875.0 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,834.0 | 542.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 270.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 541.0 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 167.0 | 5.24× faster |
| clip | 1,024 elements | 1,879.1 | 358.3 | 5.24× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 116.7 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,312.5 | 250.0 | 5.25× faster |
| flatnonzero | 1,024 elements | 2,633.7 | 500.8 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,417.0 | 459.0 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,959.0 | 750.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,804.2 | 341.6 | 5.28× faster |
| integer divide | 1,024 elements, int64 | 1,587.6 | 299.9 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,417.0 | 834.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,541.0 | 479.5 | 5.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 542.0 | 5.30× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 539.6 | 101.7 | 5.31× faster |
| nonzero | 1,024 elements | 2,381.5 | 448.3 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 270.5 | 5.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 270.5 | 5.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.3 | 283.3 | 5.32× faster |
| 2D vector cross product | pre-existing rows | 298.9 | 56.1 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| Array method: all | 3 elements | 639.2 | 119.8 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,895.5 | 542.0 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| zeros like: dtype=bool | 512 elements | 737.5 | 137.5 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,370.8 | 441.6 | 5.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 500.0 | 5.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 500.0 | 5.38× faster |
| integer true divide | 1,024 elements, int64 | 1,601.1 | 297.8 | 5.38× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,417.0 | 1,750.0 | 5.38× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 1,791.0 | 5.39× faster |
| Arguments: take clip | 512 × 3, float64 | 4,379.1 | 812.5 | 5.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,916.0 | 541.0 | 5.39× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,396.9 | 1,000.2 | 5.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,512.5 | 279.2 | 5.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 791.5 | 5.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.5 | 283.4 | 5.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.5 | 5.43× faster |
| zeros like: dtype=float | 8 elements | 704.1 | 129.2 | 5.45× faster |
| Array method: any | 1,024 elements | 1,106.9 | 202.5 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 167.0 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.5 | 167.0 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 167.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,292.0 | 416.0 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,292.0 | 959.0 | 5.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 354.5 | 5.52× faster |
| random.randint | 1,024 elements | 8,483.1 | 1,535.8 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,312.5 | 417.0 | 5.55× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.2 | 1,104.2 | 5.55× faster |
| deg2rad | 1,024 elements | 1,247.6 | 224.6 | 5.55× faster |
| interp.unordered | 1,024 elements | 51,930.6 | 9,331.5 | 5.57× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 129.2 | 5.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,599.0 | 286.6 | 5.58× faster |
| argwhere | 1,024 elements | 3,687.5 | 660.0 | 5.59× faster |
| degrees | 1,024 elements | 1,245.4 | 222.9 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,334.0 | 417.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,638.7 | 649.6 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,354.0 | 417.0 | 5.65× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,806.3 | 495.8 | 5.66× faster |
| rad2deg | 1,024 elements | 1,267.7 | 223.8 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 375.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,834.0 | 500.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 2,952.1 | 516.7 | 5.71× faster |
| radians | 1,024 elements | 1,267.4 | 221.7 | 5.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 750.0 | 5.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 334.0 | 5.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 167.0 | 5.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,833.0 | 666.0 | 5.76× faster |
| argmin | 3 elements | 617.1 | 106.9 | 5.77× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,741.6 | 647.9 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.6 | 1,150.0 | 5.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 584.0 | 5.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 762.5 | 5.78× faster |
| inner | 3 elements | 467.7 | 80.8 | 5.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,375.0 | 1,792.0 | 5.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,045.8 | 525.0 | 5.80× faster |
| argmax | 3 elements | 609.6 | 105.0 | 5.81× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,669.8 | 9,731.3 | 5.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,077.1 | 1,212.5 | 5.84× faster |
| tile | 1,024 elements | 1,899.0 | 325.0 | 5.84× faster |
| fabs | 1,024 elements | 1,286.3 | 217.5 | 5.91× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,168.7 | 366.7 | 5.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| Array method: mean | 3 elements | 1,177.1 | 198.8 | 5.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,162.5 | 195.8 | 5.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,708.0 | 791.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 569.4 | 95.6 | 5.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,959.0 | 1,000.0 | 5.96× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,135.5 | 358.3 | 5.96× faster |
| around | 3 elements | 616.0 | 102.9 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,250.0 | 208.0 | 6.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,406.3 | 400.0 | 6.02× faster |
| unique: return index | 512 elements | 13,418.7 | 2,216.6 | 6.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.5 | 183.3 | 6.06× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 77,230.8 | 12,737.9 | 6.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,483.3 | 408.4 | 6.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| operator.matmul | 3 elements | 514.4 | 84.4 | 6.09× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,270.5 | 208.0 | 6.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 208.0 | 6.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,270.5 | 208.0 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 416.0 | 6.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 287.5 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 933.3 | 152.1 | 6.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 287.5 | 6.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 417.0 | 6.19× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 208.5 | 6.20× faster |
| hstack | 3 elements | 835.6 | 134.8 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,959.0 | 959.0 | 6.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,167.0 | 667.0 | 6.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,125.0 | 500.0 | 6.25× faster |
| argsort | 3 elements, non-monotonic | 719.0 | 115.0 | 6.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,354.5 | 375.0 | 6.28× faster |
| Output reuse: prod | 8 × 3, float64 | 1,129.2 | 179.1 | 6.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 541.0 | 6.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,166.5 | 500.0 | 6.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 500.0 | 6.33× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,029.2 | 1,579.2 | 6.35× faster |
| linspace: dtype=int64 | 512 samples | 3,656.3 | 575.0 | 6.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,458.0 | 542.0 | 6.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,458.0 | 542.0 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.5 | 209.0 | 6.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,458.5 | 541.0 | 6.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,595.8 | 1,341.6 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,204.2 | 187.5 | 6.42× faster |
| mean | 1,024 elements | 1,572.1 | 244.4 | 6.43× faster |
| round | 3 elements | 572.9 | 87.6 | 6.54× faster |
| dot | 3 elements | 359.7 | 54.9 | 6.55× faster |
| diagflat | 32 elements | 2,487.3 | 378.1 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| unique: return index | 8 elements | 2,554.2 | 387.5 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,792.0 | 875.0 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 912.5 | 137.5 | 6.64× faster |
| ones | 3 elements | 543.3 | 81.5 | 6.67× faster |
| 3D vector dot product | pre-existing rows | 359.5 | 53.9 | 6.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 209.0 | 6.68× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,557.1 | 232.7 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.5 | 6.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.8 | 137.5 | 6.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.6 | 166.6 | 6.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,042.0 | 750.0 | 6.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,042.0 | 750.0 | 6.72× faster |
| Output reuse: amin | 8 × 3, float64 | 1,204.2 | 179.1 | 6.72× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,564.6 | 232.1 | 6.74× faster |
| 2D vector dot product | pre-existing rows | 359.0 | 53.2 | 6.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,687.5 | 250.0 | 6.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 770.9 | 6.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,959.0 | 584.0 | 6.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,843.8 | 1,156.3 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,125.0 | 459.0 | 6.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,489.6 | 804.2 | 6.83× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.7 | 654.2 | 6.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 667.0 | 6.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,147.9 | 166.7 | 6.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.5 | 6.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| argmin | 1,024 elements | 1,297.1 | 185.6 | 6.99× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 166.7 | 7.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| Arguments: unique options | 512 elements | 20,285.5 | 2,893.8 | 7.01× faster |
| Output reuse: take | 8 × 3, float64 | 993.8 | 141.7 | 7.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 704.4 | 100.4 | 7.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,000.0 | 708.0 | 7.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,000.0 | 708.0 | 7.06× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,147.9 | 162.5 | 7.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 916.7 | 129.2 | 7.10× faster |
| isclose | 1,024 elements | 9,663.5 | 1,361.0 | 7.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,652.1 | 1,781.3 | 7.10× faster |
| squared length | 3 elements | 381.2 | 53.6 | 7.11× faster |
| 3D vector squared length | pre-existing rows | 374.1 | 52.6 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.6 | 304.2 | 7.12× faster |
| linspace: dtype=bool | 512 samples | 3,333.4 | 466.6 | 7.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 373.3 | 52.0 | 7.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,283.3 | 1,708.3 | 7.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,427.1 | 337.5 | 7.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,327.1 | 1,712.5 | 7.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,404.2 | 333.3 | 7.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,834.0 | 250.0 | 7.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,625.0 | 1,583.0 | 7.34× faster |
| linspace: dtype=int64 | 8 samples | 2,916.7 | 395.9 | 7.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,375.0 | 458.0 | 7.37× faster |
| isposinf | 1,024 elements | 1,471.2 | 199.2 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 270.5 | 7.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,762.5 | 235.5 | 7.48× faster |
| allclose | 1,024 elements | 10,669.0 | 1,425.4 | 7.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 167.0 | 7.49× faster |
| take | 1,024 elements | 2,899.8 | 385.8 | 7.52× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 166.0 | 7.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.0 | 195.8 | 7.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,459.0 | 459.0 | 7.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.0 | 541.0 | 7.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,770.9 | 366.7 | 7.56× faster |
| outer | 3 elements | 1,082.1 | 143.1 | 7.56× faster |
| ptp | 3 elements | 1,301.7 | 172.1 | 7.56× faster |
| linspace: dtype=float64 | 8 samples | 2,531.3 | 333.4 | 7.59× faster |
| cumsum | 3 elements | 850.4 | 111.9 | 7.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,270.5 | 167.0 | 7.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 542.0 | 7.61× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,056.3 | 1,583.3 | 7.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 458.0 | 7.64× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.9 | 104.1 | 7.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,529.2 | 200.0 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,917.0 | 250.0 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 929.1 | 120.8 | 7.69× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,430.4 | 4,334.8 | 7.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 416.0 | 7.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,895.5 | 375.0 | 7.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,175.6 | 151.9 | 7.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 141.6 | 7.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,604.5 | 334.0 | 7.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,148.9 | 146.9 | 7.82× faster |
| random.uniform | 3 elements | 1,036.0 | 132.3 | 7.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,677.1 | 2,622.9 | 7.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.5 | 375.0 | 7.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,270.5 | 667.0 | 7.90× faster |
| zeros like | 3 elements | 623.0 | 78.7 | 7.92× faster |
| Arguments: interp period | 8 elements | 5,414.6 | 683.3 | 7.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 375.0 | 7.95× faster |
| cumprod | 3 elements | 787.5 | 99.1 | 7.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 334.0 | 7.98× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.0 | 208.5 | 7.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 333.5 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 250.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 208.0 | 8.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,667.0 | 208.0 | 8.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,604.2 | 200.0 | 8.02× faster |
| isneginf | 3 elements | 792.1 | 98.5 | 8.04× faster |
| outer | 1,024 elements | 8,611.3 | 1,069.2 | 8.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 229.5 | 8.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 334.0 | 8.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.0 | 375.0 | 8.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,622.9 | 200.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 609.1 | 75.0 | 8.12× faster |
| squared distance | 3 elements | 615.1 | 75.3 | 8.17× faster |
| diagflat | 3 elements | 2,161.3 | 264.2 | 8.18× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,678.1 | 204.2 | 8.22× faster |
| prod | 3 elements | 842.5 | 102.3 | 8.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,062.5 | 250.0 | 8.25× faster |
| var | 1,024 elements | 5,179.8 | 627.3 | 8.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.8 | 504.1 | 8.27× faster |
| cross | 1,024 × 3 | 14,858.5 | 1,788.2 | 8.31× faster |
| std | 1,024 elements | 5,441.5 | 654.4 | 8.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 116.7 | 8.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 3,040.6 | 364.6 | 8.34× faster |
| linspace: endpoint=False | 512 samples | 2,579.1 | 308.4 | 8.36× faster |
| indices | 2 × 2 | 1,491.7 | 178.1 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 607.9 | 72.5 | 8.38× faster |
| linspace: retstep=True | 512 samples | 2,800.0 | 333.3 | 8.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 208.0 | 8.41× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,212.5 | 143.8 | 8.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,812.5 | 333.5 | 8.43× faster |
| linspace: dtype=bool | 8 samples | 2,716.7 | 320.9 | 8.47× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 167.0 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.0 | 167.0 | 8.48× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 294,108.8 | 34,633.1 | 8.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 375.0 | 8.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,854.5 | 334.0 | 8.55× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,452.1 | 637.5 | 8.55× faster |
| any | 3 elements | 1,086.5 | 126.7 | 8.58× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,075.0 | 125.0 | 8.60× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,104.2 | 244.0 | 8.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,541.5 | 1,333.5 | 8.66× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,033.3 | 350.0 | 8.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 375.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 167.0 | 8.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,042.0 | 458.0 | 8.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 167.0 | 8.86× faster |
| interp.periodic | 3 elements | 5,062.5 | 570.6 | 8.87× faster |
| linspace: endpoint=False | 8 samples | 2,187.5 | 245.8 | 8.90× faster |
| linspace: retstep=True | 8 samples | 2,387.5 | 266.7 | 8.95× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,282.1 | 142.5 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 458.0 | 9.01× faster |
| distance | 3 elements | 932.0 | 102.6 | 9.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 208.5 | 9.09× faster |
| Output reuse: take | 512 × 3, float64 | 3,914.5 | 425.0 | 9.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 208.0 | 9.22× faster |
| 3D vector distance | pre-existing rows | 931.4 | 100.6 | 9.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,145.8 | 2,170.8 | 9.28× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,166.7 | 125.0 | 9.33× faster |
| amax | 3 elements | 804.1 | 86.1 | 9.34× faster |
| amin | 3 elements | 822.3 | 87.7 | 9.38× faster |
| sum | 3 elements | 846.7 | 90.1 | 9.40× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,326.0 | 140.0 | 9.47× faster |
| 2D vector distance | pre-existing rows | 932.1 | 97.8 | 9.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,958.0 | 625.0 | 9.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,959.0 | 625.0 | 9.53× faster |
| nansum | 1,024 elements, finite/NaN | 4,171.9 | 435.8 | 9.57× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,527.1 | 159.2 | 9.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 625.0 | 9.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,042.0 | 625.0 | 9.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,398.3 | 1,177.5 | 9.68× faster |
| linspace | 1,024 elements | 2,996.5 | 308.9 | 9.70× faster |
| isposinf | 3 elements | 1,005.0 | 103.5 | 9.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 167.0 | 9.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,154.1 | 220.8 | 9.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,118.8 | 216.7 | 9.78× faster |
| roll | 1,024 elements | 3,467.5 | 353.3 | 9.81× faster |
| clip | 3 elements | 1,160.6 | 117.8 | 9.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.5 | 167.0 | 9.98× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,627.1 | 162.5 | 10.01× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,217.7 | 120.4 | 10.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,354.5 | 625.0 | 10.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,375.0 | 625.0 | 10.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,786.5 | 464.2 | 10.31× faster |
| Output reuse: mean | 8 × 3, float64 | 2,035.5 | 195.8 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,312.5 | 604.5 | 10.44× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.8 | 100.0 | 10.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,795.9 | 170.8 | 10.51× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,633.3 | 154.2 | 10.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,208.5 | 208.0 | 10.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 584.0 | 10.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,250.0 | 208.0 | 10.82× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,639.6 | 151.5 | 10.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,233.4 | 666.7 | 10.85× faster |
| 2D vector length (norm) | pre-existing rows | 661.6 | 60.7 | 10.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,270.5 | 208.0 | 10.92× faster |
| 3D vector length (norm) | pre-existing rows | 663.2 | 60.5 | 10.96× faster |
| mean | 3 elements | 1,379.2 | 124.6 | 11.07× faster |
| linalg.norm | 3 elements | 675.7 | 60.5 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 208.0 | 11.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,334.0 | 208.0 | 11.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 187.5 | 11.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,391.7 | 1,250.0 | 11.51× faster |
| any | 1,024 elements | 1,483.8 | 126.9 | 11.69× faster |
| random.randint | 3 elements | 2,178.8 | 185.6 | 11.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 2,958.0 | 250.0 | 11.83× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,441.2 | 120.2 | 11.99× faster |
| all | 3 elements | 1,053.1 | 86.6 | 12.16× faster |
| interp | 1,024 elements | 4,849.0 | 398.1 | 12.18× faster |
| Output reuse: var | 8 × 3, float64 | 4,950.0 | 404.2 | 12.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,687.5 | 458.5 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,708.5 | 458.5 | 12.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,708.0 | 458.0 | 12.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,458.4 | 116.7 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,750.0 | 459.0 | 12.53× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,364.2 | 108.8 | 12.54× faster |
| unique: return counts | 8 elements | 4,312.5 | 341.6 | 12.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,166.5 | 250.0 | 12.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,550.0 | 197.9 | 12.89× faster |
| roll | 3 elements | 3,264.8 | 252.3 | 12.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 250.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 458.0 | 13.10× faster |
| determinant | 3 × 3 | 1,423.9 | 108.5 | 13.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,021.0 | 458.0 | 13.15× faster |
| Output reuse: std | 8 × 3, float64 | 5,260.4 | 400.0 | 13.15× faster |
| argwhere | 3 elements | 1,231.3 | 93.2 | 13.21× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,168.7 | 2,283.3 | 13.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,062.0 | 458.0 | 13.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,062.5 | 458.0 | 13.24× faster |
| linalg.det | 3 × 3 | 1,450.6 | 108.7 | 13.34× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,741.6 | 2,254.2 | 13.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.5 | 250.0 | 13.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,417.0 | 250.0 | 13.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,166.0 | 375.0 | 13.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,543.7 | 545.9 | 13.82× faster |
| tile | 3 elements | 1,605.6 | 116.0 | 13.84× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,381.7 | 4,272.3 | 13.90× faster |
| normalize | 3 elements | 1,082.3 | 77.3 | 14.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,917.0 | 208.0 | 14.02× faster |
| 3D vector normalization | pre-existing rows | 1,086.5 | 77.1 | 14.09× faster |
| linspace | 3 elements | 2,289.2 | 162.2 | 14.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,825.0 | 129.2 | 14.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.0 | 375.0 | 14.22× faster |
| Arguments: unique equal nan | 8 elements | 4,275.0 | 300.0 | 14.25× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,995.8 | 139.4 | 14.32× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,066.7 | 2,279.2 | 14.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,723.0 | 1,841.6 | 14.51× faster |
| 2D vector normalization | pre-existing rows | 1,084.6 | 74.4 | 14.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,966.7 | 1,845.8 | 14.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,916.5 | 333.0 | 14.76× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,375.0 | 2,256.3 | 14.79× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,678.3 | 180.8 | 14.81× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 333.0 | 14.89× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,233.3 | 348.0 | 15.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,145.5 | 209.0 | 15.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 209.0 | 15.15× faster |
| Arguments: unique options | 8 elements | 7,514.6 | 493.8 | 15.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,785.4 | 441.7 | 15.36× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,745.8 | 437.5 | 15.42× faster |
| Arguments: var correction | 8 × 3, float64 | 5,029.1 | 325.0 | 15.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,531.3 | 1,816.7 | 15.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,533.3 | 1,816.7 | 15.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,331.2 | 148.0 | 15.75× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,791.6 | 800.0 | 15.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 333.5 | 15.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,216.7 | 1,575.0 | 16.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,417.0 | 333.0 | 16.27× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,610.5 | 1,570.9 | 16.30× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,541.5 | 333.0 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,983.3 | 297.9 | 16.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,364.0 | 1,632.3 | 16.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,625.0 | 334.0 | 16.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,625.0 | 333.0 | 16.89× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,549.9 | 1,547.9 | 17.15× faster |
| random.seed | seed value | 1,511.5 | 88.1 | 17.16× faster |
| nanmin | 3 elements, finite/NaN | 1,531.7 | 89.2 | 17.17× faster |
| nanmax | 3 elements, finite/NaN | 1,530.0 | 89.0 | 17.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,533.4 | 320.8 | 17.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,868.8 | 1,545.9 | 17.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 167.0 | 17.47× faster |
| Arguments: std correction | 8 × 3, float64 | 5,350.0 | 302.1 | 17.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 208.0 | 17.73× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,287.5 | 295.8 | 17.88× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,902.0 | 691.7 | 18.65× faster |
| Array protocol: contains | 3 int64 elements | 945.3 | 50.2 | 18.83× faster |
| unique | 3 elements | 3,562.5 | 184.2 | 19.34× faster |
| nansum | 3 elements, finite/NaN | 2,121.7 | 94.2 | 22.52× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,167.3 | 180.2 | 23.13× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,077.1 | 165.6 | 24.62× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 27,566.7 | 1,117.3 | 24.67× faster |
| unique | 1,024 elements | 13,293.8 | 511.6 | 25.98× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,752.0 | 570.8 | 27.60× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,181.5 | 1,297.3 | 28.66× faster |
| unique: axis=0, return index | 8 × 2 | 12,820.8 | 427.0 | 30.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,768.8 | 587.5 | 30.24× faster |
| unique: axis=0, return counts | 512 × 2 | 123,714.6 | 3,872.9 | 31.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,631.3 | 5,300.0 | 32.38× faster |
| unique: axis=0, return counts | 8 × 2 | 14,475.0 | 429.2 | 33.73× faster |
| isclose | 3 elements | 7,398.8 | 216.0 | 34.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 139,045.8 | 3,939.6 | 35.29× faster |
| std | 3 elements | 4,699.0 | 123.1 | 38.17× faster |
| unique: axis=0, return index | 512 × 2 | 131,556.3 | 3,360.4 | 39.15× faster |
| var | 3 elements | 4,431.9 | 95.6 | 46.36× faster |
| allclose | 3 elements | 8,280.0 | 123.5 | 67.04× faster |
| cross | 3 elements | 9,554.0 | 81.5 | 117.23× faster |
| 3D vector cross product | pre-existing rows | 9,395.6 | 80.1 | 117.30× faster |
| Array protocol: repr | 3 int64 elements | 9,860.1 | 80.6 | 122.33× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 24,874.8 | 153.3 | 162.26× faster |
| coplanar | 4 points | 11,528.8 | 48.3 | 238.69× faster |
| coplanar | 1,024 points | 692,644.2 | 1,081.3 | 640.57× faster |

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
