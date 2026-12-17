# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 20:56 MST on **fluffy**

**4442 benchmark measurements** · **2221 NumPy comparisons**

nvarray faster than NumPy: **2177/2221**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.77× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,698.5 | 33,587.0 | 2.87× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,552.5 | 29,242.0 | 2.53× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,495.5 | 33,882.0 | 2.34× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,698.5 | 34,042.0 | 2.32× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,912.5 | 21,463.5 | 1.80× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,124.0 | 8,271.0 | 1.61× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,967.0 | 7,900.0 | 1.59× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,325.0 | 7,986.5 | 1.50× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,048.5 | 12,086.5 | 1.34× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,684.5 | 15,405.5 | 1.32× slower |
| Output reuse: negative **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 476.5 | 627.0 | 1.32× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 11,589.0 | 14,701.0 | 1.27× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed bool input and stepped output | 482.0 | 611.0 | 1.27× slower |
| Output reuse: absolute **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 517.5 | 655.0 | 1.27× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 504.0 | 622.0 | 1.23× slower |
| Output reuse: positive **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 502.0 | 617.5 | 1.23× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 570.0 | 696.5 | 1.22× slower |
| fmin.different **NumPy wins** | 1,024 elements | 441.0 | 525.5 | 1.19× slower |
| fmax **NumPy wins** | 1,024 elements | 472.5 | 559.0 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 481.0 | 561.0 | 1.17× slower |
| Array method: max **NumPy wins** | 1,024 elements | 449.3 | 518.4 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,013.0 | 12,702.0 | 1.15× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,159.0 | 17,301.5 | 1.14× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,555.0 | 15,927.0 | 1.09× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 9,130.0 | 9,939.5 | 1.09× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,765.0 | 16,023.0 | 1.09× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,219.5 | 1,305.5 | 1.07× slower |
| minimum **NumPy wins** | 1,024 elements | 443.6 | 466.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.0 | 73.0 | 1.04× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 11,446.0 | 11,913.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,530.0 | 10,880.0 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,459.0 | 8,725.0 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 225,248.5 | 231,349.5 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,330.0 | 7,520.0 | 1.03× slower |
| Overlapping slice assignment **NumPy wins** | 128 × 31, stepped int64 | 3,110.0 | 3,187.5 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,430.0 | 6,580.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.0 | 71.5 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,970.0 | 5,060.0 | 1.02× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,520.0 | 5,610.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 72.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 71.0 | 72.0 | 1.01× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 6,379.5 | 6,466.0 | 1.01× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 422.5 | 428.0 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 9,053.0 | 9,064.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| sinh | 1,024 elements | 6,449.5 | 6,436.5 | 1.00× faster |
| Output reuse: sin | 512 × 3, float64 | 5,865.0 | 5,850.0 | 1.00× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 5,800.0 | 1.00× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,121.0 | 9,084.0 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,099.9 | 16,000.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,650.0 | 14,500.0 | 1.01× faster |
| Array method: tolist | 3 elements | 127.6 | 126.1 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,299.9 | 16,100.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 19,700.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 12,400.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,110.5 | 4,038.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,570.1 | 1.02× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,942.5 | 6,811.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 20,600.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,550.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 19,900.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,377.7 | 8,208.1 | 1.02× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,493.5 | 8,312.5 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 7,800.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,900.0 | 1.02× faster |
| Array method: min | 1,024 elements | 470.3 | 459.5 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,666.5 | 6,512.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,750.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,535.0 | 6,360.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,393.0 | 3,299.5 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,857.0 | 70,801.0 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,684.0 | 6,489.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 5,970.0 | 1.03× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,749.0 | 5,580.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,750.0 | 1.03× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,721.0 | 5,551.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,879.5 | 6,675.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,740.0 | 5,552.5 | 1.03× faster |
| log10 | 1,024 elements | 5,278.5 | 5,096.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| maximum | 1,024 elements | 465.7 | 448.6 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 9,100.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,600.0 | 1.04× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,771.5 | 5,551.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 55.7 | 53.4 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,660.0 | 8,300.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,730.0 | 6,447.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,200.0 | 1.04× faster |
| arccos | 1,024 elements | 4,284.3 | 4,100.5 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,426.0 | 6,148.5 | 1.05× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,842.0 | 5,587.5 | 1.05× faster |
| log1p | 1,024 elements | 4,998.5 | 4,780.5 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 9,800.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 211.8 | 202.0 | 1.05× faster |
| arctan | 1,024 elements | 3,433.0 | 3,273.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 8,900.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,969.0 | 15,103.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,000.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,867.5 | 3,651.5 | 1.06× faster |
| true divide | 1,024 elements | 460.8 | 434.9 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,217.0 | 1,146.9 | 1.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 810.0 | 1.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 800.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,100.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,150.0 | 11,400.0 | 1.07× faster |
| cos | 1,024 elements | 4,234.7 | 3,971.2 | 1.07× faster |
| tan | 1,024 elements | 4,360.3 | 4,071.4 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,550.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,522.0 | 83,194.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,998.0 | 69,362.5 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 11,400.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 11,300.0 | 1.09× faster |
| divide | 1,024 elements | 479.7 | 440.3 | 1.09× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 10,640.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 274.7 | 251.9 | 1.09× faster |
| sin out | 512 elements | 2,250.0 | 2,055.0 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,400.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,400.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,300.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,300.0 | 1.10× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,360.0 | 8,524.5 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| power | 1,024 elements | 6,827.5 | 6,196.3 | 1.10× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,205.0 | 18,319.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.2 | 86.7 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,719.0 | 3,349.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 225.0 | 201.5 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,200.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 710.0 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,870.0 | 1.13× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,981.5 | 6,177.0 | 1.13× faster |
| Array method: transpose | 3 elements | 186.0 | 164.5 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,600.0 | 1.13× faster |
| sin | 1,024 elements | 4,188.4 | 3,689.3 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,250.0 | 53,600.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,450.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: reshape | 1,024 elements | 169.0 | 147.8 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,200.0 | 1.15× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,885.0 | 4,254.5 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.0 | 4,600.0 | 1.15× faster |
| log2 | 1,024 elements | 3,679.0 | 3,193.5 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,450.0 | 8,200.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| bincount | 1,024 elements | 1,246.0 | 1,077.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,200.0 | 1.16× faster |
| pow | 1,024 elements | 6,875.2 | 5,929.8 | 1.16× faster |
| logical and | 1,024 elements | 793.7 | 682.8 | 1.16× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,690.0 | 12,630.0 | 1.16× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,743.5 | 16,095.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,100.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 188.0 | 158.5 | 1.19× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,450.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 6,145.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 118.5 | 1.19× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,493.0 | 11,201.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 780.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,850.0 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,933.5 | 4,073.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| ptp | 1,024 elements | 1,660.0 | 1,356.5 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,200.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| right shift | 1,024 elements | 557.7 | 452.9 | 1.23× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,423.5 | 5,212.5 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: power | 512 × 3, float64 | 10,695.0 | 8,645.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| zeros | 1,024 elements | 206.1 | 165.2 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.1 | 1,185.3 | 1.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,183.0 | 6,533.5 | 1.25× faster |
| log | 1,024 elements | 3,612.0 | 2,883.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,050.0 | 11,950.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 114.0 | 90.5 | 1.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,485.0 | 21,775.0 | 1.26× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 370.0 | 293.0 | 1.26× faster |
| Array method: ravel | 3 elements | 113.9 | 90.1 | 1.26× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 45,947.5 | 36,161.0 | 1.27× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 337.5 | 264.5 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| sqrt | 1,024 elements | 574.4 | 447.7 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.0 | 21,090.0 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 380.0 | 1.29× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 380.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,400.0 | 1.29× faster |
| floor | 1,024 elements | 369.5 | 284.8 | 1.30× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,765.5 | 3,670.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| nvarray | 3 elements | 128.5 | 98.6 | 1.30× faster |
| operator.right shift | 1,024 elements | 609.6 | 465.9 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,339.5 | 1,022.7 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 9,935.0 | 1.31× faster |
| sqrt out | 512 elements | 480.0 | 365.0 | 1.32× faster |
| random.rand | 1,024 elements | 3,870.0 | 2,933.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| ceil | 1,024 elements | 363.6 | 275.4 | 1.32× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,905.0 | 21,120.0 | 1.32× faster |
| Array method: reshape | 3 elements | 168.0 | 126.9 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 4,000.0 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,540.0 | 20,030.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 330,860.0 | 249,005.5 | 1.33× faster |
| absolute | 1,024 elements | 386.7 | 290.2 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 750.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 750.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 377.5 | 283.0 | 1.33× faster |
| unique | 1,024 elements | 8,283.5 | 6,205.6 | 1.33× faster |
| nvarray | 1,024 elements | 202.7 | 151.3 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 970.0 | 1.34× faster |
| logical xor | 1,024 elements | 871.2 | 649.2 | 1.34× faster |
| trunc | 1,024 elements | 410.0 | 305.5 | 1.34× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,355.0 | 21,070.0 | 1.35× faster |
| empty | 1,024 elements | 149.9 | 111.2 | 1.35× faster |
| hypot | 1,024 elements | 4,222.5 | 3,131.8 | 1.35× faster |
| integer negative | 1,024 elements, int64 | 384.9 | 284.9 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 340.0 | 1.35× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 348.0 | 257.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,323.0 | 1,702.0 | 1.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,680.0 | 21,005.0 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 930.0 | 1.37× faster |
| Column-major output: add | 16 × 8, float64, transposed | 371.0 | 271.0 | 1.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,235.0 | 20,595.0 | 1.37× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 372.5 | 271.5 | 1.37× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 398.5 | 290.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 320.0 | 1.38× faster |
| isfinite | 1,024 elements | 375.0 | 272.5 | 1.38× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 1,300.0 | 1.38× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,832.5 | 7,866.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| isinf | 1,024 elements | 377.0 | 272.5 | 1.38× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,590.0 | 1.38× faster |
| isnan | 1,024 elements | 390.5 | 281.5 | 1.39× faster |
| negative | 1,024 elements | 373.0 | 268.1 | 1.39× faster |
| Output reuse: exp | 512 × 3, float64 | 4,955.0 | 3,560.0 | 1.39× faster |
| exp | 1,024 elements | 3,172.5 | 2,272.5 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,967.0 | 2,122.7 | 1.40× faster |
| abs | 1,024 elements | 393.2 | 281.2 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 8,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Column-major output: square | 16 × 8, float64, transposed | 333.5 | 237.5 | 1.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,350.0 | 20,155.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,740.0 | 9,745.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,950.0 | 1.41× faster |
| square | 1,024 elements | 416.5 | 295.0 | 1.41× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 406.0 | 287.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 8,000.0 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| zeros | 3 elements | 128.8 | 91.1 | 1.41× faster |
| add | 1,024 elements | 440.8 | 311.4 | 1.42× faster |
| count nonzero | 1,024 elements | 516.5 | 364.5 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 365.5 | 257.0 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,055.0 | 1,444.5 | 1.42× faster |
| argmax | 1,024 elements | 1,060.5 | 743.5 | 1.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.5 | 334.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,320.0 | 9,335.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 7,700.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 7,700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.0 | 252.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,183.4 | 826.0 | 1.43× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,508.0 | 8,016.5 | 1.44× faster |
| integer less equal | 1,024 elements, int64 | 394.0 | 274.3 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,190.0 | 1.44× faster |
| empty | 3 elements | 124.4 | 86.4 | 1.44× faster |
| mod | 3 elements | 249.5 | 172.4 | 1.45× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 365.0 | 252.0 | 1.45× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 466,370.6 | 321,799.5 | 1.45× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 379.5 | 261.5 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.0 | 253.5 | 1.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,434.5 | 7,180.5 | 1.45× faster |
| random.seed | seed value | 1,386.5 | 952.5 | 1.46× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,067.0 | 3,474.0 | 1.46× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 376,953.5 | 257,697.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 395.0 | 270.0 | 1.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 540.0 | 1.46× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,629.0 | 1,113.0 | 1.46× faster |
| integer operator.negative | 1,024 elements, int64 | 388.5 | 265.4 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,216.9 | 831.0 | 1.46× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 370.5 | 252.5 | 1.47× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 118,659.0 | 80,783.5 | 1.47× faster |
| rint | 1,024 elements | 407.0 | 277.0 | 1.47× faster |
| multiply | 1,024 elements | 444.0 | 302.1 | 1.47× faster |
| Column-major output: add | 16 × 8, int64, transposed | 356.0 | 242.0 | 1.47× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 355.0 | 241.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 361.0 | 244.5 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,620.0 | 2,450.0 | 1.48× faster |
| greater equal | 1,024 elements | 404.8 | 273.6 | 1.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.6 | 150.9 | 1.48× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,470.0 | 3,682.5 | 1.49× faster |
| subtract | 1,024 elements | 442.8 | 297.8 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,890.6 | 1,271.5 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 390.0 | 1.49× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 335.0 | 225.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 470.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,340.0 | 3,582.0 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,958.5 | 3,323.5 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 3,920.0 | 1.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 735.0 | 1.50× faster |
| deg2rad | 3 elements | 214.9 | 143.5 | 1.50× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 838.5 | 559.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 660.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,936.0 | 1,288.6 | 1.50× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 329.0 | 218.5 | 1.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 670.0 | 1.51× faster |
| sign | 1,024 elements | 705.7 | 467.9 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,250.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 458.1 | 302.7 | 1.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 740.0 | 1.51× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 481,149.1 | 317,840.5 | 1.51× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 395.5 | 260.5 | 1.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 372.5 | 245.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,619.4 | 1,063.6 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,616.9 | 1,061.9 | 1.52× faster |
| float64 | scalar 3 | 125.0 | 82.0 | 1.52× faster |
| Array method: astype | 1,024 elements | 456.0 | 299.0 | 1.53× faster |
| add | 3 elements | 244.8 | 160.5 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,840.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.8 | 275.6 | 1.53× faster |
| multiply | 3 elements | 254.3 | 166.5 | 1.53× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 334.0 | 218.5 | 1.53× faster |
| array | 3 elements | 217.4 | 142.2 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,700.0 | 1.53× faster |
| logical not | 1,024 elements | 683.6 | 446.6 | 1.53× faster |
| divmod | 1,024 elements | 5,448.7 | 3,558.7 | 1.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,630.7 | 1,062.9 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 445.0 | 290.0 | 1.53× faster |
| less | 1,024 elements | 406.7 | 265.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,400.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,800.0 | 1.54× faster |
| less equal | 1,024 elements | 410.9 | 267.0 | 1.54× faster |
| iterable | 3 elements | 112.5 | 73.0 | 1.54× faster |
| iterable | 1,024 elements | 112.5 | 73.0 | 1.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,295.0 | 840.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 425.3 | 275.8 | 1.54× faster |
| float64 | scalar 1,024 | 125.0 | 81.0 | 1.54× faster |
| power | 3 elements | 273.3 | 176.9 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 7,700.0 | 1.55× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 340.0 | 220.0 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 402.8 | 260.6 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 403.4 | 259.8 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.0 | 7,500.0 | 1.55× faster |
| pow | 3 elements | 273.9 | 176.2 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,300.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 421.8 | 271.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 970.0 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 5,098.0 | 3,273.5 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 795.0 | 510.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,700.0 | 1,730.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| bitwise invert | 1,024 elements | 442.5 | 282.0 | 1.57× faster |
| integer abs | 1,024 elements, int64 | 433.8 | 276.4 | 1.57× faster |
| greater | 1,024 elements | 428.9 | 273.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,124.5 | 9,623.0 | 1.57× faster |
| integer add | 1,024 elements, int64 | 495.5 | 315.2 | 1.57× faster |
| radians | 3 elements | 215.6 | 136.6 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,200.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,400.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 3,330.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 6,000.0 | 1.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,600.0 | 1.59× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 320.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,900.0 | 1.59× faster |
| equal | 1,024 elements | 414.4 | 259.7 | 1.60× faster |
| floor divide | 1,024 elements | 4,838.4 | 3,031.8 | 1.60× faster |
| around.decimals | 1,024 elements | 2,179.5 | 1,364.5 | 1.60× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,852.0 | 15,548.5 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 799.9 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 799.9 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 500.0 | 1.60× faster |
| remainder | 3 elements | 261.9 | 163.6 | 1.60× faster |
| Array method: all | 1,024 elements | 782.9 | 488.0 | 1.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,820.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,900.0 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 415.0 | 258.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 604.7 | 375.2 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,201.0 | 1,364.5 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 417.4 | 258.7 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,200.0 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,660.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,800.0 | 1.62× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 550.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| left shift | 1,024 elements | 515.7 | 318.4 | 1.62× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 842.5 | 519.5 | 1.62× faster |
| take | 1,024 elements | 1,347.0 | 830.5 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.8 | 257.8 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 6,000.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 280.0 | 1.62× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,225.0 | 4,440.1 | 1.63× faster |
| not equal | 1,024 elements | 444.4 | 272.7 | 1.63× faster |
| integer maximum | 1,024 elements, int64 | 421.1 | 257.6 | 1.63× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,518.5 | 3,987.5 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 420.9 | 257.2 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 6,500.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,500.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| random.uniform | 1,024 elements | 4,876.5 | 2,969.5 | 1.64× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 310.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,500.0 | 1.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 675.0 | 410.0 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 675.0 | 410.0 | 1.65× faster |
| invert | 1,024 elements | 442.2 | 268.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: fmax | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| subtract | 3 elements | 253.2 | 152.5 | 1.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,217.5 | 7,960.5 | 1.66× faster |
| Array method: copy | 3 elements | 172.7 | 103.8 | 1.66× faster |
| Array method: flatten | 3 elements | 173.1 | 103.9 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 999.9 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| fabs | 3 elements | 230.0 | 138.0 | 1.67× faster |
| trunc | 3 elements | 236.0 | 141.5 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 433.7 | 259.9 | 1.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,850.0 | 3,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,850.0 | 3,500.0 | 1.67× faster |
| bitwise not | 1,024 elements | 449.4 | 268.8 | 1.67× faster |
| integer absolute | 1,024 elements, int64 | 445.4 | 266.4 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.2 | 294.8 | 1.67× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,454.5 | 7,443.5 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 496.0 | 296.3 | 1.67× faster |
| mod | 1,024 elements | 5,114.4 | 3,051.1 | 1.68× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,271.0 | 1,950.0 | 1.68× faster |
| remainder | 1,024 elements | 5,131.6 | 3,058.7 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.0 | 288.4 | 1.68× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| operator.xor | 1,024 elements | 517.0 | 306.7 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 661.6 | 390.8 | 1.69× faster |
| operator.left shift | 1,024 elements | 559.2 | 329.9 | 1.70× faster |
| bitwise or | 1,024 elements | 493.7 | 291.1 | 1.70× faster |
| Array method: flatten | 1,024 elements | 328.8 | 193.6 | 1.70× faster |
| bitwise and | 1,024 elements | 516.9 | 304.1 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 730.0 | 1.71× faster |
| argmin | 1,024 elements | 1,067.5 | 623.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 2,682.8 | 1,559.8 | 1.72× faster |
| integer operator.absolute | 1,024 elements, int64 | 450.9 | 262.0 | 1.72× faster |
| floor divide | 3 elements | 252.5 | 146.5 | 1.72× faster |
| logical xor | 3 elements | 245.8 | 142.6 | 1.72× faster |
| logical or | 1,024 elements | 751.1 | 435.6 | 1.72× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 711.5 | 412.5 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 457.1 | 264.7 | 1.73× faster |
| bitwise xor | 1,024 elements | 501.8 | 290.2 | 1.73× faster |
| vecdot | 1,024 elements | 851.5 | 492.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 3,200.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 1,170.0 | 1.74× faster |
| Output reuse: sqrt | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,735.0 | 13,087.5 | 1.74× faster |
| Array method: copy | 1,024 elements | 341.7 | 196.6 | 1.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 2,100.0 | 1.74× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 502.5 | 289.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| integer add | 3 elements, int64 | 240.5 | 138.2 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 423.7 | 243.3 | 1.74× faster |
| count nonzero | 16,384 values, packed bool | 799.5 | 458.5 | 1.74× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 497,816.6 | 284,879.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 385.0 | 220.0 | 1.75× faster |
| fmax | 3 elements | 266.0 | 152.0 | 1.75× faster |
| sqrt out | 8 elements | 290.0 | 165.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 330.0 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,513.0 | 1,997.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 710.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.8 | 258.6 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| fromiter | 3 elements | 439.0 | 247.5 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,727.5 | 6,594.5 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,360.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,266.8 | 2,397.4 | 1.78× faster |
| 2D vector addition | pre-existing rows | 278.4 | 156.4 | 1.78× faster |
| isclose | 128 × 128, strided float64, broadcast column | 46,160.0 | 25,867.0 | 1.78× faster |
| signbit | 1,024 elements | 353.5 | 198.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| degrees | 3 elements | 216.8 | 121.4 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 264.9 | 147.8 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,800.0 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.2 | 149.7 | 1.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.6 | 147.1 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,100.0 | 1.80× faster |
| square | 3 elements | 240.0 | 133.0 | 1.80× faster |
| arcsinh | 3 elements | 250.0 | 138.5 | 1.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| fmin | 3 elements | 271.0 | 150.0 | 1.81× faster |
| rad2deg | 3 elements | 217.0 | 120.1 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 6,800.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 268.8 | 148.3 | 1.81× faster |
| logical or | 3 elements | 247.5 | 136.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| sinh | 3 elements | 255.5 | 140.5 | 1.82× faster |
| ndim | 3 elements | 161.0 | 88.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| integer subtract | 3 elements, int64 | 239.5 | 131.2 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| integer multiply | 3 elements, int64 | 239.7 | 131.1 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 6,500.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 1,024 elements | 161.5 | 88.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 6,100.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| arctan2 | 3 elements | 256.2 | 138.6 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 5,700.0 | 1.85× faster |
| Output reuse: logical not | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,450.0 | 1.85× faster |
| concatenate | 1,024 elements | 776.5 | 418.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 3,500.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 280.0 | 1.86× faster |
| log10 | 3 elements | 243.5 | 131.0 | 1.86× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,000.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 6,500.0 | 1.86× faster |
| signbit | 3 elements | 236.0 | 126.5 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 98.5 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 291.6 | 156.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| divide | 3 elements | 248.6 | 132.9 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| arcsin | 3 elements | 241.0 | 128.0 | 1.88× faster |
| expm1 | 3 elements | 236.5 | 125.5 | 1.88× faster |
| empty like | 3 elements | 222.5 | 118.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| integer divmod | 3 elements, int64 | 542.8 | 287.1 | 1.89× faster |
| frombuffer.writable | 3 elements | 185.5 | 98.0 | 1.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,186.5 | 4,316.0 | 1.90× faster |
| operator.divmod | 3 elements | 601.8 | 317.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| concatenate | 3 elements | 419.0 | 220.0 | 1.90× faster |
| isfinite | 3 elements | 237.5 | 124.5 | 1.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,477.8 | 773.7 | 1.91× faster |
| Array method: astype | 3 elements | 220.8 | 115.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 3,400.0 | 1.91× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,076.0 | 25,631.5 | 1.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,285.7 | 669.7 | 1.92× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,456.0 | 6,487.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| isinf | 3 elements | 241.5 | 125.5 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,354.0 | 1,221.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 700.0 | 1.93× faster |
| bitwise or | 3 elements | 239.2 | 123.9 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,496.1 | 774.6 | 1.93× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 220.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| true divide | 3 elements | 252.4 | 130.2 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,503.0 | 774.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,229.2 | 633.1 | 1.94× faster |
| isnan | 3 elements | 241.5 | 124.0 | 1.95× faster |
| log | 3 elements | 242.0 | 124.0 | 1.95× faster |
| integer power | 3 elements, int64 | 238.3 | 122.1 | 1.95× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,402.0 | 1,741.0 | 1.95× faster |
| integer pow | 3 elements, int64 | 238.3 | 121.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,400.0 | 1.96× faster |
| log2 | 3 elements | 243.0 | 123.5 | 1.97× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,780.0 | 15,130.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,181.3 | 600.1 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,435.5 | 727.0 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 455.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 118.0 | 1.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 540.0 | 1.98× faster |
| normalize | 1,024 elements | 1,852.9 | 932.7 | 1.99× faster |
| integer divide | 1,024 elements, int64 | 1,265.9 | 636.3 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 5,500.0 | 1.99× faster |
| greater | 3 elements | 247.5 | 123.9 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 999.5 | 500.0 | 2.00× faster |
| floor | 3 elements | 229.7 | 114.9 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 240.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| exp | 3 elements | 240.5 | 120.0 | 2.00× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,498.5 | 25,098.5 | 2.01× faster |
| logical and | 3 elements | 248.6 | 123.3 | 2.02× faster |
| copy | 1,024 elements | 475.0 | 235.5 | 2.02× faster |
| squared length | 16,384 values, packed bool | 807.0 | 400.0 | 2.02× faster |
| log1p | 3 elements | 259.5 | 128.5 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,943.2 | 1,952.4 | 2.02× faster |
| integer less | 3 elements, int64 | 254.1 | 125.6 | 2.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,925.0 | 14,290.0 | 2.02× faster |
| column stack | 1,024 elements | 1,693.0 | 836.0 | 2.03× faster |
| less | 3 elements | 253.2 | 125.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,130.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 404.5 | 199.5 | 2.03× faster |
| arctan | 3 elements | 252.5 | 124.5 | 2.03× faster |
| bitwise xor | 3 elements | 244.8 | 120.7 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 315.0 | 2.03× faster |
| bitwise and | 3 elements | 248.1 | 121.9 | 2.04× faster |
| integer not equal | 3 elements, int64 | 241.4 | 118.3 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 5,850.0 | 2.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,050.0 | 3,450.0 | 2.04× faster |
| integer less equal | 3 elements, int64 | 240.0 | 117.4 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 264.1 | 129.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,905.0 | 3,370.0 | 2.05× faster |
| integer greater | 3 elements, int64 | 255.6 | 124.7 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| fmin.different | 3 elements | 239.0 | 116.5 | 2.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 467.0 | 227.5 | 2.05× faster |
| ceil | 3 elements | 220.1 | 106.8 | 2.06× faster |
| unique: return counts | 512 elements | 7,670.0 | 3,720.0 | 2.06× faster |
| integer equal | 3 elements, int64 | 243.3 | 118.0 | 2.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| tan | 3 elements | 217.6 | 105.2 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 263.7 | 127.4 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| not equal | 3 elements | 258.3 | 124.5 | 2.07× faster |
| right shift | 3 elements | 249.2 | 120.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| hypot | 3 elements | 249.4 | 119.9 | 2.08× faster |
| left shift | 3 elements | 248.0 | 119.2 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 265.6 | 127.3 | 2.09× faster |
| integer remainder | 3 elements, int64 | 239.5 | 114.7 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 250.5 | 119.9 | 2.09× faster |
| equal | 3 elements | 247.6 | 118.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 240.2 | 114.8 | 2.09× faster |
| integer maximum | 3 elements, int64 | 238.1 | 113.7 | 2.09× faster |
| sin | 3 elements | 230.0 | 109.6 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 730.0 | 2.11× faster |
| less equal | 3 elements | 262.5 | 124.4 | 2.11× faster |
| integer minimum | 3 elements, int64 | 239.6 | 113.5 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 272.6 | 129.1 | 2.11× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 435.0 | 206.0 | 2.11× faster |
| cos | 3 elements | 221.3 | 104.5 | 2.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 840.0 | 2.12× faster |
| copy | 3 elements | 308.5 | 145.5 | 2.12× faster |
| empty like | 1,024 elements | 253.5 | 119.5 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 259.7 | 122.4 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,200.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 7,200.0 | 2.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,480.0 | 14,340.0 | 2.13× faster |
| size | 1,024 elements | 197.5 | 92.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| where | 1,024 elements | 1,059.2 | 495.4 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 1,800.0 | 2.14× faster |
| isscalar | 3 elements | 537.0 | 251.0 | 2.14× faster |
| size | 3 elements | 197.0 | 92.0 | 2.14× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 694.0 | 324.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,215.0 | 15,030.0 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| sign | 3 elements | 218.2 | 101.7 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.6 | 188.4 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 6,900.0 | 2.15× faster |
| integer greater equal | 3 elements, int64 | 256.0 | 118.9 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 228.8 | 106.1 | 2.16× faster |
| integer abs | 3 elements, int64 | 226.6 | 105.0 | 2.16× faster |
| greater equal | 3 elements | 254.7 | 118.0 | 2.16× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 972.0 | 450.0 | 2.16× faster |
| absolute | 3 elements | 226.3 | 104.7 | 2.16× faster |
| bitwise invert | 3 elements | 215.7 | 99.7 | 2.16× faster |
| integer absolute | 3 elements, int64 | 214.8 | 99.2 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| invert | 3 elements | 227.0 | 104.7 | 2.17× faster |
| bitwise not | 3 elements | 227.5 | 104.9 | 2.17× faster |
| isscalar | 1,024 elements | 537.0 | 247.5 | 2.17× faster |
| logical not | 3 elements | 226.8 | 104.5 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 273.3 | 125.9 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,150.0 | 2.17× faster |
| operator.xor | 3 elements | 273.9 | 125.8 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,750.0 | 5,850.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.0 | 540.0 | 2.19× faster |
| rint | 3 elements | 234.0 | 107.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| arccos | 3 elements | 224.3 | 102.4 | 2.19× faster |
| minimum | 3 elements | 257.1 | 117.3 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.7 | 121.0 | 2.20× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 414.0 | 188.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 6,900.0 | 2.20× faster |
| 3D vector absolute value | pre-existing rows | 226.8 | 102.8 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,300.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 419.0 | 189.5 | 2.21× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,870.5 | 22,070.5 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.6 | 121.3 | 2.21× faster |
| operator.right shift | 3 elements | 271.1 | 122.2 | 2.22× faster |
| operator.floordiv | 3 elements | 266.3 | 119.9 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 890.0 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 260.8 | 117.2 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,300.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 226.7 | 101.6 | 2.23× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,656.5 | 7,010.0 | 2.23× faster |
| maximum | 3 elements | 264.7 | 118.4 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 380.5 | 169.5 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 458.5 | 204.1 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,118.5 | 937.5 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 263.4 | 116.4 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 264.8 | 117.0 | 2.26× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 755.0 | 333.5 | 2.26× faster |
| sqrt | 3 elements | 217.9 | 96.2 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 262.2 | 115.6 | 2.27× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 842.0 | 370.5 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 550.0 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 263.8 | 116.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 265.3 | 116.5 | 2.28× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 920.0 | 2.28× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| positive | 3 elements | 228.4 | 99.9 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| atleast 1d | 1,024 elements | 215.5 | 94.0 | 2.29× faster |
| abs | 3 elements | 219.7 | 95.8 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 266.4 | 115.8 | 2.30× faster |
| negative | 3 elements | 217.6 | 94.3 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| copysign | 3 elements | 258.5 | 112.0 | 2.31× faster |
| atleast 1d | 3 elements | 217.0 | 94.0 | 2.31× faster |
| copysign | 1,024 elements | 732.0 | 317.0 | 2.31× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 404.5 | 175.0 | 2.31× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,855.5 | 2,100.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| operator.left shift | 3 elements | 274.4 | 118.6 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 562.5 | 242.0 | 2.32× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,651.0 | 3,287.0 | 2.33× faster |
| column stack | 3 elements | 1,134.0 | 486.5 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,995.0 | 3,415.0 | 2.34× faster |
| arange | 3 elements | 274.8 | 117.2 | 2.34× faster |
| integer operator.absolute | 3 elements, int64 | 232.1 | 98.9 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| atleast 2d | 3 elements | 400.5 | 169.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,050.0 | 2.37× faster |
| result type | 3 elements | 166.0 | 70.0 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| reshape | 1,024 elements | 513.5 | 215.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| result type | 1,024 elements | 166.1 | 69.6 | 2.39× faster |
| frombuffer | 1,024 elements | 218.5 | 91.5 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| atleast 2d | 1,024 elements | 404.0 | 169.0 | 2.39× faster |
| bincount | 3 elements | 247.5 | 103.5 | 2.39× faster |
| unravel index | 3 elements | 511.0 | 213.5 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 227.5 | 95.0 | 2.39× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,268.0 | 1,362.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Array method: min | 3 elements | 363.8 | 151.3 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| Array method: max | 3 elements | 362.1 | 150.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| frombuffer | 3 elements | 220.0 | 91.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| amin | 1,024 elements | 1,058.3 | 437.0 | 2.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 999.5 | 412.5 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 4,100.0 | 2.43× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 630.0 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 237.4 | 97.7 | 2.43× faster |
| searchsorted | 1,024 elements | 9,136.0 | 3,756.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| nanmax | 1,024 elements, finite/NaN | 1,904.0 | 781.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 650.0 | 2.45× faster |
| vstack | 1,024 elements | 1,715.0 | 700.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 776.0 | 316.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| amax | 1,024 elements | 1,019.8 | 414.3 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| unravel index | 1,024 elements | 1,819.5 | 735.5 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 246.7 | 99.5 | 2.48× faster |
| bool | scalar 3 | 184.5 | 74.0 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 965.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 232.6 | 92.7 | 2.51× faster |
| bool | scalar 1,024 | 184.5 | 73.5 | 2.51× faster |
| 3D vector unary plus | pre-existing rows | 234.0 | 93.2 | 2.51× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,566.0 | 5,792.5 | 2.51× faster |
| vstack | 3 elements | 1,302.0 | 517.5 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,550.0 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,215.0 | 480.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 236.1 | 93.2 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 450.0 | 2.53× faster |
| Array method: prod | 3 elements | 447.5 | 176.5 | 2.54× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 390.0 | 2.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 760.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,450.0 | 4,900.0 | 2.54× faster |
| full | 1,024 elements | 750.0 | 295.0 | 2.54× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 680.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 7,000.0 | 2,740.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,303.0 | 509.5 | 2.56× faster |
| diag | 32 elements | 991.5 | 387.5 | 2.56× faster |
| around.decimals | 3 elements | 1,600.0 | 623.5 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| nanmin | 1,024 elements, finite/NaN | 1,873.0 | 728.0 | 2.57× faster |
| shape | 3 elements | 183.0 | 71.0 | 2.58× faster |
| integer operator.positive | 1,024 elements, int64 | 484.1 | 187.5 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| round.decimals | 3 elements | 1,630.5 | 626.5 | 2.60× faster |
| diag | 3 elements | 748.5 | 287.5 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.0 | 310.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 860.0 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 470.0 | 2.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,805.5 | 39,610.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 247.2 | 94.2 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,570.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 690.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,800.0 | 2.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 670.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 810.0 | 2.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| diagonal | 1 × 3 | 499.5 | 189.0 | 2.64× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| clip | 1,024 elements | 1,618.3 | 611.6 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| reshape | 3 elements | 512.5 | 193.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,972.0 | 6,010.5 | 2.66× faster |
| array equal | 1,024 elements | 1,090.5 | 409.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.0 | 4,600.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,680.0 | 1,380.0 | 2.67× faster |
| interp.periodic | 1,024 elements | 24,910.0 | 9,337.5 | 2.67× faster |
| diagonal | 32 × 32 | 507.0 | 189.5 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.0 | 6,380.0 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 500.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| nonzero | 3 elements | 411.5 | 152.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 16 × 64 | 309.5 | 114.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 870.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 250.7 | 91.9 | 2.73× faster |
| ones | 1,024 elements | 776.2 | 284.4 | 2.73× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| transpose | 1 × 3 | 312.5 | 114.0 | 2.74× faster |
| all | 1,024 elements | 1,290.6 | 470.5 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,440.0 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| divmod | 3 elements | 570.8 | 207.3 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,600.0 | 2.76× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,296.0 | 829.5 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,000.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| full like | 1,024 elements | 905.5 | 325.5 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 510.0 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Array method: any | 3 elements | 728.0 | 260.0 | 2.80× faster |
| eye | 2 × 2 | 795.0 | 283.5 | 2.80× faster |
| count nonzero | 3 elements | 230.0 | 82.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 313.0 | 111.5 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,185.0 | 6,105.0 | 2.81× faster |
| eye | 32 × 32 | 1,081.5 | 382.5 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| outer | 1,024 elements | 6,522.5 | 2,283.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,544.5 | 19,770.0 | 2.86× faster |
| stack | 1,024 elements | 1,760.2 | 614.7 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,150.0 | 1,100.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 590.0 | 2.86× faster |
| array equiv | 3 elements | 1,049.0 | 366.0 | 2.87× faster |
| Output reuse: std | 512 × 3, float64 | 14,775.0 | 5,155.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| arange | 1,024 elements | 626.8 | 217.7 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| flip | 1,024 elements | 344.5 | 119.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,685.0 | 580.5 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| intp | scalar 1,024 | 211.5 | 72.5 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 760.0 | 2.93× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,071.0 | 1,046.5 | 2.93× faster |
| squared distance | 1,024 elements | 1,319.6 | 448.2 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| flip | 3 elements | 346.0 | 117.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| int64 | scalar 1,024 | 213.0 | 71.5 | 2.98× faster |
| Output reuse: sum | 512 × 3, float64 | 5,105.0 | 1,710.0 | 2.99× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,635.0 | 547.5 | 2.99× faster |
| sort | 3 elements, non-monotonic | 577.5 | 193.0 | 2.99× faster |
| int64 | scalar 3 | 215.5 | 72.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,664.5 | 553.0 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,950.0 | 2,300.0 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 490.0 | 3.04× faster |
| intp | scalar 3 | 217.5 | 71.5 | 3.04× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 630.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,300.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,350.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| diff | 1,024 elements | 1,662.0 | 536.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,800.0 | 4,770.0 | 3.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 625.0 | 3.10× faster |
| trace | 1 × 3 | 750.0 | 241.5 | 3.11× faster |
| random.randint | 1,024 elements | 9,252.5 | 2,979.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| trace | 32 × 32 | 779.0 | 250.0 | 3.12× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,875.0 | 4,770.0 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 3,525.0 | 1,130.0 | 3.12× faster |
| squeeze | 1 × 3 | 237.5 | 76.0 | 3.12× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 460.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 3,550.0 | 3.14× faster |
| fliplr | 1,024 elements | 276.5 | 88.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 417.0 | 132.5 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 680.0 | 3.16× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 610.0 | 3.16× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,301.0 | 1,042.5 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 3 elements | 279.0 | 88.0 | 3.17× faster |
| stack | 3 elements | 1,322.6 | 416.8 | 3.17× faster |
| positive | 1,024 elements | 611.0 | 192.1 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 4,700.0 | 3.18× faster |
| Arguments: interp period | 512 elements | 9,670.0 | 3,040.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,080.0 | 4,725.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 424.5 | 133.0 | 3.19× faster |
| Array method: sum | 1,024 elements | 539.7 | 168.8 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| matmul | 1,024 elements | 885.4 | 276.0 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 472.9 | 147.4 | 3.21× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| array equal | 3 elements | 857.0 | 266.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| matmul | 3 elements | 455.5 | 141.2 | 3.23× faster |
| round | 1,024 elements | 902.2 | 279.3 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 660.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.5 | 156.8 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 18,511.0 | 5,692.4 | 3.25× faster |
| around | 1,024 elements | 919.5 | 281.5 | 3.27× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,110.0 | 644.0 | 3.28× faster |
| ix  | 1,024 elements | 1,766.8 | 539.0 | 3.28× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.0 | 155.5 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| squared length | 128 values, stepped bool | 224.0 | 67.5 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 540.0 | 3.32× faster |
| ix  | 3 elements | 1,660.9 | 498.4 | 3.33× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.0 | 157.5 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 670.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| broadcast arrays | 1,024 elements | 975.5 | 290.0 | 3.36× faster |
| Array method: any | 1,024 elements | 878.0 | 260.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| random.rand | 3 elements | 438.0 | 129.5 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.3 | 159.2 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,680.0 | 495.0 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.0 | 595.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| cumprod | 1,024 elements | 4,496.3 | 1,315.9 | 3.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 855.0 | 250.0 | 3.42× faster |
| broadcast arrays | 3 elements | 949.0 | 277.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| flatnonzero | 3 elements | 755.0 | 219.0 | 3.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,005.0 | 290.0 | 3.47× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,220.0 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 539.0 | 155.4 | 3.47× faster |
| moveaxis | 1 × 3 | 2,035.5 | 585.5 | 3.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,993.0 | 1,436.0 | 3.48× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,575.0 | 6,490.0 | 3.48× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| Array method: sum | 3 elements | 370.2 | 105.7 | 3.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 1,340.0 | 3.51× faster |
| Array method: prod | 1,024 elements | 1,738.5 | 493.0 | 3.53× faster |
| diff | 3 elements | 1,356.5 | 384.5 | 3.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 1,970.0 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.7 | 152.5 | 3.54× faster |
| meshgrid | two 32-element vectors | 8,064.5 | 2,277.5 | 3.54× faster |
| moveaxis | 16 × 64 | 2,072.0 | 584.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 685.0 | 3.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 528.4 | 148.6 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.0 | 149.8 | 3.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| nonzero | 1,024 elements | 2,304.5 | 645.5 | 3.57× faster |
| ones like | 1,024 elements | 1,078.5 | 302.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.0 | 115.9 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 564.0 | 156.4 | 3.61× faster |
| identity | 32 × 32 | 1,486.0 | 412.0 | 3.61× faster |
| distance | 1,024 elements | 1,828.4 | 506.6 | 3.61× faster |
| squared length | 128 values, packed bool | 193.5 | 53.5 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,550.0 | 3.63× faster |
| 3D vector addition | indexed row, tuple as right operand | 569.8 | 157.1 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 800.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,985.0 | 2,470.0 | 3.64× faster |
| count nonzero | 128 values, packed bool | 198.5 | 54.5 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 521.8 | 143.1 | 3.65× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 775.5 | 212.5 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.5 | 150.9 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 543.0 | 148.5 | 3.66× faster |
| ravel multi index | 3 elements | 624.5 | 170.5 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 474.2 | 129.2 | 3.67× faster |
| integer true divide | 3 elements, int64 | 528.4 | 143.8 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 555.6 | 150.9 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 570.0 | 3.68× faster |
| integer divide | 3 elements, int64 | 517.7 | 140.4 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 564.6 | 152.8 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 50,493.0 | 13,625.0 | 3.71× faster |
| where | 3 elements | 485.8 | 130.9 | 3.71× faster |
| vecdot | 3 elements | 414.0 | 111.5 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 878.0 | 236.0 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,070.0 | 1,360.0 | 3.73× faster |
| Output reuse: var | 512 × 3, float64 | 14,250.0 | 3,820.0 | 3.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,825.0 | 1,020.0 | 3.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 160.0 | 3.75× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,650.5 | 1,238.0 | 3.76× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,075.0 | 1,350.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,750.0 | 3.77× faster |
| hstack | 1,024 elements | 1,345.1 | 356.4 | 3.77× faster |
| linspace: retstep=True | 512 samples | 3,285.0 | 870.0 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 445.2 | 117.9 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.3 | 117.6 | 3.79× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,223.0 | 46,783.5 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| fromiter | 1,024 elements | 13,599.0 | 3,574.0 | 3.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,683.5 | 439.5 | 3.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 455.5 | 118.8 | 3.83× faster |
| operator.matmul | 1,024 elements | 873.0 | 227.5 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 571.8 | 148.9 | 3.84× faster |
| identity | 2 × 2 | 1,195.5 | 311.0 | 3.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 431.1 | 112.1 | 3.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,499.0 | 3,239.5 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 456.3 | 117.8 | 3.87× faster |
| 2D vector addition | existing row, tuple as left operand | 444.9 | 114.8 | 3.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,320.0 | 3,695.0 | 3.88× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,521.0 | 46,278.5 | 3.88× faster |
| flatnonzero | 1,024 elements | 2,704.0 | 696.0 | 3.89× faster |
| radians | 1,024 elements | 1,195.3 | 307.6 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 442.5 | 113.7 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 899.0 | 230.5 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 999.9 | 3.90× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 852.5 | 218.5 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector addition | existing row, tuple as left operand | 469.2 | 119.7 | 3.92× faster |
| broadcast shapes | 3 elements | 916.0 | 233.5 | 3.92× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,350.0 | 3,655.0 | 3.93× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,698.5 | 432.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| deg2rad | 1,024 elements | 1,252.2 | 318.7 | 3.93× faster |
| Array method: all | 3 elements | 611.2 | 155.4 | 3.93× faster |
| rollaxis | 16 × 64 | 506.5 | 128.5 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.5 | 113.2 | 3.94× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,692.5 | 429.0 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| expand dims | 3 elements | 1,208.0 | 306.0 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.1 | 112.2 | 3.95× faster |
| 3D vector addition | existing row, tuple as right operand | 468.8 | 118.7 | 3.95× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 488.0 | 123.5 | 3.95× faster |
| rollaxis | 1 × 3 | 508.0 | 128.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,550.0 | 1,150.0 | 3.96× faster |
| Arguments: var correction | 512 × 3, float64 | 14,525.0 | 3,670.0 | 3.96× faster |
| Output reuse: mean | 512 × 3, float64 | 6,200.0 | 1,565.0 | 3.96× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,708.0 | 5,731.5 | 3.96× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,946.0 | 4,252.0 | 3.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.0 | 111.9 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 610.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| dot | 1,024 elements | 818.1 | 204.5 | 4.00× faster |
| inner | 1,024 elements | 919.5 | 229.5 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.5 | 112.4 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 310.0 | 4.03× faster |
| squared length | 1,024 elements | 828.0 | 204.2 | 4.05× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,093.0 | 6,434.5 | 4.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,251.5 | 3,018.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| integer operator.true divide | 3 elements, int64 | 548.3 | 134.6 | 4.07× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,603.0 | 1,126.0 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.1 | 106.0 | 4.12× faster |
| repeat | 1,024 elements | 1,885.5 | 457.0 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.8 | 113.1 | 4.13× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.0 | 2,160.0 | 4.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| expand dims | 1,024 elements | 1,189.5 | 286.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,600.0 | 4.19× faster |
| full | 3 elements | 498.5 | 119.0 | 4.19× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,040.0 | 1,680.0 | 4.19× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,962.5 | 12,400.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,995.0 | 950.0 | 4.21× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,482.0 | 6,297.0 | 4.21× faster |
| full like | 3 elements | 635.5 | 151.0 | 4.21× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 190.0 | 4.21× faster |
| broadcast to | 3 elements | 1,613.0 | 383.0 | 4.21× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.0 | 1,030.0 | 4.21× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,991.5 | 14,698.0 | 4.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 550.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,485.0 | 350.0 | 4.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 660.0 | 4.26× faster |
| broadcast to | 1,024 elements | 1,653.5 | 386.0 | 4.28× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,035.0 | 940.0 | 4.29× faster |
| array split | 1,024 elements | 4,407.0 | 1,022.0 | 4.31× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,691.0 | 391.0 | 4.32× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,450.0 | 3,106.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,355.0 | 770.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,435.0 | 1,015.0 | 4.37× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 185.0 | 4.38× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 117,660.5 | 26,846.5 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,820.0 | 6,340.0 | 4.39× faster |
| interp | 3 elements | 554.0 | 126.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| interp.unordered | 3 elements | 560.5 | 127.0 | 4.41× faster |
| indices | 32 × 32 | 2,388.5 | 539.5 | 4.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,394.0 | 5,056.3 | 4.43× faster |
| 2D vector dot product | pre-existing rows | 358.8 | 81.0 | 4.43× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 530.0 | 4.43× faster |
| array split | 3 elements | 3,801.5 | 857.0 | 4.44× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,180.0 | 2,970.0 | 4.44× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,490.5 | 10,223.5 | 4.45× faster |
| meshgrid | two 3-element vectors | 7,228.0 | 1,619.5 | 4.46× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 670.0 | 4.49× faster |
| Output reuse: stack | 512 × 3, float64 | 4,765.0 | 1,060.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 640.0 | 4.50× faster |
| split | 1,024 elements | 4,970.0 | 1,099.0 | 4.52× faster |
| Array protocol: iter | 1,024 int64 elements | 22,620.5 | 4,999.9 | 4.52× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 190.0 | 4.53× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,915.0 | 6,590.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,140.0 | 5,955.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 280.0 | 4.57× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,835.0 | 6,305.0 | 4.57× faster |
| repeat | 3 elements | 634.5 | 138.5 | 4.58× faster |
| 3D vector dot product | pre-existing rows | 355.0 | 77.3 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| unique: return index | 512 elements | 8,565.0 | 1,860.0 | 4.60× faster |
| operator.matmul | 3 elements | 437.5 | 95.0 | 4.61× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 389.5 | 84.5 | 4.61× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 384.5 | 83.0 | 4.63× faster |
| split | 3 elements | 4,407.0 | 945.5 | 4.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,215.0 | 1,115.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,255.0 | 5,591.0 | 4.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,650.0 | 349.0 | 4.73× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,441.0 | 43,658.0 | 4.73× faster |
| Output reuse: prod | 512 × 3, float64 | 4,580.0 | 965.0 | 4.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| dot | 3 elements | 369.6 | 77.6 | 4.76× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| argwhere | 1,024 elements | 3,732.4 | 777.9 | 4.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 980.0 | 4.82× faster |
| 2D vector cross product | pre-existing rows | 351.1 | 72.6 | 4.84× faster |
| array | 1,024 elements | 18,622.0 | 3,826.2 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 160.0 | 4.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,685.0 | 550.0 | 4.88× faster |
| take | 3 elements | 672.0 | 137.5 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,755.0 | 970.0 | 4.90× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,755.0 | 970.0 | 4.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,305.0 | 1,490.0 | 4.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,995.0 | 610.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,561.0 | 315.5 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 200.0 | 4.95× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 420.0 | 4.95× faster |
| prod | 1,024 elements | 2,332.5 | 470.5 | 4.96× faster |
| isneginf | 1,024 elements | 1,158.0 | 233.0 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,200.0 | 5.00× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,688.0 | 6,529.0 | 5.01× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| rad2deg | 1,024 elements | 1,251.6 | 246.7 | 5.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,725.0 | 930.0 | 5.08× faster |
| degrees | 1,024 elements | 1,195.3 | 234.6 | 5.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,260.0 | 5,330.0 | 5.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,210.0 | 5,310.0 | 5.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,215.0 | 5,310.0 | 5.13× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 340.0 | 5.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,449.9 | 5,310.0 | 5.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,590.0 | 500.0 | 5.18× faster |
| inner | 3 elements | 471.5 | 91.0 | 5.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 240.0 | 5.21× faster |
| Output reuse: sum | 8 × 3, float64 | 1,305.0 | 250.0 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,720.0 | 5.23× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 320.0 | 5.25× faster |
| interp | 1,024 elements | 3,368.0 | 639.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| cross | 1,024 × 3 | 17,030.5 | 3,218.7 | 5.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,480.0 | 5,000.0 | 5.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,580.0 | 5,010.0 | 5.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,560.0 | 5,360.0 | 5.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,885.0 | 540.0 | 5.34× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.0 | 530.0 | 5.36× faster |
| linalg.det | 32 × 32 | 6,375.8 | 1,182.5 | 5.39× faster |
| determinant | 32 × 32 | 6,393.0 | 1,181.9 | 5.41× faster |
| 3D vector squared length | pre-existing rows | 402.0 | 74.3 | 5.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,375.0 | 250.0 | 5.50× faster |
| Array method: mean | 3 elements | 1,389.0 | 252.5 | 5.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,575.0 | 5,370.0 | 5.51× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,520.5 | 37,304.0 | 5.51× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 625.0 | 5.52× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,850.0 | 6,309.5 | 5.52× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.1 | 180.0 | 5.56× faster |
| hstack | 3 elements | 901.8 | 162.0 | 5.57× faster |
| squared length | 3 elements | 394.0 | 70.7 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 280.0 | 5.61× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| 2D vector squared length | pre-existing rows | 397.7 | 69.7 | 5.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 8,960.0 | 1,560.0 | 5.74× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| ravel multi index | 1,024 elements | 3,711.5 | 643.5 | 5.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 235.0 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,175.7 | 203.1 | 5.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| diagflat | 32 elements | 2,615.0 | 451.0 | 5.80× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,744.0 | 1,159.5 | 5.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| argmax | 3 elements | 765.0 | 130.0 | 5.88× faster |
| ones | 3 elements | 541.4 | 92.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| isclose | 1,024 elements | 10,410.5 | 1,767.0 | 5.89× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,407.5 | 1,251.0 | 5.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,330.0 | 1,740.0 | 5.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 320.0 | 5.94× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,937.5 | 1,168.0 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,770.0 | 2,970.0 | 5.98× faster |
| zeros like | 1,024 elements | 922.8 | 153.9 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,060.0 | 1,670.0 | 6.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,625.0 | 1,760.0 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,705.0 | 280.0 | 6.09× faster |
| sum | 1,024 elements | 1,101.2 | 180.4 | 6.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,612.5 | 4,793.0 | 6.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 310.0 | 6.19× faster |
| argmin | 3 elements | 783.5 | 126.5 | 6.19× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,838.5 | 3,950.5 | 6.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| around | 3 elements | 741.0 | 117.5 | 6.31× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 200.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 200.0 | 6.38× faster |
| linspace: dtype=int64 | 8 samples | 3,520.0 | 550.0 | 6.40× faster |
| Arguments: unique options | 512 elements | 16,655.0 | 2,600.0 | 6.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 270.0 | 6.41× faster |
| isposinf | 1,024 elements | 1,499.5 | 234.0 | 6.41× faster |
| ones like | 3 elements | 804.0 | 124.0 | 6.48× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,299.5 | 200.0 | 6.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| random.uniform | 3 elements | 1,196.0 | 182.5 | 6.55× faster |
| diagflat | 3 elements | 2,309.0 | 351.5 | 6.57× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,590.0 | 2,370.0 | 6.58× faster |
| isneginf | 3 elements | 820.0 | 124.0 | 6.61× faster |
| searchsorted | 3 elements | 645.5 | 96.5 | 6.69× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,159.0 | 173.0 | 6.70× faster |
| outer | 3 elements | 1,129.5 | 168.5 | 6.70× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 479.0 | 71.0 | 6.75× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,185.5 | 174.5 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace: dtype=float64 | 8 samples | 3,060.0 | 450.0 | 6.80× faster |
| round | 3 elements | 677.8 | 99.5 | 6.81× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 390.0 | 6.85× faster |
| ptp | 3 elements | 1,434.0 | 209.0 | 6.86× faster |
| linspace | 1,024 elements | 3,339.2 | 485.7 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| unique: return index | 8 elements | 2,850.0 | 410.0 | 6.95× faster |
| argsort | 3 elements, non-monotonic | 921.5 | 132.0 | 6.98× faster |
| fabs | 1,024 elements | 2,149.5 | 307.5 | 6.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,310.0 | 470.0 | 7.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| allclose | 1,024 elements | 11,622.0 | 1,642.5 | 7.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| cumsum | 3 elements | 1,007.0 | 141.5 | 7.12× faster |
| tile | 1,024 elements | 2,299.0 | 322.5 | 7.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| zeros like | 3 elements | 682.9 | 94.0 | 7.26× faster |
| any | 3 elements | 1,190.5 | 163.5 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: interp period | 8 elements | 5,890.0 | 800.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,600.0 | 7.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 250.0 | 7.52× faster |
| prod | 3 elements | 999.5 | 131.5 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 185.0 | 7.62× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,468.0 | 191.0 | 7.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,420.0 | 1,740.0 | 7.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.0 | 230.0 | 7.93× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,398.0 | 175.0 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| indices | 2 × 2 | 1,682.5 | 210.0 | 8.01× faster |
| cumprod | 3 elements | 964.7 | 120.3 | 8.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| 3D vector squared distance | pre-existing rows | 619.4 | 76.5 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 850.0 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,783.5 | 217.5 | 8.20× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 435.0 | 52.0 | 8.37× faster |
| any | 1,024 elements | 1,443.0 | 171.5 | 8.41× faster |
| isposinf | 3 elements | 1,031.5 | 122.5 | 8.42× faster |
| nansum | 1,024 elements, finite/NaN | 4,445.0 | 527.5 | 8.43× faster |
| amin | 3 elements | 955.5 | 113.3 | 8.43× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 380.0 | 8.53× faster |
| squared distance | 3 elements | 628.1 | 73.6 | 8.53× faster |
| mean | 1,024 elements | 1,954.5 | 229.0 | 8.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 451.0 | 52.5 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 700.0 | 8.64× faster |
| sum | 3 elements | 945.5 | 108.8 | 8.69× faster |
| amax | 3 elements | 939.4 | 107.7 | 8.72× faster |
| interp.periodic | 3 elements | 5,757.5 | 650.0 | 8.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| var | 1,024 elements | 5,720.5 | 644.5 | 8.88× faster |
| 3D vector length (norm) | pre-existing rows | 743.0 | 83.5 | 8.90× faster |
| std | 1,024 elements | 5,960.5 | 667.5 | 8.93× faster |
| interp.unordered | 1,024 elements | 41,687.5 | 4,665.0 | 8.94× faster |
| 2D vector length (norm) | pre-existing rows | 748.0 | 83.6 | 8.95× faster |
| 2D vector squared distance | pre-existing rows | 657.1 | 72.8 | 9.03× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,519.0 | 166.0 | 9.15× faster |
| roll | 1,024 elements | 4,632.0 | 502.5 | 9.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 520.0 | 9.40× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,611.5 | 170.5 | 9.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.0 | 1,715.0 | 9.45× faster |
| 3D vector distance | pre-existing rows | 1,028.8 | 108.2 | 9.51× faster |
| linalg.norm | 3 elements | 755.0 | 79.1 | 9.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 650.0 | 9.69× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,465.0 | 250.0 | 9.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,520.0 | 860.0 | 9.91× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,891.0 | 594.0 | 9.92× faster |
| clip | 3 elements | 1,446.7 | 145.0 | 9.98× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.1 | 190.0 | 10.05× faster |
| distance | 3 elements | 1,042.6 | 103.5 | 10.07× faster |
| 2D vector distance | pre-existing rows | 1,041.0 | 103.1 | 10.10× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,424.5 | 231.5 | 10.47× faster |
| all | 3 elements | 1,189.5 | 112.9 | 10.54× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,709.0 | 162.0 | 10.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,683.5 | 1,857.5 | 10.60× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 490.0 | 10.65× faster |
| roll | 3 elements | 4,208.5 | 385.5 | 10.92× faster |
| Output reuse: all | 512 × 3, float64 | 5,285.0 | 480.0 | 11.01× faster |
| mean | 3 elements | 1,796.0 | 163.0 | 11.02× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 500.0 | 11.02× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,684.5 | 1,675.0 | 11.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 180.0 | 11.22× faster |
| determinant | 3 × 3 | 1,459.9 | 129.9 | 11.24× faster |
| linalg.det | 3 × 3 | 1,471.8 | 130.0 | 11.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 111,067.0 | 9,610.0 | 11.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,785.0 | 240.0 | 11.60× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,690.5 | 144.0 | 11.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| random.randint | 3 elements | 2,720.0 | 229.5 | 11.85× faster |
| 2D vector normalization | pre-existing rows | 1,157.0 | 95.6 | 12.10× faster |
| unique: axis=0, return counts | 512 × 2 | 142,715.0 | 11,570.0 | 12.33× faster |
| linspace | 3 elements | 2,447.5 | 197.8 | 12.37× faster |
| normalize | 3 elements | 1,143.0 | 91.2 | 12.53× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,006.5 | 159.0 | 12.62× faster |
| unique: axis=0, return index | 512 × 2 | 140,790.0 | 11,130.0 | 12.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,325.0 | 970.0 | 12.71× faster |
| 3D vector normalization | pre-existing rows | 1,204.6 | 92.1 | 13.08× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,045.0 | 11,170.0 | 13.34× faster |
| sum | 128 values, packed bool | 1,333.5 | 98.5 | 13.54× faster |
| argwhere | 3 elements | 1,603.7 | 118.4 | 13.54× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,350.0 | 610.0 | 13.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,670.0 | 560.0 | 13.70× faster |
| unique: return counts | 8 elements | 5,085.0 | 370.0 | 13.74× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 385.0 | 14.16× faster |
| Arguments: unique equal nan | 8 elements | 5,020.0 | 350.0 | 14.34× faster |
| tile | 3 elements | 2,006.5 | 136.5 | 14.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 360.0 | 14.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,350.0 | 620.0 | 15.08× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,790.0 | 370.0 | 15.65× faster |
| nanmin | 3 elements, finite/NaN | 1,684.0 | 107.5 | 15.67× faster |
| Arguments: unique options | 8 elements | 8,935.0 | 560.0 | 15.96× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,421.0 | 840.0 | 15.98× faster |
| nanmax | 3 elements, finite/NaN | 1,698.5 | 106.0 | 16.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.0 | 330.0 | 16.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,500.1 | 11,870.1 | 16.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,640.0 | 340.0 | 16.59× faster |
| Array protocol: contains | 3 int64 elements | 1,074.6 | 64.5 | 16.66× faster |
| Arguments: std correction | 8 × 3, float64 | 5,665.0 | 340.0 | 16.66× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,181.5 | 666.5 | 16.78× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,980.0 | 174.5 | 17.08× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,680.0 | 212.5 | 17.32× faster |
| sum | 16,384 values, packed bool | 8,056.0 | 425.5 | 18.93× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,769.0 | 198.0 | 19.04× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,399.0 | 553.5 | 20.59× faster |
| nansum | 3 elements, finite/NaN | 2,497.5 | 107.5 | 23.23× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,898.5 | 925.5 | 24.74× faster |
| unique | 3 elements | 4,900.0 | 186.8 | 26.23× faster |
| isclose | 3 elements | 8,419.5 | 267.0 | 31.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,440.0 | 600.0 | 32.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,265.0 | 675.0 | 32.99× faster |
| std | 3 elements | 5,147.5 | 153.0 | 33.64× faster |
| unique: axis=0, return index | 8 × 2 | 16,910.0 | 500.0 | 33.82× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,413.0 | 2,041.5 | 34.49× faster |
| unique: axis=0, return counts | 8 × 2 | 19,090.0 | 540.0 | 35.35× faster |
| var | 3 elements | 4,809.0 | 116.0 | 41.46× faster |
| allclose | 3 elements | 9,502.0 | 147.0 | 64.64× faster |
| Array protocol: repr | 3 int64 elements | 12,947.0 | 116.3 | 111.32× faster |
| cross | 3 elements | 11,085.5 | 98.3 | 112.77× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,107.0 | 179.5 | 117.59× faster |
| 3D vector cross product | pre-existing rows | 11,619.0 | 94.3 | 123.21× faster |
| coplanar | 4 points | 13,512.0 | 50.0 | 270.24× faster |
| coplanar | 1,024 points | 702,338.9 | 1,056.0 | 665.09× faster |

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
