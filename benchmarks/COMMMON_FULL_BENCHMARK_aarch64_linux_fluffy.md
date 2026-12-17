# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 20:07 MST on **fluffy**

**4406 benchmark measurements** · **2203 NumPy comparisons**

nvarray faster than NumPy: **2160/2203**
Median nvarray vs NumPy: **2.30× faster** · Average nvarray vs NumPy: **3.90× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,828.5 | 34,048.1 | 2.88× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,517.5 | 29,110.5 | 2.53× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,760.0 | 33,989.1 | 2.30× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,873.5 | 33,371.6 | 2.24× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,840.0 | 22,784.5 | 1.92× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 348.0 | 612.5 | 1.76× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,959.5 | 7,574.5 | 1.53× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,052.5 | 7,446.0 | 1.47× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,100.0 | 7,476.0 | 1.47× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 403.0 | 580.5 | 1.44× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 396.0 | 569.0 | 1.44× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,929.0 | 15,226.5 | 1.39× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 399.5 | 549.0 | 1.37× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,703.5 | 11,644.0 | 1.34× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 339.5 | 444.5 | 1.31× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,375.5 | 15,810.5 | 1.28× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 336.0 | 420.5 | 1.25× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 329.0 | 407.5 | 1.24× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 330.0 | 408.5 | 1.24× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 363.5 | 445.0 | 1.22× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 564.5 | 664.5 | 1.18× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 350.0 | 405.5 | 1.16× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,232.5 | 17,585.5 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,034.0 | 12,724.5 | 1.15× slower |
| fmin **NumPy wins** | 1,024 elements | 490.5 | 561.0 | 1.14× slower |
| fmin.different **NumPy wins** | 1,024 elements | 461.5 | 525.5 | 1.14× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,629.5 | 16,106.5 | 1.10× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 11,459.0 | 12,552.0 | 1.10× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,861.0 | 16,048.5 | 1.08× slower |
| fmax **NumPy wins** | 1,024 elements | 522.5 | 560.5 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 221,421.9 | 237,049.9 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,190.0 | 1,272.5 | 1.07× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,695.0 | 5,871.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,676.5 | 5,812.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 6,003.5 | 6,116.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.0 | 1.01× slower |
| arctan **NumPy wins** | 1,024 elements | 3,468.0 | 3,510.0 | 1.01× slower |
| maximum **NumPy wins** | 1,024 elements | 457.7 | 462.6 | 1.01× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,792.5 | 5,811.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.3 | 56.4 | 1.00× slower |
| minimum | 1,024 elements | 471.2 | 471.1 | 1.00× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,837.5 | 5,830.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.4 | 56.3 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,950.5 | 16,900.0 | 1.00× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,671.0 | 8,622.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 14,000.0 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,702.0 | 8,577.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,718.5 | 8,588.5 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 12,400.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.0 | 21,500.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,250.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 20,000.0 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,208.1 | 70,949.1 | 1.02× faster |
| Array method: min | 1,024 elements | 461.3 | 452.5 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,560.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 10,320.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,700.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.1 | 7,400.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,900.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 19,800.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,925.2 | 8,694.9 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,350.0 | 16,900.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 6,040.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 7,140.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 5,670.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,900.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.0 | 6,250.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,900.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,700.0 | 1.03× faster |
| sinh | 1,024 elements | 6,464.0 | 6,261.5 | 1.03× faster |
| arcsinh | 1,024 elements | 6,894.5 | 6,677.5 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 5,330.0 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,407.5 | 6,192.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.5 | 15,450.0 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,360.5 | 6,141.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,370.5 | 6,149.5 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 10,630.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,790.0 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,671.0 | 8,343.5 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,600.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 12,500.0 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,281.5 | 1,232.0 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 12,300.0 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,668.0 | 8,328.5 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,141.5 | 8,777.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,385.5 | 6,127.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| arccos | 1,024 elements | 4,533.1 | 4,340.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,668.6 | 80,984.6 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,439.0 | 16,671.0 | 1.05× faster |
| log1p | 1,024 elements | 5,022.5 | 4,793.0 | 1.05× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,438.5 | 6,138.5 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 12,000.0 | 1.05× faster |
| Array method: max | 1,024 elements | 482.5 | 459.2 | 1.05× faster |
| arcsin | 1,024 elements | 4,102.0 | 3,902.0 | 1.05× faster |
| Array method: tolist | 3 elements | 139.0 | 132.2 | 1.05× faster |
| sin | 1,024 elements | 4,149.7 | 3,943.4 | 1.05× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,465.0 | 6,143.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 5,500.1 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,855.0 | 5,550.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 9,550.0 | 1.06× faster |
| cos | 1,024 elements | 4,444.2 | 4,191.3 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 9,100.0 | 1.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 810.0 | 1.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 800.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 9,400.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 11,600.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,931.0 | 3,685.5 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,000.0 | 1.07× faster |
| tan | 1,024 elements | 4,606.4 | 4,313.7 | 1.07× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,737.0 | 3,478.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,327.6 | 85,484.1 | 1.08× faster |
| true divide | 1,024 elements | 477.6 | 439.5 | 1.09× faster |
| sin out | 512 elements | 2,360.0 | 2,170.0 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.5 | 213.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,350.0 | 11,300.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 11,300.0 | 1.10× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,213.0 | 8,395.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 105.1 | 95.4 | 1.10× faster |
| log10 | 1,024 elements | 5,639.5 | 5,095.5 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,700.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| divide | 1,024 elements | 490.3 | 440.6 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 8,800.0 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 253.1 | 226.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,570.1 | 64,919.6 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 8,700.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,600.0 | 1.13× faster |
| trunc | 1,024 elements | 430.5 | 381.5 | 1.13× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,584.0 | 16,402.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 1,860.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 690.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,336.1 | 50,915.6 | 1.15× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,928.0 | 4,295.5 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,289.5 | 18,419.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| Array method: ravel | 3 elements | 113.2 | 97.4 | 1.16× faster |
| power | 1,024 elements | 7,203.9 | 6,185.1 | 1.16× faster |
| pow | 1,024 elements | 7,200.4 | 6,180.2 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 182.9 | 156.7 | 1.17× faster |
| bincount | 1,024 elements | 1,251.0 | 1,071.5 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 8,660.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 154.5 | 132.0 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 390.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 185.5 | 157.0 | 1.18× faster |
| Array method: transpose | 3 elements | 187.0 | 157.5 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,500.5 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,500.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 6,120.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 282.5 | 236.9 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| logical and | 1,024 elements | 846.9 | 708.3 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,500.0 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.5 | 8,450.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 4,365.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,964.0 | 4,063.5 | 1.22× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,743.5 | 11,244.0 | 1.22× faster |
| Output reuse: rint | 512 × 3, float64 | 465.0 | 380.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,443.1 | 1,178.5 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| sqrt out | 512 elements | 500.0 | 405.0 | 1.23× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| Arguments: bincount weights | 512 elements | 930.1 | 750.0 | 1.24× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,541.5 | 2,851.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,650.0 | 1.25× faster |
| log2 | 1,024 elements | 3,686.5 | 2,956.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 999.9 | 800.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,220.0 | 1.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,225.5 | 6,558.5 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,300.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,155.0 | 21,285.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,900.0 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,170.1 | 21,265.1 | 1.28× faster |
| log | 1,024 elements | 3,890.5 | 3,028.0 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,600.0 | 1.29× faster |
| hypot | 1,024 elements | 4,524.2 | 3,507.0 | 1.29× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,351.5 | 5,683.5 | 1.29× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 47,502.6 | 36,710.6 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,550.0 | 1.29× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 350.5 | 270.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,700.0 | 1.30× faster |
| Array method: reshape | 3 elements | 181.3 | 139.5 | 1.30× faster |
| sqrt | 1,024 elements | 620.1 | 476.2 | 1.30× faster |
| exp | 1,024 elements | 3,182.5 | 2,441.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| right shift | 1,024 elements | 586.1 | 447.7 | 1.31× faster |
| ptp | 1,024 elements | 1,659.0 | 1,265.5 | 1.31× faster |
| random.rand | 1,024 elements | 3,774.0 | 2,877.5 | 1.31× faster |
| Array method: ravel | 1,024 elements | 123.9 | 94.3 | 1.31× faster |
| unique | 1,024 elements | 8,182.3 | 6,222.7 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,995.0 | 21,255.1 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,015.1 | 21,235.1 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| operator.right shift | 1,024 elements | 565.0 | 427.9 | 1.32× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,495.1 | 21,320.1 | 1.34× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 351.5 | 262.5 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 1,030.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,500.0 | 1.34× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,768.0 | 3,555.0 | 1.34× faster |
| Column-major output: add | 16 × 8, float64, transposed | 355.5 | 265.0 | 1.34× faster |
| floor | 1,024 elements | 384.1 | 286.3 | 1.34× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 380.0 | 1.34× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 445,716.4 | 331,848.6 | 1.34× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,925.0 | 3,661.0 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,700.0 | 21,290.0 | 1.35× faster |
| zeros | 1,024 elements | 203.6 | 150.2 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,900.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,500.0 | 1.36× faster |
| ceil | 1,024 elements | 383.6 | 281.4 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,200.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,070.0 | 21,280.0 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 340.0 | 1.37× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,370.0 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,205.5 | 1,612.0 | 1.37× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,383.1 | 1,007.3 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 4,000.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,610.0 | 21,365.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| count nonzero | 1,024 elements | 532.5 | 382.0 | 1.39× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 334,260.6 | 239,624.7 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,730.0 | 9,830.0 | 1.40× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 343.0 | 245.5 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 1,285.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,620.0 | 263,450.7 | 1.41× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.5 | 244.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,790.0 | 9,760.0 | 1.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 920.0 | 1.41× faster |
| Column-major output: less | 16 × 8, float64, transposed | 347.5 | 245.5 | 1.42× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,869.5 | 4,143.5 | 1.42× faster |
| logical xor | 1,024 elements | 911.3 | 643.1 | 1.42× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 670.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| isfinite | 1,024 elements | 407.5 | 287.0 | 1.42× faster |
| isnan | 1,024 elements | 422.0 | 297.0 | 1.42× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 347.0 | 244.0 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,054.0 | 1,443.5 | 1.42× faster |
| Output reuse: expm1 | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 346.0 | 243.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,890.1 | 9,730.1 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 347.0 | 243.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 290.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 8,300.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,300.0 | 1.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.0 | 332.0 | 1.43× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 380.0 | 265.0 | 1.43× faster |
| abs | 1,024 elements | 391.6 | 272.6 | 1.44× faster |
| absolute | 1,024 elements | 391.9 | 272.8 | 1.44× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 660.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,390.0 | 7,211.0 | 1.44× faster |
| Column-major output: add | 16 × 8, int64, transposed | 354.5 | 246.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,550.0 | 8,000.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| integer equal | 1,024 elements, int64 | 396.1 | 273.9 | 1.45× faster |
| isinf | 1,024 elements | 417.0 | 288.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 8,000.0 | 1.45× faster |
| argmax | 1,024 elements | 1,075.0 | 741.0 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 375.5 | 258.5 | 1.45× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 362.0 | 249.0 | 1.45× faster |
| integer negative | 1,024 elements, int64 | 379.1 | 260.5 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 760.0 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 390.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,050.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,050.0 | 1.46× faster |
| empty | 1,024 elements | 154.6 | 105.6 | 1.46× faster |
| empty | 3 elements | 124.8 | 85.1 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| square | 1,024 elements | 458.0 | 311.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| negative | 1,024 elements | 406.2 | 274.9 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 383.5 | 259.5 | 1.48× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,589.0 | 1,074.5 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| nvarray | 1,024 elements | 213.4 | 143.9 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,892.2 | 1,948.8 | 1.48× faster |
| subtract | 1,024 elements | 456.4 | 305.8 | 1.49× faster |
| divmod | 1,024 elements | 5,459.5 | 3,657.5 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,150.0 | 4,120.0 | 1.49× faster |
| logical not | 1,024 elements | 714.1 | 478.1 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 384.0 | 257.0 | 1.49× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 484,399.9 | 323,956.5 | 1.50× faster |
| add | 1,024 elements | 451.5 | 301.7 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,213.7 | 810.9 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 599.9 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,490.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,995.0 | 3,320.0 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,293.0 | 3,518.0 | 1.50× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,876.0 | 5,230.5 | 1.51× faster |
| nvarray | 3 elements | 128.9 | 85.6 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 520.0 | 1.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,030.0 | 4,640.0 | 1.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 835.0 | 550.0 | 1.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 1,350.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| integer floor divide | 1,024 elements, int64 | 1,313.6 | 863.3 | 1.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,865.0 | 5,160.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,900.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 1,906.9 | 1,248.6 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 255.0 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,155.0 | 4,020.1 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 235.0 | 1.53× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,202.5 | 4,047.5 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,167.0 | 9,884.0 | 1.53× faster |
| multiply | 1,024 elements | 456.5 | 297.1 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 735.0 | 1.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| zeros | 3 elements | 128.5 | 83.4 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,112.0 | 3,301.0 | 1.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,550.0 | 1.55× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,489.0 | 3,535.0 | 1.55× faster |
| integer absolute | 1,024 elements, int64 | 442.4 | 284.8 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 540.0 | 1.56× faster |
| rint | 1,024 elements | 424.5 | 272.5 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,720.0 | 1.56× faster |
| equal | 1,024 elements | 420.4 | 269.8 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| iterable | 1,024 elements | 111.0 | 71.0 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 550.0 | 1.56× faster |
| sign | 1,024 elements | 747.4 | 476.2 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,500.0 | 1.57× faster |
| iterable | 3 elements | 110.0 | 70.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,750.0 | 8,100.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,651.8 | 1,049.2 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,800.0 | 1.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,600.0 | 1.58× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 497,571.9 | 315,154.6 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,100.0 | 1.58× faster |
| integer remainder | 1,024 elements, int64 | 1,870.6 | 1,182.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 950.0 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 395.5 | 249.5 | 1.59× faster |
| random.uniform | 1,024 elements | 4,751.0 | 2,997.0 | 1.59× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.8 | 146.2 | 1.59× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| integer mod | 1,024 elements, int64 | 1,746.7 | 1,100.7 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 4,460.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 7,800.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,795.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 405.3 | 254.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,500.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 6,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 399.4 | 249.5 | 1.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 785.0 | 490.0 | 1.60× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,635.0 | 1,020.0 | 1.60× faster |
| Array method: copy | 1,024 elements | 305.4 | 190.5 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 6,200.0 | 1.60× faster |
| floor divide | 1,024 elements | 5,103.2 | 3,179.8 | 1.60× faster |
| Array method: all | 1,024 elements | 780.5 | 485.7 | 1.61× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 900.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,199.0 | 1,363.0 | 1.61× faster |
| greater | 1,024 elements | 427.1 | 264.6 | 1.61× faster |
| less equal | 1,024 elements | 450.6 | 278.8 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,350.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 7,200.0 | 1.62× faster |
| Output reuse: isinf | 512 × 3, float64 | 455.0 | 280.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 6,200.0 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 405.1 | 248.6 | 1.63× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,620.9 | 1,606.1 | 1.63× faster |
| remainder | 1,024 elements | 5,156.9 | 3,153.1 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| left shift | 1,024 elements | 573.6 | 350.5 | 1.64× faster |
| around.decimals | 1,024 elements | 2,213.0 | 1,352.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,750.0 | 2,900.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,250.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Array method: astype | 1,024 elements | 461.7 | 280.2 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 710.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,850.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| pow | 3 elements | 273.9 | 165.9 | 1.65× faster |
| less | 1,024 elements | 447.0 | 270.5 | 1.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 790.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 549.6 | 331.4 | 1.66× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 235.0 | 1.66× faster |
| greater equal | 1,024 elements | 445.5 | 268.3 | 1.66× faster |
| fmin | 3 elements | 267.5 | 161.0 | 1.66× faster |
| radians | 3 elements | 223.9 | 134.6 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 411.2 | 247.1 | 1.66× faster |
| subtract | 3 elements | 254.9 | 153.1 | 1.66× faster |
| add | 3 elements | 255.7 | 153.5 | 1.67× faster |
| bitwise not | 1,024 elements | 470.1 | 282.1 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| deg2rad | 3 elements | 225.4 | 135.0 | 1.67× faster |
| mod | 1,024 elements | 5,174.6 | 3,096.2 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,800.0 | 1.68× faster |
| integer abs | 1,024 elements, int64 | 434.1 | 258.5 | 1.68× faster |
| random.seed | seed value | 1,601.0 | 952.5 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| array | 3 elements | 230.3 | 136.9 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 439.8 | 261.1 | 1.68× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 730.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 420.2 | 249.3 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.2 | 248.7 | 1.69× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 882.5 | 523.0 | 1.69× faster |
| bitwise invert | 1,024 elements | 468.1 | 277.4 | 1.69× faster |
| multiply | 3 elements | 255.2 | 151.2 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 7,100.0 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 658.3 | 389.3 | 1.69× faster |
| fmax | 3 elements | 265.5 | 157.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 419.9 | 248.1 | 1.69× faster |
| trunc | 3 elements | 241.5 | 142.5 | 1.69× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 850.5 | 501.5 | 1.70× faster |
| take | 1,024 elements | 1,344.5 | 792.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| integer add | 1,024 elements, int64 | 528.9 | 310.3 | 1.70× faster |
| vecdot | 1,024 elements | 844.0 | 495.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| argmin | 1,024 elements | 1,072.5 | 627.5 | 1.71× faster |
| fabs | 3 elements | 247.0 | 144.5 | 1.71× faster |
| invert | 1,024 elements | 475.0 | 277.8 | 1.71× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 719.0 | 420.0 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 485.7 | 283.6 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.4 | 282.1 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| remainder | 3 elements | 261.5 | 152.5 | 1.71× faster |
| bitwise and | 1,024 elements | 509.7 | 297.2 | 1.72× faster |
| mod | 3 elements | 261.9 | 152.7 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,550.0 | 900.0 | 1.72× faster |
| operator.left shift | 1,024 elements | 526.3 | 304.6 | 1.73× faster |
| bitwise or | 1,024 elements | 516.9 | 297.9 | 1.74× faster |
| integer divmod | 1,024 elements, int64 | 2,147.8 | 1,237.6 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 435.1 | 249.9 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,350.0 | 1.74× faster |
| power | 3 elements | 287.2 | 164.5 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 484.7 | 277.4 | 1.75× faster |
| Array method: copy | 3 elements | 169.5 | 96.9 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| fromiter | 3 elements | 434.0 | 247.5 | 1.75× faster |
| not equal | 1,024 elements | 465.4 | 265.4 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.6 | 279.6 | 1.75× faster |
| Array method: flatten | 1,024 elements | 377.0 | 214.4 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,513.0 | 1,996.0 | 1.76× faster |
| bitwise xor | 1,024 elements | 522.4 | 296.8 | 1.76× faster |
| operator.xor | 1,024 elements | 489.8 | 277.7 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,429.2 | 2,506.5 | 1.77× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,476.0 | 13,220.0 | 1.78× faster |
| count nonzero | 16,384 values, packed bool | 812.5 | 457.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 450.0 | 1.78× faster |
| isclose | 128 × 128, strided float64, broadcast column | 46,367.9 | 26,033.0 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,684.0 | 6,556.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 1,360.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.1 | 1,140.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 470.3 | 262.6 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 441.2 | 246.1 | 1.79× faster |
| integer operator.invert | 1,024 elements, int64 | 459.1 | 256.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| square | 3 elements | 251.5 | 139.5 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 645.2 | 357.5 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| ndim | 3 elements | 160.0 | 88.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,888.0 | 13,726.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 2,150.0 | 1.81× faster |
| concatenate | 3 elements | 387.5 | 213.5 | 1.81× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 325.0 | 1.82× faster |
| empty like | 3 elements | 202.5 | 111.5 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 422.6 | 232.6 | 1.82× faster |
| allclose | 128 × 128, strided float64, broadcast column | 46,827.1 | 25,759.0 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 453.4 | 249.3 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| signbit | 3 elements | 244.5 | 134.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 1,341.9 | 735.3 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| arcsinh | 3 elements | 253.0 | 138.5 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,100.0 | 1.83× faster |
| Array method: flatten | 3 elements | 190.1 | 103.8 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 310.0 | 1.84× faster |
| isinf | 3 elements | 254.0 | 138.0 | 1.84× faster |
| Output reuse: negative | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| logical or | 1,024 elements | 836.9 | 452.8 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.1 | 150.9 | 1.85× faster |
| ndim | 1,024 elements | 160.0 | 86.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 6,000.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 6,800.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 596.3 | 321.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 7,000.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 98.5 | 1.86× faster |
| concatenate | 1,024 elements | 750.0 | 402.5 | 1.86× faster |
| sinh | 3 elements | 253.5 | 136.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| isnan | 3 elements | 255.5 | 136.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 5,900.5 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 278.1 | 148.4 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.4 | 150.9 | 1.88× faster |
| degrees | 3 elements | 230.1 | 122.4 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| frombuffer.writable | 3 elements | 184.5 | 98.0 | 1.88× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,111.5 | 4,308.5 | 1.88× faster |
| divide | 3 elements | 250.9 | 133.2 | 1.88× faster |
| log10 | 3 elements | 260.0 | 138.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D vector addition | pre-existing rows | 279.6 | 148.3 | 1.89× faster |
| rad2deg | 3 elements | 232.7 | 123.4 | 1.89× faster |
| true divide | 3 elements | 249.6 | 132.3 | 1.89× faster |
| floor divide | 3 elements | 265.7 | 140.8 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 280.4 | 148.2 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.0 | 375.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.0 | 3,300.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 6,700.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,950.0 | 1.90× faster |
| 3D vector addition | pre-existing rows | 280.4 | 147.6 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 200.0 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,550.0 | 1.90× faster |
| signbit | 1,024 elements | 395.0 | 207.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| arcsin | 3 elements | 244.0 | 128.0 | 1.91× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 990.0 | 1.91× faster |
| log1p | 3 elements | 243.5 | 127.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| 3D vector component-wise division | pre-existing rows | 272.4 | 142.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| isfinite | 3 elements | 258.0 | 134.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,594.9 | 828.3 | 1.93× faster |
| expm1 | 3 elements | 242.0 | 125.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,220.0 | 1,150.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,526.5 | 6,481.5 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| integer add | 3 elements, int64 | 264.6 | 136.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,600.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| arctan2 | 3 elements | 270.8 | 137.9 | 1.96× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 150.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 237.0 | 120.5 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.9 | 762.2 | 1.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 575.0 | 290.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,000.0 | 1.98× faster |
| exp | 3 elements | 239.0 | 120.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,050.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 4,089.0 | 2,056.7 | 1.99× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,229.5 | 1,623.0 | 1.99× faster |
| log2 | 3 elements | 243.0 | 122.0 | 1.99× faster |
| Array method: astype | 3 elements | 221.9 | 111.2 | 2.00× faster |
| log | 3 elements | 256.5 | 128.5 | 2.00× faster |
| operator.divmod | 3 elements | 564.8 | 282.9 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 899.9 | 2.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,155.0 | 15,065.1 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,750.0 | 3,850.0 | 2.01× faster |
| copy | 3 elements | 297.5 | 147.5 | 2.02× faster |
| fmin.different | 3 elements | 237.0 | 117.5 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,739.3 | 860.6 | 2.02× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,248.7 | 616.3 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 315.0 | 2.03× faster |
| unique: return counts | 512 elements | 7,580.0 | 3,730.0 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 5,700.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,700.0 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,302.0 | 1,129.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| logical xor | 3 elements | 267.4 | 130.9 | 2.04× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,903.0 | 2,398.5 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 383.5 | 187.5 | 2.05× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,458.5 | 710.0 | 2.05× faster |
| arctan | 3 elements | 254.0 | 123.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 467.0 | 226.5 | 2.06× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,000.0 | 15,030.1 | 2.06× faster |
| column stack | 1,024 elements | 1,724.5 | 836.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.0 | 3,350.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 620.0 | 2.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 705.5 | 338.0 | 2.09× faster |
| integer multiply | 3 elements, int64 | 268.2 | 128.4 | 2.09× faster |
| linalg.norm | 1,024 elements | 1,252.9 | 598.7 | 2.09× faster |
| logical or | 3 elements | 280.4 | 133.9 | 2.09× faster |
| integer subtract | 3 elements, int64 | 278.6 | 133.0 | 2.09× faster |
| empty like | 1,024 elements | 238.0 | 113.5 | 2.10× faster |
| integer pow | 3 elements, int64 | 260.5 | 124.2 | 2.10× faster |
| bitwise or | 3 elements | 252.2 | 120.1 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| integer divide | 1,024 elements, int64 | 1,387.5 | 659.1 | 2.11× faster |
| normalize | 1,024 elements | 1,879.7 | 892.8 | 2.11× faster |
| copy | 1,024 elements | 493.0 | 233.5 | 2.11× faster |
| bitwise and | 3 elements | 253.9 | 120.2 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,500.0 | 3,550.0 | 2.11× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 510.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| floor | 3 elements | 229.2 | 108.2 | 2.12× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 950.5 | 448.5 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| integer less | 3 elements, int64 | 245.3 | 115.1 | 2.13× faster |
| bitwise xor | 3 elements | 255.5 | 119.8 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,265.1 | 15,090.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| less equal | 3 elements | 269.2 | 125.4 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 262.2 | 121.8 | 2.15× faster |
| integer equal | 3 elements, int64 | 240.9 | 111.7 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| sin | 3 elements | 229.6 | 106.2 | 2.16× faster |
| logical and | 3 elements | 275.1 | 127.2 | 2.16× faster |
| right shift | 3 elements | 257.0 | 118.8 | 2.16× faster |
| squared length | 16,384 values, packed bool | 814.5 | 376.5 | 2.16× faster |
| rint | 3 elements | 235.0 | 108.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,250.0 | 7,500.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| ceil | 3 elements | 230.4 | 106.3 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 410.0 | 189.0 | 2.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,560.0 | 15,005.1 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,750.0 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 700.0 | 2.17× faster |
| logical not | 3 elements | 227.7 | 104.8 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 230.0 | 2.17× faster |
| where | 1,024 elements | 1,057.1 | 485.8 | 2.18× faster |
| isscalar | 3 elements | 530.5 | 243.5 | 2.18× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,542.0 | 7,127.0 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 412.5 | 189.0 | 2.18× faster |
| isscalar | 1,024 elements | 534.0 | 244.5 | 2.18× faster |
| integer not equal | 3 elements, int64 | 241.4 | 110.2 | 2.19× faster |
| hypot | 3 elements | 255.7 | 116.6 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,450.0 | 7,500.0 | 2.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 825.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,200.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 239.4 | 109.0 | 2.20× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 413.0 | 188.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 5,800.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 271.6 | 123.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer mod | 3 elements, int64 | 258.1 | 117.3 | 2.20× faster |
| tan | 3 elements | 231.2 | 104.9 | 2.20× faster |
| cos | 3 elements | 232.2 | 105.3 | 2.21× faster |
| less | 3 elements | 278.2 | 126.1 | 2.21× faster |
| size | 3 elements | 197.5 | 89.5 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,800.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| integer greater | 3 elements, int64 | 241.4 | 109.2 | 2.21× faster |
| integer less equal | 3 elements, int64 | 241.7 | 109.3 | 2.21× faster |
| greater equal | 3 elements | 260.5 | 117.8 | 2.21× faster |
| integer negative | 3 elements, int64 | 227.4 | 102.8 | 2.21× faster |
| integer power | 3 elements, int64 | 269.6 | 121.8 | 2.21× faster |
| bitwise not | 3 elements | 223.6 | 100.9 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,101.5 | 945.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 7,100.0 | 2.23× faster |
| integer remainder | 3 elements, int64 | 258.6 | 116.2 | 2.23× faster |
| left shift | 3 elements | 276.2 | 124.0 | 2.23× faster |
| equal | 3 elements | 259.3 | 116.4 | 2.23× faster |
| not equal | 3 elements | 259.4 | 116.4 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 243.3 | 109.0 | 2.23× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,141.9 | 21,531.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| bitwise invert | 3 elements | 225.1 | 100.4 | 2.24× faster |
| arccos | 3 elements | 230.8 | 102.7 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.1 | 179.6 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 268.3 | 119.0 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 264.0 | 117.0 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 930.0 | 2.26× faster |
| size | 1,024 elements | 201.0 | 89.0 | 2.26× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 375.0 | 166.0 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 263.9 | 116.7 | 2.26× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| greater | 3 elements | 260.9 | 115.3 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 212.6 | 93.8 | 2.27× faster |
| maximum | 3 elements | 258.3 | 113.9 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| invert | 3 elements | 231.0 | 101.6 | 2.27× faster |
| copysign | 3 elements | 257.0 | 113.0 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 114.0 | 2.28× faster |
| minimum | 3 elements | 258.8 | 113.6 | 2.28× faster |
| sqrt | 3 elements | 222.3 | 97.4 | 2.28× faster |
| integer positive | 3 elements, int64 | 216.6 | 94.8 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| atleast 1d | 3 elements | 204.0 | 89.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 216.0 | 93.9 | 2.30× faster |
| reshape | 1,024 elements | 503.0 | 218.5 | 2.30× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 529.0 | 229.5 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,385.0 | 3,200.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,500.0 | 2.31× faster |
| sign | 3 elements | 234.0 | 101.2 | 2.31× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 409.5 | 177.0 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,200.5 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,200.0 | 2.32× faster |
| atleast 2d | 3 elements | 369.0 | 159.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,950.0 | 1,700.0 | 2.32× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,185.0 | 510.0 | 2.32× faster |
| column stack | 3 elements | 1,125.0 | 483.5 | 2.33× faster |
| atleast 2d | 1,024 elements | 373.5 | 160.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,220.0 | 1,378.0 | 2.34× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 445.0 | 2.34× faster |
| Array method: prod | 3 elements | 435.5 | 186.0 | 2.34× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,640.0 | 3,258.5 | 2.34× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 869.5 | 370.5 | 2.35× faster |
| copysign | 1,024 elements | 744.5 | 317.0 | 2.35× faster |
| atleast 1d | 1,024 elements | 208.0 | 88.5 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 733.5 | 311.0 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 263.9 | 111.7 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| arange | 3 elements | 282.1 | 118.7 | 2.38× faster |
| bincount | 3 elements | 251.0 | 105.5 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 277.7 | 116.7 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,113.0 | 467.5 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 227.7 | 95.3 | 2.39× faster |
| integer maximum | 3 elements, int64 | 246.0 | 102.9 | 2.39× faster |
| operator.floordiv | 3 elements | 266.3 | 111.2 | 2.39× faster |
| 3D vector absolute value | pre-existing rows | 228.3 | 95.3 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.5 | 110.8 | 2.40× faster |
| operator.xor | 3 elements | 267.9 | 111.8 | 2.40× faster |
| operator.right shift | 3 elements | 266.8 | 111.3 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.5 | 111.4 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 261.6 | 108.9 | 2.40× faster |
| abs | 3 elements | 229.2 | 95.3 | 2.41× faster |
| result type | 1,024 elements | 164.9 | 68.4 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 232.5 | 96.2 | 2.42× faster |
| absolute | 3 elements | 229.4 | 94.7 | 2.42× faster |
| positive | 3 elements | 229.5 | 94.7 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 264.4 | 109.1 | 2.42× faster |
| negative | 3 elements | 236.1 | 97.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 260.6 | 106.9 | 2.44× faster |
| bool | scalar 3 | 183.0 | 75.0 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 262.3 | 107.5 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,520.0 | 1,030.0 | 2.45× faster |
| frombuffer | 1,024 elements | 220.5 | 90.0 | 2.45× faster |
| nanmax | 1,024 elements, finite/NaN | 1,924.0 | 783.5 | 2.46× faster |
| vstack | 1,024 elements | 1,685.0 | 686.0 | 2.46× faster |
| operator.left shift | 3 elements | 270.2 | 109.9 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: round | 512 × 3, float64 | 965.0 | 390.0 | 2.47× faster |
| searchsorted | 1,024 elements | 10,221.5 | 4,126.5 | 2.48× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 720.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Array method: min | 3 elements | 375.8 | 150.2 | 2.50× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,582.5 | 5,823.0 | 2.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,280.0 | 910.0 | 2.51× faster |
| result type | 3 elements | 171.4 | 68.4 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 783.0 | 311.5 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,410.0 | 2.52× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 480.0 | 2.52× faster |
| integer positive | 1,024 elements, int64 | 460.1 | 182.4 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| integer operator.equal | 3 elements, int64 | 276.2 | 109.2 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 430.0 | 2.53× faster |
| diag | 32 elements | 964.0 | 380.0 | 2.54× faster |
| reshape | 3 elements | 503.0 | 198.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| round.decimals | 3 elements | 1,589.5 | 621.5 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 235.6 | 92.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 699.9 | 2.57× faster |
| unravel index | 1,024 elements | 1,852.5 | 718.5 | 2.58× faster |
| integer operator.positive | 1,024 elements, int64 | 482.3 | 186.4 | 2.59× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 3,900.0 | 2.59× faster |
| frombuffer | 3 elements | 237.0 | 91.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,150.0 | 1,600.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 246.5 | 94.8 | 2.60× faster |
| vstack | 3 elements | 1,257.0 | 483.0 | 2.60× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,708.5 | 6,033.5 | 2.60× faster |
| nanmin | 1,024 elements, finite/NaN | 1,972.0 | 757.0 | 2.61× faster |
| amax | 1,024 elements | 1,163.6 | 445.6 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 7,025.0 | 2,690.0 | 2.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 700.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| amin | 1,024 elements | 1,117.8 | 426.7 | 2.62× faster |
| bool | scalar 1,024 | 186.0 | 71.0 | 2.62× faster |
| unravel index | 3 elements | 561.0 | 214.0 | 2.62× faster |
| Array method: any | 3 elements | 725.0 | 276.5 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 233.4 | 89.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 240.8 | 91.4 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 500.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 108.0 | 2.65× faster |
| full | 1,024 elements | 746.5 | 280.5 | 2.66× faster |
| 2D vector negation | pre-existing rows | 248.9 | 93.4 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| in-place left shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| around.decimals | 3 elements | 1,672.0 | 626.5 | 2.67× faster |
| transpose | 16 × 64 | 315.0 | 118.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,355.0 | 1,630.0 | 2.67× faster |
| diagonal | 32 × 32 | 501.0 | 187.5 | 2.67× faster |
| interp.periodic | 1,024 elements | 24,827.5 | 9,289.0 | 2.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,650.0 | 1,365.0 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 770.0 | 2.68× faster |
| nonzero | 3 elements | 409.5 | 153.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,010.1 | 6,350.0 | 2.68× faster |
| Array method: max | 3 elements | 383.0 | 142.9 | 2.68× faster |
| diag | 3 elements | 764.0 | 284.5 | 2.69× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,736.9 | 38,971.9 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 249.0 | 92.4 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| diagonal | 1 × 3 | 508.5 | 188.0 | 2.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| array equiv | 1,024 elements | 1,364.5 | 502.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 252.5 | 92.3 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,200.0 | 4,800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 799.9 | 2.75× faster |
| array equal | 1,024 elements | 1,134.5 | 411.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 690.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,415.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: less | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| Output reuse: greater | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,760.0 | 1,710.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| count nonzero | 3 elements | 235.5 | 84.5 | 2.79× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,982.0 | 6,090.0 | 2.79× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,335.5 | 836.0 | 2.79× faster |
| eye | 2 × 2 | 751.5 | 269.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 785.0 | 280.0 | 2.80× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| eye | 32 × 32 | 1,040.5 | 369.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,980.0 | 700.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.5 | 4,700.0 | 2.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 810.0 | 2.85× faster |
| ones | 1,024 elements | 780.0 | 273.9 | 2.85× faster |
| outer | 1,024 elements | 6,995.0 | 2,454.5 | 2.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 800.0 | 2.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 830.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,850.0 | 4,500.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,800.0 | 980.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| shape | 3 elements | 198.0 | 69.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| array equiv | 3 elements | 1,058.0 | 368.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 799.9 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 420.0 | 2.88× faster |
| flip | 3 elements | 343.5 | 119.0 | 2.89× faster |
| random.randint | 1,024 elements | 8,739.0 | 3,026.0 | 2.89× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,185.0 | 410.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,650.0 | 570.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 999.9 | 2.90× faster |
| full like | 1,024 elements | 883.0 | 303.0 | 2.91× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 630.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 609.0 | 208.5 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,200.0 | 410.0 | 2.93× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,634.0 | 558.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,150.0 | 2.93× faster |
| flip | 1,024 elements | 344.0 | 117.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,950.0 | 4,400.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,210.0 | 410.0 | 2.95× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,919.1 | 19,539.0 | 2.96× faster |
| divmod | 3 elements | 571.1 | 192.5 | 2.97× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,103.5 | 1,045.5 | 2.97× faster |
| trace | 32 × 32 | 743.0 | 250.0 | 2.97× faster |
| squared distance | 1,024 elements | 1,300.1 | 434.4 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 290.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| squeeze | 1 × 3 | 228.5 | 76.0 | 3.01× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,522.5 | 1,170.0 | 3.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,050.0 | 3.02× faster |
| intp | scalar 1,024 | 213.0 | 70.0 | 3.04× faster |
| int64 | scalar 1,024 | 211.5 | 69.5 | 3.04× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,182.0 | 1,045.5 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 14,960.0 | 4,915.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,600.0 | 3,800.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,600.0 | 3,800.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,674.0 | 547.5 | 3.06× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,682.0 | 549.5 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,350.0 | 3.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 750.0 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,780.0 | 580.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| fliplr | 3 elements | 270.5 | 88.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| clip | 1,024 elements | 1,870.5 | 607.2 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,450.0 | 2,400.0 | 3.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 760.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| trace | 1 × 3 | 745.5 | 239.5 | 3.11× faster |
| int64 | scalar 3 | 218.5 | 70.0 | 3.12× faster |
| intp | scalar 3 | 217.0 | 69.5 | 3.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 775.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,250.0 | 2,000.0 | 3.12× faster |
| fliplr | 1,024 elements | 277.5 | 88.5 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 11,300.0 | 3,600.5 | 3.14× faster |
| diff | 1,024 elements | 1,678.0 | 534.5 | 3.14× faster |
| array equal | 3 elements | 856.0 | 272.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 131.0 | 3.15× faster |
| variable-count repeat | 512 elements, int64, contiguous | 11,350.0 | 3,600.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 450.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,940.0 | 4,730.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| Array method: sum | 1,024 elements | 607.3 | 192.1 | 3.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 490.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| stack | 1,024 elements | 1,793.0 | 565.0 | 3.17× faster |
| Array method: prod | 1,024 elements | 1,688.5 | 531.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,115.1 | 4,750.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,250.0 | 5,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,350.0 | 3.19× faster |
| arange | 1,024 elements | 660.7 | 207.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 417.0 | 130.5 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| linspace: dtype=float64 | 512 samples | 3,490.0 | 1,085.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 650.5 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,500.0 | 5,100.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,050.0 | 3.24× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,002.5 | 12,929.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| Arguments: interp period | 512 elements | 9,650.0 | 2,960.0 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 950.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 950.0 | 3.26× faster |
| all | 1,024 elements | 1,565.2 | 479.6 | 3.26× faster |
| broadcast arrays | 3 elements | 922.0 | 282.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,250.0 | 3.28× faster |
| squared length | 128 values, stepped bool | 221.5 | 67.5 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.1 | 2,100.0 | 3.29× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,653.0 | 503.0 | 3.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 590.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,900.0 | 2,400.0 | 3.29× faster |
| around | 1,024 elements | 925.0 | 280.5 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 4,850.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 4,900.0 | 3.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 640.0 | 3.31× faster |
| broadcast arrays | 1,024 elements | 937.0 | 282.5 | 3.32× faster |
| positive | 1,024 elements | 644.3 | 194.0 | 3.32× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,094.0 | 629.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 435.0 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 19,382.0 | 5,808.9 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| matmul | 1,024 elements | 888.9 | 265.1 | 3.35× faster |
| random.rand | 3 elements | 431.5 | 128.5 | 3.36× faster |
| Arguments: std correction | 512 × 3, float64 | 15,885.1 | 4,730.0 | 3.36× faster |
| flatnonzero | 3 elements | 731.0 | 217.5 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 640.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 481.1 | 142.5 | 3.38× faster |
| round | 1,024 elements | 930.8 | 275.1 | 3.38× faster |
| transpose | 1 × 3 | 400.0 | 118.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,437.1 | 1,304.1 | 3.40× faster |
| moveaxis | 16 × 64 | 2,033.0 | 597.5 | 3.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 760.0 | 3.41× faster |
| Array method: sum | 3 elements | 391.5 | 114.6 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 240.0 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Array method: any | 1,024 elements | 896.0 | 257.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,041.5 | 585.0 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,025.0 | 580.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 799.9 | 3.50× faster |
| diff | 3 elements | 1,361.5 | 388.0 | 3.51× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,045.5 | 1,434.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| identity | 32 × 32 | 1,386.5 | 393.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 8,000.0 | 2,258.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,000.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| ix  | 1,024 elements | 1,657.4 | 466.3 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 630.0 | 3.57× faster |
| linspace: dtype=int64 | 512 samples | 4,220.0 | 1,180.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.0 | 143.5 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 610.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 1,940.0 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| nonzero | 1,024 elements | 2,324.5 | 644.5 | 3.61× faster |
| count nonzero | 128 values, packed bool | 198.5 | 55.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| matmul | 3 elements | 481.6 | 133.3 | 3.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 525.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,550.0 | 1,800.0 | 3.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 520.0 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,450.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.3 | 144.4 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.4 | 143.8 | 3.68× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 270.0 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,510.0 | 3.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 868.5 | 235.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 529.9 | 143.2 | 3.70× faster |
| stack | 3 elements | 1,299.9 | 351.2 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.0 | 144.2 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 270.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.2 | 144.2 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.5 | 145.0 | 3.71× faster |
| integer true divide | 3 elements, int64 | 565.6 | 152.5 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,785.0 | 480.0 | 3.72× faster |
| ones like | 1,024 elements | 1,057.0 | 284.0 | 3.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 580.0 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.8 | 146.4 | 3.73× faster |
| vecdot | 3 elements | 406.5 | 109.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 532.4 | 142.4 | 3.74× faster |
| Output reuse: stack | 8 × 3, float64 | 1,985.0 | 530.0 | 3.75× faster |
| squared length | 128 values, packed bool | 200.5 | 53.5 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,665.0 | 444.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.2 | 145.4 | 3.76× faster |
| flatnonzero | 1,024 elements | 2,796.0 | 741.5 | 3.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| identity | 2 × 2 | 1,117.5 | 295.5 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,384.5 | 5,913.0 | 3.79× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,538.0 | 3,302.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 554.1 | 145.8 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 450.0 | 118.4 | 3.80× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 875.0 | 230.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.3 | 144.2 | 3.81× faster |
| fromiter | 1,024 elements | 13,731.0 | 3,603.0 | 3.81× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,695.0 | 1,231.5 | 3.81× faster |
| linspace: retstep=True | 512 samples | 3,245.0 | 850.0 | 3.82× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 220.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,065.0 | 1,325.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 532.5 | 139.3 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,055.0 | 1,320.0 | 3.83× faster |
| Output reuse: mean | 512 × 3, float64 | 5,990.0 | 1,560.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 559.7 | 145.7 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.1 | 750.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 898.5 | 233.0 | 3.86× faster |
| broadcast shapes | 3 elements | 900.5 | 233.5 | 3.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 790.0 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 435.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 230.0 | 3.87× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,082.8 | 46,528.6 | 3.87× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,678.0 | 433.5 | 3.87× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,711.0 | 442.0 | 3.87× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 857.0 | 221.0 | 3.88× faster |
| distance | 1,024 elements | 1,854.0 | 477.8 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 565.9 | 145.2 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| rollaxis | 1 × 3 | 497.5 | 127.5 | 3.90× faster |
| operator.matmul | 1,024 elements | 940.0 | 240.0 | 3.92× faster |
| linspace: dtype=bool | 512 samples | 3,800.1 | 970.0 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 745.0 | 190.0 | 3.92× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 182,493.3 | 46,496.6 | 3.92× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,150.0 | 3.94× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,717.0 | 5,759.0 | 3.94× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,015.1 | 15,720.5 | 3.94× faster |
| dot | 1,024 elements | 803.2 | 203.6 | 3.94× faster |
| ix  | 3 elements | 1,754.4 | 444.6 | 3.95× faster |
| where | 3 elements | 486.9 | 123.3 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 553.7 | 140.0 | 3.96× faster |
| rollaxis | 16 × 64 | 501.5 | 126.5 | 3.96× faster |
| Output reuse: var | 512 × 3, float64 | 14,475.0 | 3,640.0 | 3.98× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 464.0 | 116.5 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 443.3 | 111.2 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.5 | 112.5 | 4.00× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 852.5 | 212.5 | 4.01× faster |
| inner | 1,024 elements | 963.0 | 240.0 | 4.01× faster |
| 2D vector addition | existing row, tuple as left operand | 450.3 | 112.1 | 4.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 470.0 | 4.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.5 | 110.9 | 4.03× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.7 | 112.6 | 4.03× faster |
| squared length | 1,024 elements | 821.5 | 203.5 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.0 | 112.1 | 4.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 550.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 456.6 | 112.1 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.8 | 111.8 | 4.08× faster |
| deg2rad | 1,024 elements | 1,255.8 | 308.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| integer divide | 3 elements, int64 | 555.4 | 136.0 | 4.08× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,246.0 | 2,994.5 | 4.09× faster |
| repeat | 1,024 elements | 1,871.0 | 457.5 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,111.0 | 6,375.0 | 4.10× faster |
| expand dims | 3 elements | 1,173.5 | 286.5 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| radians | 1,024 elements | 1,261.8 | 307.4 | 4.10× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,053.5 | 6,315.5 | 4.13× faster |
| hstack | 1,024 elements | 1,401.2 | 339.4 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 467.6 | 113.1 | 4.13× faster |
| Arguments: var correction | 512 × 3, float64 | 14,495.0 | 3,505.0 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.9 | 107.9 | 4.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,610.0 | 3,520.0 | 4.15× faster |
| expand dims | 1,024 elements | 1,189.5 | 286.0 | 4.16× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,490.0 | 1,079.5 | 4.16× faster |
| Array method: all | 3 elements | 612.3 | 147.2 | 4.16× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,490.0 | 3,470.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,020.0 | 720.0 | 4.19× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 459.8 | 109.3 | 4.21× faster |
| full | 3 elements | 488.5 | 116.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.4 | 111.8 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.8 | 113.3 | 4.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,750.0 | 1,600.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 477.1 | 112.9 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 478.0 | 113.1 | 4.23× faster |
| broadcast to | 1,024 elements | 1,606.5 | 379.5 | 4.23× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 18,941.5 | 4,473.5 | 4.23× faster |
| meshgrid | two 3-element vectors | 7,341.0 | 1,733.5 | 4.23× faster |
| broadcast to | 3 elements | 1,617.5 | 381.5 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,793.0 | 5,291.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 1,625.0 | 4.34× faster |
| array split | 1,024 elements | 4,428.0 | 1,019.5 | 4.34× faster |
| unique: return index | 512 elements | 9,080.0 | 2,090.0 | 4.34× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,634.0 | 3,132.5 | 4.35× faster |
| interp.unordered | 3 elements | 570.5 | 131.0 | 4.35× faster |
| full like | 3 elements | 622.5 | 142.5 | 4.37× faster |
| cumsum | 1,024 elements | 4,449.0 | 1,015.5 | 4.38× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 54,336.0 | 12,396.5 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 493.4 | 112.5 | 4.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| interp | 3 elements | 563.0 | 128.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,805.1 | 6,310.0 | 4.41× faster |
| indices | 32 × 32 | 2,392.0 | 542.0 | 4.41× faster |
| ravel multi index | 3 elements | 823.0 | 185.5 | 4.44× faster |
| Array protocol: iter | 1,024 int64 elements | 23,209.0 | 5,185.5 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,980.0 | 885.0 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,010.0 | 890.0 | 4.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,480.0 | 550.0 | 4.51× faster |
| split | 1,024 elements | 4,908.5 | 1,088.5 | 4.51× faster |
| operator.matmul | 3 elements | 456.5 | 101.0 | 4.52× faster |
| integer operator.true divide | 3 elements, int64 | 546.9 | 121.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 950.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,817.0 | 399.5 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 347.3 | 76.2 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,630.0 | 6,270.0 | 4.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,490.0 | 980.0 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,088.0 | 10,025.0 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 3,035.1 | 660.0 | 4.60× faster |
| repeat | 3 elements | 660.0 | 143.0 | 4.62× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,535.0 | 6,605.0 | 4.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 525.0 | 4.65× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,350.0 | 290.0 | 4.66× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 750.0 | 4.67× faster |
| zeros like: dtype=float | 8 elements | 840.1 | 180.0 | 4.67× faster |
| split | 3 elements | 4,404.0 | 942.0 | 4.68× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,557.5 | 333.0 | 4.68× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,107.1 | 5,581.0 | 4.68× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,940.0 | 1,480.0 | 4.69× faster |
| array split | 3 elements | 4,163.5 | 885.5 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,875.0 | 6,565.0 | 4.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 640.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 180.0 | 4.72× faster |
| argwhere | 1,024 elements | 3,652.9 | 773.5 | 4.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,195.1 | 1,100.0 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,850.0 | 2,500.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,900.0 | 2,500.0 | 4.76× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 190.0 | 4.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 350.0 | 4.80× faster |
| 3D vector dot product | pre-existing rows | 374.1 | 77.8 | 4.81× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 383.0 | 79.5 | 4.82× faster |
| Output reuse: take | 512 × 3, float64 | 2,075.0 | 430.0 | 4.83× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,342.9 | 42,866.6 | 4.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 970.0 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,616.5 | 331.0 | 4.88× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,078.5 | 6,737.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| 2D vector dot product | pre-existing rows | 380.7 | 77.0 | 4.94× faster |
| array | 1,024 elements | 19,832.1 | 4,011.1 | 4.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 960.0 | 4.95× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 391.5 | 79.0 | 4.96× faster |
| prod | 1,024 elements | 2,204.0 | 444.5 | 4.96× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 950.0 | 5.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,730.1 | 940.0 | 5.03× faster |
| dot | 3 elements | 376.1 | 74.7 | 5.03× faster |
| isneginf | 1,024 elements | 1,254.0 | 245.0 | 5.12× faster |
| take | 3 elements | 691.0 | 135.0 | 5.12× faster |
| inner | 3 elements | 467.0 | 91.0 | 5.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,200.1 | 5,300.0 | 5.13× faster |
| interp | 1,024 elements | 3,302.5 | 643.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,335.0 | 5,300.0 | 5.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,865.1 | 5,570.0 | 5.18× faster |
| cross | 1,024 × 3 | 17,254.5 | 3,325.8 | 5.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 210.0 | 5.19× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,700.0 | 1,290.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,910.1 | 5,550.1 | 5.21× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,446.5 | 7,176.5 | 5.22× faster |
| rad2deg | 1,024 elements | 1,245.3 | 238.3 | 5.23× faster |
| degrees | 1,024 elements | 1,253.0 | 239.2 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.0 | 1,710.0 | 5.28× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 320.0 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,995.1 | 5,260.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 330.0 | 5.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,625.1 | 5,535.0 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 560.0 | 5.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,645.1 | 5,525.0 | 5.37× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,265.0 | 5,250.0 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 280.0 | 5.46× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,550.0 | 5.48× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 320.0 | 5.53× faster |
| linalg.det | 32 × 32 | 6,935.3 | 1,251.5 | 5.54× faster |
| squared length | 3 elements | 391.1 | 70.5 | 5.55× faster |
| Array method: mean | 3 elements | 1,434.5 | 258.5 | 5.55× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,722.4 | 37,530.1 | 5.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 3D vector squared length | pre-existing rows | 414.0 | 74.3 | 5.57× faster |
| 2D vector squared length | pre-existing rows | 410.7 | 73.2 | 5.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 180.0 | 5.61× faster |
| determinant | 32 × 32 | 7,065.0 | 1,255.9 | 5.63× faster |
| ravel multi index | 1,024 elements | 3,945.0 | 701.0 | 5.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,295.0 | 230.0 | 5.63× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,707.0 | 1,190.5 | 5.63× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 610.0 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 700.0 | 5.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,245.0 | 220.0 | 5.66× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 150.0 | 5.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 450.0 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,615.5 | 1,153.0 | 5.74× faster |
| diagflat | 32 elements | 2,598.5 | 450.5 | 5.77× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 500.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 700.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,780.1 | 3,060.0 | 5.81× faster |
| Arguments: stack axis | 512 × 3, float64 | 13,965.0 | 2,400.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,251.8 | 215.1 | 5.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,875.1 | 490.0 | 5.87× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,184.0 | 4,786.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,895.0 | 320.0 | 5.92× faster |
| Output reuse: amax | 8 × 3, float64 | 1,365.0 | 230.0 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Arguments: unique options | 512 elements | 16,580.0 | 2,780.1 | 5.96× faster |
| hstack | 3 elements | 902.7 | 149.8 | 6.03× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 225.0 | 6.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,880.1 | 1,790.0 | 6.08× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| Output reuse: amin | 8 × 3, float64 | 1,370.0 | 225.0 | 6.09× faster |
| random.uniform | 3 elements | 1,102.5 | 180.5 | 6.11× faster |
| ones | 3 elements | 537.9 | 87.6 | 6.14× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 210.0 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,660.0 | 1,730.0 | 6.16× faster |
| argmax | 3 elements | 783.0 | 127.0 | 6.17× faster |
| around | 3 elements | 725.0 | 117.0 | 6.20× faster |
| Output reuse: take | 8 × 3, float64 | 1,120.0 | 180.0 | 6.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,875.1 | 1,730.0 | 6.29× faster |
| argmin | 3 elements | 795.5 | 126.5 | 6.29× faster |
| isclose | 1,024 elements | 11,184.0 | 1,776.5 | 6.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,326.5 | 207.0 | 6.41× faster |
| outer | 3 elements | 1,084.5 | 169.0 | 6.42× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,023.0 | 3,875.0 | 6.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| ones like | 3 elements | 777.5 | 118.5 | 6.56× faster |
| isposinf | 1,024 elements | 1,610.5 | 245.0 | 6.57× faster |
| isneginf | 3 elements | 885.0 | 134.5 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 260.0 | 6.62× faster |
| diagflat | 3 elements | 2,306.0 | 348.5 | 6.62× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,139.5 | 172.0 | 6.62× faster |
| searchsorted | 3 elements | 649.5 | 97.5 | 6.66× faster |
| argsort | 3 elements, non-monotonic | 960.5 | 143.5 | 6.69× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,124.5 | 168.0 | 6.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 200.0 | 6.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,090.0 | 160.0 | 6.81× faster |
| zeros like | 1,024 elements | 1,052.2 | 153.5 | 6.85× faster |
| sum | 1,024 elements | 1,205.0 | 174.9 | 6.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,005.0 | 290.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,650.0 | 1,100.0 | 6.95× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 494.5 | 71.0 | 6.96× faster |
| unique: return index | 8 elements | 2,930.0 | 420.0 | 6.98× faster |
| linspace: dtype=int64 | 8 samples | 3,490.1 | 500.0 | 6.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| linspace | 1,024 elements | 3,307.4 | 472.4 | 7.00× faster |
| ptp | 3 elements | 1,404.0 | 199.5 | 7.04× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| tile | 1,024 elements | 2,278.0 | 319.0 | 7.14× faster |
| cumsum | 3 elements | 1,016.0 | 142.0 | 7.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,365.0 | 190.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,050.0 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,050.0 | 1,800.0 | 7.25× faster |
| round | 3 elements | 708.3 | 97.6 | 7.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,380.0 | 190.0 | 7.26× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.1 | 240.0 | 7.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 410.0 | 7.39× faster |
| zeros like | 3 elements | 713.3 | 96.2 | 7.41× faster |
| any | 3 elements | 1,198.0 | 161.5 | 7.42× faster |
| fabs | 1,024 elements | 2,284.5 | 303.0 | 7.54× faster |
| allclose | 1,024 elements | 12,567.0 | 1,661.0 | 7.57× faster |
| linspace: dtype=bool | 8 samples | 3,270.0 | 430.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,825.0 | 370.0 | 7.64× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,000.0 | 1,700.0 | 7.65× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,385.0 | 180.5 | 7.67× faster |
| linspace: endpoint=False | 8 samples | 2,610.0 | 340.0 | 7.68× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,327.5 | 172.0 | 7.72× faster |
| prod | 3 elements | 950.5 | 122.5 | 7.76× faster |
| indices | 2 × 2 | 1,645.5 | 211.5 | 7.78× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 390.0 | 7.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,320.0 | 1,780.0 | 8.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 170.0 | 8.21× faster |
| isposinf | 3 elements | 1,089.5 | 132.5 | 8.22× faster |
| Arguments: interp period | 8 elements | 5,900.0 | 710.0 | 8.31× faster |
| cumprod | 3 elements | 942.3 | 112.6 | 8.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 220.0 | 8.45× faster |
| nansum | 1,024 elements, finite/NaN | 4,444.5 | 524.5 | 8.47× faster |
| 3D vector squared distance | pre-existing rows | 650.0 | 76.6 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 446.5 | 52.5 | 8.50× faster |
| interp.periodic | 3 elements | 5,568.5 | 654.5 | 8.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,819.0 | 211.5 | 8.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| squared distance | 3 elements | 655.7 | 76.0 | 8.63× faster |
| any | 1,024 elements | 1,394.0 | 161.5 | 8.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| mean | 1,024 elements | 1,910.0 | 218.5 | 8.74× faster |
| 2D vector squared distance | pre-existing rows | 674.7 | 76.7 | 8.80× faster |
| sum | 3 elements | 940.0 | 106.3 | 8.84× faster |
| var | 1,024 elements | 5,629.5 | 635.5 | 8.86× faster |
| amin | 3 elements | 982.2 | 110.6 | 8.88× faster |
| amax | 3 elements | 1,055.1 | 118.5 | 8.90× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 472.0 | 52.5 | 8.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| 3D vector length (norm) | pre-existing rows | 800.8 | 87.7 | 9.13× faster |
| roll | 1,024 elements | 4,544.5 | 497.5 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,532.5 | 166.0 | 9.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.1 | 700.0 | 9.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,190.0 | 1,700.0 | 9.52× faster |
| linalg.norm | 3 elements | 755.8 | 79.3 | 9.53× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,480.0 | 260.0 | 9.54× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,622.0 | 169.0 | 9.60× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 510.0 | 9.61× faster |
| 2D vector length (norm) | pre-existing rows | 809.7 | 84.1 | 9.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,837.5 | 592.0 | 9.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 700.0 | 9.93× faster |
| clip | 3 elements | 1,497.2 | 150.7 | 9.93× faster |
| 2D vector distance | pre-existing rows | 1,099.9 | 108.7 | 10.12× faster |
| interp.unordered | 1,024 elements | 48,172.1 | 4,739.0 | 10.17× faster |
| std | 1,024 elements | 6,651.5 | 647.5 | 10.27× faster |
| 3D vector distance | pre-existing rows | 1,125.9 | 108.9 | 10.34× faster |
| distance | 3 elements | 1,128.4 | 109.0 | 10.35× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,569.0 | 246.5 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,863.5 | 1,876.0 | 10.59× faster |
| Output reuse: all | 512 × 3, float64 | 5,015.0 | 470.0 | 10.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,455.0 | 230.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,955.0 | 830.0 | 10.79× faster |
| mean | 3 elements | 1,667.5 | 152.5 | 10.93× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,266.0 | 1,760.0 | 10.95× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,760.0 | 160.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,095.0 | 190.0 | 11.03× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| all | 3 elements | 1,350.0 | 120.5 | 11.20× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,668.5 | 144.0 | 11.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,550.0 | 2,310.0 | 11.93× faster |
| random.randint | 3 elements | 2,715.0 | 226.5 | 11.99× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,300.0 | 600.0 | 12.17× faster |
| Output reuse: std | 8 × 3, float64 | 5,565.0 | 450.0 | 12.37× faster |
| unique: axis=0, return counts | 512 × 2 | 143,570.2 | 11,520.0 | 12.46× faster |
| Output reuse: var | 8 × 3, float64 | 5,265.0 | 420.0 | 12.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,945.0 | 230.0 | 12.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,700.0 | 600.0 | 12.83× faster |
| normalize | 3 elements | 1,150.3 | 89.6 | 12.84× faster |
| sum | 128 values, packed bool | 1,306.5 | 101.5 | 12.87× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,951.5 | 149.0 | 13.10× faster |
| linspace | 3 elements | 2,445.2 | 184.5 | 13.25× faster |
| determinant | 3 × 3 | 1,699.1 | 127.3 | 13.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 158,675.3 | 11,870.0 | 13.37× faster |
| unique: axis=0, return index | 512 × 2 | 148,550.2 | 11,060.0 | 13.43× faster |
| 2D vector normalization | pre-existing rows | 1,315.8 | 97.5 | 13.50× faster |
| 3D vector normalization | pre-existing rows | 1,299.2 | 96.2 | 13.51× faster |
| roll | 3 elements | 4,386.0 | 322.0 | 13.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,955.0 | 950.0 | 13.64× faster |
| tile | 3 elements | 1,941.5 | 140.5 | 13.82× faster |
| unique: return counts | 8 elements | 5,345.0 | 385.0 | 13.88× faster |
| linalg.det | 3 × 3 | 1,797.7 | 126.5 | 14.21× faster |
| argwhere | 3 elements | 1,642.5 | 114.1 | 14.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,435.1 | 370.0 | 14.69× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,382.5 | 824.5 | 15.02× faster |
| Arguments: unique equal nan | 8 elements | 5,265.0 | 350.0 | 15.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,280.0 | 550.0 | 15.05× faster |
| nanmax | 3 elements, finite/NaN | 1,755.0 | 115.0 | 15.26× faster |
| Array protocol: contains | 3 int64 elements | 1,042.3 | 68.2 | 15.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,800.0 | 510.0 | 15.29× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 350.0 | 15.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,275.0 | 590.0 | 15.72× faster |
| nanmin | 3 elements, finite/NaN | 1,674.5 | 106.0 | 15.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 350.0 | 16.29× faster |
| Arguments: unique options | 8 elements | 8,805.0 | 530.0 | 16.61× faster |
| Arguments: std correction | 8 × 3, float64 | 5,655.0 | 340.0 | 16.63× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,286.5 | 668.5 | 16.88× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,917.5 | 167.0 | 17.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,713.5 | 208.0 | 17.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,930.0 | 330.0 | 17.97× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,640.0 | 310.0 | 18.19× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 209,745.2 | 11,410.0 | 18.38× faster |
| sum | 16,384 values, packed bool | 7,954.0 | 428.5 | 18.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,809.0 | 190.5 | 19.99× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,421.5 | 550.0 | 20.77× faster |
| nansum | 3 elements, finite/NaN | 2,314.0 | 105.5 | 21.93× faster |
| unique | 3 elements | 4,900.0 | 201.8 | 24.28× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,496.0 | 956.0 | 24.58× faster |
| Output reuse: stack | 512 × 3, float64 | 26,110.0 | 1,020.0 | 25.60× faster |
| std | 3 elements | 5,178.5 | 163.0 | 31.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,515.0 | 610.0 | 31.99× faster |
| isclose | 3 elements | 9,023.5 | 273.5 | 32.99× faster |
| unique: axis=0, return index | 8 × 2 | 16,860.0 | 490.0 | 34.41× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,330.1 | 660.0 | 35.35× faster |
| unique: axis=0, return counts | 8 × 2 | 19,175.0 | 500.0 | 38.35× faster |
| var | 3 elements | 4,736.5 | 116.5 | 40.66× faster |
| allclose | 3 elements | 10,064.0 | 151.0 | 66.65× faster |
| 3D vector cross product | pre-existing rows | 11,636.0 | 106.6 | 109.16× faster |
| cross | 3 elements | 11,629.0 | 95.5 | 121.77× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,044.5 | 172.0 | 122.35× faster |
| Array protocol: repr | 3 int64 elements | 14,674.0 | 111.9 | 131.13× faster |
| coplanar | 4 points | 13,825.0 | 50.5 | 273.76× faster |
| coplanar | 1,024 points | 781,717.6 | 1,031.5 | 757.85× faster |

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
