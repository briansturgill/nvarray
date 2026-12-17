# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:07 MST on **fluffy**

**4286 benchmark measurements** · **2143 NumPy comparisons**

nvarray faster than NumPy: **2089/2143**
Median nvarray vs NumPy: **2.27× faster** · Average nvarray vs NumPy: **3.89× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,684.1 | 43,287.3 | 3.70× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,954.6 | 35,354.3 | 2.96× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,882.6 | 30,588.3 | 2.57× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,997.6 | 28,250.2 | 2.57× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 354.5 | 600.5 | 1.69× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,947.0 | 7,777.1 | 1.57× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,069.5 | 7,829.1 | 1.54× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,108.5 | 7,696.1 | 1.51× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 390.0 | 568.0 | 1.46× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 408.5 | 588.5 | 1.44× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 393.0 | 544.5 | 1.39× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,812.6 | 11,841.6 | 1.34× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 322.0 | 414.0 | 1.29× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 333.5 | 425.0 | 1.27× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 331.5 | 416.0 | 1.25× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 327.5 | 410.0 | 1.25× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 337.5 | 406.0 | 1.20× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 20,309.2 | 24,373.7 | 1.20× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 340.5 | 401.5 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 476.0 | 560.0 | 1.18× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,203.1 | 17,683.2 | 1.16× slower |
| fmin.different **NumPy wins** | 1,024 elements | 453.5 | 527.0 | 1.16× slower |
| fmax **NumPy wins** | 1,024 elements | 485.5 | 558.0 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,138.1 | 12,735.1 | 1.14× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,723.6 | 11,955.6 | 1.11× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,777.1 | 9,764.1 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 3,100.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.5 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,740.1 | 10,070.1 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,530.1 | 10,870.1 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,850.5 | 21,500.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 7,580.0 | 7,790.1 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,325.0 | 7,520.0 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,205.0 | 6,360.0 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,830.1 | 5,970.0 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,430.1 | 6,580.1 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 69.0 | 1.02× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,510.1 | 5,610.1 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,965.0 | 5,050.0 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,704.0 | 5,801.5 | 1.02× slower |
| arccos **NumPy wins** | 1,024 elements | 4,395.9 | 4,437.0 | 1.01× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,698.0 | 5,740.1 | 1.01× slower |
| argmax **NumPy wins** | 1,024 elements | 1,064.5 | 1,070.5 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,831.5 | 5,844.1 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,697.1 | 8,704.1 | 1.00× slower |
| maximum **NumPy wins** | 1,024 elements | 440.5 | 440.7 | 1.00× slower |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 11,900.0 | same speed |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,900.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.5 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 5,850.0 | same speed |
| Output reuse: tan | 512 × 3, float64 | 5,810.1 | 5,800.0 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,122.2 | 88,744.2 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,000.0 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,733.6 | 8,672.6 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,000.5 | 13,900.0 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,714.6 | 8,651.6 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 55.6 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 16,100.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,450.5 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,395.9 | 8,247.1 | 1.02× faster |
| sin | 1,024 elements | 3,940.8 | 3,868.1 | 1.02× faster |
| arctan | 1,024 elements | 3,466.0 | 3,402.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,850.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,201.0 | 18,801.0 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,328.6 | 6,193.1 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,500.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,800.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,346.1 | 6,183.0 | 1.03× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,895.5 | 5,732.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| sinh | 1,024 elements | 6,452.6 | 6,270.1 | 1.03× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 875.0 | 850.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,700.0 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,405.6 | 6,206.6 | 1.03× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,966.1 | 5,774.1 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,671.6 | 8,391.1 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,301.0 | 11,900.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,500.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Array method: tolist | 3 elements | 128.0 | 123.5 | 1.04× faster |
| minimum | 1,024 elements | 451.4 | 435.1 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,737.1 | 8,417.6 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.1 | 10,635.0 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,217.0 | 1,171.3 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,697.6 | 6,443.6 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,415.1 | 6,169.1 | 1.04× faster |
| log10 | 1,024 elements | 5,302.0 | 5,098.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 212.7 | 204.4 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,600.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,932.6 | 6,658.6 | 1.04× faster |
| Array method: max | 1,024 elements | 460.8 | 440.6 | 1.05× faster |
| log1p | 1,024 elements | 5,018.5 | 4,794.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,119.0 | 3,929.0 | 1.05× faster |
| cos | 1,024 elements | 4,399.9 | 4,189.0 | 1.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 2,005.1 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,400.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,843.5 | 3,647.0 | 1.05× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,848.1 | 8,392.6 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,776.1 | 15,901.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,326.1 | 74,229.1 | 1.06× faster |
| Array method: min | 1,024 elements | 494.2 | 467.2 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,000.0 | 1.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 18,850.5 | 1.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 800.0 | 1.07× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,919.0 | 4,569.5 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 10,800.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,800.0 | 1.08× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,908.5 | 4,528.5 | 1.08× faster |
| sin out | 512 elements | 2,240.0 | 2,060.0 | 1.09× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 430.0 | 1.09× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 430.0 | 1.09× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,711.1 | 6,138.6 | 1.09× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 720.0 | 1.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,100.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,800.0 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,100.0 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 9,120.1 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 8,650.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.3 | 86.6 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| tan | 1,024 elements | 4,574.4 | 4,093.6 | 1.12× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.5 | 8,200.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.5 | 209.0 | 1.13× faster |
| logical and | 1,024 elements | 755.0 | 668.4 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 2,700.0 | 1.13× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,668.2 | 16,486.6 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 8,650.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,378.5 | 52,368.9 | 1.13× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 405.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,805.1 | 65,490.5 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.1 | 4,590.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,837.5 | 3,313.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 810.0 | 1.16× faster |
| pow | 1,024 elements | 6,816.4 | 5,853.3 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,100.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,300.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 267.6 | 227.8 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,000.0 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,000.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| divide | 1,024 elements | 499.3 | 422.6 | 1.18× faster |
| true divide | 1,024 elements | 488.8 | 412.9 | 1.18× faster |
| Array method: reshape | 1,024 elements | 167.7 | 141.5 | 1.19× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,149.6 | 6,872.6 | 1.19× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,557.1 | 11,423.1 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.5 | 2,400.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,500.0 | 1.19× faster |
| bincount | 1,024 elements | 1,268.5 | 1,067.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 410.0 | 1.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,325.1 | 6,110.1 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.5 | 120.5 | 1.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,500.0 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 196.5 | 163.5 | 1.20× faster |
| power | 1,024 elements | 7,170.8 | 5,939.7 | 1.21× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,765.2 | 21,250.2 | 1.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.5 | 8,000.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,795.1 | 11,320.1 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,200.0 | 1.23× faster |
| log2 | 1,024 elements | 3,616.0 | 2,941.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,750.1 | 11,160.1 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,350.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| sqrt out | 512 elements | 470.0 | 380.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,955.1 | 11,250.1 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,384.2 | 1,114.5 | 1.24× faster |
| ptp | 1,024 elements | 1,606.5 | 1,290.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.1 | 4,440.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,500.5 | 1.26× faster |
| Array method: transpose | 3 elements | 198.5 | 157.0 | 1.26× faster |
| zeros | 1,024 elements | 201.2 | 158.2 | 1.27× faster |
| Array method: ravel | 1,024 elements | 113.4 | 89.1 | 1.27× faster |
| right shift | 1,024 elements | 545.7 | 428.7 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,275.2 | 21,280.2 | 1.28× faster |
| log | 1,024 elements | 3,638.0 | 2,838.0 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 699.9 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 700.0 | 1.29× faster |
| sqrt | 1,024 elements | 578.2 | 447.5 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,545.0 | 1.30× faster |
| Array method: ravel | 3 elements | 117.0 | 89.9 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,450.0 | 1.31× faster |
| Array method: reshape | 3 elements | 168.2 | 128.3 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,900.3 | 21,250.2 | 1.31× faster |
| random.rand | 1,024 elements | 3,790.5 | 2,878.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.5 | 2,200.0 | 1.32× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 330,120.7 | 249,278.5 | 1.32× faster |
| ceil | 1,024 elements | 378.5 | 285.5 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.1 | 700.0 | 1.33× faster |
| trunc | 1,024 elements | 421.0 | 316.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.5 | 1,010.4 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 980.0 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,030.2 | 20,220.2 | 1.34× faster |
| exp | 1,024 elements | 3,218.0 | 2,406.5 | 1.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,460.2 | 21,220.2 | 1.34× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,818.5 | 3,587.0 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 320.0 | 1.34× faster |
| operator.right shift | 1,024 elements | 561.7 | 417.9 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,210.2 | 20,200.2 | 1.35× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 352.5 | 260.0 | 1.36× faster |
| isfinite | 1,024 elements | 377.0 | 278.0 | 1.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 2,100.0 | 1.36× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,204.0 | 1,620.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,530.2 | 20,190.2 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 710.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,665.2 | 20,160.2 | 1.37× faster |
| isnan | 1,024 elements | 389.5 | 283.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,868.0 | 3,533.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.5 | 1.38× faster |
| unique | 1,024 elements | 8,651.8 | 6,265.8 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 356.5 | 258.0 | 1.38× faster |
| hypot | 1,024 elements | 4,443.4 | 3,213.7 | 1.38× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,981.0 | 3,596.0 | 1.39× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 1,290.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,450.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.5 | 3,700.0 | 1.39× faster |
| Column-major output: add | 16 × 8, float64, transposed | 358.0 | 257.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 8,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 535.0 | 382.0 | 1.40× faster |
| isinf | 1,024 elements | 386.0 | 275.5 | 1.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,305.1 | 930.0 | 1.40× faster |
| square | 1,024 elements | 418.5 | 298.0 | 1.40× faster |
| absolute | 1,024 elements | 377.8 | 268.8 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 2,450.0 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.1 | 2,530.0 | 1.41× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,050.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 373.9 | 263.9 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,900.0 | 1.42× faster |
| random.seed | seed value | 1,382.5 | 974.0 | 1.42× faster |
| empty | 1,024 elements | 150.3 | 105.8 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.5 | 7,600.0 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,052.5 | 1,443.0 | 1.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| negative | 1,024 elements | 390.7 | 273.3 | 1.43× faster |
| floor | 1,024 elements | 403.1 | 281.5 | 1.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 3,700.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.1 | 390.0 | 1.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 480.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 345.0 | 240.0 | 1.44× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 477.5 | 332.0 | 1.44× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 590.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.1 | 760.0 | 1.45× faster |
| operator.floordiv | 1,024 elements | 1,226.6 | 847.0 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,485.0 | 5,160.0 | 1.45× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 347.5 | 239.5 | 1.45× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 119,885.5 | 82,583.2 | 1.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 3,650.0 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.5 | 252.0 | 1.45× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,606.5 | 1,104.0 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 390.0 | 1.46× faster |
| integer divmod | 1,024 elements, int64 | 1,981.5 | 1,353.8 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,258.4 | 858.9 | 1.47× faster |
| integer operator.negative | 1,024 elements, int64 | 380.0 | 259.3 | 1.47× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.1 | 1,520.0 | 1.47× faster |
| Column-major output: less | 16 × 8, float64, transposed | 348.5 | 237.5 | 1.47× faster |
| logical xor | 1,024 elements | 895.9 | 610.4 | 1.47× faster |
| divmod | 1,024 elements | 5,209.6 | 3,546.0 | 1.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,170.1 | 4,880.1 | 1.47× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 349.0 | 237.5 | 1.47× faster |
| empty | 3 elements | 125.3 | 85.2 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 795.0 | 540.0 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 950.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,791.2 | 1,892.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,000.0 | 1.48× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 305.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 360.5 | 243.5 | 1.48× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.0 | 239.5 | 1.48× faster |
| integer remainder | 1,024 elements, int64 | 1,642.6 | 1,106.1 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 357.0 | 239.5 | 1.49× faster |
| nvarray | 1,024 elements | 203.7 | 136.5 | 1.49× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,069.0 | 3,393.5 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 361.0 | 241.5 | 1.49× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 358.0 | 239.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 599.9 | 1.50× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 373,741.0 | 248,835.5 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,010.1 | 3,330.0 | 1.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.1 | 565.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 525.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,075.1 | 4,680.1 | 1.51× faster |
| Output reuse: arcsin | 8 × 3, float64 | 395.0 | 260.0 | 1.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,285.5 | 3,478.5 | 1.52× faster |
| operator.divmod | 1,024 elements | 1,918.6 | 1,262.0 | 1.52× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,147.6 | 9,941.1 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.1 | 3,840.0 | 1.52× faster |
| abs | 1,024 elements | 396.2 | 259.1 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| iterable | 3 elements | 112.0 | 73.0 | 1.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 690.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 520.1 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 365.0 | 237.0 | 1.54× faster |
| iterable | 1,024 elements | 112.5 | 73.0 | 1.54× faster |
| float64 | scalar 3 | 125.0 | 81.0 | 1.54× faster |
| float64 | scalar 1,024 | 123.5 | 80.0 | 1.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.2 | 142.6 | 1.54× faster |
| nvarray | 3 elements | 135.2 | 87.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,048.6 | 3,908.5 | 1.55× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,156.6 | 7,208.6 | 1.55× faster |
| subtract | 1,024 elements | 434.3 | 280.6 | 1.55× faster |
| Output reuse: log10 | 8 × 3, float64 | 435.0 | 280.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 225.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,720.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 399.2 | 255.8 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,732.3 | 1,104.8 | 1.57× faster |
| add | 1,024 elements | 458.7 | 292.4 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 7,700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 980.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,800.0 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 7,600.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,180.1 | 3,910.0 | 1.58× faster |
| logical not | 1,024 elements | 706.1 | 446.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.5 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,050.0 | 1.59× faster |
| remainder | 1,024 elements | 4,921.3 | 3,104.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 395.4 | 249.1 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 397.0 | 250.1 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| rint | 1,024 elements | 464.0 | 292.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 7,800.0 | 1.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 795.0 | 500.0 | 1.59× faster |
| around.decimals | 1,024 elements | 2,220.5 | 1,395.5 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.5 | 5,900.0 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 417.4 | 261.6 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 417.6 | 261.7 | 1.60× faster |
| multiply | 1,024 elements | 449.8 | 281.6 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 481.3 | 300.9 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| less | 1,024 elements | 408.4 | 255.0 | 1.60× faster |
| Array method: astype | 1,024 elements | 451.0 | 280.9 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,100.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.5 | 2,950.0 | 1.61× faster |
| Array method: all | 1,024 elements | 777.7 | 482.9 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 540.0 | 1.61× faster |
| power | 3 elements | 258.2 | 160.2 | 1.61× faster |
| sign | 1,024 elements | 734.2 | 455.4 | 1.61× faster |
| bitwise not | 1,024 elements | 443.0 | 274.7 | 1.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,810.0 | 1.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,550.5 | 2,200.0 | 1.61× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| integer less | 1,024 elements, int64 | 407.8 | 252.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| equal | 1,024 elements | 424.4 | 260.9 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 6,700.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 5,900.0 | 1.63× faster |
| greater equal | 1,024 elements | 426.1 | 261.5 | 1.63× faster |
| zeros | 3 elements | 135.8 | 83.3 | 1.63× faster |
| integer mod | 1,024 elements, int64 | 1,718.0 | 1,053.3 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.5 | 6,100.0 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| add | 3 elements | 246.9 | 151.0 | 1.64× faster |
| less equal | 1,024 elements | 430.9 | 263.4 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 326.1 | 199.2 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,700.0 | 1.64× faster |
| greater | 1,024 elements | 410.1 | 249.2 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,800.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| random.uniform | 1,024 elements | 4,842.0 | 2,929.5 | 1.65× faster |
| invert | 1,024 elements | 457.7 | 276.6 | 1.65× faster |
| integer add | 1,024 elements, int64 | 472.3 | 285.4 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 730.0 | 1.66× faster |
| trunc | 3 elements | 241.5 | 145.5 | 1.66× faster |
| floor divide | 1,024 elements | 4,890.5 | 2,945.5 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 440.6 | 264.9 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.5 | 2,700.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 599.9 | 1.67× faster |
| left shift | 1,024 elements | 509.6 | 305.6 | 1.67× faster |
| bitwise or | 1,024 elements | 469.4 | 280.9 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,400.0 | 1.67× faster |
| Array method: copy | 1,024 elements | 314.5 | 188.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,261.5 | 1,350.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 607.6 | 362.6 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 438.0 | 261.0 | 1.68× faster |
| array | 3 elements | 219.3 | 130.5 | 1.68× faster |
| bitwise and | 1,024 elements | 475.3 | 282.8 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,484.1 | 1,477.7 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 422.5 | 250.5 | 1.69× faster |
| subtract | 3 elements | 243.8 | 143.9 | 1.69× faster |
| multiply | 3 elements | 255.5 | 150.8 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| fabs | 3 elements | 235.0 | 138.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| pow | 3 elements | 260.1 | 153.0 | 1.70× faster |
| radians | 3 elements | 225.4 | 132.2 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,644.6 | 6,796.1 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: cos | 8 × 3, float64 | 395.0 | 230.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.0 | 255.0 | 1.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,969.2 | 13,367.1 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| bitwise invert | 1,024 elements | 449.8 | 261.5 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| mod | 1,024 elements | 5,095.5 | 2,950.0 | 1.73× faster |
| operator.left shift | 1,024 elements | 537.0 | 310.7 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,493.0 | 2,011.0 | 1.74× faster |
| operator.xor | 1,024 elements | 488.9 | 281.2 | 1.74× faster |
| integer absolute | 1,024 elements, int64 | 451.4 | 259.5 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 310.0 | 1.74× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 709.0 | 406.5 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| bitwise xor | 1,024 elements | 516.8 | 295.7 | 1.75× faster |
| fmin | 3 elements | 267.5 | 153.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| take | 1,024 elements | 1,436.0 | 820.5 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 799.9 | 1.75× faster |
| not equal | 1,024 elements | 447.1 | 255.2 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 325.0 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.6 | 284.0 | 1.76× faster |
| fmax | 3 elements | 268.0 | 152.5 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 456.3 | 259.5 | 1.76× faster |
| logical or | 1,024 elements | 749.5 | 425.5 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 516.6 | 292.8 | 1.76× faster |
| fromiter | 3 elements | 435.0 | 246.5 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 215.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 445.6 | 251.1 | 1.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 595.0 | 335.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 492.5 | 276.5 | 1.78× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.0 | 256.4 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,150.0 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 506.1 | 283.5 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 700.0 | 1.79× faster |
| Array method: copy | 3 elements | 172.4 | 96.4 | 1.79× faster |
| square | 3 elements | 239.0 | 133.5 | 1.79× faster |
| mod | 3 elements | 251.0 | 140.1 | 1.79× faster |
| deg2rad | 3 elements | 225.7 | 125.9 | 1.79× faster |
| empty like | 1,024 elements | 225.0 | 125.5 | 1.79× faster |
| ndim | 3 elements | 160.5 | 89.5 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,317.6 | 2,402.6 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 673.3 | 374.5 | 1.80× faster |
| Array method: flatten | 3 elements | 179.7 | 99.9 | 1.80× faster |
| vecdot | 1,024 elements | 1,152.5 | 640.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 899.9 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| remainder | 3 elements | 251.0 | 139.4 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,050.5 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 1,130.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| empty like | 3 elements | 204.5 | 113.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| sinh | 3 elements | 247.5 | 136.5 | 1.81× faster |
| ndim | 1,024 elements | 160.5 | 88.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,150.0 | 1.81× faster |
| arcsinh | 3 elements | 253.5 | 139.5 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 400.0 | 220.1 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| signbit | 1,024 elements | 361.0 | 198.5 | 1.82× faster |
| integer operator.invert | 1,024 elements, int64 | 466.3 | 256.3 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.5 | 6,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 443.9 | 243.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 599.9 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,915.0 | 1,040.0 | 1.84× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.1 | 290.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| concatenate | 3 elements | 411.0 | 222.5 | 1.85× faster |
| signbit | 3 elements | 236.5 | 128.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 6,650.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| isinf | 3 elements | 240.5 | 130.0 | 1.85× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,676.7 | 13,877.1 | 1.85× faster |
| frombuffer.writable | 3 elements | 186.0 | 100.5 | 1.85× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,579.6 | 6,788.6 | 1.85× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 205.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 210.0 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.3 | 260.2 | 1.86× faster |
| concatenate | 1,024 elements | 758.5 | 408.0 | 1.86× faster |
| arcsin | 3 elements | 243.0 | 130.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 188.0 | 100.0 | 1.88× faster |
| logical xor | 3 elements | 245.3 | 130.4 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| log10 | 3 elements | 246.0 | 130.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 270.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.5 | 1,800.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.5 | 1,800.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 6,400.0 | 1.89× faster |
| 3D vector subtraction | pre-existing rows | 267.2 | 141.3 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,185.6 | 4,319.5 | 1.90× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,541.5 | 2,924.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| expm1 | 3 elements | 242.5 | 127.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 205.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 3,100.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,950.0 | 6,800.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.1 | 440.0 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.7 | 146.4 | 1.91× faster |
| degrees | 3 elements | 214.8 | 112.3 | 1.91× faster |
| 3D vector addition | pre-existing rows | 279.3 | 146.0 | 1.91× faster |
| divide | 3 elements | 249.1 | 130.2 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,900.0 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 445.8 | 232.6 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| isnan | 3 elements | 245.5 | 128.0 | 1.92× faster |
| true divide | 3 elements | 249.3 | 129.9 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 270.0 | 1.93× faster |
| log | 3 elements | 241.0 | 125.0 | 1.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,255.1 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 271.3 | 140.7 | 1.93× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,334.5 | 1,208.5 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,266.3 | 655.2 | 1.93× faster |
| log1p | 3 elements | 248.5 | 128.5 | 1.93× faster |
| log2 | 3 elements | 238.0 | 123.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 282.6 | 145.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| isfinite | 3 elements | 247.5 | 127.5 | 1.94× faster |
| arctan | 3 elements | 243.0 | 125.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,272.7 | 654.0 | 1.95× faster |
| exp | 3 elements | 239.0 | 122.5 | 1.95× faster |
| rad2deg | 3 elements | 220.8 | 113.1 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.1 | 141.6 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,503.1 | 760.5 | 1.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,370.3 | 14,310.1 | 1.98× faster |
| fmin.different | 3 elements | 236.5 | 119.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,350.5 | 5,700.0 | 1.99× faster |
| copy | 1,024 elements | 487.5 | 244.5 | 1.99× faster |
| logical or | 3 elements | 249.0 | 124.7 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.5 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 3,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.5 | 1,500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 599.9 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,524.5 | 761.0 | 2.00× faster |
| bitwise xor | 3 elements | 240.3 | 119.9 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 117.5 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,443.0 | 1,717.0 | 2.01× faster |
| Array method: astype | 3 elements | 221.7 | 110.4 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 188.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 538.9 | 267.2 | 2.02× faster |
| unique: return counts | 512 elements | 7,150.0 | 3,545.1 | 2.02× faster |
| Output reuse: vecdot | 8 × 3, float64 | 585.0 | 290.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,700.0 | 2.02× faster |
| bitwise and | 3 elements | 243.7 | 120.7 | 2.02× faster |
| integer operator.power | 1,024 elements, int64 | 1,580.9 | 780.6 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,250.0 | 616.2 | 2.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 325.0 | 160.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| integer subtract | 3 elements, int64 | 243.9 | 120.0 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| integer multiply | 3 elements, int64 | 256.4 | 125.7 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 625.0 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 695.0 | 338.5 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.0 | 3,360.0 | 2.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,270.2 | 14,245.1 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,400.0 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| column stack | 1,024 elements | 1,727.5 | 834.5 | 2.07× faster |
| where | 1,024 elements | 1,075.9 | 519.6 | 2.07× faster |
| arctan2 | 3 elements | 260.5 | 125.8 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| normalize | 1,024 elements | 1,854.4 | 891.7 | 2.08× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 490.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 503.0 | 241.0 | 2.09× faster |
| integer less | 3 elements, int64 | 245.1 | 117.3 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.5 | 2,200.0 | 2.09× faster |
| bitwise or | 3 elements | 243.9 | 116.6 | 2.09× faster |
| less equal | 3 elements | 247.9 | 118.5 | 2.09× faster |
| floor divide | 3 elements | 262.2 | 125.3 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,260.0 | 1,080.0 | 2.09× faster |
| copy | 3 elements | 309.0 | 147.5 | 2.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.5 | 500.0 | 2.10× faster |
| isscalar | 1,024 elements | 534.0 | 253.5 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 4,057.5 | 1,924.0 | 2.11× faster |
| isscalar | 3 elements | 530.5 | 251.0 | 2.11× faster |
| integer add | 3 elements, int64 | 253.5 | 119.9 | 2.11× faster |
| greater | 3 elements | 248.8 | 117.3 | 2.12× faster |
| linalg.norm | 1,024 elements | 1,258.7 | 592.4 | 2.12× faster |
| ceil | 3 elements | 219.5 | 103.3 | 2.12× faster |
| integer less equal | 3 elements, int64 | 241.0 | 113.2 | 2.13× faster |
| floor | 3 elements | 217.1 | 101.6 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 243.8 | 114.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,800.0 | 2.14× faster |
| operator.divmod | 3 elements | 596.0 | 278.4 | 2.14× faster |
| size | 1,024 elements | 198.5 | 92.5 | 2.15× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,615.3 | 14,260.2 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.5 | 5,400.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.5 | 2,000.0 | 2.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 930.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| integer not equal | 3 elements, int64 | 253.3 | 117.6 | 2.15× faster |
| integer operator.multiply | 3 elements, int64 | 266.7 | 123.8 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 403.0 | 187.0 | 2.16× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,101.0 | 974.5 | 2.16× faster |
| equal | 3 elements | 249.3 | 115.6 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 700.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,900.0 | 2.16× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 409.0 | 189.5 | 2.16× faster |
| rint | 3 elements | 247.5 | 114.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 255.1 | 118.0 | 2.16× faster |
| size | 3 elements | 199.0 | 92.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| minimum | 3 elements | 245.1 | 113.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,000.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 2,000.0 | 2.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 242.8 | 111.6 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 260.2 | 119.4 | 2.18× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,125.3 | 14,270.1 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 7,100.0 | 2.18× faster |
| integer greater | 3 elements, int64 | 244.2 | 111.4 | 2.19× faster |
| integer negative | 3 elements, int64 | 224.1 | 102.1 | 2.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 373.5 | 170.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 258.4 | 117.5 | 2.20× faster |
| logical not | 3 elements | 232.3 | 105.6 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,250.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| invert | 3 elements | 221.2 | 100.5 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.5 | 500.0 | 2.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,805.0 | 820.0 | 2.20× faster |
| right shift | 3 elements | 261.9 | 118.7 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 7,200.0 | 2.21× faster |
| not equal | 3 elements | 248.1 | 112.3 | 2.21× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 414.0 | 187.0 | 2.21× faster |
| integer pow | 3 elements, int64 | 243.9 | 110.1 | 2.22× faster |
| tan | 3 elements | 220.1 | 99.3 | 2.22× faster |
| less | 3 elements | 248.7 | 112.0 | 2.22× faster |
| sin | 3 elements | 219.4 | 98.8 | 2.22× faster |
| logical and | 3 elements | 263.0 | 118.4 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,400.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.5 | 7,100.0 | 2.23× faster |
| bitwise not | 3 elements | 221.9 | 99.6 | 2.23× faster |
| greater equal | 3 elements | 249.2 | 111.6 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 670.0 | 2.24× faster |
| integer power | 3 elements, int64 | 255.8 | 114.1 | 2.24× faster |
| arccos | 3 elements | 230.1 | 102.4 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| left shift | 3 elements | 253.8 | 112.8 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 399.9 | 2.25× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 396.0 | 175.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,400.0 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 387.4 | 171.4 | 2.26× faster |
| sign | 3 elements | 230.8 | 102.0 | 2.26× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,602.1 | 3,353.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,200.0 | 2.27× faster |
| atleast 1d | 1,024 elements | 202.5 | 89.0 | 2.28× faster |
| integer mod | 3 elements, int64 | 255.0 | 111.4 | 2.29× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 240.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 510.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 268.7 | 117.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 244.6 | 106.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| vstack | 1,024 elements | 1,631.0 | 709.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 217.7 | 94.5 | 2.30× faster |
| integer operator.power | 3 elements, int64 | 263.5 | 114.2 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| copysign | 1,024 elements | 735.0 | 318.5 | 2.31× faster |
| integer operator.subtract | 3 elements, int64 | 267.7 | 116.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.5 | 1,300.0 | 2.31× faster |
| integer absolute | 3 elements, int64 | 216.8 | 93.9 | 2.31× faster |
| atleast 1d | 3 elements | 205.5 | 89.0 | 2.31× faster |
| operator.xor | 3 elements | 266.8 | 115.1 | 2.32× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 530.0 | 228.5 | 2.32× faster |
| cos | 3 elements | 230.7 | 99.4 | 2.32× faster |
| maximum | 3 elements | 245.3 | 105.6 | 2.32× faster |
| hypot | 3 elements | 253.3 | 109.0 | 2.32× faster |
| sqrt | 3 elements | 213.0 | 91.5 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,100.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 450.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 899.9 | 2.33× faster |
| copysign | 3 elements | 261.5 | 112.0 | 2.33× faster |
| integer positive | 3 elements, int64 | 214.0 | 91.4 | 2.34× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,890.1 | 3,365.1 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| abs | 3 elements | 221.8 | 94.4 | 2.35× faster |
| operator.left shift | 3 elements | 270.8 | 115.2 | 2.35× faster |
| argmin | 1,024 elements | 1,126.5 | 479.0 | 2.35× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,058.5 | 449.5 | 2.35× faster |
| bitwise invert | 3 elements | 234.6 | 99.6 | 2.36× faster |
| operator.floordiv | 3 elements | 266.4 | 113.0 | 2.36× faster |
| operator.right shift | 3 elements | 266.3 | 112.9 | 2.36× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 729.0 | 309.0 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| integer operator.less | 3 elements, int64 | 276.1 | 116.8 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.3 | 112.8 | 2.37× faster |
| reshape | 1,024 elements | 506.0 | 213.5 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| integer minimum | 3 elements, int64 | 256.1 | 107.4 | 2.38× faster |
| column stack | 3 elements | 1,141.5 | 478.5 | 2.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.4 | 112.5 | 2.39× faster |
| atleast 2d | 1,024 elements | 386.0 | 161.5 | 2.39× faster |
| absolute | 3 elements | 220.1 | 92.0 | 2.39× faster |
| 3D vector absolute value | pre-existing rows | 228.5 | 95.4 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,175.0 | 490.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 279.5 | 116.4 | 2.40× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 990.5 | 412.5 | 2.40× faster |
| Output reuse: round | 512 × 3, float64 | 940.1 | 390.0 | 2.41× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 810.0 | 336.0 | 2.41× faster |
| negative | 3 elements | 220.6 | 91.5 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 279.7 | 116.0 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 281.7 | 116.8 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| bincount | 3 elements | 251.5 | 104.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 277.9 | 114.7 | 2.42× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,230.0 | 920.0 | 2.42× faster |
| result type | 1,024 elements | 175.5 | 72.3 | 2.43× faster |
| integer maximum | 3 elements, int64 | 248.1 | 102.2 | 2.43× faster |
| Array method: min | 3 elements | 361.0 | 148.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: max | 3 elements | 360.3 | 147.6 | 2.44× faster |
| amin | 1,024 elements | 1,025.9 | 420.2 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| result type | 3 elements | 168.4 | 68.7 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,450.0 | 2.46× faster |
| integer positive | 1,024 elements, int64 | 447.8 | 182.2 | 2.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,180.0 | 480.0 | 2.46× faster |
| atleast 2d | 3 elements | 399.5 | 162.5 | 2.46× faster |
| searchsorted | 1,024 elements | 9,746.6 | 3,959.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,440.0 | 990.0 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 277.2 | 112.4 | 2.47× faster |
| frombuffer | 3 elements | 224.5 | 91.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| bool | scalar 3 | 183.0 | 74.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 460.0 | 2.48× faster |
| bool | scalar 1,024 | 183.5 | 74.0 | 2.48× faster |
| frombuffer | 1,024 elements | 223.5 | 90.0 | 2.48× faster |
| arange | 3 elements | 270.3 | 108.8 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 1,797.5 | 722.0 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 274.5 | 110.2 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 720.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| amax | 1,024 elements | 1,034.0 | 412.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| Array method: prod | 3 elements | 440.0 | 175.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,550.0 | 2.52× faster |
| unravel index | 3 elements | 534.0 | 212.0 | 2.52× faster |
| positive | 3 elements | 227.8 | 90.4 | 2.52× faster |
| interp.periodic | 1,024 elements | 24,929.7 | 9,886.1 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| unravel index | 1,024 elements | 1,911.5 | 755.5 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 227.4 | 89.8 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| diag | 32 elements | 1,023.5 | 403.5 | 2.54× faster |
| array equiv | 1,024 elements | 1,293.0 | 508.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| full | 1,024 elements | 709.0 | 278.5 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,390.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 456.1 | 178.3 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 600.1 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 3,900.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,950.1 | 2,680.0 | 2.59× faster |
| vstack | 3 elements | 1,240.5 | 478.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 250.3 | 95.5 | 2.62× faster |
| shape | 1,024 elements | 183.5 | 70.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 705.1 | 2.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 610.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.1 | 280.0 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 240.6 | 90.8 | 2.65× faster |
| diag | 3 elements | 802.5 | 302.5 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,550.0 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| around.decimals | 3 elements | 1,601.0 | 599.0 | 2.67× faster |
| round.decimals | 3 elements | 1,618.0 | 605.0 | 2.67× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| eye | 32 × 32 | 994.0 | 371.0 | 2.68× faster |
| diagonal | 32 × 32 | 530.5 | 198.0 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 237.4 | 88.6 | 2.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 175.0 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 238.1 | 88.6 | 2.69× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,025.3 | 38,635.8 | 2.69× faster |
| reshape | 3 elements | 527.0 | 195.5 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 237.6 | 88.1 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 470.0 | 2.70× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| nonzero | 3 elements | 440.0 | 162.5 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 720.0 | 2.71× faster |
| array equal | 1,024 elements | 1,107.0 | 408.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| diagonal | 1 × 3 | 538.0 | 198.0 | 2.72× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 430.0 | 2.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,020.1 | 2.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,146.5 | 1,887.5 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| transpose | 1 × 3 | 328.5 | 120.0 | 2.74× faster |
| Array method: any | 3 elements | 717.5 | 261.5 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 820.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| eye | 2 × 2 | 747.0 | 271.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,450.5 | 4,500.0 | 2.77× faster |
| full like | 1,024 elements | 842.5 | 304.5 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,420.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| transpose | 16 × 64 | 313.0 | 113.0 | 2.77× faster |
| ones | 1,024 elements | 818.6 | 294.7 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 450.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 450.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 699.9 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,740.1 | 1,700.0 | 2.79× faster |
| count nonzero | 3 elements | 241.5 | 86.5 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 999.9 | 2.80× faster |
| integer operator.absolute | 3 elements, int64 | 248.1 | 88.3 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 660.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.5 | 4,400.0 | 2.82× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 298.5 | 105.5 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 800.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 18,040.1 | 6,350.1 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 830.0 | 2.84× faster |
| 3D vector negation | pre-existing rows | 248.4 | 87.3 | 2.85× faster |
| array equiv | 3 elements | 1,034.5 | 363.0 | 2.85× faster |
| outer | 1,024 elements | 6,517.6 | 2,281.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: interp period | 512 elements | 9,600.1 | 3,360.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 699.9 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 630.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,650.5 | 4,400.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.5 | 900.0 | 2.89× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,038.0 | 20,082.7 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.1 | 650.0 | 2.91× faster |
| 2D vector negation | pre-existing rows | 248.4 | 85.1 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| intp | scalar 1,024 | 211.0 | 72.0 | 2.93× faster |
| squared distance | 1,024 elements | 1,264.0 | 431.2 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| nanmin | 1,024 elements, finite/NaN | 2,131.0 | 724.5 | 2.94× faster |
| flip | 3 elements | 348.0 | 118.0 | 2.95× faster |
| int64 | scalar 3 | 214.0 | 72.5 | 2.95× faster |
| Array method: sum | 1,024 elements | 526.6 | 178.0 | 2.96× faster |
| intp | scalar 3 | 214.0 | 72.0 | 2.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 420.0 | 2.98× faster |
| flip | 1,024 elements | 351.5 | 117.5 | 2.99× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,500.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| sort | 3 elements, non-monotonic | 600.0 | 200.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 999.9 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.5 | 900.0 | 3.00× faster |
| random.randint | 1,024 elements | 8,988.6 | 2,995.5 | 3.00× faster |
| clip | 1,024 elements | 1,729.8 | 575.4 | 3.01× faster |
| diff | 1,024 elements | 1,709.5 | 568.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.5 | 3,500.0 | 3.01× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,400.0 | 3.03× faster |
| trace | 32 × 32 | 797.0 | 263.0 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.5 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| squeeze | 1 × 3 | 232.5 | 76.0 | 3.06× faster |
| int64 | scalar 1,024 | 220.5 | 72.0 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,305.2 | 4,985.1 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,677.5 | 544.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.1 | 2,200.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 15,090.1 | 4,880.0 | 3.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 740.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Output reuse: stack | 8 × 3, float64 | 1,705.0 | 550.1 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| trace | 1 × 3 | 785.5 | 251.5 | 3.12× faster |
| array equal | 3 elements | 846.5 | 271.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,475.1 | 470.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 413.0 | 131.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 413.5 | 131.5 | 3.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 750.0 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| all | 1,024 elements | 1,389.1 | 439.7 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.5 | 2,200.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 3 elements | 277.5 | 87.5 | 3.17× faster |
| Arguments: take clip | 8 × 3, float64 | 795.0 | 250.0 | 3.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| round | 1,024 elements | 841.6 | 263.8 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,065.1 | 4,720.1 | 3.19× faster |
| arange | 1,024 elements | 657.3 | 205.7 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.5 | 4,800.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 3,330.1 | 1,040.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| fliplr | 1,024 elements | 275.0 | 85.5 | 3.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,053.5 | 634.0 | 3.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.5 | 2,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.5 | 2,200.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 900.0 | 3.28× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| around | 1,024 elements | 930.0 | 283.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 444.3 | 134.9 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 999.9 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,600.0 | 3.30× faster |
| random.rand | 3 elements | 430.5 | 130.0 | 3.31× faster |
| divmod | 3 elements | 579.9 | 175.1 | 3.31× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,660.0 | 501.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| stack | 1,024 elements | 1,898.2 | 569.9 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| positive | 1,024 elements | 611.7 | 182.2 | 3.36× faster |
| matmul | 1,024 elements | 889.6 | 264.7 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 445.0 | 3.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.1 | 305.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| Arguments: std correction | 512 × 3, float64 | 16,010.1 | 4,720.0 | 3.39× faster |
| Arguments: index range | 8 × 3, float64 | 1,495.0 | 440.0 | 3.40× faster |
| Array protocol: repr | 1,024 int64 elements | 18,494.2 | 5,439.6 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,443.4 | 1,305.8 | 3.40× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 44,578.9 | 13,097.6 | 3.40× faster |
| Array method: sum | 3 elements | 378.3 | 111.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| broadcast arrays | 3 elements | 940.5 | 275.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.0 | 530.0 | 3.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 710.0 | 3.44× faster |
| ix  | 1,024 elements | 1,667.6 | 484.8 | 3.44× faster |
| moveaxis | 16 × 64 | 2,013.0 | 585.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 560.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Array method: any | 1,024 elements | 903.0 | 261.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.1 | 620.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,034.0 | 583.5 | 3.49× faster |
| broadcast arrays | 1,024 elements | 950.0 | 272.0 | 3.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 280.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.5 | 900.0 | 3.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 630.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.5 | 1,800.0 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,655.1 | 1,590.0 | 3.56× faster |
| ones like | 1,024 elements | 1,015.0 | 285.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 520.4 | 146.0 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 1,940.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 776.5 | 216.5 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.9 | 146.3 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| Output reuse: mean | 512 × 3, float64 | 6,110.0 | 1,700.0 | 3.59× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.5 | 146.2 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.5 | 500.0 | 3.60× faster |
| vecdot | 3 elements | 402.5 | 111.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| nonzero | 1,024 elements | 2,427.0 | 671.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| identity | 32 × 32 | 1,429.5 | 393.5 | 3.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| diff | 3 elements | 1,503.0 | 413.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.0 | 145.6 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.0 | 138.4 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 4,045.0 | 1,110.0 | 3.64× faster |
| stack | 3 elements | 1,324.3 | 363.3 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.4 | 139.8 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.1 | 137.4 | 3.65× faster |
| matmul | 3 elements | 479.0 | 131.0 | 3.66× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 805.0 | 220.0 | 3.66× faster |
| flatnonzero | 3 elements | 848.0 | 231.5 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.1 | 2,450.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,788.1 | 3,480.5 | 3.67× faster |
| meshgrid | two 32-element vectors | 8,201.1 | 2,225.0 | 3.69× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 877.5 | 238.0 | 3.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 503.7 | 136.3 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.9 | 144.6 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 900.0 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 900.0 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 290.0 | 3.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| distance | 1,024 elements | 1,725.0 | 462.0 | 3.73× faster |
| dot | 1,024 elements | 800.8 | 214.1 | 3.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.5 | 1,000.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.5 | 800.0 | 3.75× faster |
| ix  | 3 elements | 1,678.2 | 447.2 | 3.75× faster |
| fromiter | 1,024 elements | 13,545.6 | 3,597.0 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,955.1 | 1,310.0 | 3.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,705.0 | 450.0 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.3 | 109.6 | 3.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,865.0 | 490.0 | 3.81× faster |
| ravel multi index | 3 elements | 683.5 | 179.5 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,818.0 | 735.5 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 521.1 | 135.7 | 3.84× faster |
| identity | 2 × 2 | 1,137.5 | 296.0 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,730.0 | 710.0 | 3.85× faster |
| operator.matmul | 1,024 elements | 919.0 | 239.0 | 3.85× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 800.0 | 3.85× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,667.5 | 433.0 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 553.8 | 143.7 | 3.85× faster |
| integer operator.matmul | 3 elements, int64 | 483.0 | 125.3 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Array method: prod | 1,024 elements | 1,945.5 | 503.5 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.3 | 114.2 | 3.89× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 846.0 | 217.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 906.5 | 232.5 | 3.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 535.0 | 137.1 | 3.90× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 461.0 | 118.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.0 | 111.6 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 538.6 | 137.1 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.5 | 700.0 | 3.93× faster |
| broadcast shapes | 3 elements | 913.5 | 232.0 | 3.94× faster |
| rollaxis | 1 × 3 | 503.0 | 127.5 | 3.95× faster |
| where | 3 elements | 489.7 | 124.1 | 3.95× faster |
| Output reuse: amax | 512 × 3, float64 | 8,495.1 | 2,150.0 | 3.95× faster |
| rollaxis | 16 × 64 | 504.5 | 127.5 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.9 | 111.4 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 553.0 | 139.2 | 3.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,621.1 | 3,418.0 | 3.99× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 563.8 | 141.4 | 3.99× faster |
| inner | 1,024 elements | 957.5 | 240.0 | 3.99× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,330.0 | 3.99× faster |
| squared length | 1,024 elements | 818.1 | 204.7 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.3 | 137.4 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,320.1 | 1,330.0 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.2 | 107.0 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.1 | 550.0 | 4.03× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 5,041.5 | 1,250.0 | 4.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,025.0 | 750.0 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| deg2rad | 1,024 elements | 1,190.6 | 293.7 | 4.05× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,666.5 | 409.5 | 4.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,163.1 | 2,975.0 | 4.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.8 | 108.4 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,389.4 | 12,498.6 | 4.11× faster |
| broadcast to | 3 elements | 1,587.0 | 385.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| full | 3 elements | 474.5 | 115.0 | 4.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 310.0 | 4.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,755.2 | 3,570.0 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.6 | 113.8 | 4.14× faster |
| linspace: dtype=bool | 512 samples | 3,830.0 | 920.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| radians | 1,024 elements | 1,246.6 | 299.1 | 4.17× faster |
| repeat | 1,024 elements | 1,911.0 | 458.0 | 4.17× faster |
| expand dims | 3 elements | 1,182.5 | 283.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 680.0 | 4.19× faster |
| 2D vector addition | existing row, tuple as right operand | 443.1 | 105.7 | 4.19× faster |
| Output reuse: var | 512 × 3, float64 | 14,590.1 | 3,480.0 | 4.19× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,860.2 | 6,875.1 | 4.20× faster |
| Array method: all | 3 elements | 614.2 | 146.3 | 4.20× faster |
| expand dims | 1,024 elements | 1,193.5 | 283.5 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.8 | 107.3 | 4.21× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,862.5 | 14,688.1 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,375.7 | 5,038.7 | 4.24× faster |
| hstack | 1,024 elements | 1,427.7 | 335.5 | 4.26× faster |
| 2D vector addition | existing row, tuple as left operand | 471.3 | 110.6 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 1,500.0 | 4.27× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 150.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.4 | 106.1 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| integer true divide | 3 elements, int64 | 551.4 | 128.4 | 4.29× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,735.3 | 7,135.1 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 476.3 | 110.4 | 4.31× faster |
| broadcast to | 1,024 elements | 1,626.5 | 377.0 | 4.31× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.1 | 920.0 | 4.33× faster |
| integer divide | 3 elements, int64 | 555.3 | 128.3 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.8 | 107.9 | 4.35× faster |
| full like | 3 elements | 621.5 | 142.5 | 4.36× faster |
| unique: return index | 512 elements | 8,640.1 | 1,980.0 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 448.2 | 102.7 | 4.36× faster |
| 3D vector addition | existing row, tuple as right operand | 474.0 | 108.6 | 4.36× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,025.0 | 920.0 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 21,581.7 | 4,923.3 | 4.38× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 335.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.1 | 985.0 | 4.42× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 21,083.7 | 4,771.5 | 4.42× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,640.1 | 3,310.1 | 4.42× faster |
| array split | 1,024 elements | 4,674.5 | 1,056.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,526.0 | 1,022.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,730.2 | 6,225.1 | 4.45× faster |
| repeat | 3 elements | 637.5 | 142.0 | 4.49× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 630.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.5 | 600.0 | 4.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,390.0 | 1,640.0 | 4.51× faster |
| indices | 32 × 32 | 2,434.5 | 540.0 | 4.51× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 510.0 | 4.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.1 | 520.0 | 4.52× faster |
| meshgrid | two 3-element vectors | 7,300.1 | 1,613.0 | 4.53× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.1 | 950.0 | 4.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,675.1 | 1,030.0 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 478.4 | 105.3 | 4.54× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,165.4 | 10,138.6 | 4.55× faster |
| Arguments: var correction | 512 × 3, float64 | 15,430.1 | 3,380.1 | 4.56× faster |
| array split | 3 elements | 4,092.0 | 893.0 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 720.0 | 4.58× faster |
| zeros like: dtype=bool | 8 elements | 825.0 | 180.0 | 4.58× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 280.0 | 4.61× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,868.2 | 5,825.5 | 4.61× faster |
| split | 1,024 elements | 5,268.0 | 1,142.0 | 4.61× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 660.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,500.0 | 4.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,500.0 | 4.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| operator.matmul | 3 elements | 462.0 | 99.0 | 4.67× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,555.0 | 332.0 | 4.68× faster |
| Output reuse: stack | 512 × 3, float64 | 4,780.0 | 1,020.0 | 4.69× faster |
| interp | 1,024 elements | 3,496.5 | 745.5 | 4.69× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,000.3 | 5,955.1 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,230.1 | 1,105.0 | 4.73× faster |
| argwhere | 1,024 elements | 3,476.6 | 732.9 | 4.74× faster |
| integer operator.true divide | 3 elements, int64 | 568.4 | 119.4 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| 2D vector cross product | pre-existing rows | 349.7 | 73.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 750.0 | 4.80× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 180.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.1 | 1,860.0 | 4.84× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,470.2 | 5,670.0 | 4.84× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 425.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| prod | 1,024 elements | 2,221.0 | 457.0 | 4.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,680.2 | 5,690.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,390.2 | 5,810.1 | 4.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,695.1 | 960.0 | 4.89× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,750.1 | 970.0 | 4.90× faster |
| interp | 3 elements | 595.0 | 121.5 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| isneginf | 1,024 elements | 1,154.0 | 234.5 | 4.92× faster |
| Array method: mean | 1,024 elements | 1,573.0 | 319.5 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.1 | 960.0 | 4.94× faster |
| linalg.det | 32 × 32 | 6,262.9 | 1,267.7 | 4.94× faster |
| array | 1,024 elements | 18,511.2 | 3,743.1 | 4.95× faster |
| take | 3 elements | 701.0 | 141.5 | 4.95× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,700.2 | 5,175.1 | 4.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,020.2 | 5,640.1 | 4.97× faster |
| dot | 3 elements | 359.7 | 72.4 | 4.97× faster |
| determinant | 32 × 32 | 6,324.9 | 1,267.5 | 4.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 3D vector dot product | pre-existing rows | 366.4 | 73.1 | 5.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 350.0 | 5.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 350.0 | 5.04× faster |
| 2D vector dot product | pre-existing rows | 365.6 | 72.2 | 5.06× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,033.8 | 6,506.1 | 5.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.5 | 800.0 | 5.13× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,025.1 | 590.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,870.3 | 5,410.0 | 5.15× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,540.2 | 5,140.1 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| inner | 3 elements | 496.0 | 96.0 | 5.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,225.2 | 5,180.0 | 5.26× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 190.0 | 5.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 150.0 | 5.33× faster |
| 3D vector squared length | pre-existing rows | 387.4 | 72.6 | 5.34× faster |
| Array method: mean | 3 elements | 1,406.5 | 263.5 | 5.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,285.0 | 240.0 | 5.35× faster |
| cross | 1,024 × 3 | 16,939.6 | 3,156.3 | 5.37× faster |
| rad2deg | 1,024 elements | 1,193.1 | 221.6 | 5.38× faster |
| degrees | 1,024 elements | 1,197.0 | 222.2 | 5.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| squared length | 3 elements | 392.0 | 72.5 | 5.41× faster |
| split | 3 elements | 5,071.5 | 933.0 | 5.44× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 200.0 | 5.45× faster |
| Output reuse: amin | 512 × 3, float64 | 8,475.1 | 1,550.0 | 5.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,147.0 | 208.0 | 5.51× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 320.0 | 5.53× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,575.0 | 465.0 | 5.54× faster |
| Array protocol: contains | 1,024 int64 elements | 1,182.0 | 213.3 | 5.54× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,737.6 | 1,215.5 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 620.0 | 5.55× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,817.6 | 1,224.5 | 5.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.1 | 490.0 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,100.1 | 1,260.0 | 5.63× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,856.3 | 6,324.0 | 5.67× faster |
| 2D vector squared length | pre-existing rows | 389.8 | 68.7 | 5.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,905.1 | 1,900.0 | 5.74× faster |
| diagflat | 32 elements | 2,752.0 | 476.0 | 5.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,600.1 | 1,830.0 | 5.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,605.1 | 1,830.0 | 5.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,765.2 | 2,890.0 | 5.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Arguments: unique options | 512 elements | 16,750.2 | 2,860.1 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,964.0 | 673.5 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| isclose | 1,024 elements | 11,265.6 | 1,890.0 | 5.96× faster |
| argmin | 3 elements | 832.0 | 139.5 | 5.96× faster |
| interp.unordered | 3 elements | 745.0 | 124.5 | 5.98× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,753.2 | 4,793.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| random.uniform | 3 elements | 1,094.5 | 182.0 | 6.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,325.0 | 220.0 | 6.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,855.0 | 470.0 | 6.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| isposinf | 1,024 elements | 1,433.5 | 235.5 | 6.09× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| around | 3 elements | 730.0 | 119.5 | 6.11× faster |
| argmax | 3 elements | 798.5 | 130.5 | 6.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 310.0 | 6.19× faster |
| ones | 3 elements | 555.5 | 89.1 | 6.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 145.0 | 6.28× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| zeros like | 1,024 elements | 923.2 | 145.1 | 6.36× faster |
| Output reuse: amin | 8 × 3, float64 | 1,465.0 | 230.0 | 6.37× faster |
| outer | 3 elements | 1,088.5 | 170.5 | 6.38× faster |
| diagflat | 3 elements | 2,416.5 | 376.5 | 6.42× faster |
| hstack | 3 elements | 939.2 | 146.2 | 6.42× faster |
| linspace | 1,024 elements | 3,208.7 | 497.4 | 6.45× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| sum | 1,024 elements | 1,116.1 | 172.1 | 6.49× faster |
| ones like | 3 elements | 773.5 | 118.5 | 6.53× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,137.5 | 174.0 | 6.54× faster |
| isneginf | 3 elements | 830.5 | 127.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,050.0 | 6.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 220.0 | 6.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 220.0 | 6.59× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,321.5 | 199.0 | 6.64× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,089.2 | 3,915.0 | 6.66× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 210.0 | 6.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.1 | 190.0 | 6.68× faster |
| searchsorted | 3 elements | 651.5 | 96.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| unique: return index | 8 elements | 2,790.1 | 410.0 | 6.81× faster |
| tile | 1,024 elements | 2,260.0 | 328.5 | 6.88× faster |
| linspace: dtype=int64 | 8 samples | 3,310.1 | 480.0 | 6.90× faster |
| ptp | 3 elements | 1,396.5 | 200.0 | 6.98× faster |
| argsort | 3 elements, non-monotonic | 993.0 | 142.0 | 6.99× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,240.2 | 2,310.0 | 7.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,800.0 | 7.06× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,750.0 | 1,800.0 | 7.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,390.0 | 195.0 | 7.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| allclose | 1,024 elements | 12,470.6 | 1,731.0 | 7.20× faster |
| linspace: dtype=bool | 8 samples | 3,175.1 | 440.0 | 7.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| linspace: dtype=float64 | 8 samples | 2,910.0 | 400.0 | 7.27× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,310.0 | 180.0 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| any | 3 elements | 1,214.5 | 165.5 | 7.34× faster |
| cumsum | 3 elements | 1,033.5 | 140.5 | 7.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 410.0 | 7.49× faster |
| round | 3 elements | 682.8 | 90.9 | 7.51× faster |
| prod | 3 elements | 967.0 | 128.0 | 7.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 150.0 | 7.60× faster |
| linspace: endpoint=False | 8 samples | 2,610.0 | 340.0 | 7.68× faster |
| linspace: retstep=True | 8 samples | 2,700.0 | 350.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 180.0 | 7.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| fabs | 1,024 elements | 2,388.0 | 308.0 | 7.75× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,339.0 | 172.5 | 7.76× faster |
| Arguments: interp period | 8 elements | 5,830.1 | 750.0 | 7.77× faster |
| zeros like | 3 elements | 719.9 | 91.2 | 7.89× faster |
| indices | 2 × 2 | 1,675.5 | 210.0 | 7.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,565.1 | 1,680.0 | 8.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| isposinf | 3 elements | 1,043.5 | 127.5 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| 3D vector squared distance | pre-existing rows | 609.3 | 74.2 | 8.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| cumprod | 3 elements | 951.0 | 113.3 | 8.39× faster |
| any | 1,024 elements | 1,380.5 | 164.0 | 8.42× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,622.0 | 190.0 | 8.54× faster |
| interp.unordered | 1,024 elements | 46,898.4 | 5,438.5 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,003.0 | 231.0 | 8.67× faster |
| amax | 3 elements | 970.6 | 111.4 | 8.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 996.1 | 113.5 | 8.78× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,025.0 | 230.0 | 8.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,477.0 | 166.0 | 8.90× faster |
| mean | 1,024 elements | 1,968.5 | 221.0 | 8.91× faster |
| interp.periodic | 3 elements | 5,688.0 | 638.0 | 8.92× faster |
| squared distance | 3 elements | 647.8 | 72.6 | 8.92× faster |
| 2D vector squared distance | pre-existing rows | 660.9 | 72.9 | 9.07× faster |
| roll | 1,024 elements | 4,548.5 | 500.0 | 9.10× faster |
| amin | 3 elements | 959.4 | 105.4 | 9.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| var | 1,024 elements | 5,836.0 | 638.5 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| std | 1,024 elements | 6,428.1 | 700.5 | 9.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.5 | 700.0 | 9.21× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,634.0 | 174.0 | 9.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 260.0 | 9.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.2 | 1,710.0 | 9.47× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.1 | 515.0 | 9.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| nansum | 1,024 elements, finite/NaN | 5,070.5 | 528.0 | 9.60× faster |
| 2D vector length (norm) | pre-existing rows | 773.3 | 80.1 | 9.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,538.0 | 260.5 | 9.74× faster |
| 3D vector length (norm) | pre-existing rows | 775.0 | 79.3 | 9.77× faster |
| linalg.norm | 3 elements | 805.1 | 82.3 | 9.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 650.5 | 9.84× faster |
| clip | 3 elements | 1,344.4 | 134.1 | 10.03× faster |
| mean | 3 elements | 1,679.0 | 165.0 | 10.18× faster |
| distance | 3 elements | 1,040.9 | 101.8 | 10.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| all | 3 elements | 1,170.0 | 112.6 | 10.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,645.1 | 825.0 | 10.48× faster |
| 3D vector distance | pre-existing rows | 1,072.4 | 101.6 | 10.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,297.7 | 1,996.0 | 10.67× faster |
| 2D vector distance | pre-existing rows | 1,087.9 | 101.1 | 10.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,645.1 | 245.0 | 10.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,510.0 | 230.0 | 10.91× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,726.5 | 158.0 | 10.93× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,025.1 | 180.0 | 11.25× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,683.5 | 148.0 | 11.38× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,144.7 | 1,769.5 | 11.38× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,851.6 | 590.0 | 11.61× faster |
| random.randint | 3 elements | 2,701.5 | 232.5 | 11.62× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,400.0 | 600.0 | 12.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,830.1 | 470.0 | 12.40× faster |
| 3D vector normalization | pre-existing rows | 1,174.7 | 92.8 | 12.66× faster |
| unique: axis=0, return counts | 512 × 2 | 138,661.2 | 10,890.1 | 12.73× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,949.0 | 151.0 | 12.91× faster |
| Output reuse: var | 8 × 3, float64 | 5,580.1 | 430.0 | 12.98× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 380.0 | 13.03× faster |
| roll | 3 elements | 4,181.5 | 321.0 | 13.03× faster |
| normalize | 3 elements | 1,160.8 | 87.2 | 13.31× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,390.1 | 930.0 | 13.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,911.3 | 11,220.1 | 13.36× faster |
| unique: axis=0, return index | 512 × 2 | 148,266.3 | 11,095.0 | 13.36× faster |
| linalg.det | 3 × 3 | 1,594.8 | 119.0 | 13.40× faster |
| determinant | 3 × 3 | 1,596.9 | 119.0 | 13.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,955.1 | 220.0 | 13.43× faster |
| 2D vector normalization | pre-existing rows | 1,169.8 | 86.6 | 13.51× faster |
| Output reuse: std | 8 × 3, float64 | 5,890.1 | 435.0 | 13.54× faster |
| unique: return counts | 8 elements | 5,000.0 | 360.0 | 13.89× faster |
| linspace | 3 elements | 2,532.1 | 180.8 | 14.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,485.1 | 390.0 | 14.06× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,685.1 | 540.0 | 14.23× faster |
| tile | 3 elements | 2,046.0 | 140.5 | 14.56× faster |
| argwhere | 3 elements | 1,659.7 | 113.0 | 14.69× faster |
| nanmax | 3 elements, finite/NaN | 1,642.0 | 109.5 | 15.00× faster |
| Arguments: var correction | 8 × 3, float64 | 5,425.1 | 360.0 | 15.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,315.1 | 550.0 | 15.12× faster |
| nanmin | 3 elements, finite/NaN | 1,671.0 | 109.5 | 15.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,735.0 | 570.0 | 15.32× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,800.0 | 370.0 | 15.68× faster |
| Arguments: unique options | 8 elements | 8,935.1 | 560.0 | 15.96× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 350.0 | 16.20× faster |
| Array protocol: contains | 3 int64 elements | 1,064.2 | 64.7 | 16.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,640.1 | 340.0 | 16.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,395.1 | 320.0 | 16.86× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,396.6 | 11,415.1 | 17.20× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,859.5 | 164.0 | 17.44× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,959.0 | 216.0 | 18.33× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,037.2 | 1,270.0 | 18.93× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,942.0 | 206.0 | 19.14× faster |
| nansum | 3 elements, finite/NaN | 2,343.5 | 108.5 | 21.60× faster |
| unique | 3 elements | 4,600.0 | 206.5 | 22.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,375.1 | 650.0 | 31.35× faster |
| isclose | 3 elements | 10,192.6 | 304.5 | 33.47× faster |
| unique: axis=0, return index | 8 × 2 | 16,020.1 | 460.0 | 34.83× faster |
| std | 3 elements | 5,621.6 | 160.5 | 35.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,145.2 | 610.0 | 36.30× faster |
| unique: axis=0, return counts | 8 × 2 | 19,130.1 | 500.0 | 38.26× faster |
| var | 3 elements | 4,907.5 | 123.5 | 39.74× faster |
| allclose | 3 elements | 10,246.6 | 153.0 | 66.97× faster |
| cross | 3 elements | 11,028.1 | 94.5 | 116.70× faster |
| Array protocol: repr | 3 int64 elements | 13,470.1 | 109.4 | 123.13× faster |
| 3D vector cross product | pre-existing rows | 11,601.1 | 91.5 | 126.79× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 26,805.2 | 174.0 | 154.05× faster |
| coplanar | 4 points | 13,897.1 | 50.0 | 277.94× faster |
| coplanar | 1,024 points | 725,289.9 | 973.5 | 745.03× faster |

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
