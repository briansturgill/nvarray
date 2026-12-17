# nvarray common-path full benchmark (arm64, darwin)

**Run started** 2026-12-16 17:34 MST on **imac.local**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2075/2125**
Median nvarray vs NumPy: **2.90× faster** · Average nvarray vs NumPy: **4.55× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 9,898.3 | 106,873.5 | 10.80× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 10,055.0 | 106,878.3 | 10.63× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 10,926.7 | 17,367.7 | 1.59× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,907.3 | 14,059.4 | 1.58× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 357.9 | 506.3 | 1.41× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 19,235.0 | 26,505.0 | 1.38× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,729.5 | 11,270.5 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,729.5 | 11,250.0 | 1.29× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,575.2 | 6,891.3 | 1.24× slower |
| Array method: max **NumPy wins** | 1,024 elements | 469.3 | 579.6 | 1.24× slower |
| Array method: min **NumPy wins** | 1,024 elements | 470.4 | 580.7 | 1.23× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 402.7 | 493.7 | 1.23× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 393.5 | 474.4 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,167.0 | 10,958.0 | 1.20× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,585.6 | 6,575.2 | 1.18× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,572.5 | 6,513.7 | 1.17× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,208.0 | 10,750.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,583.0 | 11,042.0 | 1.15× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 376.3 | 427.7 | 1.14× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 800.0 | 906.3 | 1.13× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 21,385.2 | 23,496.9 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,166.5 | 11,125.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 10,833.0 | 1.09× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 22,178.3 | 23,644.2 | 1.07× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,709.2 | 12,455.6 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 9,520.5 | 1.06× slower |
| fmin.different **NumPy wins** | 1,024 elements | 480.6 | 509.6 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,458.0 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,395.5 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,375.0 | 1.05× slower |
| fmax **NumPy wins** | 1,024 elements | 508.1 | 531.7 | 1.05× slower |
| fmin **NumPy wins** | 1,024 elements | 509.2 | 532.1 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 2,250.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 2,250.0 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,129.1 | 8,435.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.0 | 59.6 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,676.0 | 7,750.8 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,677.5 | 7,751.8 | 1.01× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 2,250.0 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,890.6 | 8,967.5 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.8 | 59.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 59.4 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,897.1 | 8,951.3 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,972.1 | 11,037.7 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,913.5 | 8,948.5 | 1.00× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 6,081.5 | 6,102.3 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,209.0 | 13,250.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,667.0 | 10,666.0 | 1.00× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,152.9 | 6,123.7 | 1.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,151.0 | 6,118.3 | 1.01× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,161.7 | 6,117.3 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,018.7 | 9,929.2 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,270.5 | 2,250.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,208.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 21,854.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 11,729.5 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,762.5 | 6,670.9 | 1.01× faster |
| true divide | 1,024 elements | 486.2 | 479.5 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,202.5 | 6,109.4 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,104.5 | 1.02× faster |
| divide | 1,024 elements | 487.1 | 479.5 | 1.02× faster |
| arctan2 | 1,024 elements | 6,836.0 | 6,726.1 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 10,491.7 | 1.02× faster |
| maximum | 1,024 elements | 498.3 | 489.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 21,875.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,917.0 | 1.02× faster |
| minimum | 1,024 elements | 498.7 | 488.1 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,837.5 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,877.1 | 8,657.7 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,882.7 | 8,654.2 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,664.6 | 6,491.7 | 1.03× faster |
| arcsinh | 1,024 elements | 7,265.4 | 7,075.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.2 | 6,064.6 | 1.03× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,887.7 | 8,650.0 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,890.4 | 8,651.3 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 13,083.0 | 1.03× faster |
| logical not | 1,024 elements | 635.9 | 617.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,334.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,507.9 | 4,363.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,729.0 | 1.03× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,358.7 | 2,274.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.0 | 9,958.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,250.0 | 1.04× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,862.5 | 7,566.6 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.5 | 1.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,375.0 | 1.04× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,580.2 | 3,442.3 | 1.04× faster |
| log1p | 1,024 elements | 4,581.3 | 4,399.2 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 9,958.5 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.3 | 5,258.4 | 1.04× faster |
| Array method: reshape | 1,024 elements | 143.3 | 137.2 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| Column-major output: square | 16 × 8, float64, transposed | 331.7 | 316.5 | 1.05× faster |
| arccos | 1,024 elements | 4,175.8 | 3,966.7 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,792.0 | 1.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.5 | 9,333.0 | 1.05× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,922.9 | 11,303.7 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,837.5 | 5,523.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 8,000.0 | 1.06× faster |
| tan | 1,024 elements | 3,562.5 | 3,363.5 | 1.06× faster |
| divmod | 1,024 elements | 5,247.1 | 4,946.3 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 2,042.0 | 1.06× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 326.7 | 307.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 7,208.5 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 204.7 | 192.3 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,146.0 | 8,583.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 222.5 | 208.6 | 1.07× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 334.0 | 311.9 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 8,792.0 | 1.07× faster |
| arctan | 1,024 elements | 3,983.1 | 3,712.5 | 1.07× faster |
| sinh | 1,024 elements | 3,495.4 | 3,257.9 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.0 | 2,062.5 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 4,808.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 76.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,833.0 | 1.09× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 334.6 | 307.3 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.5 | 1.09× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.2 | 4,362.5 | 1.09× faster |
| Array method: tolist | 3 elements | 110.7 | 101.5 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 4,318.8 | 1.09× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,297.9 | 3,020.8 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 3,979.2 | 3,641.7 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.3 | 4,293.8 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 4,129.2 | 1.10× faster |
| log10 | 1,024 elements | 3,572.7 | 3,255.2 | 1.10× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 332.7 | 301.7 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 337.5 | 304.6 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,917.0 | 1.11× faster |
| log2 | 1,024 elements | 3,309.4 | 2,984.6 | 1.11× faster |
| log | 1,024 elements | 3,246.7 | 2,927.7 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,083.3 | 10,852.5 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,500.0 | 1.11× faster |
| expm1 | 1,024 elements | 3,231.7 | 2,894.8 | 1.12× faster |
| exp | 1,024 elements | 2,750.8 | 2,460.8 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 3,772.9 | 3,372.9 | 1.12× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,541.7 | 1,372.9 | 1.12× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 3,081.3 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,660.0 | 46,846.9 | 1.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,181.2 | 1,050.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 68,640.4 | 60,546.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 9,187.5 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 9,167.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,083.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,778.5 | 52,350.0 | 1.14× faster |
| sin out | 512 elements | 1,775.0 | 1,541.6 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,541.0 | 1.15× faster |
| sin | 1,024 elements | 2,774.0 | 2,405.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.5 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,125.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 792.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.5 | 1.16× faster |
| hypot | 1,024 elements | 2,277.7 | 1,960.1 | 1.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 708.3 | 1.16× faster |
| cos | 1,024 elements | 2,852.5 | 2,447.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,933.3 | 38,538.8 | 1.17× faster |
| logical xor | 1,024 elements | 970.4 | 830.0 | 1.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 704.2 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.7 | 1,066.5 | 1.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,540.4 | 4,717.1 | 1.17× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,573.3 | 4,739.6 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 2,084.0 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,325.0 | 1.18× faster |
| floor divide | 1,024 elements | 5,161.1 | 4,367.1 | 1.18× faster |
| Array method: transpose | 3 elements | 154.2 | 130.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 153.3 | 129.0 | 1.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 7,295.8 | 1.19× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,106.7 | 28,546.3 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 2,825.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,773.0 | 3,137.5 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 6,458.5 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 604.5 | 500.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 1,917.0 | 1.22× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.9 | 7,177.1 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,787.5 | 5,547.9 | 1.22× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,741.7 | 7,933.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,375.0 | 1.24× faster |
| Array method: reshape | 3 elements | 143.5 | 115.2 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,479.5 | 3,583.0 | 1.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,875.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,270.5 | 1,791.0 | 1.27× faster |
| right shift | 1,024 elements | 494.3 | 389.5 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 3,604.5 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 2,291.0 | 1.27× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,383.3 | 1,085.8 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 458.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,250.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 1,792.0 | 1.28× faster |
| vecdot | 1,024 elements | 614.4 | 477.3 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,875.0 | 1.29× faster |
| mod | 1,024 elements | 5,227.8 | 4,051.0 | 1.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.6 | 1,058.3 | 1.29× faster |
| remainder | 1,024 elements | 5,229.9 | 4,048.0 | 1.29× faster |
| logical and | 1,024 elements | 1,057.2 | 815.6 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 587.5 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.8 | 134.4 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 416.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 2,270.5 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,292.0 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,333.0 | 1.31× faster |
| operator.right shift | 1,024 elements | 507.0 | 386.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 791.0 | 1.32× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,470.8 | 1,866.9 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 3,375.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 3,375.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| zeros | 1,024 elements | 237.0 | 177.6 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.7 | 101.2 | 1.35× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,482.2 | 1,087.9 | 1.36× faster |
| ptp | 1,024 elements | 1,509.2 | 1,106.2 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,166.0 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 542.0 | 395.5 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,504.2 | 11,291.7 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,533.4 | 11,287.5 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,125.0 | 1.39× faster |
| float64 | scalar 3 | 86.5 | 62.1 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 2,062.5 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 2,166.5 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,883.3 | 11,372.9 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.1 | 466.6 | 1.40× faster |
| float64 | scalar 1,024 | 87.1 | 61.9 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 511.2 | 359.1 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,333.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 510.0 | 357.1 | 1.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,584.0 | 3,209.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,072.1 | 1,449.4 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,125.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,062.5 | 1.43× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,363.1 | 1,645.8 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 3,208.5 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,545.8 | 1.46× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 435.5 | 295.9 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 233.4 | 1.47× faster |
| sqrt | 1,024 elements | 597.4 | 404.4 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 343.1 | 231.9 | 1.48× faster |
| bincount | 1,024 elements | 1,548.8 | 1,044.0 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 229.1 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.5 | 1,078.5 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,848.1 | 3,249.8 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 334.0 | 1.50× faster |
| nvarray | 1,024 elements | 240.5 | 160.6 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,618.0 | 1,073.7 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 2,291.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,417.0 | 2,250.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,417.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,458.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,225.0 | 1,455.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,417.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,187.5 | 2,083.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,246.5 | 1,467.7 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,042.0 | 1,333.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 5,625.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,354.5 | 7,375.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,604.0 | 5,584.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,270.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,375.0 | 7,375.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 2,292.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.0 | 5,792.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,667.0 | 7,541.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 225.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,812.0 | 7,583.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 5,770.5 | 1.56× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 585.2 | 374.0 | 1.56× faster |
| iterable | 1,024 elements | 92.7 | 59.2 | 1.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 662.5 | 1.57× faster |
| sqrt out | 512 elements | 425.0 | 270.9 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 2,083.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 292.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,291.0 | 1,459.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| iterable | 3 elements | 93.5 | 59.4 | 1.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 2,062.5 | 1.58× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 520.8 | 1.58× faster |
| isfinite | 1,024 elements | 371.9 | 235.6 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 208.4 | 1.58× faster |
| empty | 1,024 elements | 142.4 | 90.1 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 441.6 | 279.2 | 1.58× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 520.8 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,334.0 | 7,146.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,645.5 | 7,334.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 7,125.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 2,062.5 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,770.5 | 7,375.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 664.6 | 415.8 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,062.5 | 6,292.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 520.5 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,062.5 | 6,270.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,917.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,906.3 | 1,181.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,437.5 | 6,458.0 | 1.62× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,167.0 | 1,958.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 343.8 | 212.5 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.0 | 6,459.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,458.0 | 2,750.0 | 1.62× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 696.5 | 427.9 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 191.7 | 1.63× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,250.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,834.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,604.5 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.6 | 191.7 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 197.9 | 1.64× faster |
| zeros | 3 elements | 123.5 | 75.1 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 316.7 | 191.7 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.1 | 395.8 | 1.65× faster |
| empty | 3 elements | 118.0 | 71.3 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 266.7 | 1.66× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 195.9 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 183.3 | 1.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,958.0 | 1.66× faster |
| isnan | 1,024 elements | 384.4 | 231.3 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 1,262.5 | 1.66× faster |
| nvarray | 3 elements | 122.8 | 73.8 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| ndim | 3 elements | 120.8 | 72.5 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.5 | 2,750.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 391.6 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.8 | 191.7 | 1.67× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,982.3 | 14,901.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 1,750.0 | 1.68× faster |
| amin | 1,024 elements | 917.2 | 545.8 | 1.68× faster |
| sin out | 8 elements | 266.7 | 158.4 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,667.0 | 1,583.0 | 1.68× faster |
| Array method: copy | 1,024 elements | 336.9 | 199.8 | 1.69× faster |
| amax | 1,024 elements | 920.7 | 545.8 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 387.5 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 187.5 | 1.69× faster |
| power | 3 elements | 273.1 | 161.5 | 1.69× faster |
| pow | 3 elements | 273.2 | 161.4 | 1.69× faster |
| integer mod | 1,024 elements, int64 | 1,834.4 | 1,083.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,770.5 | 1.69× faster |
| array | 3 elements | 222.0 | 131.0 | 1.69× faster |
| integer remainder | 1,024 elements, int64 | 1,836.4 | 1,082.7 | 1.70× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 220.9 | 1.70× faster |
| Array method: flatten | 1,024 elements | 336.9 | 197.6 | 1.70× faster |
| ndim | 1,024 elements | 120.4 | 70.6 | 1.71× faster |
| isinf | 1,024 elements | 383.7 | 224.6 | 1.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,843.9 | 1,079.1 | 1.71× faster |
| Column-major output: add | 16 × 8, float64, transposed | 354.0 | 206.7 | 1.71× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 363.8 | 212.3 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 254.2 | 1.72× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,604.4 | 6,737.5 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,334.0 | 5,416.0 | 1.72× faster |
| nanmin | 1,024 elements, finite/NaN | 1,622.3 | 941.3 | 1.72× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,603.5 | 6,728.5 | 1.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,741.7 | 17,822.9 | 1.72× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,613.5 | 6,732.3 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,458.5 | 2,584.0 | 1.73× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,600.8 | 6,719.6 | 1.73× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,616.9 | 6,724.6 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,040.3 | 1,759.6 | 1.73× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 355.4 | 205.6 | 1.73× faster |
| nanmax | 1,024 elements, finite/NaN | 1,630.2 | 942.7 | 1.73× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,635.8 | 6,726.5 | 1.73× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 365.2 | 210.8 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 5,625.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,709.0 | 5,583.0 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 479.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,625.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.5 | 5,416.0 | 1.75× faster |
| argmax | 1,024 elements | 1,297.9 | 742.9 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 1,833.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 437.5 | 250.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,833.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.5 | 1,833.0 | 1.75× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,291.5 | 3,022.3 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 252.1 | 1.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 1,645.8 | 1.75× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,242.9 | 6,412.1 | 1.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.7 | 1,645.8 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,331.2 | 17,783.3 | 1.76× faster |
| trunc | 3 elements | 237.5 | 134.6 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,287.5 | 729.2 | 1.77× faster |
| frombuffer.writable | 3 elements | 144.2 | 81.5 | 1.77× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,220.9 | 1,254.2 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,962.5 | 5,625.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,584.0 | 1,458.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,833.0 | 1.77× faster |
| round.decimals | 1,024 elements | 1,984.0 | 1,116.0 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 144.4 | 81.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.3 | 158.3 | 1.79× faster |
| Output reuse: invert | 512 × 3, int64 | 433.4 | 241.7 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 466.7 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 325.0 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 141.6 | 1.80× faster |
| around.decimals | 1,024 elements | 2,003.5 | 1,115.2 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| trunc | 1,024 elements | 411.0 | 228.1 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 379.1 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 150.0 | 1.81× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 357.7 | 197.5 | 1.81× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 356.0 | 196.5 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.3 | 362.5 | 1.82× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.2 | 195.2 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,959.0 | 1,625.0 | 1.82× faster |
| concatenate | 1,024 elements | 697.9 | 382.7 | 1.82× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 241.7 | 1.83× faster |
| linalg.norm | 1,024 elements | 828.4 | 452.3 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 458.0 | 250.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 250.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.5 | 500.0 | 1.83× faster |
| square | 3 elements | 233.3 | 126.5 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 241.7 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.5 | 2,416.0 | 1.85× faster |
| square | 1,024 elements | 400.6 | 216.7 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,937.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.5 | 1,667.0 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 447.9 | 241.7 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 1,750.0 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 145.8 | 1.86× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.2 | 196.0 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 452.0 | 241.9 | 1.87× faster |
| integer add | 1,024 elements, int64 | 453.6 | 242.4 | 1.87× faster |
| add | 1,024 elements | 459.1 | 245.3 | 1.87× faster |
| multiply | 1,024 elements | 457.4 | 244.3 | 1.87× faster |
| subtract | 1,024 elements | 457.7 | 243.8 | 1.88× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 365.0 | 194.4 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.4 | 325.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,604.0 | 1,917.0 | 1.88× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,568.5 | 834.2 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,666.5 | 1,417.0 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,333.0 | 7,083.0 | 1.88× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,600.2 | 850.0 | 1.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 2,917.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,458.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,458.0 | 1.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,629.2 | 17,827.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,562.5 | 2,417.0 | 1.89× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 365.4 | 193.5 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 368.5 | 194.6 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 2,235.4 | 1,179.1 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,437.5 | 7,084.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,667.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,666.0 | 1.90× faster |
| Array method: copy | 3 elements | 170.6 | 89.7 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,042.0 | 6,854.5 | 1.90× faster |
| Column-major output: less | 16 × 8, float64, transposed | 368.3 | 193.3 | 1.91× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 368.8 | 193.5 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.0 | 6,916.5 | 1.91× faster |
| mod | 3 elements | 269.4 | 140.9 | 1.91× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,008.3 | 17,785.4 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,875.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 1,459.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,458.0 | 1.91× faster |
| dot | 1,024 elements | 506.5 | 264.1 | 1.92× faster |
| remainder | 3 elements | 270.7 | 141.1 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,041.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 1,667.0 | 1.92× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 504.2 | 1.93× faster |
| subtract | 3 elements | 259.1 | 133.8 | 1.94× faster |
| Output reuse: minimum | 512 × 3, float64 | 977.0 | 504.2 | 1.94× faster |
| Array method: flatten | 3 elements | 175.4 | 90.5 | 1.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 477.1 | 245.9 | 1.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 477.1 | 245.8 | 1.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 477.1 | 245.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,458.0 | 1.94× faster |
| fabs | 3 elements | 231.7 | 119.0 | 1.95× faster |
| multiply | 3 elements | 259.0 | 133.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,604.5 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.9 | 291.7 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.6 | 430.8 | 1.96× faster |
| fromiter | 3 elements | 352.9 | 180.0 | 1.96× faster |
| size | 3 elements | 145.2 | 74.0 | 1.96× faster |
| bitwise and | 1,024 elements | 453.0 | 230.6 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,104.5 | 6,666.0 | 1.97× faster |
| add | 3 elements | 261.1 | 132.8 | 1.97× faster |
| size | 1,024 elements | 145.0 | 73.7 | 1.97× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,566.7 | 795.8 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.9 | 236.1 | 1.97× faster |
| left shift | 1,024 elements | 466.9 | 237.1 | 1.97× faster |
| bitwise or | 1,024 elements | 454.0 | 230.3 | 1.97× faster |
| empty like | 3 elements | 178.7 | 90.6 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,041.0 | 1,541.0 | 1.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,167.0 | 6,666.0 | 1.98× faster |
| signbit | 1,024 elements | 358.1 | 181.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 225.0 | 1.98× faster |
| bitwise xor | 1,024 elements | 456.5 | 230.3 | 1.98× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.2 | 129.2 | 1.98× faster |
| squared length | 1,024 elements | 522.5 | 263.0 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 727.0 | 365.6 | 1.99× faster |
| fmax | 3 elements | 266.7 | 133.7 | 1.99× faster |
| floor | 1,024 elements | 400.9 | 200.9 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,896.0 | 6,459.0 | 2.00× faster |
| integer operator.add | 1,024 elements, int64 | 472.0 | 236.3 | 2.00× faster |
| integer absolute | 1,024 elements, int64 | 404.1 | 202.3 | 2.00× faster |
| arcsinh | 3 elements | 253.1 | 126.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.0 | 458.5 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 1,958.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 875.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 125.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.6 | 158.3 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,032.9 | 11,014.2 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 312.5 | 156.2 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,875.0 | 6,417.0 | 2.01× faster |
| fmin | 3 elements | 266.7 | 132.7 | 2.01× faster |
| normalize | 1,024 elements | 1,488.6 | 738.8 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,206.3 | 1,093.8 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,959.0 | 1,959.0 | 2.02× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,128.3 | 5,010.8 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 568.8 | 281.2 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| ceil | 1,024 elements | 403.4 | 198.7 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,183.3 | 2.03× faster |
| rint | 1,024 elements | 398.5 | 196.2 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 266.7 | 2.03× faster |
| bitwise not | 1,024 elements | 407.5 | 200.1 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,104.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,042.0 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 937.5 | 459.0 | 2.04× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 826.3 | 404.4 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,458.0 | 2.04× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.7 | 179.2 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,709.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 264.6 | 129.2 | 2.05× faster |
| operator.left shift | 1,024 elements | 480.7 | 234.1 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.4 | 361.8 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,458.5 | 2.06× faster |
| negative | 1,024 elements | 410.4 | 199.1 | 2.06× faster |
| squared distance | 1,024 elements | 1,000.5 | 484.8 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 254.2 | 2.07× faster |
| bitwise invert | 1,024 elements | 412.2 | 199.3 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.7 | 2.07× faster |
| arange | 1,024 elements | 425.3 | 205.1 | 2.07× faster |
| matmul | 1,024 elements | 657.4 | 317.0 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 405.9 | 195.6 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 472.1 | 227.4 | 2.08× faster |
| argmin | 1,024 elements | 1,296.9 | 624.2 | 2.08× faster |
| invert | 1,024 elements | 408.5 | 196.6 | 2.08× faster |
| copy | 1,024 elements | 447.9 | 215.4 | 2.08× faster |
| Arguments: bincount weights | 512 elements | 1,639.6 | 787.5 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 150.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,458.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,828.4 | 1,351.9 | 2.09× faster |
| integer less | 1,024 elements, int64 | 437.8 | 209.2 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 438.1 | 209.3 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 472.2 | 225.5 | 2.09× faster |
| operator.xor | 1,024 elements | 472.5 | 225.6 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,208.0 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,750.0 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 438.1 | 209.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| arcsin | 3 elements | 241.3 | 114.6 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 395.5 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,459.0 | 1,166.5 | 2.11× faster |
| integer greater | 1,024 elements, int64 | 441.3 | 209.2 | 2.11× faster |
| abs | 1,024 elements | 413.9 | 196.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 2,229.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| reshape | 1,024 elements | 406.9 | 192.5 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 442.1 | 209.1 | 2.11× faster |
| Array method: astype | 3 elements | 211.9 | 100.2 | 2.11× faster |
| Output reuse: isnan | 512 × 3, float64 | 418.8 | 198.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.5 | 1,083.0 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| integer positive | 1,024 elements, int64 | 401.6 | 189.3 | 2.12× faster |
| absolute | 1,024 elements | 418.4 | 197.2 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 445.2 | 209.8 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,000.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 333.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.0 | 1,975.0 | 2.13× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 195.9 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 958.5 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,889.6 | 7,929.2 | 2.13× faster |
| deg2rad | 3 elements | 229.9 | 107.8 | 2.13× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 916.6 | 429.2 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 154.1 | 2.14× faster |
| logical xor | 3 elements | 259.9 | 121.6 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,687.5 | 5,459.0 | 2.14× faster |
| inner | 1,024 elements | 611.7 | 285.4 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 116.6 | 2.14× faster |
| floor divide | 3 elements | 270.2 | 125.9 | 2.15× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,771.0 | 5,458.5 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 792.0 | 2.16× faster |
| 3D vector subtraction | pre-existing rows | 277.2 | 128.1 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 427.3 | 197.0 | 2.17× faster |
| log1p | 3 elements | 241.9 | 111.5 | 2.17× faster |
| radians | 3 elements | 232.2 | 106.9 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 216.7 | 2.17× faster |
| frombuffer | 1,024 elements | 165.2 | 76.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.5 | 5,271.0 | 2.17× faster |
| logical or | 3 elements | 263.3 | 121.1 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 5,250.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 608.3 | 279.1 | 2.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 116.6 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,818.8 | 833.3 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| frombuffer | 3 elements | 165.6 | 75.8 | 2.18× faster |
| unique | 1,024 elements | 13,565.4 | 6,207.7 | 2.19× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 241.7 | 2.19× faster |
| signbit | 3 elements | 229.6 | 104.8 | 2.19× faster |
| log10 | 3 elements | 240.2 | 109.6 | 2.19× faster |
| sinh | 3 elements | 239.8 | 109.4 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 216.7 | 2.19× faster |
| fmin.different | 3 elements | 242.7 | 110.6 | 2.19× faster |
| sign | 1,024 elements | 981.1 | 446.4 | 2.20× faster |
| 2D vector subtraction | pre-existing rows | 275.2 | 125.2 | 2.20× faster |
| expm1 | 3 elements | 239.2 | 108.8 | 2.20× faster |
| integer operator.less | 1,024 elements, int64 | 456.5 | 207.6 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 366.6 | 166.6 | 2.20× faster |
| integer operator.equal | 1,024 elements, int64 | 457.1 | 207.5 | 2.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.9 | 127.0 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.3 | 127.5 | 2.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 457.9 | 207.5 | 2.21× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 12,794.0 | 5,797.1 | 2.21× faster |
| concatenate | 3 elements | 397.3 | 180.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 118.8 | 2.21× faster |
| arctan | 3 elements | 241.3 | 109.2 | 2.21× faster |
| integer operator.positive | 1,024 elements, int64 | 410.1 | 185.1 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,791.5 | 1,708.0 | 2.22× faster |
| 3D vector addition | pre-existing rows | 281.7 | 126.9 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,666.0 | 5,250.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 375.0 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.4 | 150.0 | 2.22× faster |
| log2 | 3 elements | 239.4 | 107.7 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 459.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 834.0 | 375.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.4 | 454.2 | 2.22× faster |
| integer operator.greater equal | 1,024 elements, int64 | 461.9 | 207.6 | 2.22× faster |
| copysign | 3 elements | 260.2 | 116.9 | 2.23× faster |
| log | 3 elements | 239.8 | 107.7 | 2.23× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.0 | 125.2 | 2.23× faster |
| integer operator.greater | 1,024 elements, int64 | 462.9 | 207.5 | 2.23× faster |
| isfinite | 3 elements | 235.4 | 105.4 | 2.23× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.6 | 208.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,768.5 | 1,686.7 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 412.9 | 184.5 | 2.24× faster |
| 2D vector addition | pre-existing rows | 280.2 | 125.1 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,291.5 | 5,041.0 | 2.24× faster |
| divide | 3 elements | 252.0 | 112.5 | 2.24× faster |
| exp | 3 elements | 237.1 | 105.8 | 2.24× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 612.7 | 273.1 | 2.24× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.2 | 325.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 202.1 | 90.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.9 | 184.8 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 5,229.5 | 2.25× faster |
| isnan | 3 elements | 235.0 | 104.2 | 2.26× faster |
| true divide | 3 elements | 253.9 | 112.5 | 2.26× faster |
| empty like | 1,024 elements | 204.2 | 90.4 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.0 | 5,063.0 | 2.26× faster |
| Arguments: bincount weights | 8 elements | 358.3 | 158.3 | 2.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 312.5 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 312.5 | 2.27× faster |
| operator.divmod | 3 elements | 616.8 | 271.9 | 2.27× faster |
| degrees | 3 elements | 230.2 | 101.4 | 2.27× faster |
| shape | 3 elements | 134.8 | 59.2 | 2.28× faster |
| shape | 1,024 elements | 134.8 | 59.2 | 2.28× faster |
| Array method: all | 1,024 elements | 1,060.4 | 465.5 | 2.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.9 | 404.2 | 2.28× faster |
| isinf | 3 elements | 235.4 | 103.3 | 2.28× faster |
| operator.matmul | 1,024 elements | 666.9 | 292.5 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 920.8 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,375.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 162.7 | 70.6 | 2.30× faster |
| rad2deg | 3 elements | 232.2 | 100.7 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 258.3 | 2.31× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,110.2 | 6,982.7 | 2.31× faster |
| integer divmod | 3 elements, int64 | 604.6 | 261.7 | 2.31× faster |
| atleast 1d | 3 elements | 162.9 | 70.4 | 2.31× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 948.3 | 409.6 | 2.32× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 637.5 | 275.0 | 2.32× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 325.0 | 2.32× faster |
| integer multiply | 3 elements, int64 | 259.4 | 111.7 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,586.0 | 682.4 | 2.32× faster |
| integer add | 3 elements, int64 | 258.3 | 111.1 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,585.9 | 682.1 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,370.2 | 25,401.5 | 2.34× faster |
| integer operator.negative | 1,024 elements, int64 | 432.8 | 185.1 | 2.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,729.5 | 1,166.5 | 2.34× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 108.3 | 2.35× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 191.7 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 106.3 | 2.35× faster |
| integer subtract | 3 elements, int64 | 258.5 | 109.8 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,042.0 | 2.36× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 13,642.3 | 5,781.7 | 2.36× faster |
| vstack | 1,024 elements | 1,494.2 | 632.3 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,334.0 | 1,834.0 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 1,145.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,895.5 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,333.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| reshape | 3 elements | 407.3 | 171.2 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| Output reuse: abs | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.7 | 112.5 | 2.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.9 | 437.5 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,601.3 | 669.4 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 1,750.0 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 416.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| Output reuse: var | 512 × 3, float64 | 12,920.8 | 5,375.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| arctan2 | 3 elements | 267.9 | 110.8 | 2.42× faster |
| integer power | 3 elements, int64 | 257.2 | 106.2 | 2.42× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,250.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 292.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 292.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| copy | 3 elements | 280.8 | 115.6 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.4 | 529.1 | 2.43× faster |
| rint | 3 elements | 230.8 | 95.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,916.5 | 3,667.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 959.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 812.5 | 333.0 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 333.0 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 104.1 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.5 | 3,667.0 | 2.44× faster |
| unravel index | 3 elements | 468.1 | 191.5 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 375.0 | 2.45× faster |
| copysign | 1,024 elements | 702.1 | 287.1 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,562.5 | 3,500.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,054.1 | 429.2 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,000.0 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,667.0 | 1,084.0 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 1,083.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,500.0 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 241.7 | 2.47× faster |
| where(condition): 1d | 512 elements | 1,085.4 | 439.6 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,875.0 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| integer pow | 3 elements, int64 | 257.7 | 103.6 | 2.49× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,854.5 | 2.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,270.5 | 2.49× faster |
| Arguments: var correction | 512 × 3, float64 | 13,002.0 | 5,214.6 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 834.0 | 334.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,964.6 | 5,191.7 | 2.50× faster |
| transpose | 1 × 3 | 239.4 | 95.8 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,460.4 | 3,785.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 937.5 | 375.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 937.5 | 375.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.5 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 333.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 333.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 333.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 333.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 333.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,958.0 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 291.0 | 2.51× faster |
| Output reuse: std | 512 × 3, float64 | 13,425.0 | 5,352.1 | 2.51× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,897.9 | 756.0 | 2.51× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,400.0 | 556.2 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,042.0 | 1,208.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,938.0 | 2.52× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,173.0 | 5,229.2 | 2.52× faster |
| integer floor divide | 3 elements, int64 | 256.8 | 101.9 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 959.0 | 2.52× faster |
| unique: return counts | 512 elements | 7,502.1 | 2,970.9 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 675.0 | 266.6 | 2.53× faster |
| transpose | 16 × 64 | 243.3 | 96.0 | 2.53× faster |
| column stack | 1,024 elements | 1,887.1 | 742.3 | 2.54× faster |
| logical and | 3 elements | 262.8 | 103.2 | 2.55× faster |
| logical not | 3 elements | 235.7 | 92.5 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 958.0 | 375.0 | 2.55× faster |
| count nonzero | 3 elements | 168.3 | 65.8 | 2.56× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 588.7 | 230.0 | 2.56× faster |
| floor | 3 elements | 234.9 | 91.7 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.0 | 1,770.5 | 2.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 854.5 | 333.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 333.0 | 2.57× faster |
| bincount | 3 elements | 235.4 | 91.7 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.0 | 2,416.5 | 2.57× faster |
| arccos | 3 elements | 237.2 | 92.2 | 2.57× faster |
| integer remainder | 3 elements, int64 | 256.8 | 99.5 | 2.58× faster |
| atleast 2d | 3 elements | 308.1 | 119.2 | 2.58× faster |
| integer mod | 3 elements, int64 | 257.0 | 99.4 | 2.59× faster |
| atleast 2d | 1,024 elements | 308.3 | 119.2 | 2.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 354.5 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,020.5 | 1,167.0 | 2.59× faster |
| hypot | 3 elements | 259.2 | 100.0 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,125.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 541.0 | 208.5 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 541.0 | 208.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.0 | 1,750.0 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,708.0 | 1,042.0 | 2.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,493.7 | 573.0 | 2.61× faster |
| distance | 1,024 elements | 1,329.9 | 509.9 | 2.61× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,525.0 | 5,183.3 | 2.61× faster |
| Arguments: std correction | 512 × 3, float64 | 13,529.2 | 5,183.3 | 2.61× faster |
| ceil | 3 elements | 235.5 | 90.1 | 2.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,631.2 | 5,214.6 | 2.61× faster |
| tan | 3 elements | 238.8 | 91.3 | 2.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.2 | 87.6 | 2.62× faster |
| cos | 3 elements | 238.3 | 91.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,209.0 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 437.5 | 167.0 | 2.62× faster |
| isscalar | 3 elements | 469.0 | 179.0 | 2.62× faster |
| bitwise and | 3 elements | 257.9 | 98.4 | 2.62× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 648.7 | 247.5 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 270.5 | 2.62× faster |
| sign | 3 elements | 239.3 | 91.2 | 2.62× faster |
| integer negative | 3 elements, int64 | 233.6 | 89.0 | 2.62× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 801.5 | 305.2 | 2.63× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 277.0 | 105.3 | 2.63× faster |
| result type | 3 elements | 134.7 | 51.2 | 2.63× faster |
| result type | 1,024 elements | 134.7 | 51.2 | 2.63× faster |
| bitwise not | 3 elements | 235.0 | 89.3 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 273.0 | 103.7 | 2.63× faster |
| integer absolute | 3 elements, int64 | 234.3 | 88.9 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| sin | 3 elements | 237.8 | 90.1 | 2.64× faster |
| isscalar | 1,024 elements | 469.2 | 177.7 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 771.0 | 292.0 | 2.64× faster |
| bitwise or | 3 elements | 258.6 | 97.9 | 2.64× faster |
| invert | 3 elements | 236.0 | 89.3 | 2.64× faster |
| integer operator.add | 3 elements, int64 | 276.5 | 104.6 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,229.2 | 1,977.1 | 2.64× faster |
| integer abs | 3 elements, int64 | 234.9 | 88.6 | 2.65× faster |
| unravel index | 1,024 elements | 1,880.2 | 708.8 | 2.65× faster |
| bitwise xor | 3 elements | 260.3 | 98.1 | 2.65× faster |
| bitwise invert | 3 elements | 236.6 | 89.1 | 2.66× faster |
| minimum | 3 elements | 260.1 | 97.9 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 154.2 | 2.66× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.4 | 154.2 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 666.0 | 250.0 | 2.66× faster |
| integer maximum | 3 elements, int64 | 257.7 | 96.7 | 2.66× faster |
| maximum | 3 elements | 260.1 | 97.6 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.5 | 312.5 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 834.0 | 312.5 | 2.67× faster |
| integer minimum | 3 elements, int64 | 257.6 | 96.5 | 2.67× faster |
| count nonzero | 1,024 elements | 512.9 | 192.1 | 2.67× faster |
| where | 1,024 elements | 1,048.6 | 392.7 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,229.5 | 834.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 5,000.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,115.0 | 3,033.5 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,270.5 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| right shift | 3 elements | 258.6 | 96.4 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| 3D vector component-wise division | pre-existing rows | 271.6 | 101.2 | 2.68× faster |
| integer less | 3 elements, int64 | 259.5 | 96.6 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,333.5 | 4,958.5 | 2.69× faster |
| integer not equal | 3 elements, int64 | 259.5 | 96.5 | 2.69× faster |
| sqrt | 3 elements | 228.9 | 85.1 | 2.69× faster |
| integer less equal | 3 elements, int64 | 260.1 | 96.6 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| integer equal | 3 elements, int64 | 259.6 | 96.3 | 2.70× faster |
| diag | 32 elements | 893.1 | 330.8 | 2.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,137.5 | 420.9 | 2.70× faster |
| left shift | 3 elements | 259.2 | 95.9 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 562.5 | 208.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 708.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,883.3 | 695.9 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 260.7 | 96.3 | 2.71× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer greater | 3 elements, int64 | 260.4 | 96.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,812.5 | 667.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,084.0 | 4,812.5 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,250.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 750.0 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 625.0 | 229.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,166.5 | 4,833.0 | 2.72× faster |
| less | 3 elements | 262.9 | 96.3 | 2.73× faster |
| less equal | 3 elements | 263.2 | 96.2 | 2.74× faster |
| Array method: sum | 1,024 elements | 573.4 | 209.5 | 2.74× faster |
| 2D vector component-wise division | pre-existing rows | 269.6 | 98.4 | 2.74× faster |
| greater equal | 3 elements | 264.7 | 96.6 | 2.74× faster |
| nonzero | 3 elements | 340.8 | 124.2 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 334.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 334.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 234.1 | 85.2 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| abs | 3 elements | 238.1 | 86.4 | 2.76× faster |
| not equal | 3 elements | 266.0 | 96.5 | 2.76× faster |
| greater | 3 elements | 264.9 | 96.1 | 2.76× faster |
| negative | 3 elements | 237.5 | 86.1 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 239.7 | 86.7 | 2.76× faster |
| positive | 3 elements | 235.6 | 85.2 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 270.9 | 97.9 | 2.77× faster |
| absolute | 3 elements | 238.4 | 86.1 | 2.77× faster |
| equal | 3 elements | 265.9 | 96.0 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 143.8 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 292.0 | 2.78× faster |
| ix  | 1,024 elements | 1,282.1 | 460.6 | 2.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 104.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 141.7 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 208.5 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,816.3 | 649.4 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,817.1 | 649.5 | 2.80× faster |
| diagonal | 32 × 32 | 401.0 | 143.3 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 238.9 | 85.2 | 2.80× faster |
| flip | 3 elements | 271.9 | 96.9 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 612.5 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,739.5 | 616.6 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 708.0 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,830.8 | 645.1 | 2.84× faster |
| arange | 3 elements | 259.8 | 91.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| diagonal | 1 × 3 | 406.5 | 142.9 | 2.84× faster |
| stack | 1,024 elements | 1,566.3 | 550.2 | 2.85× faster |
| flip | 1,024 elements | 275.0 | 96.5 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 270.0 | 94.6 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 291.5 | 2.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 834.0 | 291.0 | 2.87× faster |
| vstack | 3 elements | 1,175.4 | 409.4 | 2.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 959.0 | 334.0 | 2.87× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.7 | 154.1 | 2.88× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,337.5 | 1,506.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 236.7 | 82.1 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,104.5 | 4,541.5 | 2.89× faster |
| column stack | 3 elements | 1,103.5 | 381.5 | 2.89× faster |
| Array method: astype | 1,024 elements | 647.5 | 223.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,208.0 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 242.6 | 83.7 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.6 | 95.6 | 2.90× faster |
| operator.floordiv | 3 elements | 277.4 | 95.5 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.7 | 487.5 | 2.91× faster |
| bool | scalar 1,024 | 164.8 | 56.7 | 2.91× faster |
| squeeze | 1 × 3 | 193.3 | 66.5 | 2.91× faster |
| bool | scalar 3 | 165.4 | 56.9 | 2.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 933.3 | 320.8 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 243.7 | 83.7 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,500.0 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,262.5 | 775.0 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,042.0 | 1,042.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 792.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 277.7 | 94.9 | 2.93× faster |
| integer operator.less | 3 elements, int64 | 278.6 | 95.2 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 270.5 | 2.93× faster |
| integer operator.less equal | 3 elements, int64 | 278.1 | 94.9 | 2.93× faster |
| integer operator.not equal | 3 elements, int64 | 278.2 | 94.9 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.0 | 4,375.0 | 2.93× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 227.1 | 2.94× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 291.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 709.0 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 979.5 | 333.0 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,814.6 | 616.7 | 2.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 895.8 | 304.2 | 2.94× faster |
| random.uniform | 1,024 elements | 5,077.5 | 1,724.0 | 2.95× faster |
| integer operator.greater equal | 3 elements, int64 | 279.5 | 94.9 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 278.8 | 94.6 | 2.95× faster |
| ix  | 3 elements | 1,284.6 | 435.4 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,791.5 | 4,333.5 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 246.7 | 83.5 | 2.95× faster |
| operator.right shift | 3 elements | 275.6 | 93.1 | 2.96× faster |
| round.decimals | 3 elements | 1,460.4 | 492.5 | 2.97× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.3 | 93.4 | 2.97× faster |
| around.decimals | 3 elements | 1,464.6 | 491.7 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,229.5 | 2,083.0 | 2.99× faster |
| fliplr | 3 elements | 229.0 | 76.5 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,479.2 | 493.8 | 3.00× faster |
| operator.xor | 3 elements | 279.8 | 93.4 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| fliplr | 1,024 elements | 229.6 | 76.5 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| operator.left shift | 3 elements | 278.9 | 92.5 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 247.6 | 82.1 | 3.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,271.0 | 1,084.0 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,895.5 | 959.0 | 3.02× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 545.8 | 3.02× faster |
| diag | 3 elements | 647.1 | 214.0 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 543.8 | 3.03× faster |
| array equiv | 3 elements | 925.4 | 304.2 | 3.04× faster |
| determinant | 32 × 32 | 4,854.3 | 1,593.7 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,954.2 | 3.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.2 | 329.2 | 3.05× faster |
| linalg.det | 32 × 32 | 4,864.7 | 1,593.7 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 248.1 | 81.2 | 3.06× faster |
| 3D vector unary plus | pre-existing rows | 250.1 | 81.5 | 3.07× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,593.8 | 843.7 | 3.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 270.5 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 270.5 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 229.5 | 3.08× faster |
| array | 1,024 elements | 20,045.2 | 6,492.0 | 3.09× faster |
| Output reuse: positive | 512 × 3, float64 | 797.9 | 258.4 | 3.09× faster |
| Array method: max | 3 elements | 375.2 | 121.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Array method: min | 3 elements | 376.4 | 121.6 | 3.10× faster |
| diff | 1,024 elements | 1,342.1 | 432.7 | 3.10× faster |
| take | 1,024 elements | 2,894.0 | 932.3 | 3.10× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 628.5 | 202.3 | 3.11× faster |
| broadcast arrays | 1,024 elements | 764.0 | 245.8 | 3.11× faster |
| Output reuse: maximum | 8 × 3, float64 | 414.5 | 133.3 | 3.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 414.5 | 133.3 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 258.4 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 937.5 | 300.0 | 3.12× faster |
| Array method: prod | 3 elements | 438.7 | 139.8 | 3.14× faster |
| broadcast arrays | 3 elements | 763.7 | 242.9 | 3.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.8 | 316.7 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,495.8 | 2,383.3 | 3.15× faster |
| Arguments: index range | 8 × 3, float64 | 1,304.1 | 412.5 | 3.16× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 383.4 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 779.2 | 245.8 | 3.17× faster |
| hstack | 1,024 elements | 1,140.7 | 359.1 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,708.0 | 1,167.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 583.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| random.rand | 3 elements | 352.7 | 110.8 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 958.3 | 300.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.4 | 300.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 322.7 | 101.0 | 3.20× faster |
| less equal | 1,024 elements | 669.3 | 209.4 | 3.20× faster |
| less | 1,024 elements | 668.7 | 209.2 | 3.20× faster |
| not equal | 1,024 elements | 670.6 | 209.6 | 3.20× faster |
| sort | 3 elements, non-monotonic | 528.1 | 165.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 325.0 | 101.5 | 3.20× faster |
| eye | 32 × 32 | 977.9 | 305.4 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| greater equal | 1,024 elements | 671.1 | 209.3 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| greater | 1,024 elements | 671.2 | 209.2 | 3.21× faster |
| equal | 1,024 elements | 672.3 | 209.4 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.9 | 691.6 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,283.3 | 710.4 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,958.0 | 917.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 541.0 | 3.23× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,006.7 | 927.3 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,792.0 | 1,167.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 583.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,569.0 | 482.5 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,658.4 | 816.6 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 708.0 | 3.27× faster |
| moveaxis | 1 × 3 | 1,574.0 | 481.7 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.5 | 139.5 | 3.27× faster |
| cumprod | 1,024 elements | 4,477.7 | 1,367.0 | 3.28× faster |
| 3D vector negation | pre-existing rows | 248.8 | 75.9 | 3.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,227.0 | 679.1 | 3.28× faster |
| positive | 1,024 elements | 635.6 | 193.8 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,158.3 | 1,566.7 | 3.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,333.0 | 708.0 | 3.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 208.5 | 3.30× faster |
| 2D vector negation | pre-existing rows | 249.3 | 75.6 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,166.5 | 958.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,097.1 | 4,261.3 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 854.5 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,812.5 | 1,750.0 | 3.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 187.5 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 500.0 | 3.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.5 | 250.0 | 3.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 833.5 | 250.0 | 3.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.5 | 250.0 | 3.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 833.5 | 250.0 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.5 | 250.0 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 250.0 | 3.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 250.0 | 3.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 250.0 | 3.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 250.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,833.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,708.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.5 | 1,708.0 | 3.34× faster |
| all | 1,024 elements | 1,453.4 | 434.2 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| array equal | 3 elements | 782.3 | 233.5 | 3.35× faster |
| array equiv | 1,024 elements | 1,394.8 | 416.3 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.0 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 187.5 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.5 | 1,812.5 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.0 | 1,833.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,191.7 | 354.2 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| meshgrid | two 32-element vectors | 6,456.0 | 1,915.6 | 3.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 834.0 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 209.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,708.0 | 3.39× faster |
| flatnonzero | 3 elements | 587.7 | 173.3 | 3.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 834.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.5 | 1,042.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 1,042.0 | 3.40× faster |
| rollaxis | 1 × 3 | 387.7 | 114.0 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 833.0 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.7 | 1,533.4 | 3.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,968.7 | 7,616.6 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,792.0 | 3.42× faster |
| rollaxis | 16 × 64 | 387.3 | 113.3 | 3.42× faster |
| int64 | scalar 3 | 190.2 | 55.6 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,416.5 | 1,875.0 | 3.42× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 108.3 | 3.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,093.7 | 7,612.5 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,708.0 | 3.44× faster |
| intp | scalar 3 | 190.6 | 55.4 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,752.5 | 508.3 | 3.45× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,216.6 | 7,887.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 459.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,875.0 | 3.46× faster |
| clip | 1,024 elements | 1,892.2 | 547.5 | 3.46× faster |
| trace | 32 × 32 | 689.0 | 199.2 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,479.5 | 1,583.0 | 3.46× faster |
| intp | scalar 1,024 | 191.9 | 55.4 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| eye | 2 × 2 | 682.3 | 196.9 | 3.47× faster |
| int64 | scalar 1,024 | 192.7 | 55.6 | 3.47× faster |
| logical or | 1,024 elements | 1,057.3 | 304.7 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,792.0 | 1,667.0 | 3.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,529.2 | 437.5 | 3.50× faster |
| full | 1,024 elements | 640.8 | 183.3 | 3.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,550.0 | 7,587.5 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 583.0 | 166.0 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,283.4 | 650.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,709.0 | 1,625.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,541.0 | 3.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,743.8 | 7,887.5 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.0 | 1,834.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,834.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 625.0 | 3.53× faster |
| diff | 3 elements | 1,147.5 | 324.8 | 3.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,822.9 | 7,866.7 | 3.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,833.4 | 7,862.5 | 3.54× faster |
| Array protocol: iter | 3 int64 elements | 422.4 | 119.3 | 3.54× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,875.0 | 7,583.3 | 3.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,137.5 | 320.9 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,625.0 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.8 | 279.2 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| divmod | 3 elements | 614.3 | 171.4 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,416.0 | 3.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 520.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 962.5 | 266.7 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.0 | 1,500.0 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 542.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,416.5 | 3.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 241.7 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,188.0 | 1,708.0 | 3.62× faster |
| full like | 1,024 elements | 745.6 | 205.6 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.6 | 425.0 | 3.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.5 | 917.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,170.8 | 1,970.9 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.5 | 1,500.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.0 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.4 | 112.5 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 708.0 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 708.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 708.0 | 3.65× faster |
| array equal | 1,024 elements | 1,268.3 | 346.7 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,437.5 | 1,208.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,241.7 | 1,970.9 | 3.67× faster |
| trace | 1 × 3 | 683.7 | 186.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,639.5 | 1,804.2 | 3.68× faster |
| Array method: any | 3 elements | 742.7 | 201.7 | 3.68× faster |
| Output reuse: less | 8 × 3, float64 | 414.6 | 112.5 | 3.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 834.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,166.5 | 1,667.0 | 3.70× faster |
| identity | 32 × 32 | 1,216.7 | 328.8 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 474.8 | 128.1 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 708.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Arguments: take clip | 8 × 3, float64 | 735.5 | 195.9 | 3.75× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 476.5 | 126.9 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.5 | 1,542.0 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 687.5 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 687.5 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,187.5 | 1,645.5 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,114.5 | 1,891.7 | 3.76× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 478.1 | 127.1 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,271.0 | 1,667.0 | 3.76× faster |
| ones | 1,024 elements | 696.7 | 185.0 | 3.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 445.8 | 3.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 708.0 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,887.5 | 500.0 | 3.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 709.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,487.5 | 1,441.7 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,487.5 | 1,441.7 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,287.5 | 1,645.9 | 3.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.0 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 708.0 | 3.83× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 464.8 | 121.2 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,733.3 | 1,233.3 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,500.0 | 3.86× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 820.9 | 212.5 | 3.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 667.0 | 3.87× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,866.9 | 1,771.5 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,583.3 | 408.4 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,584.0 | 666.5 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,831.2 | 987.5 | 3.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,737.5 | 1,220.8 | 3.88× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,889.4 | 7,186.5 | 3.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,710.4 | 1,210.4 | 3.89× faster |
| stack | 3 elements | 1,246.3 | 319.9 | 3.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 875.0 | 3.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 875.0 | 3.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 666.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| expand dims | 3 elements | 914.6 | 233.3 | 3.92× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 833.3 | 212.5 | 3.92× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,843.7 | 725.0 | 3.92× faster |
| broadcast shapes | 3 elements | 739.6 | 188.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 654.1 | 166.6 | 3.93× faster |
| around | 1,024 elements | 788.5 | 200.8 | 3.93× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 440.2 | 112.1 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 245.8 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,581.2 | 402.0 | 3.93× faster |
| expand dims | 1,024 elements | 917.1 | 233.1 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 667.0 | 3.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 687.5 | 3.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 687.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 708.0 | 3.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 875.0 | 3.95× faster |
| repeat | 1,024 elements | 1,257.9 | 317.3 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 1,479.5 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 375.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 583.0 | 145.5 | 4.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 752.0 | 187.5 | 4.01× faster |
| ravel multi index | 3 elements | 603.3 | 150.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| integer true divide | 3 elements, int64 | 531.4 | 132.2 | 4.02× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,400.2 | 347.7 | 4.03× faster |
| cross | 1,024 × 3 | 14,912.1 | 3,694.4 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 528.2 | 130.5 | 4.05× faster |
| broadcast shapes | 1,024 elements | 763.5 | 188.3 | 4.05× faster |
| round | 1,024 elements | 775.0 | 191.0 | 4.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 667.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,243.1 | 15,517.1 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 527.0 | 129.3 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.8 | 125.7 | 4.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 834.0 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 533.1 | 129.8 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.5 | 270.8 | 4.11× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,584.4 | 385.2 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,333.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 687.5 | 166.5 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.0 | 187.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 604.5 | 4.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,729.5 | 417.0 | 4.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,677.1 | 404.1 | 4.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,604.1 | 42,029.2 | 4.15× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 233.4 | 4.16× faster |
| fromiter | 1,024 elements | 11,788.1 | 2,832.1 | 4.16× faster |
| integer divide | 3 elements, int64 | 549.4 | 131.9 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 400.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,456.9 | 1,067.1 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,611.7 | 4,693.1 | 4.18× faster |
| Output reuse: greater | 512 × 3, float64 | 970.9 | 231.2 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 187.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.5 | 604.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 604.5 | 4.21× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.4 | 393.7 | 4.22× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 375.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 375.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,292.0 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.3 | 127.7 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.0 | 130.6 | 4.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 560.2 | 131.8 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,245.9 | 762.5 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 708.0 | 166.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 708.0 | 166.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 708.0 | 166.0 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,262.5 | 764.6 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 559.2 | 130.9 | 4.27× faster |
| Array method: sum | 3 elements | 379.8 | 88.9 | 4.27× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| array split | 1,024 elements | 3,501.9 | 814.8 | 4.30× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,610.2 | 374.0 | 4.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.1 | 121.5 | 4.31× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 529.6 | 123.0 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 19,886.7 | 4,616.0 | 4.31× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 47,040.6 | 10,911.0 | 4.31× faster |
| Arguments: full like shape | 8 × 3, float64 | 808.4 | 187.5 | 4.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.7 | 123.5 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 125.0 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,381.5 | 318.3 | 4.34× faster |
| 2D vector addition | indexed row, tuple as right operand | 535.3 | 123.2 | 4.34× faster |
| identity | 2 × 2 | 919.0 | 211.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.5 | 483.3 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,459.0 | 334.0 | 4.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,187.5 | 500.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| interp.unordered | 3 elements | 517.7 | 118.1 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,150.0 | 945.9 | 4.39× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,108.4 | 708.3 | 4.39× faster |
| interp | 3 elements | 504.2 | 114.8 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 542.0 | 4.42× faster |
| split | 1,024 elements | 3,819.0 | 864.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 292.0 | 4.42× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.6 | 125.0 | 4.44× faster |
| meshgrid | two 3-element vectors | 5,845.2 | 1,317.3 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 548.1 | 123.3 | 4.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,106.2 | 472.9 | 4.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 542.0 | 4.46× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,412.5 | 316.6 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.0 | 4.47× faster |
| array split | 3 elements | 3,018.7 | 675.0 | 4.47× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,510.4 | 8,820.0 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 559.6 | 124.3 | 4.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 560.2 | 124.4 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| indices | 32 × 32 | 2,101.5 | 465.8 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,089.6 | 462.5 | 4.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 520.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 459.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,979.2 | 1,095.8 | 4.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 375.0 | 4.55× faster |
| integer operator.true divide | 3 elements, int64 | 549.0 | 120.3 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 500.0 | 4.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| broadcast to | 1,024 elements | 1,400.4 | 304.2 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 208.0 | 4.61× faster |
| prod | 1,024 elements | 2,163.7 | 468.8 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| split | 3 elements | 3,347.3 | 721.9 | 4.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,781.3 | 1,460.4 | 4.64× faster |
| broadcast to | 3 elements | 1,412.9 | 304.0 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 583.0 | 125.0 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,562.5 | 334.0 | 4.68× faster |
| ones like | 1,024 elements | 858.3 | 183.3 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 541.5 | 4.69× faster |
| full | 3 elements | 471.7 | 100.4 | 4.70× faster |
| take | 3 elements | 579.6 | 123.3 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| full like | 3 elements | 575.0 | 121.9 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 687.5 | 145.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.5 | 167.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.5 | 541.5 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| where | 3 elements | 519.8 | 108.8 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| matmul | 3 elements | 516.1 | 107.4 | 4.81× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,947.9 | 1,444.6 | 4.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,629.2 | 6,777.1 | 4.81× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,752.7 | 8,663.3 | 4.82× faster |
| zeros like | 1,024 elements | 793.8 | 164.6 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,872.9 | 1,006.2 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 444.3 | 91.7 | 4.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,383.3 | 285.4 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 541.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,147.9 | 441.7 | 4.86× faster |
| flatnonzero | 1,024 elements | 2,630.2 | 540.6 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,520.5 | 312.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.7 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,016.6 | 6,764.6 | 4.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 708.0 | 4.88× faster |
| zeros like: dtype=float | 512 elements | 814.6 | 166.7 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 584.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 562.5 | 4.89× faster |
| 2D vector addition | existing row, tuple as left operand | 459.2 | 93.8 | 4.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,187.4 | 445.9 | 4.91× faster |
| nonzero | 1,024 elements | 2,381.0 | 485.2 | 4.91× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,030.8 | 209.8 | 4.91× faster |
| vecdot | 3 elements | 468.8 | 95.4 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.3 | 92.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 709.0 | 4.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 709.0 | 4.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 708.0 | 4.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 708.0 | 4.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 708.0 | 4.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 708.0 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,239.6 | 452.1 | 4.95× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,233.3 | 450.0 | 4.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 458.7 | 92.4 | 4.96× faster |
| sum | 1,024 elements | 1,043.2 | 209.9 | 4.97× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 602.0 | 120.8 | 4.98× faster |
| repeat | 3 elements | 561.7 | 112.7 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 209.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 542.0 | 5.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 542.0 | 5.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 542.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,666.0 | 333.0 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 469.1 | 93.7 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,083.0 | 812.5 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,854.0 | 1,958.0 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,729.5 | 541.5 | 5.04× faster |
| 3D vector addition | existing row, tuple as left operand | 482.6 | 95.7 | 5.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 452.0 | 89.5 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,745.8 | 5,864.6 | 5.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.5 | 88.0 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 480.4 | 94.3 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 458.0 | 5.09× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,856.2 | 560.5 | 5.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,968.7 | 4,702.0 | 5.10× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 120.9 | 5.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 455.3 | 89.2 | 5.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,977.0 | 4,687.5 | 5.12× faster |
| 2D vector addition | existing row, tuple as right operand | 456.8 | 89.1 | 5.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 483.6 | 94.2 | 5.13× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.9 | 150.0 | 5.14× faster |
| Output reuse: stack | 512 × 3, float64 | 6,148.0 | 1,195.8 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 542.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 250.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.5 | 625.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 584.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,466.7 | 4,685.4 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,916.5 | 1,895.5 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 167.0 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 167.0 | 5.24× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.0 | 91.2 | 5.24× faster |
| integer operator.matmul | 3 elements, int64 | 497.4 | 94.9 | 5.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 471.7 | 89.9 | 5.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 667.0 | 5.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 667.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 250.0 | 5.25× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,352.1 | 5,781.2 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,545.9 | 4,662.4 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 520.5 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 583.0 | 5.29× faster |
| 3D vector addition | existing row, tuple as right operand | 480.2 | 90.8 | 5.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 709.0 | 5.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.5 | 1,000.0 | 5.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 708.5 | 5.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 481.4 | 90.6 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| degrees | 1,024 elements | 1,272.2 | 238.7 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,066.6 | 4,695.9 | 5.34× faster |
| 2D vector cross product | pre-existing rows | 305.4 | 57.2 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,320.8 | 4,727.0 | 5.36× faster |
| rad2deg | 1,024 elements | 1,275.0 | 237.5 | 5.37× faster |
| Arguments: take clip | 512 × 3, float64 | 4,452.1 | 829.1 | 5.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,887.5 | 537.5 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 812.5 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,389.5 | 443.7 | 5.39× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,222.9 | 4,683.3 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 541.0 | 5.39× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,416.2 | 1,001.5 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,508.3 | 4,704.2 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,529.1 | 279.2 | 5.48× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 137.5 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 167.0 | 5.49× faster |
| Array method: all | 3 elements | 652.6 | 118.7 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 714.6 | 129.2 | 5.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 625.0 | 5.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 625.0 | 5.53× faster |
| random.randint | 1,024 elements | 8,493.1 | 1,534.2 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,554.2 | 279.2 | 5.57× faster |
| interp.unordered | 1,024 elements | 51,944.6 | 9,324.0 | 5.57× faster |
| Array method: any | 1,024 elements | 1,126.2 | 201.9 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,045.9 | 545.9 | 5.58× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 566.5 | 101.5 | 5.58× faster |
| ravel multi index | 1,024 elements | 3,621.7 | 648.1 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 458.0 | 5.59× faster |
| argmax | 3 elements | 607.7 | 108.5 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 542.0 | 5.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 937.5 | 167.0 | 5.61× faster |
| argwhere | 1,024 elements | 3,787.8 | 671.5 | 5.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 312.5 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 6,629.1 | 1,170.8 | 5.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 125.0 | 5.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 375.0 | 5.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 250.0 | 5.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.5 | 125.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,422.9 | 775.0 | 5.71× faster |
| argmin | 3 elements | 610.0 | 106.7 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 958.0 | 167.0 | 5.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.5 | 167.0 | 5.74× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 604.5 | 5.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 458.0 | 5.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 375.0 | 5.78× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,116.6 | 537.5 | 5.80× faster |
| tile | 1,024 elements | 1,887.9 | 324.4 | 5.82× faster |
| deg2rad | 1,024 elements | 1,272.9 | 218.6 | 5.82× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,483.3 | 425.0 | 5.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,462.5 | 420.9 | 5.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 541.0 | 5.85× faster |
| fabs | 1,024 elements | 1,285.6 | 219.4 | 5.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 687.5 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 333.0 | 5.88× faster |
| searchsorted | 3 elements | 573.5 | 97.5 | 5.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 429.2 | 5.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.2 | 200.0 | 5.90× faster |
| radians | 1,024 elements | 1,274.3 | 215.9 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.8 | 404.2 | 5.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 625.0 | 5.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 625.0 | 5.93× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Array method: mean | 3 elements | 1,186.3 | 198.7 | 5.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 334.0 | 5.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 542.0 | 6.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 792.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.0 | 6.00× faster |
| operator.matmul | 3 elements | 516.9 | 85.8 | 6.02× faster |
| inner | 3 elements | 469.4 | 77.5 | 6.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 667.0 | 6.06× faster |
| isneginf | 1,024 elements | 1,132.5 | 184.4 | 6.14× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 287.5 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| unique: return index | 512 elements | 13,941.6 | 2,254.2 | 6.18× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,625.0 | 262.5 | 6.19× faster |
| in-place bitwise and | 3 elements | 520.5 | 84.0 | 6.20× faster |
| around | 3 elements | 611.7 | 98.7 | 6.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 604.5 | 6.20× faster |
| hstack | 3 elements | 831.4 | 133.9 | 6.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,625.0 | 583.0 | 6.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 708.0 | 6.24× faster |
| argsort | 3 elements, non-monotonic | 717.5 | 114.6 | 6.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 708.0 | 6.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 687.5 | 6.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,241.7 | 195.9 | 6.34× faster |
| linspace: dtype=int64 | 512 samples | 3,768.8 | 593.8 | 6.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 229.5 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.6 | 175.0 | 6.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,083.5 | 792.0 | 6.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,083.0 | 791.0 | 6.43× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.1 | 179.2 | 6.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,237.5 | 191.7 | 6.46× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 968.8 | 150.0 | 6.46× faster |
| Output reuse: logical and | 8 × 3, float64 | 975.0 | 150.0 | 6.50× faster |
| mean | 1,024 elements | 1,578.8 | 242.7 | 6.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 541.5 | 6.54× faster |
| Output reuse: logical xor | 8 × 3, float64 | 987.5 | 150.0 | 6.58× faster |
| ones | 3 elements | 536.7 | 81.5 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 55.2 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.4 | 54.9 | 6.62× faster |
| diagflat | 32 elements | 2,457.1 | 368.3 | 6.67× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 54.4 | 6.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 820.8 | 6.81× faster |
| unique: return index | 8 elements | 2,668.8 | 391.7 | 6.81× faster |
| Arguments: unique options | 512 elements | 20,214.6 | 2,954.2 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,549.6 | 8,245.6 | 6.86× faster |
| Output reuse: amin | 8 × 3, float64 | 1,237.5 | 179.2 | 6.91× faster |
| Output reuse: all | 512 × 3, float64 | 4,520.9 | 654.2 | 6.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 500.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 145.8 | 7.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,697.9 | 1,812.5 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.9 | 7.02× faster |
| ones like | 3 elements | 695.2 | 98.8 | 7.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,204.2 | 170.8 | 7.05× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.8 | 162.5 | 7.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 667.0 | 7.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.5 | 667.0 | 7.06× faster |
| isclose | 1,024 elements | 9,652.7 | 1,364.8 | 7.07× faster |
| squared length | 3 elements | 383.8 | 53.9 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 384.1 | 53.9 | 7.13× faster |
| round | 3 elements | 593.8 | 83.3 | 7.13× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,427.1 | 1,741.7 | 7.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.4 | 162.5 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,406.3 | 475.0 | 7.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,481.3 | 1,737.5 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 382.5 | 53.1 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 241.6 | 7.31× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 408.4 | 7.35× faster |
| Output reuse: logical or | 8 × 3, float64 | 981.3 | 133.3 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,709.0 | 1,584.0 | 7.39× faster |
| allclose | 1,024 elements | 10,710.4 | 1,425.6 | 7.51× faster |
| outer | 3 elements | 1,092.7 | 145.4 | 7.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.0 | 395.5 | 7.53× faster |
| cumsum | 3 elements | 856.9 | 113.3 | 7.56× faster |
| ptp | 3 elements | 1,307.9 | 172.7 | 7.57× faster |
| isneginf | 3 elements | 783.1 | 103.3 | 7.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,108.3 | 145.8 | 7.60× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,529.1 | 200.0 | 7.65× faster |
| linspace: dtype=float64 | 8 samples | 2,583.3 | 337.5 | 7.65× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,241.9 | 4,338.1 | 7.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 542.0 | 7.69× faster |
| Output reuse: isneginf | 8 × 3, float64 | 835.5 | 108.3 | 7.71× faster |
| isposinf | 1,024 elements | 1,449.8 | 187.5 | 7.73× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,180.2 | 152.3 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 354.5 | 7.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 542.0 | 7.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,162.3 | 149.7 | 7.76× faster |
| vector norm: ord=1, axis=0 | 8 elements | 970.8 | 125.0 | 7.77× faster |
| random.uniform | 3 elements | 1,041.9 | 133.3 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 250.0 | 7.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,154.1 | 2,700.0 | 7.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,552.1 | 198.0 | 7.84× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,652.3 | 206.7 | 7.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.0 | 667.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 333.5 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,472.9 | 683.4 | 8.01× faster |
| unique: axis=0, return counts | 512 × 2 | 128,541.6 | 16,018.8 | 8.02× faster |
| outer | 1,024 elements | 8,636.5 | 1,070.6 | 8.07× faster |
| cumprod | 3 elements | 800.6 | 98.1 | 8.16× faster |
| zeros like | 3 elements | 635.2 | 77.7 | 8.18× faster |
| prod | 3 elements | 844.0 | 102.9 | 8.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 208.0 | 8.21× faster |
| diagflat | 3 elements | 2,165.0 | 262.3 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 333.0 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 333.0 | 8.26× faster |
| var | 1,024 elements | 5,176.7 | 625.6 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,729.5 | 209.0 | 8.28× faster |
| squared distance | 3 elements | 639.7 | 77.2 | 8.29× faster |
| 3D vector squared distance | pre-existing rows | 641.9 | 77.4 | 8.29× faster |
| std | 1,024 elements | 5,440.6 | 653.3 | 8.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,633.3 | 195.9 | 8.34× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,633.3 | 195.9 | 8.34× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 295,694.4 | 35,427.3 | 8.35× faster |
| linspace: endpoint=False | 512 samples | 2,645.9 | 316.7 | 8.35× faster |
| Output reuse: any | 512 × 3, float64 | 4,200.0 | 500.0 | 8.40× faster |
| indices | 2 × 2 | 1,503.3 | 178.5 | 8.42× faster |
| Arguments: index memoryview | 8 × 3, float64 | 983.4 | 116.7 | 8.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,166.0 | 375.0 | 8.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,458.4 | 645.9 | 8.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,708.5 | 1,375.0 | 8.52× faster |
| linspace: retstep=True | 512 samples | 2,879.2 | 337.5 | 8.53× faster |
| linspace: dtype=bool | 8 samples | 2,773.0 | 325.0 | 8.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.5 | 375.0 | 8.56× faster |
| 2D vector squared distance | pre-existing rows | 639.6 | 74.5 | 8.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 334.0 | 8.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,791.0 | 208.0 | 8.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 375.0 | 8.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 375.0 | 8.78× faster |
| any | 3 elements | 1,098.1 | 124.8 | 8.80× faster |
| unique: axis=0, return index | 512 × 2 | 136,937.6 | 15,479.1 | 8.85× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,254.2 | 141.7 | 8.85× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 441.7 | 8.86× faster |
| interp.periodic | 3 elements | 5,052.1 | 570.2 | 8.86× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,113.5 | 238.1 | 8.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 333.0 | 8.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,110.4 | 125.0 | 8.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,666.0 | 187.5 | 8.89× faster |
| linspace: retstep=True | 8 samples | 2,416.7 | 270.9 | 8.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,251.7 | 474.6 | 8.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,391.7 | 16,056.3 | 8.99× faster |
| linspace: endpoint=False | 8 samples | 2,229.2 | 245.8 | 9.07× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,150.0 | 2,212.5 | 9.11× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,272.5 | 137.1 | 9.28× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 129.2 | 9.29× faster |
| distance | 3 elements | 965.5 | 103.6 | 9.32× faster |
| 3D vector distance | pre-existing rows | 970.3 | 103.3 | 9.39× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,281.5 | 135.8 | 9.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 645.5 | 9.46× faster |
| sum | 3 elements | 844.9 | 89.3 | 9.46× faster |
| amax | 3 elements | 821.2 | 86.4 | 9.50× faster |
| linspace | 1,024 elements | 2,991.5 | 312.9 | 9.56× faster |
| amin | 3 elements | 820.6 | 85.1 | 9.64× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,524.0 | 157.9 | 9.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,042.0 | 625.0 | 9.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,603.1 | 1,200.0 | 9.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,179.1 | 225.0 | 9.68× faster |
| 2D vector distance | pre-existing rows | 968.1 | 99.9 | 9.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,191.7 | 225.0 | 9.74× faster |
| isposinf | 3 elements | 1,001.5 | 102.3 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,814.6 | 183.4 | 9.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 625.0 | 9.90× faster |
| roll | 1,024 elements | 3,527.9 | 347.9 | 10.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,058.3 | 104.2 | 10.16× faster |
| clip | 3 elements | 1,161.6 | 113.8 | 10.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,224.8 | 118.3 | 10.35× faster |
| Output reuse: mean | 8 × 3, float64 | 2,075.0 | 200.0 | 10.38× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,803.5 | 462.5 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 625.0 | 10.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,302.0 | 691.7 | 10.56× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,606.0 | 151.2 | 10.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,714.6 | 158.3 | 10.83× faster |
| 3D vector length (norm) | pre-existing rows | 674.5 | 61.7 | 10.93× faster |
| linalg.norm | 3 elements | 675.1 | 61.7 | 10.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 209.0 | 10.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 208.5 | 10.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 208.0 | 11.02× faster |
| 2D vector length (norm) | pre-existing rows | 674.8 | 60.7 | 11.12× faster |
| mean | 3 elements | 1,365.0 | 122.3 | 11.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,577.1 | 1,279.1 | 11.40× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,388.5 | 121.5 | 11.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.5 | 209.0 | 11.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 187.5 | 11.55× faster |
| interp | 1,024 elements | 4,873.5 | 416.2 | 11.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,475.0 | 125.0 | 11.80× faster |
| random.randint | 3 elements | 2,198.7 | 184.2 | 11.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,054.2 | 420.8 | 12.01× faster |
| any | 1,024 elements | 1,498.3 | 124.6 | 12.02× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,442.1 | 118.1 | 12.21× faster |
| all | 3 elements | 1,055.7 | 84.9 | 12.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,812.5 | 459.0 | 12.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.5 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| unique: return counts | 8 elements | 4,498.0 | 345.8 | 13.01× faster |
| roll | 3 elements | 3,329.2 | 253.8 | 13.12× faster |
| linalg.det | 3 × 3 | 1,456.0 | 110.8 | 13.14× faster |
| determinant | 3 × 3 | 1,462.9 | 110.8 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,339.5 | 402.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,166.0 | 458.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,166.5 | 458.0 | 13.46× faster |
| argwhere | 3 elements | 1,257.6 | 92.3 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,291.5 | 459.0 | 13.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,777.1 | 562.5 | 13.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,658.3 | 191.7 | 13.87× faster |
| tile | 3 elements | 1,613.1 | 116.0 | 13.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.4 | 13.96× faster |
| Arguments: unique equal nan | 8 elements | 4,356.3 | 308.4 | 14.13× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,041.5 | 144.4 | 14.14× faster |
| normalize | 3 elements | 1,084.0 | 76.5 | 14.17× faster |
| linspace | 3 elements | 2,283.2 | 160.5 | 14.23× faster |
| 3D vector normalization | pre-existing rows | 1,114.9 | 76.5 | 14.57× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.5 | 333.0 | 14.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,187.5 | 417.0 | 14.84× faster |
| 2D vector normalization | pre-existing rows | 1,117.5 | 75.1 | 14.88× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,702.7 | 181.2 | 14.92× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,752.1 | 450.0 | 15.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 333.0 | 15.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,264.6 | 341.7 | 15.41× faster |
| Arguments: unique options | 8 elements | 7,597.9 | 487.5 | 15.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,773.0 | 816.7 | 15.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,945.8 | 437.5 | 15.88× faster |
| Arguments: var correction | 8 × 3, float64 | 5,170.8 | 325.0 | 15.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 334.0 | 16.09× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,364.6 | 145.8 | 16.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 333.5 | 16.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 333.0 | 16.52× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,278.1 | 1,630.8 | 16.73× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,085.4 | 300.0 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.0 | 16.95× faster |
| nanmax | 3 elements, finite/NaN | 1,533.5 | 90.4 | 16.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 334.0 | 17.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 333.0 | 17.14× faster |
| random.seed | seed value | 1,513.8 | 88.1 | 17.18× faster |
| nanmin | 3 elements, finite/NaN | 1,533.5 | 89.0 | 17.23× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,550.0 | 316.6 | 17.53× faster |
| Arguments: std correction | 8 × 3, float64 | 5,468.8 | 302.0 | 18.11× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,412.5 | 295.8 | 18.30× faster |
| Array protocol: contains | 3 int64 elements | 962.1 | 50.8 | 18.94× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,379.2 | 702.1 | 19.06× faster |
| unique | 3 elements | 3,500.0 | 182.0 | 19.23× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,185.4 | 181.7 | 23.03× faster |
| nansum | 3 elements, finite/NaN | 2,161.3 | 90.6 | 23.86× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,138.5 | 171.5 | 24.13× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,085.6 | 1,140.8 | 24.62× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,839.6 | 577.0 | 27.45× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,237.3 | 1,296.2 | 28.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,079.2 | 600.0 | 30.13× faster |
| unique: axis=0, return index | 8 × 2 | 12,989.6 | 429.2 | 30.26× faster |
| unique: axis=0, return counts | 8 × 2 | 14,791.6 | 437.5 | 33.81× faster |
| isclose | 3 elements | 7,370.6 | 216.2 | 34.09× faster |
| std | 3 elements | 4,713.1 | 122.5 | 38.47× faster |
| var | 3 elements | 4,400.0 | 93.1 | 47.26× faster |
| allclose | 3 elements | 8,328.1 | 123.3 | 67.54× faster |
| 3D vector cross product | pre-existing rows | 9,466.7 | 81.0 | 116.87× faster |
| cross | 3 elements | 9,535.9 | 81.0 | 117.73× faster |
| Array protocol: repr | 3 int64 elements | 10,043.5 | 81.8 | 122.78× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,377.9 | 157.9 | 160.72× faster |
| coplanar | 4 points | 11,799.6 | 49.4 | 238.86× faster |
| coplanar | 1,024 points | 691,910.6 | 1,081.3 | 639.89× faster |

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
