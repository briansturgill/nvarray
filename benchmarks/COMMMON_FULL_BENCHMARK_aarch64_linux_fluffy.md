# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 19:41 MST on **fluffy**

**4406 benchmark measurements** · **2203 NumPy comparisons**

nvarray faster than NumPy: **2155/2203**
Median nvarray vs NumPy: **2.30× faster** · Average nvarray vs NumPy: **3.86× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,487.0 | 49,594.0 | 3.97× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,669.0 | 33,656.5 | 2.88× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,979.5 | 28,368.5 | 2.58× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,283.0 | 5,896.0 | 2.58× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,642.5 | 34,648.0 | 2.37× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,539.0 | 33,446.0 | 2.30× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 379.0 | 709.0 | 1.87× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,954.5 | 7,529.0 | 1.52× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,076.5 | 7,528.0 | 1.48× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,079.5 | 7,532.0 | 1.48× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 396.5 | 566.5 | 1.43× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 407.5 | 573.0 | 1.41× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 392.5 | 550.5 | 1.40× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,887.0 | 14,678.0 | 1.35× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 323.5 | 417.0 | 1.29× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,691.0 | 14,973.0 | 1.28× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 335.5 | 425.0 | 1.27× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,304.0 | 11,696.5 | 1.26× slower |
| minimum **NumPy wins** | 1,024 elements | 481.9 | 600.5 | 1.25× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 330.0 | 404.0 | 1.22× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 332.0 | 405.0 | 1.22× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 539.5 | 657.5 | 1.22× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 340.0 | 414.0 | 1.22× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 331.5 | 403.0 | 1.22× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,494.5 | 25,184.0 | 1.17× slower |
| fmax **NumPy wins** | 1,024 elements | 476.0 | 555.5 | 1.17× slower |
| fmin.different **NumPy wins** | 1,024 elements | 450.5 | 524.0 | 1.16× slower |
| fmin **NumPy wins** | 1,024 elements | 485.5 | 558.0 | 1.15× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,311.5 | 17,587.5 | 1.15× slower |
| argmax **NumPy wins** | 1,024 elements | 1,185.5 | 1,355.0 | 1.14× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,564.0 | 16,127.0 | 1.11× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,705.5 | 11,771.5 | 1.10× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,719.0 | 12,703.5 | 1.08× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,024.5 | 7,433.0 | 1.06× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,638.0 | 9,128.0 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 221,967.8 | 231,856.8 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,665.5 | 5,917.5 | 1.04× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,250.0 | 1,305.0 | 1.04× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 145.0 | 150.0 | 1.03× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,760.0 | 10,090.0 | 1.03× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,682.0 | 5,868.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.0 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,710.0 | 5,779.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 68.0 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,658.0 | 8,706.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| arctan2 | 1,024 elements | 8,409.6 | 8,402.8 | 1.00× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,653.5 | 8,631.5 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,050.0 | 1.00× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,772.5 | 5,749.0 | 1.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 865.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,806.5 | 5,771.0 | 1.01× faster |
| maximum | 1,024 elements | 453.9 | 450.7 | 1.01× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,440.0 | 6,388.0 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 11,800.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 13,149.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,300.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,950.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 10,330.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 11,900.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,700.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 16,100.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 20,600.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,585.0 | 7,409.9 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,250.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 7,140.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 6,040.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,650.0 | 11,295.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,850.0 | 5,670.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,700.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,800.0 | 1.03× faster |
| log10 | 1,024 elements | 5,280.5 | 5,105.0 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,387.5 | 6,170.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,300.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 840.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,897.0 | 6,655.5 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,000.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,980.0 | 4,800.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,100.0 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,150.0 | 11,700.0 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,366.5 | 6,128.5 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,655.5 | 8,330.0 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,710.5 | 8,366.5 | 1.04× faster |
| log1p | 1,024 elements | 4,997.5 | 4,794.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,000.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,398.5 | 6,124.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,868.0 | 3,693.0 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,756.0 | 8,352.0 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 53.5 | 1.05× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,756.5 | 8,330.0 | 1.05× faster |
| arccos | 1,024 elements | 4,547.3 | 4,317.0 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,234.4 | 1,171.0 | 1.05× faster |
| cos | 1,024 elements | 4,429.6 | 4,194.6 | 1.06× faster |
| arcsin | 1,024 elements | 4,151.5 | 3,926.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,100.0 | 15,205.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 214.3 | 201.7 | 1.06× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,531.5 | 6,127.0 | 1.07× faster |
| arctan | 1,024 elements | 3,468.0 | 3,246.5 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,377.5 | 69,457.5 | 1.07× faster |
| sin | 1,024 elements | 3,946.9 | 3,683.1 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,653.5 | 84,542.0 | 1.07× faster |
| tan | 1,024 elements | 4,379.7 | 4,072.1 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 11,900.0 | 1.08× faster |
| sinh | 1,024 elements | 7,213.5 | 6,677.5 | 1.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 1,960.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,785.0 | 6,250.0 | 1.09× faster |
| divide | 1,024 elements | 484.7 | 446.2 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 2,800.0 | 1.09× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,825.0 | 3,511.0 | 1.09× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 440.0 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 2,700.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,700.0 | 1.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,830.0 | 5,330.0 | 1.09× faster |
| Array method: tolist | 3 elements | 140.0 | 127.7 | 1.10× faster |
| sin out | 512 elements | 2,380.0 | 2,170.0 | 1.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 11,300.0 | 1.10× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,629.5 | 3,301.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| right shift | 1,024 elements | 577.3 | 524.1 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,945.5 | 65,141.5 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,300.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,750.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,500.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| true divide | 1,024 elements | 489.7 | 440.7 | 1.11× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 5,550.0 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 6,140.0 | 5,500.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 475.0 | 425.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 6,479.9 | 1.13× faster |
| Array method: tobytes | 3 elements | 98.1 | 86.8 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,118.5 | 51,958.0 | 1.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 18,867.5 | 16,555.5 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 4,200.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,756.0 | 16,344.5 | 1.15× faster |
| ptp | 1,024 elements | 1,641.0 | 1,428.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.5 | 203.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Array method: min | 1,024 elements | 539.8 | 465.9 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 294.3 | 253.0 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 10,680.0 | 9,170.0 | 1.16× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,774.4 | 80,495.4 | 1.16× faster |
| power | 1,024 elements | 6,843.9 | 5,874.4 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| bincount | 1,024 elements | 1,257.0 | 1,072.5 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 810.0 | 1.17× faster |
| pow | 1,024 elements | 6,894.3 | 5,875.7 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 8,200.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 485.0 | 410.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 190.0 | 160.5 | 1.18× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,892.0 | 4,128.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,100.0 | 1.19× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 134.9 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,400.0 | 1.19× faster |
| logical and | 1,024 elements | 774.3 | 650.5 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,099.9 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 899.9 | 750.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,475.0 | 11,227.5 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,900.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.0 | 118.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,953.5 | 4,097.5 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 4,370.0 | 1.21× faster |
| log2 | 1,024 elements | 3,697.5 | 3,048.5 | 1.21× faster |
| Array method: max | 1,024 elements | 543.4 | 448.0 | 1.21× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,401.6 | 1,147.8 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| Array method: transpose | 3 elements | 200.5 | 164.0 | 1.22× faster |
| log | 1,024 elements | 3,632.0 | 2,957.0 | 1.23× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 187.2 | 150.3 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 670.0 | 1.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,271.5 | 6,586.5 | 1.26× faster |
| Output reuse: log | 512 × 3, float64 | 5,580.0 | 4,440.0 | 1.26× faster |
| Array method: ravel | 3 elements | 119.4 | 94.9 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 2,500.0 | 1.26× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,350.0 | 9,000.0 | 1.26× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,730.0 | 20,210.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,075.0 | 21,249.9 | 1.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 2,809.9 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 899.9 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,866.5 | 36,257.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| sqrt out | 512 elements | 510.0 | 390.0 | 1.31× faster |
| Array method: reshape | 3 elements | 179.4 | 137.1 | 1.31× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 349.5 | 267.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 118.9 | 90.6 | 1.31× faster |
| zeros | 1,024 elements | 229.1 | 174.4 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| sqrt | 1,024 elements | 618.4 | 468.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| unique | 1,024 elements | 8,359.9 | 6,322.1 | 1.32× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,645.0 | 20,135.0 | 1.32× faster |
| random.rand | 1,024 elements | 3,889.5 | 2,934.5 | 1.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,165.0 | 21,240.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,390.0 | 20,605.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: abs | 512 × 3, float64 | 520.0 | 390.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 6,950.0 | 1.34× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,661.0 | 3,478.5 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,340.0 | 20,350.0 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 445.0 | 330.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| Output reuse: negative | 512 × 3, float64 | 530.0 | 390.0 | 1.36× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 353.5 | 260.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,540.0 | 6,262.5 | 1.36× faster |
| floor | 1,024 elements | 383.2 | 280.9 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 3,385.0 | 1.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 443,505.7 | 324,840.3 | 1.37× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 710.0 | 1.37× faster |
| Column-major output: add | 16 × 8, float64, transposed | 356.0 | 260.5 | 1.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,095.0 | 21,280.0 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 340.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,800.0 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,300.0 | 3,870.0 | 1.37× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,388.1 | 1,013.0 | 1.37× faster |
| ceil | 1,024 elements | 385.6 | 281.1 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,150.0 | 1.37× faster |
| hypot | 1,024 elements | 4,481.8 | 3,264.7 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,240.0 | 9,640.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,215.0 | 21,269.9 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,220.5 | 1,616.0 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 8,000.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,320.0 | 960.0 | 1.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 690.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 8,700.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,900.0 | 1.38× faster |
| operator.right shift | 1,024 elements | 627.1 | 452.4 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 2,200.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 8,200.0 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 970.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,209.4 | 868.5 | 1.39× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,080.5 | 3,646.0 | 1.39× faster |
| count nonzero | 1,024 elements | 506.5 | 363.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,871.5 | 5,622.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 2,100.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 7,900.0 | 1.41× faster |
| isfinite | 1,024 elements | 383.0 | 271.5 | 1.41× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,132.5 | 1,511.0 | 1.41× faster |
| in-place mod | 1,024 elements | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,200.0 | 1.42× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 358.5 | 252.5 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,340.0 | 9,390.0 | 1.42× faster |
| empty | 1,024 elements | 169.1 | 118.7 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 342.0 | 240.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| trunc | 1,024 elements | 459.0 | 321.0 | 1.43× faster |
| square | 1,024 elements | 422.0 | 295.0 | 1.43× faster |
| Output reuse: clip | 512 × 3, float64 | 1,875.0 | 1,310.0 | 1.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 477.5 | 333.5 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,350.0 | 1,640.0 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 391.6 | 273.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 346.5 | 241.5 | 1.43× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 344.0 | 239.5 | 1.44× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 348.5 | 242.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,460.5 | 7,243.0 | 1.44× faster |
| nvarray | 3 elements | 141.7 | 97.9 | 1.45× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 375,696.8 | 259,462.3 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 490.0 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,572.0 | 1,081.5 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,540.0 | 5,185.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,350.0 | 2,300.0 | 1.46× faster |
| random.seed | seed value | 1,525.0 | 1,047.0 | 1.46× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 351.0 | 240.5 | 1.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 585.0 | 400.0 | 1.46× faster |
| logical xor | 1,024 elements | 912.3 | 620.4 | 1.47× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 353.0 | 240.0 | 1.47× faster |
| abs | 1,024 elements | 393.8 | 267.4 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,809.8 | 1,907.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 590.0 | 1.47× faster |
| absolute | 1,024 elements | 406.0 | 275.2 | 1.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,920.0 | 9,410.0 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| nvarray | 1,024 elements | 229.5 | 154.9 | 1.48× faster |
| exp | 1,024 elements | 3,373.0 | 2,273.5 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.5 | 242.0 | 1.49× faster |
| integer mod | 1,024 elements, int64 | 1,664.7 | 1,120.4 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 390.0 | 1.49× faster |
| divmod | 1,024 elements | 5,509.8 | 3,702.4 | 1.49× faster |
| Column-major output: add | 16 × 8, int64, transposed | 359.5 | 240.5 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,978.5 | 3,327.0 | 1.50× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 338,314.8 | 225,946.4 | 1.50× faster |
| multiply | 1,024 elements | 457.1 | 305.0 | 1.50× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,625.5 | 3,750.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 580.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 599.9 | 1.50× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 370.0 | 246.5 | 1.50× faster |
| negative | 1,024 elements | 404.1 | 267.6 | 1.51× faster |
| integer less equal | 1,024 elements, int64 | 416.5 | 275.8 | 1.51× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 364.0 | 241.0 | 1.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,555.0 | 5,000.0 | 1.51× faster |
| isnan | 1,024 elements | 428.0 | 283.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,890.0 | 1,910.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 2,056.6 | 1,356.2 | 1.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 820.0 | 540.0 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,265.0 | 832.4 | 1.52× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| isinf | 1,024 elements | 416.0 | 272.5 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 830.0 | 1.53× faster |
| rint | 1,024 elements | 417.0 | 272.5 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,023.4 | 1,320.9 | 1.53× faster |
| subtract | 1,024 elements | 482.9 | 315.1 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| add | 1,024 elements | 482.3 | 314.5 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,143.5 | 9,864.0 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,374.5 | 3,496.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,636.7 | 1,064.5 | 1.54× faster |
| zeros | 3 elements | 141.2 | 91.8 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,000.0 | 3,900.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| logical not | 1,024 elements | 690.6 | 448.7 | 1.54× faster |
| integer less | 1,024 elements, int64 | 414.5 | 269.3 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| float64 | scalar 1,024 | 123.5 | 80.0 | 1.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,740.0 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 530.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 2,000.0 | 1.55× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 894.0 | 576.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 493,971.7 | 317,390.3 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 8,200.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,200.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,005.0 | 3,840.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.0 | 3,100.0 | 1.56× faster |
| greater equal | 1,024 elements | 429.2 | 274.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| empty | 3 elements | 136.7 | 87.3 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 530.0 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 530.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,163.5 | 1,380.5 | 1.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| array | 3 elements | 237.2 | 151.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,500.0 | 1.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,210.0 | 770.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,673.1 | 1,063.5 | 1.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 520.0 | 1.58× faster |
| Output reuse: arccos | 8 × 3, float64 | 395.0 | 250.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,150.0 | 1.58× faster |
| integer operator.negative | 1,024 elements, int64 | 420.2 | 265.6 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.9 | 155.3 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 7,500.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 7,500.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,100.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,600.0 | 1.59× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| iterable | 3 elements | 111.5 | 70.0 | 1.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,370.5 | 3,998.5 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 428.0 | 268.4 | 1.59× faster |
| floor divide | 1,024 elements | 4,888.9 | 3,061.8 | 1.60× faster |
| iterable | 1,024 elements | 111.0 | 69.5 | 1.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,485.0 | 4,680.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,599.5 | 1,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 799.9 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 799.9 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,462.0 | 3,411.5 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 420.2 | 262.4 | 1.60× faster |
| equal | 1,024 elements | 423.3 | 264.2 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 780.0 | 1.60× faster |
| random.uniform | 1,024 elements | 4,818.5 | 2,991.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,200.0 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| less | 1,024 elements | 425.3 | 263.6 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,850.0 | 1.61× faster |
| Array method: astype | 1,024 elements | 484.6 | 300.2 | 1.61× faster |
| sign | 1,024 elements | 753.7 | 464.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 6,000.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| integer add | 1,024 elements, int64 | 524.4 | 322.3 | 1.63× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,318.0 | 3,265.5 | 1.63× faster |
| mod | 1,024 elements | 5,145.8 | 3,159.7 | 1.63× faster |
| round.decimals | 1,024 elements | 2,243.0 | 1,375.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,750.0 | 7,200.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 6,600.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 6,600.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| in-place floor divide | 3 elements | 900.0 | 550.0 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 434.1 | 265.1 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 7,200.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| fabs | 3 elements | 235.0 | 143.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| remainder | 1,024 elements | 4,903.6 | 2,981.9 | 1.64× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,605.0 | 975.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| less equal | 1,024 elements | 455.7 | 275.7 | 1.65× faster |
| Array method: all | 1,024 elements | 835.3 | 504.9 | 1.65× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 869.5 | 525.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| power | 3 elements | 275.8 | 166.6 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,050.0 | 1.66× faster |
| remainder | 3 elements | 274.5 | 165.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| trunc | 3 elements | 255.0 | 153.0 | 1.67× faster |
| mod | 3 elements | 283.8 | 170.2 | 1.67× faster |
| integer absolute | 1,024 elements, int64 | 456.6 | 273.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| bitwise xor | 1,024 elements | 518.9 | 309.6 | 1.68× faster |
| pow | 3 elements | 288.7 | 172.0 | 1.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,125.0 | 670.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,850.0 | 1,100.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| radians | 3 elements | 244.4 | 145.1 | 1.68× faster |
| invert | 1,024 elements | 458.5 | 271.9 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,563.8 | 1,517.4 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| sin out | 8 elements | 330.0 | 195.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| greater | 1,024 elements | 447.9 | 264.5 | 1.69× faster |
| integer operator.invert | 1,024 elements, int64 | 474.9 | 280.4 | 1.69× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 2,150.0 | 1.70× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 1,430.0 | 1.70× faster |
| vecdot | 1,024 elements | 837.0 | 492.5 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| left shift | 1,024 elements | 538.0 | 316.4 | 1.70× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,850.0 | 16,960.0 | 1.70× faster |
| deg2rad | 3 elements | 243.1 | 142.8 | 1.70× faster |
| add | 3 elements | 258.2 | 151.3 | 1.71× faster |
| Array method: flatten | 1,024 elements | 350.6 | 205.4 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 459.9 | 269.0 | 1.71× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 707.0 | 413.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,250.0 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,684.0 | 2,152.5 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 443.4 | 258.9 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 671.7 | 392.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 443.0 | 257.7 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.7 | 260.8 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 511.9 | 296.4 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 512.3 | 296.1 | 1.73× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,677.5 | 13,104.5 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Array method: copy | 3 elements | 189.0 | 108.5 | 1.74× faster |
| subtract | 3 elements | 293.0 | 167.8 | 1.75× faster |
| not equal | 1,024 elements | 487.2 | 279.0 | 1.75× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 500,285.6 | 286,213.3 | 1.75× faster |
| fromiter | 3 elements | 431.0 | 246.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 526.3 | 300.5 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,650.0 | 1.76× faster |
| fmax | 3 elements | 267.5 | 152.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 2,300.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| operator.xor | 1,024 elements | 512.8 | 290.5 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 516.6 | 292.2 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,299.5 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Array method: copy | 1,024 elements | 343.9 | 194.2 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 1,140.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,661.5 | 6,577.5 | 1.77× faster |
| bitwise and | 1,024 elements | 544.9 | 306.9 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 870.0 | 490.0 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 532.3 | 299.8 | 1.78× faster |
| integer operator.equal | 1,024 elements, int64 | 468.5 | 263.7 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,250.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,513.5 | 13,760.5 | 1.78× faster |
| bitwise or | 1,024 elements | 545.8 | 306.3 | 1.78× faster |
| count nonzero | 16,384 values, packed bool | 845.5 | 474.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,850.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| square | 3 elements | 238.0 | 133.0 | 1.79× faster |
| Array method: flatten | 3 elements | 185.9 | 103.8 | 1.79× faster |
| multiply | 3 elements | 276.2 | 154.2 | 1.79× faster |
| take | 1,024 elements | 1,396.5 | 777.0 | 1.80× faster |
| rad2deg | 3 elements | 232.4 | 129.2 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,050.0 | 2,250.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 670.1 | 372.2 | 1.80× faster |
| signbit | 1,024 elements | 358.5 | 198.5 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 490.2 | 271.4 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,050.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| bitwise invert | 1,024 elements | 488.3 | 269.4 | 1.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,100.0 | 16,050.0 | 1.81× faster |
| integer operator.less equal | 1,024 elements, int64 | 472.8 | 260.4 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 468.0 | 256.8 | 1.82× faster |
| integer operator.absolute | 1,024 elements, int64 | 483.6 | 265.3 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,150.0 | 7,200.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,345.5 | 2,379.2 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,800.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| signbit | 3 elements | 238.5 | 130.0 | 1.83× faster |
| bitwise not | 1,024 elements | 494.5 | 269.5 | 1.83× faster |
| empty like | 3 elements | 206.5 | 112.5 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| floor divide | 3 elements | 268.6 | 145.8 | 1.84× faster |
| operator.left shift | 1,024 elements | 588.8 | 319.6 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| concatenate | 1,024 elements | 732.0 | 396.5 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,300.0 | 7,200.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,600.0 | 1.85× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 330.0 | 1.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 4,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| logical xor | 3 elements | 259.4 | 140.1 | 1.85× faster |
| arcsinh | 3 elements | 258.0 | 139.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 490.0 | 1.86× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,207.0 | 25,943.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 2,150.0 | 1.86× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,099.0 | 4,352.0 | 1.86× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,235.0 | 1,200.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 193.0 | 103.5 | 1.86× faster |
| fmin | 3 elements | 277.0 | 148.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 6,000.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 560.0 | 300.0 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 509.5 | 272.7 | 1.87× faster |
| log10 | 3 elements | 258.0 | 138.0 | 1.87× faster |
| concatenate | 3 elements | 396.5 | 212.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| degrees | 3 elements | 236.6 | 126.3 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,500.0 | 1.88× faster |
| ndim | 3 elements | 168.0 | 89.5 | 1.88× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,731.5 | 25,410.5 | 1.88× faster |
| frombuffer.writable | 3 elements | 194.5 | 103.5 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 335.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 335.0 | 1.88× faster |
| expm1 | 3 elements | 237.0 | 126.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| ndim | 1,024 elements | 169.5 | 90.0 | 1.88× faster |
| sinh | 3 elements | 259.0 | 137.5 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 294.1 | 156.1 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 345.0 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.0 | 390.0 | 1.88× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,235.0 | 16,570.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,350.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.0 | 3,200.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 660.0 | 1.89× faster |
| arcsin | 3 elements | 242.5 | 128.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| isfinite | 3 elements | 251.0 | 131.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| integer maximum | 1,024 elements, int64 | 465.8 | 243.9 | 1.91× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,805.0 | 16,100.0 | 1.91× faster |
| logical or | 3 elements | 263.4 | 137.6 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 6,000.0 | 1.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| logical or | 1,024 elements | 810.6 | 422.9 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 300.2 | 156.5 | 1.92× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,512.0 | 6,521.0 | 1.92× faster |
| 2D vector addition | pre-existing rows | 286.9 | 149.2 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| arctan | 3 elements | 241.5 | 125.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| log1p | 3 elements | 248.5 | 129.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 5,800.0 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 570.0 | 295.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| isnan | 3 elements | 253.0 | 130.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 330.0 | 170.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 245.0 | 126.0 | 1.94× faster |
| divide | 3 elements | 269.1 | 138.3 | 1.95× faster |
| log | 3 elements | 241.5 | 124.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,585.6 | 814.1 | 1.95× faster |
| exp | 3 elements | 242.5 | 124.5 | 1.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 3,900.0 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.0 | 3,550.0 | 1.95× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 140.0 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 304.3 | 154.9 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| unique: return counts | 512 elements | 7,350.0 | 3,730.0 | 1.97× faster |
| log2 | 3 elements | 245.5 | 124.5 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 1,331.3 | 674.1 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,277.3 | 645.7 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 293.4 | 148.3 | 1.98× faster |
| integer divmod | 3 elements, int64 | 586.0 | 296.1 | 1.98× faster |
| 3D vector addition | pre-existing rows | 302.7 | 152.4 | 1.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,125.0 | 565.0 | 1.99× faster |
| integer multiply | 3 elements, int64 | 278.8 | 139.7 | 2.00× faster |
| integer add | 3 elements, int64 | 260.2 | 130.2 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,650.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 440.0 | 220.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| normalize | 1,024 elements | 2,022.2 | 1,008.8 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,582.9 | 789.1 | 2.01× faster |
| true divide | 3 elements | 265.6 | 132.3 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,276.0 | 1,131.0 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 1,346.8 | 668.8 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.5 | 188.5 | 2.02× faster |
| integer operator.power | 1,024 elements, int64 | 1,573.7 | 776.8 | 2.03× faster |
| operator.divmod | 3 elements | 633.7 | 312.7 | 2.03× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,296.0 | 1,623.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: negative | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,871.9 | 1,903.7 | 2.03× faster |
| copy | 3 elements | 300.0 | 147.5 | 2.03× faster |
| column stack | 1,024 elements | 1,693.5 | 832.5 | 2.03× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,495.0 | 7,117.0 | 2.04× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,100.0 | 540.0 | 2.04× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,293.7 | 634.9 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| arctan2 | 3 elements | 278.0 | 136.2 | 2.04× faster |
| fmin.different | 3 elements | 238.0 | 116.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| integer power | 3 elements, int64 | 256.5 | 125.0 | 2.05× faster |
| Array method: astype | 3 elements | 246.3 | 119.8 | 2.06× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,456.5 | 705.5 | 2.06× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: right shift | 8 × 3, int64 | 560.0 | 270.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 848.5 | 408.5 | 2.08× faster |
| empty like | 1,024 elements | 236.0 | 113.5 | 2.08× faster |
| integer equal | 3 elements, int64 | 262.5 | 126.2 | 2.08× faster |
| integer pow | 3 elements, int64 | 264.7 | 127.1 | 2.08× faster |
| copy | 1,024 elements | 513.5 | 246.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer subtract | 3 elements, int64 | 274.6 | 131.6 | 2.09× faster |
| isinf | 3 elements | 276.5 | 132.5 | 2.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 720.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| rint | 3 elements | 230.0 | 109.5 | 2.10× faster |
| floor | 3 elements | 239.5 | 113.7 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 479.5 | 227.5 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 270.8 | 128.2 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 240.0 | 2.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,870.0 | 880.0 | 2.12× faster |
| bitwise or | 3 elements | 260.2 | 122.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| integer less | 3 elements, int64 | 260.0 | 122.0 | 2.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| squared length | 16,384 values, packed bool | 805.0 | 376.5 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| right shift | 3 elements | 265.4 | 123.6 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,350.0 | 7,600.0 | 2.15× faster |
| isscalar | 1,024 elements | 531.5 | 247.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 560.0 | 260.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 7,500.0 | 2.16× faster |
| less | 3 elements | 266.3 | 123.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: fabs | 8 × 3, float64 | 325.0 | 150.0 | 2.17× faster |
| logical and | 3 elements | 262.9 | 121.2 | 2.17× faster |
| where | 1,024 elements | 1,104.5 | 508.8 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| isscalar | 3 elements | 535.5 | 246.0 | 2.18× faster |
| equal | 3 elements | 263.4 | 121.0 | 2.18× faster |
| integer not equal | 3 elements, int64 | 261.9 | 120.2 | 2.18× faster |
| logical not | 3 elements | 235.1 | 107.9 | 2.18× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 697.5 | 320.0 | 2.18× faster |
| bitwise and | 3 elements | 268.8 | 123.1 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 1,900.0 | 2.18× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 981.0 | 449.0 | 2.18× faster |
| integer less equal | 3 elements, int64 | 262.7 | 120.2 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 5,900.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 261.8 | 119.7 | 2.19× faster |
| less equal | 3 elements | 278.5 | 127.2 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| bitwise not | 3 elements | 230.3 | 105.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 6,900.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 5,600.0 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 405.6 | 184.4 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,639.5 | 7,097.0 | 2.20× faster |
| greater equal | 3 elements | 265.7 | 120.3 | 2.21× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 410.0 | 185.5 | 2.21× faster |
| size | 3 elements | 198.0 | 89.5 | 2.21× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 411.0 | 185.5 | 2.22× faster |
| ceil | 3 elements | 234.1 | 105.6 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| not equal | 3 elements | 270.0 | 121.4 | 2.22× faster |
| left shift | 3 elements | 277.8 | 124.7 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 286.6 | 128.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer maximum | 3 elements, int64 | 260.4 | 116.2 | 2.24× faster |
| greater | 3 elements | 265.8 | 118.5 | 2.24× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,245.5 | 1,001.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,300.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,609.5 | 21,576.5 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 295.4 | 130.6 | 2.26× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 418.5 | 185.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 5,300.0 | 2.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,155.0 | 510.0 | 2.26× faster |
| bitwise xor | 3 elements | 276.6 | 122.1 | 2.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,650.0 | 2.27× faster |
| sqrt | 3 elements | 229.1 | 100.8 | 2.27× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.5 | 166.5 | 2.27× faster |
| copysign | 3 elements | 257.0 | 113.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,685.0 | 740.0 | 2.28× faster |
| atleast 1d | 3 elements | 204.0 | 89.5 | 2.28× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 403.0 | 176.5 | 2.28× faster |
| integer greater | 3 elements, int64 | 273.1 | 119.6 | 2.28× faster |
| size | 1,024 elements | 204.5 | 89.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| bitwise invert | 3 elements | 230.0 | 100.6 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 305.3 | 133.3 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| sin | 3 elements | 238.9 | 104.2 | 2.29× faster |
| integer mod | 3 elements, int64 | 264.6 | 115.4 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 290.0 | 126.1 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 533.0 | 231.5 | 2.30× faster |
| integer minimum | 3 elements, int64 | 258.5 | 112.2 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 6,900.0 | 2.30× faster |
| argmin | 1,024 elements | 1,080.0 | 468.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 3 elements | 249.7 | 108.1 | 2.31× faster |
| column stack | 3 elements | 1,114.5 | 482.0 | 2.31× faster |
| copysign | 1,024 elements | 732.0 | 315.5 | 2.32× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,846.0 | 2,088.0 | 2.32× faster |
| atleast 2d | 1,024 elements | 374.0 | 161.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 206.0 | 88.5 | 2.33× faster |
| atleast 2d | 3 elements | 375.0 | 161.0 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 302.5 | 129.8 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| integer remainder | 3 elements, int64 | 268.2 | 114.9 | 2.33× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 763.5 | 327.0 | 2.33× faster |
| reshape | 1,024 elements | 506.5 | 216.5 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 279.8 | 119.4 | 2.34× faster |
| integer abs | 3 elements, int64 | 235.7 | 100.3 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| sign | 3 elements | 250.4 | 106.3 | 2.36× faster |
| hypot | 3 elements | 282.7 | 120.0 | 2.36× faster |
| operator.floordiv | 3 elements | 287.9 | 122.2 | 2.36× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,672.0 | 3,251.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 233.9 | 99.1 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 992.5 | 420.5 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,650.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 475.0 | 200.0 | 2.38× faster |
| operator.xor | 3 elements | 295.9 | 124.5 | 2.38× faster |
| arccos | 3 elements | 263.2 | 110.6 | 2.38× faster |
| nanmax | 1,024 elements, finite/NaN | 1,755.5 | 737.5 | 2.38× faster |
| frombuffer | 3 elements | 231.0 | 97.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| maximum | 3 elements | 262.0 | 109.8 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 880.0 | 2.39× faster |
| frombuffer | 1,024 elements | 232.0 | 97.0 | 2.39× faster |
| tan | 3 elements | 250.6 | 104.5 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| minimum | 3 elements | 263.0 | 109.5 | 2.40× faster |
| unravel index | 3 elements | 512.5 | 213.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,400.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 233.5 | 96.9 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,132.0 | 1,293.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 296.4 | 122.1 | 2.43× faster |
| searchsorted | 1,024 elements | 9,734.5 | 4,007.0 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| invert | 3 elements | 242.7 | 99.7 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 291.7 | 119.7 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| result type | 1,024 elements | 175.8 | 72.1 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 297.7 | 121.8 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| positive | 3 elements | 233.3 | 95.3 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 298.4 | 121.8 | 2.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,301.0 | 1,346.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| vstack | 1,024 elements | 1,707.5 | 695.5 | 2.46× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| absolute | 3 elements | 236.7 | 96.1 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| abs | 3 elements | 236.7 | 95.9 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 235.1 | 95.2 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 950.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 785.0 | 2.48× faster |
| bincount | 3 elements | 258.5 | 104.0 | 2.49× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,010.0 | 3,220.0 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 288.5 | 115.9 | 2.49× faster |
| operator.right shift | 3 elements | 295.0 | 118.5 | 2.49× faster |
| integer negative | 3 elements, int64 | 247.5 | 99.2 | 2.49× faster |
| integer positive | 3 elements, int64 | 247.1 | 98.9 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Array method: prod | 3 elements | 447.5 | 179.0 | 2.50× faster |
| nanmin | 1,024 elements, finite/NaN | 1,785.0 | 713.5 | 2.50× faster |
| Arguments: unique equal nan | 512 elements | 7,170.0 | 2,865.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,430.0 | 2.50× faster |
| integer operator.not equal | 3 elements, int64 | 290.6 | 116.0 | 2.51× faster |
| negative | 3 elements | 236.5 | 94.4 | 2.51× faster |
| operator.left shift | 3 elements | 307.0 | 122.4 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 312.8 | 124.7 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| integer operator.equal | 3 elements, int64 | 292.5 | 116.4 | 2.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,675.0 | 1,460.0 | 2.52× faster |
| result type | 3 elements | 182.2 | 72.3 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| diag | 32 elements | 973.5 | 385.5 | 2.53× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 791.0 | 313.0 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 286.8 | 113.4 | 2.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| vstack | 3 elements | 1,226.0 | 483.5 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| diag | 3 elements | 740.0 | 289.5 | 2.56× faster |
| unravel index | 1,024 elements | 1,809.0 | 707.5 | 2.56× faster |
| 3D vector unary plus | pre-existing rows | 255.4 | 99.7 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| around.decimals | 3 elements | 1,600.0 | 624.0 | 2.56× faster |
| shape | 3 elements | 190.0 | 74.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| in-place left shift | 3 elements | 900.0 | 350.0 | 2.57× faster |
| amax | 1,024 elements | 1,062.5 | 412.4 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,300.0 | 2.58× faster |
| shape | 1,024 elements | 192.0 | 74.5 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 450.0 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 450.0 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 825.0 | 320.0 | 2.58× faster |
| interp | 3 elements | 574.5 | 222.0 | 2.59× faster |
| integer positive | 1,024 elements, int64 | 491.7 | 189.9 | 2.59× faster |
| amin | 1,024 elements | 1,098.7 | 424.1 | 2.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,660.0 | 640.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 251.8 | 96.9 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| round.decimals | 3 elements | 1,605.5 | 617.5 | 2.60× faster |
| full | 1,024 elements | 727.5 | 279.0 | 2.61× faster |
| bool | scalar 1,024 | 186.5 | 71.5 | 2.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 256.4 | 98.0 | 2.62× faster |
| bool | scalar 3 | 186.0 | 71.0 | 2.62× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,545.0 | 970.0 | 2.62× faster |
| arange | 3 elements | 314.6 | 119.9 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| diagonal | 1 × 3 | 497.0 | 189.0 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,288.9 | 39,215.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,170.0 | 1,580.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| diagonal | 32 × 32 | 499.5 | 189.0 | 2.64× faster |
| Output reuse: sum | 512 × 3, float64 | 4,785.0 | 1,810.0 | 2.64× faster |
| array equal | 1,024 elements | 1,105.0 | 417.5 | 2.65× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,000.0 | 2.65× faster |
| nonzero | 3 elements | 409.5 | 154.0 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 252.4 | 94.9 | 2.66× faster |
| array equiv | 1,024 elements | 1,346.5 | 506.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,469.9 | 925.0 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 252.9 | 94.6 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.0 | 6,385.0 | 2.68× faster |
| transpose | 1 × 3 | 326.5 | 122.0 | 2.68× faster |
| Output reuse: multiply | 8 × 3, float64 | 455.0 | 170.0 | 2.68× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,720.0 | 640.0 | 2.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 835.0 | 2.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,800.0 | 1,040.0 | 2.69× faster |
| Array method: any | 3 elements | 713.5 | 265.0 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 830.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 16 × 64 | 330.0 | 121.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,600.0 | 2.72× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,793.5 | 6,173.5 | 2.72× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 470.0 | 2.72× faster |
| eye | 2 × 2 | 742.0 | 271.5 | 2.73× faster |
| interp.periodic | 1,024 elements | 26,682.5 | 9,761.0 | 2.73× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,706.0 | 6,104.5 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,200.0 | 4,800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 106.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 799.9 | 2.75× faster |
| eye | 32 × 32 | 1,017.0 | 369.5 | 2.75× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,185.0 | 430.0 | 2.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,440.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| count nonzero | 3 elements | 218.5 | 79.0 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 690.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| array equiv | 3 elements | 1,029.5 | 370.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.0 | 4,400.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 699.9 | 2.79× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,200.0 | 430.0 | 2.79× faster |
| reshape | 3 elements | 553.5 | 198.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 690.0 | 2.80× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,875.0 | 670.0 | 2.80× faster |
| integer operator.positive | 1,024 elements, int64 | 518.6 | 185.3 | 2.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 750.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| flip | 1,024 elements | 361.5 | 129.0 | 2.80× faster |
| 2D vector negation | pre-existing rows | 257.2 | 91.5 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 265.8 | 94.4 | 2.82× faster |
| stack | 1,024 elements | 1,820.3 | 645.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| flip | 3 elements | 360.0 | 127.5 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,305.0 | 460.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| divmod | 3 elements | 588.8 | 206.9 | 2.85× faster |
| outer | 1,024 elements | 6,523.0 | 2,289.0 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| squared distance | 1,024 elements | 1,305.4 | 455.4 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,787.0 | 19,784.0 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| full like | 1,024 elements | 883.5 | 307.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 490.0 | 170.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 450.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Array method: max | 3 elements | 430.6 | 148.4 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 450.0 | 155.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 850.0 | 2.91× faster |
| Array method: min | 3 elements | 429.1 | 147.5 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 3D vector negation | pre-existing rows | 270.6 | 92.1 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,450.0 | 2.94× faster |
| sort | 3 elements, non-monotonic | 573.5 | 195.0 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| ones | 1,024 elements | 844.0 | 285.6 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 730.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| trace | 32 × 32 | 746.5 | 252.0 | 2.96× faster |
| squeeze | 1 × 3 | 238.5 | 80.0 | 2.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,895.0 | 635.0 | 2.98× faster |
| clip | 1,024 elements | 1,766.7 | 591.4 | 2.99× faster |
| all | 1,024 elements | 1,342.9 | 449.2 | 2.99× faster |
| random.randint | 1,024 elements | 8,903.5 | 2,972.5 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 290.0 | 3.00× faster |
| int64 | scalar 1,024 | 211.5 | 70.5 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 999.9 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 999.9 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 699.9 | 3.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,065.0 | 5,015.0 | 3.00× faster |
| int64 | scalar 3 | 213.0 | 70.5 | 3.02× faster |
| diff | 1,024 elements | 1,629.5 | 539.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,751.0 | 578.0 | 3.03× faster |
| array equal | 3 elements | 840.0 | 276.5 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,900.0 | 2,600.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 810.0 | 3.05× faster |
| trace | 1 × 3 | 741.5 | 243.0 | 3.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,315.0 | 5,000.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,250.0 | 5,300.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| intp | scalar 1,024 | 215.0 | 70.0 | 3.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 3 | 215.5 | 70.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 15,095.0 | 4,900.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,794.5 | 1,229.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 485.0 | 3.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,682.5 | 544.0 | 3.09× faster |
| stack | 3 elements | 1,355.2 | 437.6 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,284.5 | 1,058.0 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,940.0 | 3,200.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,150.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| arange | 1,024 elements | 656.0 | 210.0 | 3.12× faster |
| frombuffer.offset | 3 elements | 433.0 | 138.0 | 3.14× faster |
| Output reuse: stack | 8 × 3, float64 | 1,820.0 | 580.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 950.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| fliplr | 3 elements | 287.5 | 91.0 | 3.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,900.0 | 2,500.0 | 3.16× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,400.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| round | 1,024 elements | 887.4 | 280.1 | 3.17× faster |
| around | 1,024 elements | 890.5 | 281.0 | 3.17× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,060.0 | 650.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,530.0 | 480.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| matmul | 1,024 elements | 917.5 | 286.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,055.0 | 640.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,750.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 3,680.0 | 1,140.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 580.0 | 3.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 2,200.0 | 3.25× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,050.5 | 629.5 | 3.26× faster |
| meshgrid | two 32-element vectors | 7,898.5 | 2,422.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,741.0 | 5,433.7 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,350.0 | 5,000.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| squared length | 128 values, stepped bool | 223.0 | 68.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 690.0 | 3.29× faster |
| Arguments: std correction | 512 × 3, float64 | 15,679.9 | 4,765.0 | 3.29× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,926.0 | 584.5 | 3.30× faster |
| fliplr | 1,024 elements | 300.0 | 91.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| random.rand | 3 elements | 428.5 | 129.5 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 434.5 | 131.0 | 3.32× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,643.5 | 495.0 | 3.32× faster |
| flatnonzero | 3 elements | 731.0 | 220.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,020.0 | 305.0 | 3.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.0 | 720.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Arguments: take clip | 8 × 3, float64 | 855.0 | 255.0 | 3.35× faster |
| ix  | 1,024 elements | 1,727.8 | 514.9 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,674.0 | 497.0 | 3.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 270.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 488.4 | 144.7 | 3.38× faster |
| broadcast arrays | 1,024 elements | 935.5 | 277.0 | 3.38× faster |
| broadcast arrays | 3 elements | 931.0 | 275.5 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| positive | 1,024 elements | 633.8 | 187.1 | 3.39× faster |
| Array method: any | 1,024 elements | 894.5 | 263.5 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,565.0 | 460.0 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 536.0 | 157.4 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 630.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 799.9 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Array method: sum | 1,024 elements | 588.9 | 170.8 | 3.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,635.0 | 3.45× faster |
| linspace: dtype=int64 | 512 samples | 4,210.0 | 1,220.0 | 3.45× faster |
| matmul | 3 elements | 514.0 | 148.8 | 3.45× faster |
| ix  | 3 elements | 1,697.3 | 490.5 | 3.46× faster |
| moveaxis | 16 × 64 | 2,125.0 | 614.0 | 3.46× faster |
| diff | 3 elements | 1,343.5 | 387.5 | 3.47× faster |
| cumprod | 1,024 elements | 4,584.1 | 1,321.3 | 3.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,770.0 | 510.0 | 3.47× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 230.0 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 940.0 | 270.0 | 3.48× faster |
| identity | 32 × 32 | 1,388.0 | 397.5 | 3.49× faster |
| distance | 1,024 elements | 1,785.3 | 511.1 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 535.0 | 3.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,060.0 | 2,590.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| moveaxis | 1 × 3 | 2,188.0 | 615.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 554.2 | 155.7 | 3.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,735.0 | 1,330.0 | 3.56× faster |
| nonzero | 1,024 elements | 2,291.0 | 643.0 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 600.0 | 3.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,140.0 | 880.0 | 3.57× faster |
| squared length | 128 values, packed bool | 209.0 | 58.5 | 3.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 553.5 | 153.8 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 564.6 | 156.3 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 569.5 | 157.4 | 3.62× faster |
| Arguments: fromiter count | 512 Python integers | 7,494.9 | 2,070.0 | 3.62× faster |
| fromiter | 1,024 elements | 13,461.5 | 3,717.5 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 584.4 | 161.2 | 3.63× faster |
| count nonzero | 128 values, packed bool | 208.5 | 57.5 | 3.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 554.8 | 152.9 | 3.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,360.0 | 650.0 | 3.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 470.0 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 6,020.0 | 1,650.0 | 3.65× faster |
| ravel multi index | 3 elements | 632.0 | 173.0 | 3.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 500.0 | 3.66× faster |
| vecdot | 3 elements | 397.5 | 108.5 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 574.2 | 156.1 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| Output reuse: radians | 512 × 3, float64 | 1,695.0 | 460.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 844.0 | 228.0 | 3.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 873.0 | 235.5 | 3.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.0 | 600.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 572.2 | 154.1 | 3.71× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,280.0 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,080.0 | 290.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 580.0 | 155.6 | 3.73× faster |
| ones like | 1,024 elements | 1,058.0 | 283.5 | 3.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,080.0 | 1,360.0 | 3.74× faster |
| 3D vector addition | indexed row, tuple as left operand | 583.1 | 155.9 | 3.74× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,352.4 | 47,579.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.0 | 1,360.0 | 3.76× faster |
| linspace: dtype=bool | 512 samples | 3,830.0 | 1,015.0 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,620.0 | 1,222.5 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 589.1 | 155.6 | 3.79× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,032.0 | 12,930.5 | 3.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,350.5 | 5,890.0 | 3.79× faster |
| expand dims | 1,024 elements | 1,353.0 | 356.5 | 3.80× faster |
| identity | 2 × 2 | 1,128.0 | 297.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| radians | 1,024 elements | 1,213.4 | 319.2 | 3.80× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 176,236.9 | 46,170.5 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,671.5 | 437.5 | 3.82× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,481.0 | 3,259.0 | 3.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,929.9 | 765.0 | 3.83× faster |
| flatnonzero | 1,024 elements | 2,698.0 | 702.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 597.1 | 155.0 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 628.8 | 162.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| rollaxis | 16 × 64 | 533.0 | 137.5 | 3.88× faster |
| operator.matmul | 1,024 elements | 928.5 | 239.5 | 3.88× faster |
| rollaxis | 1 × 3 | 529.5 | 136.5 | 3.88× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,606.0 | 6,857.0 | 3.88× faster |
| broadcast shapes | 3 elements | 902.5 | 231.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 601.7 | 153.9 | 3.91× faster |
| broadcast shapes | 1,024 elements | 954.0 | 244.0 | 3.91× faster |
| integer true divide | 3 elements, int64 | 580.3 | 148.2 | 3.92× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,469.0 | 5,723.0 | 3.93× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 830.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 950.0 | 3.95× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 450.0 | 114.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 477.4 | 120.9 | 3.95× faster |
| where | 3 elements | 523.1 | 132.2 | 3.96× faster |
| dot | 1,024 elements | 818.9 | 206.6 | 3.96× faster |
| Output reuse: var | 512 × 3, float64 | 14,550.0 | 3,670.0 | 3.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,635.0 | 3,690.0 | 3.97× faster |
| Array method: sum | 3 elements | 432.8 | 109.1 | 3.97× faster |
| deg2rad | 1,024 elements | 1,211.0 | 304.9 | 3.97× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 864.5 | 217.0 | 3.98× faster |
| integer operator.matmul | 3 elements, int64 | 501.9 | 125.8 | 3.99× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,801.5 | 451.5 | 3.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,860.0 | 3,720.0 | 3.99× faster |
| integer divide | 3 elements, int64 | 575.4 | 144.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 625.1 | 156.4 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,969.5 | 4,238.0 | 4.00× faster |
| inner | 1,024 elements | 913.5 | 228.0 | 4.01× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,283.0 | 3,045.0 | 4.03× faster |
| Arguments: searchsorted right | 8 elements | 810.0 | 200.0 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 369.9 | 4.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,065.0 | 1,000.0 | 4.07× faster |
| hstack | 1,024 elements | 1,502.3 | 369.4 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 493.0 | 120.9 | 4.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| repeat | 1,024 elements | 1,881.0 | 458.0 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,307.5 | 14,684.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 477.2 | 116.1 | 4.11× faster |
| Arguments: var correction | 512 × 3, float64 | 14,624.9 | 3,540.0 | 4.13× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,558.5 | 1,101.0 | 4.14× faster |
| squared length | 1,024 elements | 851.3 | 204.6 | 4.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,248.5 | 6,296.0 | 4.17× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,506.5 | 12,325.0 | 4.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 1,050.0 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 481.2 | 113.4 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 494.5 | 116.4 | 4.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,150.0 | 1,680.0 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 520.3 | 121.9 | 4.27× faster |
| broadcast to | 1,024 elements | 1,635.0 | 382.5 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 499.9 | 116.9 | 4.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 470.4 | 110.0 | 4.28× faster |
| 2D vector addition | existing row, tuple as right operand | 496.6 | 116.1 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 605.1 | 141.4 | 4.28× faster |
| Output reuse: prod | 512 × 3, float64 | 4,325.0 | 1,010.0 | 4.28× faster |
| full like | 3 elements | 613.5 | 143.0 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,435.0 | 800.0 | 4.29× faster |
| full | 3 elements | 490.0 | 114.0 | 4.30× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,649.5 | 383.5 | 4.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,404.9 | 6,135.0 | 4.30× faster |
| expand dims | 3 elements | 1,301.5 | 301.0 | 4.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,961.5 | 452.5 | 4.33× faster |
| zeros like: dtype=bool | 8 elements | 870.0 | 200.0 | 4.35× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 870.0 | 200.0 | 4.35× faster |
| indices | 32 × 32 | 2,351.5 | 540.5 | 4.35× faster |
| unique: return index | 512 elements | 8,805.0 | 2,020.0 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 506.5 | 116.0 | 4.37× faster |
| broadcast to | 3 elements | 1,760.0 | 403.0 | 4.37× faster |
| repeat | 3 elements | 629.0 | 144.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,355.5 | 10,353.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 513.0 | 117.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,465.5 | 1,017.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as right operand | 513.1 | 116.8 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 506.1 | 114.9 | 4.40× faster |
| operator.matmul | 3 elements | 456.0 | 103.0 | 4.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,105.0 | 700.0 | 4.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,530.0 | 570.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 489.6 | 110.3 | 4.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,240.0 | 1,180.0 | 4.44× faster |
| 3D vector addition | existing row, tuple as left operand | 520.2 | 116.4 | 4.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,020.0 | 1,570.0 | 4.47× faster |
| split | 1,024 elements | 4,897.5 | 1,092.0 | 4.48× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 1,060.0 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as right operand | 518.4 | 115.4 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| array split | 3 elements | 3,804.5 | 842.0 | 4.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,440.0 | 540.0 | 4.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,050.0 | 4.52× faster |
| meshgrid | two 3-element vectors | 7,180.0 | 1,587.0 | 4.52× faster |
| array split | 1,024 elements | 4,583.5 | 1,009.5 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 660.0 | 145.0 | 4.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,700.0 | 370.0 | 4.59× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,080.0 | 670.0 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,369.9 | 950.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Array method: all | 3 elements | 695.9 | 151.2 | 4.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 280.0 | 4.61× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,515.0 | 6,615.0 | 4.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 550.0 | 4.64× faster |
| interp.unordered | 3 elements | 564.0 | 121.5 | 4.64× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,644.0 | 353.5 | 4.65× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,064.0 | 5,542.5 | 4.70× faster |
| split | 3 elements | 4,522.5 | 961.5 | 4.70× faster |
| linspace: endpoint=False | 512 samples | 3,060.0 | 650.0 | 4.71× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,955.0 | 6,570.0 | 4.71× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 180.0 | 4.72× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 396.0 | 83.5 | 4.74× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,495.0 | 5,960.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,300.0 | 2,350.0 | 4.81× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,470.5 | 3,007.0 | 4.81× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 403.5 | 83.5 | 4.83× faster |
| argwhere | 1,024 elements | 3,579.6 | 740.1 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,800.0 | 370.0 | 4.86× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,713.8 | 42,074.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| array | 1,024 elements | 19,536.0 | 3,980.6 | 4.91× faster |
| degrees | 1,024 elements | 1,239.1 | 252.3 | 4.91× faster |
| Output reuse: take | 512 × 3, float64 | 2,115.0 | 430.0 | 4.92× faster |
| diagflat | 32 elements | 2,587.0 | 525.5 | 4.92× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 970.0 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| rad2deg | 1,024 elements | 1,249.2 | 252.9 | 4.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,770.0 | 965.0 | 4.94× faster |
| 3D vector dot product | pre-existing rows | 391.8 | 79.2 | 4.95× faster |
| prod | 1,024 elements | 2,201.5 | 445.0 | 4.95× faster |
| isneginf | 1,024 elements | 1,157.5 | 233.5 | 4.96× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,830.0 | 6,563.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,606.0 | 320.0 | 5.02× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,095.0 | 1,810.0 | 5.02× faster |
| unique with inverse indices | 512 elements, int64, reversed | 12,100.0 | 2,400.0 | 5.04× faster |
| Array protocol: iter | 1,024 int64 elements | 26,284.0 | 5,171.3 | 5.08× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,205.0 | 236.5 | 5.10× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,685.0 | 330.0 | 5.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,225.0 | 5,320.0 | 5.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| zeros like: dtype=float | 512 elements | 1,025.0 | 200.0 | 5.12× faster |
| Array protocol: reversed | 1,024 int64 elements | 25,653.5 | 5,002.2 | 5.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,935.0 | 5,055.0 | 5.13× faster |
| inner | 3 elements | 459.5 | 89.5 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,770.0 | 925.0 | 5.16× faster |
| take | 3 elements | 689.0 | 133.0 | 5.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,815.0 | 350.0 | 5.19× faster |
| Output reuse: amin | 512 × 3, float64 | 8,505.0 | 1,640.0 | 5.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,180.0 | 5,590.0 | 5.22× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,770.0 | 5,310.0 | 5.23× faster |
| 2D vector dot product | pre-existing rows | 392.3 | 75.0 | 5.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,830.0 | 540.0 | 5.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,685.0 | 5,280.0 | 5.24× faster |
| dot | 3 elements | 398.1 | 75.5 | 5.27× faster |
| cross | 1,024 × 3 | 16,638.0 | 3,150.3 | 5.28× faster |
| interp | 1,024 elements | 3,343.5 | 630.5 | 5.30× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,560.0 | 670.0 | 5.31× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,685.0 | 5,020.0 | 5.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,594.9 | 5,550.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 599.9 | 5.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| determinant | 32 × 32 | 6,318.1 | 1,173.6 | 5.38× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,626.0 | 1,227.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector cross product | pre-existing rows | 392.1 | 72.2 | 5.43× faster |
| Output reuse: round | 8 × 3, float64 | 820.0 | 150.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,400.0 | 256.0 | 5.47× faster |
| linalg.det | 32 × 32 | 6,619.0 | 1,204.3 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 200.0 | 5.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,950.0 | 530.0 | 5.57× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,920.8 | 36,966.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,525.0 | 6,376.5 | 5.57× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,680.0 | 5,270.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Arguments: unique options | 512 elements | 16,955.0 | 2,990.0 | 5.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,736.5 | 1,184.5 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,790.0 | 490.0 | 5.69× faster |
| hstack | 3 elements | 978.8 | 171.1 | 5.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,405.0 | 245.0 | 5.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,230.0 | 1,780.0 | 5.75× faster |
| 3D vector squared length | pre-existing rows | 415.0 | 71.7 | 5.79× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,240.0 | 2,960.0 | 5.82× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,105.0 | 530.0 | 5.86× faster |
| Output reuse: amax | 8 × 3, float64 | 1,410.0 | 240.0 | 5.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,270.0 | 1,740.0 | 5.90× faster |
| Array protocol: contains | 1,024 int64 elements | 1,273.7 | 215.1 | 5.92× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,465.5 | 4,794.0 | 5.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,425.0 | 1,750.0 | 5.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,940.0 | 325.0 | 5.97× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,930.0 | 320.0 | 6.03× faster |
| around | 3 elements | 716.5 | 118.5 | 6.05× faster |
| squared length | 3 elements | 425.9 | 70.4 | 6.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.0 | 170.0 | 6.06× faster |
| 2D vector squared length | pre-existing rows | 444.2 | 73.3 | 6.06× faster |
| random.uniform | 3 elements | 1,113.5 | 183.0 | 6.08× faster |
| isposinf | 1,024 elements | 1,470.0 | 240.5 | 6.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 290.0 | 6.14× faster |
| isclose | 1,024 elements | 10,806.5 | 1,755.5 | 6.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 960.0 | 155.0 | 6.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 180.0 | 6.22× faster |
| unique: return index | 8 elements | 2,945.0 | 470.0 | 6.27× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 215.0 | 6.28× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| ravel multi index | 1,024 elements | 4,072.5 | 643.5 | 6.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| zeros like | 1,024 elements | 991.0 | 155.4 | 6.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,243.0 | 194.0 | 6.41× faster |
| diagflat | 3 elements | 2,264.0 | 351.5 | 6.44× faster |
| sum | 1,024 elements | 1,188.1 | 183.8 | 6.46× faster |
| linspace: dtype=float64 | 8 samples | 3,040.0 | 470.0 | 6.47× faster |
| isneginf | 3 elements | 824.0 | 126.5 | 6.51× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,124.0 | 171.0 | 6.57× faster |
| searchsorted | 3 elements | 667.5 | 101.5 | 6.58× faster |
| Output reuse: take | 8 × 3, float64 | 1,185.0 | 180.0 | 6.58× faster |
| linspace: dtype=int64 | 8 samples | 3,515.0 | 530.0 | 6.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,100.0 | 6.64× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 493.5 | 74.0 | 6.67× faster |
| ones like | 3 elements | 797.0 | 119.5 | 6.67× faster |
| ones | 3 elements | 615.5 | 91.8 | 6.70× faster |
| argmin | 3 elements | 838.5 | 124.5 | 6.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 200.0 | 6.75× faster |
| outer | 3 elements | 1,142.5 | 169.0 | 6.76× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,150.0 | 170.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,450.0 | 1,100.0 | 6.77× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,178.5 | 3,859.0 | 6.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,995.0 | 2,500.0 | 6.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| fabs | 1,024 elements | 2,214.5 | 321.5 | 6.89× faster |
| argsort | 3 elements, non-monotonic | 933.5 | 135.5 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,000.0 | 7.00× faster |
| linspace | 1,024 elements | 3,411.3 | 486.7 | 7.01× faster |
| ptp | 3 elements | 1,374.0 | 195.5 | 7.03× faster |
| cumsum | 3 elements | 996.5 | 141.5 | 7.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| tile | 1,024 elements | 2,398.5 | 338.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,250.0 | 1,700.0 | 7.21× faster |
| any | 3 elements | 1,184.0 | 164.0 | 7.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,700.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| allclose | 1,024 elements | 11,983.5 | 1,641.5 | 7.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,845.0 | 250.0 | 7.38× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 180.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,350.0 | 180.0 | 7.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 410.0 | 7.51× faster |
| prod | 3 elements | 939.5 | 125.0 | 7.52× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,363.0 | 180.5 | 7.55× faster |
| round | 3 elements | 731.1 | 95.8 | 7.63× faster |
| linspace: dtype=bool | 8 samples | 3,450.0 | 450.0 | 7.67× faster |
| linspace: endpoint=False | 8 samples | 2,700.0 | 350.0 | 7.71× faster |
| linspace: retstep=True | 8 samples | 2,965.0 | 380.0 | 7.80× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,350.5 | 171.0 | 7.90× faster |
| isposinf | 3 elements | 1,019.5 | 127.0 | 8.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,485.0 | 1,785.0 | 8.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,950.0 | 240.0 | 8.12× faster |
| indices | 2 × 2 | 1,686.5 | 207.5 | 8.13× faster |
| zeros like | 3 elements | 758.8 | 93.1 | 8.15× faster |
| Arguments: interp period | 8 elements | 6,525.0 | 800.0 | 8.16× faster |
| cumprod | 3 elements | 1,029.9 | 126.0 | 8.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 450.0 | 54.5 | 8.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 800.0 | 8.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,500.0 | 180.0 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| nansum | 1,024 elements, finite/NaN | 4,444.0 | 527.5 | 8.42× faster |
| argmax | 3 elements | 1,075.5 | 127.5 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 800.0 | 8.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,950.0 | 230.0 | 8.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,190.0 | 140.0 | 8.50× faster |
| amax | 3 elements | 933.3 | 109.6 | 8.52× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,794.0 | 210.5 | 8.52× faster |
| any | 1,024 elements | 1,398.5 | 164.0 | 8.53× faster |
| interp.periodic | 3 elements | 5,565.5 | 651.5 | 8.54× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 468.0 | 54.5 | 8.59× faster |
| mean | 1,024 elements | 1,895.0 | 218.5 | 8.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 1,026.6 | 116.0 | 8.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 700.0 | 8.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,572.0 | 176.5 | 8.91× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 550.0 | 8.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 800.0 | 8.94× faster |
| interp.unordered | 1,024 elements | 43,761.5 | 4,881.0 | 8.97× faster |
| amin | 3 elements | 998.1 | 110.9 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.0 | 1,800.0 | 9.02× faster |
| var | 1,024 elements | 5,693.5 | 625.0 | 9.11× faster |
| std | 1,024 elements | 6,107.5 | 667.0 | 9.16× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,503.5 | 164.0 | 9.17× faster |
| 2D vector squared distance | pre-existing rows | 703.5 | 76.7 | 9.17× faster |
| roll | 1,024 elements | 4,552.5 | 494.5 | 9.21× faster |
| 3D vector squared distance | pre-existing rows | 703.5 | 76.3 | 9.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,870.0 | 200.0 | 9.35× faster |
| squared distance | 3 elements | 682.0 | 72.7 | 9.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| clip | 3 elements | 1,391.5 | 145.5 | 9.56× faster |
| 2D vector length (norm) | pre-existing rows | 820.7 | 84.8 | 9.68× faster |
| 2D vector distance | pre-existing rows | 1,078.7 | 110.8 | 9.74× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 250.0 | 9.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 250.0 | 9.84× faster |
| linalg.norm | 3 elements | 828.2 | 84.1 | 9.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 3D vector distance | pre-existing rows | 1,089.9 | 109.5 | 9.95× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,874.5 | 588.5 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 5,065.0 | 500.0 | 10.13× faster |
| 3D vector length (norm) | pre-existing rows | 817.9 | 80.2 | 10.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,865.0 | 865.0 | 10.25× faster |
| Output reuse: mean | 8 × 3, float64 | 2,460.0 | 240.0 | 10.25× faster |
| all | 3 elements | 1,200.5 | 115.9 | 10.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,654.5 | 1,876.5 | 10.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| distance | 3 elements | 1,118.6 | 104.7 | 10.68× faster |
| mean | 3 elements | 1,670.5 | 156.0 | 10.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,830.0 | 170.0 | 10.76× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,733.0 | 159.5 | 10.87× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,809.0 | 253.5 | 11.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,045.0 | 1,680.5 | 11.33× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,674.0 | 144.5 | 11.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 600.0 | 11.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,130.0 | 180.0 | 11.83× faster |
| random.randint | 3 elements | 2,743.0 | 231.0 | 11.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| determinant | 3 × 3 | 1,563.9 | 130.1 | 12.02× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,870.0 | 230.0 | 12.48× faster |
| linalg.det | 3 × 3 | 1,713.2 | 136.1 | 12.59× faster |
| Output reuse: var | 8 × 3, float64 | 5,800.0 | 460.0 | 12.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,924.9 | 11,885.0 | 12.95× faster |
| unique: axis=0, return index | 512 × 2 | 144,165.0 | 11,070.0 | 13.02× faster |
| unique: axis=0, return counts | 512 × 2 | 143,139.9 | 10,949.9 | 13.07× faster |
| unique: return counts | 8 elements | 5,295.0 | 405.0 | 13.07× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,570.0 | 960.0 | 13.09× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,957.5 | 148.5 | 13.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,815.0 | 590.0 | 13.25× faster |
| Output reuse: std | 8 × 3, float64 | 6,095.0 | 460.0 | 13.25× faster |
| linspace | 3 elements | 2,808.5 | 210.9 | 13.32× faster |
| normalize | 3 elements | 1,271.7 | 95.4 | 13.33× faster |
| roll | 3 elements | 4,237.5 | 317.0 | 13.37× faster |
| sum | 128 values, packed bool | 1,297.0 | 96.0 | 13.51× faster |
| 2D vector normalization | pre-existing rows | 1,302.0 | 94.6 | 13.76× faster |
| argwhere | 3 elements | 1,640.2 | 119.1 | 13.77× faster |
| 3D vector normalization | pre-existing rows | 1,319.5 | 95.6 | 13.80× faster |
| tile | 3 elements | 2,064.5 | 149.0 | 13.86× faster |
| Arguments: unique equal nan | 8 elements | 5,420.0 | 390.0 | 13.90× faster |
| Arguments: var correction | 8 × 3, float64 | 5,645.0 | 390.0 | 14.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,950.0 | 410.0 | 14.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,160.0 | 560.0 | 14.57× faster |
| nanmax | 3 elements, finite/NaN | 1,641.0 | 106.5 | 15.41× faster |
| Arguments: unique options | 8 elements | 9,200.0 | 590.0 | 15.59× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,600.0 | 615.0 | 15.61× faster |
| nanmin | 3 elements, finite/NaN | 1,675.0 | 107.0 | 15.65× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,690.5 | 808.0 | 15.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 198,489.9 | 11,960.0 | 16.60× faster |
| Array protocol: contains | 3 int64 elements | 1,148.7 | 69.0 | 16.65× faster |
| Arguments: std correction | 8 × 3, float64 | 6,095.0 | 360.0 | 16.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,600.0 | 330.0 | 16.97× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,290.0 | 370.0 | 17.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,880.0 | 345.0 | 17.04× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,847.5 | 164.0 | 17.36× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,513.0 | 663.0 | 17.37× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,768.5 | 203.5 | 18.52× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,055.5 | 216.5 | 18.73× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,365.0 | 1,209.5 | 19.32× faster |
| sum | 16,384 values, packed bool | 8,486.5 | 433.5 | 19.58× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,452.0 | 543.0 | 21.09× faster |
| unique | 3 elements | 5,000.0 | 233.6 | 21.40× faster |
| nansum | 3 elements, finite/NaN | 2,329.5 | 108.0 | 21.57× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,225.0 | 680.0 | 31.21× faster |
| unique: axis=0, return index | 8 × 2 | 16,445.0 | 520.0 | 31.63× faster |
| isclose | 3 elements | 8,481.0 | 264.0 | 32.12× faster |
| std | 3 elements | 5,135.5 | 157.5 | 32.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,930.0 | 700.0 | 32.76× faster |
| unique: axis=0, return counts | 8 × 2 | 19,255.0 | 530.0 | 36.33× faster |
| var | 3 elements | 4,805.5 | 116.5 | 41.25× faster |
| allclose | 3 elements | 9,613.0 | 144.0 | 66.76× faster |
| 3D vector cross product | pre-existing rows | 11,151.5 | 93.6 | 119.14× faster |
| cross | 3 elements | 11,341.0 | 93.5 | 121.29× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,167.0 | 174.0 | 127.40× faster |
| Array protocol: repr | 3 int64 elements | 13,620.5 | 106.6 | 127.77× faster |
| coplanar | 4 points | 15,107.5 | 50.0 | 302.15× faster |
| coplanar | 1,024 points | 707,916.2 | 977.0 | 724.58× faster |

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
