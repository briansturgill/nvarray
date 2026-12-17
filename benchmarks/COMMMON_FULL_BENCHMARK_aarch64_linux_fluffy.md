# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 21:16 MST on **fluffy**

**4462 benchmark measurements** · **2231 NumPy comparisons**

nvarray faster than NumPy: **2191/2231**
Median nvarray vs NumPy: **2.23× faster** · Average nvarray vs NumPy: **3.80× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,889.0 | 21,332.0 | 1.79× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,619.0 | 4,943.0 | 1.37× slower |
| fmax **NumPy wins** | 1,024 elements | 502.0 | 683.0 | 1.36× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,634.0 | 4,922.0 | 1.35× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,886.0 | 14,612.0 | 1.34× slower |
| Output reuse: negative **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 496.5 | 634.5 | 1.28× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,435.0 | 11,832.0 | 1.25× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed bool input and stepped output | 496.5 | 621.0 | 1.25× slower |
| Output reuse: absolute **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 526.0 | 648.0 | 1.23× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 545.0 | 664.5 | 1.22× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 516.0 | 627.5 | 1.22× slower |
| Output reuse: positive **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 514.5 | 621.5 | 1.21× slower |
| fmin **NumPy wins** | 1,024 elements | 477.5 | 558.0 | 1.17× slower |
| fmin.different **NumPy wins** | 1,024 elements | 455.0 | 527.0 | 1.16× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,372.5 | 17,357.5 | 1.13× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,719.0 | 11,969.5 | 1.12× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,531.0 | 7,153.5 | 1.10× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,120.0 | 2,310.0 | 1.09× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 437.5 | 461.0 | 1.05× slower |
| maximum **NumPy wins** | 1,024 elements | 455.4 | 475.1 | 1.04× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 6,347.5 | 6,604.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.5 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,740.0 | 10,080.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,524.9 | 10,870.0 | 1.03× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,708.5 | 8,985.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| minimum **NumPy wins** | 1,024 elements | 439.3 | 451.2 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,273.5 | 1,307.5 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,210.0 | 6,360.0 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,840.0 | 5,980.0 | 1.02× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,040.0 | 11,250.0 | 1.02× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 223,462.7 | 227,690.7 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,970.0 | 5,050.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.5 | 68.5 | 1.01× slower |
| cos **NumPy wins** | 1,024 elements | 4,236.7 | 4,266.6 | 1.01× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,041.0 | 5,075.5 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,602.5 | 8,604.5 | 1.00× slower |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.4 | 1.00× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,583.0 | 8,544.5 | 1.00× faster |
| Array method: tolist | 3 elements | 127.8 | 127.1 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 13,200.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,371.5 | 8,308.0 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,472.5 | 8,368.5 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 11,800.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 16,700.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,700.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,274.0 | 3,214.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,250.5 | 18,900.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,031.4 | 85,439.4 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.0 | 7,410.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,350.0 | 16,950.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,900.0 | 1.03× faster |
| sin | 1,024 elements | 3,976.6 | 3,876.2 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,535.0 | 8,315.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 14,900.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 7,140.0 | 1.03× faster |
| Array method: min | 1,024 elements | 476.8 | 463.5 | 1.03× faster |
| arcsinh | 1,024 elements | 6,901.0 | 6,706.5 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 6,249.9 | 1.03× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,739.0 | 5,568.5 | 1.03× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,752.0 | 5,578.5 | 1.03× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,634.0 | 8,359.5 | 1.03× faster |
| sinh | 1,024 elements | 6,456.5 | 6,250.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 13,100.0 | 1.03× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,775.0 | 5,580.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,300.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 5,330.0 | 1.04× faster |
| expm1 | 1,024 elements | 3,828.0 | 3,696.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,499.4 | 69,935.9 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,374.5 | 6,147.5 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,638.5 | 8,326.0 | 1.04× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,789.0 | 5,575.5 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,407.0 | 6,170.5 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,737.5 | 6,482.0 | 1.04× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,616.0 | 3,475.0 | 1.04× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,333.0 | 5,123.5 | 1.04× faster |
| divide | 1,024 elements | 475.1 | 456.1 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 11,700.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,100.0 | 1.04× faster |
| log1p | 1,024 elements | 5,012.5 | 4,800.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,756.0 | 6,452.5 | 1.05× faster |
| true divide | 1,024 elements | 476.4 | 454.9 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,250.0 | 1.05× faster |
| log10 | 1,024 elements | 5,346.5 | 5,096.5 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 53.4 | 1.05× faster |
| arccos | 1,024 elements | 4,555.8 | 4,321.4 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 5,510.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 5,560.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,900.0 | 1.06× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,937.0 | 5,617.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,950.0 | 11,300.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,133.0 | 3,895.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| arctan | 1,024 elements | 3,432.0 | 3,229.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 8,700.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 214.4 | 201.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,163.0 | 15,180.5 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,280.7 | 1,202.4 | 1.07× faster |
| Array method: max | 1,024 elements | 475.8 | 446.3 | 1.07× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,690.0 | 3,460.5 | 1.07× faster |
| Array method: tobytes | 3 elements | 96.4 | 90.1 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 810.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| tan | 1,024 elements | 4,422.6 | 4,094.1 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,800.0 | 1.08× faster |
| sin out | 512 elements | 2,240.1 | 2,060.0 | 1.09× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 430.0 | 1.09× faster |
| Array method: transpose | 1,024 elements | 181.5 | 166.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 10,700.0 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,650.0 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,400.0 | 1.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 800.0 | 1.10× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,242.0 | 18,326.5 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,676.4 | 52,145.9 | 1.11× faster |
| Array method: transpose | 3 elements | 192.0 | 173.5 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.0 | 205.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,300.0 | 1.11× faster |
| Array method: reshape | 1,024 elements | 175.5 | 157.9 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 8,300.0 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 430.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,750.5 | 3,336.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 799.9 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 8,300.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 695.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,222.4 | 65,165.9 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 2,500.0 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,493.0 | 3,051.5 | 1.14× faster |
| power | 1,024 elements | 7,093.6 | 6,194.2 | 1.15× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| pow | 1,024 elements | 7,104.8 | 6,196.3 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,646.0 | 16,106.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,200.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,139.9 | 8,669.9 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,200.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 810.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 282.0 | 237.6 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 6,140.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,289.0 | 6,941.0 | 1.19× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,440.5 | 11,240.5 | 1.20× faster |
| bincount | 1,024 elements | 1,283.0 | 1,071.5 | 1.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,100.0 | 1.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,100.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 116.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| right shift | 1,024 elements | 549.9 | 455.3 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| log2 | 1,024 elements | 3,624.0 | 2,992.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,295.0 | 4,370.0 | 1.21× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| logical and | 1,024 elements | 790.3 | 648.9 | 1.22× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,701.5 | 3,853.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 118.5 | 96.6 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| sqrt out | 512 elements | 480.0 | 390.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,741.5 | 11,950.5 | 1.23× faster |
| integer negative | 1,024 elements, int64 | 361.9 | 293.2 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Array method: ravel | 3 elements | 113.8 | 91.9 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,163.5 | 6,564.0 | 1.24× faster |
| zeros | 1,024 elements | 210.1 | 168.3 | 1.25× faster |
| empty | 1,024 elements | 148.2 | 118.6 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 4,220.0 | 1.25× faster |
| log | 1,024 elements | 3,675.5 | 2,932.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,500.0 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,300.0 | 1.26× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 376.0 | 297.5 | 1.26× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 7,799.0 | 6,165.0 | 1.27× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 395.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,050.0 | 21,300.0 | 1.27× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,744.6 | 36,801.1 | 1.27× faster |
| sqrt | 1,024 elements | 579.0 | 455.3 | 1.27× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 333.0 | 261.5 | 1.27× faster |
| ptp | 1,024 elements | 1,643.0 | 1,286.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 900.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,395.0 | 21,315.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,460.8 | 1,129.6 | 1.29× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 680.0 | 1.29× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,896.5 | 3,768.5 | 1.30× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,782.0 | 3,680.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,300.0 | 1.30× faster |
| nvarray | 3 elements | 134.8 | 103.4 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.5 | 2,450.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,395.0 | 20,190.0 | 1.31× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 351.5 | 268.5 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,445.1 | 20,165.1 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 3,800.0 | 1.32× faster |
| empty | 3 elements | 124.4 | 94.5 | 1.32× faster |
| Array method: reshape | 3 elements | 179.1 | 135.9 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| abs | 1,024 elements | 367.5 | 278.7 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,815.0 | 10,420.0 | 1.33× faster |
| absolute | 1,024 elements | 371.9 | 280.1 | 1.33× faster |
| floor | 1,024 elements | 371.7 | 279.2 | 1.33× faster |
| operator.right shift | 1,024 elements | 602.5 | 452.4 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,350.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,360.0 | 1,018.0 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,500.1 | 21,325.1 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 970.0 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 700.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,000.0 | 1.35× faster |
| unique | 1,024 elements | 8,511.9 | 6,305.1 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,775.0 | 21,310.0 | 1.35× faster |
| ceil | 1,024 elements | 370.4 | 274.3 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,760.0 | 10,180.0 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 351.0 | 259.5 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 340.0 | 1.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,445.1 | 20,205.0 | 1.36× faster |
| zeros | 3 elements | 130.0 | 95.7 | 1.36× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 710.0 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 435.0 | 320.0 | 1.36× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,721.5 | 7,877.5 | 1.36× faster |
| random.rand | 1,024 elements | 3,934.0 | 2,890.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,385.0 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.0 | 5,470.0 | 1.36× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.0 | 289.0 | 1.37× faster |
| logical xor | 1,024 elements | 855.1 | 625.6 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,105.1 | 21,270.1 | 1.37× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 354.0 | 258.5 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,150.0 | 1.37× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,972.0 | 3,622.5 | 1.37× faster |
| hypot | 1,024 elements | 4,336.4 | 3,154.5 | 1.37× faster |
| take | 1,024 elements | 1,696.0 | 1,233.5 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,021.5 | 1,469.5 | 1.38× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 1,330.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 930.0 | 1.38× faster |
| nvarray | 1,024 elements | 212.0 | 154.0 | 1.38× faster |
| Column-major output: square | 16 × 8, float64, transposed | 329.5 | 239.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,827.9 | 2,044.5 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 8,100.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,800.0 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 362.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 8,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.5 | 750.0 | 1.40× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,741.5 | 8,366.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,350.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.0 | 7,700.0 | 1.41× faster |
| trunc | 1,024 elements | 426.5 | 302.5 | 1.41× faster |
| subtract | 1,024 elements | 435.6 | 308.9 | 1.41× faster |
| integer operator.negative | 1,024 elements, int64 | 374.8 | 265.4 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,105.0 | 780.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,060.0 | 9,915.0 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| isinf | 1,024 elements | 382.0 | 269.0 | 1.42× faster |
| isnan | 1,024 elements | 397.5 | 279.5 | 1.42× faster |
| exp | 1,024 elements | 3,236.0 | 2,274.5 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 363.0 | 255.0 | 1.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,235.0 | 1,570.0 | 1.42× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 406.5 | 285.5 | 1.42× faster |
| negative | 1,024 elements | 403.0 | 282.9 | 1.42× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 359.0 | 252.0 | 1.42× faster |
| square | 1,024 elements | 417.5 | 293.0 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 362.5 | 254.0 | 1.43× faster |
| in-place power | 1,024 elements | 999.9 | 700.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 699.9 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 699.9 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.5 | 241.0 | 1.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.0 | 161.4 | 1.43× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 356.0 | 248.5 | 1.43× faster |
| argmax | 1,024 elements | 1,061.5 | 740.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| Column-major output: add | 16 × 8, int64, transposed | 357.0 | 248.0 | 1.44× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,324.0 | 3,692.0 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 375.0 | 260.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,187.5 | 823.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 344.5 | 238.5 | 1.44× faster |
| add | 1,024 elements | 430.6 | 297.3 | 1.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 855.0 | 590.0 | 1.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,449.5 | 7,209.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 255.0 | 1.45× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 348.0 | 239.5 | 1.45× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 355.5 | 244.5 | 1.45× faster |
| integer remainder | 1,024 elements, int64 | 1,626.0 | 1,118.3 | 1.45× faster |
| multiply | 1,024 elements | 430.9 | 295.9 | 1.46× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,222.5 | 1,523.5 | 1.46× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 328.5 | 225.0 | 1.46× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 351.5 | 240.5 | 1.46× faster |
| logical not | 1,024 elements | 712.9 | 487.7 | 1.46× faster |
| random.seed | seed value | 1,391.0 | 951.5 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 8,000.0 | 1.46× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,049.5 | 3,450.0 | 1.46× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 119,119.8 | 81,379.4 | 1.46× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 580.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,213.8 | 828.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 2,590.0 | 1.47× faster |
| divmod | 1,024 elements | 5,472.7 | 3,726.5 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 950.0 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 463.1 | 314.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 695.0 | 470.0 | 1.48× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 470,791.3 | 318,089.5 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 799.9 | 540.0 | 1.48× faster |
| integer greater | 1,024 elements, int64 | 402.7 | 271.2 | 1.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 760.0 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 390.0 | 1.49× faster |
| sign | 1,024 elements | 702.7 | 472.3 | 1.49× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 362.5 | 243.5 | 1.49× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 324.0 | 217.5 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,865.0 | 1,920.0 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,180.0 | 4,130.0 | 1.50× faster |
| rint | 1,024 elements | 440.0 | 293.5 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,932.1 | 1,288.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 599.9 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,986.5 | 3,314.0 | 1.50× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 339,238.5 | 225,330.2 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 520.0 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 1,020.0 | 1.51× faster |
| subtract | 3 elements | 257.1 | 170.2 | 1.51× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,642.4 | 1,086.6 | 1.51× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,252.4 | 245,427.1 | 1.51× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 330.0 | 218.0 | 1.51× faster |
| mod | 3 elements | 250.0 | 164.6 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,900.0 | 1.52× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 393.5 | 259.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 4,050.0 | 1.52× faster |
| float64 | scalar 1,024 | 129.5 | 85.0 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,625.0 | 1,066.1 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 7,800.5 | 1.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 550.0 | 1.53× faster |
| equal | 1,024 elements | 401.7 | 263.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| less | 1,024 elements | 401.7 | 262.6 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 399.7 | 261.2 | 1.53× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 335.0 | 218.5 | 1.53× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,740.0 | 1.53× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,665.0 | 1,085.0 | 1.53× faster |
| float64 | scalar 3 | 129.0 | 84.0 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.0 | 4,650.0 | 1.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 780.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,048.8 | 1,329.1 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,103.5 | 3,307.5 | 1.54× faster |
| greater | 1,024 elements | 423.1 | 274.2 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 7,500.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 6,300.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 6,300.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 6,100.0 | 1.55× faster |
| mod | 1,024 elements | 4,987.6 | 3,217.3 | 1.55× faster |
| deg2rad | 3 elements | 224.9 | 145.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| Array method: astype | 1,024 elements | 454.9 | 292.4 | 1.56× faster |
| radians | 3 elements | 216.1 | 138.9 | 1.56× faster |
| integer less | 1,024 elements, int64 | 408.6 | 262.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| bitwise invert | 1,024 elements | 443.4 | 283.2 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Array method: copy | 3 elements | 169.1 | 107.9 | 1.57× faster |
| iterable | 3 elements | 110.5 | 70.5 | 1.57× faster |
| iterable | 1,024 elements | 110.5 | 70.5 | 1.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 510.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| greater equal | 1,024 elements | 428.7 | 272.4 | 1.57× faster |
| array | 3 elements | 224.7 | 142.7 | 1.57× faster |
| less equal | 1,024 elements | 421.4 | 267.6 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| remainder | 1,024 elements | 4,940.2 | 3,129.9 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,129.0 | 9,581.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 6,900.0 | 1.58× faster |
| round.decimals | 1,024 elements | 2,193.5 | 1,387.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,700.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 6,000.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| multiply | 3 elements | 243.8 | 153.3 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 415.0 | 260.8 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 245.0 | 1.59× faster |
| pow | 3 elements | 267.0 | 167.7 | 1.59× faster |
| around.decimals | 1,024 elements | 2,228.5 | 1,397.5 | 1.59× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 822.5 | 515.5 | 1.60× faster |
| integer add | 1,024 elements, int64 | 482.2 | 302.1 | 1.60× faster |
| integer abs | 1,024 elements, int64 | 443.1 | 277.5 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 418.3 | 261.7 | 1.60× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 239.0 | 149.5 | 1.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,100.0 | 4,440.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 839.0 | 524.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 6,800.1 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 2,400.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,400.0 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,105.5 | 3,804.5 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,600.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,833.3 | 3,009.0 | 1.61× faster |
| remainder | 3 elements | 263.4 | 163.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,300.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 416.6 | 258.3 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 415.4 | 257.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 336.9 | 207.3 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 350.0 | 1.63× faster |
| Array method: all | 1,024 elements | 779.6 | 478.7 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 2,300.0 | 1.63× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 493,799.6 | 302,163.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,750.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| Array method: flatten | 3 elements | 174.5 | 106.3 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| add | 3 elements | 252.7 | 153.8 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 508.9 | 309.5 | 1.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| left shift | 1,024 elements | 543.1 | 329.7 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.5 | 273.2 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer absolute | 1,024 elements, int64 | 462.9 | 279.8 | 1.65× faster |
| random.uniform | 1,024 elements | 4,929.5 | 2,977.0 | 1.66× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 235.0 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 424.2 | 255.5 | 1.66× faster |
| invert | 1,024 elements | 449.5 | 270.7 | 1.66× faster |
| power | 3 elements | 279.8 | 168.2 | 1.66× faster |
| Array method: flatten | 1,024 elements | 335.7 | 201.6 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 432.6 | 259.4 | 1.67× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.5 | 285.5 | 1.67× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,266.5 | 1,957.0 | 1.67× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,350.0 | 7,986.0 | 1.67× faster |
| fabs | 3 elements | 237.5 | 142.0 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 536.3 | 320.5 | 1.67× faster |
| vecdot | 1,024 elements | 897.0 | 536.0 | 1.67× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 230.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 638.0 | 380.8 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,225.0 | 730.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.9 | 374.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,555.4 | 1,519.4 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| 3D vector subtraction | pre-existing rows | 267.7 | 158.9 | 1.68× faster |
| not equal | 1,024 elements | 439.7 | 260.7 | 1.69× faster |
| bitwise and | 1,024 elements | 516.0 | 305.8 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| bitwise or | 1,024 elements | 511.2 | 302.7 | 1.69× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 225.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.2 | 268.2 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,335.0 | 790.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.invert | 1,024 elements, int64 | 449.9 | 265.8 | 1.69× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 245.0 | 144.5 | 1.70× faster |
| argmin | 1,024 elements | 1,065.0 | 626.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| bitwise not | 1,024 elements | 459.5 | 270.1 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 438.2 | 257.4 | 1.70× faster |
| operator.left shift | 1,024 elements | 534.9 | 314.1 | 1.70× faster |
| 3D vector addition | pre-existing rows | 267.7 | 157.1 | 1.70× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 242.0 | 142.0 | 1.70× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 488,607.5 | 286,670.9 | 1.70× faster |
| sqrt out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| trunc | 3 elements | 241.5 | 141.5 | 1.71× faster |
| operator.xor | 1,024 elements | 492.4 | 288.4 | 1.71× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,603.0 | 7,379.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,850.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 517.6 | 302.6 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| fromiter | 3 elements | 436.0 | 254.0 | 1.72× faster |
| floor divide | 3 elements | 251.4 | 146.4 | 1.72× faster |
| degrees | 3 elements | 217.7 | 126.7 | 1.72× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.4 | 262.5 | 1.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,558.1 | 13,094.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,450.0 | 2,000.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,522.5 | 2,033.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.4 | 288.2 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 498.8 | 287.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 718.5 | 412.5 | 1.74× faster |
| arcsinh | 3 elements | 257.0 | 147.5 | 1.74× faster |
| logical or | 1,024 elements | 747.6 | 428.3 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,300.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 6,000.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,380.0 | 1.75× faster |
| isfinite | 1,024 elements | 388.5 | 221.5 | 1.75× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,997.5 | 6,269.5 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,110.0 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 421.7 | 239.9 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| isclose | 128 × 128, strided float64, broadcast column | 45,180.6 | 25,647.1 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| divide | 3 elements | 243.5 | 138.1 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,900.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| count nonzero | 16,384 values, packed bool | 802.0 | 453.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,700.0 | 1.77× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,025.0 | 6,218.0 | 1.77× faster |
| logical xor | 3 elements | 245.3 | 138.2 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| true divide | 3 elements | 245.0 | 137.7 | 1.78× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 267.4 | 150.1 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 6,900.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 484.1 | 270.7 | 1.79× faster |
| fmax | 3 elements | 279.0 | 156.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,850.0 | 6,600.0 | 1.80× faster |
| sinh | 3 elements | 259.5 | 144.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| integer add | 3 elements, int64 | 249.3 | 138.5 | 1.80× faster |
| square | 3 elements | 238.0 | 131.5 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| allclose | 128 × 128, strided float64, broadcast column | 46,850.6 | 25,823.1 | 1.81× faster |
| integer multiply | 3 elements, int64 | 239.4 | 131.9 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 1,213.5 | 668.4 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.5 | 1.82× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 239.0 | 131.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.4 | 151.3 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,346.5 | 2,387.7 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 335.0 | 1.82× faster |
| rad2deg | 3 elements | 224.7 | 123.3 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| logical or | 3 elements | 247.3 | 135.4 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| concatenate | 3 elements | 385.0 | 210.5 | 1.83× faster |
| empty like | 3 elements | 204.0 | 111.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 6,100.0 | 1.84× faster |
| ndim | 1,024 elements | 159.0 | 86.5 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| integer divmod | 3 elements, int64 | 576.3 | 312.7 | 1.84× faster |
| concatenate | 1,024 elements | 724.5 | 392.5 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 243.1 | 131.6 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 3,400.0 | 1.85× faster |
| arctan2 | 3 elements | 257.4 | 138.9 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.5 | 2,100.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 279.5 | 150.3 | 1.86× faster |
| ndim | 3 elements | 160.0 | 86.0 | 1.86× faster |
| fmin | 3 elements | 280.0 | 150.5 | 1.86× faster |
| log2 | 3 elements | 241.0 | 129.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,900.0 | 1.86× faster |
| log10 | 3 elements | 246.5 | 132.0 | 1.87× faster |
| log1p | 3 elements | 246.5 | 132.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,000.0 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,350.0 | 1.87× faster |
| Array method: astype | 3 elements | 221.7 | 118.3 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,800.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| frombuffer.writable | 3 elements | 182.5 | 97.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.1 | 150.7 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 373.5 | 198.0 | 1.89× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,178.5 | 4,335.5 | 1.89× faster |
| bitwise xor | 3 elements | 246.4 | 130.6 | 1.89× faster |
| integer equal | 3 elements, int64 | 246.1 | 130.4 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,204.2 | 636.7 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 97.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: divmod | 8 × 3, float64 | 910.0 | 480.0 | 1.90× faster |
| expm1 | 3 elements | 243.0 | 128.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| signbit | 1,024 elements | 367.5 | 193.0 | 1.90× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| arcsin | 3 elements | 243.5 | 127.5 | 1.91× faster |
| integer less | 3 elements, int64 | 240.7 | 126.0 | 1.91× faster |
| integer not equal | 3 elements, int64 | 241.0 | 126.0 | 1.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 555.0 | 290.0 | 1.91× faster |
| isfinite | 3 elements | 240.5 | 125.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| signbit | 3 elements | 238.0 | 124.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| logical and | 3 elements | 248.6 | 129.4 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 640.0 | 1.92× faster |
| operator.divmod | 3 elements | 582.5 | 303.0 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,900.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,700.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,495.2 | 774.6 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 243.0 | 125.4 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| arctan | 3 elements | 240.5 | 124.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,503.7 | 775.2 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,255.4 | 647.0 | 1.94× faster |
| isnan | 3 elements | 244.5 | 126.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,231.8 | 632.6 | 1.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,945.0 | 14,320.0 | 1.95× faster |
| left shift | 3 elements | 241.9 | 123.9 | 1.95× faster |
| integer greater | 3 elements, int64 | 241.6 | 123.1 | 1.96× faster |
| exp | 3 elements | 238.5 | 121.5 | 1.96× faster |
| integer less equal | 3 elements, int64 | 257.6 | 131.2 | 1.96× faster |
| integer power | 3 elements, int64 | 250.2 | 127.4 | 1.96× faster |
| logical not | 3 elements | 221.4 | 112.6 | 1.97× faster |
| bitwise and | 3 elements | 267.5 | 136.0 | 1.97× faster |
| integer pow | 3 elements, int64 | 239.9 | 121.8 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 335.0 | 1.97× faster |
| floor | 3 elements | 218.3 | 110.6 | 1.97× faster |
| arccos | 3 elements | 228.8 | 115.4 | 1.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 510.0 | 1.99× faster |
| isinf | 3 elements | 246.0 | 123.5 | 1.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.1 | 191.8 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 770.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| log | 3 elements | 244.5 | 122.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 238.5 | 119.0 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,267.5 | 1,625.0 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 250.6 | 124.4 | 2.01× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,081.4 | 25,351.0 | 2.01× faster |
| ceil | 3 elements | 217.4 | 107.7 | 2.02× faster |
| less equal | 3 elements | 254.2 | 125.9 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 262.0 | 129.7 | 2.02× faster |
| normalize | 1,024 elements | 1,859.2 | 920.0 | 2.02× faster |
| copy | 1,024 elements | 486.5 | 240.5 | 2.02× faster |
| hypot | 3 elements | 244.1 | 120.6 | 2.02× faster |
| copy | 3 elements | 303.0 | 149.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,700.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,305.0 | 1,135.0 | 2.03× faster |
| bitwise or | 3 elements | 252.3 | 124.2 | 2.03× faster |
| integer mod | 3 elements, int64 | 238.9 | 117.5 | 2.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,995.0 | 14,260.0 | 2.03× faster |
| Output reuse: negative | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,900.0 | 2.03× faster |
| not equal | 3 elements | 259.3 | 127.4 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,908.3 | 1,919.0 | 2.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.0 | 3,600.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 273.8 | 134.1 | 2.04× faster |
| sin | 3 elements | 220.2 | 107.7 | 2.04× faster |
| fmin.different | 3 elements | 240.5 | 117.5 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| greater | 3 elements | 250.7 | 122.4 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 6,200.0 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 265.9 | 129.8 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,905.0 | 3,370.0 | 2.05× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 686.5 | 335.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,587.5 | 773.9 | 2.05× faster |
| integer minimum | 3 elements, int64 | 239.4 | 116.6 | 2.05× faster |
| squared length | 16,384 values, packed bool | 806.5 | 392.0 | 2.06× faster |
| integer operator.less equal | 3 elements, int64 | 267.4 | 129.9 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 272.0 | 132.0 | 2.06× faster |
| less | 3 elements | 260.5 | 126.3 | 2.06× faster |
| integer remainder | 3 elements, int64 | 240.3 | 116.4 | 2.06× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,456.0 | 705.0 | 2.07× faster |
| equal | 3 elements | 260.1 | 125.9 | 2.07× faster |
| tan | 3 elements | 218.8 | 105.9 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,820.0 | 880.0 | 2.07× faster |
| unique: return counts | 512 elements | 7,585.0 | 3,665.0 | 2.07× faster |
| sqrt | 3 elements | 211.0 | 101.9 | 2.07× faster |
| empty like | 1,024 elements | 232.0 | 112.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| bitwise not | 3 elements | 224.7 | 107.9 | 2.08× faster |
| integer operator.not equal | 3 elements, int64 | 269.9 | 129.6 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| integer absolute | 3 elements, int64 | 213.6 | 102.4 | 2.09× faster |
| integer negative | 3 elements, int64 | 212.7 | 101.9 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| invert | 3 elements | 214.4 | 102.3 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,250.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,250.0 | 2.10× faster |
| right shift | 3 elements | 252.3 | 120.2 | 2.10× faster |
| isscalar | 1,024 elements | 530.0 | 252.5 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| bitwise invert | 3 elements | 219.3 | 104.3 | 2.10× faster |
| isscalar | 3 elements | 532.5 | 253.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 700.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 850.0 | 2.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,945.1 | 15,070.0 | 2.12× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,263.5 | 1,066.5 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| column stack | 1,024 elements | 1,863.0 | 876.5 | 2.13× faster |
| greater equal | 3 elements | 260.3 | 121.6 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 6,900.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 5,400.0 | 2.15× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,104.5 | 979.5 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| cos | 3 elements | 227.1 | 105.6 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 6,900.0 | 2.16× faster |
| isclose | 128 × 128, strided int64, broadcast column | 47,144.6 | 21,761.6 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| sign | 3 elements | 219.9 | 101.4 | 2.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,645.0 | 15,050.0 | 2.17× faster |
| integer abs | 3 elements, int64 | 214.1 | 98.5 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 266.2 | 122.2 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 264.4 | 120.8 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 983.5 | 448.0 | 2.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 505.0 | 2.20× faster |
| where | 1,024 elements | 1,103.7 | 502.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 999.9 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 266.4 | 120.9 | 2.20× faster |
| operator.right shift | 3 elements | 271.6 | 123.1 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 281.2 | 127.4 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 278.8 | 125.8 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.4 | 120.6 | 2.22× faster |
| operator.xor | 3 elements | 268.2 | 120.9 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,550.0 | 1,600.0 | 2.22× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 532.0 | 239.5 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| negative | 3 elements | 230.5 | 103.7 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.1 | 120.8 | 2.23× faster |
| size | 1,024 elements | 200.5 | 90.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 271.3 | 121.6 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 262.6 | 117.0 | 2.24× faster |
| maximum | 3 elements | 248.9 | 110.8 | 2.25× faster |
| integer maximum | 3 elements, int64 | 251.4 | 111.9 | 2.25× faster |
| integer positive | 3 elements, int64 | 224.9 | 100.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| operator.floordiv | 3 elements | 277.4 | 123.0 | 2.26× faster |
| 3D vector absolute value | pre-existing rows | 216.5 | 95.9 | 2.26× faster |
| positive | 3 elements | 229.0 | 101.3 | 2.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,105.0 | 930.0 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| operator.left shift | 3 elements | 272.3 | 120.0 | 2.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,521.0 | 10,768.0 | 2.28× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,764.5 | 2,091.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,300.0 | 2.28× faster |
| result type | 1,024 elements | 169.8 | 74.4 | 2.28× faster |
| copysign | 3 elements | 252.5 | 110.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,200.0 | 2.29× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,968.0 | 3,913.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 880.0 | 2.30× faster |
| column stack | 3 elements | 1,232.0 | 536.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| size | 3 elements | 207.0 | 90.0 | 2.30× faster |
| arange | 3 elements | 272.1 | 118.3 | 2.30× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 844.5 | 366.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 204.5 | 88.5 | 2.31× faster |
| abs | 3 elements | 223.1 | 96.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,754.0 | 6,365.0 | 2.32× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 717.5 | 309.5 | 2.32× faster |
| result type | 3 elements | 169.1 | 72.9 | 2.32× faster |
| atleast 1d | 3 elements | 206.5 | 89.0 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 243.2 | 104.7 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| atleast 2d | 1,024 elements | 379.0 | 162.0 | 2.34× faster |
| integer operator.invert | 3 elements, int64 | 233.5 | 99.7 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,000.0 | 2.35× faster |
| vstack | 1,024 elements | 1,716.5 | 729.5 | 2.35× faster |
| copysign | 1,024 elements | 742.5 | 315.0 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,606.5 | 7,035.0 | 2.36× faster |
| amin | 1,024 elements | 1,025.5 | 434.2 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| amax | 1,024 elements | 1,063.7 | 448.9 | 2.37× faster |
| reshape | 1,024 elements | 508.5 | 214.5 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 979.5 | 412.5 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.5 | 1,600.0 | 2.38× faster |
| diag | 32 elements | 968.0 | 407.0 | 2.38× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,300.0 | 6,419.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 390.0 | 2.38× faster |
| absolute | 3 elements | 228.6 | 95.8 | 2.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 227.1 | 95.1 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,249.0 | 1,357.0 | 2.39× faster |
| minimum | 3 elements | 265.4 | 110.7 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,000.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,653.0 | 3,179.5 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 470.0 | 195.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 764.0 | 316.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.positive | 3 elements, int64 | 232.4 | 96.1 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,065.0 | 440.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,610.0 | 665.0 | 2.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 350.0 | 2.43× faster |
| frombuffer | 1,024 elements | 216.5 | 89.0 | 2.43× faster |
| Array method: max | 3 elements | 385.5 | 158.4 | 2.43× faster |
| atleast 2d | 3 elements | 391.0 | 160.5 | 2.44× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,845.0 | 3,220.0 | 2.44× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,793.0 | 4,018.5 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 320.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,157.5 | 3,756.5 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 705.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 449.1 | 183.8 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 650.0 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 236.1 | 96.3 | 2.45× faster |
| frombuffer | 3 elements | 217.0 | 88.5 | 2.45× faster |
| diag | 3 elements | 752.0 | 306.0 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 236.2 | 96.1 | 2.46× faster |
| vstack | 3 elements | 1,247.0 | 506.0 | 2.46× faster |
| unravel index | 3 elements | 545.5 | 221.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,333.5 | 940.5 | 2.48× faster |
| bincount | 3 elements | 249.5 | 100.5 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 463.8 | 186.6 | 2.49× faster |
| Array method: min | 3 elements | 384.3 | 154.6 | 2.49× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,494.0 | 5,802.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,950.0 | 2.51× faster |
| around.decimals | 3 elements | 1,606.5 | 641.0 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,579.9 | 1,420.0 | 2.52× faster |
| round.decimals | 3 elements | 1,610.5 | 638.5 | 2.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 760.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 450.0 | 2.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 690.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 5,100.0 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 247.4 | 97.0 | 2.55× faster |
| nanmax | 1,024 elements, finite/NaN | 1,939.0 | 759.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,370.0 | 535.5 | 2.56× faster |
| Array method: prod | 3 elements | 458.5 | 179.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,940.0 | 756.0 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,195.0 | 465.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 1,024 | 193.5 | 75.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,650.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,795.0 | 1,470.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 6,955.0 | 2,690.0 | 2.59× faster |
| full | 1,024 elements | 721.5 | 279.0 | 2.59× faster |
| nanmin | 1,024 elements, finite/NaN | 1,918.0 | 740.5 | 2.59× faster |
| eye | 2 × 2 | 739.5 | 285.5 | 2.59× faster |
| bool | scalar 3 | 194.5 | 75.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 999.9 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,250.0 | 2,400.0 | 2.60× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 960.0 | 2.60× faster |
| Output reuse: sum | 512 × 3, float64 | 4,715.0 | 1,810.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,095.0 | 1,570.0 | 2.61× faster |
| reshape | 3 elements | 505.0 | 193.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.0 | 830.0 | 2.63× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,500.0 | 2.64× faster |
| shape | 1,024 elements | 182.5 | 69.0 | 2.64× faster |
| clip | 1,024 elements | 1,629.5 | 615.9 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| divmod | 3 elements | 567.3 | 214.0 | 2.65× faster |
| eye | 32 × 32 | 1,052.5 | 396.0 | 2.66× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 500.0 | 2.66× faster |
| shape | 3 elements | 182.5 | 68.5 | 2.66× faster |
| interp.periodic | 1,024 elements | 24,843.0 | 9,321.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 720.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 450.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 899.9 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.0 | 6,380.0 | 2.67× faster |
| nonzero | 3 elements | 412.5 | 154.0 | 2.68× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,068.8 | 38,673.6 | 2.69× faster |
| Array method: any | 3 elements | 712.0 | 264.5 | 2.69× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,176.6 | 5,991.5 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,945.0 | 720.0 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 840.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 252.8 | 93.4 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,450.0 | 2.72× faster |
| transpose | 1 × 3 | 312.0 | 114.5 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.5 | 108.0 | 2.73× faster |
| array equal | 1,024 elements | 1,145.5 | 419.5 | 2.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 845.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| ones | 1,024 elements | 782.8 | 285.6 | 2.74× faster |
| 3D vector negation | pre-existing rows | 257.9 | 93.9 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| diagonal | 1 × 3 | 511.0 | 185.0 | 2.76× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| diagonal | 32 × 32 | 516.5 | 186.5 | 2.77× faster |
| all | 1,024 elements | 1,291.7 | 466.2 | 2.77× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 660.0 | 2.77× faster |
| stack | 1,024 elements | 1,776.9 | 640.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| transpose | 16 × 64 | 316.5 | 113.5 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| squared distance | 1,024 elements | 1,310.3 | 468.4 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 990.0 | 2.80× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 389.0 | 139.0 | 2.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 750.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 999.9 | 2.80× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,450.0 | 2.82× faster |
| count nonzero | 3 elements | 222.5 | 79.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| outer | 1,024 elements | 6,466.0 | 2,281.5 | 2.83× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,258.5 | 6,075.0 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,090.9 | 19,622.0 | 2.86× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,795.5 | 4,125.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| full like | 1,024 elements | 862.5 | 300.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 580.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 450.0 | 2.89× faster |
| flip | 3 elements | 347.0 | 120.0 | 2.89× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,716.0 | 4,047.0 | 2.89× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,056.5 | 1,055.0 | 2.90× faster |
| arange | 1,024 elements | 624.6 | 215.5 | 2.90× faster |
| random.randint | 1,024 elements | 8,802.5 | 3,036.0 | 2.90× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 390.0 | 134.5 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 999.9 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| array equiv | 3 elements | 1,127.5 | 387.0 | 2.91× faster |
| flip | 1,024 elements | 347.0 | 119.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,500.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 750.0 | 2.93× faster |
| identity | 2 × 2 | 1,125.0 | 383.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 490.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.5 | 2,400.0 | 2.96× faster |
| Arguments: interp period | 512 elements | 9,440.0 | 3,190.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 574.5 | 193.5 | 2.97× faster |
| rint | 3 elements | 340.0 | 114.5 | 2.97× faster |
| Output reuse: std | 512 × 3, float64 | 14,665.0 | 4,920.0 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 800.0 | 2.99× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 392.0 | 131.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,050.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 699.9 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,050.0 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 519.4 | 171.3 | 3.03× faster |
| intp | scalar 3 | 223.0 | 73.5 | 3.03× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,773.0 | 3,873.5 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.5 | 950.0 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,070.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 690.0 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 446.5 | 145.9 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,450.0 | 3.06× faster |
| intp | scalar 1,024 | 225.0 | 73.5 | 3.06× faster |
| int64 | scalar 1,024 | 223.5 | 73.0 | 3.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,450.0 | 800.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 413.0 | 134.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| squeeze | 1 × 3 | 233.5 | 76.0 | 3.07× faster |
| trace | 32 × 32 | 771.5 | 251.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,288.5 | 1,068.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 3 | 226.0 | 73.0 | 3.10× faster |
| fliplr | 3 elements | 274.0 | 88.5 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,684.5 | 542.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.5 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 133.5 | 3.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| array equal | 3 elements | 917.0 | 293.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,800.0 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,815.0 | 4,740.0 | 3.13× faster |
| Arguments: std correction | 512 × 3, float64 | 14,830.0 | 4,740.0 | 3.13× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 460.0 | 3.13× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,725.0 | 5,020.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| fliplr | 1,024 elements | 277.0 | 88.0 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| round | 1,024 elements | 846.0 | 267.6 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.3 | 158.8 | 3.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 377.5 | 119.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 665.0 | 3.17× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,049.0 | 645.5 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Array protocol: repr | 1,024 int64 elements | 17,696.5 | 5,549.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 635.0 | 3.21× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,207.0 | 4,105.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,585.0 | 490.0 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| ix  | 1,024 elements | 1,730.4 | 532.9 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| positive | 1,024 elements | 612.3 | 187.7 | 3.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 520.5 | 159.4 | 3.27× faster |
| squared length | 128 values, stepped bool | 220.5 | 67.5 | 3.27× faster |
| ix  | 3 elements | 1,647.2 | 503.4 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| diff | 1,024 elements | 1,784.0 | 544.0 | 3.28× faster |
| Output reuse: mean | 512 × 3, float64 | 5,925.0 | 1,805.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 527.1 | 160.3 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.5 | 160.3 | 3.29× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,600.0 | 790.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 300.0 | 3.30× faster |
| trace | 1 × 3 | 804.0 | 243.5 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.0 | 147.7 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.9 | 152.9 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 315.0 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,693.0 | 506.5 | 3.34× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 937.5 | 280.0 | 3.35× faster |
| matmul | 1,024 elements | 952.2 | 283.9 | 3.35× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,070.0 | 3.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.2 | 158.6 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| stack | 3 elements | 1,390.6 | 412.8 | 3.37× faster |
| around | 1,024 elements | 942.0 | 279.5 | 3.37× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.3 | 150.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| flatnonzero | 3 elements | 758.0 | 224.5 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 305.0 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.6 | 157.8 | 3.38× faster |
| identity | 32 × 32 | 1,396.0 | 412.5 | 3.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.5 | 1,800.0 | 3.39× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,170.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| broadcast arrays | 3 elements | 946.5 | 278.0 | 3.40× faster |
| diff | 3 elements | 1,465.0 | 430.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.3 | 150.6 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.7 | 148.8 | 3.41× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,435.9 | 12,131.5 | 3.42× faster |
| Array method: sum | 3 elements | 361.4 | 105.7 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,915.0 | 560.0 | 3.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 855.0 | 250.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 640.0 | 3.42× faster |
| Array method: any | 1,024 elements | 903.5 | 264.0 | 3.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 550.0 | 3.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.6 | 151.4 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| meshgrid | two 32-element vectors | 8,357.0 | 2,411.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 548.1 | 158.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| cumprod | 1,024 elements | 4,666.4 | 1,339.5 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,690.0 | 1,340.0 | 3.50× faster |
| moveaxis | 1 × 3 | 2,062.5 | 588.5 | 3.50× faster |
| moveaxis | 16 × 64 | 2,060.5 | 587.5 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 225.0 | 3.51× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,616.5 | 4,162.5 | 3.51× faster |
| matmul | 3 elements | 502.1 | 142.8 | 3.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,004.5 | 1,421.0 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 210.0 | 3.52× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,700.0 | 4,163.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| nonzero | 1,024 elements | 2,285.0 | 639.5 | 3.57× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 470.0 | 3.57× faster |
| random.rand | 3 elements | 458.5 | 128.0 | 3.58× faster |
| where | 3 elements | 501.9 | 140.1 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,550.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 899.9 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 850.0 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,975.0 | 2,470.0 | 3.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| count nonzero | 128 values, packed bool | 198.5 | 54.5 | 3.64× faster |
| ones like | 1,024 elements | 1,027.5 | 282.0 | 3.64× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 787.5 | 215.5 | 3.65× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 840.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 867.5 | 236.0 | 3.68× faster |
| 2D vector addition | existing row, tuple as right operand | 447.3 | 121.6 | 3.68× faster |
| integer divide | 3 elements, int64 | 514.8 | 139.9 | 3.68× faster |
| linspace: dtype=bool | 512 samples | 3,569.9 | 970.0 | 3.68× faster |
| integer true divide | 3 elements, int64 | 516.4 | 139.8 | 3.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,990.0 | 1,350.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,000.0 | 1,350.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 483.4 | 130.0 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 537.6 | 144.2 | 3.73× faster |
| squared length | 128 values, packed bool | 198.0 | 53.0 | 3.74× faster |
| distance | 1,024 elements | 1,812.2 | 483.6 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 569.2 | 151.7 | 3.75× faster |
| vecdot | 3 elements | 431.5 | 115.0 | 3.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.9 | 119.5 | 3.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,745.0 | 730.0 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 600.0 | 3.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 431.5 | 114.4 | 3.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.7 | 119.6 | 3.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.1 | 118.8 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,630.0 | 1,224.5 | 3.78× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 176,958.3 | 46,765.4 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,412.0 | 5,903.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| ravel multi index | 3 elements | 688.0 | 180.5 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.3 | 114.5 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,692.5 | 704.0 | 3.82× faster |
| hstack | 1,024 elements | 1,408.9 | 368.2 | 3.83× faster |
| operator.matmul | 1,024 elements | 869.5 | 227.0 | 3.83× faster |
| broadcast shapes | 1,024 elements | 906.0 | 236.0 | 3.84× faster |
| fromiter | 1,024 elements | 13,646.0 | 3,550.0 | 3.84× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,186.8 | 46,337.4 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| broadcast shapes | 3 elements | 912.5 | 236.5 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 456.8 | 117.6 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.5 | 113.1 | 3.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 571.0 | 146.4 | 3.90× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,573.5 | 3,223.5 | 3.90× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,504.5 | 5,765.0 | 3.90× faster |
| radians | 1,024 elements | 1,189.2 | 304.1 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.1 | 116.1 | 3.91× faster |
| 3D vector addition | existing row, tuple as left operand | 472.2 | 120.2 | 3.93× faster |
| rollaxis | 16 × 64 | 500.0 | 127.0 | 3.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.1 | 114.8 | 3.94× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 852.5 | 216.0 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 472.1 | 119.6 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,100.0 | 3.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,960.0 | 1,000.0 | 3.96× faster |
| integer operator.true divide | 3 elements, int64 | 542.7 | 137.0 | 3.96× faster |
| deg2rad | 1,024 elements | 1,205.1 | 304.0 | 3.96× faster |
| inner | 1,024 elements | 954.5 | 240.5 | 3.97× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,698.0 | 426.0 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.0 | 118.5 | 3.99× faster |
| rollaxis | 1 × 3 | 507.0 | 127.0 | 3.99× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,196.9 | 27,065.5 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 462.0 | 115.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,050.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.6 | 115.5 | 4.01× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,995.0 | 745.0 | 4.02× faster |
| Output reuse: var | 512 × 3, float64 | 14,159.9 | 3,510.0 | 4.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,200.0 | 4.04× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,182.4 | 15,365.5 | 4.05× faster |
| squared length | 1,024 elements | 870.4 | 215.0 | 4.05× faster |
| dot | 1,024 elements | 834.1 | 205.5 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 150.0 | 4.07× faster |
| expand dims | 1,024 elements | 1,185.0 | 291.0 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 479.1 | 117.4 | 4.08× faster |
| Array method: all | 3 elements | 616.3 | 151.0 | 4.08× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,310.5 | 3,003.5 | 4.10× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,479.0 | 1,092.5 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,329.0 | 4,222.5 | 4.10× faster |
| repeat | 1,024 elements | 1,877.5 | 456.0 | 4.12× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,160.0 | 4.14× faster |
| full | 3 elements | 480.5 | 116.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,650.0 | 1,600.0 | 4.16× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,985.0 | 1,680.0 | 4.16× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,170.0 | 1,000.0 | 4.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 1,020.0 | 4.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,149.9 | 3,595.0 | 4.21× faster |
| broadcast to | 1,024 elements | 1,633.0 | 387.5 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,985.5 | 3,308.0 | 4.23× faster |
| Arguments: var correction | 512 × 3, float64 | 14,270.0 | 3,375.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,395.5 | 5,284.1 | 4.24× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,120.0 | 4.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,231.6 | 6,181.5 | 4.24× faster |
| broadcast to | 3 elements | 1,644.5 | 387.5 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.1 | 670.0 | 4.27× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 52,800.9 | 12,346.0 | 4.28× faster |
| array split | 1,024 elements | 4,445.0 | 1,039.0 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,314.9 | 3,340.0 | 4.29× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,460.0 | 340.0 | 4.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 540.0 | 4.31× faster |
| full like | 3 elements | 608.5 | 140.5 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,515.0 | 810.0 | 4.34× faster |
| meshgrid | two 3-element vectors | 7,668.0 | 1,765.0 | 4.34× faster |
| 2D vector cross product | pre-existing rows | 330.4 | 75.9 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,855.0 | 655.0 | 4.36× faster |
| indices | 32 × 32 | 2,487.0 | 570.5 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,190.0 | 5,990.0 | 4.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 280.0 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 995.0 | 4.38× faster |
| split | 1,024 elements | 4,923.5 | 1,123.5 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| interp.unordered | 3 elements | 562.0 | 128.0 | 4.39× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,895.0 | 1,570.0 | 4.39× faster |
| interp | 3 elements | 566.0 | 128.5 | 4.40× faster |
| array split | 3 elements | 3,849.5 | 873.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,477.5 | 1,015.0 | 4.41× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 510.0 | 115.5 | 4.42× faster |
| expand dims | 3 elements | 1,257.0 | 284.5 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,159.0 | 2,972.0 | 4.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 1,170.0 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 550.0 | 4.45× faster |
| split | 3 elements | 4,360.0 | 972.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,567.4 | 10,099.0 | 4.51× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,684.0 | 370.5 | 4.55× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,500.0 | 550.0 | 4.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,600.0 | 6,260.1 | 4.57× faster |
| Array protocol: iter | 1,024 int64 elements | 22,578.0 | 4,940.4 | 4.57× faster |
| Output reuse: take | 512 × 3, float64 | 2,015.0 | 440.0 | 4.58× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,795.1 | 6,280.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,025.0 | 6,086.5 | 4.60× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,683.0 | 364.5 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| repeat | 3 elements | 643.0 | 139.0 | 4.63× faster |
| operator.matmul | 3 elements | 437.0 | 94.0 | 4.65× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 380.0 | 81.5 | 4.66× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,707.0 | 366.0 | 4.66× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 380.5 | 81.0 | 4.70× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,715.0 | 365.0 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,925.0 | 6,570.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,662.8 | 776.4 | 4.72× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,575.5 | 333.0 | 4.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,930.0 | 1,040.0 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 905.0 | 190.0 | 4.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,915.0 | 610.0 | 4.78× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,605.0 | 5,560.0 | 4.79× faster |
| 3D vector dot product | pre-existing rows | 373.7 | 78.0 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| unique: return index | 512 elements | 9,140.0 | 1,890.0 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| dot | 3 elements | 375.3 | 77.2 | 4.86× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 970.0 | 4.90× faster |
| take | 3 elements | 689.5 | 140.0 | 4.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,697.7 | 42,074.4 | 4.94× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,850.0 | 2,400.0 | 4.94× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,749.9 | 960.0 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| rad2deg | 1,024 elements | 1,244.7 | 250.6 | 4.97× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 340.0 | 4.97× faster |
| Array method: mean | 1,024 elements | 1,616.0 | 324.5 | 4.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,744.9 | 350.0 | 4.99× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,672.0 | 335.0 | 4.99× faster |
| 2D vector dot product | pre-existing rows | 367.7 | 73.6 | 5.00× faster |
| prod | 1,024 elements | 2,281.5 | 456.5 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 1,050.0 | 210.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| degrees | 1,024 elements | 1,248.6 | 249.1 | 5.01× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 220.0 | 5.05× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,761.0 | 348.5 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,769.9 | 350.0 | 5.06× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,124.0 | 6,508.5 | 5.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,825.0 | 5,055.0 | 5.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,120.0 | 5,300.0 | 5.12× faster |
| isneginf | 1,024 elements | 1,186.5 | 231.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 670.0 | 5.15× faster |
| Output reuse: amin | 512 × 3, float64 | 8,489.9 | 1,645.0 | 5.16× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,830.0 | 935.0 | 5.17× faster |
| inner | 3 elements | 489.0 | 94.5 | 5.17× faster |
| interp | 1,024 elements | 3,359.5 | 649.0 | 5.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,040.0 | 5,595.0 | 5.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,020.1 | 5,590.0 | 5.19× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,365.0 | 5,645.0 | 5.20× faster |
| cross | 1,024 × 3 | 16,376.6 | 3,139.3 | 5.22× faster |
| linalg.det | 32 × 32 | 6,216.1 | 1,188.5 | 5.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,720.0 | 5.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 490.0 | 5.23× faster |
| squared length | 3 elements | 389.7 | 74.4 | 5.24× faster |
| array | 1,024 elements | 18,892.4 | 3,588.8 | 5.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,390.1 | 5,010.0 | 5.27× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,255.1 | 5,550.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| determinant | 32 × 32 | 6,245.9 | 1,171.9 | 5.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,855.0 | 530.0 | 5.39× faster |
| diagflat | 32 elements | 2,558.0 | 472.5 | 5.41× faster |
| ptp | 3 elements | 1,400.0 | 258.0 | 5.43× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,190.0 | 5,010.0 | 5.43× faster |
| ravel multi index | 1,024 elements | 3,804.5 | 700.5 | 5.43× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,900.0 | 530.0 | 5.47× faster |
| 3D vector squared length | pre-existing rows | 386.3 | 70.4 | 5.49× faster |
| Array protocol: contains | 1,024 int64 elements | 1,183.1 | 215.2 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 792.5 | 143.5 | 5.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 280.0 | 5.54× faster |
| hstack | 3 elements | 918.8 | 165.4 | 5.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,317.5 | 5,085.5 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,555.0 | 6,369.0 | 5.58× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,672.7 | 36,811.4 | 5.61× faster |
| ones | 3 elements | 542.2 | 96.3 | 5.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 190.0 | 5.63× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,840.0 | 1,209.5 | 5.66× faster |
| Arguments: unique options | 512 elements | 16,655.0 | 2,920.0 | 5.70× faster |
| 2D vector squared length | pre-existing rows | 401.7 | 70.3 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,965.0 | 2,910.0 | 5.83× faster |
| Array method: mean | 3 elements | 1,433.0 | 245.5 | 5.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,996.5 | 1,187.0 | 5.89× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,904.9 | 1,840.0 | 5.93× faster |
| isclose | 1,024 elements | 10,565.0 | 1,782.0 | 5.93× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 320.0 | 5.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,075.0 | 180.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,700.0 | 1,780.0 | 6.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,679.9 | 1,775.0 | 6.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,085.0 | 180.0 | 6.03× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,805.5 | 4,085.5 | 6.07× faster |
| sum | 1,024 elements | 1,117.1 | 183.9 | 6.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,895.0 | 310.0 | 6.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 210.0 | 6.14× faster |
| diagflat | 3 elements | 2,334.5 | 378.5 | 6.17× faster |
| zeros like | 1,024 elements | 924.2 | 148.8 | 6.21× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 270.0 | 6.26× faster |
| around | 3 elements | 746.5 | 119.0 | 6.27× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,336.5 | 1,168.0 | 6.28× faster |
| argmax | 3 elements | 786.5 | 125.0 | 6.29× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,233.0 | 195.0 | 6.32× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 520.0 | 6.35× faster |
| linspace | 1,024 elements | 3,157.7 | 497.4 | 6.35× faster |
| random.uniform | 3 elements | 1,162.0 | 182.5 | 6.37× faster |
| argmin | 3 elements | 785.0 | 122.5 | 6.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| isposinf | 1,024 elements | 1,486.0 | 230.0 | 6.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 210.0 | 6.48× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 440.0 | 6.52× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,450.0 | 2,360.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| round | 3 elements | 669.6 | 99.0 | 6.76× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,123.5 | 166.0 | 6.77× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,020.0 | 150.0 | 6.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| outer | 3 elements | 1,156.0 | 168.0 | 6.88× faster |
| unique: return index | 8 elements | 2,965.0 | 430.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 484.0 | 70.0 | 6.91× faster |
| searchsorted | 3 elements | 654.0 | 94.5 | 6.92× faster |
| Arguments: interp period | 8 elements | 5,820.1 | 840.0 | 6.93× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 995.5 | 143.5 | 6.94× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 440.0 | 6.95× faster |
| linspace: retstep=True | 8 samples | 2,655.0 | 380.0 | 6.99× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 350.0 | 7.00× faster |
| fabs | 1,024 elements | 2,168.5 | 306.5 | 7.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,345.0 | 190.0 | 7.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,275.0 | 180.0 | 7.08× faster |
| zeros like | 3 elements | 668.9 | 94.0 | 7.12× faster |
| tile | 1,024 elements | 2,273.0 | 319.0 | 7.13× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,700.0 | 7.15× faster |
| argsort | 3 elements, non-monotonic | 942.0 | 131.5 | 7.16× faster |
| ones like | 3 elements | 833.5 | 116.0 | 7.19× faster |
| allclose | 1,024 elements | 11,890.0 | 1,653.5 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 190.0 | 7.42× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,369.0 | 184.0 | 7.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 410.0 | 7.49× faster |
| isneginf | 3 elements | 958.5 | 128.0 | 7.49× faster |
| any | 3 elements | 1,233.5 | 164.5 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 240.0 | 7.54× faster |
| cumsum | 3 elements | 1,046.0 | 138.5 | 7.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,749.5 | 227.5 | 7.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,085.0 | 1,830.0 | 7.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 900.0 | 7.72× faster |
| prod | 3 elements | 965.5 | 125.0 | 7.72× faster |
| cumprod | 3 elements | 944.3 | 120.0 | 7.87× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 240.0 | 7.88× faster |
| 3D vector squared distance | pre-existing rows | 606.9 | 76.5 | 7.93× faster |
| 2D vector squared distance | pre-existing rows | 608.4 | 76.6 | 7.94× faster |
| indices | 2 × 2 | 1,769.0 | 221.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,205.0 | 150.0 | 8.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.5 | 800.0 | 8.06× faster |
| squared distance | 3 elements | 614.3 | 76.0 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 850.0 | 8.24× faster |
| any | 1,024 elements | 1,380.5 | 165.0 | 8.37× faster |
| nansum | 1,024 elements, finite/NaN | 4,462.0 | 529.5 | 8.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 442.0 | 52.0 | 8.50× faster |
| isposinf | 3 elements | 1,042.5 | 122.5 | 8.51× faster |
| mean | 1,024 elements | 1,876.0 | 220.0 | 8.53× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 440.0 | 51.5 | 8.54× faster |
| amax | 3 elements | 956.4 | 111.0 | 8.62× faster |
| sum | 3 elements | 933.3 | 108.1 | 8.63× faster |
| linalg.norm | 3 elements | 742.3 | 85.8 | 8.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| interp.periodic | 3 elements | 5,694.5 | 650.5 | 8.75× faster |
| amin | 3 elements | 943.9 | 107.6 | 8.77× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,506.5 | 170.5 | 8.84× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 545.0 | 8.95× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,200.0 | 133.5 | 8.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| roll | 1,024 elements | 4,580.0 | 507.5 | 9.02× faster |
| std | 1,024 elements | 6,823.0 | 754.5 | 9.04× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,825.0 | 200.0 | 9.12× faster |
| clip | 3 elements | 1,334.2 | 145.3 | 9.18× faster |
| 2D vector length (norm) | pre-existing rows | 775.5 | 83.2 | 9.32× faster |
| 3D vector length (norm) | pre-existing rows | 745.6 | 79.3 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 260.0 | 9.46× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 1,710.0 | 9.47× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,654.0 | 174.5 | 9.48× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,475.0 | 260.0 | 9.52× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,885.0 | 616.5 | 9.55× faster |
| distance | 3 elements | 1,039.9 | 108.4 | 9.59× faster |
| var | 1,024 elements | 6,394.5 | 663.5 | 9.64× faster |
| interp.unordered | 1,024 elements | 45,667.9 | 4,734.5 | 9.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,865.0 | 900.0 | 9.85× faster |
| Output reuse: mean | 8 × 3, float64 | 2,370.0 | 240.0 | 9.88× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,685.0 | 170.0 | 9.91× faster |
| 2D vector distance | pre-existing rows | 1,035.0 | 102.7 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 600.0 | 10.08× faster |
| all | 3 elements | 1,125.1 | 111.2 | 10.12× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,374.0 | 133.5 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,025.0 | 480.0 | 10.47× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,725.0 | 1,872.0 | 10.54× faster |
| 3D vector distance | pre-existing rows | 1,091.1 | 102.9 | 10.60× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,446.5 | 230.0 | 10.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,661.5 | 153.5 | 10.82× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,749.5 | 159.5 | 10.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| determinant | 3 × 3 | 1,499.1 | 132.4 | 11.32× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,839.0 | 1,659.5 | 11.35× faster |
| linalg.det | 3 × 3 | 1,501.4 | 131.9 | 11.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,684.5 | 146.0 | 11.54× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 475.0 | 11.58× faster |
| random.randint | 3 elements | 2,763.5 | 238.5 | 11.59× faster |
| Output reuse: var | 8 × 3, float64 | 5,245.0 | 450.0 | 11.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 230.0 | 11.87× faster |
| unique: axis=0, return counts | 512 × 2 | 137,389.8 | 11,159.9 | 12.31× faster |
| normalize | 3 elements | 1,152.2 | 92.3 | 12.48× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 111,620.9 | 8,902.0 | 12.54× faster |
| 3D vector normalization | pre-existing rows | 1,159.0 | 92.4 | 12.54× faster |
| 2D vector normalization | pre-existing rows | 1,169.2 | 92.9 | 12.59× faster |
| linspace | 3 elements | 2,560.0 | 201.5 | 12.70× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,915.0 | 1,005.0 | 12.85× faster |
| argwhere | 3 elements | 1,536.7 | 118.3 | 12.99× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,964.5 | 148.5 | 13.23× faster |
| unique: axis=0, return index | 512 × 2 | 142,720.2 | 10,745.0 | 13.28× faster |
| roll | 3 elements | 4,392.5 | 329.0 | 13.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,149.8 | 11,300.0 | 13.38× faster |
| Arguments: unique equal nan | 8 elements | 4,975.1 | 370.0 | 13.45× faster |
| unique: return counts | 8 elements | 5,340.0 | 390.0 | 13.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,600.0 | 549.9 | 13.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,860.0 | 560.0 | 14.04× faster |
| sum | 128 values, packed bool | 1,322.5 | 94.0 | 14.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,370.0 | 380.0 | 14.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,004.8 | 13,440.0 | 14.29× faster |
| tile | 3 elements | 1,973.5 | 137.5 | 14.35× faster |
| Arguments: var correction | 8 × 3, float64 | 5,340.0 | 370.0 | 14.43× faster |
| Arguments: unique options | 8 elements | 8,820.0 | 590.0 | 14.95× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,447.5 | 821.0 | 15.16× faster |
| Array protocol: contains | 3 int64 elements | 1,004.7 | 66.1 | 15.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,845.0 | 580.0 | 15.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 370.0 | 15.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 360.0 | 15.61× faster |
| nanmax | 3 elements, finite/NaN | 1,663.5 | 104.5 | 15.92× faster |
| nanmin | 3 elements, finite/NaN | 1,681.5 | 104.5 | 16.09× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,330.0 | 330.0 | 16.15× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 340.0 | 16.44× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,330.0 | 672.0 | 16.86× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,853.5 | 164.5 | 17.35× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,709.5 | 203.5 | 18.23× faster |
| sum | 16,384 values, packed bool | 8,003.0 | 421.0 | 19.01× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,731.5 | 187.0 | 19.95× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,418.5 | 557.0 | 20.50× faster |
| nansum | 3 elements, finite/NaN | 2,385.5 | 108.0 | 22.09× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,658.1 | 948.5 | 23.89× faster |
| unique | 3 elements | 5,000.0 | 195.9 | 25.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,315.1 | 630.0 | 30.66× faster |
| unique: axis=0, return index | 8 × 2 | 16,125.0 | 500.0 | 32.25× faster |
| isclose | 3 elements | 8,502.5 | 262.5 | 32.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,014.9 | 685.0 | 33.60× faster |
| std | 3 elements | 5,470.5 | 160.5 | 34.08× faster |
| unique: axis=0, return counts | 8 × 2 | 18,120.0 | 515.0 | 35.18× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 74,821.4 | 2,079.5 | 35.98× faster |
| var | 3 elements | 5,109.0 | 119.0 | 42.93× faster |
| allclose | 3 elements | 9,625.5 | 145.5 | 66.15× faster |
| 3D vector cross product | pre-existing rows | 10,909.0 | 96.0 | 113.64× faster |
| Array protocol: repr | 3 int64 elements | 13,370.0 | 111.2 | 120.23× faster |
| cross | 3 elements | 11,561.5 | 96.0 | 120.43× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,449.1 | 170.5 | 125.80× faster |
| coplanar | 4 points | 13,775.5 | 50.0 | 275.51× faster |
| coplanar | 1,024 points | 710,717.0 | 973.5 | 730.06× faster |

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
