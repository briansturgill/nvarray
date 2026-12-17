# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:58 MST on **fluffy**

**4346 benchmark measurements** · **2173 NumPy comparisons**

nvarray faster than NumPy: **2128/2173**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.87× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,441.0 | 49,351.2 | 3.97× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,884.9 | 35,304.6 | 2.97× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,966.4 | 29,793.2 | 2.72× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,781.8 | 35,433.6 | 2.40× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,512.3 | 33,384.1 | 2.30× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 346.5 | 601.5 | 1.74× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,973.9 | 7,484.4 | 1.50× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,063.4 | 7,471.9 | 1.48× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,071.9 | 7,459.4 | 1.47× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 406.0 | 584.5 | 1.44× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 396.5 | 568.0 | 1.43× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 404.5 | 550.5 | 1.36× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,664.0 | 11,712.5 | 1.35× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 323.5 | 414.0 | 1.28× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,747.4 | 14,964.3 | 1.27× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 334.0 | 416.5 | 1.25× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 331.5 | 413.0 | 1.25× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 329.5 | 403.5 | 1.22× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 327.5 | 400.5 | 1.22× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 333.0 | 401.0 | 1.20× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,254.6 | 25,413.6 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 476.0 | 557.0 | 1.17× slower |
| fmax **NumPy wins** | 1,024 elements | 510.0 | 588.5 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,012.4 | 12,592.9 | 1.14× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,442.1 | 17,583.1 | 1.14× slower |
| fmin **NumPy wins** | 1,024 elements | 524.0 | 592.0 | 1.13× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,557.8 | 16,088.3 | 1.11× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,704.5 | 11,774.5 | 1.10× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,718.0 | 6,240.0 | 1.09× slower |
| arctan **NumPy wins** | 1,024 elements | 3,469.0 | 3,766.5 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 69.0 | 1.05× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 15,436.8 | 16,029.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 6,337.0 | 6,508.5 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,659.5 | 5,810.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 67.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,758.5 | 5,849.0 | 1.02× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 6,398.5 | 6,462.5 | 1.01× slower |
| argmax **NumPy wins** | 1,024 elements | 1,051.0 | 1,060.5 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,636.0 | 8,671.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.6 | 1.00× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,740.5 | 5,750.5 | 1.00× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,634.5 | 8,643.0 | 1.00× slower |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,399.0 | 9,399.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 56.2 | 56.1 | 1.00× faster |
| log10 | 1,024 elements | 5,276.5 | 5,263.5 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,499.0 | 15,399.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,791.5 | 5,749.0 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,685.0 | 8,620.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,099.0 | 15,899.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,799.0 | 21,499.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,199.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,099.0 | 18,798.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,099.0 | 11,900.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,099.0 | 11,899.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,099.0 | 10,899.0 | 1.02× faster |
| minimum | 1,024 elements | 465.8 | 457.2 | 1.02× faster |
| Array method: min | 1,024 elements | 455.0 | 446.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,399.0 | 19,998.5 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,399.0 | 16,049.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 7,800.0 | 1.02× faster |
| Array method: max | 1,024 elements | 455.0 | 444.7 | 1.02× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,230.5 | 1,202.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,381.5 | 8,180.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,248.5 | 21,698.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,099.0 | 15,699.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 7,520.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,894.5 | 6,706.0 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,749.0 | 12,399.5 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 5,970.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 6,580.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.1 | 10,690.0 | 1.03× faster |
| sinh | 1,024 elements | 6,440.5 | 6,241.5 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,799.0 | 12,399.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,599.0 | 9,299.0 | 1.03× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,351.5 | 6,152.0 | 1.03× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,627.0 | 8,355.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,499.5 | 9,200.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,399.0 | 11,999.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,299.0 | 11,899.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 5,615.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 9,699.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,599.0 | 13,099.0 | 1.04× faster |
| Array method: tolist | 3 elements | 134.6 | 129.6 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,372.5 | 6,129.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,749.5 | 11,299.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,299.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 210.3 | 201.6 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,406.0 | 6,135.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,736.5 | 8,362.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,399.0 | 10,900.0 | 1.05× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,717.5 | 8,315.5 | 1.05× faster |
| maximum | 1,024 elements | 459.1 | 437.3 | 1.05× faster |
| expm1 | 1,024 elements | 3,872.0 | 3,687.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,337.3 | 15,554.8 | 1.05× faster |
| arcsin | 1,024 elements | 4,129.5 | 3,931.5 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,761.5 | 8,321.5 | 1.05× faster |
| sin | 1,024 elements | 3,951.5 | 3,752.5 | 1.05× faster |
| log1p | 1,024 elements | 5,057.5 | 4,796.5 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 5,800.0 | 1.06× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 5,850.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,099.0 | 11,399.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,199.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,699.0 | 10,999.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,857.1 | 80,236.1 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,364.5 | 67,526.0 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.1 | 10,330.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 9,565.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,899.5 | 2,700.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,680.0 | 6,178.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 6,040.1 | 1.08× faster |
| cos | 1,024 elements | 4,411.2 | 4,073.2 | 1.08× faster |
| arccos | 1,024 elements | 4,507.9 | 4,160.1 | 1.08× faster |
| tan | 1,024 elements | 4,417.1 | 4,067.0 | 1.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 800.0 | 1.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 800.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,399.0 | 11,399.0 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.1 | 4,800.0 | 1.09× faster |
| sin out | 512 elements | 2,249.9 | 2,059.8 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,199.5 | 8,399.0 | 1.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,499.0 | 11,399.5 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,749.5 | 8,800.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,075.0 | 64,140.0 | 1.11× faster |
| divide | 1,024 elements | 487.1 | 439.1 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.3 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,600.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,999.0 | 8,900.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,083.5 | 51,363.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,899.0 | 8,700.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,899.0 | 8,699.5 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 1,860.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 699.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 193.0 | 168.5 | 1.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,783.1 | 16,333.1 | 1.15× faster |
| true divide | 1,024 elements | 479.0 | 416.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,999.0 | 2,599.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.5 | 200.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,899.5 | 2,500.0 | 1.16× faster |
| pow | 1,024 elements | 7,173.7 | 6,180.8 | 1.16× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 715.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,699.0 | 1.16× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,645.8 | 81,202.8 | 1.17× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,966.9 | 4,259.5 | 1.17× faster |
| power | 1,024 elements | 6,818.1 | 5,846.8 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| bincount | 1,024 elements | 1,249.5 | 1,069.5 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.1 | 8,660.1 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,699.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,099.0 | 8,599.0 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 9,099.0 | 1.18× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,478.0 | 2,951.0 | 1.18× faster |
| logical and | 1,024 elements | 751.1 | 637.1 | 1.18× faster |
| Array method: transpose | 3 elements | 204.0 | 173.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 266.1 | 225.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 167.8 | 141.4 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.0 | 6,120.0 | 1.19× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,922.5 | 4,118.0 | 1.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,299.0 | 8,600.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,199.5 | 1,000.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,999.5 | 2,500.0 | 1.20× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,496.0 | 11,247.0 | 1.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,171.5 | 38,245.6 | 1.21× faster |
| Output reuse: square | 512 × 3, float64 | 495.0 | 410.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 4,600.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 410.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,799.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 649.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,999.0 | 4,049.5 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,300.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,099.0 | 8,949.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,499.5 | 1.24× faster |
| log2 | 1,024 elements | 3,674.0 | 2,939.5 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 4,440.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,299.0 | 8,999.0 | 1.26× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,312.4 | 6,592.9 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,099.0 | 8,799.5 | 1.26× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.5 | 116.0 | 1.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,658.4 | 20,208.7 | 1.27× faster |
| ptp | 1,024 elements | 1,605.5 | 1,261.5 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,688.3 | 20,178.7 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,435.9 | 1,126.5 | 1.27× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,088.3 | 21,218.6 | 1.28× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,846.5 | 3,794.0 | 1.28× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,168.2 | 21,263.6 | 1.28× faster |
| Output reuse: negative | 512 × 3, float64 | 525.0 | 410.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| Array method: ravel | 3 elements | 116.5 | 90.8 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 770.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,149.5 | 2,449.5 | 1.29× faster |
| sqrt out | 512 elements | 470.0 | 365.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,349.5 | 2,600.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,799.5 | 7,599.0 | 1.29× faster |
| log | 1,024 elements | 3,677.5 | 2,851.5 | 1.29× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,858.5 | 3,750.5 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 385.0 | 1.30× faster |
| sqrt | 1,024 elements | 576.2 | 441.5 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,449.5 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,793.3 | 21,233.6 | 1.31× faster |
| unique | 1,024 elements | 8,174.1 | 6,215.0 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,600.0 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.5 | 2,050.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,500.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 113.9 | 86.1 | 1.32× faster |
| ceil | 1,024 elements | 368.4 | 277.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,199.0 | 3,899.0 | 1.33× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,706.5 | 3,529.0 | 1.33× faster |
| hypot | 1,024 elements | 4,191.8 | 3,139.2 | 1.34× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 326,597.1 | 244,555.3 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.1 | 1,055.0 | 1.34× faster |
| right shift | 1,024 elements | 571.3 | 427.3 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 367.5 | 274.4 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,349.5 | 2,500.0 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,299.9 | 970.0 | 1.34× faster |
| random.rand | 1,024 elements | 3,874.5 | 2,891.0 | 1.34× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 340.0 | 1.35× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 353.5 | 260.5 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,899.5 | 1.36× faster |
| zeros | 1,024 elements | 213.0 | 156.0 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,089.1 | 9,574.4 | 1.37× faster |
| Output reuse: exp | 512 × 3, float64 | 4,865.0 | 3,550.1 | 1.37× faster |
| Column-major output: add | 16 × 8, float64, transposed | 356.5 | 260.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,203.1 | 21,238.7 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.0 | 940.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,183.0 | 857.4 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,899.5 | 2,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,231.5 | 1,612.5 | 1.38× faster |
| isnan | 1,024 elements | 391.0 | 282.5 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 410.0 | 1.39× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 358.0 | 257.5 | 1.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,433.2 | 20,333.7 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 499.9 | 1.40× faster |
| exp | 1,024 elements | 3,186.5 | 2,275.0 | 1.40× faster |
| operator.right shift | 1,024 elements | 602.3 | 430.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,949.5 | 2,100.0 | 1.40× faster |
| logical xor | 1,024 elements | 854.1 | 608.1 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,304.2 | 9,464.4 | 1.41× faster |
| isfinite | 1,024 elements | 382.5 | 272.0 | 1.41× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,115.0 | 1,500.5 | 1.41× faster |
| Output reuse: clip | 512 × 3, float64 | 1,805.0 | 1,280.0 | 1.41× faster |
| floor | 1,024 elements | 378.5 | 268.1 | 1.41× faster |
| isinf | 1,024 elements | 386.5 | 273.5 | 1.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,523.2 | 20,183.7 | 1.41× faster |
| count nonzero | 1,024 elements | 512.5 | 362.5 | 1.41× faster |
| square | 1,024 elements | 418.0 | 295.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,099.5 | 7,800.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,999.5 | 2,100.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,149.5 | 7,800.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,691.0 | 1,881.8 | 1.43× faster |
| abs | 1,024 elements | 372.1 | 260.0 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 345.0 | 241.0 | 1.43× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,387.5 | 7,247.0 | 1.43× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 447,794.5 | 311,652.5 | 1.44× faster |
| Array method: reshape | 3 elements | 176.7 | 122.8 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 7,500.0 | 1.44× faster |
| absolute | 1,024 elements | 402.8 | 279.7 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,299.0 | 900.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 351.0 | 243.0 | 1.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,034.9 | 714.9 | 1.45× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,900.0 | 1.45× faster |
| nvarray | 3 elements | 133.0 | 91.8 | 1.45× faster |
| random.seed | seed value | 1,379.5 | 951.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,949.0 | 7,549.5 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,764.1 | 9,489.4 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,480.0 | 5,150.0 | 1.45× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.5 | 253.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 480.0 | 1.46× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 490.5 | 336.0 | 1.46× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 349.0 | 239.0 | 1.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 351.5 | 239.5 | 1.47× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 749.5 | 1.47× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,975.0 | 5,426.5 | 1.47× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 380.0 | 258.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| Column-major output: less | 16 × 8, float64, transposed | 353.0 | 240.0 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 530.0 | 1.47× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,270.5 | 4,939.0 | 1.47× faster |
| Column-major output: add | 16 × 8, int64, transposed | 357.5 | 242.0 | 1.48× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 670.0 | 1.48× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 355.5 | 240.0 | 1.48× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,630.5 | 1,100.0 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| trunc | 1,024 elements | 449.0 | 302.5 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,206.6 | 812.5 | 1.49× faster |
| empty | 1,024 elements | 149.4 | 100.6 | 1.49× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 680.0 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 381.5 | 256.8 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,349.5 | 1.49× faster |
| negative | 1,024 elements | 398.8 | 267.7 | 1.49× faster |
| divmod | 1,024 elements | 5,252.3 | 3,522.9 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,829.6 | 3,909.7 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.1 | 2,400.1 | 1.49× faster |
| nvarray | 1,024 elements | 203.7 | 136.5 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 899.9 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 799.5 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 599.5 | 1.50× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 363.5 | 241.5 | 1.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,010.0 | 3,320.0 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 530.0 | 1.51× faster |
| rint | 1,024 elements | 421.5 | 279.0 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| empty | 3 elements | 123.9 | 81.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,499.0 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,965.5 | 3,264.5 | 1.52× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,870.0 | 1,885.0 | 1.52× faster |
| float64 | scalar 1,024 | 129.5 | 85.0 | 1.52× faster |
| integer greater equal | 1,024 elements, int64 | 400.5 | 262.5 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,829.7 | 3,819.8 | 1.53× faster |
| float64 | scalar 3 | 130.5 | 85.5 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 795.0 | 520.0 | 1.53× faster |
| add | 1,024 elements | 433.0 | 282.9 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,599.0 | 2,350.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 1,908.9 | 1,245.8 | 1.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,119.9 | 730.0 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,129.6 | 9,861.0 | 1.53× faster |
| zeros | 3 elements | 134.9 | 87.9 | 1.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 560.0 | 1.54× faster |
| logical not | 1,024 elements | 672.9 | 438.1 | 1.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 224.5 | 146.1 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,625.2 | 1,054.3 | 1.54× faster |
| sign | 1,024 elements | 735.5 | 476.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,899.5 | 7,699.0 | 1.55× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 372,191.2 | 240,704.3 | 1.55× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 374.0 | 241.5 | 1.55× faster |
| integer remainder | 1,024 elements, int64 | 1,628.2 | 1,051.3 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,730.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,380.0 | 1,530.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,635.8 | 1,050.9 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,649.5 | 1,700.0 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 545.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,269.5 | 4,014.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,200.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,599.0 | 7,399.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,599.5 | 7,399.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,999.0 | 7,649.5 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 393.7 | 250.9 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.5 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 699.5 | 1.57× faster |
| multiply | 1,024 elements | 448.4 | 284.9 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 397.4 | 251.8 | 1.58× faster |
| subtract | 1,024 elements | 446.5 | 282.8 | 1.58× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.0 | 570.0 | 1.58× faster |
| remainder | 1,024 elements | 4,858.6 | 3,073.9 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,549.9 | 979.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,149.5 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 949.5 | 600.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 949.5 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 396.7 | 250.0 | 1.59× faster |
| array | 3 elements | 217.5 | 136.8 | 1.59× faster |
| iterable | 3 elements | 110.5 | 69.5 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 4,450.0 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 458.4 | 287.7 | 1.59× faster |
| equal | 1,024 elements | 399.8 | 250.8 | 1.59× faster |
| invert | 1,024 elements | 446.7 | 279.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 110.5 | 69.0 | 1.60× faster |
| integer add | 1,024 elements, int64 | 461.2 | 287.8 | 1.60× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 483,882.6 | 301,393.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| integer less | 1,024 elements, int64 | 402.0 | 249.9 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,899.0 | 6,149.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,499.0 | 5,900.0 | 1.61× faster |
| less equal | 1,024 elements | 404.6 | 251.3 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 490.0 | 1.61× faster |
| pow | 3 elements | 256.2 | 158.9 | 1.61× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 861.5 | 533.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,350.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 235.0 | 1.62× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 834.0 | 515.5 | 1.62× faster |
| floor divide | 1,024 elements | 4,856.9 | 3,001.1 | 1.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,510.0 | 4,640.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,549.5 | 5,900.0 | 1.62× faster |
| greater equal | 1,024 elements | 425.1 | 262.4 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| random.uniform | 1,024 elements | 4,833.5 | 2,974.0 | 1.63× faster |
| Array method: astype | 1,024 elements | 454.8 | 279.6 | 1.63× faster |
| round.decimals | 1,024 elements | 2,206.0 | 1,355.5 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 420.0 | 258.0 | 1.63× faster |
| integer divmod | 1,024 elements, int64 | 2,009.4 | 1,234.1 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,999.0 | 6,749.5 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| greater | 1,024 elements | 406.5 | 248.8 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,199.5 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,207.0 | 1,345.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,999.5 | 6,699.0 | 1.64× faster |
| bitwise or | 1,024 elements | 498.2 | 303.3 | 1.64× faster |
| integer abs | 1,024 elements, int64 | 449.2 | 273.2 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,299.9 | 790.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,550.0 | 2,149.5 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,410.1 | 299,312.2 | 1.66× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,225.0 | 740.0 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 503.5 | 304.0 | 1.66× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 320.0 | 1.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,800.5 | 3,500.0 | 1.66× faster |
| Array method: all | 1,024 elements | 792.2 | 477.9 | 1.66× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| bitwise not | 1,024 elements | 445.2 | 268.3 | 1.66× faster |
| mod | 3 elements | 249.6 | 150.4 | 1.66× faster |
| deg2rad | 3 elements | 221.8 | 133.5 | 1.66× faster |
| power | 3 elements | 256.9 | 154.4 | 1.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 413.8 | 248.3 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,749.5 | 6,449.5 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.5 | 1,800.0 | 1.67× faster |
| multiply | 3 elements | 242.9 | 145.7 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 599.5 | 1.67× faster |
| subtract | 3 elements | 241.1 | 144.5 | 1.67× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,850.0 | 2,300.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,149.5 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 605.5 | 360.9 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 417.6 | 248.9 | 1.68× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 416.8 | 248.2 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| left shift | 1,024 elements | 525.1 | 312.0 | 1.68× faster |
| add | 3 elements | 243.3 | 144.4 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 730.0 | 1.68× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,756.9 | 6,968.4 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,799.0 | 6,400.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,699.5 | 1,599.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,899.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.1 | 248.3 | 1.69× faster |
| less | 1,024 elements | 426.1 | 251.8 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,949.5 | 1.69× faster |
| mod | 1,024 elements | 5,107.0 | 3,016.2 | 1.69× faster |
| Array method: copy | 1,024 elements | 332.6 | 195.5 | 1.70× faster |
| bitwise invert | 1,024 elements | 445.2 | 261.5 | 1.70× faster |
| fabs | 3 elements | 236.0 | 138.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,749.5 | 2,200.0 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,419.6 | 13,129.4 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 310.0 | 1.71× faster |
| sin out | 8 elements | 325.0 | 190.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 485.2 | 283.6 | 1.71× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,026.5 | 3,521.0 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,458.0 | 2,019.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 699.9 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| vecdot | 1,024 elements | 893.0 | 518.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,590.9 | 1,501.5 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| operator.xor | 1,024 elements | 480.9 | 278.4 | 1.73× faster |
| bitwise xor | 1,024 elements | 511.8 | 296.2 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 652.4 | 376.2 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 448.0 | 258.2 | 1.74× faster |
| Output reuse: logical not | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| radians | 3 elements | 224.3 | 129.2 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Array method: flatten | 1,024 elements | 323.7 | 186.3 | 1.74× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 305.0 | 1.74× faster |
| operator.left shift | 1,024 elements | 529.9 | 304.5 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,199.0 | 7,000.0 | 1.74× faster |
| remainder | 3 elements | 250.3 | 143.4 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| take | 1,024 elements | 1,364.5 | 778.5 | 1.75× faster |
| fmax | 3 elements | 279.5 | 159.0 | 1.76× faster |
| bitwise and | 1,024 elements | 495.0 | 281.3 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Array method: copy | 3 elements | 169.2 | 96.1 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,099.5 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 463.8 | 262.1 | 1.77× faster |
| trunc | 3 elements | 251.5 | 142.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.7 | 151.0 | 1.77× faster |
| signbit | 1,024 elements | 364.5 | 205.5 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| not equal | 1,024 elements | 442.1 | 248.8 | 1.78× faster |
| 3D vector addition | pre-existing rows | 265.3 | 148.9 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,499.5 | 1,400.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Array method: flatten | 3 elements | 173.0 | 96.7 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,640.7 | 13,749.4 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 479.3 | 267.1 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 1,885.0 | 1,050.0 | 1.80× faster |
| divide | 3 elements | 240.8 | 134.1 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.1 | 277.6 | 1.80× faster |
| signbit | 3 elements | 232.0 | 129.0 | 1.80× faster |
| fmin | 3 elements | 291.5 | 162.0 | 1.80× faster |
| in-place floor divide | 3 elements | 899.9 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 503.6 | 279.4 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| sinh | 3 elements | 248.5 | 137.5 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 470.0 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,899.5 | 1,050.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,184.0 | 2,311.4 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| concatenate | 1,024 elements | 728.5 | 401.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 549.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 549.5 | 1.82× faster |
| integer operator.invert | 1,024 elements, int64 | 490.9 | 269.7 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,199.0 | 6,700.0 | 1.82× faster |
| empty like | 3 elements | 204.0 | 112.0 | 1.82× faster |
| concatenate | 3 elements | 385.5 | 211.5 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| square | 3 elements | 242.5 | 132.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.5 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 599.5 | 1.83× faster |
| integer not equal | 1,024 elements, int64 | 459.7 | 250.5 | 1.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,009.8 | 1,094.9 | 1.84× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,005.5 | 25,552.7 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| isinf | 3 elements | 243.5 | 132.0 | 1.84× faster |
| arcsinh | 3 elements | 255.5 | 138.5 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 1,212.1 | 657.0 | 1.84× faster |
| isfinite | 3 elements | 244.5 | 132.5 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 427.6 | 231.7 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,899.0 | 6,400.0 | 1.86× faster |
| integer multiply | 3 elements, int64 | 240.1 | 128.8 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 1,360.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,049.5 | 2,700.0 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.2 | 143.4 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 310.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 98.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,399.0 | 5,550.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,499.0 | 5,600.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 1,024 elements | 159.5 | 85.0 | 1.88× faster |
| logical or | 1,024 elements | 777.0 | 413.8 | 1.88× faster |
| logical or | 3 elements | 244.5 | 129.9 | 1.88× faster |
| rad2deg | 3 elements | 215.0 | 114.0 | 1.89× faster |
| degrees | 3 elements | 220.1 | 116.7 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| log1p | 3 elements | 244.0 | 129.0 | 1.89× faster |
| log10 | 3 elements | 245.0 | 129.5 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,649.5 | 1,400.0 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 437.6 | 231.2 | 1.89× faster |
| integer add | 3 elements, int64 | 241.6 | 127.6 | 1.89× faster |
| ndim | 3 elements | 160.0 | 84.5 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,999.0 | 5,800.0 | 1.90× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,669.5 | 25,626.2 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 205.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 3,099.0 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 265.6 | 139.5 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 265.2 | 139.1 | 1.91× faster |
| arcsin | 3 elements | 241.5 | 126.5 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,149.5 | 5,300.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 266.1 | 138.9 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.5 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.5 | 600.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 189.0 | 98.5 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,249.5 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,499.5 | 1,299.5 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,499.5 | 3,899.0 | 1.92× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,123.5 | 4,222.5 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,199.0 | 5,300.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 121.0 | 1.93× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,063.0 | 2,628.5 | 1.93× faster |
| floor divide | 3 elements | 250.1 | 129.8 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,201.0 | 623.3 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 700.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 3,200.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer subtract | 3 elements, int64 | 239.1 | 123.4 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 165.0 | 1.94× faster |
| isnan | 3 elements | 243.5 | 125.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,299.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| expm1 | 3 elements | 247.0 | 127.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,484.1 | 761.7 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| true divide | 3 elements | 247.4 | 126.8 | 1.95× faster |
| arctan2 | 3 elements | 258.1 | 131.8 | 1.96× faster |
| exp | 3 elements | 240.0 | 122.5 | 1.96× faster |
| arctan | 3 elements | 242.0 | 123.5 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,549.5 | 1,300.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,658.1 | 15,079.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,199.4 | 609.4 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| fromiter | 3 elements | 488.5 | 248.0 | 1.97× faster |
| log | 3 elements | 242.5 | 123.0 | 1.97× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 815.5 | 413.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,199.5 | 5,649.5 | 1.98× faster |
| Array method: astype | 3 elements | 228.9 | 115.4 | 1.98× faster |
| integer divmod | 3 elements, int64 | 542.9 | 273.2 | 1.99× faster |
| log2 | 3 elements | 243.0 | 122.0 | 1.99× faster |
| fmin.different | 3 elements | 254.0 | 127.5 | 1.99× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,198.0 | 15,144.0 | 1.99× faster |
| logical xor | 3 elements | 244.2 | 122.3 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.5 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 325.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,699.5 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,799.5 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,299.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 549.5 | 2.00× faster |
| floor | 3 elements | 216.4 | 108.0 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,235.8 | 615.7 | 2.01× faster |
| unique: return counts | 512 elements | 7,174.6 | 3,559.8 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,899.5 | 6,400.0 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.0 | 187.0 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,130.0 | 2.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,283.0 | 1,624.5 | 2.02× faster |
| operator.divmod | 3 elements | 568.8 | 281.0 | 2.02× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 13,338.9 | 6,580.9 | 2.03× faster |
| integer power | 1,024 elements, int64 | 1,553.9 | 765.1 | 2.03× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 466.5 | 229.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,064.9 | 520.0 | 2.05× faster |
| column stack | 1,024 elements | 1,709.5 | 834.0 | 2.05× faster |
| bitwise xor | 3 elements | 246.9 | 120.2 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,895.0 | 3,350.0 | 2.06× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,340.0 | 1,131.5 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,053.0 | 14,989.1 | 2.07× faster |
| left shift | 3 elements | 246.0 | 118.5 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,949.5 | 7,200.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,582.4 | 761.5 | 2.08× faster |
| integer less equal | 3 elements, int64 | 241.2 | 115.9 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 245.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 3,789.4 | 1,818.4 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,799.5 | 2,300.0 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 238.6 | 114.3 | 2.09× faster |
| copy | 1,024 elements | 485.5 | 232.5 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 2,800.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| normalize | 1,024 elements | 2,018.4 | 964.9 | 2.09× faster |
| isscalar | 1,024 elements | 528.5 | 252.5 | 2.09× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 691.0 | 330.0 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,279.9 | 610.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,049.5 | 500.0 | 2.10× faster |
| integer less | 3 elements, int64 | 240.7 | 114.6 | 2.10× faster |
| integer equal | 3 elements, int64 | 240.0 | 113.7 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| empty like | 1,024 elements | 237.5 | 112.5 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,299.5 | 5,349.5 | 2.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,843.0 | 15,069.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,499.0 | 2,600.0 | 2.11× faster |
| copy | 3 elements | 309.0 | 146.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 239.1 | 112.9 | 2.12× faster |
| isscalar | 3 elements | 535.5 | 252.5 | 2.12× faster |
| integer power | 3 elements, int64 | 239.8 | 112.9 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,099.0 | 7,099.0 | 2.13× faster |
| logical and | 3 elements | 244.6 | 115.0 | 2.13× faster |
| integer not equal | 3 elements, int64 | 241.7 | 113.3 | 2.13× faster |
| where | 1,024 elements | 1,114.4 | 522.2 | 2.13× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,502.0 | 703.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 244.7 | 114.0 | 2.15× faster |
| arccos | 3 elements | 222.5 | 103.5 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,049.5 | 7,000.0 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| bitwise or | 3 elements | 247.0 | 114.8 | 2.15× faster |
| right shift | 3 elements | 244.8 | 113.7 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.add | 3 elements, int64 | 265.2 | 123.0 | 2.16× faster |
| ceil | 3 elements | 227.3 | 105.4 | 2.16× faster |
| less equal | 3 elements | 248.3 | 115.1 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,900.0 | 2.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 409.0 | 189.5 | 2.16× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 967.0 | 448.0 | 2.16× faster |
| nanmax | 1,024 elements, finite/NaN | 1,793.0 | 830.5 | 2.16× faster |
| equal | 3 elements | 246.1 | 113.9 | 2.16× faster |
| bitwise and | 3 elements | 260.8 | 120.7 | 2.16× faster |
| less | 3 elements | 254.2 | 117.6 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 259.5 | 119.8 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| sin | 3 elements | 218.2 | 100.4 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 915.0 | 420.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 479.9 | 220.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,999.0 | 5,499.0 | 2.18× faster |
| size | 1,024 elements | 200.0 | 91.5 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,465.1 | 670.0 | 2.19× faster |
| integer absolute | 3 elements, int64 | 213.1 | 97.4 | 2.19× faster |
| minimum | 3 elements | 243.6 | 111.3 | 2.19× faster |
| cos | 3 elements | 219.0 | 100.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 408.0 | 186.0 | 2.19× faster |
| integer greater | 3 elements, int64 | 246.4 | 112.3 | 2.19× faster |
| size | 3 elements | 197.5 | 90.0 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,450.0 | 2.21× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 416.5 | 188.5 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,631.9 | 3,448.5 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 261.1 | 117.8 | 2.22× faster |
| tan | 3 elements | 230.6 | 104.0 | 2.22× faster |
| greater | 3 elements | 248.9 | 112.2 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 262.3 | 118.2 | 2.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,820.0 | 820.0 | 2.22× faster |
| bitwise not | 3 elements | 213.0 | 95.9 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,400.0 | 2.22× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,999.0 | 6,749.5 | 2.22× faster |
| bitwise invert | 3 elements | 213.5 | 95.9 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 394.6 | 176.6 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 1,700.0 | 2.24× faster |
| logical not | 3 elements | 227.5 | 101.7 | 2.24× faster |
| invert | 3 elements | 218.5 | 97.6 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 241.7 | 107.9 | 2.24× faster |
| not equal | 3 elements | 247.9 | 110.5 | 2.24× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 380.0 | 169.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,699.5 | 1,200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| operator.right shift | 3 elements | 264.4 | 117.5 | 2.25× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 399.5 | 177.5 | 2.25× faster |
| integer negative | 3 elements, int64 | 216.7 | 96.2 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 265.0 | 117.5 | 2.26× faster |
| sign | 3 elements | 219.2 | 96.8 | 2.26× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 7,477.5 | 3,301.0 | 2.27× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,728.5 | 21,435.8 | 2.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,159.9 | 510.0 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,004.9 | 880.0 | 2.28× faster |
| hypot | 3 elements | 251.8 | 110.5 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 217.3 | 95.2 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| nanmin | 1,024 elements, finite/NaN | 1,795.0 | 785.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 269.1 | 117.5 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,749.5 | 1,200.0 | 2.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 526.0 | 229.5 | 2.29× faster |
| sqrt | 3 elements | 210.0 | 91.6 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 217.9 | 95.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.4 | 117.8 | 2.30× faster |
| maximum | 3 elements | 243.2 | 105.9 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,949.5 | 5,200.0 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,095.0 | 910.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 252.4 | 109.6 | 2.30× faster |
| atleast 1d | 3 elements | 204.0 | 88.5 | 2.31× faster |
| vstack | 1,024 elements | 1,612.5 | 699.5 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,999.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,999.5 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| greater equal | 3 elements | 262.9 | 113.5 | 2.32× faster |
| rint | 3 elements | 253.0 | 109.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 239.8 | 103.3 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 264.5 | 113.9 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,799.0 | 1,200.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 253.1 | 108.5 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 660.0 | 2.33× faster |
| copysign | 1,024 elements | 740.0 | 316.5 | 2.34× faster |
| integer operator.subtract | 3 elements, int64 | 273.3 | 116.7 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| atleast 1d | 1,024 elements | 208.0 | 88.5 | 2.35× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 730.5 | 310.5 | 2.35× faster |
| integer abs | 3 elements, int64 | 224.7 | 95.4 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,002.0 | 423.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,849.5 | 1,200.0 | 2.37× faster |
| integer operator.equal | 3 elements, int64 | 265.1 | 111.6 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| reshape | 1,024 elements | 501.0 | 210.5 | 2.38× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,025.0 | 430.0 | 2.38× faster |
| column stack | 3 elements | 1,147.5 | 481.0 | 2.39× faster |
| argmin | 1,024 elements | 1,060.5 | 444.5 | 2.39× faster |
| copysign | 3 elements | 287.5 | 120.5 | 2.39× faster |
| integer operator.not equal | 3 elements, int64 | 279.1 | 116.9 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 793.5 | 331.5 | 2.39× faster |
| operator.xor | 3 elements | 268.5 | 112.1 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| absolute | 3 elements | 217.3 | 90.4 | 2.40× faster |
| atleast 2d | 3 elements | 384.5 | 159.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 271.2 | 112.3 | 2.41× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.0 | 111.8 | 2.42× faster |
| result type | 3 elements | 164.9 | 68.2 | 2.42× faster |
| abs | 3 elements | 218.7 | 90.4 | 2.42× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,276.0 | 940.5 | 2.42× faster |
| arange | 3 elements | 272.9 | 112.7 | 2.42× faster |
| integer positive | 1,024 elements, int64 | 472.6 | 195.1 | 2.42× faster |
| unravel index | 3 elements | 514.0 | 212.0 | 2.42× faster |
| bincount | 3 elements | 253.5 | 104.5 | 2.43× faster |
| frombuffer | 3 elements | 218.5 | 90.0 | 2.43× faster |
| result type | 1,024 elements | 165.6 | 68.2 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| operator.left shift | 3 elements | 268.0 | 109.8 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| atleast 2d | 1,024 elements | 393.5 | 161.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer positive | 3 elements, int64 | 229.8 | 93.9 | 2.45× faster |
| negative | 3 elements | 235.7 | 96.3 | 2.45× faster |
| searchsorted | 1,024 elements | 9,199.0 | 3,756.0 | 2.45× faster |
| integer operator.invert | 3 elements, int64 | 232.7 | 94.9 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 261.9 | 106.8 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| frombuffer | 1,024 elements | 221.0 | 90.0 | 2.46× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,865.0 | 3,200.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,409.9 | 979.9 | 2.46× faster |
| unravel index | 1,024 elements | 1,822.5 | 739.5 | 2.46× faster |
| Array method: min | 3 elements | 355.5 | 143.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,899.0 | 4,000.0 | 2.47× faster |
| operator.floordiv | 3 elements | 279.9 | 113.1 | 2.47× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,749.5 | 1,100.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,799.9 | 720.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| vstack | 3 elements | 1,231.5 | 492.0 | 2.50× faster |
| amin | 1,024 elements | 1,023.3 | 407.9 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 279.4 | 110.7 | 2.52× faster |
| Array method: max | 3 elements | 361.7 | 143.3 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,410.0 | 2.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,759.8 | 694.9 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,899.5 | 3,900.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,799.5 | 1,100.0 | 2.55× faster |
| shape | 3 elements | 182.0 | 71.5 | 2.55× faster |
| positive | 3 elements | 228.9 | 89.9 | 2.55× faster |
| integer operator.positive | 1,024 elements, int64 | 459.9 | 180.6 | 2.55× faster |
| full | 1,024 elements | 711.0 | 279.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,299.5 | 900.0 | 2.56× faster |
| Array method: prod | 3 elements | 451.0 | 176.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| amax | 1,024 elements | 1,023.0 | 400.3 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,049.5 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 234.5 | 90.8 | 2.58× faster |
| around.decimals | 3 elements | 1,586.0 | 614.0 | 2.58× faster |
| bool | scalar 1,024 | 194.0 | 75.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,599.0 | 3,700.0 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,194.9 | 459.9 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,955.0 | 2,675.0 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,370.1 | 2.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,095.0 | 420.0 | 2.61× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 236.1 | 90.4 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,229.9 | 470.0 | 2.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,854.8 | 38,835.1 | 2.62× faster |
| diagonal | 1 × 3 | 492.0 | 187.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| diag | 32 elements | 999.0 | 380.5 | 2.63× faster |
| shape | 1,024 elements | 182.5 | 69.0 | 2.64× faster |
| array equiv | 1,024 elements | 1,374.5 | 517.0 | 2.66× faster |
| bool | scalar 3 | 197.0 | 74.0 | 2.66× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 450.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 150.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 6,385.0 | 2.67× faster |
| nonzero | 3 elements | 407.0 | 152.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 899.0 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,029.9 | 759.9 | 2.67× faster |
| diag | 3 elements | 767.5 | 287.0 | 2.67× faster |
| diagonal | 32 × 32 | 508.0 | 189.5 | 2.68× faster |
| round.decimals | 3 elements | 1,642.5 | 612.5 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 233.8 | 87.1 | 2.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.5 | 1,300.0 | 2.69× faster |
| transpose | 1 × 3 | 311.5 | 115.5 | 2.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,030.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Array method: any | 3 elements | 729.0 | 270.0 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,269.9 | 839.9 | 2.70× faster |
| clip | 1,024 elements | 1,631.1 | 603.0 | 2.70× faster |
| where(condition): 2d | 512 × 2 | 4,249.8 | 1,569.9 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 849.5 | 2.71× faster |
| transpose | 16 × 64 | 308.0 | 113.5 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 699.5 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.0 | 106.0 | 2.72× faster |
| Output reuse: greater equal | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 235.1 | 86.4 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,899.5 | 1,800.0 | 2.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,140.0 | 1,885.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,299.5 | 4,499.0 | 2.73× faster |
| reshape | 3 elements | 521.0 | 190.5 | 2.73× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,349.5 | 4,499.0 | 2.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,149.8 | 780.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,819.9 | 660.0 | 2.76× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 565.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,349.5 | 849.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 310.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| array equal | 1,024 elements | 1,150.0 | 414.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,420.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 899.5 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,949.5 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,949.5 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,949.5 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,824.9 | 655.0 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 245.6 | 87.9 | 2.79× faster |
| eye | 2 × 2 | 757.5 | 271.0 | 2.80× faster |
| interp.periodic | 1,024 elements | 26,624.2 | 9,522.9 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 999.9 | 2.80× faster |
| full like | 1,024 elements | 854.5 | 304.5 | 2.81× faster |
| Output reuse: sum | 512 × 3, float64 | 4,775.0 | 1,700.1 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,605.0 | 570.0 | 2.82× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 246.5 | 87.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| ones | 1,024 elements | 772.9 | 272.7 | 2.83× faster |
| outer | 1,024 elements | 6,629.0 | 2,338.5 | 2.83× faster |
| eye | 32 × 32 | 1,023.5 | 361.0 | 2.84× faster |
| 2D vector negation | pre-existing rows | 245.1 | 86.0 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,549.5 | 3,700.0 | 2.85× faster |
| count nonzero | 3 elements | 221.0 | 77.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,999.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,999.0 | 4,199.0 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,599.0 | 3,700.0 | 2.86× faster |
| array equiv | 3 elements | 1,073.5 | 374.0 | 2.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,219.9 | 770.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 490.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,899.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,199.0 | 4,200.0 | 2.90× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,648.0 | 564.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| random.randint | 1,024 elements | 8,859.5 | 3,028.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,049.5 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,150.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| flip | 3 elements | 344.0 | 117.0 | 2.94× faster |
| flip | 1,024 elements | 345.5 | 117.5 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 950.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 572.5 | 194.0 | 2.95× faster |
| squared distance | 1,024 elements | 1,260.6 | 425.8 | 2.96× faster |
| trace | 32 × 32 | 748.0 | 251.0 | 2.98× faster |
| all | 1,024 elements | 1,319.1 | 442.0 | 2.98× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,799.5 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,699.0 | 899.9 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,099.5 | 700.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| squeeze | 1 × 3 | 232.5 | 77.5 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 999.5 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 899.5 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 699.5 | 3.00× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,663.0 | 553.0 | 3.01× faster |
| intp | scalar 1,024 | 229.0 | 76.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,249.5 | 3,400.0 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,780.1 | 4,885.0 | 3.03× faster |
| divmod | 3 elements | 547.7 | 180.7 | 3.03× faster |
| int64 | scalar 3 | 225.5 | 74.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,399.5 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,049.5 | 3.05× faster |
| trace | 1 × 3 | 727.0 | 237.5 | 3.06× faster |
| intp | scalar 3 | 225.0 | 73.5 | 3.06× faster |
| int64 | scalar 1,024 | 228.5 | 74.5 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,849.5 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,849.5 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,299.5 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,499.5 | 3,400.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,799.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,799.0 | 2,200.0 | 3.09× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,204.7 | 18,185.6 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,499.5 | 2,099.5 | 3.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,414.8 | 779.9 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,324.8 | 749.9 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,199.0 | 4,899.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,849.5 | 2,200.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| array equal | 3 elements | 843.0 | 270.5 | 3.12× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,697.5 | 544.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,899.5 | 2,200.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,399.0 | 4,900.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,835.1 | 4,720.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 699.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,880.1 | 4,720.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,049.5 | 650.0 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,930.0 | 4,730.1 | 3.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,999.0 | 950.0 | 3.16× faster |
| fliplr | 3 elements | 278.0 | 88.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,999.5 | 1,899.0 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 130.5 | 3.16× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,899.5 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,199.0 | 4,800.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| arange | 1,024 elements | 644.4 | 203.4 | 3.17× faster |
| Array protocol: iter | 3 int64 elements | 447.6 | 141.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,699.5 | 849.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,099.0 | 1,599.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,504.9 | 470.0 | 3.20× faster |
| Array method: sum | 1,024 elements | 541.9 | 169.2 | 3.20× faster |
| cumprod | 1,024 elements | 4,410.2 | 1,375.9 | 3.21× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 240.1 | 3.21× faster |
| fliplr | 1,024 elements | 277.5 | 86.5 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,899.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,899.5 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,899.5 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,469.3 | 5,419.3 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,449.5 | 2,000.0 | 3.22× faster |
| stack | 1,024 elements | 1,835.5 | 568.8 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,749.5 | 850.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,799.5 | 2,100.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,409.8 | 1,049.9 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,949.5 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,949.5 | 600.0 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,249.5 | 1,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,149.5 | 2,200.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.5 | 600.0 | 3.25× faster |
| Arguments: interp period | 512 elements | 9,595.0 | 2,950.1 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 650.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,199.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 1,780.0 | 545.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,199.0 | 2,200.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,899.5 | 2,099.5 | 3.29× faster |
| positive | 1,024 elements | 608.5 | 184.9 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 440.1 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,299.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,599.5 | 2,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 999.9 | 3.30× faster |
| random.rand | 3 elements | 430.0 | 129.5 | 3.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,999.0 | 900.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,999.5 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,999.5 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,999.5 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,999.5 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.5 | 600.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,999.5 | 1,500.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,999.0 | 4,500.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 925.0 | 277.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,349.5 | 2,200.0 | 3.34× faster |
| broadcast arrays | 3 elements | 935.5 | 280.0 | 3.34× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,483.1 | 12,712.0 | 3.34× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,099.0 | 627.5 | 3.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,874.8 | 560.0 | 3.35× faster |
| Array method: sum | 3 elements | 374.3 | 111.8 | 3.35× faster |
| round | 1,024 elements | 860.5 | 256.6 | 3.35× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,086.6 | 7,777.5 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,399.5 | 1,900.0 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,708.5 | 507.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,899.0 | 3.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,089.9 | 619.9 | 3.37× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 240.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,687.5 | 498.0 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,049.5 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,919.9 | 559.9 | 3.43× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| matmul | 3 elements | 478.3 | 139.3 | 3.43× faster |
| Array method: any | 1,024 elements | 901.5 | 262.0 | 3.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,444.8 | 710.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,999.5 | 1,450.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| frombuffer.offset | 3 elements | 524.5 | 152.0 | 3.45× faster |
| meshgrid | two 32-element vectors | 7,843.9 | 2,262.0 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 950.0 | 3.47× faster |
| diff | 1,024 elements | 1,868.0 | 537.5 | 3.48× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| matmul | 1,024 elements | 937.3 | 269.3 | 3.48× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.1 | 145.6 | 3.48× faster |
| diff | 3 elements | 1,339.0 | 383.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,099.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,999.5 | 2,000.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 875.1 | 250.0 | 3.50× faster |
| moveaxis | 16 × 64 | 2,032.5 | 580.5 | 3.50× faster |
| stack | 3 elements | 1,312.0 | 374.5 | 3.50× faster |
| around | 1,024 elements | 978.5 | 279.0 | 3.51× faster |
| moveaxis | 1 × 3 | 2,049.0 | 582.5 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,779.9 | 505.0 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.1 | 1,570.0 | 3.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 280.0 | 3.54× faster |
| flatnonzero | 3 elements | 763.5 | 215.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,199.0 | 900.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 800.0 | 3.56× faster |
| ix  | 1,024 elements | 1,663.1 | 465.5 | 3.57× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 1,945.0 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 949.5 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,199.5 | 3.58× faster |
| nonzero | 1,024 elements | 2,291.5 | 639.0 | 3.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,049.5 | 850.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 526.5 | 146.7 | 3.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.1 | 1,300.0 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,599.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,799.9 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,249.5 | 899.5 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.0 | 137.1 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 4,069.7 | 1,119.9 | 3.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| ones like | 1,024 elements | 1,024.5 | 281.5 | 3.64× faster |
| identity | 32 × 32 | 1,402.0 | 385.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as left operand | 531.6 | 145.9 | 3.64× faster |
| fromiter | 1,024 elements | 13,475.0 | 3,698.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,649.5 | 1,000.0 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,005.0 | 2,460.0 | 3.66× faster |
| ravel multi index | 3 elements | 628.0 | 171.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.9 | 560.0 | 3.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,239.9 | 609.9 | 3.67× faster |
| vecdot | 3 elements | 434.0 | 118.0 | 3.68× faster |
| distance | 1,024 elements | 1,704.6 | 462.9 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 160.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,699.5 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 270.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,299.0 | 1,700.0 | 3.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,449.5 | 1,200.0 | 3.71× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,643.0 | 1,251.5 | 3.71× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 816.5 | 220.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 871.0 | 234.5 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 457.4 | 122.7 | 3.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.0 | 137.9 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,149.5 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 541.0 | 144.6 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 515.7 | 137.8 | 3.74× faster |
| identity | 2 × 2 | 1,132.5 | 302.5 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.4 | 144.4 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 799.9 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,005.0 | 1,330.0 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.6 | 120.5 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,124.8 | 830.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 849.5 | 3.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,829.8 | 749.9 | 3.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| operator.matmul | 1,024 elements | 860.5 | 227.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,649.5 | 700.0 | 3.78× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,035.0 | 1,330.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,039.8 | 799.9 | 3.80× faster |
| flatnonzero | 1,024 elements | 2,648.0 | 695.5 | 3.81× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,673.5 | 439.5 | 3.81× faster |
| deg2rad | 1,024 elements | 1,188.7 | 311.8 | 3.81× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,677.5 | 439.5 | 3.82× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,437.5 | 3,258.5 | 3.82× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 454.5 | 119.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 530.8 | 138.5 | 3.83× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,658.5 | 430.5 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 531.3 | 137.6 | 3.86× faster |
| broadcast shapes | 1,024 elements | 897.0 | 232.0 | 3.87× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 841.0 | 216.0 | 3.89× faster |
| dot | 1,024 elements | 795.1 | 204.1 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| full like | 3 elements | 626.0 | 160.5 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 532.0 | 136.3 | 3.90× faster |
| linspace: dtype=bool | 512 samples | 3,614.7 | 924.9 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.9 | 113.5 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 569.3 | 145.5 | 3.91× faster |
| ix  | 3 elements | 1,733.5 | 442.8 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.7 | 106.8 | 3.92× faster |
| Output reuse: var | 512 × 3, float64 | 14,295.0 | 3,635.0 | 3.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,889.9 | 479.9 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 210.0 | 3.95× faster |
| rollaxis | 1 × 3 | 502.5 | 127.0 | 3.96× faster |
| rollaxis | 16 × 64 | 502.5 | 127.0 | 3.96× faster |
| Output reuse: amax | 512 × 3, float64 | 8,510.0 | 2,150.0 | 3.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.1 | 138.4 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 547.6 | 138.2 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 542.1 | 136.3 | 3.98× faster |
| 3D vector addition | existing row, tuple as right operand | 449.7 | 113.0 | 3.98× faster |
| broadcast shapes | 3 elements | 925.5 | 232.0 | 3.99× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,952.1 | 4,243.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| where | 3 elements | 507.4 | 126.5 | 4.01× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 427.6 | 105.9 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 562.1 | 139.1 | 4.04× faster |
| Output reuse: mean | 512 × 3, float64 | 6,305.0 | 1,560.0 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.1 | 111.3 | 4.04× faster |
| hstack | 1,024 elements | 1,454.7 | 359.5 | 4.05× faster |
| inner | 1,024 elements | 925.5 | 228.5 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.5 | 111.7 | 4.05× faster |
| 2D vector addition | existing row, tuple as right operand | 431.1 | 106.4 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,649.5 | 900.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 433.0 | 106.6 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.8 | 109.0 | 4.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,968.0 | 3,181.5 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,899.5 | 1,199.5 | 4.08× faster |
| radians | 1,024 elements | 1,184.1 | 289.4 | 4.09× faster |
| Arguments: var correction | 512 × 3, float64 | 14,395.1 | 3,515.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,099.5 | 1,000.0 | 4.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,540.1 | 3,540.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,699.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,951.2 | 12,389.0 | 4.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,224.9 | 540.0 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,600.0 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,991.7 | 14,785.1 | 4.13× faster |
| integer divide | 3 elements, int64 | 526.7 | 127.4 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,333.1 | 7,309.5 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 457.7 | 110.2 | 4.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,994.8 | 719.9 | 4.16× faster |
| broadcast to | 3 elements | 1,603.0 | 385.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| expand dims | 3 elements | 1,189.0 | 285.0 | 4.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,495.1 | 3,470.1 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,295.0 | 310.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,596.0 | 381.5 | 4.18× faster |
| 3D vector addition | existing row, tuple as left operand | 468.3 | 111.7 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| integer true divide | 3 elements, int64 | 538.9 | 128.1 | 4.21× faster |
| Array method: all | 3 elements | 609.4 | 144.6 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 448.5 | 106.4 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| expand dims | 1,024 elements | 1,205.5 | 285.0 | 4.23× faster |
| repeat | 1,024 elements | 1,936.0 | 457.0 | 4.24× faster |
| interp.unordered | 3 elements | 558.5 | 131.5 | 4.25× faster |
| squared length | 1,024 elements | 867.9 | 204.1 | 4.25× faster |
| Array protocol: iter | 1,024 int64 elements | 23,023.4 | 5,413.3 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 454.5 | 106.4 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,699.5 | 1,100.0 | 4.27× faster |
| unique: return index | 512 elements | 8,629.5 | 2,009.9 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 466.2 | 107.8 | 4.32× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,464.9 | 569.9 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,991.9 | 5,270.1 | 4.36× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,738.1 | 6,809.6 | 4.37× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,165.0 | 1,640.0 | 4.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 280.0 | 4.38× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,686.0 | 385.0 | 4.38× faster |
| array split | 1,024 elements | 4,657.0 | 1,060.5 | 4.39× faster |
| full | 3 elements | 505.5 | 115.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,469.5 | 1,015.5 | 4.40× faster |
| repeat | 3 elements | 638.0 | 144.5 | 4.42× faster |
| operator.matmul | 3 elements | 428.5 | 97.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.1 | 107.3 | 4.43× faster |
| interp | 3 elements | 577.0 | 130.0 | 4.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,200.1 | 1,170.0 | 4.44× faster |
| indices | 32 × 32 | 2,574.0 | 577.5 | 4.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,409.9 | 539.9 | 4.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,473.3 | 6,134.6 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 980.0 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 330.0 | 4.48× faster |
| meshgrid | two 3-element vectors | 7,224.9 | 1,607.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 950.0 | 4.53× faster |
| zeros like: dtype=bool | 512 elements | 859.9 | 189.9 | 4.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,854.9 | 629.9 | 4.53× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,035.0 | 890.0 | 4.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,208.2 | 6,219.6 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,284.8 | 719.9 | 4.56× faster |
| array split | 3 elements | 4,063.0 | 889.0 | 4.57× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,415.0 | 2,929.5 | 4.58× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,040.0 | 880.0 | 4.59× faster |
| dot | 3 elements | 355.4 | 77.4 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,850.1 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 2,889.8 | 625.0 | 4.62× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,250.7 | 9,982.0 | 4.63× faster |
| split | 1,024 elements | 5,298.0 | 1,143.0 | 4.64× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,667.5 | 359.5 | 4.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,274.8 | 490.0 | 4.64× faster |
| 3D vector dot product | pre-existing rows | 346.9 | 74.2 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| 2D vector cross product | pre-existing rows | 338.3 | 72.2 | 4.69× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 160.0 | 4.69× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,980.1 | 1,480.0 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,799.5 | 2,500.0 | 4.72× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 180.0 | 4.72× faster |
| split | 3 elements | 4,377.0 | 926.0 | 4.73× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,000.0 | 4.75× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 383.5 | 80.5 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| argwhere | 1,024 elements | 3,509.2 | 729.4 | 4.81× faster |
| Output reuse: take | 512 × 3, float64 | 2,070.0 | 430.0 | 4.81× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 386.0 | 80.0 | 4.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,873.2 | 5,979.6 | 4.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,553.3 | 5,699.6 | 4.83× faster |
| integer operator.true divide | 3 elements, int64 | 579.7 | 119.5 | 4.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,000.0 | 1,030.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Array method: mean | 1,024 elements | 1,559.0 | 320.0 | 4.87× faster |
| interp | 1,024 elements | 3,386.5 | 692.0 | 4.89× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,873.2 | 5,649.7 | 4.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,963.3 | 5,459.6 | 4.94× faster |
| prod | 1,024 elements | 2,206.5 | 446.5 | 4.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,383.1 | 5,939.6 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 989.9 | 200.0 | 4.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,153.2 | 5,449.7 | 4.98× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,790.0 | 960.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| isneginf | 1,024 elements | 1,170.0 | 234.0 | 5.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.1 | 950.0 | 5.00× faster |
| take | 3 elements | 656.0 | 131.0 | 5.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 600.0 | 5.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,715.0 | 930.0 | 5.07× faster |
| 2D vector dot product | pre-existing rows | 372.5 | 73.3 | 5.08× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,367.1 | 6,553.0 | 5.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 970.0 | 190.0 | 5.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 975.0 | 190.0 | 5.13× faster |
| inner | 3 elements | 462.0 | 90.0 | 5.13× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,235.0 | 630.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,599.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| array | 1,024 elements | 18,484.3 | 3,592.2 | 5.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,755.0 | 340.0 | 5.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,898.2 | 5,404.7 | 5.16× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,028.2 | 5,419.6 | 5.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,034.9 | 200.0 | 5.17× faster |
| degrees | 1,024 elements | 1,191.5 | 229.7 | 5.19× faster |
| rad2deg | 1,024 elements | 1,189.9 | 228.9 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 340.0 | 5.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| cross | 1,024 × 3 | 16,450.3 | 3,147.8 | 5.23× faster |
| Array method: mean | 3 elements | 1,374.5 | 261.5 | 5.26× faster |
| linalg.det | 32 × 32 | 6,502.3 | 1,235.0 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,710.0 | 5.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,699.0 | 700.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,699.5 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,699.5 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 3D vector squared length | pre-existing rows | 379.5 | 70.6 | 5.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,510.0 | 280.0 | 5.39× faster |
| determinant | 32 × 32 | 6,745.9 | 1,245.5 | 5.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 230.0 | 5.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,175.7 | 215.7 | 5.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,375.0 | 250.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,325.0 | 240.0 | 5.52× faster |
| zeros like: dtype=int | 512 elements | 1,049.9 | 190.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,149.5 | 750.0 | 5.53× faster |
| squared length | 3 elements | 390.2 | 70.5 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 383.7 | 69.1 | 5.55× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,151.5 | 1,284.0 | 5.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,289.8 | 590.0 | 5.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,899.9 | 519.9 | 5.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,684.8 | 480.0 | 5.59× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,649.1 | 6,367.5 | 5.60× faster |
| diagflat | 32 elements | 2,579.0 | 458.5 | 5.62× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,020.0 | 180.0 | 5.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,365.0 | 240.0 | 5.69× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,693.0 | 1,157.5 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 440.0 | 5.82× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,196.0 | 205.5 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,843.9 | 2,889.9 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,742.5 | 642.0 | 5.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| Arguments: unique options | 512 elements | 16,435.1 | 2,785.1 | 5.90× faster |
| isclose | 1,024 elements | 10,421.0 | 1,763.5 | 5.91× faster |
| outer | 3 elements | 1,103.5 | 186.0 | 5.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 150.0 | 5.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,290.2 | 4,761.0 | 5.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.1 | 320.0 | 5.97× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,074.9 | 180.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,159.3 | 1,684.8 | 6.03× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| Output reuse: take | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,379.3 | 1,699.9 | 6.11× faster |
| hstack | 3 elements | 901.9 | 147.5 | 6.11× faster |
| isposinf | 1,024 elements | 1,475.0 | 241.0 | 6.12× faster |
| around | 3 elements | 730.5 | 118.5 | 6.16× faster |
| argmax | 3 elements | 774.0 | 125.0 | 6.19× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 310.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| argmin | 3 elements | 782.5 | 126.0 | 6.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,124.3 | 1,629.9 | 6.21× faster |
| Output reuse: amin | 8 × 3, float64 | 1,495.0 | 240.0 | 6.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,259.9 | 200.0 | 6.30× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,853.6 | 3,929.5 | 6.32× faster |
| ones | 3 elements | 541.6 | 85.4 | 6.34× faster |
| random.uniform | 3 elements | 1,133.5 | 178.5 | 6.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 270.0 | 6.37× faster |
| zeros like | 1,024 elements | 921.3 | 143.6 | 6.42× faster |
| isneginf | 3 elements | 847.5 | 131.5 | 6.44× faster |
| Output reuse: any | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,130.5 | 174.0 | 6.50× faster |
| diagflat | 3 elements | 2,292.5 | 350.0 | 6.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| sum | 1,024 elements | 1,127.9 | 170.3 | 6.62× faster |
| searchsorted | 3 elements | 643.0 | 97.0 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 3,319.8 | 500.0 | 6.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,410.1 | 2,315.0 | 6.66× faster |
| ones like | 3 elements | 786.0 | 118.0 | 6.66× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,346.5 | 202.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,699.0 | 999.5 | 6.70× faster |
| ptp | 3 elements | 1,353.5 | 200.0 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,799.5 | 1,000.0 | 6.80× faster |
| linspace | 1,024 elements | 3,164.8 | 460.0 | 6.88× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 481.0 | 69.5 | 6.92× faster |
| unique: return index | 8 elements | 2,769.8 | 400.0 | 6.92× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| round | 3 elements | 675.2 | 96.4 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 976.5 | 139.0 | 7.03× faster |
| fabs | 1,024 elements | 2,154.0 | 305.5 | 7.05× faster |
| allclose | 1,024 elements | 11,663.5 | 1,645.5 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,099.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,799.0 | 1,800.0 | 7.11× faster |
| cumsum | 3 elements | 999.0 | 140.0 | 7.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,289.9 | 179.9 | 7.17× faster |
| any | 3 elements | 1,178.0 | 164.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,445.0 | 200.0 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,249.5 | 1,000.0 | 7.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.1 | 240.0 | 7.33× faster |
| linspace: dtype=bool | 8 samples | 3,099.8 | 420.0 | 7.38× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 8,647.5 | 1,169.0 | 7.40× faster |
| tile | 1,024 elements | 2,505.0 | 337.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,899.0 | 1,600.0 | 7.44× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,385.5 | 185.5 | 7.47× faster |
| linspace: dtype=float64 | 8 samples | 3,049.8 | 400.0 | 7.62× faster |
| zeros like | 3 elements | 670.2 | 87.2 | 7.69× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,421.5 | 183.0 | 7.77× faster |
| prod | 3 elements | 946.0 | 121.5 | 7.79× faster |
| linspace: endpoint=False | 8 samples | 2,599.8 | 330.0 | 7.88× faster |
| var | 1,024 elements | 5,672.4 | 720.0 | 7.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,699.5 | 850.0 | 7.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,729.1 | 1,729.9 | 7.94× faster |
| indices | 2 × 2 | 1,770.5 | 222.5 | 7.96× faster |
| 2D vector squared distance | pre-existing rows | 610.3 | 76.6 | 7.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,449.5 | 800.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,499.5 | 800.0 | 8.12× faster |
| linspace: retstep=True | 8 samples | 2,764.8 | 340.0 | 8.13× faster |
| isposinf | 3 elements | 1,057.5 | 130.0 | 8.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 170.0 | 8.21× faster |
| Arguments: interp period | 8 elements | 5,910.0 | 720.0 | 8.21× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.1 | 390.0 | 8.28× faster |
| any | 1,024 elements | 1,356.5 | 163.0 | 8.32× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,759.0 | 211.0 | 8.34× faster |
| nansum | 1,024 elements, finite/NaN | 4,397.0 | 525.5 | 8.37× faster |
| interp.periodic | 3 elements | 5,623.4 | 671.0 | 8.38× faster |
| mean | 1,024 elements | 1,845.0 | 219.0 | 8.42× faster |
| 3D vector squared distance | pre-existing rows | 615.4 | 72.8 | 8.45× faster |
| amax | 3 elements | 954.2 | 112.8 | 8.46× faster |
| amin | 3 elements | 914.0 | 107.6 | 8.49× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 443.5 | 52.0 | 8.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,849.5 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 799.9 | 8.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| cumprod | 3 elements | 967.1 | 111.5 | 8.67× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 453.0 | 52.0 | 8.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,999.5 | 800.0 | 8.75× faster |
| sum | 3 elements | 943.8 | 107.0 | 8.82× faster |
| 3D vector length (norm) | pre-existing rows | 740.7 | 83.4 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,149.5 | 800.0 | 8.94× faster |
| squared distance | 3 elements | 644.1 | 72.0 | 8.95× faster |
| std | 1,024 elements | 5,984.9 | 660.5 | 9.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D vector length (norm) | pre-existing rows | 744.8 | 81.4 | 9.15× faster |
| linalg.norm | 3 elements | 754.5 | 82.0 | 9.20× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,324.8 | 250.0 | 9.30× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,549.0 | 166.5 | 9.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,549.5 | 700.0 | 9.36× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,512.0 | 161.5 | 9.36× faster |
| roll | 1,024 elements | 4,514.0 | 481.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,349.9 | 250.0 | 9.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 1,710.0 | 9.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 650.0 | 9.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,699.5 | 700.0 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.1 | 510.0 | 9.61× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| interp.unordered | 1,024 elements | 47,551.0 | 4,830.9 | 9.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,679.9 | 170.0 | 9.88× faster |
| clip | 3 elements | 1,318.2 | 133.2 | 9.90× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,818.0 | 583.0 | 9.98× faster |
| distance | 3 elements | 1,026.8 | 102.1 | 10.06× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,403.5 | 237.0 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,554.4 | 820.0 | 10.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,300.0 | 699.5 | 10.44× faster |
| all | 3 elements | 1,133.8 | 108.3 | 10.47× faster |
| 3D vector distance | pre-existing rows | 1,074.5 | 102.0 | 10.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,399.0 | 600.0 | 10.66× faster |
| 2D vector distance | pre-existing rows | 1,087.8 | 101.9 | 10.68× faster |
| Output reuse: all | 512 × 3, float64 | 5,035.0 | 470.0 | 10.71× faster |
| mean | 3 elements | 1,664.5 | 154.5 | 10.77× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,999.9 | 180.0 | 11.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,862.3 | 1,857.5 | 11.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,616.8 | 1,818.5 | 11.34× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 450.0 | 11.69× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,721.5 | 144.0 | 11.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 230.1 | 12.04× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 460.0 | 12.09× faster |
| random.randint | 3 elements | 2,761.0 | 227.5 | 12.14× faster |
| unique: axis=0, return counts | 512 × 2 | 142,765.8 | 11,499.3 | 12.42× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,954.0 | 157.0 | 12.45× faster |
| normalize | 3 elements | 1,163.9 | 92.5 | 12.58× faster |
| linalg.det | 3 × 3 | 1,480.8 | 117.6 | 12.59× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,012.0 | 158.0 | 12.73× faster |
| determinant | 3 × 3 | 1,554.1 | 121.4 | 12.80× faster |
| 3D vector normalization | pre-existing rows | 1,173.7 | 90.3 | 13.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,015.4 | 11,229.3 | 13.27× faster |
| unique: axis=0, return index | 512 × 2 | 148,230.5 | 11,079.3 | 13.38× faster |
| roll | 3 elements | 4,202.0 | 313.5 | 13.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,279.2 | 910.0 | 13.49× faster |
| 2D vector normalization | pre-existing rows | 1,179.5 | 87.2 | 13.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,685.0 | 550.0 | 13.97× faster |
| linspace | 3 elements | 2,528.1 | 180.6 | 14.00× faster |
| unique: return counts | 8 elements | 5,049.7 | 360.0 | 14.03× faster |
| Arguments: unique equal nan | 8 elements | 5,030.0 | 355.0 | 14.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 375.0 | 14.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 370.0 | 14.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,884.5 | 535.0 | 14.74× faster |
| Array protocol: contains | 3 int64 elements | 1,015.9 | 67.8 | 14.98× faster |
| argwhere | 3 elements | 1,620.8 | 108.0 | 15.01× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,674.4 | 817.5 | 15.50× faster |
| nanmax | 3 elements, finite/NaN | 1,665.5 | 106.5 | 15.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,824.4 | 560.0 | 15.76× faster |
| nanmin | 3 elements, finite/NaN | 1,699.0 | 106.5 | 15.95× faster |
| Arguments: std correction | 8 × 3, float64 | 5,655.0 | 350.0 | 16.16× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,695.0 | 350.0 | 16.27× faster |
| Arguments: unique options | 8 elements | 8,670.0 | 530.0 | 16.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,640.0 | 340.0 | 16.59× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,231.4 | 669.0 | 16.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,380.0 | 320.0 | 16.81× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,515.6 | 1,337.0 | 16.84× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,230.0 | 190.0 | 17.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,265.6 | 11,280.0 | 17.13× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,848.5 | 164.0 | 17.37× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,747.5 | 207.5 | 18.06× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,907.0 | 207.5 | 18.83× faster |
| tile | 3 elements | 2,944.5 | 148.5 | 19.83× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,312.4 | 543.5 | 20.81× faster |
| nansum | 3 elements, finite/NaN | 2,270.0 | 105.5 | 21.52× faster |
| unique | 3 elements | 4,800.0 | 198.2 | 24.22× faster |
| isclose | 3 elements | 8,316.0 | 262.0 | 31.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,670.1 | 615.0 | 31.98× faster |
| std | 3 elements | 5,085.9 | 152.0 | 33.46× faster |
| unique: axis=0, return index | 8 × 2 | 15,879.0 | 469.9 | 33.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,118.5 | 659.9 | 35.03× faster |
| unique: axis=0, return counts | 8 × 2 | 19,208.8 | 500.0 | 38.42× faster |
| var | 3 elements | 4,772.4 | 114.5 | 41.68× faster |
| allclose | 3 elements | 9,560.0 | 146.5 | 65.26× faster |
| 3D vector cross product | pre-existing rows | 11,319.2 | 91.0 | 124.39× faster |
| cross | 3 elements | 11,632.2 | 91.9 | 126.57× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,211.6 | 166.5 | 127.40× faster |
| Array protocol: repr | 3 int64 elements | 13,583.2 | 103.9 | 130.73× faster |
| coplanar | 4 points | 13,553.0 | 50.0 | 271.06× faster |
| coplanar | 1,024 points | 701,483.0 | 971.5 | 722.06× faster |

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
