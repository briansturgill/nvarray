# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 17:54 MST on **fluffy**

**4262 benchmark measurements** · **2131 NumPy comparisons**

nvarray faster than NumPy: **2083/2131**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.79× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,965.1 | 44,732.4 | 3.74× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,834.1 | 42,415.4 | 3.58× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,087.6 | 29,899.8 | 2.70× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,407.1 | 29,268.3 | 2.36× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 348.5 | 603.5 | 1.73× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,099.0 | 7,899.6 | 1.55× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,985.0 | 7,581.6 | 1.52× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,093.0 | 7,530.6 | 1.48× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 417.5 | 611.5 | 1.46× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 430.5 | 619.0 | 1.44× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 428.0 | 590.5 | 1.38× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,912.6 | 11,731.6 | 1.32× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 325.5 | 419.5 | 1.29× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 326.0 | 416.0 | 1.28× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 328.5 | 413.5 | 1.26× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 352.5 | 430.5 | 1.22× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 337.5 | 411.0 | 1.22× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 346.0 | 416.5 | 1.20× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,720.1 | 10,299.6 | 1.18× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,573.2 | 18,313.7 | 1.18× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,649.7 | 24,825.7 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,162.6 | 12,708.1 | 1.14× slower |
| fmin **NumPy wins** | 1,024 elements | 527.5 | 589.5 | 1.12× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,723.6 | 11,903.6 | 1.11× slower |
| fmax **NumPy wins** | 1,024 elements | 533.5 | 592.0 | 1.11× slower |
| maximum **NumPy wins** | 1,024 elements | 432.4 | 471.6 | 1.09× slower |
| minimum **NumPy wins** | 1,024 elements | 434.7 | 463.3 | 1.07× slower |
| fmin.different **NumPy wins** | 1,024 elements | 521.5 | 553.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 55.7 | 1.04× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,500.0 | 11,950.5 | 1.04× slower |
| multiply **NumPy wins** | 1,024 elements | 427.8 | 441.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,708.6 | 5,841.1 | 1.02× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,682.6 | 8,853.6 | 1.02× slower |
| arccos **NumPy wins** | 1,024 elements | 4,413.4 | 4,494.6 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,703.1 | 5,802.1 | 1.02× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,000.0 | 12,150.5 | 1.01× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 6,377.1 | 6,447.1 | 1.01× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,700.0 | 9,800.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 68.0 | 1.01× slower |
| Array method: min **NumPy wins** | 1,024 elements | 456.4 | 458.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.6 | 1.00× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,781.1 | 5,785.1 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| ascontiguousarray | 1,024 elements | 68.0 | 68.0 | same speed |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,691.1 | 8,670.6 | 1.00× faster |
| Array method: max | 1,024 elements | 463.5 | 460.8 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.5 | 16,100.0 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,682.1 | 8,628.1 | 1.01× faster |
| Array method: tolist | 3 elements | 128.0 | 127.2 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,700.0 | 1.01× faster |
| divide | 1,024 elements | 455.2 | 451.6 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 11,800.0 | 1.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,107.1 | 6,046.1 | 1.01× faster |
| arctan2 | 1,024 elements | 8,384.8 | 8,286.7 | 1.01× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 840.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,900.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,300.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,750.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| argmax | 1,024 elements | 1,072.5 | 1,057.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,880.1 | 5,785.1 | 1.02× faster |
| tan | 1,024 elements | 4,391.4 | 4,308.6 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 20,600.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 840.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 6,250.0 | 1.03× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,210.5 | 1,175.4 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.5 | 12,700.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,099.9 | 15,600.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,200.5 | 1.03× faster |
| log1p | 1,024 elements | 4,987.0 | 4,825.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.1 | 5,330.1 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,600.0 | 1.03× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,253.6 | 8,942.6 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,550.0 | 12,100.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,917.6 | 6,668.6 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,150.0 | 11,700.0 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,712.6 | 6,463.6 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 210.6 | 202.7 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,400.0 | 13,850.5 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,726.6 | 6,458.6 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,724.6 | 6,456.6 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,732.1 | 6,457.1 | 1.04× faster |
| log10 | 1,024 elements | 5,585.6 | 5,357.1 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,200.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,747.6 | 6,459.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,980.8 | 82,080.8 | 1.05× faster |
| cos | 1,024 elements | 4,421.1 | 4,219.3 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.5 | 9,400.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 11,200.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.1 | 5,560.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,501.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,880.5 | 3,686.0 | 1.05× faster |
| arctan | 1,024 elements | 3,542.0 | 3,364.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 5,500.1 | 1.06× faster |
| true divide | 1,024 elements | 462.2 | 436.9 | 1.06× faster |
| arcsin | 1,024 elements | 4,125.0 | 3,896.0 | 1.06× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 2,010.1 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,050.0 | 1.06× faster |
| sin | 1,024 elements | 4,130.3 | 3,872.1 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,800.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.1 | 9,570.1 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.1 | 10,340.1 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.1 | 7,410.1 | 1.08× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,687.6 | 8,998.6 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.1 | 7,140.1 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.1 | 6,040.1 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,800.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,145.1 | 5,670.0 | 1.08× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,602.6 | 8,839.1 | 1.09× faster |
| sin out | 512 elements | 2,240.0 | 2,060.0 | 1.09× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.1 | 10,660.2 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 4,800.0 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,900.0 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,610.7 | 68,339.2 | 1.09× faster |
| sinh | 1,024 elements | 6,870.1 | 6,290.6 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.5 | 10,700.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,220.7 | 64,806.1 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 16,808.7 | 15,186.1 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.5 | 8,300.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,700.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,600.0 | 1.12× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,972.9 | 83,335.3 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.5 | 4,200.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 183.5 | 163.5 | 1.12× faster |
| Array method: reshape | 1,024 elements | 165.8 | 147.6 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 269.1 | 239.3 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,994.0 | 3,534.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,800.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 699.9 | 1.14× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 690.0 | 1.14× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,570.1 | 11,824.1 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,365.1 | 50,818.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 200.5 | 1.16× faster |
| Array method: tobytes | 3 elements | 101.3 | 87.5 | 1.16× faster |
| power | 1,024 elements | 6,802.7 | 5,872.4 | 1.16× faster |
| pow | 1,024 elements | 6,802.4 | 5,867.8 | 1.16× faster |
| Array method: transpose | 3 elements | 185.5 | 160.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.5 | 124.5 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 2,650.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,200.0 | 1.17× faster |
| sqrt out | 512 elements | 480.0 | 410.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,600.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,700.0 | 1.19× faster |
| empty | 1,024 elements | 140.3 | 118.3 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,150.0 | 1.19× faster |
| Output reuse: square | 512 × 3, float64 | 495.0 | 415.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,330.1 | 6,140.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,100.0 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,982.0 | 4,147.0 | 1.20× faster |
| logical and | 1,024 elements | 780.6 | 648.3 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 8,800.0 | 1.20× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.5 | 3,900.0 | 1.21× faster |
| zeros | 1,024 elements | 199.4 | 165.4 | 1.21× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,953.5 | 4,100.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.5 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 810.0 | 1.22× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 20,426.2 | 16,677.2 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,370.1 | 1,115.8 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 8,950.5 | 1.23× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.1 | 8,660.1 | 1.23× faster |
| bincount | 1,024 elements | 1,395.5 | 1,131.5 | 1.23× faster |
| Array method: ravel | 3 elements | 119.1 | 96.1 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 113.1 | 91.1 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,200.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| right shift | 1,024 elements | 572.8 | 457.6 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 390.0 | 1.26× faster |
| log2 | 1,024 elements | 3,715.5 | 2,942.5 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 4,370.0 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| ptp | 1,024 elements | 1,625.0 | 1,271.0 | 1.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,480.3 | 20,700.2 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| operator.right shift | 1,024 elements | 558.9 | 434.0 | 1.29× faster |
| sqrt | 1,024 elements | 577.8 | 448.2 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,550.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,562.6 | 6,586.1 | 1.30× faster |
| unique | 1,024 elements | 8,152.5 | 6,270.3 | 1.30× faster |
| Array method: reshape | 3 elements | 167.0 | 128.2 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,995.3 | 19,855.1 | 1.31× faster |
| log | 1,024 elements | 3,911.0 | 2,987.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 8,900.0 | 1.31× faster |
| random.rand | 1,024 elements | 3,786.5 | 2,880.0 | 1.31× faster |
| floor | 1,024 elements | 372.0 | 282.8 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.5 | 1.32× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.1 | 4,220.1 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| nvarray | 3 elements | 129.5 | 97.8 | 1.32× faster |
| ceil | 1,024 elements | 363.8 | 274.4 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.9 | 1,017.2 | 1.33× faster |
| hypot | 1,024 elements | 4,210.2 | 3,161.6 | 1.33× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,247.0 | 1,686.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 8,100.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 1,020.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,830.2 | 20,770.1 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 8,500.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,800.0 | 1.34× faster |
| vecdot | 1,024 elements | 896.5 | 667.0 | 1.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,460.2 | 9,990.1 | 1.35× faster |
| negative | 1,024 elements | 361.1 | 267.9 | 1.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,230.3 | 19,430.2 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 352.0 | 260.5 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 8,800.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 3,800.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| Column-major output: less | 16 × 8, float64, transposed | 346.0 | 254.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| nvarray | 1,024 elements | 201.7 | 147.5 | 1.37× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 356.0 | 259.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 320.0 | 1.38× faster |
| absolute | 1,024 elements | 374.2 | 271.8 | 1.38× faster |
| integer operator.negative | 1,024 elements, int64 | 384.2 | 278.7 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,250.5 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 2,500.0 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 7,100.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,670.1 | 9,890.1 | 1.38× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 356.5 | 256.5 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,805.1 | 9,900.1 | 1.39× faster |
| count nonzero | 1,024 elements | 505.0 | 362.0 | 1.40× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 1,310.1 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,595.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 400.0 | 1.40× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.1 | 250.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,725.4 | 1,936.8 | 1.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.1 | 920.0 | 1.41× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 490.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 382.5 | 271.6 | 1.41× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 560.0 | 1.41× faster |
| isnan | 1,024 elements | 425.5 | 301.0 | 1.41× faster |
| exp | 1,024 elements | 3,213.5 | 2,273.0 | 1.41× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,576.5 | 1,115.0 | 1.41× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,150.5 | 1,516.5 | 1.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,565.2 | 20,130.2 | 1.42× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.5 | 335.5 | 1.42× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,471.1 | 7,365.1 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.1 | 5,250.1 | 1.42× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 375.0 | 263.5 | 1.42× faster |
| zeros | 3 elements | 128.8 | 90.5 | 1.42× faster |
| abs | 1,024 elements | 398.7 | 279.9 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 364.5 | 255.0 | 1.43× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,986.5 | 3,479.5 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 361.0 | 251.5 | 1.44× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 3,380.0 | 1.44× faster |
| trunc | 1,024 elements | 440.0 | 306.0 | 1.44× faster |
| empty | 3 elements | 125.1 | 87.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,500.0 | 1.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,535.2 | 19,035.2 | 1.45× faster |
| random.seed | seed value | 1,379.5 | 953.0 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| logical xor | 1,024 elements | 897.2 | 619.2 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 8,000.0 | 1.45× faster |
| integer subtract | 1,024 elements, int64 | 460.5 | 317.1 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,195.4 | 822.9 | 1.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.7 | 151.4 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,202.1 | 824.4 | 1.46× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 367.5 | 251.5 | 1.46× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 570.1 | 390.0 | 1.46× faster |
| Array method: astype | 1,024 elements | 451.7 | 308.9 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 8,600.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 6,400.0 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 8,300.0 | 1.47× faster |
| remainder | 3 elements | 251.0 | 170.6 | 1.47× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 265.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,790.1 | 2,570.0 | 1.47× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 369.5 | 250.5 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 361.0 | 244.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| operator.divmod | 1,024 elements | 2,003.2 | 1,353.7 | 1.48× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 373.0 | 252.0 | 1.48× faster |
| subtract | 1,024 elements | 447.1 | 302.0 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 560.0 | 1.48× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,115.1 | 4,120.0 | 1.48× faster |
| radians | 3 elements | 214.2 | 144.3 | 1.48× faster |
| isinf | 1,024 elements | 429.0 | 289.0 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,550.5 | 7,100.0 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,895.6 | 1,273.5 | 1.49× faster |
| divmod | 1,024 elements | 5,477.6 | 3,677.6 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,920.0 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 409.8 | 275.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,700.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 7,300.0 | 1.49× faster |
| isfinite | 1,024 elements | 433.5 | 290.0 | 1.49× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,680.2 | 18,515.1 | 1.50× faster |
| Column-major output: add | 16 × 8, int64, transposed | 367.0 | 245.0 | 1.50× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 380.0 | 253.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 250.0 | 1.50× faster |
| integer less equal | 1,024 elements, int64 | 400.1 | 266.2 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,350.0 | 8,200.0 | 1.51× faster |
| square | 1,024 elements | 470.0 | 312.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 7,700.0 | 1.51× faster |
| logical not | 1,024 elements | 678.7 | 450.3 | 1.51× faster |
| integer remainder | 1,024 elements, int64 | 1,716.2 | 1,138.1 | 1.51× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,110.1 | 4,030.0 | 1.52× faster |
| array | 3 elements | 217.5 | 143.3 | 1.52× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 385.0 | 253.0 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 670.1 | 1.52× faster |
| sign | 1,024 elements | 700.4 | 460.1 | 1.52× faster |
| float64 | scalar 1,024 | 129.5 | 85.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,950.5 | 1.53× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 950.0 | 1.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 550.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,713.0 | 1,120.7 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.1 | 300.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 7,300.0 | 1.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| float64 | scalar 3 | 130.0 | 84.5 | 1.54× faster |
| greater | 1,024 elements | 405.1 | 263.3 | 1.54× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,665.3 | 18,630.2 | 1.54× faster |
| mod | 3 elements | 262.1 | 170.2 | 1.54× faster |
| greater equal | 1,024 elements | 411.4 | 266.7 | 1.54× faster |
| add | 1,024 elements | 458.2 | 296.6 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 550.0 | 1.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 422.5 | 272.4 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,651.3 | 1,063.1 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| equal | 1,024 elements | 425.8 | 273.7 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 406.5 | 261.1 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.1 | 1,720.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| power | 3 elements | 257.0 | 164.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| less | 1,024 elements | 404.2 | 258.2 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,315.0 | 840.0 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,615.0 | 1,030.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 560.0 | 1.57× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,464.2 | 10,445.6 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| add | 3 elements | 255.7 | 161.6 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 950.0 | 600.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.1 | 3,320.0 | 1.58× faster |
| pow | 3 elements | 262.4 | 165.6 | 1.58× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 555.1 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 439.5 | 276.8 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Array method: all | 1,024 elements | 777.1 | 487.9 | 1.59× faster |
| subtract | 3 elements | 241.0 | 151.3 | 1.59× faster |
| iterable | 1,024 elements | 110.0 | 69.0 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 417.1 | 261.3 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 419.9 | 262.6 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 799.9 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| mod | 1,024 elements | 5,172.8 | 3,229.2 | 1.60× faster |
| Array method: copy | 1,024 elements | 315.9 | 197.2 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.5 | 7,600.0 | 1.61× faster |
| less equal | 1,024 elements | 419.2 | 261.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| invert | 1,024 elements | 467.3 | 290.6 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| iterable | 3 elements | 111.0 | 69.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,050.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,050.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,917.9 | 3,053.8 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 360.0 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| integer add | 1,024 elements, int64 | 480.7 | 298.3 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 235.0 | 1.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.0 | 4,650.1 | 1.62× faster |
| random.uniform | 1,024 elements | 4,746.0 | 2,933.5 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 550.0 | 1.62× faster |
| integer multiply | 1,024 elements, int64 | 607.0 | 375.1 | 1.62× faster |
| left shift | 1,024 elements | 519.9 | 320.6 | 1.62× faster |
| integer not equal | 1,024 elements, int64 | 457.6 | 281.5 | 1.63× faster |
| around.decimals | 1,024 elements | 2,200.0 | 1,352.5 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 895.0 | 550.0 | 1.63× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,085.1 | 3,735.5 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 424.5 | 260.2 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| rint | 1,024 elements | 450.0 | 275.5 | 1.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,800.0 | 3,550.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,750.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.4 | 296.7 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 699.9 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 395.0 | 240.0 | 1.65× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,367.6 | 3,254.5 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 628.1 | 380.5 | 1.65× faster |
| Array method: flatten | 1,024 elements | 326.3 | 197.6 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| operator.left shift | 1,024 elements | 526.0 | 315.9 | 1.67× faster |
| bitwise not | 1,024 elements | 473.2 | 284.1 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 599.9 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 436.1 | 261.4 | 1.67× faster |
| operator.xor | 1,024 elements | 483.5 | 289.7 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 447.7 | 267.4 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 7,700.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,850.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.5 | 1,850.0 | 1.68× faster |
| logical or | 1,024 elements | 745.6 | 444.8 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,345.1 | 4,380.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,465.0 | 4,440.1 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| deg2rad | 3 elements | 232.7 | 138.3 | 1.68× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 452.4 | 268.5 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 730.0 | 1.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,500.0 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| bitwise or | 1,024 elements | 492.6 | 292.1 | 1.69× faster |
| round.decimals | 1,024 elements | 2,252.0 | 1,333.5 | 1.69× faster |
| not equal | 1,024 elements | 439.9 | 260.4 | 1.69× faster |
| bitwise xor | 1,024 elements | 494.5 | 292.6 | 1.69× faster |
| Array method: flatten | 3 elements | 184.4 | 109.1 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,500.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| floor divide | 3 elements | 261.3 | 154.4 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 295.0 | 1.69× faster |
| trunc | 3 elements | 239.0 | 141.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| Array method: copy | 3 elements | 177.0 | 103.9 | 1.70× faster |
| multiply | 3 elements | 256.8 | 150.6 | 1.71× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 3,250.5 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,200.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,900.0 | 1.71× faster |
| fromiter | 3 elements | 428.0 | 250.0 | 1.71× faster |
| remainder | 1,024 elements | 5,113.0 | 2,986.2 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 7,300.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.5 | 1.71× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,800.2 | 13,885.6 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 699.9 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,025.1 | 1,180.0 | 1.72× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,643.3 | 1,534.2 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 461.3 | 267.7 | 1.72× faster |
| integer operator.add | 1,024 elements, int64 | 537.4 | 311.7 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 6,900.5 | 1.72× faster |
| fabs | 3 elements | 251.0 | 145.5 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,705.5 | 2,146.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 740.0 | 1.73× faster |
| integer operator.absolute | 1,024 elements, int64 | 461.2 | 266.2 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,250.5 | 1.73× faster |
| logical xor | 3 elements | 242.3 | 139.8 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| fmax | 3 elements | 281.0 | 161.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,250.5 | 3,000.0 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 264.4 | 150.9 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 475.6 | 271.4 | 1.75× faster |
| fmin | 3 elements | 283.5 | 161.5 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.1 | 150.4 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| bitwise invert | 1,024 elements | 475.7 | 270.0 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 537.8 | 304.8 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 264.2 | 149.3 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 484.0 | 272.9 | 1.77× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,060.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| rad2deg | 3 elements | 216.9 | 122.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 330.0 | 185.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,265.8 | 2,390.1 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| bitwise and | 1,024 elements | 549.7 | 307.8 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.1 | 330.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 12,472.6 | 6,954.1 | 1.79× faster |
| true divide | 3 elements | 249.2 | 138.9 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,698.7 | 13,762.6 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,850.5 | 6,600.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| divide | 3 elements | 237.5 | 131.7 | 1.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,950.1 | 4,400.1 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 529.3 | 292.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.1 | 320.0 | 1.81× faster |
| square | 3 elements | 253.0 | 139.5 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 440.9 | 242.7 | 1.82× faster |
| empty like | 3 elements | 203.5 | 112.0 | 1.82× faster |
| arcsinh | 3 elements | 254.5 | 140.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| degrees | 3 elements | 219.7 | 120.6 | 1.82× faster |
| Array method: astype | 3 elements | 218.5 | 119.9 | 1.82× faster |
| logical or | 3 elements | 247.4 | 135.7 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 271.8 | 149.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| take | 1,024 elements | 1,423.5 | 778.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 6,100.0 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 454.1 | 247.2 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 279.6 | 151.2 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,582.6 | 4,626.5 | 1.86× faster |
| concatenate | 1,024 elements | 742.5 | 400.0 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| bitwise xor | 3 elements | 240.7 | 129.6 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 699.9 | 1.86× faster |
| ndim | 3 elements | 161.0 | 86.5 | 1.86× faster |
| unique: return counts | 512 elements | 7,585.0 | 4,075.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,550.0 | 6,200.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 895.0 | 480.1 | 1.86× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 773.0 | 414.5 | 1.86× faster |
| integer multiply | 3 elements, int64 | 241.7 | 129.5 | 1.87× faster |
| integer subtract | 3 elements, int64 | 255.1 | 136.6 | 1.87× faster |
| bitwise and | 3 elements | 243.6 | 130.4 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,243.5 | 664.8 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 1,024 elements | 160.5 | 85.5 | 1.88× faster |
| sinh | 3 elements | 256.5 | 136.5 | 1.88× faster |
| integer add | 3 elements, int64 | 243.8 | 129.6 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| operator.divmod | 3 elements | 603.4 | 320.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,711.1 | 6,732.1 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 1,350.5 | 1.89× faster |
| integer divmod | 3 elements, int64 | 568.8 | 301.0 | 1.89× faster |
| arctan2 | 3 elements | 257.4 | 136.1 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.1 | 680.0 | 1.90× faster |
| 3D vector addition | pre-existing rows | 278.6 | 146.8 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| concatenate | 3 elements | 400.0 | 210.5 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,211.0 | 637.1 | 1.90× faster |
| arcsin | 3 elements | 241.5 | 127.0 | 1.90× faster |
| signbit | 3 elements | 253.0 | 133.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.5 | 1,600.0 | 1.91× faster |
| integer divide | 1,024 elements, int64 | 1,265.2 | 663.1 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,700.0 | 1.91× faster |
| log10 | 3 elements | 260.0 | 136.0 | 1.91× faster |
| arctan | 3 elements | 241.0 | 126.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 186.5 | 97.5 | 1.91× faster |
| signbit | 1,024 elements | 400.0 | 209.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 97.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,489.1 | 775.4 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| isnan | 3 elements | 262.5 | 136.5 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,489.2 | 774.0 | 1.92× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,425.1 | 1,260.0 | 1.92× faster |
| log1p | 3 elements | 244.5 | 127.0 | 1.93× faster |
| isinf | 3 elements | 259.0 | 134.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.5 | 2,900.5 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.1 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 120.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,584.0 | 816.5 | 1.94× faster |
| equal | 3 elements | 247.2 | 127.4 | 1.94× faster |
| expm1 | 3 elements | 244.5 | 126.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,650.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| empty like | 1,024 elements | 225.5 | 115.5 | 1.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 535.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| logical and | 3 elements | 258.5 | 132.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 370.0 | 188.0 | 1.97× faster |
| Output reuse: less equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,700.0 | 1.97× faster |
| log | 3 elements | 254.5 | 129.0 | 1.97× faster |
| log2 | 3 elements | 251.5 | 127.0 | 1.98× faster |
| Output reuse: right shift | 8 × 3, int64 | 515.0 | 260.0 | 1.98× faster |
| integer not equal | 3 elements, int64 | 253.6 | 127.6 | 1.99× faster |
| isfinite | 3 elements | 273.5 | 137.5 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,140.0 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,525.0 | 765.0 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 240.1 | 120.4 | 1.99× faster |
| normalize | 1,024 elements | 1,830.0 | 916.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 530.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| in-place power | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.1 | 150.0 | 2.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,110.2 | 15,035.2 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 243.2 | 121.4 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,879.9 | 1,936.5 | 2.00× faster |
| greater | 3 elements | 252.1 | 125.7 | 2.01× faster |
| copy | 1,024 elements | 506.5 | 252.5 | 2.01× faster |
| not equal | 3 elements | 246.3 | 122.6 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,901.0 | 7,900.0 | 2.01× faster |
| integer power | 3 elements, int64 | 254.1 | 126.0 | 2.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,277.5 | 1,623.0 | 2.02× faster |
| integer greater | 3 elements, int64 | 245.0 | 121.1 | 2.02× faster |
| right shift | 3 elements | 257.5 | 127.2 | 2.02× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 494.0 | 244.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,200.2 | 592.6 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 7,300.0 | 2.03× faster |
| integer less | 3 elements, int64 | 256.1 | 126.2 | 2.03× faster |
| integer pow | 3 elements, int64 | 241.7 | 119.1 | 2.03× faster |
| ceil | 3 elements | 217.6 | 107.2 | 2.03× faster |
| left shift | 3 elements | 243.2 | 119.8 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 660.0 | 325.0 | 2.03× faster |
| Output reuse: greater | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| integer equal | 3 elements, int64 | 257.4 | 126.7 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 5,700.0 | 2.04× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,850.5 | 1,400.0 | 2.04× faster |
| floor | 3 elements | 229.9 | 112.8 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 7,300.0 | 2.04× faster |
| greater equal | 3 elements | 251.9 | 123.4 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,250.5 | 2.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,950.0 | 3,400.0 | 2.04× faster |
| exp | 3 elements | 247.5 | 121.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 6,000.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,540.3 | 14,405.1 | 2.05× faster |
| bitwise or | 3 elements | 253.3 | 123.4 | 2.05× faster |
| hypot | 3 elements | 245.8 | 119.6 | 2.06× faster |
| tan | 3 elements | 218.5 | 106.3 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 258.4 | 125.6 | 2.06× faster |
| bitwise invert | 3 elements | 218.9 | 106.3 | 2.06× faster |
| less equal | 3 elements | 248.0 | 120.4 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,800.0 | 2.06× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,337.5 | 1,133.0 | 2.06× faster |
| fmin.different | 3 elements | 255.0 | 123.5 | 2.06× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 688.0 | 332.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 266.3 | 128.3 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 266.0 | 128.1 | 2.08× faster |
| integer less equal | 3 elements, int64 | 254.4 | 122.4 | 2.08× faster |
| column stack | 1,024 elements | 1,732.0 | 832.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.5 | 6,100.0 | 2.08× faster |
| logical not | 3 elements | 227.5 | 109.0 | 2.09× faster |
| sin | 3 elements | 220.8 | 105.7 | 2.09× faster |
| less | 3 elements | 249.0 | 119.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| integer operator.subtract | 3 elements, int64 | 265.9 | 126.8 | 2.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,950.0 | 929.5 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 266.7 | 127.1 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| diagonal | 1 × 3 | 520.5 | 247.5 | 2.10× faster |
| where | 1,024 elements | 1,051.0 | 499.4 | 2.10× faster |
| integer maximum | 3 elements, int64 | 242.0 | 114.9 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| invert | 3 elements | 213.8 | 100.9 | 2.12× faster |
| copy | 3 elements | 315.0 | 148.5 | 2.12× faster |
| bitwise not | 3 elements | 215.4 | 101.1 | 2.13× faster |
| isscalar | 1,024 elements | 557.5 | 261.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 6,000.0 | 2.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,265.3 | 15,120.2 | 2.13× faster |
| 2D vector absolute value | pre-existing rows | 217.6 | 101.8 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 388.4 | 181.7 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 413.0 | 193.0 | 2.14× faster |
| integer negative | 3 elements, int64 | 215.6 | 100.7 | 2.14× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 975.5 | 455.5 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 266.0 | 124.2 | 2.14× faster |
| positive | 3 elements | 217.6 | 101.6 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 830.0 | 2.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.1 | 540.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.7 | 129.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| rint | 3 elements | 233.0 | 108.0 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 411.5 | 190.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 414.0 | 191.0 | 2.17× faster |
| isscalar | 3 elements | 564.0 | 260.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 271.6 | 125.2 | 2.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,030.3 | 14,300.2 | 2.17× faster |
| arccos | 3 elements | 225.7 | 104.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| operator.floordiv | 3 elements | 275.5 | 126.5 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| integer minimum | 3 elements, int64 | 253.9 | 116.3 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 265.9 | 121.5 | 2.19× faster |
| operator.xor | 3 elements | 265.6 | 121.3 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| integer remainder | 3 elements, int64 | 253.9 | 115.7 | 2.19× faster |
| maximum | 3 elements | 243.8 | 110.9 | 2.20× faster |
| integer mod | 3 elements, int64 | 254.7 | 115.8 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 382.0 | 173.5 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 266.8 | 121.0 | 2.20× faster |
| sign | 3 elements | 221.0 | 100.2 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 266.4 | 120.7 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,700.5 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 219.4 | 99.1 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,096.0 | 946.5 | 2.21× faster |
| size | 1,024 elements | 198.5 | 89.5 | 2.22× faster |
| integer absolute | 3 elements, int64 | 219.1 | 98.7 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,800.0 | 2.22× faster |
| minimum | 3 elements | 246.0 | 110.6 | 2.22× faster |
| cos | 3 elements | 230.7 | 103.6 | 2.23× faster |
| size | 3 elements | 199.5 | 89.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 402.5 | 180.0 | 2.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,080.0 | 930.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| result type | 3 elements | 165.0 | 73.3 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 281.5 | 125.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,250.0 | 2.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,090.0 | 925.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D vector unary plus | pre-existing rows | 233.7 | 103.2 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,450.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 772.5 | 338.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 279.8 | 122.3 | 2.29× faster |
| sqrt | 3 elements | 223.4 | 97.6 | 2.29× faster |
| arange | 3 elements | 282.9 | 123.5 | 2.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 534.0 | 233.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 445.4 | 194.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| operator.right shift | 3 elements | 279.3 | 121.3 | 2.30× faster |
| atleast 1d | 1,024 elements | 205.5 | 89.0 | 2.31× faster |
| integer positive | 3 elements, int64 | 225.4 | 97.5 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 279.3 | 120.3 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,950.0 | 1,700.0 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| absolute | 3 elements | 221.7 | 95.2 | 2.33× faster |
| abs | 3 elements | 226.6 | 97.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 899.9 | 2.33× faster |
| reshape | 1,024 elements | 510.0 | 217.5 | 2.34× faster |
| copysign | 3 elements | 273.5 | 116.5 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 272.4 | 115.9 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 456.2 | 193.4 | 2.36× faster |
| atleast 2d | 1,024 elements | 381.0 | 161.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.5 | 1,900.0 | 2.37× faster |
| amin | 1,024 elements | 1,031.7 | 435.3 | 2.37× faster |
| atleast 2d | 3 elements | 380.5 | 160.5 | 2.37× faster |
| 3D vector absolute value | pre-existing rows | 229.1 | 96.6 | 2.37× faster |
| operator.left shift | 3 elements | 282.9 | 118.9 | 2.38× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,739.6 | 3,252.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,550.0 | 1,900.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Array method: min | 3 elements | 364.7 | 151.9 | 2.40× faster |
| vstack | 1,024 elements | 1,681.5 | 699.0 | 2.41× faster |
| argmin | 1,024 elements | 1,063.5 | 441.5 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 236.6 | 98.2 | 2.41× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 390.0 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 997.0 | 413.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 640.0 | 2.42× faster |
| negative | 3 elements | 230.3 | 95.0 | 2.42× faster |
| copysign | 1,024 elements | 805.5 | 332.0 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 237.3 | 97.8 | 2.43× faster |
| column stack | 3 elements | 1,166.0 | 480.5 | 2.43× faster |
| Array method: max | 3 elements | 365.0 | 150.3 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 3D vector unary plus | pre-existing rows | 233.6 | 96.1 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,490.0 | 1,020.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 775.0 | 316.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,001.0 | 5,300.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| amax | 1,024 elements | 1,012.0 | 409.3 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,800.0 | 2.48× faster |
| interp.periodic | 1,024 elements | 25,149.7 | 10,116.6 | 2.49× faster |
| integer operator.positive | 3 elements, int64 | 238.5 | 95.7 | 2.49× faster |
| result type | 1,024 elements | 173.5 | 69.6 | 2.49× faster |
| Array method: prod | 3 elements | 435.0 | 174.5 | 2.49× faster |
| unravel index | 3 elements | 532.0 | 213.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| atleast 1d | 3 elements | 221.5 | 88.5 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,605.1 | 640.0 | 2.51× faster |
| frombuffer | 3 elements | 222.5 | 88.5 | 2.51× faster |
| searchsorted | 1,024 elements | 9,677.1 | 3,849.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 5,000.0 | 2.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| frombuffer | 1,024 elements | 223.0 | 88.0 | 2.53× faster |
| 3D vector negation | pre-existing rows | 237.6 | 93.6 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 760.0 | 2.54× faster |
| diag | 32 elements | 965.5 | 379.5 | 2.54× faster |
| around.decimals | 3 elements | 1,546.0 | 607.5 | 2.54× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,750.1 | 1,470.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.5 | 5,100.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.5 | 700.0 | 2.57× faster |
| reshape | 3 elements | 508.0 | 197.5 | 2.57× faster |
| nanmin | 1,024 elements, finite/NaN | 1,946.5 | 756.5 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 470.0 | 2.57× faster |
| bool | scalar 3 | 193.5 | 75.0 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| bincount | 3 elements | 265.0 | 102.5 | 2.59× faster |
| ones | 1,024 elements | 776.4 | 300.3 | 2.59× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 7,035.1 | 2,720.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 880.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 999.9 | 2.60× faster |
| unravel index | 1,024 elements | 1,847.0 | 709.5 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 460.0 | 2.61× faster |
| vstack | 3 elements | 1,242.0 | 476.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,335.1 | 1,660.0 | 2.61× faster |
| bool | scalar 1,024 | 196.0 | 75.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,408.0 | 538.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 500.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.1 | 690.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,420.0 | 2.63× faster |
| full | 1,024 elements | 737.0 | 280.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,993.0 | 39,080.9 | 2.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,775.0 | 1,050.0 | 2.64× faster |
| transpose | 16 × 64 | 312.0 | 118.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 252.9 | 95.3 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.1 | 890.0 | 2.66× faster |
| Arguments: index range | 512 × 3, float64 | 17,045.2 | 6,400.1 | 2.66× faster |
| 2D vector negation | pre-existing rows | 250.2 | 93.9 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,700.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 150.0 | 2.67× faster |
| divmod | 3 elements | 546.1 | 204.0 | 2.68× faster |
| squared distance | 1,024 elements | 1,258.4 | 469.1 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 690.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| transpose | 1 × 3 | 316.5 | 117.5 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 850.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| diag | 3 elements | 779.5 | 288.5 | 2.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,135.0 | 420.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.1 | 1,460.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,144.5 | 1,900.5 | 2.71× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,050.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| stack | 1,024 elements | 1,772.2 | 651.9 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| eye | 32 × 32 | 1,000.0 | 366.5 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| eye | 2 × 2 | 742.0 | 271.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.0 | 105.5 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,500.0 | 2.74× faster |
| nonzero | 3 elements | 411.5 | 150.0 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| count nonzero | 3 elements | 217.5 | 79.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: any | 3 elements | 714.5 | 258.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.5 | 650.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: greater | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| clip | 1,024 elements | 1,628.1 | 585.2 | 2.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| array equal | 1,024 elements | 1,208.5 | 432.5 | 2.79× faster |
| diagonal | 32 × 32 | 522.0 | 186.5 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,550.5 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.5 | 600.0 | 2.83× faster |
| full like | 1,024 elements | 856.0 | 301.5 | 2.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.5 | 700.0 | 2.86× faster |
| Output reuse: std | 512 × 3, float64 | 14,815.2 | 5,180.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 820.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| outer | 1,024 elements | 6,927.1 | 2,405.5 | 2.88× faster |
| array equiv | 3 elements | 1,096.5 | 380.5 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,550.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: sum | 512 × 3, float64 | 4,960.0 | 1,710.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 5,100.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.5 | 2,300.0 | 2.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| all | 1,024 elements | 1,315.1 | 449.5 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.5 | 700.0 | 2.93× faster |
| Arguments: interp period | 512 elements | 10,095.1 | 3,440.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 5,400.5 | 2.93× faster |
| flip | 3 elements | 352.5 | 120.0 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 490.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| flip | 1,024 elements | 349.5 | 118.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.5 | 2,200.0 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 480.0 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,750.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 720.0 | 2.97× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 560.0 | 2.98× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,890.2 | 4,990.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.5 | 700.0 | 3.00× faster |
| arange | 1,024 elements | 627.2 | 209.0 | 3.00× faster |
| int64 | scalar 3 | 222.0 | 73.5 | 3.02× faster |
| int64 | scalar 1,024 | 222.0 | 73.5 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 448.3 | 148.2 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| trace | 1 × 3 | 744.5 | 245.5 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| squeeze | 1 × 3 | 233.0 | 76.5 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,950.0 | 640.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.5 | 2,100.0 | 3.05× faster |
| trace | 32 × 32 | 767.5 | 251.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 542.8 | 177.1 | 3.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 630.0 | 3.08× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,227.4 | 14,683.6 | 3.08× faster |
| intp | scalar 3 | 226.5 | 73.5 | 3.08× faster |
| intp | scalar 1,024 | 226.5 | 73.5 | 3.08× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,070.0 | 3.08× faster |
| diff | 1,024 elements | 1,652.0 | 535.5 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 805.0 | 260.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,005.0 | 18,064.7 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,820.2 | 5,080.1 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 700.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,693.0 | 542.5 | 3.12× faster |
| fliplr | 3 elements | 278.0 | 89.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 132.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 610.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,100.0 | 3.14× faster |
| fliplr | 1,024 elements | 278.0 | 88.5 | 3.14× faster |
| array equal | 3 elements | 898.5 | 286.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| random.randint | 1,024 elements | 9,514.6 | 3,014.5 | 3.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,940.2 | 4,730.1 | 3.16× faster |
| frombuffer.offset | 3 elements | 415.5 | 131.5 | 3.16× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,059.5 | 651.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,555.0 | 490.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 612.5 | 193.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| round | 1,024 elements | 861.5 | 270.4 | 3.19× faster |
| round.decimals | 3 elements | 1,950.0 | 611.5 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,050.0 | 3.24× faster |
| ix  | 3 elements | 1,716.0 | 529.5 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.0 | 560.0 | 3.24× faster |
| matmul | 3 elements | 450.9 | 139.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.5 | 1,000.0 | 3.25× faster |
| ix  | 1,024 elements | 1,745.7 | 536.9 | 3.25× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.5 | 154.6 | 3.26× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.7 | 155.8 | 3.26× faster |
| stack | 3 elements | 1,316.4 | 402.6 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.1 | 690.0 | 3.28× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,407.0 | 1,341.8 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,650.0 | 1,410.1 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 300.0 | 3.30× faster |
| around | 1,024 elements | 927.5 | 280.5 | 3.31× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.5 | 2,100.0 | 3.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.3 | 159.6 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 501.6 | 151.5 | 3.31× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,653.0 | 498.0 | 3.32× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 310.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.5 | 159.3 | 3.32× faster |
| broadcast arrays | 3 elements | 923.5 | 277.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 640.0 | 3.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| random.rand | 3 elements | 431.0 | 128.5 | 3.35× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.0 | 161.2 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 535.0 | 3.36× faster |
| broadcast arrays | 1,024 elements | 938.0 | 278.5 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 522.5 | 155.1 | 3.37× faster |
| Array protocol: repr | 1,024 int64 elements | 18,382.2 | 5,449.8 | 3.37× faster |
| distance | 1,024 elements | 1,708.1 | 505.3 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.0 | 900.0 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.8 | 151.8 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.8 | 157.5 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.0 | 155.4 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: ones like shape | 8 × 3, float64 | 885.0 | 260.0 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.1 | 1,630.1 | 3.40× faster |
| positive | 1,024 elements | 632.7 | 185.6 | 3.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 535.0 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 551.9 | 160.8 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Array method: sum | 3 elements | 359.8 | 104.6 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,170.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 525.7 | 152.4 | 3.45× faster |
| matmul | 1,024 elements | 935.3 | 270.9 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,020.0 | 584.5 | 3.46× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.3 | 156.0 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.4 | 151.3 | 3.48× faster |
| meshgrid | two 32-element vectors | 8,075.1 | 2,317.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| identity | 32 × 32 | 1,361.0 | 389.5 | 3.49× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,020.1 | 1,435.1 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,005.0 | 1,430.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.5 | 800.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 225.0 | 3.51× faster |
| Array method: prod | 1,024 elements | 1,720.5 | 490.0 | 3.51× faster |
| ravel multi index | 3 elements | 641.5 | 182.5 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 210.0 | 3.52× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 542.0 | 153.5 | 3.53× faster |
| flatnonzero | 3 elements | 773.5 | 219.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.1 | 1,970.1 | 3.53× faster |
| moveaxis | 16 × 64 | 2,041.5 | 577.5 | 3.54× faster |
| Array method: any | 1,024 elements | 898.0 | 254.0 | 3.54× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 792.5 | 224.0 | 3.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 230.0 | 3.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| where | 3 elements | 476.7 | 133.0 | 3.58× faster |
| nonzero | 1,024 elements | 2,295.5 | 640.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 554.3 | 153.9 | 3.60× faster |
| diff | 3 elements | 1,405.0 | 389.0 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| integer operator.matmul | 3 elements, int64 | 452.9 | 124.4 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 6,265.1 | 1,710.1 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 412.7 | 112.6 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,614.5 | 1,257.5 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 610.0 | 3.67× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 840.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,100.0 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 830.0 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| identity | 2 × 2 | 1,111.0 | 298.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 960.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| vecdot | 3 elements | 427.5 | 114.0 | 3.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.8 | 113.9 | 3.76× faster |
| integer divide | 3 elements, int64 | 524.0 | 139.3 | 3.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 475.0 | 3.77× faster |
| ones like | 1,024 elements | 1,074.5 | 284.5 | 3.78× faster |
| integer true divide | 3 elements, int64 | 525.1 | 139.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 900.0 | 238.0 | 3.78× faster |
| hstack | 1,024 elements | 1,356.0 | 358.5 | 3.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 444.5 | 117.5 | 3.78× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,646.5 | 435.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| fromiter | 1,024 elements | 13,684.6 | 3,585.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,150.0 | 3.83× faster |
| 2D vector addition | existing row, tuple as left operand | 457.7 | 119.5 | 3.83× faster |
| flatnonzero | 1,024 elements | 2,673.5 | 697.5 | 3.83× faster |
| 2D vector addition | existing row, tuple as right operand | 431.2 | 111.9 | 3.85× faster |
| Output reuse: var | 512 × 3, float64 | 14,265.1 | 3,700.1 | 3.86× faster |
| rollaxis | 1 × 3 | 505.0 | 130.5 | 3.87× faster |
| broadcast shapes | 1,024 elements | 892.0 | 230.5 | 3.87× faster |
| dot | 1,024 elements | 832.0 | 214.9 | 3.87× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.1 | 330.0 | 3.88× faster |
| rollaxis | 16 × 64 | 505.0 | 130.0 | 3.88× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 458.5 | 118.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 464.1 | 119.3 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,310.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| broadcast shapes | 3 elements | 909.0 | 232.5 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 464.1 | 118.1 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 445.7 | 113.4 | 3.93× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.1 | 2,160.0 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.1 | 150.0 | 3.93× faster |
| deg2rad | 1,024 elements | 1,229.4 | 312.4 | 3.94× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.0 | 114.8 | 3.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 205.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.6 | 106.9 | 3.96× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 874.5 | 219.5 | 3.98× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,792.1 | 3,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 450.2 | 112.2 | 4.01× faster |
| Array method: all | 3 elements | 610.5 | 152.1 | 4.01× faster |
| radians | 1,024 elements | 1,242.3 | 309.1 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.5 | 1,100.0 | 4.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,580.1 | 3,600.0 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.7 | 112.5 | 4.05× faster |
| squared length | 1,024 elements | 868.9 | 214.5 | 4.05× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,075.7 | 4,203.5 | 4.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 1,550.0 | 4.06× faster |
| inner | 1,024 elements | 926.0 | 227.5 | 4.07× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,755.0 | 431.0 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 470.3 | 115.4 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 567.8 | 139.2 | 4.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.1 | 590.0 | 4.08× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,405.1 | 3,515.1 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,970.1 | 1,700.0 | 4.10× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| repeat | 1,024 elements | 1,894.5 | 458.0 | 4.14× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,855.0 | 690.0 | 4.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,180.1 | 1,010.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.6 | 114.8 | 4.14× faster |
| expand dims | 1,024 elements | 1,183.0 | 285.5 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 450.7 | 108.6 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 950.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 200.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,601.0 | 379.5 | 4.22× faster |
| full | 3 elements | 472.5 | 112.0 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,286.7 | 5,036.8 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,335.3 | 6,920.0 | 4.24× faster |
| unique: return index | 512 elements | 9,030.1 | 2,130.0 | 4.24× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 350.0 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 14,475.1 | 3,390.0 | 4.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.1 | 780.0 | 4.28× faster |
| full like | 3 elements | 611.0 | 142.5 | 4.29× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,251.1 | 14,690.1 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 497.1 | 115.4 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| expand dims | 3 elements | 1,244.0 | 286.5 | 4.34× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,315.3 | 6,970.1 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 22,558.7 | 5,178.4 | 4.36× faster |
| meshgrid | two 3-element vectors | 7,224.1 | 1,658.0 | 4.36× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 565.0 | 4.37× faster |
| operator.matmul | 1,024 elements | 997.5 | 228.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,697.0 | 1,071.0 | 4.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,190.0 | 1,180.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,355.1 | 990.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 2D vector cross product | pre-existing rows | 332.6 | 75.4 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 2,830.1 | 640.0 | 4.42× faster |
| broadcast to | 3 elements | 1,689.5 | 382.0 | 4.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 280.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,595.3 | 6,230.1 | 4.43× faster |
| array split | 1,024 elements | 4,512.5 | 1,016.5 | 4.44× faster |
| indices | 32 × 32 | 2,573.5 | 579.5 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 190.0 | 4.47× faster |
| linalg.det | 32 × 32 | 6,593.5 | 1,471.5 | 4.48× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,060.0 | 4.48× faster |
| operator.matmul | 3 elements | 455.5 | 101.5 | 4.49× faster |
| repeat | 3 elements | 634.0 | 141.0 | 4.50× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,582.0 | 351.0 | 4.51× faster |
| determinant | 32 × 32 | 6,284.4 | 1,393.8 | 4.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.1 | 1,030.0 | 4.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 570.0 | 4.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 540.0 | 4.54× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 200.0 | 4.55× faster |
| split | 1,024 elements | 4,939.6 | 1,085.5 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| array split | 3 elements | 3,869.0 | 840.5 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,025.2 | 5,870.1 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.0 | 650.0 | 4.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.5 | 2,500.0 | 4.64× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,760.1 | 1,020.0 | 4.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.1 | 1,010.0 | 4.67× faster |
| interp | 1,024 elements | 3,338.0 | 710.0 | 4.70× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,441.8 | 6,891.1 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 960.0 | 4.72× faster |
| argwhere | 1,024 elements | 3,505.0 | 737.7 | 4.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 370.0 | 4.76× faster |
| split | 3 elements | 4,413.0 | 927.0 | 4.76× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,585.3 | 6,000.1 | 4.76× faster |
| degrees | 1,024 elements | 1,182.3 | 245.9 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,955.3 | 6,000.1 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| 3D vector dot product | pre-existing rows | 375.2 | 77.0 | 4.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 370.7 | 76.0 | 4.88× faster |
| dot | 3 elements | 356.7 | 73.0 | 4.89× faster |
| Output reuse: take | 512 × 3, float64 | 2,055.1 | 420.0 | 4.89× faster |
| interp.unordered | 3 elements | 582.0 | 118.5 | 4.91× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,515.2 | 5,190.0 | 4.92× faster |
| cross | 1,024 × 3 | 16,106.2 | 3,274.2 | 4.92× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,950.2 | 5,670.0 | 4.93× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,055.3 | 5,480.0 | 4.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,060.3 | 5,670.0 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| take | 3 elements | 675.5 | 134.5 | 5.02× faster |
| prod | 1,024 elements | 2,248.0 | 447.5 | 5.02× faster |
| array | 1,024 elements | 18,799.2 | 3,720.0 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,675.0 | 330.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,750.0 | 935.0 | 5.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,235.2 | 5,160.1 | 5.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 640.0 | 5.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,725.0 | 530.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 210.0 | 5.14× faster |
| Array method: mean | 1,024 elements | 1,587.5 | 307.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 750.5 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 340.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.0 | 180.0 | 5.25× faster |
| isneginf | 1,024 elements | 1,324.5 | 251.5 | 5.27× faster |
| inner | 3 elements | 477.5 | 90.5 | 5.28× faster |
| Array method: mean | 3 elements | 1,398.0 | 264.5 | 5.29× faster |
| rad2deg | 1,024 elements | 1,240.0 | 234.5 | 5.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 490.0 | 5.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,430.2 | 5,150.1 | 5.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,730.0 | 510.0 | 5.35× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.1 | 240.0 | 5.38× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 510.0 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.1 | 240.0 | 5.46× faster |
| Arguments: unique options | 512 elements | 16,540.2 | 3,025.1 | 5.47× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.1 | 1,550.1 | 5.49× faster |
| squared length | 3 elements | 392.0 | 71.2 | 5.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,015.1 | 1,270.0 | 5.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 280.0 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.1 | 1,710.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,859.8 | 6,407.1 | 5.60× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 510.0 | 5.61× faster |
| ones | 3 elements | 538.4 | 95.5 | 5.64× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.1 | 150.0 | 5.67× faster |
| 2D vector squared length | pre-existing rows | 412.6 | 72.4 | 5.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,860.2 | 3,130.0 | 5.71× faster |
| Output reuse: amax | 8 × 3, float64 | 1,370.1 | 240.0 | 5.71× faster |
| hstack | 3 elements | 941.6 | 164.7 | 5.72× faster |
| 3D vector squared length | pre-existing rows | 406.3 | 70.9 | 5.73× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,096.1 | 1,233.0 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,780.5 | 656.5 | 5.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,177.7 | 204.2 | 5.77× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,238.5 | 214.5 | 5.77× faster |
| interp | 3 elements | 677.5 | 116.0 | 5.84× faster |
| diagflat | 32 elements | 2,682.5 | 456.5 | 5.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 290.0 | 5.93× faster |
| Output reuse: prod | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,690.0 | 1,790.0 | 5.97× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,915.0 | 320.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,119.1 | 1,185.5 | 6.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,600.1 | 1,750.0 | 6.06× faster |
| isclose | 1,024 elements | 11,371.6 | 1,870.5 | 6.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,835.1 | 1,780.0 | 6.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 210.0 | 6.10× faster |
| zeros like | 1,024 elements | 916.0 | 148.4 | 6.17× faster |
| around | 3 elements | 729.0 | 117.5 | 6.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,055.0 | 170.0 | 6.21× faster |
| random.uniform | 3 elements | 1,183.0 | 190.5 | 6.21× faster |
| unique: return index | 8 elements | 2,920.0 | 470.0 | 6.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,780.8 | 4,779.5 | 6.23× faster |
| argmax | 3 elements | 778.5 | 124.5 | 6.25× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| outer | 3 elements | 1,136.5 | 179.5 | 6.33× faster |
| linspace: dtype=int64 | 8 samples | 3,340.1 | 525.1 | 6.36× faster |
| ones like | 3 elements | 755.5 | 118.0 | 6.40× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,262.0 | 196.5 | 6.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,355.0 | 210.0 | 6.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| sum | 1,024 elements | 1,108.0 | 170.9 | 6.48× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,415.1 | 2,360.0 | 6.53× faster |
| linspace | 1,024 elements | 3,139.0 | 480.4 | 6.53× faster |
| isposinf | 1,024 elements | 1,640.0 | 249.0 | 6.59× faster |
| argmin | 3 elements | 820.0 | 124.0 | 6.61× faster |
| ptp | 3 elements | 1,353.0 | 203.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| diagflat | 3 elements | 2,347.5 | 349.5 | 6.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,171.0 | 174.0 | 6.73× faster |
| isneginf | 3 elements | 886.5 | 131.0 | 6.77× faster |
| linspace: dtype=float64 | 8 samples | 2,920.0 | 430.0 | 6.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.5 | 1,100.0 | 6.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,300.1 | 190.0 | 6.84× faster |
| linspace: dtype=bool | 8 samples | 3,100.0 | 450.0 | 6.89× faster |
| searchsorted | 3 elements | 708.5 | 102.5 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| round | 3 elements | 709.4 | 101.8 | 6.97× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 380.0 | 6.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 913.5 | 130.0 | 7.03× faster |
| tile | 1,024 elements | 2,323.0 | 328.0 | 7.08× faster |
| fabs | 1,024 elements | 2,301.0 | 323.5 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 1,800.0 | 7.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,375.0 | 190.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.5 | 1,000.0 | 7.25× faster |
| Arguments: interp period | 8 elements | 5,810.1 | 800.0 | 7.26× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 340.0 | 7.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| zeros like | 3 elements | 686.4 | 93.7 | 7.33× faster |
| prod | 3 elements | 935.5 | 127.5 | 7.34× faster |
| cumsum | 3 elements | 1,080.5 | 147.0 | 7.35× faster |
| allclose | 1,024 elements | 12,763.1 | 1,729.0 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.5 | 1,700.0 | 7.41× faster |
| any | 3 elements | 1,205.5 | 161.5 | 7.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 900.0 | 7.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 230.0 | 7.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.5 | 900.0 | 7.67× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,354.0 | 175.0 | 7.74× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,397.5 | 180.5 | 7.74× faster |
| indices | 2 × 2 | 1,731.0 | 219.5 | 7.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 900.0 | 8.06× faster |
| cumprod | 3 elements | 976.1 | 120.5 | 8.10× faster |
| isposinf | 3 elements | 1,092.0 | 134.5 | 8.12× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,873.5 | 229.0 | 8.18× faster |
| interp.unordered | 1,024 elements | 44,435.4 | 5,400.6 | 8.23× faster |
| nansum | 1,024 elements, finite/NaN | 4,388.0 | 528.0 | 8.31× faster |
| amax | 3 elements | 902.4 | 108.3 | 8.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,550.0 | 900.0 | 8.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 650.4 | 76.4 | 8.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 380.0 | 8.53× faster |
| 2D vector squared distance | pre-existing rows | 621.4 | 72.8 | 8.54× faster |
| squared distance | 3 elements | 615.9 | 72.1 | 8.54× faster |
| any | 1,024 elements | 1,382.0 | 161.0 | 8.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,985.1 | 230.0 | 8.63× faster |
| sum | 3 elements | 936.3 | 108.4 | 8.64× faster |
| amin | 3 elements | 918.2 | 106.1 | 8.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,245.2 | 1,860.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| interp.periodic | 3 elements | 5,649.0 | 645.5 | 8.75× faster |
| mean | 1,024 elements | 1,907.5 | 217.0 | 8.79× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,496.0 | 167.5 | 8.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,440.0 | 270.0 | 9.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,349.8 | 147.4 | 9.16× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,486.0 | 161.0 | 9.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 699.9 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,420.0 | 260.0 | 9.31× faster |
| roll | 1,024 elements | 4,611.0 | 493.0 | 9.35× faster |
| std | 1,024 elements | 6,149.6 | 657.5 | 9.35× faster |
| var | 1,024 elements | 5,750.6 | 614.0 | 9.37× faster |
| 2D vector distance | pre-existing rows | 1,047.5 | 109.9 | 9.53× faster |
| 3D vector distance | pre-existing rows | 1,043.7 | 109.0 | 9.58× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.1 | 510.0 | 9.59× faster |
| 2D vector length (norm) | pre-existing rows | 804.3 | 83.5 | 9.63× faster |
| 3D vector length (norm) | pre-existing rows | 808.6 | 83.5 | 9.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,485.1 | 860.0 | 9.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 18,060.1 | 1,830.1 | 9.87× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,200.1 | 623.0 | 9.95× faster |
| distance | 3 elements | 1,092.5 | 108.7 | 10.05× faster |
| linalg.norm | 3 elements | 797.3 | 78.7 | 10.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 190.0 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| all | 3 elements | 1,126.9 | 110.2 | 10.23× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,633.7 | 1,913.5 | 10.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.5 | 700.0 | 10.50× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,471.0 | 234.0 | 10.56× faster |
| mean | 3 elements | 1,663.5 | 154.0 | 10.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.1 | 190.0 | 11.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,843.0 | 167.0 | 11.04× faster |
| linalg.det | 3 × 3 | 1,496.5 | 131.7 | 11.36× faster |
| determinant | 3 × 3 | 1,522.3 | 133.4 | 11.41× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.1 | 455.0 | 11.60× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,993.2 | 1,628.5 | 11.66× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,723.0 | 146.5 | 11.76× faster |
| Output reuse: std | 8 × 3, float64 | 5,555.1 | 465.0 | 11.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 230.0 | 12.04× faster |
| linspace | 3 elements | 2,453.9 | 201.4 | 12.18× faster |
| random.randint | 3 elements | 2,786.5 | 228.5 | 12.19× faster |
| Output reuse: all | 512 × 3, float64 | 5,830.0 | 475.0 | 12.27× faster |
| normalize | 3 elements | 1,134.2 | 91.5 | 12.40× faster |
| unique: return counts | 8 elements | 5,340.1 | 430.0 | 12.42× faster |
| Arguments: unique equal nan | 8 elements | 4,960.1 | 390.0 | 12.72× faster |
| unique: axis=0, return counts | 512 × 2 | 140,221.3 | 11,010.1 | 12.74× faster |
| 2D vector normalization | pre-existing rows | 1,194.0 | 93.6 | 12.76× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,235.1 | 940.0 | 13.02× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,979.0 | 152.0 | 13.02× faster |
| argwhere | 3 elements | 1,637.7 | 125.6 | 13.04× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,590.0 | 580.0 | 13.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,856.4 | 11,350.1 | 13.20× faster |
| 3D vector normalization | pre-existing rows | 1,237.2 | 92.3 | 13.40× faster |
| roll | 3 elements | 4,272.0 | 316.0 | 13.52× faster |
| unique: axis=0, return index | 512 × 2 | 147,821.3 | 10,690.1 | 13.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,880.1 | 560.0 | 14.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,305.1 | 660.0 | 14.10× faster |
| Arguments: var correction | 8 × 3, float64 | 5,395.0 | 380.0 | 14.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 380.0 | 14.32× faster |
| Arguments: unique options | 8 elements | 8,705.1 | 600.0 | 14.51× faster |
| tile | 3 elements | 2,013.0 | 138.0 | 14.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 380.0 | 15.13× faster |
| Array protocol: contains | 3 int64 elements | 1,004.1 | 65.2 | 15.40× faster |
| Arguments: std correction | 8 × 3, float64 | 5,660.1 | 360.0 | 15.72× faster |
| nanmax | 3 elements, finite/NaN | 1,761.5 | 112.0 | 15.73× faster |
| nanmin | 3 elements, finite/NaN | 1,761.0 | 111.5 | 15.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,660.1 | 350.0 | 16.17× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,365.0 | 330.0 | 16.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,631.9 | 11,470.1 | 16.79× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,031.5 | 172.5 | 17.57× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,493.7 | 1,214.0 | 18.53× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,073.0 | 219.0 | 18.60× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,961.0 | 206.0 | 19.23× faster |
| unique | 3 elements | 4,700.0 | 221.0 | 21.27× faster |
| nansum | 3 elements, finite/NaN | 2,340.5 | 108.0 | 21.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,660.2 | 750.0 | 26.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,075.2 | 710.0 | 31.09× faster |
| unique: axis=0, return index | 8 × 2 | 16,820.1 | 540.0 | 31.15× faster |
| isclose | 3 elements | 8,983.1 | 275.5 | 32.61× faster |
| unique: axis=0, return counts | 8 × 2 | 19,130.1 | 560.0 | 34.16× faster |
| std | 3 elements | 5,187.5 | 151.0 | 34.35× faster |
| var | 3 elements | 4,917.5 | 115.5 | 42.58× faster |
| allclose | 3 elements | 10,126.1 | 154.5 | 65.54× faster |
| 3D vector cross product | pre-existing rows | 11,053.1 | 97.4 | 113.48× faster |
| cross | 3 elements | 11,029.6 | 94.4 | 116.84× faster |
| Array protocol: repr | 3 int64 elements | 13,566.1 | 112.2 | 120.91× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,090.2 | 172.0 | 122.62× faster |
| coplanar | 4 points | 13,855.6 | 50.0 | 277.11× faster |
| coplanar | 1,024 points | 735,186.7 | 975.0 | 754.04× faster |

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
