# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 19:15 MST on **fluffy**

**4374 benchmark measurements** · **2187 NumPy comparisons**

nvarray faster than NumPy: **2133/2187**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.88× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,095.0 | 46,114.5 | 3.81× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,788.0 | 33,242.0 | 2.82× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,968.0 | 28,374.0 | 2.59× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,271.0 | 5,783.5 | 2.55× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,770.5 | 33,977.5 | 2.30× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,596.0 | 33,556.0 | 2.30× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 349.5 | 603.0 | 1.73× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,979.5 | 7,976.5 | 1.60× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,401.5 | 8,225.0 | 1.52× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,101.5 | 7,516.5 | 1.47× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 397.5 | 573.5 | 1.44× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 390.5 | 547.5 | 1.40× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 418.0 | 572.5 | 1.37× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,654.0 | 11,741.5 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 11,439.5 | 15,276.0 | 1.34× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 328.5 | 415.0 | 1.26× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,857.0 | 14,935.5 | 1.26× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 333.5 | 420.0 | 1.26× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 336.5 | 414.5 | 1.23× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 337.0 | 413.5 | 1.23× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 571.5 | 696.0 | 1.22× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 335.0 | 407.0 | 1.21× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 335.5 | 407.0 | 1.21× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,769.0 | 25,554.0 | 1.17× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,250.0 | 17,567.5 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,012.0 | 12,645.5 | 1.15× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,747.0 | 12,104.5 | 1.13× slower |
| fmin.different **NumPy wins** | 1,024 elements | 469.5 | 525.0 | 1.12× slower |
| fmax **NumPy wins** | 1,024 elements | 502.5 | 560.0 | 1.11× slower |
| fmin **NumPy wins** | 1,024 elements | 501.5 | 558.0 | 1.11× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,582.5 | 16,076.5 | 1.10× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,693.0 | 16,037.5 | 1.09× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 221,349.0 | 239,009.5 | 1.08× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,159.0 | 1,238.5 | 1.07× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.6 | 55.8 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.2 | 132.6 | 1.03× slower |
| maximum **NumPy wins** | 1,024 elements | 428.9 | 443.3 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,530.1 | 10,870.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,200.0 | 6,360.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,830.0 | 5,970.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,340.0 | 7,515.1 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,696.5 | 5,808.5 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,690.5 | 5,768.5 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,721.5 | 5,790.0 | 1.01× slower |
| minimum **NumPy wins** | 1,024 elements | 435.6 | 437.2 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,670.0 | 8,697.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.2 | 56.3 | 1.00× slower |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 13,350.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| asarray | 3 elements | 67.0 | 67.0 | same speed |
| argmax | 1,024 elements | 1,065.0 | 1,064.5 | 1.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,654.0 | 8,643.5 | 1.00× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,408.5 | 6,394.0 | 1.00× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,816.5 | 5,775.0 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,728.0 | 8,655.5 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 16,000.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,750.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,600.0 | 1.01× faster |
| Array method: min | 1,024 elements | 456.1 | 449.8 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 20,450.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,849.0 | 5,742.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,755.1 | 9,560.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 11,700.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 14,900.0 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,600.0 | 7,400.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,195.0 | 5,050.0 | 1.03× faster |
| Array method: max | 1,024 elements | 458.3 | 445.2 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,367.0 | 6,185.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.0 | 6,250.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,000.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.1 | 10,670.0 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 12,400.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,347.5 | 6,134.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 5,330.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 10,900.0 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,695.5 | 8,385.0 | 1.04× faster |
| sinh | 1,024 elements | 6,485.5 | 6,251.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,100.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,391.0 | 6,148.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,925.5 | 6,661.5 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,665.5 | 8,335.0 | 1.04× faster |
| log10 | 1,024 elements | 5,300.0 | 5,093.0 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,716.5 | 8,368.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,600.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 221.3 | 212.3 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 9,400.0 | 1.04× faster |
| sin | 1,024 elements | 4,032.5 | 3,866.9 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,398.5 | 6,131.5 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,691.5 | 8,327.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,300.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,102.0 | 3,926.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,153.0 | 70,841.5 | 1.05× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,416.5 | 6,124.5 | 1.05× faster |
| log1p | 1,024 elements | 5,048.0 | 4,799.5 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 5,560.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,100.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,100.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 5,505.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,896.0 | 3,690.5 | 1.06× faster |
| cos | 1,024 elements | 4,268.9 | 4,032.8 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,121.5 | 16,144.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,950.0 | 11,200.0 | 1.07× faster |
| tan | 1,024 elements | 4,421.2 | 4,128.4 | 1.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 840.0 | 1.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 840.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,600.0 | 10,800.0 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,436.5 | 81,251.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,266.1 | 1,173.7 | 1.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,950.0 | 1.08× faster |
| arctan | 1,024 elements | 3,494.5 | 3,225.5 | 1.08× faster |
| arctan2 | 1,024 elements | 9,064.4 | 8,299.2 | 1.09× faster |
| sin out | 512 elements | 2,360.0 | 2,160.0 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,200.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.1 | 88.4 | 1.10× faster |
| arccos | 1,024 elements | 4,557.8 | 4,148.4 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 10,700.0 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 239.0 | 216.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 899.9 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 8,800.0 | 1.11× faster |
| true divide | 1,024 elements | 487.2 | 435.5 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,200.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| divide | 1,024 elements | 464.2 | 414.5 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,701.5 | 63,676.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 8,200.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 8,500.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 8,600.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,689.5 | 80,897.0 | 1.15× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.0 | 4,595.0 | 1.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,868.0 | 16,384.0 | 1.15× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,765.5 | 3,268.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 690.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 189.0 | 163.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| pow | 1,024 elements | 6,801.3 | 5,849.1 | 1.16× faster |
| power | 1,024 elements | 7,172.3 | 6,161.9 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 8,670.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 4,100.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,380.8 | 1,176.5 | 1.17× faster |
| bincount | 1,024 elements | 1,257.0 | 1,070.5 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,600.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 800.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,550.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 8,100.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 120.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 8,500.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 271.4 | 228.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,239.0 | 50,572.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,685.0 | 6,440.0 | 1.19× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 385.0 | 1.19× faster |
| Array method: transpose | 3 elements | 198.0 | 165.5 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,933.0 | 4,115.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,555.5 | 11,250.0 | 1.20× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,469.5 | 2,869.0 | 1.21× faster |
| Array method: reshape | 1,024 elements | 172.6 | 142.6 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,242.0 | 4,305.5 | 1.22× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 385.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| logical and | 1,024 elements | 793.5 | 643.7 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,650.0 | 1.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,218.5 | 6,576.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,556.0 | 5,242.0 | 1.25× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 390.0 | 1.26× faster |
| log2 | 1,024 elements | 3,691.0 | 2,935.5 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,700.0 | 1.26× faster |
| Array method: ravel | 3 elements | 115.2 | 91.4 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,200.0 | 1.27× faster |
| sqrt out | 512 elements | 510.0 | 400.0 | 1.27× faster |
| log | 1,024 elements | 3,700.0 | 2,891.0 | 1.28× faster |
| zeros | 1,024 elements | 200.6 | 156.6 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,085.0 | 20,200.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,560.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,973.5 | 3,825.5 | 1.30× faster |
| unique | 1,024 elements | 8,137.7 | 6,241.6 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| ptp | 1,024 elements | 1,641.0 | 1,256.5 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,010.0 | 9,935.0 | 1.31× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 329,484.0 | 251,497.5 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 2,400.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 2,400.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,500.0 | 20,155.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 119.4 | 90.7 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,535.0 | 20,150.0 | 1.32× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 4,220.0 | 1.32× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,527.5 | 36,820.5 | 1.32× faster |
| random.rand | 1,024 elements | 3,956.5 | 3,001.5 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,200.0 | 1.32× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 970.0 | 1.32× faster |
| sqrt | 1,024 elements | 611.9 | 463.4 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 520.0 | 1.33× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 2,755.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,995.0 | 20,175.0 | 1.34× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,733.5 | 3,534.0 | 1.34× faster |
| operator.right shift | 1,024 elements | 573.1 | 427.6 | 1.34× faster |
| logical xor | 1,024 elements | 858.0 | 639.6 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,635.0 | 21,270.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,000.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,366.7 | 1,012.2 | 1.35× faster |
| hypot | 1,024 elements | 4,265.7 | 3,153.5 | 1.35× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 440,407.0 | 324,871.5 | 1.36× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.0 | 1,350.0 | 1.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 550.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,535.0 | 20,190.0 | 1.36× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,799.0 | 3,518.5 | 1.36× faster |
| negative | 1,024 elements | 373.7 | 273.9 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,005.0 | 9,530.0 | 1.36× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 355.5 | 259.5 | 1.37× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 354.0 | 258.0 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,214.5 | 1,613.0 | 1.37× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,440.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,715.0 | 20,170.0 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,200.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| Array method: reshape | 3 elements | 171.7 | 124.6 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| exp | 1,024 elements | 3,204.0 | 2,321.0 | 1.38× faster |
| Column-major output: add | 16 × 8, float64, transposed | 359.0 | 260.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| empty | 1,024 elements | 141.6 | 102.5 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,270.0 | 9,605.0 | 1.38× faster |
| right shift | 1,024 elements | 579.9 | 419.6 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,800.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 8,100.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,450.0 | 8,200.0 | 1.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,355.0 | 970.0 | 1.40× faster |
| absolute | 1,024 elements | 380.3 | 271.7 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 8,500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Column-major output: less | 16 × 8, float64, transposed | 345.5 | 246.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,100.0 | 1.40× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 405.0 | 1.41× faster |
| count nonzero | 1,024 elements | 511.0 | 363.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 367.7 | 260.8 | 1.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,520.0 | 20,220.0 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| floor | 1,024 elements | 398.4 | 280.9 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 660.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 350.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 699.9 | 1.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.5 | 333.5 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| subtract | 1,024 elements | 429.7 | 299.4 | 1.44× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.5 | 240.0 | 1.44× faster |
| trunc | 1,024 elements | 438.0 | 305.0 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 675.0 | 1.44× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,067.5 | 1,436.5 | 1.44× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,499.5 | 257,559.5 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,876.1 | 1,987.3 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 355.0 | 245.0 | 1.45× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 349.5 | 241.0 | 1.45× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 344.5 | 237.5 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 720.0 | 1.45× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 348.5 | 240.0 | 1.45× faster |
| random.seed | seed value | 1,382.0 | 951.0 | 1.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 550.0 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 550.0 | 1.45× faster |
| ceil | 1,024 elements | 389.6 | 267.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,700.0 | 1.46× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,226.0 | 5,635.0 | 1.46× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,564.0 | 1,068.5 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,800.0 | 1.46× faster |
| isnan | 1,024 elements | 411.5 | 281.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,194.7 | 814.7 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,628.3 | 1,107.8 | 1.47× faster |
| divmod | 1,024 elements | 5,214.4 | 3,539.2 | 1.47× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 353.0 | 239.5 | 1.47× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.5 | 246.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 385.0 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,810.0 | 1.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.4 | 148.8 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 540.0 | 1.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 540.0 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 361.5 | 244.0 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| nvarray | 3 elements | 127.9 | 86.1 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.5 | 241.5 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 383.8 | 257.0 | 1.49× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 575.0 | 1.50× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,765.0 | 7,195.5 | 1.50× faster |
| abs | 1,024 elements | 387.9 | 259.2 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,845.0 | 3,905.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,280.8 | 855.1 | 1.50× faster |
| nvarray | 1,024 elements | 202.2 | 134.9 | 1.50× faster |
| in-place power | 3 elements | 599.9 | 400.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| isfinite | 1,024 elements | 406.0 | 270.5 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,981.5 | 3,317.5 | 1.50× faster |
| logical not | 1,024 elements | 696.3 | 463.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| sign | 1,024 elements | 711.9 | 472.6 | 1.51× faster |
| multiply | 1,024 elements | 441.3 | 292.5 | 1.51× faster |
| Column-major output: add | 16 × 8, int64, transposed | 371.0 | 245.5 | 1.51× faster |
| square | 1,024 elements | 446.0 | 295.0 | 1.51× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 484,150.5 | 319,232.5 | 1.52× faster |
| isinf | 1,024 elements | 410.5 | 270.5 | 1.52× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 560.0 | 1.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| empty | 3 elements | 124.8 | 82.1 | 1.52× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,875.0 | 3,845.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,820.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 403.5 | 263.3 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 775.0 | 1.54× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| zeros | 3 elements | 128.1 | 83.3 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,110.0 | 3,318.5 | 1.54× faster |
| float64 | scalar 3 | 124.0 | 80.5 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,907.5 | 1,238.2 | 1.54× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,212.5 | 9,851.5 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 406.6 | 263.2 | 1.54× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,175.0 | 4,640.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 730.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| integer mod | 1,024 elements, int64 | 1,720.1 | 1,107.2 | 1.55× faster |
| equal | 1,024 elements | 407.0 | 261.7 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| Array method: all | 1,024 elements | 777.0 | 499.4 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,636.8 | 1,051.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 395.6 | 252.4 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 7,650.0 | 1.57× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 842.5 | 537.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: fmax | 512 × 3, float64 | 865.0 | 550.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,050.0 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| iterable | 3 elements | 110.5 | 70.0 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 285.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,050.0 | 7,600.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| mod | 1,024 elements | 4,858.4 | 3,058.1 | 1.59× faster |
| add | 1,024 elements | 452.0 | 284.5 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 457.6 | 287.8 | 1.59× faster |
| greater | 1,024 elements | 418.6 | 263.2 | 1.59× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 980.0 | 1.59× faster |
| operator.divmod | 1,024 elements | 1,999.2 | 1,253.7 | 1.59× faster |
| rint | 1,024 elements | 458.0 | 287.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,700.0 | 1.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,100.0 | 4,440.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,530.0 | 1,580.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,300.0 | 1.60× faster |
| iterable | 1,024 elements | 111.5 | 69.5 | 1.60× faster |
| bitwise xor | 1,024 elements | 475.2 | 296.2 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 6,200.0 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 645.0 | 400.0 | 1.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 650.0 | 1.62× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 863.0 | 533.5 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,055.5 | 3,741.0 | 1.62× faster |
| power | 3 elements | 257.7 | 159.1 | 1.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,110.0 | 1,920.0 | 1.62× faster |
| random.uniform | 1,024 elements | 4,724.0 | 2,916.0 | 1.62× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,087.0 | 3,133.5 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 5,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,150.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 215.0 | 1.63× faster |
| floor divide | 1,024 elements | 5,084.7 | 3,119.4 | 1.63× faster |
| around.decimals | 1,024 elements | 2,220.5 | 1,359.5 | 1.63× faster |
| take | 1,024 elements | 1,342.0 | 821.0 | 1.63× faster |
| Array method: astype | 1,024 elements | 458.1 | 280.1 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,750.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| less | 1,024 elements | 408.8 | 249.6 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 6,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 699.9 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 760.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,450.0 | 2,700.0 | 1.65× faster |
| greater equal | 1,024 elements | 424.8 | 257.7 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,465.3 | 1,488.1 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,700.0 | 1.66× faster |
| left shift | 1,024 elements | 505.0 | 304.4 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 606.3 | 365.1 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 6,500.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,850.0 | 1.66× faster |
| integer less | 1,024 elements, int64 | 415.2 | 249.4 | 1.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| operator.left shift | 1,024 elements | 529.3 | 317.6 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place power | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| Array method: copy | 3 elements | 170.3 | 102.1 | 1.67× faster |
| round.decimals | 1,024 elements | 2,289.0 | 1,372.0 | 1.67× faster |
| remainder | 1,024 elements | 4,904.7 | 2,938.8 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,650.0 | 1.67× faster |
| pow | 3 elements | 256.7 | 153.4 | 1.67× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,441.5 | 2,056.5 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| radians | 3 elements | 215.8 | 128.3 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,430.0 | 1.69× faster |
| subtract | 3 elements | 241.4 | 143.0 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 225.0 | 1.69× faster |
| deg2rad | 3 elements | 216.3 | 128.0 | 1.69× faster |
| bitwise or | 1,024 elements | 478.3 | 283.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| integer add | 1,024 elements, int64 | 486.4 | 287.3 | 1.69× faster |
| add | 3 elements | 242.8 | 143.4 | 1.69× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| fabs | 3 elements | 238.5 | 140.5 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 420.6 | 247.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| invert | 1,024 elements | 469.5 | 275.9 | 1.70× faster |
| integer greater | 1,024 elements, int64 | 426.3 | 250.2 | 1.70× faster |
| less equal | 1,024 elements | 427.5 | 250.9 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 423.6 | 248.6 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.9 | 261.4 | 1.71× faster |
| Output reuse: square | 8 × 3, float64 | 290.1 | 170.0 | 1.71× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| Array method: flatten | 3 elements | 174.1 | 101.9 | 1.71× faster |
| array | 3 elements | 228.0 | 133.1 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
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
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| trunc | 3 elements | 243.5 | 142.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 427.9 | 248.8 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,100.0 | 1.72× faster |
| integer absolute | 1,024 elements, int64 | 446.1 | 259.1 | 1.72× faster |
| vecdot | 1,024 elements | 843.0 | 489.5 | 1.72× faster |
| bitwise not | 1,024 elements | 453.1 | 262.7 | 1.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 950.0 | 550.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 503.8 | 291.6 | 1.73× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,728.0 | 13,141.5 | 1.73× faster |
| fromiter | 3 elements | 441.5 | 255.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 450.4 | 259.8 | 1.73× faster |
| fmin | 3 elements | 268.0 | 154.5 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.2 | 283.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 434.3 | 249.6 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,150.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| square | 3 elements | 234.5 | 134.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 338.9 | 193.5 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| fmax | 3 elements | 266.0 | 151.5 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 488.6 | 278.1 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| multiply | 3 elements | 259.3 | 147.3 | 1.76× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 498,533.0 | 282,993.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| operator.xor | 1,024 elements | 492.2 | 278.2 | 1.77× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 722.0 | 408.0 | 1.77× faster |
| Array method: copy | 1,024 elements | 334.3 | 188.8 | 1.77× faster |
| sqrt out | 8 elements | 310.0 | 175.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| isclose | 128 × 128, strided float64, broadcast column | 45,643.0 | 25,736.5 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 468.7 | 264.0 | 1.78× faster |
| not equal | 1,024 elements | 441.2 | 248.4 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 495.0 | 1.78× faster |
| mod | 3 elements | 249.6 | 140.1 | 1.78× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,581.0 | 13,791.0 | 1.78× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.9 | 254.4 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| bitwise invert | 1,024 elements | 474.9 | 264.9 | 1.79× faster |
| bitwise and | 1,024 elements | 506.7 | 282.6 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 290.0 | 1.79× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,733.5 | 6,533.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,283.1 | 2,382.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| frombuffer.writable | 3 elements | 184.0 | 102.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,800.0 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,040.0 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 101.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| remainder | 3 elements | 255.2 | 140.9 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,160.0 | 15,535.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,130.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| count nonzero | 16,384 values, packed bool | 822.0 | 452.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,084.0 | 25,758.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| empty like | 3 elements | 207.0 | 113.0 | 1.83× faster |
| logical or | 1,024 elements | 749.7 | 409.1 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 452.5 | 246.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 269.2 | 146.4 | 1.84× faster |
| degrees | 3 elements | 219.6 | 119.3 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 7,000.0 | 1.84× faster |
| arcsinh | 3 elements | 259.0 | 140.5 | 1.84× faster |
| concatenate | 3 elements | 391.0 | 212.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| integer operator.multiply | 1,024 elements, int64 | 665.5 | 359.2 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,050.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 463.6 | 250.1 | 1.85× faster |
| sinh | 3 elements | 254.0 | 137.0 | 1.85× faster |
| integer operator.invert | 1,024 elements, int64 | 479.2 | 258.4 | 1.85× faster |
| log10 | 3 elements | 244.0 | 131.5 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 525.6 | 283.2 | 1.86× faster |
| Array method: astype | 3 elements | 216.5 | 116.6 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| concatenate | 1,024 elements | 734.5 | 395.5 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,450.0 | 6,700.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 6,400.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,650.0 | 6,800.0 | 1.86× faster |
| ndim | 3 elements | 160.0 | 86.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 436.1 | 234.1 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,824.5 | 6,873.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| ndim | 1,024 elements | 160.0 | 85.5 | 1.87× faster |
| arcsin | 3 elements | 239.0 | 127.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 320.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 525.0 | 280.0 | 1.88× faster |
| signbit | 3 elements | 240.0 | 127.5 | 1.88× faster |
| logical xor | 3 elements | 242.5 | 128.8 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 6,000.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,550.0 | 1,350.0 | 1.89× faster |
| log1p | 3 elements | 243.0 | 128.5 | 1.89× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,568.5 | 4,527.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,850.0 | 1.90× faster |
| rad2deg | 3 elements | 217.9 | 114.7 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,200.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,600.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| expm1 | 3 elements | 241.0 | 126.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,900.0 | 1.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 599.9 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 3,100.0 | 1.92× faster |
| Output reuse: less equal | 512 × 3, float64 | 595.0 | 310.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| true divide | 3 elements | 247.3 | 128.6 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 265.6 | 137.8 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.3 | 144.9 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 700.0 | 1.93× faster |
| isfinite | 3 elements | 248.0 | 128.5 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.0 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,550.0 | 1.94× faster |
| signbit | 1,024 elements | 380.5 | 196.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 121.5 | 1.94× faster |
| arctan | 3 elements | 242.5 | 125.0 | 1.94× faster |
| isnan | 3 elements | 246.5 | 127.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 267.2 | 137.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,800.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,900.0 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.0 | 3,540.0 | 1.95× faster |
| exp | 3 elements | 236.0 | 121.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 210.0 | 1.95× faster |
| isinf | 3 elements | 248.0 | 127.0 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 625.1 | 320.0 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.0 | 207.5 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.8 | 144.6 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,492.8 | 760.6 | 1.96× faster |
| divide | 3 elements | 249.3 | 126.9 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,500.7 | 761.6 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,499.7 | 760.7 | 1.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,800.0 | 1.97× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| integer true divide | 1,024 elements, int64 | 1,240.0 | 626.6 | 1.98× faster |
| log | 3 elements | 243.5 | 123.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 5,900.0 | 1.98× faster |
| integer multiply | 3 elements, int64 | 251.9 | 126.8 | 1.99× faster |
| floor divide | 3 elements | 267.3 | 134.3 | 1.99× faster |
| integer subtract | 3 elements, int64 | 239.2 | 119.8 | 2.00× faster |
| integer add | 3 elements, int64 | 239.8 | 120.1 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,246.0 | 1,624.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| operator.divmod | 3 elements | 570.1 | 285.0 | 2.00× faster |
| right shift | 3 elements | 241.0 | 120.3 | 2.00× faster |
| integer divmod | 3 elements, int64 | 538.1 | 267.9 | 2.01× faster |
| bitwise xor | 3 elements | 241.9 | 120.3 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 281.5 | 139.0 | 2.03× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,294.5 | 1,132.5 | 2.03× faster |
| Output reuse: ceil | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: isfinite | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| arctan2 | 3 elements | 257.5 | 126.5 | 2.04× faster |
| tan | 3 elements | 218.5 | 107.3 | 2.04× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,258.0 | 616.6 | 2.04× faster |
| logical or | 3 elements | 249.0 | 122.0 | 2.04× faster |
| fmin.different | 3 elements | 240.0 | 117.5 | 2.04× faster |
| unique: return counts | 512 elements | 7,265.0 | 3,535.0 | 2.06× faster |
| integer greater | 3 elements, int64 | 240.9 | 117.1 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 515.0 | 250.0 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| bitwise and | 3 elements | 242.5 | 117.3 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| log2 | 3 elements | 256.5 | 124.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,585.0 | 14,730.0 | 2.08× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 260.0 | 2.08× faster |
| normalize | 1,024 elements | 1,850.0 | 890.4 | 2.08× faster |
| integer divide | 1,024 elements, int64 | 1,294.7 | 622.3 | 2.08× faster |
| copy | 3 elements | 308.0 | 148.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 243.7 | 117.0 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| column stack | 1,024 elements | 1,745.5 | 837.5 | 2.08× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,580.0 | 14,665.0 | 2.09× faster |
| bitwise or | 3 elements | 251.7 | 120.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 476.5 | 227.5 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 238.8 | 114.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.0 | 210.0 | 2.10× faster |
| copy | 1,024 elements | 503.0 | 240.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 499.9 | 2.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,885.0 | 14,670.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| bitwise invert | 3 elements | 214.1 | 101.4 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 850.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| empty like | 1,024 elements | 238.0 | 112.0 | 2.12× faster |
| floor | 3 elements | 228.1 | 107.3 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 263.2 | 123.2 | 2.14× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,090.0 | 510.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| rint | 3 elements | 247.0 | 115.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| cos | 3 elements | 222.6 | 103.8 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| sin | 3 elements | 225.0 | 104.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| ceil | 3 elements | 229.2 | 106.4 | 2.15× faster |
| integer pow | 3 elements, int64 | 238.8 | 110.8 | 2.16× faster |
| integer mod | 3 elements, int64 | 240.1 | 111.3 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 688.5 | 319.0 | 2.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,275.0 | 3,370.0 | 2.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 409.5 | 189.5 | 2.16× faster |
| integer less equal | 3 elements, int64 | 240.4 | 111.2 | 2.16× faster |
| sqrt | 3 elements | 213.4 | 98.7 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 412.0 | 190.5 | 2.16× faster |
| integer not equal | 3 elements, int64 | 240.8 | 111.3 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 409.5 | 189.0 | 2.17× faster |
| where | 1,024 elements | 1,069.2 | 492.9 | 2.17× faster |
| isscalar | 3 elements | 531.5 | 245.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 7,050.0 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,285.3 | 592.2 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 4,064.3 | 1,870.6 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,150.0 | 2.17× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,766.0 | 21,499.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| isscalar | 1,024 elements | 538.0 | 247.0 | 2.18× faster |
| logical and | 3 elements | 248.1 | 113.9 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| squared length | 16,384 values, packed bool | 822.0 | 376.5 | 2.18× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 990.0 | 453.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,000.0 | 2.19× faster |
| left shift | 3 elements | 243.2 | 111.1 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 315.0 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,535.0 | 700.0 | 2.19× faster |
| size | 3 elements | 198.5 | 90.5 | 2.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.5 | 172.5 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 421.5 | 191.5 | 2.20× faster |
| integer negative | 3 elements, int64 | 212.1 | 96.2 | 2.20× faster |
| hypot | 3 elements | 246.7 | 111.7 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| integer less | 3 elements, int64 | 254.5 | 114.7 | 2.22× faster |
| bitwise not | 3 elements | 213.9 | 96.4 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 360.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 6,700.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 5,800.0 | 2.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 970.0 | 2.23× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 220.0 | 2.23× faster |
| greater | 3 elements | 248.0 | 111.2 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 385.7 | 172.9 | 2.23× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 913.0 | 409.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 5,500.0 | 2.24× faster |
| size | 1,024 elements | 201.5 | 90.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 7,100.0 | 2.24× faster |
| less | 3 elements | 259.8 | 115.8 | 2.24× faster |
| greater equal | 3 elements | 260.7 | 116.2 | 2.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,955.0 | 870.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,123.0 | 941.5 | 2.25× faster |
| integer power | 3 elements, int64 | 252.1 | 111.8 | 2.25× faster |
| equal | 3 elements | 249.7 | 110.7 | 2.26× faster |
| integer remainder | 3 elements, int64 | 239.5 | 106.1 | 2.26× faster |
| 2D vector component-wise division | pre-existing rows | 260.5 | 115.4 | 2.26× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| invert | 3 elements | 220.9 | 97.6 | 2.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| integer equal | 3 elements, int64 | 253.2 | 111.8 | 2.26× faster |
| not equal | 3 elements | 249.0 | 109.8 | 2.27× faster |
| less equal | 3 elements | 253.0 | 111.5 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 271.1 | 119.3 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,500.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 264.8 | 116.3 | 2.28× faster |
| sign | 3 elements | 218.5 | 95.7 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 532.0 | 232.5 | 2.29× faster |
| integer abs | 3 elements, int64 | 214.7 | 93.8 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 281.9 | 123.0 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 880.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 203.5 | 88.5 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 268.7 | 116.7 | 2.30× faster |
| minimum | 3 elements | 245.5 | 106.6 | 2.30× faster |
| arccos | 3 elements | 237.6 | 103.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 734.0 | 317.5 | 2.31× faster |
| integer absolute | 3 elements, int64 | 216.2 | 93.5 | 2.31× faster |
| nanmax | 1,024 elements, finite/NaN | 1,786.0 | 772.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 259.8 | 111.9 | 2.32× faster |
| atleast 1d | 3 elements | 206.0 | 88.5 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,550.0 | 1,950.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 480.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 410.0 | 2.34× faster |
| integer operator.equal | 3 elements, int64 | 271.7 | 116.0 | 2.34× faster |
| bincount | 3 elements | 253.0 | 108.0 | 2.34× faster |
| integer positive | 3 elements, int64 | 224.3 | 95.7 | 2.34× faster |
| reshape | 1,024 elements | 504.0 | 215.0 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.9 | 113.3 | 2.35× faster |
| logical not | 3 elements | 230.4 | 98.1 | 2.35× faster |
| operator.floordiv | 3 elements | 261.4 | 111.2 | 2.35× faster |
| frombuffer | 1,024 elements | 220.0 | 93.5 | 2.35× faster |
| operator.left shift | 3 elements | 270.5 | 114.9 | 2.35× faster |
| copysign | 3 elements | 263.0 | 111.5 | 2.36× faster |
| column stack | 3 elements | 1,143.0 | 484.5 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.6 | 114.1 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| searchsorted | 1,024 elements | 9,454.0 | 3,979.5 | 2.38× faster |
| atleast 2d | 3 elements | 384.0 | 161.5 | 2.38× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 777.5 | 326.5 | 2.38× faster |
| atleast 2d | 1,024 elements | 386.5 | 162.0 | 2.39× faster |
| frombuffer | 3 elements | 219.5 | 92.0 | 2.39× faster |
| integer operator.less | 3 elements, int64 | 264.3 | 110.5 | 2.39× faster |
| amax | 1,024 elements | 1,017.0 | 424.9 | 2.39× faster |
| negative | 3 elements | 218.7 | 91.2 | 2.40× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,739.0 | 3,226.5 | 2.40× faster |
| operator.xor | 3 elements | 266.6 | 111.1 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| vstack | 1,024 elements | 1,668.5 | 695.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 217.3 | 90.5 | 2.40× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,838.0 | 17,419.5 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 452.5 | 188.4 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 443.2 | 184.5 | 2.40× faster |
| copysign | 1,024 elements | 761.0 | 316.0 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 264.0 | 109.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 253.0 | 104.9 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,150.0 | 5,450.0 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,605.0 | 665.0 | 2.41× faster |
| maximum | 3 elements | 256.9 | 106.4 | 2.41× faster |
| integer minimum | 3 elements, int64 | 255.7 | 105.9 | 2.41× faster |
| argmin | 1,024 elements | 1,079.5 | 447.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 261.2 | 108.1 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| positive | 3 elements | 230.3 | 95.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 217.1 | 89.4 | 2.43× faster |
| integer operator.not equal | 3 elements, int64 | 268.6 | 110.6 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 500.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 269.6 | 110.3 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| abs | 3 elements | 228.5 | 93.4 | 2.45× faster |
| absolute | 3 elements | 221.9 | 90.7 | 2.45× faster |
| operator.right shift | 3 elements | 273.2 | 111.5 | 2.45× faster |
| Array method: prod | 3 elements | 450.0 | 183.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,005.0 | 408.0 | 2.46× faster |
| Array method: max | 3 elements | 357.6 | 145.0 | 2.47× faster |
| result type | 1,024 elements | 168.0 | 68.1 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| arange | 3 elements | 269.0 | 108.8 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| diag | 32 elements | 998.0 | 403.0 | 2.48× faster |
| Arguments: unique equal nan | 512 elements | 7,010.0 | 2,825.0 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 970.0 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 230.0 | 92.4 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 425.1 | 170.0 | 2.50× faster |
| unravel index | 3 elements | 561.0 | 224.0 | 2.50× faster |
| Array method: min | 3 elements | 359.0 | 143.2 | 2.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,450.0 | 2.51× faster |
| unravel index | 1,024 elements | 1,921.5 | 764.0 | 2.52× faster |
| amin | 1,024 elements | 1,027.9 | 408.3 | 2.52× faster |
| nanmin | 1,024 elements, finite/NaN | 1,793.5 | 712.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,735.0 | 1,480.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| integer operator.negative | 3 elements, int64 | 232.6 | 92.1 | 2.53× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| result type | 3 elements | 175.3 | 69.3 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 445.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.0 | 6,695.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 680.0 | 2.56× faster |
| around.decimals | 3 elements | 1,537.5 | 598.5 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 3,900.0 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 440.0 | 2.59× faster |
| reshape | 3 elements | 509.5 | 196.5 | 2.59× faster |
| bool | scalar 1,024 | 184.5 | 71.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| shape | 1,024 elements | 182.5 | 70.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 3,950.0 | 2.61× faster |
| diagonal | 1 × 3 | 497.0 | 190.5 | 2.61× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| bool | scalar 3 | 185.5 | 71.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,338.0 | 511.5 | 2.62× faster |
| diagonal | 32 × 32 | 501.0 | 191.5 | 2.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,435.5 | 38,736.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| transpose | 16 × 64 | 308.0 | 117.5 | 2.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,500.0 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| diag | 3 elements | 756.5 | 287.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,790.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| transpose | 1 × 3 | 308.5 | 116.5 | 2.65× faster |
| vstack | 3 elements | 1,269.5 | 478.0 | 2.66× faster |
| nonzero | 3 elements | 413.0 | 155.5 | 2.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 109.5 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,540.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| round.decimals | 3 elements | 1,613.5 | 604.0 | 2.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 660.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 235.0 | 87.8 | 2.68× faster |
| full | 1,024 elements | 759.0 | 283.0 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 760.0 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 233.8 | 86.9 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 233.9 | 86.8 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 690.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,323.0 | 1,966.0 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,030.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| interp.periodic | 1,024 elements | 24,963.0 | 9,176.5 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| squared distance | 1,024 elements | 1,245.7 | 455.9 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 244.0 | 89.2 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 950.0 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D vector negation | pre-existing rows | 238.6 | 86.5 | 2.76× faster |
| array equal | 1,024 elements | 1,123.0 | 407.0 | 2.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 780.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,853.0 | 21,086.5 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 243.1 | 87.0 | 2.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 300.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,300.0 | 2.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 810.0 | 2.81× faster |
| eye | 2 × 2 | 758.5 | 270.0 | 2.81× faster |
| outer | 1,024 elements | 6,440.5 | 2,291.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,500.0 | 2.82× faster |
| count nonzero | 3 elements | 223.0 | 79.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| ones | 1,024 elements | 772.5 | 273.5 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,625.0 | 575.0 | 2.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 650.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,450.0 | 4,750.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| in-place right shift | 3 elements | 850.0 | 300.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 840.0 | 2.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,850.0 | 1,000.0 | 2.85× faster |
| clip | 1,024 elements | 1,647.7 | 576.7 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,450.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 750.0 | 2.87× faster |
| flip | 1,024 elements | 344.0 | 120.0 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,610.0 | 560.0 | 2.88× faster |
| Array method: any | 3 elements | 727.5 | 253.0 | 2.88× faster |
| Output reuse: positive | 512 × 3, float64 | 835.0 | 290.0 | 2.88× faster |
| array equiv | 3 elements | 1,047.0 | 363.0 | 2.88× faster |
| random.randint | 1,024 elements | 8,775.0 | 3,040.5 | 2.89× faster |
| Output reuse: std | 512 × 3, float64 | 14,890.0 | 5,155.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 270.0 | 2.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 630.0 | 2.89× faster |
| full like | 1,024 elements | 882.5 | 304.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| Array method: sum | 1,024 elements | 518.0 | 177.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 455.0 | 155.0 | 2.94× faster |
| sort | 3 elements, non-monotonic | 607.5 | 206.5 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 900.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| flip | 3 elements | 352.5 | 119.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| all | 1,024 elements | 1,302.6 | 438.4 | 2.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 410.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,600.0 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| eye | 32 × 32 | 1,082.0 | 360.5 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,643.5 | 546.5 | 3.01× faster |
| intp | scalar 3 | 209.5 | 69.5 | 3.01× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,005.0 | 4,970.0 | 3.02× faster |
| squeeze | 1 × 3 | 232.5 | 77.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,400.0 | 3.02× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,100.0 | 4,995.0 | 3.02× faster |
| fliplr | 3 elements | 278.5 | 92.0 | 3.03× faster |
| Arguments: std correction | 512 × 3, float64 | 15,060.0 | 4,970.0 | 3.03× faster |
| intp | scalar 1,024 | 212.5 | 70.0 | 3.04× faster |
| trace | 1 × 3 | 746.5 | 245.5 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| trace | 32 × 32 | 763.0 | 250.5 | 3.05× faster |
| fliplr | 1,024 elements | 280.0 | 91.5 | 3.06× faster |
| int64 | scalar 1,024 | 214.5 | 70.0 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 735.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| divmod | 3 elements | 547.6 | 177.8 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| Array protocol: repr | 1,024 int64 elements | 18,492.0 | 5,990.2 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 133.5 | 3.09× faster |
| frombuffer.offset | 3 elements | 411.0 | 133.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 780.0 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,650.1 | 3,110.0 | 3.10× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,682.5 | 542.0 | 3.10× faster |
| int64 | scalar 3 | 216.0 | 69.5 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,192.0 | 703.5 | 3.12× faster |
| array equal | 3 elements | 849.0 | 272.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,040.0 | 3.13× faster |
| arange | 1,024 elements | 622.0 | 198.4 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| stack | 1,024 elements | 1,775.4 | 561.9 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Array protocol: iter | 3 int64 elements | 451.9 | 142.7 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 4,900.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 450.0 | 3.20× faster |
| diff | 1,024 elements | 1,705.0 | 530.5 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 4,800.0 | 3.23× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 520.0 | 3.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 460.0 | 3.24× faster |
| broadcast arrays | 1,024 elements | 918.0 | 283.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 650.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| broadcast arrays | 3 elements | 913.0 | 280.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,780.5 | 545.5 | 3.26× faster |
| squared length | 128 values, stepped bool | 220.5 | 67.5 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 1,900.0 | 3.29× faster |
| round | 1,024 elements | 851.1 | 258.6 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,800.0 | 3.29× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| Output reuse: argmax | 8 × 3, float64 | 775.0 | 235.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,636.5 | 494.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,950.0 | 4,800.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| matmul | 1,024 elements | 883.3 | 263.4 | 3.35× faster |
| random.rand | 3 elements | 457.0 | 136.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,420.2 | 1,310.3 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| flatnonzero | 3 elements | 739.0 | 218.5 | 3.38× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 230.0 | 3.39× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,134.5 | 629.0 | 3.39× faster |
| Array method: sum | 3 elements | 381.4 | 112.3 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| around | 1,024 elements | 955.0 | 280.5 | 3.40× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,735.0 | 1,390.0 | 3.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,050.0 | 2,050.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,045.5 | 594.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 650.0 | 3.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,810.0 | 523.5 | 3.46× faster |
| matmul | 3 elements | 451.7 | 130.6 | 3.46× faster |
| positive | 1,024 elements | 643.0 | 185.8 | 3.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,600.0 | 750.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Array method: any | 1,024 elements | 901.5 | 259.5 | 3.47× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 230.1 | 3.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,580.0 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.5 | 145.3 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 2,100.0 | 3.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 875.0 | 250.0 | 3.50× faster |
| moveaxis | 1 × 3 | 2,080.5 | 593.0 | 3.51× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,605.0 | 1,595.0 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 580.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,000.0 | 3.52× faster |
| diff | 3 elements | 1,361.5 | 386.0 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 580.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,889.5 | 2,231.0 | 3.54× faster |
| 3D vector addition | indexed row, tuple as left operand | 521.2 | 147.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 526.1 | 147.4 | 3.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 630.0 | 3.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| count nonzero | 128 values, packed bool | 194.5 | 54.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 4,010.0 | 1,110.0 | 3.61× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.2 | 146.6 | 3.62× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,070.0 | 1,400.0 | 3.62× faster |
| Output reuse: mean | 512 × 3, float64 | 5,950.0 | 1,640.0 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 530.1 | 146.1 | 3.63× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 270.0 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.1 | 145.7 | 3.63× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,050.0 | 1,390.0 | 3.63× faster |
| distance | 1,024 elements | 1,746.8 | 479.7 | 3.64× faster |
| identity | 32 × 32 | 1,422.0 | 389.5 | 3.65× faster |
| squared length | 128 values, packed bool | 193.5 | 53.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,150.0 | 3.65× faster |
| vecdot | 3 elements | 403.0 | 110.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 490.0 | 3.67× faster |
| nonzero | 1,024 elements | 2,347.0 | 638.0 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.1 | 137.4 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.7 | 144.4 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,624.0 | 1,243.0 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| ones like | 1,024 elements | 1,052.0 | 282.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 465.9 | 124.5 | 3.74× faster |
| Output reuse: var | 512 × 3, float64 | 14,360.0 | 3,835.1 | 3.74× faster |
| Arguments: fromiter count | 512 Python integers | 7,645.0 | 2,040.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.2 | 145.2 | 3.75× faster |
| fromiter | 1,024 elements | 14,220.5 | 3,784.5 | 3.76× faster |
| Output reuse: amax | 512 × 3, float64 | 8,540.0 | 2,270.0 | 3.76× faster |
| stack | 3 elements | 1,386.1 | 368.1 | 3.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 426.1 | 113.1 | 3.77× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 837.0 | 222.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,100.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.7 | 136.6 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,895.0 | 500.0 | 3.79× faster |
| ix  | 3 elements | 1,692.1 | 446.3 | 3.79× faster |
| ix  | 1,024 elements | 1,785.8 | 470.2 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| identity | 2 × 2 | 1,137.0 | 298.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,683.0 | 440.5 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.6 | 137.9 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 538.2 | 140.4 | 3.83× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 800.0 | 3.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 760.0 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 551.8 | 143.6 | 3.84× faster |
| broadcast shapes | 1,024 elements | 886.0 | 230.5 | 3.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.0 | 139.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,701.0 | 436.5 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| flatnonzero | 1,024 elements | 2,720.5 | 697.5 | 3.90× faster |
| radians | 1,024 elements | 1,194.7 | 306.3 | 3.90× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 460.5 | 118.0 | 3.90× faster |
| Arguments: var correction | 512 × 3, float64 | 14,475.0 | 3,705.0 | 3.91× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| rollaxis | 1 × 3 | 504.5 | 129.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 573.3 | 146.5 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,740.0 | 700.0 | 3.91× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,565.0 | 3,715.0 | 3.92× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,529.5 | 15,677.5 | 3.92× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,124.0 | 3,339.5 | 3.93× faster |
| rollaxis | 16 × 64 | 507.0 | 129.0 | 3.93× faster |
| ravel multi index | 3 elements | 713.0 | 181.0 | 3.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,385.0 | 3,645.0 | 3.95× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,691.5 | 428.0 | 3.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 540.0 | 3.95× faster |
| hstack | 1,024 elements | 1,352.0 | 341.8 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.9 | 112.2 | 3.96× faster |
| operator.matmul | 1,024 elements | 953.0 | 240.5 | 3.96× faster |
| dot | 1,024 elements | 841.6 | 212.2 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.2 | 104.6 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| inner | 1,024 elements | 966.0 | 241.5 | 4.00× faster |
| broadcast shapes | 3 elements | 930.5 | 232.0 | 4.01× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,000.5 | 4,218.5 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 423.1 | 104.9 | 4.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.0 | 1,740.0 | 4.03× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 885.0 | 219.0 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,200.0 | 4.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,905.0 | 470.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.9 | 105.7 | 4.06× faster |
| deg2rad | 1,024 elements | 1,197.6 | 295.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 428.2 | 104.7 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 562.2 | 136.9 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,319.5 | 2,997.5 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| full | 3 elements | 484.5 | 117.5 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,600.0 | 4.12× faster |
| expand dims | 3 elements | 1,180.5 | 286.0 | 4.13× faster |
| integer divide | 3 elements, int64 | 535.8 | 129.7 | 4.13× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 920.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.7 | 107.1 | 4.15× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,107.5 | 12,293.0 | 4.16× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 447.8 | 107.7 | 4.16× faster |
| broadcast to | 3 elements | 1,599.0 | 384.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| integer true divide | 3 elements, int64 | 514.5 | 123.1 | 4.18× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,144.5 | 6,254.0 | 4.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,015.0 | 6,920.0 | 4.19× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 442.6 | 105.4 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| Array method: all | 3 elements | 609.8 | 144.9 | 4.21× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,905.0 | 690.0 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 190.0 | 4.21× faster |
| repeat | 1,024 elements | 1,931.0 | 457.5 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,611.5 | 379.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 449.8 | 105.7 | 4.26× faster |
| expand dims | 1,024 elements | 1,214.0 | 285.0 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.0 | 105.4 | 4.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,355.0 | 6,890.0 | 4.26× faster |
| where | 3 elements | 514.7 | 120.8 | 4.26× faster |
| squared length | 1,024 elements | 873.7 | 203.9 | 4.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 930.0 | 4.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,824.0 | 5,053.1 | 4.32× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.1 | 1,000.0 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.3 | 105.1 | 4.32× faster |
| full like | 3 elements | 611.0 | 141.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.4 | 101.2 | 4.34× faster |
| 2D vector addition | existing row, tuple as left operand | 459.4 | 105.7 | 4.35× faster |
| meshgrid | two 3-element vectors | 7,125.0 | 1,637.0 | 4.35× faster |
| 3D vector addition | existing row, tuple as left operand | 467.3 | 107.2 | 4.36× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,674.0 | 383.0 | 4.37× faster |
| array split | 1,024 elements | 4,446.5 | 1,017.0 | 4.37× faster |
| unique: return index | 512 elements | 8,695.0 | 1,980.0 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,650.0 | 600.0 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.6 | 105.7 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| repeat | 3 elements | 639.0 | 143.5 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 550.0 | 4.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,950.0 | 1,560.0 | 4.46× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 1,030.0 | 4.46× faster |
| Output reuse: stack | 512 × 3, float64 | 4,755.0 | 1,065.0 | 4.46× faster |
| indices | 32 × 32 | 2,430.5 | 543.5 | 4.47× faster |
| Array protocol: iter | 1,024 int64 elements | 23,325.0 | 5,208.0 | 4.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 290.0 | 4.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 290.0 | 4.48× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 450.0 | 4.49× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,552.5 | 10,115.0 | 4.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 630.0 | 4.51× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,705.0 | 5,905.0 | 4.52× faster |
| split | 1,024 elements | 4,917.5 | 1,087.0 | 4.52× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,592.0 | 7,198.0 | 4.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 510.0 | 4.53× faster |
| array split | 3 elements | 3,848.0 | 845.5 | 4.55× faster |
| zeros like: dtype=int | 8 elements | 820.0 | 180.0 | 4.56× faster |
| interp | 3 elements | 579.5 | 127.0 | 4.56× faster |
| integer operator.true divide | 3 elements, int64 | 540.4 | 118.0 | 4.58× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,626.0 | 354.5 | 4.59× faster |
| operator.matmul | 3 elements | 459.0 | 100.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,025.0 | 875.0 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,550.0 | 2,500.0 | 4.62× faster |
| linspace: endpoint=False | 512 samples | 2,865.0 | 620.0 | 4.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,715.0 | 1,020.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 6,155.0 | 4.64× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,316.0 | 3,080.0 | 4.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 720.0 | 4.65× faster |
| cumsum | 1,024 elements | 4,857.5 | 1,043.0 | 4.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,500.0 | 530.0 | 4.72× faster |
| split | 3 elements | 4,413.0 | 933.5 | 4.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,775.0 | 1,010.0 | 4.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,785.0 | 1,010.0 | 4.74× faster |
| 2D vector dot product | pre-existing rows | 357.0 | 75.3 | 4.74× faster |
| interp.unordered | 3 elements | 610.0 | 128.5 | 4.75× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,560.0 | 1,170.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,975.0 | 833.0 | 4.77× faster |
| Output reuse: amin | 512 × 3, float64 | 8,550.0 | 1,790.0 | 4.78× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 380.5 | 79.5 | 4.79× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 5,600.0 | 1,169.0 | 4.79× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 383.5 | 80.0 | 4.79× faster |
| dot | 3 elements | 354.7 | 73.8 | 4.81× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,535.0 | 5,680.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| rad2deg | 1,024 elements | 1,198.5 | 246.2 | 4.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,030.0 | 5,960.0 | 4.87× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 180.0 | 4.89× faster |
| 3D vector dot product | pre-existing rows | 380.3 | 77.7 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 354.2 | 72.3 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 200.0 | 4.90× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,900.0 | 2,400.0 | 4.96× faster |
| argwhere | 1,024 elements | 3,648.6 | 735.4 | 4.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,045.0 | 5,450.0 | 4.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 340.0 | 4.97× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,055.0 | 5,640.0 | 4.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,830.0 | 970.0 | 4.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,125.0 | 5,645.0 | 4.98× faster |
| Array method: mean | 1,024 elements | 1,685.5 | 337.5 | 4.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| array | 1,024 elements | 18,466.0 | 3,685.3 | 5.01× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 335.0 | 5.01× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,555.0 | 310.0 | 5.02× faster |
| prod | 1,024 elements | 2,227.0 | 443.0 | 5.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| take | 3 elements | 675.0 | 133.0 | 5.08× faster |
| interp | 1,024 elements | 3,349.0 | 659.0 | 5.08× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,430.0 | 5,140.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| cross | 1,024 × 3 | 16,082.0 | 3,116.7 | 5.16× faster |
| degrees | 1,024 elements | 1,249.7 | 241.5 | 5.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,015.0 | 5,410.0 | 5.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| determinant | 32 × 32 | 6,246.6 | 1,195.7 | 5.22× faster |
| linalg.det | 32 × 32 | 6,211.2 | 1,182.7 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,460.0 | 1,800.0 | 5.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,580.0 | 300.0 | 5.27× faster |
| isneginf | 1,024 elements | 1,228.5 | 233.0 | 5.27× faster |
| 3D vector squared length | pre-existing rows | 391.6 | 74.2 | 5.28× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,300.0 | 5,170.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| inner | 3 elements | 503.0 | 95.0 | 5.29× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,250.0 | 236.0 | 5.30× faster |
| zeros like | 1,024 elements | 917.9 | 173.1 | 5.30× faster |
| 2D vector squared length | pre-existing rows | 391.4 | 73.3 | 5.34× faster |
| Array method: mean | 3 elements | 1,428.5 | 266.5 | 5.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 560.0 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 320.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,305.0 | 600.0 | 5.51× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,234.0 | 221.5 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 340.0 | 5.59× faster |
| squared length | 3 elements | 412.4 | 73.5 | 5.61× faster |
| Arguments: unique options | 512 elements | 16,570.1 | 2,940.0 | 5.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,025.0 | 180.0 | 5.69× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,757.0 | 1,183.5 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,830.0 | 320.0 | 5.72× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,771.0 | 1,162.5 | 5.82× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,800.0 | 480.0 | 5.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,055.0 | 180.0 | 5.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,000.0 | 2,900.0 | 5.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 880.0 | 150.0 | 5.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,760.0 | 470.0 | 5.87× faster |
| Array protocol: contains | 1,024 int64 elements | 1,252.3 | 212.8 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,097.5 | 6,295.0 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,540.0 | 430.0 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| diagflat | 32 elements | 2,641.0 | 445.0 | 5.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,358.5 | 4,741.5 | 5.98× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,270.0 | 1,705.0 | 6.02× faster |
| hstack | 3 elements | 896.0 | 148.2 | 6.05× faster |
| Output reuse: amax | 8 × 3, float64 | 1,405.0 | 230.0 | 6.11× faster |
| isclose | 1,024 elements | 10,754.5 | 1,760.0 | 6.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,650.0 | 6.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| around | 3 elements | 730.5 | 119.0 | 6.14× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 280.0 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,080.0 | 1,640.0 | 6.15× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 210.0 | 6.24× faster |
| argmax | 3 elements | 798.0 | 127.5 | 6.26× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,839.0 | 3,962.0 | 6.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,415.0 | 2,450.0 | 6.29× faster |
| ones | 3 elements | 546.4 | 86.0 | 6.35× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,266.0 | 198.5 | 6.38× faster |
| outer | 3 elements | 1,089.0 | 169.5 | 6.42× faster |
| ones like | 3 elements | 762.0 | 118.0 | 6.46× faster |
| argmin | 3 elements | 802.0 | 123.5 | 6.49× faster |
| random.uniform | 3 elements | 1,236.0 | 189.0 | 6.54× faster |
| sum | 1,024 elements | 1,130.6 | 171.5 | 6.59× faster |
| isposinf | 1,024 elements | 1,546.0 | 232.0 | 6.66× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 210.0 | 6.67× faster |
| searchsorted | 3 elements | 644.0 | 96.5 | 6.67× faster |
| diagflat | 3 elements | 2,312.0 | 345.5 | 6.69× faster |
| isneginf | 3 elements | 848.0 | 126.5 | 6.70× faster |
| argsort | 3 elements, non-monotonic | 959.0 | 142.5 | 6.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,195.5 | 177.0 | 6.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,030.0 | 300.0 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| unique: return index | 8 elements | 2,790.0 | 410.0 | 6.80× faster |
| linspace | 1,024 elements | 3,147.6 | 460.5 | 6.84× faster |
| linspace: dtype=int64 | 8 samples | 3,330.0 | 485.0 | 6.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.1 | 1,000.0 | 6.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,745.0 | 250.0 | 6.98× faster |
| indices | 2 × 2 | 1,675.0 | 239.0 | 7.01× faster |
| ptp | 3 elements | 1,384.0 | 196.0 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| cumsum | 3 elements | 1,016.5 | 142.5 | 7.13× faster |
| tile | 1,024 elements | 2,313.5 | 323.5 | 7.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| any | 3 elements | 1,200.5 | 167.5 | 7.17× faster |
| fabs | 1,024 elements | 2,192.0 | 304.5 | 7.20× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 508.5 | 70.5 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| allclose | 1,024 elements | 11,989.5 | 1,641.5 | 7.30× faster |
| round | 3 elements | 670.8 | 91.4 | 7.34× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 390.0 | 7.35× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,370.0 | 185.0 | 7.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,700.0 | 7.41× faster |
| linspace: dtype=bool | 8 samples | 3,065.0 | 410.0 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 350.0 | 7.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,445.0 | 1,760.0 | 7.64× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,367.5 | 179.0 | 7.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,050.0 | 1,700.0 | 7.68× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,354.5 | 175.0 | 7.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,090.0 | 140.0 | 7.79× faster |
| 2D vector squared distance | pre-existing rows | 606.5 | 77.3 | 7.85× faster |
| zeros like | 3 elements | 687.0 | 87.2 | 7.88× faster |
| prod | 3 elements | 982.5 | 123.5 | 7.96× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 310.0 | 7.97× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,840.0 | 230.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 385.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 627.4 | 77.9 | 8.05× faster |
| squared distance | 3 elements | 620.4 | 77.0 | 8.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,827.0 | 225.0 | 8.12× faster |
| isposinf | 3 elements | 1,033.0 | 125.0 | 8.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| std | 1,024 elements | 6,107.0 | 729.0 | 8.38× faster |
| interp.periodic | 3 elements | 5,609.5 | 668.5 | 8.39× faster |
| cumprod | 3 elements | 1,003.3 | 119.1 | 8.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| any | 1,024 elements | 1,394.0 | 164.0 | 8.50× faster |
| nansum | 1,024 elements, finite/NaN | 4,502.0 | 526.5 | 8.55× faster |
| mean | 1,024 elements | 1,876.5 | 218.5 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| amin | 3 elements | 917.3 | 106.1 | 8.65× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,000.0 | 230.0 | 8.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,490.0 | 170.0 | 8.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 700.0 | 8.79× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| Arguments: interp period | 8 elements | 6,185.0 | 700.0 | 8.84× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 455.5 | 51.5 | 8.84× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 457.0 | 51.5 | 8.87× faster |
| amax | 3 elements | 959.7 | 107.6 | 8.92× faster |
| interp.unordered | 1,024 elements | 42,201.0 | 4,726.5 | 8.93× faster |
| roll | 1,024 elements | 4,557.0 | 507.0 | 8.99× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,582.5 | 175.0 | 9.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.0 | 1,790.0 | 9.07× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 540.0 | 9.07× faster |
| var | 1,024 elements | 5,698.0 | 623.5 | 9.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 800.0 | 9.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| sum | 3 elements | 997.7 | 107.4 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| linalg.norm | 3 elements | 747.9 | 79.8 | 9.37× faster |
| 3D vector distance | pre-existing rows | 1,032.1 | 107.9 | 9.57× faster |
| 2D vector length (norm) | pre-existing rows | 809.5 | 84.5 | 9.58× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 170.0 | 9.59× faster |
| distance | 3 elements | 1,048.6 | 108.4 | 9.67× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,631.0 | 167.5 | 9.74× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 185.0 | 9.84× faster |
| clip | 3 elements | 1,319.6 | 133.6 | 9.88× faster |
| 3D vector length (norm) | pre-existing rows | 801.4 | 80.7 | 9.93× faster |
| 2D vector distance | pre-existing rows | 1,085.8 | 108.0 | 10.05× faster |
| Output reuse: all | 512 × 3, float64 | 5,045.1 | 500.0 | 10.09× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,917.0 | 581.5 | 10.18× faster |
| all | 3 elements | 1,189.3 | 114.7 | 10.37× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,440.5 | 233.5 | 10.45× faster |
| Output reuse: mean | 8 × 3, float64 | 2,410.0 | 230.0 | 10.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 190.0 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,485.0 | 790.0 | 10.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 600.0 | 10.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| mean | 3 elements | 1,701.0 | 155.0 | 10.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,150.0 | 650.0 | 11.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,602.5 | 1,852.5 | 11.12× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,770.0 | 158.5 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,735.5 | 1,756.5 | 11.24× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,670.5 | 145.5 | 11.48× faster |
| random.randint | 3 elements | 2,715.0 | 232.5 | 11.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 600.0 | 12.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,375.0 | 430.0 | 12.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,830.0 | 225.0 | 12.58× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,944.5 | 152.0 | 12.79× faster |
| unique: axis=0, return counts | 512 × 2 | 149,455.0 | 11,635.0 | 12.85× faster |
| determinant | 3 × 3 | 1,489.4 | 115.2 | 12.93× faster |
| linalg.det | 3 × 3 | 1,503.0 | 115.9 | 12.97× faster |
| unique: axis=0, return index | 512 × 2 | 145,295.0 | 11,190.0 | 12.98× faster |
| linspace | 3 elements | 2,430.9 | 185.8 | 13.08× faster |
| Output reuse: std | 8 × 3, float64 | 5,640.0 | 430.0 | 13.12× faster |
| roll | 3 elements | 4,240.5 | 322.0 | 13.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,240.0 | 920.0 | 13.30× faster |
| normalize | 3 elements | 1,201.4 | 88.7 | 13.54× faster |
| sum | 128 values, packed bool | 1,317.0 | 96.0 | 13.72× faster |
| unique: return counts | 8 elements | 5,280.0 | 380.0 | 13.89× faster |
| tile | 3 elements | 1,954.5 | 140.0 | 13.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,675.0 | 11,290.0 | 13.97× faster |
| 3D vector normalization | pre-existing rows | 1,243.4 | 89.0 | 13.97× faster |
| argwhere | 3 elements | 1,538.0 | 109.3 | 14.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,635.0 | 535.0 | 14.27× faster |
| 2D vector normalization | pre-existing rows | 1,250.6 | 87.0 | 14.37× faster |
| Arguments: unique equal nan | 8 elements | 5,250.0 | 355.0 | 14.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,565.0 | 370.0 | 15.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 520.0 | 15.08× faster |
| Arguments: var correction | 8 × 3, float64 | 5,515.0 | 360.0 | 15.32× faster |
| nanmax | 3 elements, finite/NaN | 1,651.0 | 107.0 | 15.43× faster |
| Array protocol: contains | 3 int64 elements | 1,021.5 | 66.2 | 15.43× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,600.0 | 811.5 | 15.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,840.0 | 560.0 | 15.79× faster |
| nanmin | 3 elements, finite/NaN | 1,684.0 | 105.5 | 15.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,880.0 | 360.0 | 16.33× faster |
| Arguments: std correction | 8 × 3, float64 | 5,800.0 | 350.0 | 16.57× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,080.2 | 11,990.0 | 16.85× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,362.5 | 662.5 | 17.15× faster |
| Arguments: unique options | 8 elements | 9,355.0 | 540.0 | 17.32× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,859.0 | 163.5 | 17.49× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,828.0 | 1,331.0 | 17.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,015.0 | 330.0 | 18.23× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,808.0 | 207.5 | 18.35× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,730.0 | 310.0 | 18.48× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,713.0 | 200.0 | 18.57× faster |
| sum | 16,384 values, packed bool | 7,965.0 | 423.5 | 18.81× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,450.5 | 555.5 | 20.61× faster |
| nansum | 3 elements, finite/NaN | 2,308.0 | 105.0 | 21.98× faster |
| unique | 3 elements | 4,700.0 | 200.4 | 23.45× faster |
| isclose | 3 elements | 8,487.0 | 260.0 | 32.64× faster |
| std | 3 elements | 5,207.0 | 156.5 | 33.27× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,540.1 | 610.0 | 33.67× faster |
| unique: axis=0, return index | 8 × 2 | 16,565.0 | 480.0 | 34.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,180.0 | 665.0 | 34.86× faster |
| unique: axis=0, return counts | 8 × 2 | 18,215.0 | 490.0 | 37.17× faster |
| var | 3 elements | 4,836.0 | 115.5 | 41.87× faster |
| allclose | 3 elements | 9,563.5 | 145.5 | 65.73× faster |
| cross | 3 elements | 10,989.5 | 91.3 | 120.37× faster |
| Array protocol: repr | 3 int64 elements | 12,979.0 | 105.0 | 123.61× faster |
| 3D vector cross product | pre-existing rows | 11,439.0 | 91.1 | 125.57× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,209.0 | 164.0 | 129.32× faster |
| coplanar | 4 points | 13,662.5 | 50.0 | 273.25× faster |
| coplanar | 1,024 points | 732,553.6 | 973.5 | 752.49× faster |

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
