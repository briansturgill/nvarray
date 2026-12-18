# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-17 20:46 MST on **bill**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2271/2291**
Output reuse at or above 2.0× NumPy: **211/272**
Median nvarray vs NumPy: **3.45× faster** · Average nvarray vs NumPy: **5.71× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,214.4 | 15,115.0 | 1.24× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 46,600.5 | 53,101.0 | 1.14× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 180.0 | 200.0 | 1.11× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 278.0 | 300.9 | 1.08× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,336.8 | 6,807.9 | 1.07× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,820.6 | 24,439.3 | 1.07× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 190.0 | 200.0 | 1.05× slower |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 9,430.6 | 9,884.7 | 1.05× slower |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,566.1 | 9,923.1 | 1.04× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 172.0 | 178.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 105.0 | 107.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 107.3 | 109.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 79.1 | 80.4 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 28,351.9 | 28,787.2 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 52,501.0 | 53,200.0 | 1.01× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 31,400.0 | 31,800.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 107.3 | 107.8 | 1.00× slower |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,244.6 | 9,286.6 | 1.00× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 176.5 | 177.0 | 1.00× slower |
| divmod **NumPy wins** | 1,024 elements | 9,261.6 | 9,287.3 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 78.9 | 78.8 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,811.6 | 8,767.9 | 1.00× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 12,068.7 | 12,008.4 | 1.01× faster |
| ascontiguousarray | 3 elements | 111.0 | 109.8 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,500.0 | 17,301.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 18,281.8 | 18,061.0 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 7,927.9 | 7,825.9 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,101.0 | 14,900.0 | 1.01× faster |
| sin out | 512 elements | 3,490.0 | 3,425.1 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 15,100.5 | 1.02× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 9,042.9 | 8,861.1 | 1.02× faster |
| sinh | 1,024 elements | 11,345.2 | 11,114.4 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 16,600.0 | 1.02× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,318.4 | 11,048.2 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 16,100.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,076.4 | 9,824.4 | 1.03× faster |
| log10 | 1,024 elements | 8,463.4 | 8,246.4 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,950.5 | 20,401.0 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,430.9 | 7,228.6 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 132,947.0 | 129,236.2 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 21,089.3 | 20,479.1 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,684.5 | 113,100.5 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 26,001.0 | 25,200.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,601.0 | 1.03× faster |
| exp | 1,024 elements | 5,494.8 | 5,322.8 | 1.03× faster |
| arcsinh | 1,024 elements | 17,870.8 | 17,286.3 | 1.03× faster |
| pow | 1,024 elements | 14,751.2 | 14,266.2 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,501.0 | 20,700.0 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,786.4 | 7,492.4 | 1.04× faster |
| power | 1,024 elements | 14,742.7 | 14,168.7 | 1.04× faster |
| log1p | 1,024 elements | 6,737.9 | 6,446.8 | 1.05× faster |
| Array method: tolist | 3 elements | 212.0 | 202.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 25,717.4 | 24,521.9 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,000.0 | 16,200.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 15,900.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,550.5 | 16,700.0 | 1.05× faster |
| arctan2 | 1,024 elements | 15,090.7 | 14,358.2 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,100.0 | 17,200.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,900.0 | 15,100.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,601.0 | 15,750.5 | 1.05× faster |
| expm1 | 1,024 elements | 5,483.1 | 5,198.3 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,800.0 | 1.06× faster |
| Array method: transpose | 1,024 elements | 313.8 | 296.3 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,300.0 | 16,300.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,461.8 | 6,076.8 | 1.06× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 754.8 | 708.8 | 1.06× faster |
| log | 1,024 elements | 5,334.3 | 5,000.8 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,700.5 | 20,301.0 | 1.07× faster |
| sin | 1,024 elements | 6,591.0 | 6,126.6 | 1.08× faster |
| arctan | 1,024 elements | 6,349.8 | 5,900.3 | 1.08× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 21,234.8 | 19,698.3 | 1.08× faster |
| arccos | 1,024 elements | 6,501.9 | 6,018.7 | 1.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 34,400.5 | 31,801.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 8,090.6 | 7,433.4 | 1.09× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,443.5 | 14,173.2 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 190.0 | 1.11× faster |
| tan | 1,024 elements | 8,407.4 | 7,588.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,400.5 | 14,800.0 | 1.11× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,576.2 | 14,050.5 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,600.0 | 19,450.5 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: transpose | 3 elements | 316.5 | 284.5 | 1.11× faster |
| cos | 1,024 elements | 6,641.7 | 5,964.3 | 1.11× faster |
| Arguments: astype copy | 8 × 3, float64 | 191.0 | 171.3 | 1.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,450.0 | 1,300.0 | 1.12× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 608.5 | 544.8 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,800.5 | 15,000.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 348.0 | 309.3 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,025.9 | 97,599.2 | 1.13× faster |
| Array method: reshape | 1,024 elements | 267.0 | 236.3 | 1.13× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,664.1 | 7,627.6 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 90,800.6 | 79,750.5 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 37,143.9 | 32,538.5 | 1.14× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 496.3 | 431.0 | 1.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,310.0 | 1,990.1 | 1.16× faster |
| random.uniform | 1,024 elements | 8,187.6 | 7,053.1 | 1.16× faster |
| Array method: tobytes | 3 elements | 160.1 | 137.6 | 1.16× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,848.4 | 6,725.9 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,841.8 | 2,427.6 | 1.17× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 528.0 | 451.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 462.1 | 394.7 | 1.17× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,379.8 | 18,187.0 | 1.18× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 489.5 | 413.3 | 1.18× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 492.8 | 407.3 | 1.21× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 464.0 | 380.8 | 1.22× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 469.3 | 383.8 | 1.22× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 466.8 | 377.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 258.8 | 207.8 | 1.25× faster |
| square | 3 elements | 401.3 | 321.8 | 1.25× faster |
| Array method: ravel | 3 elements | 189.5 | 151.9 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 2,000.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 12,700.0 | 1.25× faster |
| log2 | 1,024 elements | 5,475.1 | 4,354.8 | 1.26× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 467.0 | 369.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 191.6 | 151.3 | 1.27× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 8,002.1 | 6,305.1 | 1.27× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,286.1 | 2,582.2 | 1.27× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 580.3 | 451.8 | 1.28× faster |
| Array method: reshape | 3 elements | 267.5 | 208.1 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.5 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,882.1 | 2,222.6 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,536.8 | 1,183.8 | 1.30× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 533.5 | 408.3 | 1.31× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 119,857.6 | 91,097.1 | 1.32× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 119,703.3 | 90,213.4 | 1.33× faster |
| Column-major output: add | 16 × 8, float64, transposed | 570.5 | 424.8 | 1.34× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 595.0 | 436.3 | 1.36× faster |
| sqrt | 1,024 elements | 1,090.8 | 789.4 | 1.38× faster |
| nvarray | 3 elements | 208.3 | 150.7 | 1.38× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 806.5 | 577.8 | 1.40× faster |
| empty | 3 elements | 205.5 | 146.6 | 1.40× faster |
| empty | 1,024 elements | 249.5 | 177.8 | 1.40× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 371.3 | 264.3 | 1.40× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 3,237.0 | 2,298.0 | 1.41× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 820.5 | 581.3 | 1.41× faster |
| zeros | 1,024 elements | 340.9 | 240.7 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,400.0 | 1.43× faster |
| floor | 1,024 elements | 658.8 | 460.4 | 1.43× faster |
| zeros | 3 elements | 208.5 | 145.2 | 1.44× faster |
| subtract | 1,024 elements | 850.6 | 592.1 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 387.0 | 266.5 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,934.4 | 8,891.6 | 1.45× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,330.8 | 914.0 | 1.46× faster |
| nvarray | 1,024 elements | 315.9 | 216.2 | 1.46× faster |
| float64 | scalar 1,024 | 204.0 | 139.5 | 1.46× faster |
| float64 | scalar 3 | 199.8 | 135.8 | 1.47× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 950.0 | 1.47× faster |
| ceil | 1,024 elements | 679.0 | 459.9 | 1.48× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 688.5 | 462.3 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,090.0 | 720.0 | 1.51× faster |
| isfinite | 1,024 elements | 669.3 | 442.0 | 1.51× faster |
| add | 3 elements | 397.0 | 261.7 | 1.52× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,134.7 | 7,998.9 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.0 | 910.0 | 1.53× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 882.0 | 574.3 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| arctan2 | 3 elements | 426.5 | 274.0 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,237.0 | 2,064.4 | 1.57× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,384.6 | 2,794.0 | 1.57× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,242.5 | 1,428.0 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,532.6 | 1,612.0 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,321.8 | 840.8 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,558.7 | 1,622.1 | 1.58× faster |
| subtract | 3 elements | 405.2 | 256.0 | 1.58× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,082.0 | 1,938.0 | 1.59× faster |
| divide | 1,024 elements | 928.7 | 583.8 | 1.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 610.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,967.2 | 8,672.4 | 1.61× faster |
| true divide | 1,024 elements | 983.3 | 605.7 | 1.62× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,595.1 | 4,675.8 | 1.62× faster |
| hypot | 1,024 elements | 10,063.7 | 6,157.9 | 1.63× faster |
| sqrt out | 512 elements | 850.0 | 520.0 | 1.63× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,280.1 | 780.0 | 1.64× faster |
| integer negative | 1,024 elements, int64 | 648.1 | 394.6 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 850.0 | 1.65× faster |
| multiply | 3 elements | 408.7 | 247.3 | 1.65× faster |
| iterable | 1,024 elements | 183.5 | 111.0 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 997.3 | 600.0 | 1.66× faster |
| integer floor divide | 3 elements, int64 | 428.1 | 257.2 | 1.66× faster |
| iterable | 3 elements | 185.0 | 110.8 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.3 | 281.5 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 465.5 | 278.5 | 1.67× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 531.8 | 318.0 | 1.67× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 510.5 | 302.3 | 1.69× faster |
| less | 1,024 elements | 584.3 | 345.6 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| Array method: flatten | 3 elements | 297.2 | 175.1 | 1.70× faster |
| Array method: max | 1,024 elements | 888.5 | 520.2 | 1.71× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 451,817.6 | 264,525.5 | 1.71× faster |
| random.seed | seed value | 1,640.8 | 957.3 | 1.71× faster |
| 3D vector addition | pre-existing rows | 428.0 | 249.5 | 1.72× faster |
| arcsinh | 3 elements | 445.8 | 259.8 | 1.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 900.0 | 1.72× faster |
| Array method: astype | 1,024 elements | 889.5 | 516.3 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,757.6 | 2,174.3 | 1.73× faster |
| Array method: copy | 3 elements | 294.3 | 170.0 | 1.73× faster |
| arctan | 3 elements | 401.8 | 231.3 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.7 | 826.2 | 1.74× faster |
| log2 | 3 elements | 409.0 | 234.8 | 1.74× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 653.0 | 374.5 | 1.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,457.8 | 11,722.7 | 1.75× faster |
| 2D vector addition | pre-existing rows | 430.3 | 246.5 | 1.75× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,088.6 | 5,205.7 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,436.7 | 821.5 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 422.8 | 241.6 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,702.1 | 89,928.4 | 1.75× faster |
| tan | 3 elements | 369.7 | 210.8 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 428.7 | 244.4 | 1.75× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 616.3 | 351.3 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,302.8 | 1,882.4 | 1.75× faster |
| sinh | 3 elements | 451.3 | 256.3 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,800.4 | 89,484.4 | 1.76× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 426.5 | 241.5 | 1.77× faster |
| log1p | 3 elements | 430.3 | 243.3 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,293.4 | 1,859.8 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,382.4 | 779.7 | 1.77× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 702.3 | 395.8 | 1.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 432.1 | 243.2 | 1.78× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 862.0 | 485.0 | 1.78× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,453.1 | 4,755.3 | 1.78× faster |
| Column-major output: add | 16 × 8, int64, transposed | 571.0 | 320.8 | 1.78× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,577.8 | 278,244.2 | 1.78× faster |
| arcsin | 3 elements | 422.3 | 236.5 | 1.79× faster |
| log | 3 elements | 409.5 | 229.2 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 428.8 | 240.0 | 1.79× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,608.3 | 11,531.9 | 1.79× faster |
| concatenate | 1,024 elements | 1,106.3 | 617.8 | 1.79× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 919.5 | 513.3 | 1.79× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 733.3 | 409.3 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,359.4 | 754.3 | 1.80× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 705.3 | 390.8 | 1.80× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 556.8 | 308.0 | 1.81× faster |
| integer add | 1,024 elements, int64 | 785.3 | 434.2 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 318.0 | 175.3 | 1.81× faster |
| expm1 | 3 elements | 429.8 | 236.0 | 1.82× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 658.5 | 361.5 | 1.82× faster |
| degrees | 3 elements | 358.0 | 196.0 | 1.83× faster |
| exp | 3 elements | 417.5 | 228.5 | 1.83× faster |
| not equal | 1,024 elements | 607.3 | 332.3 | 1.83× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 26,645.2 | 14,521.0 | 1.83× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 541.5 | 295.0 | 1.84× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,216.0 | 661.8 | 1.84× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 409,843.5 | 222,973.2 | 1.84× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,600.0 | 870.0 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 552.8 | 300.5 | 1.84× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 553.5 | 300.8 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,216.8 | 660.9 | 1.84× faster |
| negative | 1,024 elements | 629.3 | 341.6 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 955.5 | 518.4 | 1.84× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 886.3 | 480.5 | 1.84× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 570.3 | 308.3 | 1.85× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 530.5 | 286.5 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.4 | 756.3 | 1.85× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 582.3 | 313.8 | 1.86× faster |
| less equal | 1,024 elements | 596.2 | 321.2 | 1.86× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 614.5 | 331.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,565.3 | 843.0 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 550.0 | 296.0 | 1.86× faster |
| rad2deg | 3 elements | 360.3 | 193.9 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,557.8 | 838.3 | 1.86× faster |
| integer remainder | 3 elements, int64 | 430.7 | 231.7 | 1.86× faster |
| integer mod | 3 elements, int64 | 430.7 | 231.0 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 550.3 | 295.0 | 1.87× faster |
| greater | 1,024 elements | 592.8 | 317.5 | 1.87× faster |
| equal | 1,024 elements | 604.6 | 323.5 | 1.87× faster |
| floor divide | 1,024 elements | 8,448.1 | 4,508.6 | 1.87× faster |
| radians | 3 elements | 366.2 | 195.2 | 1.88× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 529.3 | 281.8 | 1.88× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 590.8 | 314.3 | 1.88× faster |
| where(condition): 1d | 8 elements | 470.0 | 250.0 | 1.88× faster |
| hypot | 3 elements | 408.0 | 216.8 | 1.88× faster |
| power | 3 elements | 438.4 | 232.9 | 1.88× faster |
| deg2rad | 3 elements | 367.9 | 195.3 | 1.88× faster |
| sin out | 8 elements | 490.0 | 260.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,426.2 | 756.3 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,893.0 | 2,062.9 | 1.89× faster |
| multiply | 1,024 elements | 741.2 | 392.7 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,560.1 | 825.0 | 1.89× faster |
| log10 | 3 elements | 466.0 | 246.3 | 1.89× faster |
| isclose | 128 × 128, strided int64, broadcast column | 80,170.2 | 42,335.9 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,399.6 | 738.3 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 19,850.8 | 10,452.7 | 1.90× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 36,134.6 | 19,016.6 | 1.90× faster |
| cos | 3 elements | 365.8 | 192.4 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 580.0 | 305.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 682.8 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 865.0 | 454.3 | 1.90× faster |
| absolute | 1,024 elements | 660.2 | 346.7 | 1.90× faster |
| isnan | 3 elements | 398.0 | 209.0 | 1.90× faster |
| greater equal | 1,024 elements | 605.5 | 317.1 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 566.0 | 296.3 | 1.91× faster |
| bitwise not | 3 elements | 356.5 | 186.5 | 1.91× faster |
| integer abs | 1,024 elements, int64 | 702.0 | 367.1 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 539.8 | 282.0 | 1.91× faster |
| sin | 3 elements | 385.4 | 201.2 | 1.92× faster |
| empty like | 3 elements | 343.5 | 179.3 | 1.92× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 541.0 | 282.3 | 1.92× faster |
| integer absolute | 1,024 elements, int64 | 705.7 | 368.1 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,589.1 | 1,871.9 | 1.92× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 550.0 | 286.3 | 1.92× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 539.5 | 280.8 | 1.92× faster |
| Array method: min | 1,024 elements | 904.4 | 470.5 | 1.92× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,585.5 | 4,984.4 | 1.92× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 547.3 | 284.5 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 621.5 | 323.0 | 1.92× faster |
| integer operator.negative | 1,024 elements, int64 | 679.9 | 353.1 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 674.2 | 1.93× faster |
| invert | 3 elements | 356.2 | 184.7 | 1.93× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 646.8 | 335.0 | 1.93× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,884.5 | 1,491.0 | 1.93× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,119.3 | 3,162.8 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.3 | 682.4 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,728.1 | 892.2 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,424.6 | 735.2 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 589.8 | 303.8 | 1.94× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,559.5 | 1,317.3 | 1.94× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 386.5 | 198.7 | 1.95× faster |
| pow | 3 elements | 446.6 | 229.4 | 1.95× faster |
| concatenate | 3 elements | 652.8 | 334.8 | 1.95× faster |
| Array method: all | 1,024 elements | 1,690.5 | 866.7 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,726.6 | 1,910.2 | 1.95× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,674.1 | 1,881.8 | 1.95× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 548.5 | 280.3 | 1.96× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 402.0 | 205.3 | 1.96× faster |
| interp.periodic | 1,024 elements | 38,892.6 | 19,822.3 | 1.96× faster |
| integer operator.remainder | 3 elements, int64 | 454.8 | 231.7 | 1.96× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,682.7 | 14,080.7 | 1.97× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 75,450.6 | 38,367.3 | 1.97× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 450,280.3 | 228,866.2 | 1.97× faster |
| abs | 1,024 elements | 656.3 | 333.3 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 640.0 | 325.0 | 1.97× faster |
| Arguments: astype dtype | 8 × 3, float64 | 373.5 | 189.5 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 599.0 | 303.8 | 1.97× faster |
| Array method: astype | 3 elements | 400.4 | 202.9 | 1.97× faster |
| Arguments: bincount weights | 8 elements | 579.8 | 293.5 | 1.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 411.8 | 208.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 367.3 | 185.5 | 1.98× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 575.0 | 290.0 | 1.98× faster |
| isinf | 1,024 elements | 655.3 | 330.0 | 1.99× faster |
| arccos | 3 elements | 377.9 | 189.4 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| signbit | 1,024 elements | 630.5 | 315.0 | 2.00× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 550.0 | 274.5 | 2.00× faster |
| bitwise invert | 3 elements | 356.1 | 177.7 | 2.00× faster |
| Output reuse: rint | 512 × 3, float64 | 796.5 | 397.3 | 2.00× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,887.9 | 4,429.6 | 2.01× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 685.0 | 341.0 | 2.01× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 734.8 | 365.6 | 2.01× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 576.8 | 286.8 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 625.8 | 311.0 | 2.01× faster |
| integer operator.absolute | 1,024 elements, int64 | 698.1 | 346.5 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,360.2 | 675.0 | 2.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,707.2 | 7,793.2 | 2.02× faster |
| Arguments: tobytes order | 8 × 3, float64 | 441.5 | 219.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 735.2 | 363.7 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.3 | 674.2 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,415.6 | 700.0 | 2.02× faster |
| operator.divmod | 3 elements | 1,026.7 | 507.6 | 2.02× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 585.8 | 289.5 | 2.02× faster |
| isscalar | 3 elements | 856.8 | 423.0 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,243.0 | 613.3 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 581.0 | 286.3 | 2.03× faster |
| frombuffer | 3 elements | 361.5 | 178.0 | 2.03× faster |
| Array method: flatten | 1,024 elements | 514.1 | 252.3 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,950.5 | 6,350.0 | 2.04× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 623.5 | 305.5 | 2.04× faster |
| frombuffer.writable | 3 elements | 343.0 | 168.0 | 2.04× faster |
| logical and | 3 elements | 417.4 | 204.3 | 2.04× faster |
| sqrt out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| isscalar | 1,024 elements | 846.0 | 412.0 | 2.05× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,257.9 | 3,531.6 | 2.06× faster |
| column stack | 1,024 elements | 3,101.8 | 1,505.8 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,362.6 | 1,630.1 | 2.06× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 593.8 | 287.8 | 2.06× faster |
| array | 3 elements | 366.9 | 177.7 | 2.06× faster |
| Column-major output: less | 16 × 8, float64, transposed | 646.0 | 312.8 | 2.07× faster |
| integer negative | 3 elements, int64 | 394.3 | 190.8 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,362.6 | 1,627.0 | 2.07× faster |
| signbit | 3 elements | 403.5 | 195.0 | 2.07× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,531.8 | 739.8 | 2.07× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 683.8 | 330.0 | 2.07× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 661.3 | 319.0 | 2.07× faster |
| Output reuse: signbit | 512 × 3, float64 | 652.3 | 314.5 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 420.3 | 202.3 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,182.1 | 1,528.5 | 2.08× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.3 | 679.7 | 2.08× faster |
| size | 1,024 elements | 312.0 | 149.8 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,037.6 | 1,936.0 | 2.09× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 552.8 | 265.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,039.1 | 1,455.5 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 412.5 | 197.0 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.7 | 571.1 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 712.8 | 339.6 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,135.2 | 540.6 | 2.10× faster |
| integer divmod | 3 elements, int64 | 1,004.3 | 477.1 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 809.9 | 384.5 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,234.8 | 585.9 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,236.4 | 585.9 | 2.11× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 545.5 | 258.3 | 2.11× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 595.3 | 281.8 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 422.4 | 199.8 | 2.11× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 99,519.0 | 47,031.0 | 2.12× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 21,197.8 | 9,993.9 | 2.12× faster |
| sqrt | 3 elements | 359.7 | 169.5 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.7 | 658.6 | 2.12× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,046.1 | 17,446.7 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 732.0 | 344.5 | 2.12× faster |
| integer less | 1,024 elements, int64 | 720.9 | 339.2 | 2.13× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,115.3 | 524.5 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,000.1 | 470.0 | 2.13× faster |
| trunc | 1,024 elements | 720.5 | 338.5 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,141.8 | 536.3 | 2.13× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 19,238.5 | 9,035.6 | 2.13× faster |
| Array method: copy | 1,024 elements | 514.8 | 241.5 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,141.0 | 534.8 | 2.13× faster |
| floor | 3 elements | 410.5 | 192.4 | 2.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 806.8 | 378.0 | 2.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.9 | 665.2 | 2.14× faster |
| integer less equal | 1,024 elements, int64 | 721.5 | 337.5 | 2.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 36,793.2 | 17,209.6 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,147.3 | 1,937.9 | 2.14× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 555.0 | 259.3 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 94,255.9 | 44,023.7 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,244.9 | 581.3 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,147.7 | 535.2 | 2.14× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 701.3 | 327.0 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 94,539.9 | 44,076.9 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,255.1 | 1,516.4 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,345.8 | 1,556.7 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,413.4 | 2,043.8 | 2.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,210.0 | 2,410.0 | 2.16× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,503.5 | 4,388.2 | 2.17× faster |
| ceil | 3 elements | 393.4 | 181.4 | 2.17× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 612.5 | 282.3 | 2.17× faster |
| copysign | 3 elements | 426.8 | 196.5 | 2.17× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 20,201.3 | 9,297.4 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,096.9 | 504.7 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 542.5 | 249.5 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,495.8 | 687.3 | 2.18× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 662.3 | 304.3 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,306.3 | 1,518.8 | 2.18× faster |
| rint | 3 elements | 446.8 | 205.0 | 2.18× faster |
| integer greater equal | 1,024 elements, int64 | 738.7 | 337.9 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,540.0 | 1,160.0 | 2.19× faster |
| Output reuse: radians | 8 × 3, float64 | 403.0 | 184.0 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,178.5 | 537.5 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,086.7 | 494.9 | 2.20× faster |
| maximum | 3 elements | 423.1 | 192.4 | 2.20× faster |
| integer absolute | 3 elements, int64 | 378.5 | 172.1 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,559.6 | 2,071.3 | 2.20× faster |
| rint | 1,024 elements | 779.3 | 354.0 | 2.20× faster |
| sign | 3 elements | 368.6 | 167.4 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,248.5 | 1,474.6 | 2.20× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 387.5 | 175.8 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,348.5 | 611.7 | 2.20× faster |
| Output reuse: isinf | 512 × 3, float64 | 705.3 | 319.8 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 762.3 | 345.3 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 543.3 | 245.8 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,730.8 | 782.3 | 2.21× faster |
| empty like | 1,024 elements | 400.8 | 181.0 | 2.21× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 988.0 | 446.0 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,242.2 | 560.6 | 2.22× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 636.0 | 287.0 | 2.22× faster |
| minimum | 3 elements | 407.6 | 183.7 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,860.6 | 1,287.9 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,600.0 | 720.0 | 2.22× faster |
| Arguments: interp period | 512 elements | 17,865.3 | 8,035.1 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.9 | 539.1 | 2.22× faster |
| Output reuse: divide | 8 × 3, float64 | 553.5 | 248.8 | 2.22× faster |
| count nonzero | 16,384 values, packed bool | 1,159.0 | 520.3 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,545.1 | 2,040.0 | 2.23× faster |
| fmax | 1,024 elements | 914.8 | 410.5 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,146.1 | 514.1 | 2.23× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,592.0 | 14,160.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.5 | 550.0 | 2.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,216.4 | 544.2 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,296.5 | 579.7 | 2.24× faster |
| isinf | 3 elements | 422.8 | 189.0 | 2.24× faster |
| isfinite | 3 elements | 406.5 | 181.3 | 2.24× faster |
| operator.floordiv | 3 elements | 476.8 | 212.6 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,769.6 | 788.7 | 2.24× faster |
| integer positive | 3 elements, int64 | 372.6 | 166.0 | 2.24× faster |
| size | 3 elements | 341.3 | 152.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,800.0 | 5,700.0 | 2.25× faster |
| integer operator.subtract | 1,024 elements, int64 | 833.4 | 371.0 | 2.25× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,048.6 | 4,026.1 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.9 | 553.9 | 2.25× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 360.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 377.1 | 167.6 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 807.5 | 358.8 | 2.25× faster |
| integer maximum | 3 elements, int64 | 405.8 | 180.3 | 2.25× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,762.2 | 14,106.5 | 2.25× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 742.3 | 329.3 | 2.25× faster |
| fmin | 1,024 elements | 924.3 | 409.8 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,357.1 | 601.6 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,696.3 | 751.8 | 2.26× faster |
| maximum | 1,024 elements | 726.7 | 322.0 | 2.26× faster |
| trunc | 3 elements | 431.0 | 190.8 | 2.26× faster |
| positive | 3 elements | 362.0 | 160.0 | 2.26× faster |
| true divide | 3 elements | 394.4 | 174.2 | 2.26× faster |
| Output reuse: greater | 512 × 3, float64 | 815.0 | 359.8 | 2.27× faster |
| divide | 3 elements | 379.3 | 167.4 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.7 | 512.5 | 2.27× faster |
| frombuffer | 1,024 elements | 359.3 | 158.5 | 2.27× faster |
| integer minimum | 3 elements, int64 | 408.3 | 179.9 | 2.27× faster |
| integer subtract | 1,024 elements, int64 | 955.1 | 420.8 | 2.27× faster |
| logical not | 3 elements | 362.8 | 159.8 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 494.2 | 217.2 | 2.28× faster |
| fabs | 3 elements | 414.0 | 181.8 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,247.7 | 547.7 | 2.28× faster |
| logical xor | 3 elements | 397.3 | 174.3 | 2.28× faster |
| squared length | 16,384 values, packed bool | 1,161.8 | 509.0 | 2.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.8 | 319.8 | 2.29× faster |
| fmax | 3 elements | 468.8 | 205.0 | 2.29× faster |
| integer operator.multiply | 1,024 elements, int64 | 854.4 | 373.4 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,159.4 | 506.6 | 2.29× faster |
| integer operator.add | 1,024 elements, int64 | 812.1 | 354.7 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 943.0 | 411.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,143.4 | 498.4 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,509.8 | 1,965.7 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,158.6 | 504.7 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,230.9 | 535.9 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,304.0 | 1,873.5 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,346.1 | 1,455.9 | 2.30× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,249.4 | 2,283.8 | 2.30× faster |
| integer add | 3 elements, int64 | 396.8 | 172.1 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,742.6 | 1,189.5 | 2.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 544.0 | 235.8 | 2.31× faster |
| isnan | 1,024 elements | 619.0 | 268.3 | 2.31× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,402.0 | 607.3 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 994.2 | 430.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,236.0 | 1,833.2 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,567.6 | 1,109.8 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,273.9 | 548.8 | 2.32× faster |
| squared distance | 1,024 elements | 1,808.6 | 778.3 | 2.32× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 723.5 | 311.3 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,483.7 | 1,927.8 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.9 | 489.9 | 2.33× faster |
| integer operator.greater | 1,024 elements, int64 | 860.7 | 369.8 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,600.0 | 9,700.5 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,157.9 | 1,783.6 | 2.33× faster |
| logical or | 3 elements | 399.7 | 171.3 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,250.8 | 535.9 | 2.33× faster |
| Arguments: transpose axes | 8 × 3, float64 | 695.8 | 298.0 | 2.33× faster |
| floor divide | 3 elements | 407.4 | 174.4 | 2.34× faster |
| integer operator.invert | 3 elements, int64 | 407.7 | 174.5 | 2.34× faster |
| matmul | 1,024 elements | 930.7 | 398.2 | 2.34× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 397.5 | 169.7 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,330.9 | 568.0 | 2.34× faster |
| ndim | 1,024 elements | 283.3 | 120.8 | 2.35× faster |
| integer maximum | 1,024 elements, int64 | 778.3 | 331.6 | 2.35× faster |
| ndim | 3 elements | 283.0 | 120.5 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,202.0 | 511.7 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 712.5 | 303.2 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,364.9 | 1,857.4 | 2.35× faster |
| abs | 3 elements | 361.4 | 153.7 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.3 | 512.9 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 372.5 | 158.3 | 2.35× faster |
| fmin | 3 elements | 482.0 | 204.8 | 2.35× faster |
| integer equal | 1,024 elements, int64 | 684.4 | 290.4 | 2.36× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 16,718.3 | 7,090.5 | 2.36× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 489.3 | 207.5 | 2.36× faster |
| atleast 1d | 3 elements | 345.5 | 146.5 | 2.36× faster |
| atleast 1d | 1,024 elements | 346.3 | 146.8 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,486.8 | 1,900.4 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 981.5 | 415.3 | 2.36× faster |
| absolute | 3 elements | 364.9 | 154.0 | 2.37× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 751.3 | 316.3 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,507.5 | 1,897.3 | 2.38× faster |
| fmin.different | 1,024 elements | 805.3 | 338.8 | 2.38× faster |
| integer not equal | 1,024 elements, int64 | 686.2 | 288.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 969.5 | 407.5 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 376.2 | 157.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,060.5 | 445.0 | 2.38× faster |
| bitwise and | 1,024 elements | 684.6 | 287.1 | 2.38× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 465.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,234.0 | 516.8 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,037.3 | 433.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,438.7 | 600.8 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,401.0 | 9,350.5 | 2.40× faster |
| add | 1,024 elements | 846.6 | 353.3 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,048.8 | 437.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,700.0 | 9,050.5 | 2.40× faster |
| negative | 3 elements | 394.2 | 164.4 | 2.40× faster |
| minimum | 1,024 elements | 752.5 | 313.8 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,203.9 | 501.6 | 2.40× faster |
| integer minimum | 1,024 elements, int64 | 800.7 | 333.6 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,850.5 | 9,100.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 808.8 | 336.3 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,364.1 | 566.0 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 685.3 | 284.0 | 2.41× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,898.1 | 3,272.6 | 2.41× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 18,814.7 | 7,781.3 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,464.5 | 1,844.9 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,590.0 | 1,070.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.7 | 549.2 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.9 | 500.8 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 500.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.9 | 541.4 | 2.43× faster |
| 3D vector unary plus | pre-existing rows | 391.7 | 161.1 | 2.43× faster |
| integer pow | 3 elements, int64 | 404.4 | 165.9 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,365.3 | 559.4 | 2.44× faster |
| integer power | 3 elements, int64 | 404.7 | 165.8 | 2.44× faster |
| mod | 3 elements | 408.5 | 167.3 | 2.44× faster |
| integer operator.greater equal | 1,024 elements, int64 | 859.8 | 351.8 | 2.44× faster |
| logical and | 1,024 elements | 1,578.7 | 645.7 | 2.44× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,119.8 | 2,906.5 | 2.45× faster |
| bitwise xor | 1,024 elements | 693.3 | 283.0 | 2.45× faster |
| bitwise or | 1,024 elements | 699.7 | 285.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,900.5 | 12,200.0 | 2.45× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 993.0 | 404.3 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.6 | 488.3 | 2.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 384.5 | 156.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,341.8 | 545.7 | 2.46× faster |
| integer operator.negative | 3 elements, int64 | 451.5 | 183.2 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,479.8 | 1,817.2 | 2.47× faster |
| square | 1,024 elements | 708.0 | 286.8 | 2.47× faster |
| result type | 1,024 elements | 268.9 | 108.9 | 2.47× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,902.7 | 4,796.8 | 2.48× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,098.8 | 442.8 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 657.0 | 264.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 996.3 | 401.0 | 2.48× faster |
| result type | 3 elements | 270.2 | 108.7 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,850.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,100.5 | 11,700.5 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,190.6 | 478.5 | 2.49× faster |
| remainder | 3 elements | 423.5 | 170.1 | 2.49× faster |
| nonzero | 3 elements | 685.5 | 274.8 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.7 | 1,666.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,159.5 | 2,063.7 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,801.6 | 1,918.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,231.3 | 491.4 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,353.6 | 1,736.7 | 2.51× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,073.2 | 30,736.2 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,312.8 | 523.5 | 2.51× faster |
| atleast 2d | 3 elements | 656.0 | 261.3 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,941.9 | 1,967.2 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,234.8 | 491.5 | 2.51× faster |
| fromiter | 3 elements | 826.5 | 328.5 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,234.8 | 490.6 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,003.6 | 1,987.1 | 2.52× faster |
| atleast 2d | 1,024 elements | 666.8 | 264.8 | 2.52× faster |
| where | 1,024 elements | 1,834.7 | 728.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,837.2 | 1,920.3 | 2.52× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,770.7 | 30,841.5 | 2.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 670.8 | 266.0 | 2.52× faster |
| integer less equal | 3 elements, int64 | 404.7 | 160.4 | 2.52× faster |
| Output reuse: not equal | 512 × 3, float64 | 772.5 | 306.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 995.5 | 394.3 | 2.52× faster |
| Output reuse: invert | 512 × 3, int64 | 701.5 | 277.8 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,305.5 | 516.4 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,835.6 | 1,911.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,150.5 | 12,300.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,277.0 | 503.9 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,054.0 | 1,993.8 | 2.53× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,733.3 | 3,443.8 | 2.54× faster |
| integer greater | 3 elements, int64 | 406.6 | 160.3 | 2.54× faster |
| right shift | 3 elements | 398.3 | 157.0 | 2.54× faster |
| Output reuse: add | 1,024 elements, packed float64 | 786.0 | 309.8 | 2.54× faster |
| bitwise and | 3 elements | 391.3 | 154.2 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 397.9 | 156.6 | 2.54× faster |
| arange | 3 elements | 465.1 | 183.0 | 2.54× faster |
| Output reuse: equal | 512 × 3, float64 | 796.0 | 313.0 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.6 | 500.8 | 2.55× faster |
| bool | scalar 3 | 315.5 | 123.8 | 2.55× faster |
| bool | scalar 1,024 | 315.5 | 123.8 | 2.55× faster |
| shape | 1,024 elements | 295.8 | 116.0 | 2.55× faster |
| operator.xor | 1,024 elements | 747.5 | 292.7 | 2.55× faster |
| bitwise or | 3 elements | 391.5 | 153.3 | 2.55× faster |
| Output reuse: less equal | 512 × 3, float64 | 816.0 | 319.5 | 2.55× faster |
| copysign | 1,024 elements | 1,422.0 | 556.3 | 2.56× faster |
| left shift | 3 elements | 386.1 | 150.9 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.7 | 408.6 | 2.56× faster |
| column stack | 3 elements | 1,987.3 | 776.5 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 704.7 | 275.0 | 2.56× faster |
| integer equal | 3 elements, int64 | 414.0 | 161.5 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,226.6 | 477.4 | 2.57× faster |
| integer multiply | 3 elements, int64 | 404.8 | 157.5 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,400.0 | 9,100.0 | 2.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 700.0 | 2.57× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 869.5 | 338.0 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 899.3 | 349.3 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 981.0 | 381.0 | 2.57× faster |
| shape | 3 elements | 301.3 | 117.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,239.9 | 481.3 | 2.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 853.0 | 331.1 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,928.2 | 1,912.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,950.4 | 1,531.7 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 696.1 | 269.9 | 2.58× faster |
| not equal | 3 elements | 410.4 | 159.1 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,252.8 | 485.2 | 2.58× faster |
| less | 3 elements | 402.3 | 155.8 | 2.58× faster |
| dot | 1,024 elements | 739.0 | 286.1 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,271.5 | 492.2 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,933.7 | 1,522.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,000.0 | 8,900.0 | 2.58× faster |
| integer greater equal | 3 elements, int64 | 408.9 | 158.1 | 2.59× faster |
| integer less | 3 elements, int64 | 414.0 | 160.0 | 2.59× faster |
| bitwise not | 1,024 elements | 634.6 | 245.2 | 2.59× faster |
| equal | 3 elements | 400.9 | 154.9 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,027.4 | 1,941.4 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,267.6 | 489.5 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,050.5 | 11,600.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,601.0 | 11,800.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,292.3 | 1,654.7 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 940.5 | 362.5 | 2.59× faster |
| Array protocol: unpickle | 3 int64 elements | 4,654.9 | 1,792.6 | 2.60× faster |
| integer subtract | 3 elements, int64 | 410.7 | 157.8 | 2.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,391.9 | 3,607.8 | 2.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,322.0 | 507.8 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 996.3 | 381.5 | 2.61× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,183.2 | 5,047.3 | 2.61× faster |
| bitwise invert | 1,024 elements | 638.5 | 244.4 | 2.61× faster |
| transpose | 16 × 64 | 522.8 | 199.8 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 974.3 | 372.3 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,282.9 | 1,253.1 | 2.62× faster |
| invert | 1,024 elements | 637.8 | 243.4 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,128.8 | 812.3 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,800.5 | 8,700.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,100.0 | 8,050.0 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 810.2 | 309.0 | 2.62× faster |
| Output reuse: sign | 8 × 3, float64 | 389.5 | 148.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,301.0 | 8,500.0 | 2.62× faster |
| unravel index | 3 elements | 975.0 | 371.5 | 2.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 666.0 | 253.5 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,783.7 | 1,438.7 | 2.63× faster |
| bitwise xor | 3 elements | 404.1 | 153.6 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,935.2 | 1,115.3 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,600.0 | 8,200.0 | 2.63× faster |
| greater | 3 elements | 410.0 | 155.5 | 2.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,340.6 | 1,265.5 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 994.3 | 376.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,287.5 | 487.5 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,077.4 | 1,543.4 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,400.5 | 11,500.5 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 408.2 | 154.2 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.8 | 396.1 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,275.0 | 481.3 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,050.0 | 8,700.0 | 2.65× faster |
| operator.left shift | 1,024 elements | 776.4 | 293.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,025.1 | 1,517.6 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,246.2 | 1,596.5 | 2.66× faster |
| bincount | 3 elements | 458.0 | 172.0 | 2.66× faster |
| flip | 3 elements | 544.8 | 204.5 | 2.66× faster |
| integer operator.bitwise or | 3 elements, int64 | 490.8 | 184.2 | 2.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,772.7 | 1,040.6 | 2.66× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,803.9 | 2,177.2 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,050.5 | 7,500.0 | 2.67× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 18,992.7 | 7,103.4 | 2.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 886.7 | 331.6 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 998.5 | 373.4 | 2.67× faster |
| arange | 1,024 elements | 757.3 | 283.2 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,720.4 | 1,391.0 | 2.67× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 883.0 | 330.0 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,012.9 | 378.1 | 2.68× faster |
| transpose | 1 × 3 | 516.5 | 192.8 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,000.0 | 8,200.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 981.3 | 365.6 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: square | 512 × 3, float64 | 808.0 | 300.8 | 2.69× faster |
| searchsorted | 1,024 elements | 13,491.0 | 5,014.8 | 2.69× faster |
| right shift | 1,024 elements | 855.8 | 317.7 | 2.69× faster |
| flip | 1,024 elements | 553.3 | 205.3 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,839.5 | 1,052.8 | 2.70× faster |
| left shift | 1,024 elements | 741.6 | 274.1 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,500.5 | 10,900.5 | 2.71× faster |
| operator.right shift | 1,024 elements | 876.5 | 323.8 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,650.0 | 10,950.5 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,020.3 | 376.6 | 2.71× faster |
| integer not equal | 3 elements, int64 | 433.5 | 160.0 | 2.71× faster |
| Array method: max | 3 elements | 658.8 | 243.1 | 2.71× faster |
| reshape | 1,024 elements | 950.0 | 350.5 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,355.9 | 500.0 | 2.71× faster |
| Output reuse: sign | 512 × 3, float64 | 1,722.0 | 635.0 | 2.71× faster |
| integer positive | 1,024 elements, int64 | 663.6 | 244.6 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,765.5 | 5,805.6 | 2.72× faster |
| integer operator.absolute | 3 elements, int64 | 441.5 | 162.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,250.4 | 460.2 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,709.2 | 5,780.6 | 2.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 839.6 | 308.8 | 2.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 799.5 | 294.0 | 2.72× faster |
| sign | 1,024 elements | 1,205.8 | 443.4 | 2.72× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 957.8 | 352.0 | 2.72× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,413.3 | 518.3 | 2.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,109.3 | 406.5 | 2.73× faster |
| cumprod | 1,024 elements | 6,272.2 | 2,297.8 | 2.73× faster |
| Output reuse: floor | 8 × 3, float64 | 371.3 | 136.0 | 2.73× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 60,914.2 | 22,305.3 | 2.73× faster |
| squeeze | 1 × 3 | 366.5 | 134.2 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,371.2 | 1,595.3 | 2.74× faster |
| integer divide | 3 elements, int64 | 934.5 | 340.9 | 2.74× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,920.0 | 700.0 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,020.3 | 371.9 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,039.9 | 378.9 | 2.74× faster |
| integer true divide | 3 elements, int64 | 939.4 | 342.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,811.4 | 659.4 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,750.5 | 10,100.0 | 2.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 345.0 | 125.5 | 2.75× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 66,277.8 | 24,091.4 | 2.75× faster |
| diag | 3 elements | 1,284.8 | 467.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,148.8 | 417.2 | 2.75× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,058.5 | 384.0 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,030.5 | 373.8 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,350.5 | 8,100.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,203.6 | 1,520.3 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.4 | 395.3 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,279.7 | 462.5 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.7 | 384.4 | 2.77× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,556.5 | 8,147.5 | 2.77× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,160.6 | 13,394.7 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,862.9 | 1,392.2 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 987.5 | 355.5 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,651.0 | 8,150.5 | 2.78× faster |
| allclose | 128 × 128, strided float64, broadcast column | 77,482.7 | 27,864.9 | 2.78× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 965.8 | 347.3 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,118.0 | 1,840.3 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,458.2 | 524.2 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 16,625.3 | 5,970.4 | 2.78× faster |
| Output reuse: rint | 8 × 3, float64 | 360.3 | 129.3 | 2.79× faster |
| less equal | 3 elements | 430.3 | 154.4 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,326.6 | 475.8 | 2.79× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,104.3 | 7,210.4 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.8 | 374.2 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 856.7 | 307.0 | 2.79× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 60,692.9 | 21,747.6 | 2.79× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,543.5 | 8,074.0 | 2.79× faster |
| isclose | 128 × 128, strided float64, broadcast column | 76,408.2 | 27,327.4 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,150.5 | 7,550.0 | 2.80× faster |
| diag | 32 elements | 1,638.8 | 584.8 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,286.8 | 1,884.8 | 2.80× faster |
| 3D vector negation | pre-existing rows | 436.2 | 155.5 | 2.81× faster |
| greater equal | 3 elements | 434.8 | 155.0 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,140.3 | 2.81× faster |
| fmin.different | 3 elements | 432.3 | 154.0 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 16,594.4 | 5,909.1 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,373.1 | 488.6 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,686.4 | 1,311.7 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 857.4 | 304.7 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,249.6 | 443.8 | 2.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 365.8 | 129.8 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,501.0 | 10,100.0 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,012.5 | 358.6 | 2.82× faster |
| argmax | 1,024 elements | 1,594.3 | 564.5 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.4 | 265.6 | 2.83× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 36,114.5 | 12,770.2 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,310.2 | 1,523.9 | 2.83× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,859.8 | 656.5 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,270.8 | 1,506.7 | 2.83× faster |
| 2D vector negation | pre-existing rows | 435.2 | 153.5 | 2.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,693.2 | 5,884.5 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,023.1 | 359.4 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,340.3 | 1,524.6 | 2.85× faster |
| Output reuse: invert | 8 × 3, int64 | 344.8 | 121.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.5 | 2,000.0 | 2.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,571.6 | 1,252.8 | 2.85× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,618.8 | 918.3 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,943.4 | 1,032.0 | 2.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,812.8 | 5,893.5 | 2.85× faster |
| diff | 1,024 elements | 3,362.1 | 1,178.5 | 2.85× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 748.5 | 262.3 | 2.85× faster |
| reshape | 3 elements | 925.3 | 323.8 | 2.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 373.0 | 130.5 | 2.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,021.9 | 1,755.9 | 2.86× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,184.8 | 3,557.6 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,430.9 | 499.2 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,247.7 | 1,478.5 | 2.87× faster |
| logical xor | 1,024 elements | 1,709.3 | 594.6 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 377.5 | 131.3 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 9,450.5 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,275.5 | 1,484.8 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.1 | 369.5 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,275.0 | 442.6 | 2.88× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,827.6 | 3,059.5 | 2.89× faster |
| integer operator.invert | 1,024 elements, int64 | 666.1 | 230.8 | 2.89× faster |
| operator.matmul | 1,024 elements | 875.5 | 303.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,873.9 | 1,686.7 | 2.89× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 915.8 | 316.8 | 2.89× faster |
| diagonal | 32 × 32 | 883.3 | 305.3 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,196.9 | 413.3 | 2.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,121.0 | 732.3 | 2.90× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,706.2 | 3,004.5 | 2.90× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,741.4 | 3,014.5 | 2.90× faster |
| around.decimals | 3 elements | 3,284.0 | 1,132.3 | 2.90× faster |
| integer operator.less | 1,024 elements, int64 | 1,069.8 | 368.7 | 2.90× faster |
| logical not | 1,024 elements | 1,077.8 | 371.4 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,796.9 | 1,308.2 | 2.90× faster |
| Array method: min | 3 elements | 659.0 | 227.0 | 2.90× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 15,548.7 | 5,349.3 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,213.0 | 1,793.0 | 2.91× faster |
| Output reuse: hypot | 8 × 3, float64 | 757.0 | 260.3 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,388.0 | 1,508.6 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,084.0 | 1,060.2 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,691.9 | 1,268.4 | 2.91× faster |
| squared length | 1,024 elements | 822.9 | 282.6 | 2.91× faster |
| diagonal | 1 × 3 | 870.8 | 299.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,680.0 | 920.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| interp.unordered | 3 elements | 1,023.5 | 350.8 | 2.92× faster |
| interp | 3 elements | 956.8 | 327.8 | 2.92× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,340.7 | 3,542.1 | 2.92× faster |
| where(condition): 2d | 512 × 2 | 5,680.0 | 1,945.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,420.8 | 1,512.9 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,441.9 | 1,519.6 | 2.92× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,812.4 | 3,014.3 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,227.4 | 419.5 | 2.93× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 36,880.6 | 12,604.4 | 2.93× faster |
| random.randint | 1,024 elements | 15,099.7 | 5,153.8 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,861.8 | 1,659.0 | 2.93× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,839.2 | 3,015.6 | 2.93× faster |
| integer operator.not equal | 1,024 elements, int64 | 917.2 | 312.8 | 2.93× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,720.7 | 14,552.5 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,684.8 | 1,251.2 | 2.95× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,865.5 | 3,006.8 | 2.95× faster |
| round.decimals | 3 elements | 3,307.5 | 1,121.5 | 2.95× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,263.3 | 428.1 | 2.95× faster |
| sort | 3 elements, non-monotonic | 1,066.3 | 361.3 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.4 | 999.2 | 2.95× faster |
| Array protocol: pickle | 3 int64 elements | 7,881.5 | 2,665.4 | 2.96× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,751.0 | 2,280.7 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,444.3 | 1,839.0 | 2.96× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,521.9 | 2,535.8 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,185.6 | 399.2 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.7 | 402.4 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.9 | 1,203.1 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,001.0 | 9,400.0 | 2.98× faster |
| Output reuse: negative | 8 × 3, float64 | 352.5 | 118.3 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,672.3 | 1,230.5 | 2.98× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,108.1 | 5,386.0 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.5 | 425.0 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,331.3 | 444.1 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.1 | 388.3 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,122.8 | 707.5 | 3.00× faster |
| Array method: prod | 3 elements | 810.8 | 269.8 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,627.4 | 541.4 | 3.01× faster |
| int64 | scalar 3 | 362.5 | 120.5 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,150.5 | 9,350.5 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.2 | 401.6 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.4 | 393.0 | 3.01× faster |
| copy | 3 elements | 547.0 | 181.5 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,231.7 | 408.6 | 3.01× faster |
| integer operator.greater equal | 3 elements, int64 | 491.8 | 163.1 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.1 | 1,215.6 | 3.02× faster |
| eye | 2 × 2 | 1,354.3 | 449.0 | 3.02× faster |
| normalize | 1,024 elements | 3,670.1 | 1,216.6 | 3.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,551.1 | 1,838.5 | 3.02× faster |
| Output reuse: positive | 8 × 3, float64 | 339.8 | 112.5 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,400.5 | 9,400.5 | 3.02× faster |
| Arguments: take clip | 512 × 3, float64 | 2,780.0 | 920.0 | 3.02× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,305.1 | 3,410.1 | 3.02× faster |
| integer operator.equal | 3 elements, int64 | 462.3 | 152.9 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 458.1 | 151.5 | 3.02× faster |
| frombuffer.offset | 3 elements | 735.0 | 242.8 | 3.03× faster |
| int64 | scalar 1,024 | 372.5 | 123.0 | 3.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,030.0 | 670.0 | 3.03× faster |
| Output reuse: isfinite | 8 × 3, float64 | 394.0 | 130.0 | 3.03× faster |
| operator.left shift | 3 elements | 459.3 | 151.4 | 3.03× faster |
| operator.right shift | 3 elements | 461.9 | 152.2 | 3.03× faster |
| Output reuse: divmod | 512 × 3, float64 | 13,559.7 | 4,465.8 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.5 | 2,600.0 | 3.04× faster |
| integer operator.less equal | 3 elements, int64 | 500.3 | 164.6 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,801.0 | 8,800.0 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.0 | 380.5 | 3.05× faster |
| frombuffer.offset | 1,024 elements | 740.5 | 243.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 723.7 | 237.4 | 3.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,406.3 | 1,772.5 | 3.05× faster |
| Output reuse: abs | 8 × 3, float64 | 338.0 | 110.8 | 3.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 390.8 | 128.0 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,225.4 | 401.2 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,368.0 | 447.7 | 3.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,284.4 | 420.3 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,394.6 | 1,109.8 | 3.06× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,282.8 | 419.3 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.1 | 415.6 | 3.06× faster |
| integer operator.less | 3 elements, int64 | 499.8 | 163.1 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.9 | 387.5 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,401.4 | 4,042.3 | 3.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,150.5 | 2,000.5 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 2,600.0 | 3.08× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 500.8 | 162.5 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,575.1 | 1,484.4 | 3.08× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 970.3 | 314.3 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.4 | 402.0 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.5 | 389.9 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| fliplr | 1,024 elements | 468.0 | 150.8 | 3.10× faster |
| Output reuse: fabs | 8 × 3, float64 | 386.8 | 124.5 | 3.11× faster |
| fliplr | 3 elements | 467.0 | 150.3 | 3.11× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,990.1 | 640.0 | 3.11× faster |
| inner | 1,024 elements | 991.8 | 318.8 | 3.11× faster |
| integer operator.subtract | 3 elements, int64 | 464.7 | 149.3 | 3.11× faster |
| integer operator.not equal | 3 elements, int64 | 488.2 | 156.8 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.1 | 400.8 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.0 | 2,600.0 | 3.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.9 | 391.4 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| integer operator.multiply | 3 elements, int64 | 466.7 | 149.6 | 3.12× faster |
| integer operator.positive | 1,024 elements, int64 | 720.6 | 230.8 | 3.12× faster |
| operator.xor | 3 elements | 475.6 | 152.2 | 3.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,135.0 | 1,640.0 | 3.13× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 731.0 | 233.3 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,497.8 | 478.0 | 3.13× faster |
| integer operator.greater | 3 elements, int64 | 515.1 | 164.2 | 3.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,650.5 | 1,800.0 | 3.14× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,387.8 | 2,990.2 | 3.14× faster |
| eye | 32 × 32 | 1,735.0 | 552.5 | 3.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,550.3 | 812.0 | 3.14× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 687.3 | 218.8 | 3.14× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,734.0 | 10,101.2 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,614.9 | 1,468.8 | 3.14× faster |
| vecdot | 1,024 elements | 877.8 | 279.0 | 3.15× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,365.7 | 2,972.3 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.3 | 401.2 | 3.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 2,500.0 | 3.16× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,493.2 | 3,000.8 | 3.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 480.7 | 151.8 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,173.5 | 370.3 | 3.17× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,094.6 | 6,331.6 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,296.1 | 407.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.8 | 375.8 | 3.19× faster |
| integer operator.true divide | 3 elements, int64 | 987.6 | 309.3 | 3.19× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,923.1 | 18,133.3 | 3.19× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,872.3 | 898.3 | 3.20× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,770.0 | 553.5 | 3.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,889.9 | 1,840.9 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,000.0 | 5,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.5 | 2,000.0 | 3.20× faster |
| intp | scalar 3 | 387.3 | 121.0 | 3.20× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 32,327.2 | 10,097.1 | 3.20× faster |
| intp | scalar 1,024 | 387.8 | 121.0 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,096.1 | 964.5 | 3.21× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,286.5 | 400.5 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,268.8 | 393.8 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,225.8 | 380.1 | 3.22× faster |
| random.rand | 3 elements | 771.3 | 239.0 | 3.23× faster |
| count nonzero | 3 elements | 411.5 | 127.5 | 3.23× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,577.5 | 4,515.8 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,568.0 | 1,104.7 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,700.5 | 4,550.5 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,801.0 | 8,600.0 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,266.8 | 391.4 | 3.24× faster |
| Array method: sum | 1,024 elements | 928.5 | 286.8 | 3.24× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,258.8 | 388.8 | 3.24× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,809.6 | 1,483.5 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,900.5 | 4,900.0 | 3.25× faster |
| in-place floor divide | 3 elements | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,323.1 | 407.0 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,304.0 | 1,323.8 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,466.1 | 1,372.3 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,318.0 | 1,019.5 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,950.5 | 4,900.0 | 3.26× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,277.0 | 392.0 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,184.8 | 1,283.2 | 3.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.0 | 570.0 | 3.26× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.0 | 384.8 | 3.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,830.0 | 560.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,750.0 | 4,500.0 | 3.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,885.0 | 575.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,400.5 | 5,000.0 | 3.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,171.2 | 1,271.1 | 3.28× faster |
| isneginf | 1,024 elements | 2,078.8 | 633.3 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,326.2 | 403.5 | 3.29× faster |
| outer | 1,024 elements | 12,280.7 | 3,733.8 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 570.0 | 173.3 | 3.29× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,307.4 | 13,754.0 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,237.6 | 1,286.0 | 3.30× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,650.0 | 500.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,200.0 | 4,600.0 | 3.30× faster |
| vstack | 1,024 elements | 3,032.0 | 916.3 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,900.5 | 4,500.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,901.0 | 4,500.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,190.3 | 1,264.1 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,973.3 | 594.8 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,650.0 | 1,400.0 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,209.0 | 1,266.0 | 3.32× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,937.1 | 2,988.3 | 3.33× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 10,053.4 | 3,020.5 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 2,250.5 | 3.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,000.0 | 3,300.0 | 3.33× faster |
| in-place power | 1,024 elements | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,540.0 | 460.1 | 3.35× faster |
| Array method: any | 3 elements | 1,509.0 | 450.5 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,809.4 | 1,136.7 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,750.5 | 4,400.0 | 3.35× faster |
| copy | 1,024 elements | 866.8 | 258.3 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: copysign | 8 × 3, float64 | 564.0 | 168.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.5 | 1,400.0 | 3.36× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,089.0 | 4,491.1 | 3.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.6 | 1,128.5 | 3.36× faster |
| all | 1,024 elements | 2,769.0 | 823.3 | 3.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 35,251.7 | 10,466.7 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,230.9 | 1,253.9 | 3.37× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,169.8 | 3,886.6 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,596.5 | 1,061.0 | 3.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,260.6 | 1,250.8 | 3.41× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,119.8 | 3,851.3 | 3.41× faster |
| interp | 1,024 elements | 6,581.1 | 1,929.8 | 3.41× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,437.6 | 6,837.6 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,118.0 | 616.8 | 3.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.5 | 396.9 | 3.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,700.0 | 3,400.0 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,400.5 | 5,050.5 | 3.45× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,319.2 | 3,857.2 | 3.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.6 | 1,317.2 | 3.46× faster |
| Column-major output: less | 128 × 256, float64, transposed | 10,482.4 | 3,029.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,850.0 | 1,400.0 | 3.46× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,982.8 | 3,452.4 | 3.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 587.0 | 168.8 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,050.0 | 4,900.0 | 3.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,319.6 | 1,526.2 | 3.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,447.7 | 4,139.3 | 3.49× faster |
| Array protocol: iter | 3 int64 elements | 729.4 | 208.7 | 3.49× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,887.1 | 1,111.8 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,500.0 | 5,000.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 1,260.0 | 360.0 | 3.50× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,980.0 | 565.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,873.5 | 1,675.4 | 3.51× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,602.8 | 5,306.3 | 3.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 471.9 | 134.4 | 3.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 471.9 | 134.4 | 3.51× faster |
| around.decimals | 1,024 elements | 4,830.6 | 1,374.5 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,900.0 | 3,950.0 | 3.52× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,234.6 | 6,032.3 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,500.0 | 4,400.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,500.5 | 4,400.0 | 3.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,268.4 | 927.0 | 3.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 490.6 | 139.1 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,201.0 | 4,300.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,200.0 | 2,600.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 1,635.8 | 461.5 | 3.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,370.0 | 1,510.6 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,327.0 | 1,497.3 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,300.0 | 4,300.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,386.8 | 949.2 | 3.57× faster |
| round.decimals | 1,024 elements | 4,950.6 | 1,387.0 | 3.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 630.0 | 3.57× faster |
| matmul | 3 elements | 815.8 | 228.4 | 3.57× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,631.9 | 6,331.8 | 3.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,610.0 | 730.0 | 3.58× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,759.2 | 3,846.6 | 3.58× faster |
| ptp | 1,024 elements | 3,009.8 | 841.3 | 3.58× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,851.4 | 6,366.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,618.0 | 1,285.2 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,620.8 | 1,283.6 | 3.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,686.8 | 746.0 | 3.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,150.3 | 596.9 | 3.60× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,798.1 | 2,715.2 | 3.61× faster |
| positive | 1,024 elements | 846.5 | 234.4 | 3.61× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,095.1 | 1,687.0 | 3.61× faster |
| divmod | 3 elements | 984.7 | 272.5 | 3.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,836.3 | 6,313.3 | 3.62× faster |
| broadcast arrays | 3 elements | 1,649.3 | 455.3 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,500.5 | 4,000.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,500.5 | 4,000.0 | 3.63× faster |
| full | 1,024 elements | 1,135.5 | 312.8 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,650.5 | 4,300.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,641.6 | 2,638.7 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,450.0 | 3.66× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,001.8 | 273.5 | 3.66× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,763.8 | 1,840.3 | 3.68× faster |
| degrees | 1,024 elements | 1,809.5 | 491.6 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,700.0 | 4,800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,200.0 | 3,850.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,400.0 | 3,901.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 37,409.6 | 10,126.2 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,650.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,050.5 | 3,800.0 | 3.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: maximum | 8 × 3, float64 | 553.5 | 149.3 | 3.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 562.0 | 151.3 | 3.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,103.3 | 296.5 | 3.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,065.5 | 286.0 | 3.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,320.2 | 4,648.5 | 3.73× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,332.8 | 357.5 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,186.4 | 1,390.6 | 3.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,129.8 | 302.3 | 3.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,929.4 | 1,050.4 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,604.8 | 428.8 | 3.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,116.5 | 298.3 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 1,800.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,250.5 | 1,400.0 | 3.75× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,976.2 | 2,659.2 | 3.75× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,444.5 | 384.8 | 3.75× faster |
| logical or | 1,024 elements | 1,584.9 | 421.8 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 311.7 | 82.8 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 312.5 | 82.8 | 3.77× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,255.0 | 1,390.0 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,362.3 | 360.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,500.1 | 660.0 | 3.79× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,558.9 | 4,367.2 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.1 | 278.1 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,700.0 | 4,400.0 | 3.80× faster |
| squared length | 128 values, packed bool | 345.5 | 91.0 | 3.80× faster |
| rad2deg | 1,024 elements | 1,739.8 | 458.1 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| diff | 3 elements | 2,564.8 | 674.8 | 3.80× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,198.4 | 2,677.8 | 3.81× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 315.6 | 82.8 | 3.81× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,282.6 | 4,004.0 | 3.82× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 978.5 | 256.3 | 3.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.5 | 1,650.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,175.5 | 1,350.8 | 3.83× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,341.5 | 350.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,055.0 | 4,704.0 | 3.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,812.0 | 472.0 | 3.84× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,314.3 | 342.3 | 3.84× faster |
| array equal | 1,024 elements | 2,154.3 | 560.8 | 3.84× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,942.3 | 1,285.5 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,735.2 | 1,489.1 | 3.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,426.3 | 370.3 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| trace | 32 × 32 | 1,464.5 | 378.5 | 3.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,300.0 | 3,950.0 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,226.3 | 1,348.5 | 3.88× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 12,786.5 | 3,288.4 | 3.89× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 12,840.4 | 3,294.6 | 3.90× faster |
| cumsum | 1,024 elements | 4,365.8 | 1,119.3 | 3.90× faster |
| integer power | 1,024 elements, int64 | 2,055.5 | 526.3 | 3.91× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 12,824.0 | 3,282.6 | 3.91× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,560.0 | 910.0 | 3.91× faster |
| Arguments: fromiter count | 512 Python integers | 11,430.2 | 2,920.1 | 3.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.5 | 1,021.9 | 3.91× faster |
| ix  | 1,024 elements | 3,188.0 | 813.8 | 3.92× faster |
| Arguments: unique equal nan | 512 elements | 13,905.2 | 3,545.0 | 3.92× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 527.4 | 134.4 | 3.92× faster |
| where | 3 elements | 896.4 | 228.2 | 3.93× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 51,870.3 | 13,198.7 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,900.0 | 4,300.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,901.0 | 4,300.0 | 3.93× faster |
| integer pow | 1,024 elements, int64 | 2,057.7 | 523.1 | 3.93× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,868.7 | 2,507.0 | 3.94× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 7,142.9 | 1,814.3 | 3.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.5 | 1,600.0 | 3.94× faster |
| rollaxis | 16 × 64 | 838.0 | 212.3 | 3.95× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 308.6 | 78.1 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,467.0 | 624.3 | 3.95× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,327.0 | 335.8 | 3.95× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,977.3 | 753.3 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,800.0 | 4,250.5 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,415.5 | 358.0 | 3.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,966.1 | 1,002.4 | 3.96× faster |
| vstack | 3 elements | 2,327.0 | 587.8 | 3.96× faster |
| full like | 1,024 elements | 1,402.3 | 354.0 | 3.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.5 | 1,300.0 | 3.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 530.3 | 133.8 | 3.96× faster |
| trace | 1 × 3 | 1,400.3 | 352.8 | 3.97× faster |
| Output reuse: equal | 8 × 3, float64 | 546.0 | 137.5 | 3.97× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.0 | 3,500.0 | 3.97× faster |
| fromiter | 1,024 elements | 21,528.8 | 5,414.3 | 3.98× faster |
| Arguments: take clip | 8 × 3, float64 | 1,446.0 | 363.5 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,023.5 | 257.0 | 3.98× faster |
| isposinf | 1,024 elements | 2,537.5 | 636.0 | 3.99× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,374.5 | 2,598.4 | 3.99× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 13,205.0 | 3,305.6 | 3.99× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,101.2 | 2,526.1 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 518.8 | 129.7 | 4.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 318.8 | 79.7 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.5 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,028.5 | 257.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,387.5 | 346.1 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,026.4 | 255.9 | 4.01× faster |
| Output reuse: greater equal | 8 × 3, float64 | 519.8 | 129.5 | 4.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,701.0 | 3,650.5 | 4.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,450.5 | 1,600.0 | 4.03× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 315.6 | 78.1 | 4.04× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,269.1 | 1,797.8 | 4.04× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,181.0 | 292.0 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,035.4 | 256.0 | 4.04× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,240.1 | 1,790.0 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.4 | 257.8 | 4.05× faster |
| array equiv | 3 elements | 2,017.3 | 498.0 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,049.1 | 258.9 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,858.3 | 1,444.6 | 4.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,600.0 | 3,600.0 | 4.06× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,280.0 | 1,055.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,650.0 | 4.06× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 520.3 | 128.1 | 4.06× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,603.0 | 394.0 | 4.07× faster |
| flatnonzero | 3 elements | 1,442.3 | 354.0 | 4.07× faster |
| Output reuse: greater | 8 × 3, float64 | 554.5 | 136.0 | 4.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.5 | 1,300.0 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,040.5 | 255.1 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,051.0 | 257.6 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,760.0 | 431.3 | 4.08× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 303.9 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,046.6 | 256.2 | 4.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,708.7 | 1,397.3 | 4.09× faster |
| ravel multi index | 3 elements | 1,164.3 | 284.5 | 4.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,130.0 | 520.0 | 4.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,600.0 | 6,000.0 | 4.10× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,818.6 | 1,904.0 | 4.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,701.0 | 6,250.0 | 4.11× faster |
| ix  | 3 elements | 3,255.2 | 789.8 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 47,143.0 | 11,426.7 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,413.3 | 342.2 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,066.5 | 258.0 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.8 | 330.5 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 753.0 | 181.8 | 4.14× faster |
| identity | 2 × 2 | 1,923.5 | 464.3 | 4.14× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,048.8 | 494.5 | 4.14× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,086.1 | 262.0 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,092.1 | 263.2 | 4.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,655.1 | 880.0 | 4.15× faster |
| array equiv | 1,024 elements | 2,660.5 | 640.3 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 258.6 | 4.16× faster |
| argmin | 1,024 elements | 1,615.3 | 388.0 | 4.16× faster |
| full | 3 elements | 791.3 | 190.0 | 4.16× faster |
| 2D vector addition | existing row, tuple as right operand | 774.8 | 185.8 | 4.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,207.1 | 1,008.6 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,250.5 | 6,050.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,084.7 | 259.8 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,086.8 | 260.2 | 4.18× faster |
| nanmax | 1,024 elements, finite/NaN | 3,874.3 | 927.0 | 4.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 18,498.3 | 4,424.3 | 4.18× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,290.2 | 2,460.1 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,081.4 | 258.5 | 4.18× faster |
| repeat | 1,024 elements | 2,704.5 | 646.3 | 4.18× faster |
| rollaxis | 1 × 3 | 896.0 | 213.8 | 4.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.9 | 303.9 | 4.19× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,551.5 | 2,513.3 | 4.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,077.5 | 256.5 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 766.4 | 182.4 | 4.20× faster |
| Array method: sum | 3 elements | 643.4 | 152.8 | 4.21× faster |
| nanmin | 1,024 elements, finite/NaN | 3,897.8 | 925.5 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,397.3 | 331.6 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,300.5 | 6,000.0 | 4.22× faster |
| identity | 32 × 32 | 2,537.5 | 601.3 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector addition | existing row, tuple as left operand | 775.9 | 183.7 | 4.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,800.5 | 6,100.0 | 4.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,080.3 | 255.0 | 4.24× faster |
| integer operator.matmul | 3 elements, int64 | 826.8 | 194.8 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 776.5 | 182.9 | 4.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,239.1 | 291.4 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 303.1 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.2 | 303.9 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 772.3 | 181.3 | 4.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,189.3 | 4,263.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,242.2 | 290.6 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,923.6 | 1,385.5 | 4.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,749.3 | 1,344.2 | 4.28× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,990.1 | 1,400.0 | 4.28× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,916.8 | 1,382.8 | 4.28× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,612.2 | 6,682.1 | 4.28× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,170.0 | 7,976.4 | 4.28× faster |
| Array method: any | 1,024 elements | 1,898.3 | 443.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,000.0 | 2,100.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 777.3 | 181.2 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 791.2 | 184.4 | 4.29× faster |
| 3D vector addition | existing row, tuple as right operand | 809.3 | 188.2 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 760.7 | 176.8 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,268.8 | 294.5 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.6 | 300.4 | 4.31× faster |
| Arguments: searchsorted right | 8 elements | 1,245.8 | 289.0 | 4.31× faster |
| Output reuse: less equal | 8 × 3, float64 | 566.3 | 131.3 | 4.31× faster |
| array equal | 3 elements | 1,605.0 | 371.8 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,107.6 | 256.5 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.1 | 302.7 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.5 | 1,100.0 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,100.0 | 5,800.5 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,550.5 | 5,900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,239.9 | 286.3 | 4.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,000.5 | 6,000.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 796.7 | 183.5 | 4.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,050.5 | 6,000.0 | 4.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,200.0 | 5,800.0 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,350.5 | 6,050.5 | 4.36× faster |
| broadcast shapes | 3 elements | 1,402.0 | 321.5 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 806.6 | 184.9 | 4.36× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,172.4 | 2,560.8 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,405.1 | 321.9 | 4.37× faster |
| 3D vector addition | existing row, tuple as left operand | 804.6 | 184.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,500.0 | 800.0 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,250.5 | 6,000.0 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,241.0 | 283.6 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,300.0 | 6,000.0 | 4.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 809.8 | 184.6 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.7 | 291.8 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 790.2 | 179.9 | 4.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,121.9 | 255.4 | 4.39× faster |
| Arguments: index range | 512 × 3, float64 | 27,160.4 | 6,180.1 | 4.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,850.8 | 1,103.5 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 803.8 | 182.7 | 4.40× faster |
| Output reuse: positive | 512 × 3, float64 | 962.8 | 218.8 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,240.3 | 281.6 | 4.40× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,010.0 | 229.3 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,401.2 | 318.0 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.0 | 285.2 | 4.41× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,400.5 | 5,750.0 | 4.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,781.6 | 8,312.6 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,269.2 | 286.7 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,300.5 | 2,100.0 | 4.43× faster |
| take | 1,024 elements | 2,541.3 | 573.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,252.0 | 282.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,256.7 | 282.8 | 4.44× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,529.8 | 343.8 | 4.45× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 879.5 | 197.5 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,671.9 | 600.0 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 525.2 | 117.9 | 4.45× faster |
| interp.unordered | 1,024 elements | 57,519.6 | 12,911.2 | 4.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,350.5 | 5,900.0 | 4.47× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,439.1 | 1,883.5 | 4.48× faster |
| amax | 1,024 elements | 1,953.6 | 435.0 | 4.49× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,084.0 | 686.5 | 4.49× faster |
| distance | 1,024 elements | 3,348.5 | 744.4 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,551.0 | 5,900.5 | 4.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,275.0 | 282.8 | 4.51× faster |
| deg2rad | 1,024 elements | 1,748.3 | 387.7 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,800.0 | 1,950.0 | 4.51× faster |
| vecdot | 3 elements | 835.8 | 185.2 | 4.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.3 | 293.8 | 4.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| Output reuse: less | 8 × 3, float64 | 629.3 | 138.7 | 4.54× faster |
| ones | 1,024 elements | 1,366.9 | 301.2 | 4.54× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 583,705.9 | 128,517.2 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.5 | 1,100.0 | 4.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,100.0 | 3,100.0 | 4.55× faster |
| full like | 3 elements | 1,036.8 | 227.8 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,330.5 | 292.2 | 4.55× faster |
| bincount | 1,024 elements | 1,347.3 | 295.8 | 4.55× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 17,438.0 | 3,828.4 | 4.55× faster |
| stack | 1,024 elements | 3,601.0 | 788.3 | 4.57× faster |
| radians | 1,024 elements | 1,768.3 | 386.9 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| linalg.norm | 1,024 elements | 1,660.3 | 362.2 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,936.8 | 855.9 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,348.5 | 944.9 | 4.60× faster |
| Array protocol: repr | 1,024 int64 elements | 50,786.5 | 11,005.2 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| repeat | 3 elements | 1,074.0 | 231.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,700.0 | 4.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.5 | 1,100.0 | 4.68× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 16,849.7 | 3,594.4 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,750.5 | 800.0 | 4.69× faster |
| broadcast shapes | 1,024 elements | 1,452.5 | 309.8 | 4.69× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,375.0 | 292.2 | 4.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 1,200.0 | 4.71× faster |
| Array protocol: iter | 1,024 int64 elements | 35,723.0 | 7,586.0 | 4.71× faster |
| count nonzero | 128 values, packed bool | 354.8 | 75.3 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 2,100.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.5 | 700.0 | 4.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 614.0 | 130.0 | 4.72× faster |
| zeros like: dtype=bool | 8 elements | 1,370.0 | 290.0 | 4.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,936.8 | 832.8 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,825.3 | 1,231.5 | 4.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 634.0 | 134.0 | 4.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 646.3 | 136.5 | 4.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,830.1 | 1,020.0 | 4.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,797.3 | 1,223.5 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,702.8 | 569.3 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,600.5 | 1,600.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 799.9 | 4.75× faster |
| squared length | 128 values, stepped bool | 396.0 | 83.3 | 4.75× faster |
| Column-major output: add | 128 × 256, float64, transposed | 16,651.6 | 3,487.8 | 4.77× faster |
| count nonzero | 1,024 elements | 884.8 | 185.0 | 4.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,355.1 | 910.0 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,748.9 | 572.7 | 4.80× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,159.8 | 865.3 | 4.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,075.1 | 2,095.0 | 4.81× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,700.0 | 1,600.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,850.5 | 800.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,850.5 | 800.0 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,331.7 | 483.2 | 4.83× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,084.6 | 846.3 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,388.6 | 4,839.9 | 4.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,310.2 | 2,960.1 | 4.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,590.3 | 328.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| hstack | 1,024 elements | 2,755.3 | 567.2 | 4.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 635.5 | 130.8 | 4.86× faster |
| zeros like: dtype=float | 8 elements | 1,215.0 | 250.0 | 4.86× faster |
| amin | 1,024 elements | 1,951.4 | 401.5 | 4.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 35,205.5 | 7,230.1 | 4.87× faster |
| cross | 1,024 × 3 | 30,344.5 | 6,227.9 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,560.8 | 1,346.5 | 4.87× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,379.7 | 2,334.8 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| zeros like: dtype=int | 8 elements | 1,220.1 | 250.0 | 4.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,845.0 | 990.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,496.9 | 305.5 | 4.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 600.3 | 122.5 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,443.8 | 294.5 | 4.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,730.1 | 760.0 | 4.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,481.3 | 910.6 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,900.0 | 1,600.0 | 4.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,400.0 | 1,700.0 | 4.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 35,715.5 | 7,220.1 | 4.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,160.0 | 1,040.0 | 4.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,744.9 | 350.8 | 4.97× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,057.5 | 614.1 | 4.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 36,350.5 | 7,290.1 | 4.99× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,816.4 | 4,774.3 | 4.99× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,202.8 | 241.0 | 4.99× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,279.7 | 256.3 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,703.2 | 541.4 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 2,300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,952.1 | 788.5 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,052.4 | 807.0 | 5.02× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,769.6 | 1,743.8 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,550.0 | 1,700.0 | 5.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,797.3 | 753.1 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,600.0 | 1,700.0 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,500.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 2,150.5 | 5.07× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,396.9 | 5,205.1 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.5 | 2,000.0 | 5.08× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 621.3 | 122.3 | 5.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,201.0 | 2,000.0 | 5.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,469.8 | 287.8 | 5.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 655.5 | 128.3 | 5.11× faster |
| Output reuse: radians | 512 × 3, float64 | 2,508.5 | 489.8 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,850.0 | 750.0 | 5.13× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 624.5 | 121.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,081.3 | 598.4 | 5.15× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,102.5 | 12,394.7 | 5.17× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 15,508.5 | 2,996.8 | 5.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,400.0 | 2,200.0 | 5.18× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,636.1 | 1,087.0 | 5.19× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,780.2 | 1,690.1 | 5.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| nonzero | 1,024 elements | 3,156.8 | 606.8 | 5.20× faster |
| zeros like: dtype=bool | 512 elements | 1,510.0 | 290.0 | 5.21× faster |
| 3D vector dot product | pre-existing rows | 618.4 | 118.7 | 5.21× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,628.1 | 888.3 | 5.21× faster |
| Output reuse: add | 32,768 elements, packed float64 | 15,643.4 | 3,001.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,650.5 | 700.0 | 5.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,370.0 | 837.5 | 5.22× faster |
| Output reuse: round | 512 × 3, float64 | 1,924.0 | 368.5 | 5.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,396.1 | 267.2 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,001.0 | 2,100.0 | 5.24× faster |
| dot | 3 elements | 631.9 | 120.6 | 5.24× faster |
| ones like | 1,024 elements | 1,710.0 | 326.3 | 5.24× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 19,050.7 | 3,633.1 | 5.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,645.1 | 695.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,250.5 | 1,000.0 | 5.25× faster |
| 2D vector dot product | pre-existing rows | 626.7 | 119.1 | 5.26× faster |
| clip | 1,024 elements | 3,277.8 | 622.5 | 5.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,480.1 | 660.0 | 5.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,600.5 | 2,200.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 2,250.0 | 5.29× faster |
| fabs | 1,024 elements | 1,841.5 | 347.5 | 5.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,210.0 | 228.3 | 5.30× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 9,947.9 | 1,873.8 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,450.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,500.0 | 1,600.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,500.0 | 1,600.0 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,500.5 | 1,600.0 | 5.31× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,916.3 | 736.8 | 5.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,582.5 | 861.3 | 5.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| operator.matmul | 3 elements | 803.0 | 150.5 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,550.0 | 1,600.0 | 5.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,130.1 | 960.0 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,238.7 | 231.2 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,050.5 | 1,500.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 8,600.0 | 1,600.0 | 5.38× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,215.0 | 225.2 | 5.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,761.4 | 1,066.8 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,133.7 | 1,320.3 | 5.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,416.3 | 1,001.3 | 5.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.5 | 2,200.0 | 5.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.5 | 2,200.0 | 5.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,638.6 | 857.3 | 5.41× faster |
| linspace: dtype=int64 | 512 samples | 8,770.2 | 1,620.0 | 5.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| broadcast to | 3 elements | 2,906.8 | 536.5 | 5.42× faster |
| inner | 3 elements | 863.5 | 159.3 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,800.5 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,350.0 | 800.0 | 5.44× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,223.6 | 775.0 | 5.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,750.0 | 1,600.0 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,850.0 | 700.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 700.0 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,338.0 | 786.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,750.5 | 1,400.0 | 5.54× faster |
| broadcast to | 1,024 elements | 2,983.0 | 538.8 | 5.54× faster |
| outer | 3 elements | 2,152.5 | 387.5 | 5.55× faster |
| zeros like: dtype=int | 512 elements | 1,560.0 | 280.0 | 5.57× faster |
| Output reuse: stack | 8 × 3, float64 | 2,828.5 | 505.8 | 5.59× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,866.3 | 691.3 | 5.59× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,055.8 | 724.8 | 5.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 7,850.0 | 1,400.0 | 5.61× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,171.3 | 743.3 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,300.0 | 5.62× faster |
| moveaxis | 16 × 64 | 3,449.3 | 613.8 | 5.62× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,169.6 | 13,191.2 | 5.62× faster |
| zeros like: dtype=float | 512 elements | 1,520.0 | 270.0 | 5.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,420.4 | 784.8 | 5.63× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 44,944.2 | 7,976.1 | 5.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| linspace: dtype=float64 | 512 samples | 7,000.1 | 1,240.0 | 5.65× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,472.3 | 437.8 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,500.0 | 1,500.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| moveaxis | 1 × 3 | 3,471.6 | 610.8 | 5.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 4,550.0 | 800.0 | 5.69× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,215.2 | 1,620.0 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,644.2 | 1,166.4 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,321.6 | 933.6 | 5.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,140.0 | 550.0 | 5.71× faster |
| around | 1,024 elements | 2,024.0 | 354.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,905.1 | 1,370.0 | 5.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,473.1 | 427.4 | 5.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,650.0 | 799.9 | 5.81× faster |
| Arguments: interp period | 8 elements | 11,646.2 | 2,002.3 | 5.82× faster |
| Output reuse: sum | 512 × 3, float64 | 9,184.9 | 1,576.8 | 5.83× faster |
| meshgrid | two 32-element vectors | 17,935.0 | 3,077.8 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,600.0 | 1,300.0 | 5.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,377.4 | 405.1 | 5.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,606.7 | 784.0 | 5.88× faster |
| flatnonzero | 1,024 elements | 4,933.1 | 838.3 | 5.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| Arguments: index range | 8 × 3, float64 | 2,968.3 | 502.0 | 5.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,550.5 | 600.0 | 5.92× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,500.1 | 590.0 | 5.93× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,640.2 | 1,960.0 | 5.94× faster |
| prod | 1,024 elements | 2,872.0 | 481.8 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,400.0 | 1,400.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,200.0 | 700.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| in-place mod | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,260.1 | 710.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,650.0 | 2,100.0 | 6.02× faster |
| ravel multi index | 1,024 elements | 5,066.1 | 840.3 | 6.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,450.0 | 1,400.0 | 6.04× faster |
| array | 1,024 elements | 28,922.9 | 4,784.0 | 6.05× faster |
| linspace: dtype=bool | 512 samples | 7,740.1 | 1,280.0 | 6.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,694.5 | 4,082.1 | 6.05× faster |
| indices | 32 × 32 | 4,142.6 | 683.0 | 6.07× faster |
| stack | 3 elements | 2,687.6 | 442.9 | 6.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,650.0 | 600.0 | 6.08× faster |
| 3D vector squared length | pre-existing rows | 725.3 | 118.9 | 6.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,548.4 | 4,022.7 | 6.10× faster |
| 2D vector squared length | pre-existing rows | 724.9 | 118.6 | 6.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,376.3 | 1,043.0 | 6.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,470.0 | 730.0 | 6.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,350.0 | 1,200.0 | 6.13× faster |
| Output reuse: stack | 512 × 3, float64 | 7,491.1 | 1,222.3 | 6.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,400.0 | 1,200.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| argwhere | 1,024 elements | 6,622.9 | 1,071.2 | 6.18× faster |
| round | 1,024 elements | 1,945.1 | 314.4 | 6.19× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,500.0 | 6.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,148.1 | 1,305.3 | 6.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,750.0 | 600.0 | 6.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,440.1 | 550.0 | 6.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,232.1 | 674.6 | 6.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,050.5 | 6.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.5 | 500.0 | 6.30× faster |
| mod | 1,024 elements | 7,490.3 | 1,185.7 | 6.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,154.5 | 339.5 | 6.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,600.0 | 6.35× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,737.1 | 903.8 | 6.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 550.5 | 6.36× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 158,600.9 | 24,932.1 | 6.36× faster |
| linalg.det | 32 × 32 | 10,765.2 | 1,687.7 | 6.38× faster |
| determinant | 32 × 32 | 10,700.7 | 1,677.1 | 6.38× faster |
| argsort | 3 elements, non-monotonic | 1,568.0 | 245.5 | 6.39× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,230.1 | 1,130.0 | 6.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,044.0 | 475.0 | 6.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,880.1 | 760.1 | 6.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,490.1 | 543.0 | 6.43× faster |
| squared length | 3 elements | 743.8 | 115.5 | 6.44× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,727.3 | 3,206.8 | 6.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,701.0 | 1,500.0 | 6.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,301.2 | 816.8 | 6.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,291.3 | 198.5 | 6.51× faster |
| Array method: mean | 1,024 elements | 3,487.3 | 535.0 | 6.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,150.0 | 1,400.0 | 6.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,151.9 | 1,391.0 | 6.58× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,565.6 | 540.8 | 6.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 950.0 | 6.63× faster |
| remainder | 1,024 elements | 8,102.1 | 1,219.5 | 6.64× faster |
| linspace | 1,024 elements | 6,998.0 | 1,051.0 | 6.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,471.1 | 10,580.2 | 6.66× faster |
| unique: return index | 512 elements | 16,265.2 | 2,440.0 | 6.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 599.9 | 6.67× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 757.0 | 113.2 | 6.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 500.0 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,350.5 | 500.0 | 6.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,179.1 | 1,368.3 | 6.71× faster |
| ones | 3 elements | 1,028.5 | 153.1 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,400.0 | 800.0 | 6.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.5 | 800.0 | 6.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,768.0 | 261.7 | 6.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,773.9 | 262.5 | 6.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,795.3 | 265.6 | 6.76× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,118.3 | 2,974.5 | 6.76× faster |
| ptp | 3 elements | 2,352.0 | 346.5 | 6.79× faster |
| Output reuse: amax | 512 × 3, float64 | 18,636.5 | 2,739.8 | 6.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,982.8 | 290.6 | 6.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,670.1 | 680.0 | 6.87× faster |
| ones like | 3 elements | 1,384.3 | 201.5 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,500.5 | 800.0 | 6.88× faster |
| linspace: endpoint=False | 512 samples | 5,755.0 | 835.0 | 6.89× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 55,084.3 | 7,927.6 | 6.95× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,336.0 | 9,050.1 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 1,600.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 900.0 | 7.00× faster |
| random.uniform | 3 elements | 2,046.5 | 291.0 | 7.03× faster |
| searchsorted | 3 elements | 1,258.0 | 178.5 | 7.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,333.8 | 331.0 | 7.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,090.1 | 580.0 | 7.05× faster |
| take | 3 elements | 1,298.0 | 184.0 | 7.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,681.1 | 9,855.2 | 7.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,450.0 | 770.0 | 7.08× faster |
| zeros like | 1,024 elements | 1,609.6 | 227.4 | 7.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| isneginf | 3 elements | 1,392.0 | 195.5 | 7.12× faster |
| linspace: retstep=True | 512 samples | 6,270.0 | 880.0 | 7.12× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,975.2 | 1,680.1 | 7.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 700.0 | 7.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 888.5 | 124.2 | 7.15× faster |
| sum | 1,024 elements | 2,106.9 | 293.7 | 7.17× faster |
| interp.periodic | 3 elements | 11,262.4 | 1,569.8 | 7.17× faster |
| expand dims | 1,024 elements | 2,040.3 | 284.0 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,636.3 | 365.0 | 7.22× faster |
| around | 3 elements | 1,575.3 | 217.3 | 7.25× faster |
| Output reuse: amin | 512 × 3, float64 | 18,566.5 | 2,558.3 | 7.26× faster |
| expand dims | 3 elements | 2,053.3 | 282.3 | 7.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,565.1 | 490.0 | 7.28× faster |
| diagflat | 32 elements | 4,972.1 | 680.0 | 7.31× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,149.6 | 430.0 | 7.32× faster |
| array split | 1,024 elements | 8,969.6 | 1,219.5 | 7.36× faster |
| Array protocol: contains | 1,024 int64 elements | 2,262.0 | 306.5 | 7.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,709.8 | 231.6 | 7.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 13,300.0 | 1,800.0 | 7.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,459.5 | 1,003.9 | 7.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,922.3 | 258.6 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 1,600.0 | 7.44× faster |
| argmax | 3 elements | 1,354.0 | 182.0 | 7.44× faster |
| meshgrid | two 3-element vectors | 16,091.2 | 2,160.0 | 7.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,850.0 | 650.5 | 7.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,750.5 | 500.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.5 | 400.0 | 7.50× faster |
| indices | 2 × 2 | 2,746.3 | 365.0 | 7.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,963.4 | 923.3 | 7.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,011.8 | 663.7 | 7.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,300.0 | 700.0 | 7.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,045.0 | 270.0 | 7.57× faster |
| split | 1,024 elements | 10,071.9 | 1,329.5 | 7.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,925.1 | 650.0 | 7.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.5 | 500.0 | 7.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.5 | 400.0 | 7.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,645.1 | 740.0 | 7.63× faster |
| round | 3 elements | 1,366.5 | 179.0 | 7.63× faster |
| hstack | 3 elements | 1,943.2 | 254.3 | 7.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,888.1 | 507.8 | 7.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,150.0 | 799.9 | 7.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,088.4 | 660.2 | 7.71× faster |
| zeros like | 3 elements | 1,222.8 | 158.4 | 7.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,860.1 | 500.0 | 7.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,650.0 | 600.0 | 7.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Array method: mean | 3 elements | 3,004.3 | 386.5 | 7.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,274.7 | 1,064.1 | 7.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,746.9 | 353.1 | 7.78× faster |
| operator.divmod | 1,024 elements | 9,559.2 | 1,228.6 | 7.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 9,350.0 | 1,200.0 | 7.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,000.0 | 7.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 1,600.0 | 7.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 600.0 | 7.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,300.0 | 7.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,730.1 | 730.0 | 7.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,350.0 | 1,700.0 | 7.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,385.1 | 940.0 | 7.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,266.8 | 542.8 | 7.86× faster |
| squared length | 16,384 values, stepped bool | 5,833.8 | 741.3 | 7.87× faster |
| argmin | 3 elements | 1,332.8 | 169.0 | 7.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,350.0 | 800.0 | 7.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,515.7 | 943.8 | 7.96× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,556.0 | 193.8 | 8.03× faster |
| integer divmod | 1,024 elements, int64 | 9,604.1 | 1,195.3 | 8.03× faster |
| array split | 3 elements | 8,267.6 | 1,022.0 | 8.09× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 29,377.4 | 3,618.6 | 8.12× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,701.0 | 7,840.1 | 8.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,170.5 | 3,695.1 | 8.17× faster |
| tile | 1,024 elements | 4,257.6 | 520.3 | 8.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,570.1 | 680.0 | 8.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| diagflat | 3 elements | 4,607.8 | 559.0 | 8.24× faster |
| split | 3 elements | 9,131.9 | 1,102.5 | 8.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,850.0 | 700.0 | 8.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,900.0 | 1,300.0 | 8.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.5 | 500.0 | 8.40× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,765.4 | 3,640.1 | 8.45× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 13,181.7 | 1,558.0 | 8.46× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,296.6 | 505.0 | 8.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,004.3 | 235.0 | 8.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,220.1 | 260.0 | 8.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,201.0 | 3,300.0 | 8.55× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 765.6 | 89.1 | 8.59× faster |
| Output reuse: prod | 512 × 3, float64 | 8,797.9 | 1,023.8 | 8.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 766.4 | 89.1 | 8.60× faster |
| Output reuse: std | 512 × 3, float64 | 30,784.0 | 3,572.8 | 8.62× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 768.0 | 89.1 | 8.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,330.2 | 1,420.0 | 8.68× faster |
| cumsum | 3 elements | 2,008.3 | 231.0 | 8.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 764.9 | 87.5 | 8.74× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 779.7 | 89.1 | 8.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 500.0 | 8.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 500.0 | 8.80× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,107.3 | 239.3 | 8.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,147.1 | 2,280.8 | 8.83× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,456.5 | 276.5 | 8.88× faster |
| Output reuse: mean | 512 × 3, float64 | 12,279.2 | 1,381.5 | 8.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 781.3 | 87.5 | 8.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,620.8 | 179.0 | 9.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,430.1 | 710.0 | 9.06× faster |
| linspace: dtype=int64 | 8 samples | 6,905.1 | 760.0 | 9.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,170.9 | 6,950.1 | 9.09× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,311.6 | 4,429.1 | 9.10× faster |
| Arguments: std correction | 512 × 3, float64 | 33,255.5 | 3,640.1 | 9.14× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,150.0 | 3,300.0 | 9.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 850.0 | 9.18× faster |
| isposinf | 3 elements | 1,765.5 | 192.0 | 9.20× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,567.3 | 387.8 | 9.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,630.5 | 176.5 | 9.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| clip | 3 elements | 2,533.3 | 272.4 | 9.30× faster |
| Array method: all | 3 elements | 1,317.1 | 141.5 | 9.31× faster |
| 3D vector squared distance | pre-existing rows | 1,168.6 | 125.3 | 9.33× faster |
| unique: return index | 8 elements | 6,590.1 | 700.0 | 9.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,594.8 | 1,548.1 | 9.43× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,430.4 | 3,120.1 | 9.43× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 286,004.1 | 30,015.7 | 9.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,740.3 | 286.7 | 9.56× faster |
| cumprod | 3 elements | 2,063.4 | 214.3 | 9.63× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 36,190.6 | 3,750.1 | 9.65× faster |
| 2D vector squared distance | pre-existing rows | 1,174.8 | 121.6 | 9.66× faster |
| squared distance | 3 elements | 1,183.8 | 122.3 | 9.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 68,726.1 | 7,100.1 | 9.68× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,365.1 | 760.1 | 9.69× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 741.5 | 76.5 | 9.69× faster |
| Output reuse: sum | 8 × 3, float64 | 2,261.5 | 232.3 | 9.74× faster |
| prod | 3 elements | 1,698.5 | 174.3 | 9.74× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,640.1 | 680.0 | 9.76× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,014.6 | 2,049.3 | 9.77× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 15,920.2 | 1,630.0 | 9.77× faster |
| linspace: dtype=float64 | 8 samples | 6,285.1 | 640.0 | 9.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 600.0 | 9.83× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,609.5 | 262.3 | 9.95× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 31,537.2 | 3,169.3 | 9.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,193.4 | 320.3 | 9.97× faster |
| Output reuse: var | 512 × 3, float64 | 29,731.5 | 2,962.0 | 10.04× faster |
| Arguments: var correction | 512 × 3, float64 | 32,020.4 | 3,190.0 | 10.04× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 750.0 | 74.7 | 10.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,996.1 | 7,030.1 | 10.10× faster |
| var | 1,024 elements | 13,603.5 | 1,344.3 | 10.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,241.5 | 320.3 | 10.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,232.1 | 319.1 | 10.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,690.1 | 660.0 | 10.14× faster |
| determinant | 3 × 3 | 3,147.8 | 310.3 | 10.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: amax | 8 × 3, float64 | 2,471.0 | 242.8 | 10.18× faster |
| Output reuse: prod | 8 × 3, float64 | 2,192.8 | 214.5 | 10.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,821.1 | 7,010.1 | 10.25× faster |
| Output reuse: amin | 8 × 3, float64 | 2,458.5 | 239.5 | 10.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,955.1 | 580.0 | 10.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 32,975.5 | 3,210.0 | 10.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,599.8 | 252.3 | 10.30× faster |
| amin | 3 elements | 1,641.7 | 158.7 | 10.34× faster |
| std | 1,024 elements | 14,260.7 | 1,375.8 | 10.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,255.1 | 312.5 | 10.42× faster |
| linalg.det | 3 × 3 | 3,196.2 | 306.3 | 10.43× faster |
| amax | 3 elements | 1,650.6 | 158.1 | 10.44× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,254.0 | 120.0 | 10.45× faster |
| linspace: endpoint=False | 8 samples | 5,020.1 | 480.0 | 10.46× faster |
| any | 3 elements | 2,522.5 | 240.8 | 10.48× faster |
| linspace: dtype=bool | 8 samples | 6,920.1 | 660.0 | 10.49× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,613.3 | 152.8 | 10.56× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,953.0 | 184.3 | 10.60× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,603.0 | 245.0 | 10.62× faster |
| Output reuse: all | 512 × 3, float64 | 8,727.4 | 818.0 | 10.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,100.0 | 1,500.0 | 10.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,685.1 | 250.1 | 10.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,355.5 | 3,010.1 | 10.75× faster |
| Output reuse: round | 8 × 3, float64 | 1,367.8 | 127.0 | 10.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,650.5 | 1,450.0 | 10.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,896.1 | 268.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,137.3 | 1,302.0 | 10.86× faster |
| linspace: retstep=True | 8 samples | 5,890.1 | 540.1 | 10.91× faster |
| sum | 3 elements | 1,750.5 | 160.0 | 10.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,163.9 | 1,278.9 | 11.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,880.0 | 260.0 | 11.08× faster |
| linalg.norm | 3 elements | 1,499.8 | 135.3 | 11.08× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,487.5 | 224.3 | 11.09× faster |
| 3D vector length (norm) | pre-existing rows | 1,498.0 | 134.8 | 11.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,200.0 | 1,450.5 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,800.0 | 1,400.0 | 11.29× faster |
| mean | 1,024 elements | 3,920.8 | 345.3 | 11.35× faster |
| 2D vector length (norm) | pre-existing rows | 1,491.0 | 130.6 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,200.0 | 1,500.0 | 11.47× faster |
| Output reuse: all | 8 × 3, float64 | 2,331.0 | 202.5 | 11.51× faster |
| integer remainder | 1,024 elements, int64 | 7,956.9 | 690.8 | 11.52× faster |
| integer mod | 1,024 elements, int64 | 7,907.9 | 685.3 | 11.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 500.0 | 11.60× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,638.8 | 226.8 | 11.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,613.5 | 222.8 | 11.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.2 | 1,264.1 | 11.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,288.5 | 1,211.0 | 11.80× faster |
| Output reuse: any | 8 × 3, float64 | 2,385.8 | 202.0 | 11.81× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,521.6 | 382.0 | 11.84× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,913.3 | 748.6 | 11.91× faster |
| integer floor divide | 1,024 elements, int64 | 8,518.8 | 714.5 | 11.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,374.4 | 1,201.6 | 11.96× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 4,088.6 | 339.3 | 12.05× faster |
| any | 1,024 elements | 2,965.0 | 244.0 | 12.15× faster |
| 3D vector distance | pre-existing rows | 2,108.7 | 172.8 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,200.0 | 1,400.0 | 12.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,385.2 | 680.0 | 12.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,300.0 | 1,400.0 | 12.36× faster |
| 2D vector distance | pre-existing rows | 2,133.8 | 172.0 | 12.41× faster |
| operator.floordiv | 1,024 elements | 7,960.7 | 641.2 | 12.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,450.5 | 600.0 | 12.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,400.0 | 1,400.0 | 12.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,780.9 | 4,725.1 | 12.44× faster |
| Arguments: unique options | 512 elements | 39,115.6 | 3,140.1 | 12.46× faster |
| unique: return index, return counts, return inverse | 512 elements | 39,175.6 | 3,140.0 | 12.48× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,265.1 | 420.0 | 12.54× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,370.1 | 746.0 | 12.56× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,268.6 | 337.0 | 12.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,461.0 | 5,000.1 | 12.69× faster |
| Output reuse: take | 8 × 3, float64 | 2,019.3 | 158.0 | 12.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,580.9 | 4,570.0 | 12.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 63,530.9 | 4,955.1 | 12.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,486.0 | 5,100.1 | 12.84× faster |
| Output reuse: clip | 8 × 3, float64 | 2,405.5 | 187.3 | 12.84× faster |
| unravel index | 1,024 elements | 15,147.0 | 1,170.5 | 12.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,671.1 | 5,070.1 | 12.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,291.0 | 5,090.1 | 13.02× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,960.1 | 380.0 | 13.05× faster |
| distance | 3 elements | 2,313.0 | 177.1 | 13.06× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,210.6 | 245.8 | 13.06× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,831.2 | 216.1 | 13.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,619.3 | 123.5 | 13.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 67,896.0 | 5,060.1 | 13.42× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,676.3 | 272.8 | 13.48× faster |
| isclose | 1,024 elements | 23,626.9 | 1,752.5 | 13.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,223.3 | 311.3 | 13.57× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 1,900.0 | 13.68× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,900.0 | 1,800.0 | 13.83× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 11,279.2 | 815.3 | 13.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,250.5 | 1,100.0 | 13.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,250.5 | 1,100.0 | 13.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,950.0 | 1,050.0 | 14.24× faster |
| Output reuse: any | 512 × 3, float64 | 7,935.9 | 557.3 | 14.24× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,700.5 | 2,000.0 | 14.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 500.0 | 14.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,200.5 | 500.0 | 14.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.5 | 2,100.0 | 14.52× faster |
| all | 3 elements | 2,335.8 | 160.5 | 14.55× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,508.5 | 239.0 | 14.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,478.6 | 234.5 | 14.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,350.5 | 1,100.0 | 14.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,745.8 | 252.0 | 14.86× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 3,015.3 | 202.0 | 14.93× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 3,201.5 | 214.0 | 14.96× faster |
| mean | 3 elements | 3,343.6 | 220.3 | 15.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,701.0 | 1,100.0 | 15.18× faster |
| argwhere | 3 elements | 3,167.2 | 207.7 | 15.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,800.0 | 1,100.0 | 15.27× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,855.6 | 251.8 | 15.31× faster |
| normalize | 3 elements | 2,464.7 | 160.9 | 15.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,835.0 | 250.0 | 15.34× faster |
| nansum | 1,024 elements, finite/NaN | 8,397.9 | 543.5 | 15.45× faster |
| allclose | 1,024 elements | 24,582.9 | 1,581.5 | 15.54× faster |
| 2D vector normalization | pre-existing rows | 2,423.7 | 155.0 | 15.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,485.3 | 1,370.0 | 15.68× faster |
| roll | 1,024 elements | 9,835.4 | 623.3 | 15.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.1 | 240.6 | 15.79× faster |
| 3D vector normalization | pre-existing rows | 2,521.0 | 158.3 | 15.93× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,431.3 | 151.5 | 16.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,898.1 | 241.8 | 16.12× faster |
| tile | 3 elements | 3,731.6 | 227.0 | 16.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,500.5 | 1,000.0 | 16.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,731.8 | 1,056.3 | 16.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.5 | 800.0 | 17.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,710.4 | 1,650.1 | 17.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,525.1 | 260.0 | 17.40× faster |
| Array protocol: contains | 3 int64 elements | 1,690.7 | 96.8 | 17.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,381.3 | 2,021.0 | 17.51× faster |
| unique: axis=0, return counts | 512 × 2 | 237,698.7 | 13,535.3 | 17.56× faster |
| linspace | 3 elements | 5,689.1 | 316.8 | 17.96× faster |
| sum | 16,384 values, packed bool | 10,476.4 | 582.8 | 17.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 29,350.4 | 1,610.0 | 18.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 29,340.5 | 1,600.1 | 18.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,100.1 | 1,200.0 | 18.42× faster |
| nanmax | 3 elements, finite/NaN | 3,369.6 | 180.8 | 18.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,401.0 | 1,200.0 | 18.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,022.3 | 161.3 | 18.74× faster |
| unique: axis=0, return index | 512 × 2 | 249,278.8 | 13,280.2 | 18.77× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 216,420.0 | 11,364.4 | 19.04× faster |
| nanmin | 3 elements, finite/NaN | 3,485.3 | 182.8 | 19.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 30,380.4 | 1,590.0 | 19.11× faster |
| roll | 3 elements | 8,839.1 | 460.5 | 19.19× faster |
| random.randint | 3 elements | 7,128.6 | 369.0 | 19.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 355,925.4 | 18,350.3 | 19.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 276,209.3 | 13,755.2 | 20.08× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,741.6 | 285.8 | 20.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,150.5 | 700.0 | 20.21× faster |
| in-place mod | 1,024 elements | 8,100.0 | 400.0 | 20.25× faster |
| sum | 128 values, packed bool | 2,848.0 | 140.5 | 20.27× faster |
| Arguments: var correction | 8 × 3, float64 | 11,617.2 | 565.0 | 20.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,400.5 | 700.0 | 20.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,550.5 | 700.0 | 20.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,690.4 | 553.5 | 21.12× faster |
| Output reuse: mean | 8 × 3, float64 | 4,885.3 | 229.8 | 21.26× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,930.8 | 274.0 | 21.65× faster |
| Output reuse: std | 8 × 3, float64 | 12,043.4 | 552.0 | 21.82× faster |
| unique | 1,024 elements | 13,130.2 | 600.1 | 21.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,766.0 | 2,860.1 | 22.30× faster |
| unique: return counts | 8 elements | 13,400.3 | 600.0 | 22.33× faster |
| Output reuse: var | 8 × 3, float64 | 11,400.2 | 509.8 | 22.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,301.0 | 2,830.1 | 22.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,960.9 | 2,770.0 | 22.37× faster |
| Arguments: unique equal nan | 8 elements | 11,809.2 | 523.3 | 22.57× faster |
| allclose | 16 × 16, strided float64, broadcast column | 27,578.4 | 1,202.0 | 22.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,776.0 | 2,810.1 | 23.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,206.2 | 528.0 | 23.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,325.3 | 860.0 | 23.63× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,904.2 | 503.5 | 23.64× faster |
| Arguments: std correction | 8 × 3, float64 | 12,201.4 | 510.3 | 23.91× faster |
| isclose | 16 × 16, strided int64, broadcast column | 26,288.6 | 1,061.0 | 24.78× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,711.1 | 266.5 | 25.18× faster |
| Arguments: unique options | 8 elements | 22,446.1 | 891.3 | 25.18× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,200.5 | 600.0 | 25.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,400.0 | 600.0 | 25.67× faster |
| isclose | 16 × 16, strided float64, broadcast column | 24,616.6 | 944.8 | 26.05× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,034.3 | 231.0 | 26.12× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,949.0 | 1,249.0 | 26.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,576.5 | 502.5 | 27.02× faster |
| unique: return index, return counts, return inverse | 8 elements | 25,420.4 | 940.1 | 27.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,460.9 | 2,110.0 | 27.71× faster |
| nansum | 3 elements, finite/NaN | 4,840.6 | 173.0 | 27.98× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,150.5 | 600.0 | 28.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,465.9 | 2,030.0 | 28.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,350.5 | 600.0 | 28.92× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,655.8 | 1,880.0 | 29.60× faster |
| unique | 3 elements | 9,600.0 | 308.0 | 31.17× faster |
| isclose | 3 elements | 16,823.5 | 521.5 | 32.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,780.9 | 1,760.0 | 34.53× faster |
| unique: return counts | 512 elements | 17,285.3 | 500.0 | 34.57× faster |
| std | 3 elements | 12,041.9 | 239.5 | 50.28× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 151,474.6 | 2,794.8 | 54.20× faster |
| allclose | 3 elements | 19,404.5 | 350.0 | 55.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,780.6 | 981.0 | 55.84× faster |
| var | 3 elements | 11,194.2 | 186.3 | 60.09× faster |
| unique: axis=0, return index | 8 × 2 | 51,745.7 | 810.0 | 63.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,041.0 | 920.1 | 70.69× faster |
| unique: axis=0, return counts | 8 × 2 | 52,510.8 | 740.0 | 70.96× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 29,472.4 | 250.0 | 117.89× faster |
| 3D vector cross product | pre-existing rows | 21,785.3 | 163.3 | 133.41× faster |
| cross | 3 elements | 23,129.3 | 166.8 | 138.66× faster |
| Array protocol: repr | 3 int64 elements | 34,870.5 | 170.2 | 204.88× faster |
| coplanar | 4 points | 29,014.2 | 77.0 | 376.81× faster |
| coplanar | 1,024 points | 1,390,500.6 | 1,844.0 | 754.07× faster |
| get vector math | Python setting | — | 85.9 | — |
| set vector math | Python setting | — | 90.8 | — |
| vector math | Python setting | — | 1,899.4 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
