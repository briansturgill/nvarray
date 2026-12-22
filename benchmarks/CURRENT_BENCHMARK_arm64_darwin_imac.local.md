# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-22 03:13 MST on **imac.local**

Transcendental math: **scalar default**

**5881 benchmark measurements** · **2939 NumPy comparisons**

nvarray faster than NumPy: **2925/2939**
Output reuse at or above 2.0× NumPy: **729/854**
Median nvarray vs NumPy: **3.56× faster** · Average nvarray vs NumPy: **5.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 6,295.1 | 24,647.1 | 3.92× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,749.8 | 2,959.7 | 1.69× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,143.6 | 9,879.4 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 683.3 | 734.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.5 | 62.9 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.0 | 63.2 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 693.5 | 713.9 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 7,675.6 | 7,800.9 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,677.3 | 7,802.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 59.6 | 60.1 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.6 | 59.9 | 1.01× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 418.0 | 419.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.0 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,249.9 | 13,249.9 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | 1.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,437.5 | 15,376.5 | 1.00× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,965.1 | 9,887.6 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,874.9 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,910.0 | 27,573.1 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 11,708.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 13,187.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,125.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,622.9 | 10,465.7 | 1.02× faster |
| arctan2 | 1,024 elements | 6,845.2 | 6,740.8 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,703.6 | 6,600.4 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,916.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 212.3 | 208.5 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,058.5 | 11,799.7 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,613.1 | 6,469.4 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,934.4 | 9,701.0 | 1.02× faster |
| arcsinh | 1,024 elements | 7,278.7 | 7,104.2 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,166.0 | 9,917.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,685.0 | 9,421.8 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,169.1 | 6,001.1 | 1.03× faster |
| arcsin | 1,024 elements | 4,532.1 | 4,408.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 13,083.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,749.9 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,895.8 | 7,621.5 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,424.5 | 5,232.7 | 1.04× faster |
| log1p | 1,024 elements | 4,591.3 | 4,428.3 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 12,292.1 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 9,208.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,374.9 | 9,958.1 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,958.1 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,669.6 | 9,273.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,759.9 | 5,498.1 | 1.05× faster |
| arccos | 1,024 elements | 4,173.5 | 3,981.8 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,013.8 | 7,616.0 | 1.05× faster |
| tan | 1,024 elements | 3,561.2 | 3,379.9 | 1.05× faster |
| Array method: reshape | 1,024 elements | 143.5 | 136.0 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,577.3 | 6,231.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 7,208.5 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 200.9 | 189.0 | 1.06× faster |
| sinh | 1,024 elements | 3,504.9 | 3,286.9 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 8,584.0 | 1.07× faster |
| arctan | 1,024 elements | 3,991.4 | 3,723.8 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,918.6 | 3,654.0 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,479.5 | 8,812.5 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,147.6 | 4,780.3 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,816.2 | 6,314.0 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,700.5 | 4,333.7 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,657.1 | 4,290.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,654.2 | 4,269.4 | 1.09× faster |
| exp | 1,024 elements | 2,759.4 | 2,527.2 | 1.09× faster |
| log10 | 1,024 elements | 3,583.4 | 3,279.9 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,437.5 | 6,792.0 | 1.10× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,092.4 | 995.3 | 1.10× faster |
| log2 | 1,024 elements | 3,310.0 | 3,008.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,499.9 | 1.10× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,087.2 | 985.6 | 1.10× faster |
| log | 1,024 elements | 3,257.8 | 2,952.6 | 1.10× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,385.8 | 1,253.7 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,477.4 | 4,046.3 | 1.11× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,096.6 | 989.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,920.4 | 10,753.8 | 1.11× faster |
| Array method: tolist | 3 elements | 110.4 | 99.5 | 1.11× faster |
| expm1 | 1,024 elements | 3,242.6 | 2,920.2 | 1.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,812.5 | 8,833.0 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,092.6 | 980.6 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,081.6 | 969.7 | 1.12× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,685.4 | 2,403.7 | 1.12× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 929.6 | 831.8 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,078.8 | 965.1 | 1.12× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,253.3 | 5,564.8 | 1.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,983.4 | 1,764.6 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,720.1 | 3,307.1 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 937.5 | 833.1 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,977.1 | 1,748.7 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,725.5 | 45,747.6 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,685.5 | 58,868.4 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,568.1 | 3,146.6 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,532.0 | 51,237.9 | 1.14× faster |
| sin | 1,024 elements | 2,770.7 | 2,417.2 | 1.15× faster |
| Array method: transpose | 1,024 elements | 150.9 | 131.7 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,826.5 | 2,459.2 | 1.15× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,726.3 | 5,829.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,521.0 | 1.16× faster |
| Array method: transpose | 3 elements | 156.6 | 135.3 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,766.7 | 1,525.0 | 1.16× faster |
| cos | 1,024 elements | 2,850.0 | 2,459.0 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.1 | 500.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,412.4 | 37,982.6 | 1.17× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,078.7 | 16,143.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,045.8 | 12,603.4 | 1.19× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 190.4 | 159.4 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,457.9 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.5 | 1,034.7 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,721.7 | 3,071.6 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,100.7 | 89,089.5 | 1.21× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,253.4 | 88,732.3 | 1.22× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,822.9 | 2,310.4 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 99.9 | 81.5 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 101.1 | 81.7 | 1.24× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,250.0 | 16,331.3 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,859.4 | 11,135.6 | 1.24× faster |
| Array method: reshape | 3 elements | 144.1 | 114.8 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,015.4 | 11,085.3 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 459.0 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 91.7 | 1.27× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 370.8 | 291.6 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,571.1 | 2,806.5 | 1.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,567.0 | 2,799.7 | 1.27× faster |
| Arguments: array copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.7 | 134.1 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 712.6 | 550.1 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.5 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.6 | 416.1 | 1.30× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,130.0 | 115,408.9 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 130.4 | 99.5 | 1.31× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 382.4 | 291.0 | 1.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,728.3 | 115,372.6 | 1.32× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 385.3 | 292.4 | 1.32× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,579.7 | 4,233.5 | 1.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,376.6 | 114,681.2 | 1.32× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,584.7 | 1,197.7 | 1.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,900.3 | 114,684.5 | 1.32× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 368.0 | 277.2 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.1 | 80.2 | 1.35× faster |
| arange: integer step | 576 elements | 408.6 | 301.6 | 1.36× faster |
| zeros | 1,024 elements | 234.6 | 173.0 | 1.36× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 332.9 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,473.9 | 1,063.0 | 1.39× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,850.6 | 4,206.0 | 1.39× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 383.3 | 275.1 | 1.39× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,804.3 | 7,749.3 | 1.39× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,298.0 | 5,928.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 833.1 | 1.40× faster |
| float64 | scalar 3 | 86.7 | 61.9 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,311.4 | 5,931.1 | 1.40× faster |
| float64 | scalar 1,024 | 86.8 | 61.9 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,309.0 | 5,917.6 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 299.8 | 211.7 | 1.42× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,374.3 | 5,910.8 | 1.42× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,364.9 | 5,898.3 | 1.42× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 366.7 | 258.3 | 1.42× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,973.6 | 7,721.4 | 1.42× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,919.6 | 4,145.4 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,938.3 | 4,158.0 | 1.43× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,861.0 | 105,972.5 | 1.43× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,082.9 | 4,210.5 | 1.44× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,990.1 | 4,127.5 | 1.45× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,519.8 | 5,837.2 | 1.46× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,092.8 | 4,172.4 | 1.46× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,084.4 | 4,161.6 | 1.46× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,551.8 | 2,424.9 | 1.46× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,652.6 | 5,906.7 | 1.46× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,101.2 | 4,163.3 | 1.47× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 301.4 | 205.2 | 1.47× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,673.0 | 5,888.9 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 277.9 | 188.4 | 1.47× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 330.0 | 223.4 | 1.48× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,499.5 | 1,692.3 | 1.48× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,779.8 | 5,918.6 | 1.48× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,745.7 | 5,888.9 | 1.49× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,045.0 | 102,100.4 | 1.49× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,104.2 | 4,094.6 | 1.49× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,794.2 | 5,871.9 | 1.50× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,694.3 | 5,788.9 | 1.50× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,853.2 | 5,884.1 | 1.50× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,836.1 | 5,872.0 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,862.3 | 5,872.5 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,861.0 | 5,867.7 | 1.51× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,794.6 | 5,820.2 | 1.51× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,418.3 | 4,247.3 | 1.51× faster |
| nvarray | 1,024 elements | 238.8 | 157.9 | 1.51× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 325.5 | 215.2 | 1.51× faster |
| sqrt | 1,024 elements | 594.4 | 392.9 | 1.51× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,440.5 | 4,247.6 | 1.52× faster |
| Arguments: empty dtype | 8 × 3, int64 | 186.5 | 122.9 | 1.52× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 287.3 | 188.6 | 1.52× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,448.1 | 4,213.5 | 1.53× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,461.2 | 4,220.5 | 1.53× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 334.2 | 217.7 | 1.53× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,596.8 | 1,688.2 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.1 | 541.0 | 1.54× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,486.9 | 6,155.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,664.2 | 1,076.3 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,644.7 | 1,062.5 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 281.7 | 179.8 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 197.6 | 125.8 | 1.57× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 329.9 | 210.0 | 1.57× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,522.7 | 965.2 | 1.58× faster |
| sqrt out **Below 2.0×** | 512 elements | 420.8 | 266.7 | 1.58× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 218.1 | 138.1 | 1.58× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,225.0 | 3,298.2 | 1.58× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 286.7 | 180.8 | 1.59× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 272.2 | 171.7 | 1.59× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 258.9 | 162.0 | 1.60× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 319.5 | 199.9 | 1.60× faster |
| iterable | 1,024 elements | 93.2 | 58.2 | 1.60× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,641.9 | 7,880.2 | 1.60× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 278.9 | 173.7 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| iterable | 3 elements | 94.0 | 58.1 | 1.62× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 271.3 | 167.2 | 1.62× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 233.4 | 143.7 | 1.62× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 316.9 | 195.0 | 1.63× faster |
| maximum | 1,024 elements | 497.7 | 306.2 | 1.63× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 270.7 | 166.5 | 1.63× faster |
| empty | 1,024 elements | 142.2 | 86.5 | 1.64× faster |
| minimum | 1,024 elements | 498.1 | 301.2 | 1.65× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,197.4 | 6,740.5 | 1.66× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 632,911.2 | 379,426.5 | 1.67× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,585.6 | 1,543.3 | 1.68× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,588.6 | 1,544.1 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 632,589.8 | 377,048.5 | 1.68× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,396.8 | 832.3 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 632,658.6 | 376,970.5 | 1.68× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,314.2 | 1,972.6 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 632,717.2 | 376,181.4 | 1.68× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.6 | 458.0 | 1.68× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,704.2 | 1,012.5 | 1.68× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,313.7 | 1,962.9 | 1.69× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,705.2 | 16,352.9 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 416.5 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,330.7 | 778.4 | 1.71× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 283.1 | 164.8 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.4 | 168.0 | 1.72× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,438.8 | 3,156.1 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,545.3 | 5,533.6 | 1.72× faster |
| empty | 3 elements | 117.9 | 68.3 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,521.8 | 5,510.9 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 791.5 | 458.0 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,544.4 | 5,522.2 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,532.8 | 5,509.2 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,479.8 | 1,432.3 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.1 | 166.9 | 1.73× faster |
| Array method: copy | 1,024 elements | 335.3 | 192.9 | 1.74× faster |
| frombuffer.writable | 3 elements | 146.1 | 83.9 | 1.74× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,496.5 | 3,151.2 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 983.6 | 562.6 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,797.9 | 112,734.4 | 1.75× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,641.8 | 112,593.3 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,743.4 | 112,541.3 | 1.76× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,037.1 | 112,706.9 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 148.0 | 83.8 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,765.5 | 4,944.0 | 1.77× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 294.2 | 165.8 | 1.77× faster |
| Arguments: empty dtype | 512 × 3, int64 | 229.2 | 129.2 | 1.77× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 392.5 | 220.1 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 584.1 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,292.6 | 1,839.4 | 1.79× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,707.5 | 7,079.3 | 1.80× faster |
| nvarray | 3 elements | 124.2 | 69.2 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| sin out **Below 2.0×** | 8 elements | 262.5 | 145.9 | 1.80× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 532.8 | 295.0 | 1.81× faster |
| mean: empty rows | 576 elements | 3,485.9 | 1,927.3 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 393.3 | 216.8 | 1.81× faster |
| zeros | 3 elements | 124.3 | 68.5 | 1.82× faster |
| bitwise or | 1,024 elements | 448.0 | 246.6 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,295.9 | 1,808.1 | 1.82× faster |
| concatenate | 1,024 elements | 694.7 | 380.6 | 1.83× faster |
| bitwise xor | 1,024 elements | 450.4 | 246.7 | 1.83× faster |
| bitwise and | 1,024 elements | 450.2 | 246.6 | 1.83× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,493.1 | 1,365.1 | 1.83× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,497.2 | 1,365.1 | 1.83× faster |
| Array method: flatten | 1,024 elements | 354.3 | 193.4 | 1.83× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 385.1 | 209.2 | 1.84× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 392.8 | 212.9 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.6 | 156.5 | 1.85× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,297.3 | 1,238.3 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,166.9 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 394.7 | 212.6 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.4 | 157.3 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,041.3 | 1,094.6 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.4 | 156.4 | 1.87× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 395.3 | 210.1 | 1.88× faster |
| arange: bool | 1 elements | 193.6 | 102.9 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,032.2 | 4,784.8 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,030.8 | 4,784.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,124.9 | 1,125.0 | 1.89× faster |
| arcsinh | 3 elements | 258.5 | 136.7 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,925.8 | 32,154.1 | 1.89× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 300.0 | 158.3 | 1.90× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 822.9 | 433.3 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.1 | 417.0 | 1.90× faster |
| arange: integer step float dtype | 576 elements | 488.2 | 256.9 | 1.90× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 587.5 | 308.4 | 1.90× faster |
| add | 1,024 elements | 455.7 | 238.9 | 1.91× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 392.2 | 205.5 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 462.3 | 241.9 | 1.91× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,731.8 | 51,464.8 | 1.92× faster |
| divide | 1,024 elements | 484.9 | 252.6 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.0 | 242.0 | 1.92× faster |
| true divide | 1,024 elements | 485.1 | 252.4 | 1.92× faster |
| operator.xor | 1,024 elements | 466.0 | 241.9 | 1.93× faster |
| right shift | 1,024 elements | 491.3 | 254.8 | 1.93× faster |
| arange: bool | 2 elements | 199.1 | 103.2 | 1.93× faster |
| ndim | 3 elements | 120.6 | 62.3 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 633.2 | 326.4 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 408.5 | 210.5 | 1.94× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,484.1 | 2,820.9 | 1.94× faster |
| subtract | 1,024 elements | 455.8 | 233.9 | 1.95× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 379.8 | 194.5 | 1.95× faster |
| size | 3 elements | 144.7 | 74.0 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.1 | 430.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,124.9 | 1,084.0 | 1.96× faster |
| size | 1,024 elements | 145.2 | 73.7 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,729.8 | 1,386.4 | 1.97× faster |
| left shift | 1,024 elements | 463.0 | 234.6 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 753.1 | 379.6 | 1.98× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.6 | 1,372.4 | 1.99× faster |
| operator.right shift | 1,024 elements | 502.7 | 252.9 | 1.99× faster |
| ndim | 1,024 elements | 120.6 | 60.6 | 1.99× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 772.6 | 388.2 | 1.99× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 772.5 | 387.7 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,084.1 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 241.7 | 120.9 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.1 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,726.9 | 1,362.6 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.1 | 365.1 | 2.00× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,790.1 | 1,392.9 | 2.00× faster |
| arcsin | 3 elements | 247.0 | 123.2 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,727.2 | 1,357.1 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,726.4 | 1,356.1 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,727.9 | 1,356.4 | 2.01× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,502.3 | 2,735.0 | 2.01× faster |
| Output reuse: sign | 512 × 3, float64 | 987.3 | 490.1 | 2.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,356.1 | 1,169.6 | 2.01× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 317.5 | 157.6 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 406.4 | 201.6 | 2.02× faster |
| frombuffer | 1,024 elements | 165.3 | 81.8 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 728.5 | 360.4 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 845.4 | 417.9 | 2.02× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,553.1 | 767.6 | 2.02× faster |
| Output reuse: cos | 8 × 3, float64 | 267.5 | 132.0 | 2.03× faster |
| sinh | 3 elements | 246.6 | 120.9 | 2.04× faster |
| operator.left shift | 1,024 elements | 475.1 | 232.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,591.3 | 778.6 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,175.0 | 2.04× faster |
| log1p | 3 elements | 246.4 | 120.5 | 2.04× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,333.7 | 1,141.6 | 2.04× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,447.8 | 1,196.7 | 2.05× faster |
| frombuffer | 3 elements | 166.9 | 81.6 | 2.05× faster |
| log10 | 3 elements | 245.0 | 119.7 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 278.6 | 135.8 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,058.4 | 1,490.8 | 2.05× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 850.6 | 413.9 | 2.06× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 362.6 | 176.4 | 2.06× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 318.3 | 154.8 | 2.06× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,101.7 | 73,470.6 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,579.8 | 767.9 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 289.8 | 140.6 | 2.06× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,505.9 | 2,667.4 | 2.06× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.4 | 130.8 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 866.7 | 419.0 | 2.07× faster |
| divmod | 1,024 elements | 5,253.2 | 2,538.2 | 2.07× faster |
| exp | 3 elements | 242.9 | 117.3 | 2.07× faster |
| integer absolute | 1,024 elements, int64 | 407.4 | 196.6 | 2.07× faster |
| Array method: copy | 3 elements | 169.7 | 81.9 | 2.07× faster |
| arange | 1,024 elements | 426.6 | 205.7 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,637.3 | 789.3 | 2.07× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,156.0 | 154,218.9 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 882.4 | 424.8 | 2.08× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,547.9 | 24,809.6 | 2.08× faster |
| Array method: flatten | 3 elements | 174.8 | 84.1 | 2.08× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 316.7 | 152.3 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,359.0 | 1,133.2 | 2.08× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,673.5 | 1,763.5 | 2.08× faster |
| arctan | 3 elements | 246.9 | 118.4 | 2.08× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 284.1 | 136.2 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 459.0 | 2.09× faster |
| log2 | 3 elements | 244.5 | 117.1 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,647.7 | 788.3 | 2.09× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,836.9 | 878.7 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 318.0 | 152.0 | 2.09× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,085.5 | 1,952.2 | 2.09× faster |
| Arguments: unravel index order | 8 coordinates, F order | 637.9 | 304.8 | 2.09× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,659.2 | 24,667.7 | 2.09× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,836.7 | 877.0 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 761.7 | 363.3 | 2.10× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,977.0 | 72,002.9 | 2.10× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 319.2 | 152.1 | 2.10× faster |
| invert | 1,024 elements | 404.8 | 192.8 | 2.10× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 493.5 | 234.8 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,367.5 | 1,125.8 | 2.10× faster |
| integer add | 1,024 elements, int64 | 449.0 | 213.4 | 2.10× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 324.4 | 154.0 | 2.11× faster |
| expm1 | 3 elements | 245.0 | 116.3 | 2.11× faster |
| multiply | 1,024 elements | 456.5 | 216.6 | 2.11× faster |
| bitwise invert | 1,024 elements | 405.9 | 192.4 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 574.4 | 272.1 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 574.9 | 272.0 | 2.11× faster |
| square | 1,024 elements | 419.7 | 198.5 | 2.11× faster |
| negative | 1,024 elements | 405.6 | 191.8 | 2.11× faster |
| log | 3 elements | 246.5 | 116.4 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| reshape | 1,024 elements | 415.0 | 195.6 | 2.12× faster |
| integer positive | 1,024 elements, int64 | 404.0 | 190.0 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 332.9 | 2.13× faster |
| arctan2 | 3 elements | 266.6 | 125.3 | 2.13× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,461.8 | 1,156.1 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 553.1 | 259.3 | 2.13× faster |
| trunc | 1,024 elements | 413.2 | 193.5 | 2.14× faster |
| integer subtract | 1,024 elements, int64 | 446.1 | 208.2 | 2.14× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,132.8 | 1,927.9 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,497.0 | 1,164.2 | 2.14× faster |
| isinf | 1,024 elements | 392.6 | 182.9 | 2.15× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 328.0 | 152.8 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 782.7 | 363.9 | 2.15× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,577.0 | 1,662.7 | 2.15× faster |
| integer abs | 1,024 elements, int64 | 407.5 | 189.1 | 2.16× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,157.7 | 1,928.8 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.1 | 2.16× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,746.1 | 11,007.2 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 726.6 | 336.6 | 2.16× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,460.7 | 70,010.1 | 2.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,368.3 | 1,094.7 | 2.16× faster |
| floor | 1,024 elements | 402.3 | 185.9 | 2.16× faster |
| abs | 1,024 elements | 410.0 | 189.0 | 2.17× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,249.2 | 45,295.8 | 2.17× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 360.2 | 166.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 551.9 | 254.4 | 2.17× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 323.5 | 149.1 | 2.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,134.3 | 1,904.7 | 2.17× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 249.3 | 114.8 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 723.9 | 333.2 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 685.1 | 315.1 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 671.6 | 308.6 | 2.18× faster |
| bitwise not | 1,024 elements | 410.9 | 188.8 | 2.18× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,503.5 | 7,119.2 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 552.1 | 253.4 | 2.18× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 278.8 | 127.9 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 478.1 | 219.4 | 2.18× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,479.7 | 1,137.1 | 2.18× faster |
| absolute | 1,024 elements | 408.5 | 187.3 | 2.18× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 324.2 | 148.4 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 922.7 | 421.5 | 2.19× faster |
| Array method: astype | 3 elements | 211.6 | 96.6 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 206.3 | 94.2 | 2.19× faster |
| empty like | 3 elements | 188.7 | 86.1 | 2.19× faster |
| ceil | 1,024 elements | 401.8 | 183.1 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,345.9 | 113,565.7 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 315.9 | 143.7 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,112.9 | 6,421.1 | 2.20× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,378.5 | 113,427.5 | 2.20× faster |
| isnan | 1,024 elements | 394.1 | 179.2 | 2.20× faster |
| rint | 1,024 elements | 406.7 | 184.9 | 2.20× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,710.3 | 1,685.8 | 2.20× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,465.2 | 1,118.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,333.1 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,095.8 | 950.0 | 2.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.7 | 101.8 | 2.21× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,158.0 | 1,883.2 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 795.6 | 360.0 | 2.21× faster |
| Column-major output: add | 16 × 8, float64, transposed | 364.7 | 165.0 | 2.21× faster |
| integer operator.power | 3 elements, int64 | 268.6 | 121.5 | 2.21× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,596.4 | 1,174.4 | 2.21× faster |
| arccos | 3 elements | 232.5 | 105.1 | 2.21× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,196.5 | 1,896.0 | 2.21× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 358.8 | 162.1 | 2.21× faster |
| fmax | 1,024 elements | 512.1 | 231.4 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.4 | 116.6 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 962.7 | 433.9 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 599.6 | 269.9 | 2.22× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,844.0 | 1,729.1 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 267.7 | 120.4 | 2.22× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 333.0 | 149.7 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 4,396.0 | 2.23× faster |
| fmin | 1,024 elements | 513.4 | 230.4 | 2.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,045.4 | 67,708.4 | 2.23× faster |
| concatenate | 3 elements | 395.0 | 177.0 | 2.23× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,716.4 | 1,665.0 | 2.23× faster |
| Array protocol: unpickle | 3 int64 elements | 1,873.1 | 838.8 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,771.0 | 4,375.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 582.5 | 260.7 | 2.23× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,715.0 | 1,662.6 | 2.23× faster |
| integer floor divide | 1,024 elements, int64 | 1,591.7 | 712.1 | 2.24× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,282.1 | 67,653.5 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,091.8 | 1,381.3 | 2.24× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,459.6 | 67,664.6 | 2.24× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,119.5 | 67,393.5 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 506.0 | 225.7 | 2.24× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,604.8 | 67,602.4 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.4 | 204.9 | 2.24× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 358.2 | 159.7 | 2.24× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,787.5 | 7,037.7 | 2.24× faster |
| Output reuse: isfinite | 512 × 3, float64 | 359.2 | 160.1 | 2.24× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.4 | 168.2 | 2.24× faster |
| random.rand | 1,024 elements | 3,777.2 | 1,683.5 | 2.24× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 359.0 | 159.9 | 2.24× faster |
| integer maximum | 1,024 elements, int64 | 507.1 | 225.9 | 2.24× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.8 | 159.8 | 2.25× faster |
| Column-major output: add | 16 × 8, int64, transposed | 359.3 | 160.0 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 465.3 | 207.2 | 2.25× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,102.0 | 15,170.1 | 2.25× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 358.6 | 159.5 | 2.25× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 345.1 | 153.3 | 2.25× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 193.7 | 2.25× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 359.0 | 159.4 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.0 | 4,208.5 | 2.25× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.4 | 160.0 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.6 | 328.6 | 2.25× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,677.1 | 6,950.4 | 2.26× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,054.5 | 1,796.9 | 2.26× faster |
| integer less | 1,024 elements, int64 | 433.0 | 191.8 | 2.26× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 365.4 | 161.9 | 2.26× faster |
| unravel index | 3 elements | 472.5 | 209.3 | 2.26× faster |
| cos | 3 elements | 235.2 | 104.2 | 2.26× faster |
| sin | 3 elements | 234.8 | 103.9 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,117.7 | 109,352.9 | 2.26× faster |
| shape | 3 elements | 134.7 | 59.6 | 2.26× faster |
| shape | 1,024 elements | 134.7 | 59.6 | 2.26× faster |
| integer equal | 1,024 elements, int64 | 434.3 | 192.0 | 2.26× faster |
| integer less equal | 1,024 elements, int64 | 434.1 | 191.9 | 2.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,271.7 | 109,215.9 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.6 | 4,167.0 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 363.0 | 160.2 | 2.27× faster |
| arange: float stop | 576 elements | 483.6 | 213.4 | 2.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,051.2 | 1,786.8 | 2.27× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 367.7 | 162.1 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 505.3 | 222.7 | 2.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,058.2 | 1,787.5 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 690.4 | 304.0 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 688.5 | 303.1 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 929.2 | 409.0 | 2.27× faster |
| Arguments: empty like shape | 512 × 3, float64 | 312.5 | 137.5 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 422.1 | 185.6 | 2.27× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 362.1 | 159.2 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,645.5 | 2,041.9 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 720.1 | 316.4 | 2.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,058.0 | 1,782.2 | 2.28× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,286.5 | 564.9 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 358.8 | 157.5 | 2.28× faster |
| integer greater | 1,024 elements, int64 | 436.9 | 191.8 | 2.28× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 704.0 | 309.0 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 227.5 | 99.8 | 2.28× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 367.4 | 160.9 | 2.28× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 366.5 | 160.5 | 2.28× faster |
| atleast 1d | 1,024 elements | 162.1 | 70.9 | 2.28× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 790.5 | 345.9 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,477.4 | 124,042.7 | 2.29× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,627.1 | 124,099.0 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 674.6 | 295.1 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 675.1 | 295.3 | 2.29× faster |
| tan | 3 elements | 234.7 | 102.6 | 2.29× faster |
| Arguments: array dtype | 512 × 3, int64 | 80,258.4 | 35,041.6 | 2.29× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 329.3 | 143.7 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 440.2 | 191.9 | 2.29× faster |
| copysign | 3 elements | 263.0 | 114.6 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,206.0 | 1,831.7 | 2.30× faster |
| integer operator.positive | 1,024 elements, int64 | 422.5 | 184.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 735.5 | 320.0 | 2.30× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 368.0 | 160.1 | 2.30× faster |
| fmin.different | 1,024 elements | 492.8 | 214.4 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,645.5 | 2,020.5 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,844.0 | 1,671.7 | 2.30× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,722.7 | 1,618.8 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,250.0 | 2.30× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 287.5 | 125.0 | 2.30× faster |
| where(condition): 2d | 8 × 2 | 431.3 | 187.5 | 2.30× faster |
| operator.floordiv | 1,024 elements | 1,627.2 | 707.4 | 2.30× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.4 | 180.1 | 2.30× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 542.8 | 235.8 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 966.6 | 419.9 | 2.30× faster |
| Column-major output: square | 16 × 8, float64, transposed | 335.6 | 145.4 | 2.31× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,856.1 | 1,670.2 | 2.31× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 370.1 | 160.2 | 2.31× faster |
| Arguments: full dtype | 512 × 3, int64 | 837.5 | 362.5 | 2.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,743.5 | 104,142.6 | 2.31× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,238.2 | 40,739.9 | 2.31× faster |
| signbit | 3 elements | 238.1 | 102.9 | 2.31× faster |
| isnan | 3 elements | 244.7 | 105.7 | 2.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,434.4 | 103,889.6 | 2.31× faster |
| Column-major output: less | 16 × 8, float64, transposed | 368.3 | 159.1 | 2.32× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,863.6 | 100,065.9 | 2.32× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,667.1 | 2,014.1 | 2.32× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,733.2 | 1,179.1 | 2.32× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 388.2 | 167.4 | 2.32× faster |
| Arguments: eye dtype | 512 × 3, int64 | 889.6 | 383.4 | 2.32× faster |
| isfinite | 3 elements | 245.4 | 105.7 | 2.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,314.3 | 40,614.0 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 612.3 | 263.7 | 2.32× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,910.2 | 99,823.4 | 2.32× faster |
| Array method: max | 1,024 elements | 466.6 | 200.8 | 2.32× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,740.6 | 104,017.8 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 263.7 | 2.33× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,564.3 | 4,971.8 | 2.33× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,034.2 | 2,163.4 | 2.33× faster |
| atleast 1d | 3 elements | 163.9 | 70.4 | 2.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,612.8 | 103,795.4 | 2.33× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,290.0 | 1,841.4 | 2.33× faster |
| integer divmod | 1,024 elements, int64 | 2,223.0 | 953.6 | 2.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,765.2 | 103,697.8 | 2.33× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,701.8 | 104,097.4 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 726.9 | 311.7 | 2.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,584.7 | 103,960.7 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.0 | 2.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 766.4 | 328.2 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 596.0 | 255.2 | 2.34× faster |
| isfinite | 1,024 elements | 379.7 | 162.5 | 2.34× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,558.3 | 4,946.0 | 2.34× faster |
| in-place power | 3 elements | 292.0 | 124.9 | 2.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 370.8 | 158.4 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 370.4 | 158.2 | 2.34× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,548.7 | 220,425.9 | 2.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 326.9 | 139.5 | 2.34× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 369.3 | 157.5 | 2.34× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,372.2 | 220,210.1 | 2.34× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,561.3 | 4,930.3 | 2.34× faster |
| Array method: min | 1,024 elements | 467.2 | 199.0 | 2.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 317.6 | 135.2 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,250.0 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 391.7 | 2.35× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,567.4 | 4,916.9 | 2.35× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 244,285.4 | 103,823.3 | 2.35× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,152.7 | 40,013.5 | 2.35× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 334.5 | 142.1 | 2.35× faster |
| integer operator.less | 1,024 elements, int64 | 447.4 | 190.0 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 447.8 | 190.2 | 2.35× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,210.5 | 39,993.7 | 2.36× faster |
| isinf | 3 elements | 244.9 | 104.0 | 2.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.8 | 190.1 | 2.36× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 402.1 | 170.6 | 2.36× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,862.3 | 218,887.2 | 2.36× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,663.6 | 4,947.4 | 2.36× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,574.2 | 4,909.0 | 2.36× faster |
| operator.divmod | 1,024 elements | 2,250.5 | 953.2 | 2.36× faster |
| signbit | 1,024 elements | 364.3 | 154.3 | 2.36× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,582.5 | 4,902.7 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 732.3 | 309.9 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 732.4 | 309.9 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 420.5 | 177.9 | 2.36× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,654.3 | 4,926.9 | 2.37× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,552.0 | 218,306.4 | 2.37× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,634.5 | 4,917.0 | 2.37× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,634.7 | 4,916.9 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 700.0 | 295.6 | 2.37× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 336.6 | 142.1 | 2.37× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,054.2 | 2,132.9 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.7 | 190.6 | 2.37× faster |
| Arguments: bincount weights | 8 elements | 335.9 | 141.7 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 634.8 | 267.6 | 2.37× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,627.4 | 4,898.7 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 966.8 | 406.9 | 2.38× faster |
| count nonzero | 16,384 values, packed bool | 756.1 | 318.2 | 2.38× faster |
| squared length | 16,384 values, packed bool | 755.5 | 317.9 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.0 | 327.3 | 2.38× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,639.9 | 4,895.8 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 452.2 | 189.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 534.7 | 224.6 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 482.4 | 202.6 | 2.38× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,007.8 | 2,100.8 | 2.38× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,008.8 | 2,100.7 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.7 | 243.5 | 2.38× faster |
| reshape | 3 elements | 418.4 | 175.4 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 587.4 | 246.1 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 336.1 | 140.7 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,096.3 | 9,240.6 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 598.0 | 250.0 | 2.39× faster |
| Arguments: interp period | 512 elements | 9,418.8 | 3,935.5 | 2.39× faster |
| arange: descending float | 576 elements | 529.2 | 220.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 480.5 | 200.4 | 2.40× faster |
| array | 3 elements | 222.2 | 92.7 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.3 | 237.8 | 2.40× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,658.2 | 1,942.2 | 2.40× faster |
| Arguments: fromiter count | 8 Python integers | 425.7 | 177.5 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.1 | 237.6 | 2.40× faster |
| arange: fractional step | 576 elements | 529.4 | 220.6 | 2.40× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,861.9 | 1,609.4 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 634.1 | 264.2 | 2.40× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,252.9 | 62,972.9 | 2.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,407.2 | 3,916.2 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 621.4 | 258.6 | 2.40× faster |
| copy | 1,024 elements | 447.4 | 186.1 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 719.4 | 299.1 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,189.5 | 910.4 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.4 | 190.0 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 743.0 | 308.6 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,631.6 | 62,950.3 | 2.41× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,587.2 | 5,222.3 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 779.0 | 322.6 | 2.41× faster |
| fromiter | 3 elements | 363.2 | 150.1 | 2.42× faster |
| pow | 3 elements | 271.8 | 112.3 | 2.42× faster |
| normalize | 1,024 elements | 1,460.7 | 603.4 | 2.42× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,712.1 | 1,533.2 | 2.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,937.9 | 800.3 | 2.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,298.2 | 1,774.5 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.9 | 322.3 | 2.42× faster |
| integer floor divide | 3 elements, int64 | 254.7 | 105.1 | 2.42× faster |
| power | 3 elements | 272.3 | 112.3 | 2.42× faster |
| integer mod | 3 elements, int64 | 253.4 | 104.5 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 723.1 | 298.2 | 2.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 478.9 | 197.4 | 2.43× faster |
| integer remainder | 3 elements, int64 | 253.7 | 104.6 | 2.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,596.1 | 1,892.7 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,428.8 | 125,092.5 | 2.43× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 404.1 | 165.9 | 2.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,709.1 | 1,522.1 | 2.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,705.4 | 1,520.0 | 2.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,724.6 | 1,526.3 | 2.44× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,371.6 | 125,096.6 | 2.44× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,429.9 | 125,099.5 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 242.5 | 99.2 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 731.6 | 299.2 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.9 | 233.9 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,139.8 | 9,031.8 | 2.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,968.6 | 95,369.1 | 2.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 364,402.2 | 148,343.0 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,055.7 | 6,534.8 | 2.46× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,727.5 | 148,018.9 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.0 | 271.0 | 2.46× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,587.1 | 1,866.2 | 2.46× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 365,631.4 | 148,736.4 | 2.46× faster |
| transpose | 1 × 3 | 242.6 | 98.6 | 2.46× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,814.3 | 125,134.5 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.7 | 271.0 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 728.5 | 295.9 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 611.0 | 248.0 | 2.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,193.8 | 95,479.9 | 2.46× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,261.9 | 2,947.6 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 729.7 | 296.1 | 2.46× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,131.5 | 6,544.8 | 2.46× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.2 | 103.4 | 2.47× faster |
| empty like | 1,024 elements | 212.4 | 86.0 | 2.47× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,896.2 | 21,423.4 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 360.2 | 145.8 | 2.47× faster |
| Array protocol: pickle | 3 int64 elements | 2,742.7 | 1,110.3 | 2.47× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,356.8 | 548.7 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 512.3 | 207.1 | 2.47× faster |
| count nonzero | 3 elements | 167.5 | 67.7 | 2.47× faster |
| where(condition): 1d | 512 elements | 1,083.4 | 437.5 | 2.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,006.2 | 406.3 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 360.7 | 145.5 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 590.7 | 238.3 | 2.48× faster |
| degrees | 3 elements | 228.4 | 92.0 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,540.9 | 1,426.7 | 2.48× faster |
| transpose | 16 × 64 | 244.6 | 98.5 | 2.48× faster |
| deg2rad | 3 elements | 227.8 | 91.7 | 2.49× faster |
| rad2deg | 3 elements | 228.7 | 92.0 | 2.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 363,942.3 | 146,292.8 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 524.5 | 210.7 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,441.6 | 579.2 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,051.9 | 1,224.9 | 2.49× faster |
| radians | 3 elements | 228.8 | 91.7 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 687.3 | 275.4 | 2.50× faster |
| copysign | 1,024 elements | 707.9 | 283.4 | 2.50× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,784.0 | 6,718.6 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,833.0 | 2.50× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,953.9 | 21,578.3 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 789.6 | 315.8 | 2.50× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,817.9 | 727.0 | 2.50× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,597.2 | 1,838.0 | 2.50× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,592.8 | 1,835.1 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 588.5 | 235.0 | 2.50× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,387.0 | 6,139.8 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 357.6 | 142.6 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 709.3 | 282.7 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 527.3 | 209.9 | 2.51× faster |
| square | 3 elements | 243.6 | 97.0 | 2.51× faster |
| operator.divmod | 3 elements | 621.1 | 247.1 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 619.9 | 246.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 740.2 | 294.3 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,004.2 | 796.2 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,937.5 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,937.5 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 791.7 | 314.0 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.1 | 248.7 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,354.6 | 4,500.0 | 2.52× faster |
| integer divmod | 3 elements, int64 | 596.4 | 236.2 | 2.52× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,108.9 | 835.2 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 792.2 | 313.5 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,374.9 | 4,500.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 698.6 | 276.0 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.6 | 227.9 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,086.3 | 1,216.6 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 523.5 | 206.4 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 576.8 | 227.2 | 2.54× faster |
| around.decimals | 1,024 elements | 1,971.5 | 775.9 | 2.54× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 399,404.2 | 157,198.5 | 2.54× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,827.9 | 719.4 | 2.54× faster |
| squared distance | 1,024 elements | 973.7 | 383.0 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 685.2 | 269.5 | 2.54× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 396.1 | 155.7 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 686.0 | 269.5 | 2.55× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,829.8 | 718.4 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,770.5 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.8 | 264.3 | 2.55× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 721.4 | 282.3 | 2.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,270.4 | 88,155.5 | 2.56× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,684.3 | 6,133.2 | 2.56× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,407.2 | 1,332.2 | 2.56× faster |
| 2D vector component-wise division | pre-existing rows | 263.9 | 103.2 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,997.9 | 781.1 | 2.56× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,033.9 | 6,657.2 | 2.56× faster |
| round.decimals | 1,024 elements | 1,995.0 | 779.5 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.5 | 263.5 | 2.56× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 252.0 | 98.4 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.5 | 231.4 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.0 | 4,458.9 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.4 | 264.3 | 2.56× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,536.0 | 87,952.9 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 590.3 | 230.1 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 751.6 | 293.0 | 2.57× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,096.2 | 6,663.0 | 2.57× faster |
| minimum | 3 elements | 260.4 | 101.5 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.2 | 262.7 | 2.57× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,023.0 | 118,433.1 | 2.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,727.5 | 3,788.4 | 2.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,727.7 | 3,787.1 | 2.57× faster |
| integer absolute | 3 elements, int64 | 229.0 | 89.1 | 2.57× faster |
| logical and | 3 elements | 262.5 | 102.2 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.5 | 4,458.0 | 2.57× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,107.5 | 819.9 | 2.57× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,961.9 | 118,242.2 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 589.8 | 229.3 | 2.57× faster |
| unravel index | 1,024 elements | 1,884.0 | 732.3 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.3 | 224.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.5 | 246.1 | 2.57× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,862.6 | 88,851.7 | 2.58× faster |
| isscalar | 1,024 elements | 471.5 | 182.9 | 2.58× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 489.6 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,822.2 | 706.6 | 2.58× faster |
| maximum | 3 elements | 260.5 | 100.9 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.3 | 229.8 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.9 | 224.6 | 2.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,644.9 | 88,153.0 | 2.58× faster |
| atleast 2d | 3 elements | 311.6 | 120.6 | 2.58× faster |
| Arguments: full like dtype | 512 × 3, int64 | 968.8 | 375.0 | 2.58× faster |
| arange: fractional step | 10,000 elements | 3,595.7 | 1,391.7 | 2.58× faster |
| arange: descending float | 10,000 elements | 3,596.4 | 1,391.9 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 579.6 | 224.3 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,099.8 | 1,198.9 | 2.59× faster |
| squared length | 128 values, packed bool | 154.1 | 59.6 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 702.8 | 271.8 | 2.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,677.7 | 88,033.8 | 2.59× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 579.6 | 224.1 | 2.59× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,848.1 | 1,101.0 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,156.0 | 117,558.5 | 2.59× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,761.7 | 87,994.1 | 2.59× faster |
| integer abs | 3 elements, int64 | 230.1 | 88.9 | 2.59× faster |
| bitwise not | 3 elements | 234.4 | 90.6 | 2.59× faster |
| hypot | 3 elements | 257.9 | 99.6 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.5 | 275.7 | 2.59× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 230,340.4 | 88,841.5 | 2.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.9 | 132.2 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 220.7 | 2.59× faster |
| isscalar | 3 elements | 471.9 | 181.8 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 222.3 | 2.60× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 304,470.6 | 117,226.1 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 220.7 | 2.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,190.1 | 88,124.9 | 2.60× faster |
| invert | 3 elements | 234.9 | 90.3 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.2 | 221.0 | 2.60× faster |
| bitwise invert | 3 elements | 234.9 | 90.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 527.7 | 202.7 | 2.60× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,827,555.5 | 37,556,173.6 | 2.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,312.5 | 5,875.0 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.2 | 219.9 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.1 | 219.7 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.1 | 222.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 529.4 | 202.9 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 223.0 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.8 | 220.5 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,101.7 | 803.7 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,770.5 | 4,500.0 | 2.62× faster |
| rint | 3 elements | 237.1 | 90.6 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 683.1 | 261.1 | 2.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,339.6 | 5,862.5 | 2.62× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 245.5 | 93.8 | 2.62× faster |
| linalg.norm | 1,024 elements | 815.0 | 311.2 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 694.0 | 265.0 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.5 | 241.2 | 2.62× faster |
| sign | 3 elements | 235.0 | 89.6 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 572.6 | 218.3 | 2.62× faster |
| sign | 1,024 elements | 978.8 | 373.2 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 682.1 | 259.9 | 2.62× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 654.0 | 249.2 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 579.3 | 220.7 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.5 | 4,458.5 | 2.63× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 253.3 | 96.5 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 570.3 | 217.1 | 2.63× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 666,525.1 | 253,636.5 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 792.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,084.1 | 792.0 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 593.9 | 225.6 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,602.1 | 5,925.0 | 2.63× faster |
| atleast 2d | 1,024 elements | 316.9 | 120.2 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 574.9 | 217.9 | 2.64× faster |
| vstack | 1,024 elements | 1,483.1 | 562.1 | 2.64× faster |
| bincount | 3 elements | 245.3 | 92.9 | 2.64× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,135,277.8 | 10,275,201.3 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 702.8 | 266.1 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 707.7 | 267.6 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 4,437.5 | 2.65× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,440.4 | 3,939.1 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 702.8 | 265.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.5 | 3,416.5 | 2.65× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 705.4 | 265.8 | 2.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 205.3 | 77.3 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,854.0 | 4,458.0 | 2.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 391.6 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 629.6 | 236.3 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.0 | 232.6 | 2.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 810.5 | 303.7 | 2.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.9 | 86.5 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.6 | 235.0 | 2.67× faster |
| integer negative | 3 elements, int64 | 233.3 | 87.4 | 2.67× faster |
| integer remainder | 1,024 elements, int64 | 1,793.7 | 671.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,520.5 | 3,937.5 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 232.4 | 2.67× faster |
| fabs | 3 elements | 241.4 | 90.3 | 2.67× faster |
| result type | 3 elements | 135.3 | 50.6 | 2.67× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,662.0 | 621.7 | 2.67× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,330.5 | 6,107.7 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,084.0 | 3,395.5 | 2.68× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 284,880.3 | 106,469.1 | 2.68× faster |
| result type | 1,024 elements | 135.5 | 50.6 | 2.68× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 285,008.9 | 106,484.7 | 2.68× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.4 | 682.8 | 2.68× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,844.6 | 4,421.8 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,437.5 | 3,895.5 | 2.68× faster |
| arange | 3 elements | 260.2 | 97.1 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,094.7 | 1,153.6 | 2.68× faster |
| searchsorted | 1,024 elements | 8,133.9 | 3,031.6 | 2.68× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,863.1 | 4,420.9 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 398.6 | 148.5 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.6 | 233.7 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 706.2 | 262.9 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 746.9 | 277.7 | 2.69× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,332.3 | 35,036.0 | 2.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 286,884.7 | 106,525.7 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 715.5 | 265.5 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,657.1 | 614.7 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 750.7 | 278.3 | 2.70× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,532.5 | 7,241.9 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 895.5 | 2.70× faster |
| trunc | 3 elements | 243.1 | 90.0 | 2.70× faster |
| integer mod | 1,024 elements, int64 | 1,819.8 | 672.9 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 631.7 | 233.4 | 2.71× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,414.6 | 106,467.1 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,245.3 | 34,773.3 | 2.71× faster |
| sqrt | 3 elements | 226.1 | 83.4 | 2.71× faster |
| negative | 3 elements | 232.9 | 85.9 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 210.9 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,708.0 | 3,208.1 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.3 | 233.2 | 2.72× faster |
| Output reuse: mean | 512 × 3, float64 | 5,178.0 | 1,905.4 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,631.8 | 600.3 | 2.72× faster |
| flip | 3 elements | 268.2 | 98.6 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.0 | 249.7 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 730.6 | 268.6 | 2.72× faster |
| integer maximum | 3 elements, int64 | 254.3 | 93.5 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,729.5 | 3,208.0 | 2.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 711.5 | 261.2 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.1 | 217.3 | 2.73× faster |
| Output reuse: square | 8 × 3, float64 | 209.0 | 76.7 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 232.7 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,958.8 | 718.4 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.1 | 214.2 | 2.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,053.1 | 1,119.4 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 603.2 | 221.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 595.2 | 218.1 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.9 | 232.1 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 595.4 | 217.6 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 598.6 | 218.7 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 603.2 | 220.4 | 2.74× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,722.9 | 2,089.6 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,166.1 | 3,709.0 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,116.5 | 1,136.9 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,708.5 | 5,000.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 254.6 | 92.7 | 2.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,018.6 | 3,279.6 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 638.8 | 232.3 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 393.5 | 142.9 | 2.75× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 554.1 | 201.1 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 4,937.5 | 2.76× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 562.5 | 2.76× faster |
| diag | 32 elements | 905.2 | 328.3 | 2.76× faster |
| Arguments: eye dtype | 8 × 3, int64 | 704.0 | 255.2 | 2.76× faster |
| column stack | 3 elements | 1,079.2 | 391.1 | 2.76× faster |
| Arguments: astype dtype | 8 × 3, float64 | 236.3 | 85.6 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.4 | 210.3 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 3,667.0 | 2.76× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,801.8 | 3,187.4 | 2.76× faster |
| absolute | 3 elements | 231.6 | 83.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,008.9 | 727.2 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 669.8 | 242.3 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 209.8 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 234.1 | 84.7 | 2.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,064.6 | 3,278.0 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.8 | 209.6 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.7 | 210.0 | 2.77× faster |
| nonzero | 3 elements | 340.7 | 123.1 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.5 | 901.7 | 2.77× faster |
| abs | 3 elements | 232.7 | 84.0 | 2.77× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,702.3 | 1,335.8 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 754.1 | 271.8 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,893.6 | 1,403.4 | 2.77× faster |
| flip | 1,024 elements | 269.1 | 97.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 723.5 | 260.7 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 206.2 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 742.8 | 267.6 | 2.78× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 606.4 | 218.2 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 234.8 | 84.5 | 2.78× faster |
| diagonal | 1 × 3 | 403.1 | 144.8 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,852.8 | 665.2 | 2.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 530.3 | 190.3 | 2.79× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 730.3 | 262.0 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.9 | 231.1 | 2.79× faster |
| fmin | 3 elements | 274.2 | 98.2 | 2.79× faster |
| fmax | 3 elements | 273.3 | 97.9 | 2.79× faster |
| diagonal | 32 × 32 | 402.7 | 144.2 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,965.7 | 703.4 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,050.0 | 731.7 | 2.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,145.8 | 409.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.0 | 208.0 | 2.80× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 862.3 | 307.6 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 642.6 | 229.2 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.3 | 889.5 | 2.81× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 596.0 | 211.9 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.0 | 792.0 | 2.81× faster |
| Output reuse: floor | 8 × 3, float64 | 210.5 | 74.8 | 2.81× faster |
| ix | 1,024 elements | 1,293.3 | 459.4 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,502.3 | 888.3 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.3 | 887.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,509.4 | 888.3 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.5 | 245.1 | 2.83× faster |
| 3D vector component-wise division | pre-existing rows | 265.0 | 93.8 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,081.6 | 81,027.2 | 2.83× faster |
| Output reuse: abs | 8 × 3, float64 | 211.4 | 74.7 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.1 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,092.2 | 80,908.7 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 715.0 | 252.4 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,812.9 | 639.5 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 715.3 | 252.3 | 2.84× faster |
| Output reuse: rint | 8 × 3, float64 | 203.6 | 71.8 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,249.9 | 4,666.5 | 2.84× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 668.4 | 235.3 | 2.84× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,722.6 | 3,774.6 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 792.0 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.5 | 247.1 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,814.6 | 637.6 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.8 | 246.9 | 2.85× faster |
| squeeze | 1 × 3 | 198.1 | 69.6 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,292.1 | 4,666.5 | 2.85× faster |
| Output reuse: negative | 8 × 3, float64 | 211.8 | 74.3 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 270.9 | 95.0 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.6 | 220.1 | 2.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 210.5 | 73.6 | 2.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.9 | 219.6 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 236.7 | 2.86× faster |
| logical not | 3 elements | 234.0 | 81.7 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.2 | 149.7 | 2.87× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 595.1 | 207.6 | 2.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 895.8 | 312.5 | 2.87× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 592.5 | 206.6 | 2.87× faster |
| operator.floordiv | 3 elements | 271.8 | 94.7 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,761.7 | 961.6 | 2.87× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,567.3 | 2,982.9 | 2.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 593.5 | 206.6 | 2.87× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,040.2 | 3,493.2 | 2.87× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,043.7 | 3,491.1 | 2.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 597.5 | 207.6 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 753.7 | 261.9 | 2.88× faster |
| fliplr | 1,024 elements | 234.9 | 81.6 | 2.88× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,831.3 | 1,328.9 | 2.88× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,503.8 | 2,948.5 | 2.88× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,034.2 | 358.4 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,737.6 | 946.6 | 2.89× faster |
| Array method: astype | 1,024 elements | 647.9 | 224.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.7 | 82.5 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,605.5 | 899.9 | 2.90× faster |
| positive | 3 elements | 231.8 | 80.0 | 2.90× faster |
| Array method: sum | 1,024 elements | 570.8 | 196.8 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.1 | 238.6 | 2.90× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,041.7 | 358.8 | 2.90× faster |
| column stack | 1,024 elements | 1,868.4 | 643.4 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 691.6 | 238.1 | 2.90× faster |
| round.decimals | 3 elements | 1,447.8 | 498.1 | 2.91× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,523.6 | 2,931.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 714.0 | 245.3 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 740.6 | 254.2 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 743.0 | 255.0 | 2.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 729.5 | 249.9 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 718.9 | 246.1 | 2.92× faster |
| integer positive | 3 elements, int64 | 234.1 | 80.1 | 2.92× faster |
| around.decimals | 3 elements | 1,435.0 | 490.4 | 2.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 533.0 | 182.0 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,441.7 | 1,173.3 | 2.93× faster |
| fliplr | 3 elements | 235.3 | 80.2 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,008.3 | 684.4 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 231.6 | 2.93× faster |
| bool | scalar 1,024 | 167.5 | 57.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,208.5 | 750.1 | 2.94× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,000.8 | 1,698.3 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,606.3 | 884.6 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,610.7 | 886.1 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,610.2 | 885.4 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 791.0 | 2.95× faster |
| Output reuse: positive | 8 × 3, float64 | 215.3 | 72.9 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 230.1 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 230.1 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,301.6 | 779.3 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,617.5 | 886.1 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 721.7 | 244.1 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,168.3 | 733.3 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,045.2 | 2,720.1 | 2.96× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,114.1 | 714.5 | 2.96× faster |
| ix | 3 elements | 1,299.0 | 438.6 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 687.3 | 231.8 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,604.0 | 4,583.0 | 2.97× faster |
| bool | scalar 3 | 167.7 | 56.5 | 2.97× faster |
| logical and: int64 / float scalar first | 576 elements | 1,026.9 | 345.6 | 2.97× faster |
| logical and: int64 / float scalar | 576 elements | 1,024.6 | 344.6 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,284.8 | 768.1 | 2.97× faster |
| random.uniform | 1,024 elements | 5,120.3 | 1,720.9 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 763.2 | 256.3 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.3 | 229.2 | 2.98× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,991.4 | 1,674.0 | 2.98× faster |
| true divide | 3 elements | 250.9 | 84.1 | 2.98× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 624.4 | 209.4 | 2.98× faster |
| matmul | 1,024 elements | 656.5 | 220.1 | 2.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.0 | 3,042.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,688.0 | 4,584.0 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.5 | 231.8 | 2.99× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 605.9 | 202.7 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.0 | 232.4 | 2.99× faster |
| Output reuse: minimum | 512 × 3, float64 | 922.4 | 308.3 | 2.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 611.8 | 204.4 | 2.99× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,804.1 | 5,614.3 | 2.99× faster |
| Output reuse: maximum | 512 × 3, float64 | 922.4 | 308.0 | 2.99× faster |
| dot | 1,024 elements | 504.8 | 168.5 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,183.8 | 728.8 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.8 | 230.1 | 3.00× faster |
| divide | 3 elements | 250.9 | 83.7 | 3.00× faster |
| broadcast arrays | 1,024 elements | 748.3 | 249.6 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 727.7 | 242.5 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,868.9 | 5,619.2 | 3.00× faster |
| floor | 3 elements | 232.0 | 77.3 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,842.6 | 946.8 | 3.00× faster |
| logical xor | 3 elements | 259.4 | 86.4 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 624.9 | 208.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 692.4 | 230.5 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,270.5 | 4,416.4 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 658.4 | 218.8 | 3.01× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,520.5 | 1,833.5 | 3.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,042.0 | 3,000.0 | 3.01× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,002.4 | 1,659.6 | 3.01× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,669.6 | 3,204.9 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 460.6 | 152.7 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.3 | 152.5 | 3.02× faster |
| arange: float dtype | 576 elements | 476.8 | 157.8 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 792.0 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 240.9 | 79.5 | 3.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,395.5 | 790.9 | 3.03× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,314.1 | 1,423.5 | 3.03× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,599.5 | 2,836.8 | 3.03× faster |
| add | 3 elements | 259.0 | 85.4 | 3.03× faster |
| broadcast arrays | 3 elements | 745.7 | 245.7 | 3.03× faster |
| integer operator.negative | 3 elements, int64 | 244.5 | 80.5 | 3.03× faster |
| determinant | 32 × 32 | 4,833.0 | 1,592.3 | 3.04× faster |
| linalg.det | 32 × 32 | 4,830.8 | 1,589.9 | 3.04× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,981.7 | 1,638.4 | 3.04× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.4 | 70.6 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 729.4 | 239.1 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 792.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 750.1 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,808.3 | 918.6 | 3.06× faster |
| integer operator.invert | 3 elements, int64 | 245.8 | 80.4 | 3.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,808.9 | 918.6 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.0 | 640.6 | 3.06× faster |
| ceil | 3 elements | 232.1 | 75.8 | 3.06× faster |
| diag | 3 elements | 657.5 | 214.6 | 3.06× faster |
| logical or | 3 elements | 260.4 | 85.0 | 3.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,687.5 | 2,834.0 | 3.07× faster |
| subtract | 3 elements | 256.9 | 83.7 | 3.07× faster |
| frombuffer.offset | 3 elements | 326.3 | 106.4 | 3.07× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,987.3 | 4,885.4 | 3.07× faster |
| multiply | 3 elements | 257.9 | 84.1 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 2,833.0 | 3.07× faster |
| Output reuse: sign | 8 × 3, float64 | 219.1 | 71.3 | 3.07× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,843.7 | 922.9 | 3.08× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,780.8 | 577.9 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,212.2 | 717.4 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,213.4 | 717.8 | 3.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,115.7 | 683.3 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 792.1 | 3.10× faster |
| eye | 32 × 32 | 975.0 | 314.1 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,209.0 | 4,250.1 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,271.0 | 3,624.9 | 3.11× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,206.8 | 7,120.2 | 3.12× faster |
| diff | 1,024 elements | 1,360.3 | 435.6 | 3.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,457.9 | 3,667.0 | 3.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 228.2 | 73.0 | 3.13× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.5 | 566.3 | 3.13× faster |
| floor divide | 3 elements | 267.5 | 85.3 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,063.4 | 2,251.4 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,374.9 | 3,625.1 | 3.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 941.7 | 300.0 | 3.14× faster |
| integer power | 3 elements, int64 | 254.4 | 81.0 | 3.14× faster |
| integer pow | 3 elements, int64 | 254.4 | 81.0 | 3.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,890.9 | 1,874.7 | 3.14× faster |
| hstack | 1,024 elements | 1,127.5 | 358.8 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 751.6 | 238.8 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 723.3 | 229.7 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 726.2 | 230.5 | 3.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.6 | 563.3 | 3.15× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 325.0 | 3.15× faster |
| Output reuse: amax | 512 × 3, float64 | 6,569.4 | 2,082.3 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,396.0 | 3,604.5 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 332.4 | 105.1 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,479.5 | 1,416.0 | 3.16× faster |
| Arguments: ones dtype | 512 × 3, int64 | 831.2 | 262.5 | 3.17× faster |
| sort | 3 elements, non-monotonic | 530.6 | 167.5 | 3.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 295.8 | 3.17× faster |
| copy | 3 elements | 283.8 | 89.5 | 3.17× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.0 | 559.4 | 3.17× faster |
| inner | 1,024 elements | 616.5 | 194.3 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,499.9 | 1,417.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.1 | 4,207.9 | 3.18× faster |
| hypot | 1,024 elements | 2,276.7 | 715.9 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,396.0 | 4,208.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 916.1 | 3.18× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,461.6 | 1,401.0 | 3.18× faster |
| 2D vector unary plus | pre-existing rows | 242.1 | 76.0 | 3.19× faster |
| fmin.different | 3 elements | 253.7 | 79.6 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,686.2 | 842.5 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.9 | 209.0 | 3.19× faster |
| distance | 1,024 elements | 1,305.2 | 408.3 | 3.20× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,853.1 | 3,393.5 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.9 | 208.5 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,312.5 | 722.5 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 243.6 | 76.1 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,824.1 | 569.4 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 732.4 | 228.5 | 3.21× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 606.2 | 188.5 | 3.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,196.9 | 1,926.6 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 7,479.2 | 2,325.0 | 3.22× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,819.7 | 565.6 | 3.22× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 80.1 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,561.8 | 795.9 | 3.22× faster |
| integer less | 3 elements, int64 | 256.1 | 79.5 | 3.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,708.0 | 3.22× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,936.2 | 3,395.3 | 3.22× faster |
| integer add | 3 elements, int64 | 256.7 | 79.7 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,171.5 | 33,578.5 | 3.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 1,070.8 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,275.8 | 33,599.5 | 3.22× faster |
| integer operator.positive | 3 elements, int64 | 245.6 | 76.1 | 3.23× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,559.5 | 792.7 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.1 | 916.1 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 916.0 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,571.3 | 795.9 | 3.23× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,950.3 | 913.1 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.9 | 227.2 | 3.23× faster |
| integer less equal | 3 elements, int64 | 256.0 | 79.2 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 977.1 | 302.1 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 300.0 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,171.8 | 33,411.6 | 3.24× faster |
| bitwise xor | 3 elements | 255.5 | 78.8 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,749.9 | 3,625.1 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 3,625.1 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.2 | 828.8 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,225.2 | 33,363.9 | 3.24× faster |
| integer not equal | 3 elements, int64 | 255.7 | 78.8 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,688.0 | 827.8 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,690.1 | 828.5 | 3.25× faster |
| integer equal | 3 elements, int64 | 255.9 | 78.8 | 3.25× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,559.2 | 1,095.8 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,332.9 | 6,566.5 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.7 | 826.8 | 3.25× faster |
| bitwise and | 3 elements | 255.0 | 78.4 | 3.25× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,384.2 | 6,574.7 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.1 | 3,624.9 | 3.25× faster |
| array | 1,024 elements | 20,031.2 | 6,152.6 | 3.26× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,806.2 | 554.2 | 3.26× faster |
| positive | 1,024 elements | 633.4 | 194.2 | 3.26× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 603.0 | 184.8 | 3.26× faster |
| bitwise or | 3 elements | 256.0 | 78.4 | 3.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,708.0 | 3,583.5 | 3.27× faster |
| greater equal | 3 elements | 263.1 | 80.5 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 13,903.3 | 4,253.6 | 3.27× faster |
| integer greater | 3 elements, int64 | 256.3 | 78.4 | 3.27× faster |
| random.rand | 3 elements | 361.8 | 110.5 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,688.3 | 819.3 | 3.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 388.8 | 118.5 | 3.28× faster |
| 3D vector negation | pre-existing rows | 243.8 | 74.3 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,720.7 | 828.4 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,719.9 | 828.1 | 3.28× faster |
| squared length | 1,024 elements | 521.6 | 158.8 | 3.29× faster |
| less | 3 elements | 263.0 | 79.9 | 3.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 389.6 | 118.3 | 3.29× faster |
| logical and | 1,024 elements | 1,056.8 | 320.9 | 3.29× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,936.8 | 1,802.4 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 361.7 | 109.6 | 3.30× faster |
| 2D vector negation | pre-existing rows | 244.3 | 74.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 895.5 | 3.30× faster |
| integer multiply | 3 elements, int64 | 255.8 | 77.4 | 3.31× faster |
| equal | 3 elements | 262.7 | 79.3 | 3.31× faster |
| stack | 1,024 elements | 1,559.7 | 470.6 | 3.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,232.9 | 974.2 | 3.32× faster |
| Array method: max | 3 elements | 374.0 | 112.7 | 3.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,820.5 | 1,753.2 | 3.32× faster |
| not equal | 3 elements | 263.7 | 79.4 | 3.32× faster |
| less equal | 3 elements | 263.6 | 79.3 | 3.32× faster |
| Output reuse: round | 512 × 3, float64 | 755.4 | 227.0 | 3.33× faster |
| integer subtract | 3 elements, int64 | 253.6 | 76.2 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,658.2 | 81,015.6 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.1 | 333.4 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,518.4 | 80,919.3 | 3.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 591.5 | 177.6 | 3.33× faster |
| right shift | 3 elements | 254.0 | 76.2 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 385.4 | 115.6 | 3.34× faster |
| cumprod | 1,024 elements | 4,474.7 | 1,341.6 | 3.34× faster |
| greater | 3 elements | 263.4 | 78.9 | 3.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,451.9 | 1,331.7 | 3.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 957.1 | 286.1 | 3.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,848.4 | 1,746.7 | 3.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,373.5 | 1,604.0 | 3.35× faster |
| Output reuse: positive | 512 × 3, float64 | 748.6 | 223.3 | 3.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.6 | 295.8 | 3.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,181.1 | 650.1 | 3.36× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,772.1 | 527.7 | 3.36× faster |
| flatnonzero | 3 elements | 588.1 | 175.1 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,380.9 | 410.0 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,294.5 | 107,555.0 | 3.37× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,400.1 | 107,433.9 | 3.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,823.0 | 1,725.8 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,154.5 | 934.7 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,843.6 | 2,620.1 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,384.3 | 410.0 | 3.38× faster |
| eye | 2 × 2 | 680.0 | 201.0 | 3.38× faster |
| Output reuse: divide | 8 × 3, float64 | 347.1 | 102.6 | 3.38× faster |
| vecdot | 1,024 elements | 620.5 | 183.3 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,872.2 | 2,620.4 | 3.39× faster |
| remainder | 3 elements | 267.1 | 78.9 | 3.39× faster |
| count nonzero | 1,024 elements | 514.2 | 151.8 | 3.39× faster |
| left shift | 3 elements | 256.0 | 75.5 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 696.1 | 205.4 | 3.39× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,856.8 | 1,727.7 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,950.8 | 574.9 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,174.0 | 935.2 | 3.39× faster |
| mod | 3 elements | 269.0 | 79.3 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,910.0 | 2,617.5 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,914.9 | 2,617.8 | 3.41× faster |
| Output reuse: fmin | 8 × 3, float64 | 360.7 | 105.8 | 3.41× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 563.3 | 165.0 | 3.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,141.1 | 2,088.5 | 3.42× faster |
| 3D vector subtraction | pre-existing rows | 272.6 | 79.7 | 3.42× faster |
| rollaxis | 1 × 3 | 395.1 | 115.4 | 3.42× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,777.5 | 519.0 | 3.43× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.0 | 59.8 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,750.0 | 3.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.6 | 61.7 | 3.43× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,116.3 | 1,490.7 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,176.9 | 634.1 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 291.0 | 3.44× faster |
| 2D vector subtraction | pre-existing rows | 269.4 | 78.4 | 3.44× faster |
| vstack | 3 elements | 1,153.4 | 335.3 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,792.0 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.4 | 168.6 | 3.44× faster |
| Array method: min | 3 elements | 375.0 | 108.8 | 3.45× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 229.5 | 3.45× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.6 | 79.9 | 3.45× faster |
| greater equal | 1,024 elements | 668.1 | 193.8 | 3.45× faster |
| full | 1,024 elements | 648.7 | 188.0 | 3.45× faster |
| Array method: prod | 3 elements | 442.0 | 127.9 | 3.46× faster |
| logical not | 1,024 elements | 634.0 | 183.4 | 3.46× faster |
| operator.matmul | 1,024 elements | 667.8 | 193.1 | 3.46× faster |
| int64 | scalar 3 | 194.6 | 56.1 | 3.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,250.1 | 3.47× faster |
| rollaxis | 16 × 64 | 398.3 | 114.9 | 3.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 212.7 | 61.2 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 2,811.5 | 3.48× faster |
| greater | 1,024 elements | 668.1 | 192.1 | 3.48× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.3 | 215.1 | 3.48× faster |
| not equal | 1,024 elements | 668.4 | 192.1 | 3.48× faster |
| less | 1,024 elements | 667.6 | 191.8 | 3.48× faster |
| less equal | 1,024 elements | 668.5 | 192.1 | 3.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,697.9 | 487.6 | 3.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.4 | 60.9 | 3.49× faster |
| Arguments: full dtype | 8 × 3, int64 | 612.6 | 175.7 | 3.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,193.4 | 915.7 | 3.49× faster |
| equal | 1,024 elements | 669.1 | 191.8 | 3.49× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,771.2 | 507.8 | 3.49× faster |
| integer operator.less | 3 elements, int64 | 271.2 | 77.7 | 3.49× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 209.1 | 3.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,195.1 | 915.7 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 491.6 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,695.7 | 2,490.1 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,655.5 | 39,127.8 | 3.49× faster |
| 3D vector addition | pre-existing rows | 276.0 | 79.0 | 3.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 493.8 | 3.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.1 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,546.9 | 39,013.4 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 625.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 249.9 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 916.5 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,572.1 | 734.2 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,973.8 | 563.1 | 3.50× faster |
| diff | 3 elements | 1,145.7 | 326.7 | 3.51× faster |
| integer operator.less equal | 3 elements, int64 | 271.9 | 77.5 | 3.51× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,372.3 | 1,529.8 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,575.9 | 1,018.2 | 3.51× faster |
| intp | scalar 3 | 195.2 | 55.5 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,480.0 | 705.1 | 3.52× faster |
| integer operator.add | 3 elements, int64 | 269.3 | 76.5 | 3.52× faster |
| integer operator.equal | 3 elements, int64 | 271.1 | 77.0 | 3.52× faster |
| int64 | scalar 1,024 | 194.4 | 55.2 | 3.52× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.2 | 78.1 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,729.5 | 1,625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,624.9 | 3.53× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,131.3 | 320.8 | 3.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,375.0 | 3,790.9 | 3.53× faster |
| integer operator.not equal | 3 elements, int64 | 272.0 | 77.1 | 3.53× faster |
| integer operator.greater equal | 3 elements, int64 | 272.1 | 77.1 | 3.53× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,777.8 | 503.5 | 3.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| intp | scalar 1,024 | 195.8 | 55.3 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,729.5 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,729.5 | 3.54× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,926.4 | 1,108.6 | 3.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,437.5 | 3,792.0 | 3.54× faster |
| Array method: prod | 1,024 elements | 1,760.4 | 495.8 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 833.1 | 3.55× faster |
| 2D vector addition | pre-existing rows | 274.6 | 77.3 | 3.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,004.4 | 845.5 | 3.55× faster |
| integer operator.greater | 3 elements, int64 | 273.2 | 76.8 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,041.0 | 292.0 | 3.57× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,775.8 | 497.7 | 3.57× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,039.9 | 1,132.1 | 3.57× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,100.6 | 26,358.3 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,271.0 | 916.0 | 3.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,254.6 | 26,392.8 | 3.57× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,062.6 | 26,331.8 | 3.57× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,822.2 | 1,349.9 | 3.57× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,163.3 | 26,353.2 | 3.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,160.1 | 26,350.6 | 3.57× faster |
| Output reuse: invert | 8 × 3, int64 | 206.4 | 57.7 | 3.58× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,185.3 | 26,327.5 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,501.6 | 698.9 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,583.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,624.9 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,584.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 245.9 | 3.59× faster |
| Array protocol: iter | 3 int64 elements | 421.8 | 117.4 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,770.5 | 1,604.4 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.8 | 834.3 | 3.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.7 | 719.7 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,973.8 | 548.3 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 592.0 | 164.4 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,708.5 | 1,583.5 | 3.60× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,040.1 | 843.1 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.8 | 159.8 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.6 | 542.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 595.2 | 164.7 | 3.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,987.1 | 826.2 | 3.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.9 | 717.1 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.8 | 599.1 | 3.62× faster |
| operator.right shift | 3 elements | 269.7 | 74.4 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,561.7 | 705.7 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,850.0 | 6,554.1 | 3.64× faster |
| arange: float stop | 10,000 elements | 3,547.8 | 974.0 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 941.7 | 258.4 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.4 | 159.5 | 3.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,062.5 | 3,583.0 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,643.6 | 997.4 | 3.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.0 | 74.0 | 3.66× faster |
| full like | 1,024 elements | 756.8 | 206.7 | 3.66× faster |
| integer operator.subtract | 3 elements, int64 | 266.7 | 72.8 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,582.7 | 705.1 | 3.66× faster |
| trace | 32 × 32 | 695.9 | 189.9 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,417.0 | 1,750.0 | 3.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,910.4 | 6,518.7 | 3.67× faster |
| logical xor | 1,024 elements | 970.3 | 264.4 | 3.67× faster |
| Output reuse: add | 8 × 3, float64 | 355.9 | 97.0 | 3.67× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.9 | 74.1 | 3.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,449.5 | 394.8 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.0 | 589.8 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,437.0 | 1,479.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,667.1 | 1,542.0 | 3.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,168.0 | 589.8 | 3.68× faster |
| operator.xor | 3 elements | 273.7 | 74.5 | 3.68× faster |
| where | 1,024 elements | 1,049.5 | 285.1 | 3.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 583.3 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| operator.left shift | 3 elements | 272.0 | 73.7 | 3.69× faster |
| array equiv | 3 elements | 926.9 | 250.8 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.0 | 1,750.1 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.4 | 1,750.0 | 3.70× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.4 | 208.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,606.6 | 2,323.2 | 3.70× faster |
| integer operator.multiply | 3 elements, int64 | 273.5 | 73.8 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 792.0 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,640.6 | 2,325.4 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 583.0 | 3.72× faster |
| Array method: any | 3 elements | 729.6 | 196.3 | 3.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.6 | 595.9 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,365.1 | 1,173.1 | 3.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,209.0 | 3.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.9 | 56.4 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,542.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 792.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 792.0 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 935.1 | 250.2 | 3.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,706.7 | 723.0 | 3.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,706.9 | 723.0 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,827.1 | 487.5 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,491.7 | 6,533.3 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,560.5 | 2,814.5 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,605.0 | 694.2 | 3.75× faster |
| count nonzero | 128 values, packed bool | 155.2 | 41.3 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,416.0 | 1,437.5 | 3.77× faster |
| identity | 32 × 32 | 1,227.4 | 325.5 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,564.6 | 944.8 | 3.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.3 | 333.3 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.0 | 886.7 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,709.1 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.5 | 886.1 | 3.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,525.0 | 6,489.5 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.6 | 885.4 | 3.78× faster |
| array equal | 3 elements | 795.1 | 210.2 | 3.78× faster |
| ones | 1,024 elements | 698.9 | 184.7 | 3.78× faster |
| Arguments: identity dtype | 8 × 8, int64 | 987.4 | 260.9 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.0 | 884.1 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,889.5 | 7,354.0 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.9 | 883.6 | 3.79× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,364.8 | 1,940.8 | 3.79× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,733.5 | 3,354.7 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,473.0 | 1,441.7 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,472.9 | 1,441.7 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 681.6 | 179.5 | 3.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 833.1 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.4 | 212.5 | 3.80× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,974.2 | 3,934.2 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,395.5 | 1,417.0 | 3.81× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 445.4 | 116.9 | 3.81× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 562,285.6 | 147,479.3 | 3.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,154.1 | 564.6 | 3.82× faster |
| array equiv | 1,024 elements | 1,384.5 | 362.3 | 3.82× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 987.5 | 258.3 | 3.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 652.0 | 170.6 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.1 | 479.5 | 3.82× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,776.0 | 88,307.1 | 3.83× faster |
| Output reuse: multiply | 8 × 3, float64 | 354.7 | 92.7 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,765.6 | 721.8 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,134.4 | 88,430.3 | 3.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.7 | 872.4 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,135.4 | 6,550.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,723.0 | 1,229.2 | 3.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,340.7 | 869.1 | 3.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,342.3 | 869.1 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 562.5 | 3.85× faster |
| Arguments: take clip | 8 × 3, float64 | 707.5 | 183.3 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 659.8 | 170.9 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,584.1 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,062.5 | 792.0 | 3.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,281.3 | 6,537.5 | 3.87× faster |
| logical or | 1,024 elements | 1,055.5 | 272.4 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.3 | 863.3 | 3.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 354.8 | 91.5 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,667.0 | 2,490.9 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,666.2 | 2,490.6 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.8 | 862.3 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.6 | 944.5 | 3.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 449.9 | 115.8 | 3.88× faster |
| array equal | 1,024 elements | 1,251.4 | 322.1 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,839.2 | 729.2 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,166.1 | 1,583.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,881.7 | 739.6 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,456.3 | 6,518.8 | 3.91× faster |
| arange: float dtype | 10,000 elements | 3,545.2 | 907.3 | 3.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 352.7 | 90.2 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 805.9 | 206.0 | 3.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,374.3 | 351.2 | 3.91× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,094.5 | 1,557.4 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.1 | 1,479.5 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,562.5 | 3.92× faster |
| Array method: all | 1,024 elements | 1,060.9 | 270.4 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,291.0 | 583.9 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,589.6 | 6,520.9 | 3.92× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,910.9 | 3,033.4 | 3.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,437.5 | 875.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,437.5 | 875.0 | 3.93× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.9 | 462.5 | 3.94× faster |
| Output reuse: maximum | 8 × 3, float64 | 362.2 | 92.0 | 3.94× faster |
| Output reuse: minimum | 8 × 3, float64 | 362.2 | 92.0 | 3.94× faster |
| trace | 1 × 3 | 692.7 | 175.7 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,124.9 | 791.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.5 | 875.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,104.5 | 1,542.0 | 3.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,046.6 | 769.5 | 3.96× faster |
| interp.unordered | 3 elements | 523.1 | 132.1 | 3.96× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,530.8 | 62,218.2 | 3.96× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,240.5 | 13,661.2 | 3.97× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 441.9 | 111.2 | 3.97× faster |
| Arguments: index range | 512 × 3, float64 | 16,816.6 | 4,233.3 | 3.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,435.8 | 61,993.3 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,602.7 | 62,252.3 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,081.7 | 1,025.9 | 3.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,654.1 | 666.6 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,077.0 | 1,023.8 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,085.0 | 1,025.1 | 3.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,497.3 | 62,031.3 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 143.9 | 3.99× faster |
| integer divide | 3 elements, int64 | 532.5 | 133.4 | 3.99× faster |
| Output reuse: prod | 512 × 3, float64 | 3,767.4 | 942.9 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 542.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 458.5 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.1 | 542.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.2 | 167.8 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 458.0 | 4.00× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 620.4 | 155.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 124.9 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 124.9 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,167.0 | 541.0 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 142.9 | 4.01× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.5 | 168.3 | 4.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.4 | 142.6 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 654.5 | 162.9 | 4.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,586.9 | 394.9 | 4.02× faster |
| integer true divide | 3 elements, int64 | 536.4 | 133.4 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.3 | 130.2 | 4.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.1 | 1,125.0 | 4.04× faster |
| ravel multi index | 3 elements | 609.9 | 151.0 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.0 | 459.0 | 4.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 579.9 | 143.6 | 4.04× faster |
| repeat | 1,024 elements | 1,269.5 | 314.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.5 | 541.0 | 4.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 583.3 | 144.2 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.9 | 129.7 | 4.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,690.9 | 664.9 | 4.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,058.9 | 755.4 | 4.05× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 143.7 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,523.0 | 375.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.0 | 1,312.5 | 4.06× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 434.4 | 106.9 | 4.06× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,585.0 | 3,340.9 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.9 | 124.9 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 706.1 | 173.3 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 705.1 | 172.9 | 4.08× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.5 | 109.0 | 4.08× faster |
| Output reuse: copysign | 512 × 3, float64 | 944.8 | 231.6 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,509.6 | 15,808.9 | 4.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,656.6 | 1,136.9 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,920.7 | 711.3 | 4.11× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 615.9 | 149.9 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 750.1 | 4.11× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,152.7 | 2,469.7 | 4.11× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,820.9 | 1,414.0 | 4.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 674.8 | 163.7 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.4 | 125.5 | 4.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,276.4 | 1,036.6 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.5 | 128.0 | 4.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.2 | 126.1 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.3 | 126.7 | 4.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.3 | 539.6 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.7 | 127.0 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,628.1 | 875.7 | 4.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,292.0 | 1,035.7 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 681.6 | 164.4 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.4 | 123.6 | 4.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,345.4 | 2,494.5 | 4.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,364.3 | 2,494.6 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 668.8 | 160.8 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.5 | 500.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.4 | 160.8 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 682.0 | 163.6 | 4.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,074.2 | 737.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,477.9 | 1,073.4 | 4.17× faster |
| around | 1,024 elements | 812.2 | 194.7 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,520.5 | 1,083.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,387.5 | 332.3 | 4.18× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.8 | 174.7 | 4.18× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.3 | 43.6 | 4.18× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 815.0 | 195.0 | 4.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,122.2 | 268.3 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,632.9 | 4,692.0 | 4.18× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,095.8 | 10,775.9 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 1,124.9 | 4.19× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,579.4 | 377.0 | 4.19× faster |
| round | 1,024 elements | 767.8 | 183.2 | 4.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,086.1 | 736.2 | 4.19× faster |
| squared length | 128 values, stepped bool | 203.1 | 48.4 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,636.9 | 866.4 | 4.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,639.0 | 865.7 | 4.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,666.5 | 871.9 | 4.21× faster |
| Arguments: full like dtype | 8 × 3, int64 | 752.0 | 178.7 | 4.21× faster |
| in-place mod | 1,024 elements | 2,104.5 | 500.0 | 4.21× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,312.4 | 548.5 | 4.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,678.7 | 871.9 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 549.1 | 129.9 | 4.23× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,064.8 | 2,853.0 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.8 | 128.6 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.4 | 127.9 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,330.2 | 548.5 | 4.25× faster |
| meshgrid | two 32-element vectors | 6,448.5 | 1,516.7 | 4.25× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,559.1 | 11,654.4 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 180.0 | 42.3 | 4.25× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,842.7 | 903.2 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 202.5 | 47.5 | 4.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 549.7 | 129.0 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 205.4 | 48.2 | 4.26× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.8 | 128.8 | 4.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,534.7 | 826.8 | 4.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,056.5 | 21,984.7 | 4.28× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,323.8 | 22,026.1 | 4.28× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,172.3 | 21,987.8 | 4.28× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,203.9 | 21,994.7 | 4.28× faster |
| identity | 2 × 2 | 918.6 | 214.4 | 4.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,645.6 | 1,083.9 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 203.8 | 47.5 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 19,885.8 | 4,633.4 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.9 | 124.9 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 207.0 | 48.2 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.1 | 160.2 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.5 | 127.6 | 4.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,668.6 | 1,083.4 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 692.9 | 160.2 | 4.33× faster |
| integer operator.true divide | 3 elements, int64 | 537.4 | 124.1 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,417.0 | 1,250.0 | 4.33× faster |
| argmax | 1,024 elements | 1,304.1 | 300.8 | 4.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.1 | 599.3 | 4.34× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,628.0 | 835.6 | 4.34× faster |
| interp | 3 elements | 526.4 | 121.0 | 4.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,660.3 | 841.1 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,598.5 | 826.5 | 4.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,652.0 | 379.1 | 4.36× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 323.2 | 74.2 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,618.5 | 827.1 | 4.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,614.9 | 368.9 | 4.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,935.0 | 1,584.0 | 4.38× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,974.6 | 679.4 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,562.5 | 582.9 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 358.3 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 678.5 | 154.3 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.3 | 589.2 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 681.8 | 154.6 | 4.41× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,589.7 | 814.1 | 4.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,398.6 | 2,131.2 | 4.41× faster |
| indices | 32 × 32 | 2,080.7 | 471.6 | 4.41× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.4 | 281.0 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 617.4 | 139.8 | 4.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.5 | 587.2 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 583.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,943.4 | 888.3 | 4.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,327.4 | 749.0 | 4.44× faster |
| Output reuse: var | 512 × 3, float64 | 12,848.4 | 2,889.8 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 624.0 | 140.3 | 4.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 575.9 | 129.5 | 4.45× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 764.1 | 171.8 | 4.45× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,388.4 | 311.8 | 4.45× faster |
| Array method: mean | 1,024 elements | 1,378.9 | 309.5 | 4.46× faster |
| Arguments: searchsorted right | 8 elements | 625.6 | 140.4 | 4.46× faster |
| floor divide | 1,024 elements | 5,162.5 | 1,158.2 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 629.9 | 141.3 | 4.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 577.8 | 129.6 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 630.0 | 141.1 | 4.46× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,757.8 | 840.6 | 4.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,964.0 | 885.4 | 4.48× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,966.6 | 885.4 | 4.48× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,059.8 | 906.0 | 4.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,717.1 | 828.4 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 625.3 | 139.3 | 4.49× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,857.3 | 859.0 | 4.49× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,506.1 | 1,671.5 | 4.49× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 834.8 | 185.8 | 4.49× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,674.5 | 595.2 | 4.49× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,781.3 | 8,847.7 | 4.50× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,869.5 | 860.5 | 4.50× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.0 | 603.8 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 626.0 | 139.0 | 4.50× faster |
| Output reuse: std | 512 × 3, float64 | 13,333.2 | 2,954.9 | 4.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 917.3 | 203.2 | 4.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,629.7 | 580.1 | 4.53× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 741.1 | 163.3 | 4.54× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,066.2 | 895.3 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 618.5 | 135.9 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 620.3 | 136.1 | 4.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,715.0 | 594.7 | 4.57× faster |
| ptp | 1,024 elements | 1,528.3 | 334.7 | 4.57× faster |
| divmod | 3 elements | 615.3 | 134.7 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 621.4 | 136.1 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.2 | 1,083.3 | 4.57× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,305.2 | 1,158.5 | 4.58× faster |
| Output reuse: amin | 512 × 3, float64 | 6,567.7 | 1,433.5 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 581.9 | 4.58× faster |
| vecdot | 3 elements | 474.0 | 103.3 | 4.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,672.0 | 581.7 | 4.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,715.5 | 591.1 | 4.59× faster |
| Arguments: ones like shape | 8 × 3, float64 | 792.7 | 172.1 | 4.61× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 173.1 | 4.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 500.0 | 4.63× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,369.8 | 1,157.6 | 4.64× faster |
| Arguments: var correction | 512 × 3, float64 | 13,018.8 | 2,804.2 | 4.64× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,632.0 | 781.1 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,764.6 | 1,454.1 | 4.65× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,114.5 | 2,816.7 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 541.1 | 4.66× faster |
| Arguments: ones dtype | 8 × 3, int64 | 622.3 | 133.5 | 4.66× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,066.1 | 5,372.2 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.1 | 500.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 625.0 | 4.67× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,979.2 | 2,779.2 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,173.8 | 464.8 | 4.68× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.9 | 95.5 | 4.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.5 | 604.5 | 4.69× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,055.6 | 2,997.2 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.7 | 96.1 | 4.69× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,350.7 | 1,140.0 | 4.69× faster |
| bincount | 1,024 elements | 1,557.9 | 331.9 | 4.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 958.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,541.9 | 541.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 583.0 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 545.8 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,399.3 | 720.4 | 4.72× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,293.8 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.1 | 291.0 | 4.73× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,485.8 | 525.9 | 4.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,086.4 | 2,133.1 | 4.73× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,322.2 | 490.9 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,368.3 | 500.6 | 4.73× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 200,915.4 | 42,463.9 | 4.73× faster |
| prod | 1,024 elements | 2,164.8 | 457.4 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 541.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.1 | 4.74× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 202,766.5 | 42,779.6 | 4.74× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,502.0 | 2,845.9 | 4.74× faster |
| full | 3 elements | 490.5 | 103.3 | 4.75× faster |
| broadcast shapes | 3 elements | 765.4 | 161.1 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,000.0 | 4.75× faster |
| broadcast shapes | 1,024 elements | 767.0 | 161.5 | 4.75× faster |
| Arguments: std correction | 512 × 3, float64 | 13,547.9 | 2,850.0 | 4.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.5 | 937.5 | 4.76× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,635.4 | 2,866.7 | 4.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,507.8 | 736.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 541.9 | 4.77× faster |
| ones like | 1,024 elements | 884.5 | 185.1 | 4.78× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,260.4 | 472.9 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 104.5 | 4.79× faster |
| in-place mod | 3 elements | 500.0 | 104.5 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 583.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 306,271.3 | 63,724.2 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 735.7 | 153.0 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 736.3 | 153.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 666.5 | 4.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.1 | 458.0 | 4.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,302.2 | 269.9 | 4.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,210.4 | 872.3 | 4.83× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,432.3 | 709.7 | 4.84× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,207.7 | 869.8 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.7 | 90.5 | 4.84× faster |
| matmul | 3 elements | 515.8 | 106.6 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.4 | 90.8 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,944.4 | 813.8 | 4.85× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,092.4 | 3,938.9 | 4.85× faster |
| 2D vector addition | existing row, tuple as left operand | 453.5 | 93.5 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 584.0 | 4.85× faster |
| moveaxis | 16 × 64 | 1,582.2 | 326.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 918.2 | 189.2 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.1 | 97.0 | 4.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,834.0 | 583.5 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.1 | 93.4 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,000.0 | 4.86× faster |
| moveaxis | 1 × 3 | 1,584.6 | 325.6 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| Output reuse: less | 512 × 3, float64 | 916.6 | 188.2 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.7 | 97.2 | 4.87× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,016.9 | 618.2 | 4.88× faster |
| Output reuse: greater | 512 × 3, float64 | 917.8 | 187.9 | 4.88× faster |
| Output reuse: equal | 512 × 3, float64 | 917.1 | 187.7 | 4.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,341.0 | 887.5 | 4.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 917.1 | 187.5 | 4.89× faster |
| where | 3 elements | 519.5 | 106.2 | 4.89× faster |
| zeros like | 1,024 elements | 791.4 | 161.8 | 4.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,073.4 | 627.4 | 4.90× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 577.8 | 117.9 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.1 | 97.1 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 459.0 | 4.90× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 42,418.2 | 8,645.2 | 4.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 2,041.0 | 4.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,355.6 | 887.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.4 | 96.3 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,667.0 | 4.92× faster |
| 2D vector addition | existing row, tuple as right operand | 451.6 | 91.7 | 4.92× faster |
| Arguments: bincount weights | 512 elements | 1,620.8 | 329.1 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.0 | 541.0 | 4.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 2,000.0 | 4.94× faster |
| Array method: sum | 3 elements | 378.1 | 76.6 | 4.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,536.9 | 716.1 | 4.94× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,269.2 | 256.9 | 4.94× faster |
| full like | 3 elements | 603.7 | 122.2 | 4.94× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 650.6 | 131.7 | 4.94× faster |
| fromiter | 1,024 elements | 11,786.2 | 2,382.0 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.3 | 90.9 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 917.0 | 4.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 397.4 | 80.2 | 4.95× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,071.2 | 821.1 | 4.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,012.5 | 607.6 | 4.96× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 688,842.7 | 138,678.7 | 4.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 541.0 | 4.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 624.9 | 4.97× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,395.1 | 682.8 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.8 | 92.6 | 4.98× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,020.3 | 606.8 | 4.98× faster |
| all | 1,024 elements | 1,455.4 | 291.8 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.1 | 5.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.0 | 959.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.9 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,403.5 | 679.7 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.0 | 92.4 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.1 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 290.9 | 5.01× faster |
| zeros like: dtype=float | 512 elements | 814.6 | 162.5 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| remainder | 1,024 elements | 5,224.1 | 1,040.3 | 5.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,091.6 | 613.9 | 5.04× faster |
| 3D vector addition | existing row, tuple as right operand | 473.7 | 94.0 | 5.04× faster |
| zeros like: dtype=int | 512 elements | 818.7 | 162.5 | 5.04× faster |
| repeat | 3 elements | 557.5 | 110.5 | 5.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.1 | 1,667.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.1 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| mod | 1,024 elements | 5,274.1 | 1,040.2 | 5.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,112.5 | 416.6 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 673.5 | 132.8 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 674.2 | 132.8 | 5.08× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,327.9 | 5,968.2 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,375.1 | 270.5 | 5.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.5 | 625.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,771.0 | 542.0 | 5.11× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,171.0 | 2,963.3 | 5.12× faster |
| Output reuse: stack | 8 × 3, float64 | 1,448.3 | 282.7 | 5.12× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,016.0 | 783.9 | 5.12× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,246.8 | 3,752.7 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 458.0 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 583.5 | 5.14× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.8 | 300.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,499.9 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,869.0 | 1,914.6 | 5.15× faster |
| 3D vector addition | existing row, tuple as left operand | 476.2 | 92.3 | 5.16× faster |
| stack | 3 elements | 1,236.9 | 239.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 500.0 | 5.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,827.1 | 738.3 | 5.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,313.5 | 637.0 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,173.8 | 417.5 | 5.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 319.5 | 61.4 | 5.21× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,314.4 | 635.9 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 583.0 | 5.22× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,493.2 | 1,627.9 | 5.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,643.8 | 5,677.1 | 5.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.5 | 875.1 | 5.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,823.5 | 538.9 | 5.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,790.4 | 722.7 | 5.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,826.8 | 538.2 | 5.25× faster |
| Output reuse: greater equal | 8 × 3, float64 | 366.6 | 69.8 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,202.0 | 228.8 | 5.25× faster |
| Output reuse: not equal | 8 × 3, float64 | 365.2 | 69.4 | 5.26× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,583.2 | 300.6 | 5.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,362.1 | 637.7 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 299.8 | 56.8 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 458.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,585.6 | 300.3 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum | 1,024 elements | 1,052.0 | 198.9 | 5.29× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,585.9 | 299.8 | 5.29× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,591.0 | 300.7 | 5.29× faster |
| flatnonzero | 1,024 elements | 2,635.0 | 498.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.9 | 290.9 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,875.1 | 542.0 | 5.30× faster |
| integer operator.matmul | 3 elements, int64 | 496.3 | 93.5 | 5.31× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,494.6 | 469.8 | 5.31× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,532.8 | 852.4 | 5.32× faster |
| integer divide | 1,024 elements, int64 | 1,588.2 | 298.6 | 5.32× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,388.6 | 824.6 | 5.32× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,469.2 | 839.4 | 5.32× faster |
| Output reuse: equal | 8 × 3, float64 | 365.0 | 68.5 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,931.6 | 738.3 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.1 | 250.1 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 500.0 | 5.33× faster |
| nonzero | 1,024 elements | 2,386.1 | 447.4 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| Output reuse: less | 8 × 3, float64 | 364.7 | 68.3 | 5.34× faster |
| Output reuse: greater | 8 × 3, float64 | 364.9 | 68.3 | 5.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 365.0 | 68.3 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,333.7 | 249.2 | 5.35× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 558.5 | 104.3 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,792.0 | 5.36× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,793.9 | 707.8 | 5.36× faster |
| integer true divide | 1,024 elements, int64 | 1,592.1 | 296.6 | 5.37× faster |
| clip | 1,024 elements | 1,902.6 | 353.8 | 5.38× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,295.8 | 5,627.1 | 5.38× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,472.9 | 829.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.6 | 711.6 | 5.40× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,710.4 | 6,043.7 | 5.41× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 542.0 | 5.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,785.4 | 512.5 | 5.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,260.0 | 21,902.6 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 458.0 | 5.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 664.7 | 121.7 | 5.46× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,397.0 | 622.0 | 5.46× faster |
| broadcast to | 1,024 elements | 1,381.3 | 252.7 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,144.6 | 21,785.9 | 5.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 270.5 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,276.2 | 781.6 | 5.47× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,327.4 | 608.0 | 5.47× faster |
| random.randint | 1,024 elements | 8,414.6 | 1,535.3 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,791.0 | 5.49× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,577.9 | 650.9 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 250.1 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.1 | 250.1 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,375.1 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.1 | 249.9 | 5.50× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,550.6 | 644.2 | 5.51× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,083.3 | 5,993.7 | 5.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,387.4 | 975.6 | 5.52× faster |
| broadcast to | 3 elements | 1,383.6 | 250.5 | 5.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,854.7 | 697.1 | 5.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,274.9 | 772.9 | 5.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,867.6 | 698.1 | 5.54× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 458.0 | 5.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,610.6 | 830.5 | 5.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.8 | 602.5 | 5.56× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,497.2 | 269.0 | 5.57× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 195,113.9 | 35,031.4 | 5.57× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 220,653.9 | 39,610.2 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,635.8 | 652.3 | 5.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 249.9 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,494.2 | 266.9 | 5.60× faster |
| amin | 1,024 elements | 922.5 | 164.7 | 5.60× faster |
| argwhere | 1,024 elements | 3,756.7 | 670.2 | 5.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,398.9 | 962.7 | 5.61× faster |
| zeros like: dtype=bool | 512 elements | 747.9 | 133.3 | 5.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,245.9 | 400.0 | 5.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,183.3 | 566.7 | 5.62× faster |
| interp.unordered | 1,024 elements | 53,007.4 | 9,434.8 | 5.62× faster |
| amax | 1,024 elements | 923.3 | 164.3 | 5.62× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 195,765.3 | 34,832.8 | 5.62× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,641.7 | 291.7 | 5.63× faster |
| meshgrid | two 3-element vectors | 5,902.9 | 1,047.4 | 5.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,043.7 | 362.5 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 458.0 | 5.64× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,340.7 | 26,982.4 | 5.65× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,597.0 | 282.8 | 5.65× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 197,366.2 | 34,855.8 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.1 | 250.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.1 | 250.1 | 5.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 988.3 | 174.5 | 5.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.4 | 250.1 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 250.1 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 249.9 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 500.0 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 125.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.9 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 125.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,213.4 | 39,178.6 | 5.67× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,690.1 | 826.8 | 5.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,701.0 | 652.3 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 990.6 | 174.5 | 5.68× faster |
| zeros like: dtype=bool | 8 elements | 710.4 | 125.0 | 5.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,018.8 | 704.5 | 5.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 370.9 | 5.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,854.5 | 500.0 | 5.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,315.8 | 230.5 | 5.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 459.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.1 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 417.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 250.1 | 5.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 249.9 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 333.1 | 5.76× faster |
| Array method: any | 1,024 elements | 1,133.0 | 196.8 | 5.76× faster |
| Output reuse: stack | 512 × 3, float64 | 6,048.4 | 1,049.2 | 5.76× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,196.0 | 207.4 | 5.77× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,438.1 | 768.8 | 5.77× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,408.3 | 936.8 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,833.0 | 5.77× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,920.7 | 505.7 | 5.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,179.2 | 204.1 | 5.78× faster |
| array split | 1,024 elements | 3,517.5 | 606.6 | 5.80× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,183.6 | 549.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 416.5 | 5.80× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 56.6 | 5.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,789.6 | 308.3 | 5.80× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,368.1 | 579.8 | 5.81× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 329.4 | 56.6 | 5.82× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,342.3 | 573.8 | 5.83× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 202,395.1 | 34,738.7 | 5.83× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,455.8 | 40,041.4 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 250.1 | 5.83× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,455.8 | 40,024.2 | 5.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,916.5 | 500.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 249.9 | 5.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 249.9 | 5.84× faster |
| tile | 1,024 elements | 1,873.9 | 320.8 | 5.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.6 | 458.0 | 5.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 375.0 | 5.89× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,708.3 | 629.2 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,315.6 | 222.7 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,707.9 | 458.1 | 5.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,937.5 | 666.0 | 5.91× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,478.9 | 250.1 | 5.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,764.0 | 636.2 | 5.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 250.1 | 5.92× faster |
| split | 1,024 elements | 3,874.9 | 654.1 | 5.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 436.5 | 73.6 | 5.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,785.2 | 637.7 | 5.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.1 | 345.8 | 5.94× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,443.3 | 916.0 | 5.94× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.1 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,191.9 | 200.2 | 5.95× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,724.6 | 9,695.0 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.9 | 5.96× faster |
| in-place left shift | 3 elements | 500.0 | 83.9 | 5.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 500.0 | 5.96× faster |
| argsort | 3 elements, non-monotonic | 729.7 | 122.3 | 5.97× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,457.7 | 244.3 | 5.97× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 427.3 | 71.5 | 5.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 420.1 | 70.2 | 5.98× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 194,932.6 | 32,542.0 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 436.8 | 72.9 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 436.8 | 72.9 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 436.9 | 72.9 | 5.99× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,777.8 | 463.2 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 250.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 421.7 | 70.2 | 6.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.1 | 208.0 | 6.01× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 428.2 | 71.2 | 6.01× faster |
| rad2deg | 1,024 elements | 1,272.1 | 211.4 | 6.02× faster |
| operator.matmul | 3 elements | 510.9 | 84.9 | 6.02× faster |
| degrees | 1,024 elements | 1,272.3 | 211.3 | 6.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.1 | 158.3 | 6.03× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,916.5 | 4,791.5 | 6.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,091.6 | 1,175.0 | 6.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.2 | 72.3 | 6.04× faster |
| inner | 3 elements | 472.8 | 78.2 | 6.04× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 422.0 | 69.8 | 6.05× faster |
| deg2rad | 1,024 elements | 1,271.9 | 210.3 | 6.05× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,952.4 | 817.8 | 6.06× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.4 | 602.0 | 6.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,768.3 | 38,716.8 | 6.06× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 716.4 | 118.1 | 6.06× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 445.1 | 73.3 | 6.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,317.9 | 38,438.0 | 6.07× faster |
| isneginf | 1,024 elements | 1,165.7 | 192.0 | 6.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 250.1 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.6 | 249.9 | 6.08× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 195,704.1 | 32,156.7 | 6.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,299.8 | 213.5 | 6.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.2 | 71.6 | 6.09× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,699.4 | 2,248.9 | 6.09× faster |
| expand dims | 3 elements | 924.9 | 151.8 | 6.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,351.8 | 385.8 | 6.10× faster |
| expand dims | 1,024 elements | 930.0 | 152.5 | 6.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,725.0 | 446.8 | 6.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 275.0 | 6.11× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,343.2 | 547.0 | 6.11× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,869.9 | 632.5 | 6.12× faster |
| searchsorted | 3 elements | 582.4 | 95.0 | 6.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 312.5 | 6.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 268.8 | 6.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,687.5 | 600.6 | 6.14× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,686.1 | 599.0 | 6.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,218.3 | 197.9 | 6.16× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 766.0 | 124.4 | 6.16× faster |
| take | 3 elements | 609.0 | 98.9 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.1 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 250.1 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 249.9 | 6.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 270.9 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.9 | 249.9 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,391.6 | 387.5 | 6.17× faster |
| around | 3 elements | 615.8 | 99.7 | 6.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,040.5 | 977.5 | 6.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,041.0 | 977.2 | 6.18× faster |
| radians | 1,024 elements | 1,271.2 | 205.6 | 6.18× faster |
| split | 3 elements | 3,397.4 | 549.1 | 6.19× faster |
| argmax | 3 elements | 615.6 | 99.4 | 6.19× faster |
| array split | 3 elements | 3,046.1 | 491.7 | 6.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.1 | 208.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| Array method: mean | 3 elements | 1,182.2 | 190.2 | 6.22× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,651.0 | 585.4 | 6.24× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,239.9 | 11,576.0 | 6.24× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,810.0 | 610.5 | 6.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 333.5 | 6.25× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,648.1 | 582.6 | 6.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 898.0 | 143.4 | 6.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,068.0 | 170.3 | 6.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 209.0 | 6.28× faster |
| hstack | 3 elements | 822.8 | 131.0 | 6.28× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,333.0 | 689.3 | 6.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,937.5 | 625.0 | 6.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 208.0 | 6.31× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 333,535.0 | 52,806.2 | 6.32× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,396.0 | 695.6 | 6.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.1 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 250.1 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 375.0 | 6.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.6 | 50.8 | 6.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 420.4 | 66.4 | 6.34× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,008.3 | 1,579.2 | 6.34× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,663.1 | 577.4 | 6.34× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,400.7 | 693.5 | 6.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,369.9 | 1,002.3 | 6.36× faster |
| Output reuse: right shift | 8 × 3, int64 | 418.9 | 65.8 | 6.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,451.5 | 699.5 | 6.36× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,525.6 | 710.9 | 6.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,934.0 | 774.8 | 6.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,694.3 | 735.8 | 6.38× faster |
| argmin | 3 elements | 617.1 | 96.7 | 6.38× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,349.6 | 681.0 | 6.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,075.0 | 481.2 | 6.39× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,721.9 | 425.5 | 6.40× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,052.6 | 20,456.9 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 207.9 | 6.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,480.6 | 1,010.3 | 6.41× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,485.4 | 1,010.8 | 6.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,912.4 | 20,345.0 | 6.43× faster |
| linspace: dtype=int64 | 512 samples | 3,756.3 | 583.4 | 6.44× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,183.3 | 337.5 | 6.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,534.5 | 699.3 | 6.48× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,558.1 | 702.8 | 6.49× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,162.5 | 333.4 | 6.49× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 195,306.8 | 29,870.5 | 6.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,113.1 | 474.0 | 6.57× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,979.2 | 29,654.2 | 6.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 871.3 | 132.2 | 6.59× faster |
| diagflat | 32 elements | 2,487.0 | 376.9 | 6.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,894.6 | 29,527.2 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,702.2 | 29,563.3 | 6.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 867.5 | 131.0 | 6.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 870.9 | 131.2 | 6.64× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,385.0 | 29,550.7 | 6.65× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,511.7 | 979.1 | 6.65× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,500.3 | 977.1 | 6.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,202.0 | 180.7 | 6.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.1 | 187.5 | 6.67× faster |
| 3D vector dot product | pre-existing rows | 362.4 | 54.3 | 6.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,149.9 | 472.0 | 6.67× faster |
| dot | 3 elements | 362.8 | 54.4 | 6.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,631.0 | 1,288.9 | 6.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.0 | 6.71× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,419.8 | 955.8 | 6.72× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 264,059.9 | 39,310.6 | 6.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 885.9 | 131.8 | 6.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,021.5 | 747.2 | 6.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,106.3 | 312.5 | 6.74× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 264,422.5 | 39,209.1 | 6.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,801.9 | 859.4 | 6.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,472.5 | 514.1 | 6.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,533.4 | 375.0 | 6.76× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,945.8 | 1,175.0 | 6.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.6 | 187.5 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 375.0 | 6.78× faster |
| mean | 1,024 elements | 1,571.4 | 231.7 | 6.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 875.0 | 6.79× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,641.7 | 536.6 | 6.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,029.1 | 740.7 | 6.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,472.0 | 511.4 | 6.79× faster |
| 2D vector dot product | pre-existing rows | 364.2 | 53.6 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,099.3 | 161.6 | 6.80× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,766.7 | 700.4 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,541.0 | 666.0 | 6.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,541.9 | 666.0 | 6.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 500.0 | 6.83× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,716.2 | 250.8 | 6.84× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,566.0 | 228.9 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,622.5 | 820.4 | 6.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 375.0 | 6.89× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,581.8 | 229.3 | 6.90× faster |
| ones | 3 elements | 541.0 | 78.4 | 6.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,150.6 | 456.1 | 6.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,458.0 | 500.0 | 6.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 754.2 | 6.92× faster |
| round | 3 elements | 581.4 | 84.1 | 6.92× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 200,588.3 | 28,988.0 | 6.92× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 202,455.5 | 29,082.8 | 6.96× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,285.0 | 21,861.5 | 6.97× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,312.8 | 761.5 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| Output reuse: radians | 512 × 3, float64 | 1,716.0 | 245.9 | 6.98× faster |
| Output reuse: round | 8 × 3, float64 | 571.8 | 81.7 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 249.9 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 837.4 | 119.5 | 7.01× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,350.5 | 761.0 | 7.03× faster |
| unique: return index | 8 elements | 2,608.3 | 370.8 | 7.03× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,281.1 | 34,990.6 | 7.04× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,272.3 | 749.1 | 7.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.3 | 645.0 | 7.06× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,423.1 | 34,892.1 | 7.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 856.6 | 121.3 | 7.06× faster |
| Arguments: unique options | 512 elements | 20,189.6 | 2,852.1 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 187.5 | 7.11× faster |
| fabs | 1,024 elements | 1,294.9 | 182.1 | 7.11× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 198,715.3 | 27,902.9 | 7.12× faster |
| Arguments: take clip | 512 × 3, float64 | 4,452.0 | 625.0 | 7.12× faster |
| ones like | 3 elements | 714.3 | 100.1 | 7.14× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 212,995.4 | 29,829.8 | 7.14× faster |
| linspace: dtype=bool | 512 samples | 3,366.7 | 470.9 | 7.15× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,844.6 | 536.9 | 7.16× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,670.2 | 512.4 | 7.16× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,803.6 | 809.7 | 7.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 213,743.8 | 29,556.3 | 7.23× faster |
| Output reuse: sum | 8 × 3, float64 | 1,113.5 | 154.0 | 7.23× faster |
| squared length | 3 elements | 383.0 | 52.9 | 7.23× faster |
| Output reuse: all | 512 × 3, float64 | 4,420.0 | 610.8 | 7.24× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,276.6 | 727.6 | 7.25× faster |
| cumsum | 3 elements | 847.4 | 116.8 | 7.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,020.5 | 416.0 | 7.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.1 | 625.0 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.1 | 625.0 | 7.27× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,272.7 | 722.9 | 7.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.9 | 417.0 | 7.29× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,481.3 | 750.0 | 7.31× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,669.1 | 501.3 | 7.32× faster |
| 3D vector squared length | pre-existing rows | 388.1 | 53.0 | 7.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,319.2 | 586.1 | 7.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.1 | 54.0 | 7.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.1 | 54.0 | 7.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 250.1 | 7.42× faster |
| 2D vector squared length | pre-existing rows | 387.9 | 52.3 | 7.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.0 | 417.0 | 7.44× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.6 | 48.8 | 7.47× faster |
| unique: return index | 512 elements | 13,612.5 | 1,816.7 | 7.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 250.1 | 7.50× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,034.3 | 137.9 | 7.50× faster |
| argmin | 1,024 elements | 1,302.3 | 173.3 | 7.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,548.0 | 605.1 | 7.52× faster |
| outer | 3 elements | 1,087.4 | 144.6 | 7.52× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,691.5 | 224.8 | 7.52× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,871.0 | 514.3 | 7.53× faster |
| linspace: dtype=int64 | 8 samples | 2,950.0 | 391.7 | 7.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 941.6 | 125.0 | 7.53× faster |
| allclose | 1,024 elements | 10,742.3 | 1,424.7 | 7.54× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,747.4 | 364.1 | 7.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 187.5 | 7.55× faster |
| Output reuse: amax | 8 × 3, float64 | 1,161.2 | 153.6 | 7.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 187.5 | 7.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,047.3 | 667.7 | 7.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,050.1 | 668.0 | 7.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,039.5 | 43,579.5 | 7.57× faster |
| coplanar: integer points | 10,000 elements | 86,916.8 | 11,468.2 | 7.58× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,108.7 | 43,507.5 | 7.59× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,770.0 | 627.9 | 7.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,152.2 | 151.1 | 7.62× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,045.9 | 1,579.2 | 7.63× faster |
| Arguments: interp period | 8 elements | 5,428.4 | 710.6 | 7.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 562.5 | 73.5 | 7.65× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,534.0 | 22,386.8 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,917.0 | 250.1 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,273.4 | 557.0 | 7.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,506.4 | 456.4 | 7.68× faster |
| isposinf | 1,024 elements | 1,500.6 | 194.8 | 7.70× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,368.1 | 695.8 | 7.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 167.1 | 7.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 541.6 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 166.9 | 7.74× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,109.8 | 143.4 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,159.1 | 149.7 | 7.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 375.0 | 7.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 187.5 | 7.78× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 199,965.2 | 25,702.4 | 7.78× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,110.1 | 142.6 | 7.78× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.6 | 468.0 | 7.79× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,547.2 | 4,293.2 | 7.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 375.0 | 7.83× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,857.4 | 873.7 | 7.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 166.9 | 7.86× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 201,719.7 | 25,579.3 | 7.89× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,868.8 | 490.0 | 7.90× faster |
| random.uniform | 3 elements | 1,084.6 | 137.3 | 7.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,650.3 | 461.3 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,709.1 | 1,479.5 | 7.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,646.0 | 333.1 | 7.94× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,750.3 | 346.1 | 7.95× faster |
| Output reuse: amin | 8 × 3, float64 | 1,154.7 | 145.3 | 7.95× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 573,940.7 | 72,200.8 | 7.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,079.1 | 135.3 | 7.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.0 | 456.4 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 166.9 | 7.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,514.3 | 440.1 | 7.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,445.8 | 306.2 | 7.99× faster |
| isneginf | 3 elements | 802.9 | 100.5 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 250.1 | 8.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,478.1 | 184.8 | 8.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,472.9 | 308.3 | 8.02× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,016.7 | 2,614.6 | 8.04× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,350.6 | 33,495.9 | 8.04× faster |
| take | 1,024 elements | 2,905.2 | 361.1 | 8.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,640.2 | 452.5 | 8.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,719.6 | 213.7 | 8.04× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,443.7 | 33,420.3 | 8.06× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,107.1 | 261.2 | 8.07× faster |
| squared distance | 3 elements | 623.7 | 76.7 | 8.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,681.7 | 452.1 | 8.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.9 | 451.9 | 8.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,242.2 | 642.9 | 8.15× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,644.0 | 201.6 | 8.16× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,914.5 | 20,094.5 | 8.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,707.9 | 209.0 | 8.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,227.1 | 150.0 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 626.9 | 76.5 | 8.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 208.0 | 8.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.1 | 500.0 | 8.25× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 290,559.3 | 35,195.1 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 332.9 | 8.26× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,872.1 | 468.1 | 8.27× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,752.0 | 19,759.9 | 8.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,756.1 | 47,876.1 | 8.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,403.3 | 531.3 | 8.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 417.0 | 8.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,800.0 | 337.5 | 8.30× faster |
| var | 1,024 elements | 5,222.9 | 629.4 | 8.30× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,812.9 | 47,788.5 | 8.30× faster |
| outer | 1,024 elements | 8,665.3 | 1,039.9 | 8.33× faster |
| linspace: endpoint=False | 512 samples | 2,606.2 | 312.5 | 8.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 229.5 | 8.35× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,872.9 | 463.5 | 8.36× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,629.9 | 553.6 | 8.36× faster |
| linspace: retstep=True | 512 samples | 2,829.2 | 337.5 | 8.38× faster |
| std | 1,024 elements | 5,496.7 | 655.4 | 8.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 417.0 | 8.39× faster |
| diagflat | 3 elements | 2,207.0 | 262.9 | 8.39× faster |
| linspace: dtype=bool | 8 samples | 2,733.3 | 325.0 | 8.41× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,784.5 | 567.6 | 8.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,443.8 | 645.8 | 8.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.0 | 166.9 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.4 | 166.9 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 166.9 | 8.49× faster |
| cross | 1,024 × 3 | 15,046.0 | 1,771.0 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 626.1 | 73.7 | 8.50× faster |
| cumprod | 3 elements | 802.3 | 94.4 | 8.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 166.5 | 8.51× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,676.0 | 430.9 | 8.53× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,102.0 | 129.1 | 8.54× faster |
| indices | 2 × 2 | 1,533.0 | 179.5 | 8.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,712.0 | 551.0 | 8.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 209.0 | 8.57× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,866.0 | 1,490.1 | 8.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 375.0 | 8.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.1 | 111.2 | 8.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,270.5 | 375.0 | 8.72× faster |
| logical and: int64 / int scalar first | 576 elements | 1,098.1 | 125.8 | 8.73× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 401.1 | 45.9 | 8.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 401.1 | 45.9 | 8.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,128.9 | 586.2 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 209.1 | 8.77× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,518.5 | 17,395.8 | 8.77× faster |
| logical and: int64 / int scalar | 576 elements | 1,095.7 | 124.8 | 8.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,708.5 | 1,333.0 | 8.78× faster |
| zeros like | 3 elements | 634.9 | 72.2 | 8.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,108.1 | 126.0 | 8.79× faster |
| Output reuse: any | 8 × 3, float64 | 1,107.3 | 125.8 | 8.80× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,691.9 | 305.6 | 8.81× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 804.0 | 91.0 | 8.83× faster |
| linspace: retstep=True | 8 samples | 2,393.7 | 270.8 | 8.84× faster |
| ptp | 3 elements | 1,334.6 | 150.4 | 8.87× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,275.7 | 594.6 | 8.87× faster |
| Output reuse: logical xor | 8 × 3, float64 | 870.9 | 98.1 | 8.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,211.2 | 583.9 | 8.93× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,003.3 | 560.4 | 8.93× faster |
| linspace: endpoint=False | 8 samples | 2,195.8 | 245.8 | 8.93× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,111.9 | 236.2 | 8.94× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,786.5 | 533.6 | 8.97× faster |
| prod | 3 elements | 843.4 | 94.0 | 8.98× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,286.3 | 27,320.0 | 8.98× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,375.7 | 27,264.0 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,102.3 | 455.6 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,124.9 | 458.0 | 9.01× faster |
| interp.periodic | 3 elements | 5,282.4 | 585.7 | 9.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,129.2 | 27,140.2 | 9.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,085.8 | 27,082.1 | 9.05× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,529.4 | 27,107.1 | 9.06× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,185.7 | 27,006.6 | 9.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,068.7 | 2,210.4 | 9.08× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,374.0 | 27,079.5 | 9.10× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,144.0 | 26,983.0 | 9.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 612.5 | 9.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,188.3 | 26,845.2 | 9.17× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,694.2 | 293.6 | 9.17× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,167.5 | 127.2 | 9.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 666.0 | 9.20× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,298.2 | 141.1 | 9.20× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,621.8 | 29,178.5 | 9.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 334.0 | 9.23× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,017.0 | 26,642.5 | 9.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,559.2 | 33,502.1 | 9.24× faster |
| distance | 3 elements | 947.8 | 102.5 | 9.24× faster |
| Output reuse: logical and | 8 × 3, float64 | 883.2 | 95.5 | 9.25× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,615.3 | 33,423.5 | 9.26× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 130,357.2 | 14,034.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 954.1 | 102.6 | 9.30× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,299.3 | 139.5 | 9.32× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,083.1 | 115.9 | 9.34× faster |
| any | 3 elements | 1,095.8 | 117.3 | 9.34× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,095.0 | 116.5 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.4 | 229.2 | 9.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,179.9 | 443.3 | 9.43× faster |
| linspace | 1,024 elements | 2,934.4 | 310.7 | 9.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,896.5 | 306.6 | 9.45× faster |
| linspace: dtype=float64 | 512 samples | 3,012.5 | 318.8 | 9.45× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 229.1 | 9.49× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,680.3 | 596.9 | 9.52× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,892.8 | 512.1 | 9.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,447.3 | 151.2 | 9.57× faster |
| 2D vector distance | pre-existing rows | 950.0 | 98.9 | 9.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,171.3 | 434.2 | 9.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,540.5 | 160.1 | 9.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,020.5 | 625.0 | 9.63× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 262,868.2 | 27,289.7 | 9.63× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,534.4 | 158.5 | 9.68× faster |
| isclose | 1,024 elements | 9,810.3 | 1,013.5 | 9.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 262,562.2 | 27,057.3 | 9.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,540.2 | 158.4 | 9.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,400.7 | 37,718.2 | 9.74× faster |
| isposinf | 3 elements | 1,038.1 | 106.5 | 9.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,741.4 | 37,787.7 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 625.0 | 9.77× faster |
| Array method: all | 3 elements | 646.3 | 66.2 | 9.77× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 284,930.1 | 29,097.7 | 9.79× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,571.4 | 1,179.4 | 9.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 882.0 | 89.8 | 9.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,104.5 | 417.0 | 9.84× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,567.1 | 260.2 | 9.87× faster |
| Output reuse: take | 512 × 3, float64 | 3,836.1 | 388.1 | 9.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,071.9 | 510.2 | 9.94× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,590.9 | 9,996.5 | 9.96× faster |
| Output reuse: take | 8 × 3, float64 | 980.3 | 98.3 | 9.97× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,173.8 | 117.7 | 9.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,066.7 | 306.2 | 10.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,339.7 | 533.2 | 10.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,627.6 | 162.1 | 10.04× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,717.6 | 566.9 | 10.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 604.5 | 10.13× faster |
| clip | 3 elements | 1,176.2 | 115.1 | 10.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 167.1 | 10.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,416.5 | 625.0 | 10.27× faster |
| linspace: dtype=float64 | 8 samples | 2,568.8 | 250.0 | 10.28× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,122.7 | 399.9 | 10.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,552.1 | 1,216.7 | 10.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,127.9 | 399.8 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.5 | 625.0 | 10.33× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,191.8 | 14,705.6 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,479.0 | 625.0 | 10.37× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,139.9 | 14,626.3 | 10.40× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,596.1 | 153.4 | 10.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,302.1 | 1,162.5 | 10.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,310.4 | 1,158.3 | 10.63× faster |
| roll | 1,024 elements | 3,519.8 | 328.9 | 10.70× faster |
| 3D vector length (norm) | pre-existing rows | 673.9 | 62.5 | 10.78× faster |
| linalg.norm | 3 elements | 674.4 | 62.5 | 10.79× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,599.7 | 147.3 | 10.86× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,579.0 | 24,711.4 | 10.87× faster |
| amax | 3 elements | 829.6 | 76.0 | 10.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,665.7 | 152.3 | 10.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,396.0 | 584.0 | 10.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,665.4 | 152.0 | 10.95× faster |
| 2D vector length (norm) | pre-existing rows | 674.2 | 61.5 | 10.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,179.3 | 377.4 | 11.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,168.8 | 645.8 | 11.10× faster |
| amin | 3 elements | 831.1 | 74.7 | 11.13× faster |
| sum | 3 elements | 871.6 | 78.3 | 11.14× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,036.4 | 92.8 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.5 | 11.19× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,470.4 | 4,385.0 | 11.28× faster |
| squared length | 16,384 values, stepped bool | 5,466.9 | 483.3 | 11.31× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,584.4 | 19,162.9 | 11.35× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,612.0 | 19,160.7 | 11.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.1 | 11.36× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 284,750.8 | 24,960.5 | 11.41× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 284,807.7 | 24,957.9 | 11.41× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 428,971.5 | 37,402.3 | 11.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,463.8 | 18,935.5 | 11.48× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,522.6 | 18,930.8 | 11.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 284,738.9 | 24,727.0 | 11.52× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,224.7 | 106.1 | 11.54× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,722.2 | 408.9 | 11.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,226.4 | 445.8 | 11.72× faster |
| random.randint | 3 elements | 2,211.6 | 188.3 | 11.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,005.8 | 425.9 | 11.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,593.4 | 135.4 | 11.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,032.8 | 87.5 | 11.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,558.3 | 1,233.3 | 11.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.1 | 125.0 | 11.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,533.4 | 2,325.0 | 11.84× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,681.2 | 2,325.0 | 11.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,643.7 | 2,295.8 | 12.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,743.8 | 2,295.8 | 12.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.0 | 479.5 | 12.12× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,466.8 | 12,575.3 | 12.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 250.1 | 12.16× faster |
| interp | 1,024 elements | 4,969.0 | 408.2 | 12.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,456.5 | 12,500.8 | 12.20× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,127.2 | 338.3 | 12.20× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,417.7 | 12,493.7 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,708.0 | 458.4 | 12.45× faster |
| mean | 3 elements | 1,377.5 | 110.6 | 12.45× faster |
| any | 1,024 elements | 1,494.7 | 119.6 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 458.0 | 12.51× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,911.0 | 152.6 | 12.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,073.2 | 404.4 | 12.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,148.3 | 409.2 | 12.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,145.5 | 249.9 | 12.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,771.0 | 458.1 | 12.60× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,241.6 | 2,070.8 | 12.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,149.9 | 2,056.2 | 12.72× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,373.4 | 418.9 | 12.83× faster |
| determinant | 3 × 3 | 1,428.1 | 110.6 | 12.92× faster |
| all | 3 elements | 1,050.5 | 81.2 | 12.93× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,671.8 | 16,304.0 | 13.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,564.6 | 2,035.4 | 13.05× faster |
| linalg.det | 3 × 3 | 1,445.0 | 110.7 | 13.05× faster |
| Output reuse: mean | 8 × 3, float64 | 2,032.0 | 155.0 | 13.11× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,759.7 | 16,202.8 | 13.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,227.2 | 169.6 | 13.13× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,120.0 | 313.2 | 13.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 249.9 | 13.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,947.9 | 2,041.6 | 13.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,232.3 | 168.9 | 13.21× faster |
| sum | 128 values, packed bool | 1,227.0 | 92.7 | 13.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,083.0 | 458.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,083.6 | 458.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,104.5 | 458.0 | 13.33× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,652.1 | 2,289.6 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,146.0 | 458.1 | 13.42× faster |
| Output reuse: clip | 8 × 3, float64 | 1,164.8 | 86.6 | 13.46× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,465.8 | 108.3 | 13.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 764.8 | 56.3 | 13.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,340.2 | 466.3 | 13.60× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,243.9 | 385.2 | 13.61× faster |
| sum | 16,384 values, packed bool | 4,759.8 | 347.8 | 13.68× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,759.5 | 128.3 | 13.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,437.5 | 250.0 | 13.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,266.7 | 2,262.5 | 13.82× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,845.8 | 133.4 | 13.84× faster |
| unique: return counts | 8 elements | 4,410.5 | 316.6 | 13.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| argwhere | 3 elements | 1,268.2 | 90.3 | 14.04× faster |
| roll | 3 elements | 3,295.4 | 234.4 | 14.06× faster |
| linspace | 3 elements | 2,249.7 | 159.5 | 14.10× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 60,514.4 | 4,257.7 | 14.21× faster |
| tile | 3 elements | 1,620.0 | 114.0 | 14.22× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,682.9 | 187.2 | 14.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,589.6 | 529.2 | 14.34× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,529.0 | 18,573.2 | 14.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 208.0 | 14.42× faster |
| normalize | 3 elements | 1,070.7 | 74.1 | 14.44× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 266,815.9 | 18,459.2 | 14.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,518.2 | 18,500.2 | 14.46× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,022.9 | 139.7 | 14.49× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 267,312.9 | 18,445.5 | 14.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,712.5 | 2,291.7 | 14.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,110.0 | 414.2 | 14.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,117.8 | 143.6 | 14.75× faster |
| 3D vector normalization | pre-existing rows | 1,098.0 | 74.2 | 14.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 209.0 | 14.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,162.8 | 344.0 | 15.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,027.1 | 2,262.5 | 15.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,667.0 | 375.0 | 15.11× faster |
| 2D vector normalization | pre-existing rows | 1,099.7 | 72.7 | 15.13× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,393.8 | 91.7 | 15.20× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,276.4 | 345.6 | 15.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 281,354.7 | 18,316.4 | 15.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 282,879.8 | 18,350.9 | 15.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 282,913.5 | 18,325.6 | 15.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,923.3 | 381.7 | 15.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 282,856.2 | 18,225.2 | 15.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 209.0 | 15.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,291.0 | 334.0 | 15.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,312.4 | 334.0 | 15.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,315.8 | 145.3 | 15.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,535.8 | 158.0 | 16.05× faster |
| Arguments: unique options | 8 elements | 7,349.0 | 457.7 | 16.06× faster |
| Output reuse: var | 8 × 3, float64 | 4,952.0 | 307.2 | 16.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 209.0 | 16.15× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,098.8 | 315.1 | 16.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,683.3 | 412.5 | 16.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,848.5 | 421.7 | 16.24× faster |
| Arguments: unique equal nan | 8 elements | 4,280.6 | 261.0 | 16.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,773.9 | 1,693.3 | 16.40× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 293,328.9 | 17,759.1 | 16.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,696.9 | 767.7 | 16.54× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,459.2 | 17,759.7 | 16.58× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,456.1 | 17,749.4 | 16.59× faster |
| random.seed | seed value | 1,520.0 | 90.9 | 16.71× faster |
| nanmax | 3 elements, finite/NaN | 1,538.3 | 91.5 | 16.82× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,917.0 | 292.0 | 16.84× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 292.0 | 16.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,687.5 | 333.1 | 17.08× faster |
| nanmin | 3 elements, finite/NaN | 1,541.0 | 89.6 | 17.20× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 308,588.6 | 17,789.8 | 17.35× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,500.0 | 312.5 | 17.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 990.0 | 56.2 | 17.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,310.5 | 299.3 | 17.74× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,520.4 | 11,978.5 | 18.16× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,310.1 | 620.1 | 18.24× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,636.6 | 11,877.8 | 18.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,354.0 | 292.1 | 18.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,166.5 | 279.4 | 18.49× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,370.5 | 14,024.5 | 18.49× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,525.2 | 14,024.5 | 18.51× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 264,456.6 | 14,069.6 | 18.80× faster |
| Array protocol: contains | 3 int64 elements | 955.7 | 50.8 | 18.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 264,439.8 | 14,033.3 | 18.84× faster |
| Arguments: var correction | 8 × 3, float64 | 5,116.0 | 264.5 | 19.34× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,089.6 | 666.6 | 19.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,877.9 | 146.2 | 19.69× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,393.1 | 506.2 | 20.53× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,584.9 | 10,907.7 | 20.59× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,662.5 | 10,909.0 | 20.59× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,975.6 | 10,938.0 | 20.93× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,856.0 | 10,912.7 | 20.97× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,773.3 | 10,095.1 | 21.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,005.5 | 236.0 | 21.21× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 213,153.1 | 9,957.5 | 21.41× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,450.9 | 253.2 | 21.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,270.0 | 10,088.8 | 21.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 213,145.0 | 9,884.4 | 21.56× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,910.6 | 9,894.4 | 21.62× faster |
| unique: return counts | 512 elements | 7,487.5 | 345.8 | 21.65× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,953.5 | 9,910.4 | 21.79× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,046.9 | 9,900.3 | 21.82× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,281.5 | 104.0 | 21.95× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,379.1 | 9,845.0 | 22.08× faster |
| Arguments: std correction | 8 × 3, float64 | 5,383.2 | 238.2 | 22.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,381.0 | 234.8 | 22.92× faster |
| unique | 3 elements | 3,542.1 | 153.4 | 23.09× faster |
| nansum | 3 elements, finite/NaN | 2,132.6 | 92.1 | 23.16× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,764.5 | 160.6 | 23.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,588.7 | 146.2 | 24.55× faster |
| coplanar: integer points | 576 elements | 18,362.3 | 694.8 | 26.43× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,170.7 | 156.6 | 26.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 250,121.1 | 9,128.7 | 27.40× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,170.6 | 152.1 | 27.42× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,476.7 | 9,042.2 | 27.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,116.6 | 6,304.2 | 27.78× faster |
| unique | 1,024 elements | 13,529.2 | 486.2 | 27.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,852.4 | 1,322.5 | 28.62× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,550.8 | 360.7 | 29.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,612.2 | 522.9 | 29.86× faster |
| unique: axis=0, return index | 8 × 2 | 12,785.4 | 416.7 | 30.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,802.1 | 579.2 | 30.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 333,372.6 | 10,800.5 | 30.87× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 294,702.5 | 9,535.4 | 30.91× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 294,804.0 | 9,435.3 | 31.24× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 349,830.1 | 10,720.8 | 32.63× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,076.0 | 845.9 | 33.19× faster |
| unique: axis=0, return counts | 512 × 2 | 129,108.3 | 3,879.2 | 33.28× faster |
| unique: axis=0, return counts | 8 × 2 | 14,579.1 | 425.0 | 34.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,616.7 | 4,062.5 | 35.60× faster |
| std | 3 elements | 4,749.5 | 124.2 | 38.25× faster |
| isclose | 3 elements | 7,521.7 | 194.7 | 38.63× faster |
| unique: axis=0, return index | 512 × 2 | 137,123.0 | 3,383.3 | 40.53× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,397.6 | 1,391.4 | 44.13× faster |
| var | 3 elements | 4,452.2 | 96.8 | 46.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,537.2 | 6,510.8 | 49.54× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,732.3 | 6,431.6 | 50.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,020.9 | 4,844.3 | 50.58× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,070.7 | 4,832.8 | 51.12× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,992.3 | 4,764.7 | 51.42× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,638.6 | 4,706.8 | 52.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,541.4 | 5,247.6 | 53.27× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,685.4 | 5,150.5 | 54.30× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 318,353.5 | 5,802.6 | 54.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 283,378.6 | 4,860.2 | 58.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,131.5 | 5,692.6 | 58.70× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 283,460.2 | 4,738.8 | 59.82× faster |
| allclose | 3 elements | 8,431.3 | 125.5 | 67.17× faster |
| cross | 3 elements | 9,415.3 | 78.8 | 119.53× faster |
| 3D vector cross product | pre-existing rows | 9,530.6 | 78.8 | 120.93× faster |
| Array protocol: repr | 3 int64 elements | 9,970.0 | 80.8 | 123.32× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,378.2 | 134.3 | 189.01× faster |
| coplanar | 4 points | 11,698.6 | 50.1 | 233.49× faster |
| coplanar | 1,024 points | 703,036.5 | 1,082.2 | 649.64× faster |
| get vector math | Python setting | — | 41.7 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 769.8 | — |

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
