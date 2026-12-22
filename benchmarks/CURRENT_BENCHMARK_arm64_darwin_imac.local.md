# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-22 01:13 MST on **imac.local**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2893/2905**
Output reuse at or above 2.0× NumPy: **729/854**
Median nvarray vs NumPy: **3.61× faster** · Average nvarray vs NumPy: **5.65× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 6,373.2 | 24,682.9 | 3.87× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,143.6 | 9,873.7 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 684.1 | 733.6 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.6 | 61.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 61.7 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 695.8 | 717.1 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 7,672.7 | 7,789.1 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,674.3 | 7,788.0 | 1.01× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 412.7 | 416.4 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.6 | 60.1 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.0 | 13,249.9 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,445.2 | 15,420.8 | 1.00× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,960.8 | 9,885.3 | 1.01× faster |
| asarray | 1,024 elements | 60.7 | 60.2 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,207.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 21,854.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.6 | 11,707.9 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,706.2 | 6,629.3 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,615.0 | 10,464.9 | 1.01× faster |
| arctan2 | 1,024 elements | 6,844.0 | 6,744.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,957.9 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,879.6 | 27,413.3 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 12,084.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 21,875.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,041.6 | 11,799.8 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,610.7 | 6,472.0 | 1.02× faster |
| arcsinh | 1,024 elements | 7,280.5 | 7,101.1 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,812.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,754.4 | 9,502.5 | 1.03× faster |
| arcsin | 1,024 elements | 4,527.2 | 4,408.4 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,170.4 | 6,005.5 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,885.4 | 7,660.4 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,479.0 | 13,083.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,332.9 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,625.0 | 13,187.5 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,422.5 | 5,235.1 | 1.04× faster |
| log1p | 1,024 elements | 4,590.8 | 4,426.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 9,959.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,395.5 | 10,000.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 9,208.0 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,657.5 | 9,260.0 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,002.3 | 7,660.2 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,374.9 | 8,958.0 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,776.3 | 5,512.4 | 1.05× faster |
| arccos | 1,024 elements | 4,170.3 | 3,977.3 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 217.5 | 207.2 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,567.5 | 6,232.7 | 1.05× faster |
| tan | 1,024 elements | 3,559.0 | 3,376.0 | 1.05× faster |
| Array method: reshape | 1,024 elements | 144.4 | 136.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.1 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 7,208.0 | 1.06× faster |
| sinh | 1,024 elements | 3,509.5 | 3,285.1 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 8,792.0 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,779.8 | 6,326.9 | 1.07× faster |
| arctan | 1,024 elements | 3,990.8 | 3,723.9 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,918.2 | 3,654.9 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,396.0 | 9,677.4 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,147.2 | 4,782.9 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 204.8 | 190.1 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,700.2 | 4,336.6 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.9 | 4,292.7 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,812.5 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,654.8 | 4,270.0 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,812.5 | 1.09× faster |
| exp | 1,024 elements | 2,759.2 | 2,525.6 | 1.09× faster |
| log10 | 1,024 elements | 3,580.8 | 3,277.4 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,093.2 | 995.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| log2 | 1,024 elements | 3,309.2 | 3,006.5 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.1 | 1.10× faster |
| log | 1,024 elements | 3,254.4 | 2,950.8 | 1.10× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,088.1 | 985.6 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,477.7 | 4,051.0 | 1.11× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,095.5 | 990.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,021.2 | 10,853.3 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,458.5 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.5 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,388.5 | 1,252.1 | 1.11× faster |
| expm1 | 1,024 elements | 3,244.1 | 2,919.0 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,673.1 | 2,404.8 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,093.3 | 980.8 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,083.8 | 969.8 | 1.12× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,549.5 | 3,174.3 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,081.1 | 965.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,383.3 | 58,252.7 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,717.5 | 3,310.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,708.2 | 45,773.7 | 1.13× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,119.7 | 16,879.2 | 1.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,951.3 | 1,721.2 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,341.1 | 52,116.3 | 1.14× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,244.9 | 5,482.7 | 1.14× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,711.6 | 5,878.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 151.0 | 132.0 | 1.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,956.1 | 1,709.0 | 1.14× faster |
| sin | 1,024 elements | 2,776.7 | 2,419.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,837.5 | 2,458.5 | 1.15× faster |
| cos | 1,024 elements | 2,848.7 | 2,461.9 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,500.0 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,783.3 | 1,529.2 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.1 | 500.0 | 1.17× faster |
| Array method: transpose | 3 elements | 159.7 | 136.7 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,236.2 | 37,780.8 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.5 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 6,479.4 | 1.20× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,105.5 | 89,436.4 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,721.5 | 3,073.5 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,253.1 | 1,034.6 | 1.21× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,258.6 | 89,137.7 | 1.21× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,004.2 | 12,230.2 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| arange: integer step | 10,000 elements | 1,754.3 | 1,424.4 | 1.23× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,854.0 | 11,198.4 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,342.0 | 4,260.2 | 1.25× faster |
| Array method: reshape | 3 elements | 144.5 | 115.1 | 1.26× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.4 | 80.0 | 1.26× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,557.7 | 2,829.8 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,015.6 | 11,138.0 | 1.26× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,553.0 | 2,812.8 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 458.5 | 1.27× faster |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 80.0 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 91.6 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.9 | 136.5 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 711.9 | 551.1 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.8 | 100.9 | 1.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,178.7 | 115,738.8 | 1.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,189.4 | 115,668.5 | 1.31× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.2 | 277.0 | 1.32× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 388.6 | 294.3 | 1.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,356.2 | 114,369.3 | 1.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,376.6 | 114,362.8 | 1.32× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 386.6 | 291.9 | 1.32× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,591.6 | 1,194.8 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,539.3 | 2,587.7 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 332.9 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.7 | 78.8 | 1.38× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 383.4 | 277.3 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.2 | 1,060.8 | 1.39× faster |
| zeros | 1,024 elements | 237.5 | 170.4 | 1.39× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,805.3 | 7,724.9 | 1.40× faster |
| float64 | scalar 3 | 86.8 | 61.9 | 1.40× faster |
| float64 | scalar 1,024 | 86.7 | 61.7 | 1.41× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,309.5 | 5,898.5 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 298.8 | 211.4 | 1.41× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,405.7 | 5,941.0 | 1.41× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,976.9 | 7,749.5 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,187.5 | 834.0 | 1.42× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,410.3 | 4,501.4 | 1.42× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,308.1 | 106,029.9 | 1.43× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 329.8 | 230.7 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,943.0 | 4,135.0 | 1.44× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,455.0 | 5,861.6 | 1.44× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,933.2 | 4,111.7 | 1.44× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,934.2 | 4,094.4 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,429.8 | 4,420.5 | 1.45× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,991.2 | 4,113.5 | 1.46× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.9 | 204.7 | 1.46× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,656.0 | 5,917.7 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,661.4 | 5,891.3 | 1.47× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,672.2 | 5,891.3 | 1.47× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,073.7 | 4,125.3 | 1.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,452.1 | 4,377.6 | 1.47× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,680.2 | 5,885.9 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,664.6 | 5,874.5 | 1.47× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,443.5 | 4,368.0 | 1.48× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,098.2 | 4,126.4 | 1.48× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,699.2 | 5,881.9 | 1.48× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 277.2 | 187.1 | 1.48× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,152.0 | 4,148.1 | 1.48× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,510.3 | 1,690.4 | 1.49× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,454.2 | 101,927.3 | 1.49× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,675.9 | 5,831.7 | 1.49× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,812.0 | 5,916.1 | 1.49× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,813.8 | 5,903.9 | 1.49× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,811.7 | 5,895.1 | 1.49× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,824.7 | 5,899.1 | 1.50× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,817.6 | 5,887.6 | 1.50× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,174.8 | 4,106.0 | 1.50× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,194.5 | 4,116.8 | 1.50× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 327.4 | 217.3 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,855.7 | 5,868.8 | 1.51× faster |
| sqrt | 1,024 elements | 596.4 | 392.7 | 1.52× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,873.0 | 5,832.7 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,606.6 | 1,043.6 | 1.54× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 333.8 | 216.7 | 1.54× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,513.7 | 6,172.1 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,605.8 | 1,039.7 | 1.54× faster |
| nvarray | 1,024 elements | 240.7 | 155.4 | 1.55× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 292.6 | 188.5 | 1.55× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 267.9 | 171.5 | 1.56× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,636.8 | 1,686.7 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,523.8 | 968.8 | 1.57× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 255.7 | 161.8 | 1.58× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 330.9 | 209.2 | 1.58× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 284.1 | 179.4 | 1.58× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.9 | 174.0 | 1.59× faster |
| iterable | 1,024 elements | 93.4 | 58.3 | 1.60× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 289.3 | 180.0 | 1.61× faster |
| iterable | 3 elements | 93.7 | 58.3 | 1.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,668.5 | 7,882.4 | 1.61× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 268.8 | 166.9 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 320.3 | 198.3 | 1.62× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 268.6 | 166.1 | 1.62× faster |
| maximum | 1,024 elements | 496.8 | 306.2 | 1.62× faster |
| empty | 1,024 elements | 143.2 | 87.9 | 1.63× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 318.9 | 194.7 | 1.64× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 631,214.0 | 383,309.3 | 1.65× faster |
| minimum | 1,024 elements | 496.7 | 301.1 | 1.65× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,412.2 | 380,523.3 | 1.66× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,312.9 | 1,990.1 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 630,388.6 | 376,879.9 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,310.4 | 1,975.1 | 1.68× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,292.2 | 6,736.3 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 632,054.0 | 376,918.1 | 1.68× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,397.1 | 832.1 | 1.68× faster |
| empty | 3 elements | 117.3 | 69.7 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.6 | 458.0 | 1.68× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,627.1 | 1,553.6 | 1.69× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,349.1 | 3,161.0 | 1.69× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,632.8 | 1,554.7 | 1.69× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.1 | 168.1 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,489.6 | 5,510.7 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,338.0 | 776.7 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.9 | 167.1 | 1.73× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 284.5 | 164.4 | 1.73× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,699.4 | 15,994.0 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,538.5 | 5,504.9 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,529.7 | 5,496.3 | 1.73× faster |
| sqrt out **Below 2.0×** | 512 elements | 462.5 | 266.7 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,541.3 | 5,500.2 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,484.4 | 1,431.5 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 479.5 | 1.74× faster |
| arange: integer step | 576 elements | 413.1 | 236.7 | 1.75× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 986.9 | 562.4 | 1.75× faster |
| nvarray | 3 elements | 120.5 | 68.6 | 1.76× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 198,047.0 | 112,730.9 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,846.4 | 112,543.1 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,683.9 | 4,938.8 | 1.76× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,207.3 | 112,710.0 | 1.76× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 389.5 | 221.4 | 1.76× faster |
| frombuffer.writable | 3 elements | 147.2 | 83.6 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,965.0 | 112,488.4 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.5 | 166.1 | 1.76× faster |
| Array method: copy | 1,024 elements | 336.8 | 191.1 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 147.5 | 83.4 | 1.77× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 389.9 | 219.9 | 1.77× faster |
| Array method: flatten | 1,024 elements | 343.2 | 192.9 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.0 | 583.5 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 528.9 | 295.1 | 1.79× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,540.3 | 3,091.4 | 1.79× faster |
| zeros | 3 elements | 122.8 | 68.5 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,301.7 | 1,837.8 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,735.9 | 7,083.9 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 444.8 | 247.2 | 1.80× faster |
| bitwise or | 1,024 elements | 445.6 | 247.0 | 1.80× faster |
| bitwise and | 1,024 elements | 446.0 | 247.0 | 1.81× faster |
| mean: empty rows | 576 elements | 3,534.5 | 1,940.3 | 1.82× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 390.1 | 214.1 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,296.7 | 1,806.6 | 1.82× faster |
| sin out **Below 2.0×** | 8 elements | 266.6 | 145.9 | 1.83× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,508.4 | 1,367.2 | 1.83× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,508.4 | 1,365.8 | 1.84× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 393.5 | 214.0 | 1.84× faster |
| add | 1,024 elements | 454.9 | 246.6 | 1.84× faster |
| concatenate | 1,024 elements | 704.8 | 381.9 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.8 | 156.9 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.1 | 1,166.9 | 1.86× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 385.4 | 205.9 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,032.4 | 4,823.2 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.7 | 156.3 | 1.87× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,030.8 | 4,820.5 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.5 | 156.7 | 1.87× faster |
| arange: integer step float dtype | 576 elements | 484.7 | 257.8 | 1.88× faster |
| arange: bool | 1 elements | 194.5 | 103.2 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 395.3 | 209.7 | 1.89× faster |
| ndim | 1,024 elements | 120.7 | 64.0 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 408.1 | 215.3 | 1.90× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 61,002.5 | 32,152.0 | 1.90× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 276.3 | 145.3 | 1.90× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,359.4 | 1,239.3 | 1.90× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 390.3 | 204.7 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,166.9 | 1.91× faster |
| true divide | 1,024 elements | 482.2 | 252.3 | 1.91× faster |
| divide | 1,024 elements | 483.5 | 252.9 | 1.91× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,083.6 | 1,088.6 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.7 | 308.3 | 1.92× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 816.7 | 425.0 | 1.92× faster |
| arcsinh | 3 elements | 258.9 | 134.7 | 1.92× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 768.5 | 399.5 | 1.92× faster |
| right shift | 1,024 elements | 490.1 | 254.6 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 632.9 | 327.9 | 1.93× faster |
| subtract | 1,024 elements | 453.6 | 235.0 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.0 | 241.9 | 1.93× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.8 | 425.0 | 1.93× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,535.9 | 2,865.9 | 1.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 99,194.6 | 51,329.1 | 1.93× faster |
| operator.xor | 1,024 elements | 470.8 | 242.3 | 1.94× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.2 | 241.9 | 1.94× faster |
| left shift | 1,024 elements | 458.6 | 235.2 | 1.95× faster |
| arange: bool | 2 elements | 201.5 | 103.3 | 1.95× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 769.8 | 393.3 | 1.96× faster |
| size | 3 elements | 146.7 | 74.4 | 1.97× faster |
| size | 1,024 elements | 146.8 | 74.4 | 1.97× faster |
| arcsin | 3 elements | 244.5 | 123.9 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,731.8 | 1,383.1 | 1.98× faster |
| ndim | 3 elements | 120.4 | 60.7 | 1.98× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,778.4 | 1,397.7 | 1.99× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 264.4 | 132.9 | 1.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.3 | 422.0 | 2.00× faster |
| operator.right shift | 1,024 elements | 504.8 | 252.7 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,165.9 | 1,084.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 749.9 | 375.1 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 241.6 | 120.9 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.1 | 375.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 458.1 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 379.6 | 189.4 | 2.00× faster |
| log1p | 3 elements | 245.1 | 122.1 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,729.5 | 1,357.9 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.8 | 363.9 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,741.2 | 1,362.0 | 2.01× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,528.2 | 2,743.7 | 2.01× faster |
| Output reuse: sign | 512 × 3, float64 | 987.4 | 489.5 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 726.7 | 360.2 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,737.0 | 1,355.6 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,739.4 | 1,356.6 | 2.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,742.5 | 1,356.8 | 2.02× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 317.1 | 156.8 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 290.2 | 143.3 | 2.02× faster |
| frombuffer | 1,024 elements | 164.6 | 81.1 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,586.9 | 780.8 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,179.1 | 2.03× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,550.6 | 2,725.8 | 2.04× faster |
| operator.left shift | 1,024 elements | 474.7 | 232.7 | 2.04× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,334.6 | 1,138.8 | 2.05× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 319,217.2 | 155,434.5 | 2.05× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,557.3 | 25,099.8 | 2.05× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,384.4 | 1,160.5 | 2.05× faster |
| expm1 | 3 elements | 243.0 | 118.2 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 889.2 | 432.3 | 2.06× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,169.8 | 73,436.2 | 2.06× faster |
| frombuffer | 3 elements | 165.8 | 80.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 762.7 | 370.3 | 2.06× faster |
| divmod | 1,024 elements | 5,244.1 | 2,543.6 | 2.06× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,833.1 | 888.5 | 2.06× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 364.6 | 176.6 | 2.06× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 284.7 | 137.8 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 401.4 | 194.2 | 2.07× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,833.9 | 887.1 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 302.1 | 145.9 | 2.07× faster |
| log10 | 3 elements | 243.3 | 117.5 | 2.07× faster |
| Array method: flatten | 3 elements | 174.8 | 84.4 | 2.07× faster |
| log | 3 elements | 242.9 | 117.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,083.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,555.5 | 749.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 864.8 | 416.0 | 2.08× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,735.4 | 24,881.5 | 2.08× faster |
| log2 | 3 elements | 242.8 | 116.8 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 864.4 | 415.3 | 2.08× faster |
| square | 1,024 elements | 412.9 | 198.2 | 2.08× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 319.9 | 153.4 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 552.9 | 265.1 | 2.09× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 863.9 | 414.1 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 404.1 | 193.7 | 2.09× faster |
| Output reuse: subtract | 512 × 3, float64 | 550.8 | 264.0 | 2.09× faster |
| arange | 1,024 elements | 426.8 | 204.4 | 2.09× faster |
| sinh | 3 elements | 246.4 | 117.9 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,653.4 | 790.1 | 2.09× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,456.1 | 1,173.5 | 2.09× faster |
| integer add | 1,024 elements, int64 | 447.0 | 213.6 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 316.1 | 151.0 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,654.6 | 790.3 | 2.09× faster |
| reshape | 1,024 elements | 420.9 | 201.0 | 2.09× faster |
| negative | 1,024 elements | 407.0 | 194.4 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 315.8 | 150.8 | 2.09× faster |
| bitwise invert | 1,024 elements | 401.5 | 191.7 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 316.6 | 151.1 | 2.09× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,994.2 | 72,072.4 | 2.10× faster |
| multiply | 1,024 elements | 454.9 | 216.7 | 2.10× faster |
| exp | 3 elements | 241.5 | 114.9 | 2.10× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 490.4 | 233.3 | 2.10× faster |
| Arguments: empty like shape | 8 × 3, float64 | 272.5 | 129.6 | 2.10× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,087.2 | 1,466.9 | 2.10× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,386.4 | 1,133.0 | 2.11× faster |
| Array method: copy | 3 elements | 172.5 | 81.8 | 2.11× faster |
| arctan | 3 elements | 249.0 | 118.0 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 773.1 | 366.1 | 2.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,385.6 | 1,125.8 | 2.12× faster |
| trunc | 1,024 elements | 413.0 | 194.9 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 323.1 | 152.3 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 332.9 | 2.13× faster |
| bitwise not | 1,024 elements | 407.2 | 191.4 | 2.13× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,104.1 | 1,928.2 | 2.13× faster |
| ceil | 1,024 elements | 403.3 | 189.4 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 550.8 | 258.6 | 2.13× faster |
| empty like | 3 elements | 184.4 | 86.6 | 2.13× faster |
| integer subtract | 1,024 elements, int64 | 444.2 | 208.3 | 2.13× faster |
| abs | 1,024 elements | 405.9 | 190.3 | 2.13× faster |
| invert | 1,024 elements | 401.3 | 188.1 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 577.1 | 270.2 | 2.14× faster |
| integer absolute | 1,024 elements, int64 | 406.2 | 190.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,333.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 578.4 | 270.2 | 2.14× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 141.7 | 2.15× faster |
| arctan2 | 3 elements | 264.4 | 123.1 | 2.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,756.9 | 11,018.3 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 686.8 | 318.5 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,511.9 | 1,164.6 | 2.16× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,049.6 | 70,004.7 | 2.16× faster |
| integer multiply | 1,024 elements, int64 | 720.1 | 332.9 | 2.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,149.3 | 1,914.2 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,520.5 | 5,312.5 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 475.6 | 219.2 | 2.17× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,564.8 | 1,642.1 | 2.17× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 321.4 | 148.0 | 2.17× faster |
| isinf | 1,024 elements | 394.8 | 181.7 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 673.7 | 309.9 | 2.17× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,496.7 | 7,126.9 | 2.17× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,393.5 | 1,100.4 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 269.8 | 123.9 | 2.18× faster |
| isnan | 1,024 elements | 384.8 | 176.6 | 2.18× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 359.8 | 165.0 | 2.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,151.8 | 1,903.9 | 2.18× faster |
| absolute | 1,024 elements | 410.2 | 187.9 | 2.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 350.6 | 160.6 | 2.18× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,959.4 | 45,328.4 | 2.18× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,173.3 | 1,910.0 | 2.18× faster |
| Array method: astype | 3 elements | 212.2 | 97.1 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 317.0 | 144.8 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.1 | 5,250.0 | 2.19× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 323.6 | 147.7 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 265.0 | 120.9 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 402.4 | 183.6 | 2.19× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 330.2 | 150.5 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 584.3 | 266.1 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,542.0 | 5,250.0 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 798.0 | 363.0 | 2.20× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,204.3 | 113,699.7 | 2.20× faster |
| fmax | 1,024 elements | 513.2 | 233.1 | 2.20× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,353.2 | 113,708.6 | 2.20× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,174.9 | 1,893.1 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 794.6 | 360.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,770.5 | 5,333.0 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 205.2 | 92.9 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,749.9 | 5,312.6 | 2.21× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,514.9 | 1,136.1 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.3 | 116.6 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,333.5 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,153.2 | 6,377.8 | 2.22× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,603.7 | 7,028.1 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 599.1 | 268.9 | 2.23× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,163.1 | 1,868.0 | 2.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,028.3 | 67,727.5 | 2.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 941.7 | 2.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,147.7 | 67,765.5 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.4 | 128.2 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 415.5 | 186.0 | 2.23× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,631.2 | 1,177.8 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,102.1 | 1,387.9 | 2.24× faster |
| fmin | 1,024 elements | 514.5 | 230.1 | 2.24× faster |
| integer equal | 1,024 elements, int64 | 429.9 | 192.1 | 2.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.3 | 99.8 | 2.24× faster |
| integer maximum | 1,024 elements, int64 | 505.3 | 225.8 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 505.9 | 226.0 | 2.24× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,181.5 | 67,510.7 | 2.24× faster |
| random.rand | 1,024 elements | 3,776.0 | 1,685.5 | 2.24× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,318.9 | 67,540.0 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 463.9 | 207.0 | 2.24× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 335.2 | 149.6 | 2.24× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 358.0 | 159.6 | 2.24× faster |
| concatenate | 3 elements | 392.6 | 175.0 | 2.24× faster |
| arccos | 3 elements | 232.5 | 103.6 | 2.24× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,870.4 | 1,723.1 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 978.5 | 435.5 | 2.25× faster |
| integer less | 1,024 elements, int64 | 431.0 | 191.8 | 2.25× faster |
| rint | 1,024 elements | 406.7 | 180.9 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 431.4 | 191.9 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.1 | 328.4 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,181.0 | 67,169.0 | 2.25× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 356.8 | 158.4 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 5,250.0 | 2.25× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,752.0 | 1,663.8 | 2.26× faster |
| floor | 1,024 elements | 423.2 | 187.5 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 944.7 | 418.3 | 2.26× faster |
| arange: float stop | 576 elements | 491.5 | 217.5 | 2.26× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 357.2 | 158.0 | 2.26× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,051.7 | 1,792.4 | 2.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.5 | 204.6 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 435.4 | 192.4 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,442.5 | 109,255.5 | 2.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,559.4 | 109,286.2 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,895.6 | 5,250.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 435.5 | 192.2 | 2.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,048.3 | 1,786.0 | 2.27× faster |
| Column-major output: add | 16 × 8, float64, transposed | 369.4 | 162.9 | 2.27× faster |
| integer floor divide | 1,024 elements, int64 | 1,572.4 | 692.8 | 2.27× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 367.2 | 161.8 | 2.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,053.9 | 1,784.0 | 2.27× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 357.8 | 157.4 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,969.4 | 865.6 | 2.28× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 379.1 | 166.6 | 2.28× faster |
| shape | 1,024 elements | 134.7 | 59.2 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 727.7 | 319.7 | 2.28× faster |
| shape | 3 elements | 135.3 | 59.4 | 2.28× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 347.1 | 152.3 | 2.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,760.1 | 1,649.6 | 2.28× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,524.8 | 1,106.8 | 2.28× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 364.7 | 159.8 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 362.0 | 158.4 | 2.28× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,757.4 | 1,644.4 | 2.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,064.9 | 1,778.4 | 2.29× faster |
| operator.divmod | 1,024 elements | 2,196.8 | 961.1 | 2.29× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,660.0 | 124,089.2 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 362.5 | 158.5 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 439.5 | 192.1 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,601.5 | 123,969.6 | 2.29× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,189.7 | 1,830.9 | 2.29× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 365.7 | 159.7 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 417.8 | 182.3 | 2.29× faster |
| sin | 3 elements | 234.7 | 102.4 | 2.29× faster |
| cos | 3 elements | 235.2 | 102.6 | 2.29× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 362.1 | 157.9 | 2.29× faster |
| Column-major output: add | 16 × 8, int64, transposed | 366.8 | 159.9 | 2.29× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 386.1 | 168.3 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 678.1 | 295.4 | 2.30× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 366.9 | 159.8 | 2.30× faster |
| tan | 3 elements | 235.1 | 102.3 | 2.30× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,516.6 | 1,094.3 | 2.30× faster |
| Array method: min | 1,024 elements | 466.5 | 202.8 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 510.1 | 221.7 | 2.30× faster |
| Array method: max | 1,024 elements | 467.0 | 202.9 | 2.30× faster |
| atleast 1d | 1,024 elements | 162.8 | 70.7 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.9 | 400.0 | 2.30× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 368.8 | 160.1 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 677.4 | 294.1 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 699.2 | 303.4 | 2.30× faster |
| operator.floordiv | 1,024 elements | 1,584.3 | 687.1 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 702.1 | 304.2 | 2.31× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,431.2 | 100,235.4 | 2.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,145.9 | 40,756.7 | 2.31× faster |
| atleast 1d | 3 elements | 162.7 | 70.4 | 2.31× faster |
| Array protocol: unpickle | 3 int64 elements | 1,947.8 | 842.7 | 2.31× faster |
| copysign | 3 elements | 263.4 | 114.0 | 2.31× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.8 | 182.4 | 2.31× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,852.8 | 1,664.7 | 2.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,168.1 | 40,672.4 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 598.0 | 258.1 | 2.32× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,726.9 | 1,177.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.2 | 314.3 | 2.32× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,037.4 | 2,173.6 | 2.32× faster |
| Output reuse: signbit | 512 × 3, float64 | 325.4 | 140.4 | 2.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,153.2 | 104,049.8 | 2.32× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,663.6 | 2,012.2 | 2.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,249.3 | 40,590.7 | 2.32× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 369.2 | 159.0 | 2.32× faster |
| where(condition): 2d | 8 × 2 | 435.5 | 187.5 | 2.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,916.3 | 103,722.1 | 2.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,273.8 | 40,586.0 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 631.2 | 271.6 | 2.32× faster |
| fmin.different | 1,024 elements | 494.7 | 212.8 | 2.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.3 | 158.9 | 2.32× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 331.4 | 142.5 | 2.33× faster |
| integer divmod | 1,024 elements, int64 | 2,183.3 | 938.6 | 2.33× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 367.4 | 157.9 | 2.33× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,001.4 | 104,006.8 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.7 | 262.9 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,207.9 | 2.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 369.3 | 158.6 | 2.33× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,891.2 | 1,669.9 | 2.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,326.0 | 103,949.9 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.7 | 262.4 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,250.1 | 2.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,040.4 | 103,713.6 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 620.4 | 265.8 | 2.33× faster |
| integer remainder | 3 elements, int64 | 255.0 | 109.3 | 2.33× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,290.3 | 1,837.6 | 2.33× faster |
| isinf | 3 elements | 238.9 | 102.3 | 2.34× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 368.8 | 157.9 | 2.34× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 549.8 | 235.4 | 2.34× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 233,998.1 | 100,189.0 | 2.34× faster |
| Output reuse: radians | 8 × 3, float64 | 223.9 | 95.8 | 2.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,099.7 | 103,637.6 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.6 | 313.0 | 2.34× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 369.9 | 158.1 | 2.34× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 374.5 | 160.0 | 2.34× faster |
| isfinite | 1,024 elements | 378.5 | 161.6 | 2.34× faster |
| Column-major output: less | 16 × 8, float64, transposed | 374.7 | 159.9 | 2.34× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,560.1 | 4,932.9 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 735.7 | 313.6 | 2.35× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 243,956.0 | 103,992.2 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 985.2 | 419.9 | 2.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 243,734.5 | 103,723.9 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 4,167.0 | 2.35× faster |
| Column-major output: square | 16 × 8, float64, transposed | 337.0 | 143.3 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 447.2 | 190.0 | 2.35× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,565.4 | 4,913.5 | 2.35× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,654.7 | 4,946.3 | 2.36× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,558.5 | 4,905.0 | 2.36× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,557.7 | 4,903.3 | 2.36× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,773.3 | 1,600.7 | 2.36× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,918.8 | 219,228.8 | 2.36× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,062.8 | 2,143.8 | 2.36× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 398.9 | 168.9 | 2.36× faster |
| reshape | 3 elements | 432.6 | 183.1 | 2.36× faster |
| integer operator.less | 1,024 elements, int64 | 448.6 | 189.9 | 2.36× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,654.9 | 4,932.8 | 2.36× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,563.4 | 4,893.0 | 2.36× faster |
| integer mod | 3 elements, int64 | 255.0 | 107.9 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,459.0 | 4,000.0 | 2.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.2 | 189.9 | 2.37× faster |
| signbit | 3 elements | 235.4 | 99.5 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 959.0 | 405.2 | 2.37× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,571.5 | 4,888.4 | 2.37× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,645.9 | 4,918.9 | 2.37× faster |
| isnan | 3 elements | 238.3 | 100.6 | 2.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.8 | 135.4 | 2.37× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 337.7 | 142.5 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 3,979.5 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 634.3 | 267.4 | 2.37× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,638.2 | 4,906.0 | 2.37× faster |
| Output reuse: divmod | 8 × 3, float64 | 772.9 | 325.6 | 2.37× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,641.2 | 4,903.6 | 2.37× faster |
| array | 3 elements | 220.1 | 92.7 | 2.37× faster |
| fromiter | 3 elements | 360.8 | 152.0 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.3 | 190.4 | 2.37× faster |
| signbit | 1,024 elements | 363.3 | 152.9 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 709.3 | 298.5 | 2.38× faster |
| isfinite | 3 elements | 243.0 | 102.2 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.0 | 327.0 | 2.38× faster |
| count nonzero | 16,384 values, packed bool | 756.5 | 317.9 | 2.38× faster |
| squared length | 16,384 values, packed bool | 755.3 | 317.4 | 2.38× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,750.9 | 6,614.3 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 336.7 | 141.3 | 2.38× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,884.7 | 7,067.3 | 2.39× faster |
| integer operator.invert | 1,024 elements, int64 | 428.0 | 179.0 | 2.39× faster |
| integer operator.greater | 1,024 elements, int64 | 453.9 | 189.8 | 2.39× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 517,324.7 | 216,300.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 534.0 | 223.2 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,169.4 | 9,260.6 | 2.39× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,026.4 | 2,099.5 | 2.39× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,662.6 | 4,870.8 | 2.39× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,035.5 | 2,101.7 | 2.40× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 519,070.5 | 216,536.6 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.7 | 237.6 | 2.40× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,660.3 | 1,944.0 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.6 | 326.0 | 2.40× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 519,615.3 | 216,684.8 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 336.4 | 140.1 | 2.40× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 339.9 | 141.5 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,185.1 | 909.4 | 2.40× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,189.0 | 62,842.4 | 2.41× faster |
| pow | 3 elements | 270.3 | 112.3 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 722.3 | 300.1 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,339.7 | 62,867.1 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 738.6 | 306.8 | 2.41× faster |
| power | 3 elements | 270.3 | 112.3 | 2.41× faster |
| integer floor divide | 3 elements, int64 | 255.0 | 105.8 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.9 | 237.3 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.5 | 190.0 | 2.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 475.8 | 197.2 | 2.41× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,604.9 | 1,907.5 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 956.5 | 396.2 | 2.41× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 690.1 | 285.4 | 2.42× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,127.5 | 2,946.0 | 2.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,291.4 | 1,773.6 | 2.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,899.0 | 1,610.7 | 2.42× faster |
| copy | 1,024 elements | 449.5 | 185.5 | 2.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 362,233.0 | 149,269.9 | 2.43× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,282.3 | 1,763.2 | 2.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,998.1 | 125,148.4 | 2.43× faster |
| arange: descending float | 576 elements | 532.6 | 219.2 | 2.43× faster |
| Arguments: fromiter count | 8 Python integers | 423.3 | 174.2 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,305.8 | 125,148.7 | 2.43× faster |
| arange: fractional step | 576 elements | 533.4 | 219.4 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.9 | 247.1 | 2.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,714.6 | 1,526.6 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.3 | 324.9 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 353.2 | 144.9 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 348.5 | 142.9 | 2.44× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,580.0 | 125,155.4 | 2.44× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,627.9 | 125,115.8 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 728.5 | 298.2 | 2.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,708.1 | 1,517.5 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,371.0 | 560.6 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,718.6 | 1,519.2 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 353.0 | 144.2 | 2.45× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,333.0 | 95,674.7 | 2.45× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,812.9 | 5,228.3 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 728.5 | 297.2 | 2.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,442.9 | 95,628.1 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,122.3 | 9,023.0 | 2.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,727.4 | 1,519.5 | 2.45× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,606.5 | 1,877.5 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 245.4 | 100.0 | 2.45× faster |
| empty like | 1,024 elements | 211.5 | 86.0 | 2.46× faster |
| normalize | 1,024 elements | 1,487.4 | 605.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 488.9 | 198.8 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,054.8 | 6,522.7 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.1 | 271.2 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 494.4 | 200.4 | 2.47× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 406.1 | 164.5 | 2.47× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,906.9 | 21,403.9 | 2.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 703.2 | 284.5 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.8 | 270.3 | 2.47× faster |
| operator.divmod | 3 elements | 618.4 | 249.5 | 2.48× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,109.0 | 850.8 | 2.48× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,123.2 | 6,503.1 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 718.1 | 289.6 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 788.4 | 317.7 | 2.48× faster |
| degrees | 3 elements | 229.2 | 92.4 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 233.2 | 2.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 362,239.1 | 145,868.8 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 437.5 | 2.49× faster |
| arange: integer step float dtype | 10,000 elements | 3,547.4 | 1,426.9 | 2.49× faster |
| rad2deg | 3 elements | 229.0 | 92.1 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 734.2 | 294.6 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 509.7 | 204.4 | 2.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 364,110.8 | 145,850.9 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 589.8 | 236.2 | 2.50× faster |
| deg2rad | 3 elements | 228.9 | 91.6 | 2.50× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 395,908.4 | 158,284.8 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 333.1 | 2.50× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 364,255.3 | 145,536.1 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 792.3 | 316.2 | 2.51× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,977.1 | 21,532.5 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,363.7 | 6,127.1 | 2.51× faster |
| radians | 3 elements | 229.1 | 91.4 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,818.2 | 724.9 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 792.8 | 315.9 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,061.5 | 1,219.4 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,833.6 | 2.51× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.4 | 101.7 | 2.51× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,605.3 | 1,832.7 | 2.51× faster |
| bitwise invert | 3 elements | 229.7 | 91.4 | 2.51× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 613.9 | 243.8 | 2.52× faster |
| integer divmod | 3 elements, int64 | 598.7 | 237.6 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 593.6 | 235.4 | 2.52× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,107.1 | 835.2 | 2.52× faster |
| squared distance | 1,024 elements | 972.2 | 385.1 | 2.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,900.7 | 3,913.1 | 2.53× faster |
| logical and | 3 elements | 258.8 | 102.3 | 2.53× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,648.2 | 1,836.4 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,875.0 | 2.53× faster |
| around.decimals | 1,024 elements | 2,006.2 | 791.9 | 2.53× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 393.7 | 155.3 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 702.1 | 276.7 | 2.54× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,828.1 | 719.6 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 683.1 | 268.9 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 730.3 | 287.4 | 2.54× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,431.9 | 88,699.6 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 265.0 | 104.2 | 2.54× faster |
| square | 3 elements | 241.4 | 94.9 | 2.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,921.6 | 88,750.2 | 2.55× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.0 | 718.7 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 689.6 | 270.8 | 2.55× faster |
| Arguments: interp period | 512 elements | 9,831.3 | 3,858.3 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 733.7 | 287.8 | 2.55× faster |
| maximum | 3 elements | 259.5 | 101.7 | 2.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.8 | 400.0 | 2.55× faster |
| copysign | 1,024 elements | 711.1 | 278.5 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 582.0 | 227.9 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.1 | 225.9 | 2.55× faster |
| round.decimals | 1,024 elements | 2,006.2 | 785.2 | 2.56× faster |
| minimum | 3 elements | 259.6 | 101.6 | 2.56× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,750.0 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.2 | 265.0 | 2.56× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,647.8 | 6,121.0 | 2.56× faster |
| bitwise not | 3 elements | 233.1 | 91.2 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.9 | 232.1 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 713.2 | 278.6 | 2.56× faster |
| count nonzero | 3 elements | 166.5 | 65.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 523.7 | 204.5 | 2.56× faster |
| invert | 3 elements | 232.2 | 90.7 | 2.56× faster |
| Array protocol: pickle | 3 int64 elements | 2,815.0 | 1,097.7 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,454.2 | 566.7 | 2.57× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,719.1 | 88,710.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.5 | 1,833.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 690.1 | 268.6 | 2.57× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,822.1 | 709.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 584.0 | 227.2 | 2.57× faster |
| atleast 2d | 3 elements | 307.3 | 119.5 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 539.1 | 209.6 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.0 | 262.0 | 2.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,403.8 | 88,712.1 | 2.57× faster |
| hypot | 3 elements | 256.0 | 99.4 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,976.1 | 767.3 | 2.58× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,135.7 | 6,652.1 | 2.58× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,110.0 | 6,641.7 | 2.58× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,439.9 | 88,658.9 | 2.58× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,671.0 | 88,711.8 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 763.7 | 296.2 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 630.0 | 244.4 | 2.58× faster |
| transpose | 1 × 3 | 253.2 | 98.2 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.6 | 262.0 | 2.58× faster |
| transpose | 16 × 64 | 253.1 | 98.1 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,875.0 | 2.58× faster |
| unravel index | 3 elements | 480.0 | 185.8 | 2.58× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 343.7 | 133.0 | 2.58× faster |
| isscalar | 1,024 elements | 468.8 | 181.4 | 2.58× faster |
| atleast 2d | 1,024 elements | 311.0 | 120.3 | 2.59× faster |
| isscalar | 3 elements | 467.8 | 180.8 | 2.59× faster |
| arange: descending float | 10,000 elements | 3,602.7 | 1,391.8 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,272.6 | 117,542.3 | 2.59× faster |
| arange: fractional step | 10,000 elements | 3,603.6 | 1,390.8 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 688.1 | 265.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 541.4 | 208.8 | 2.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,980.4 | 88,631.4 | 2.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 230,057.5 | 88,659.8 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 681.5 | 262.5 | 2.60× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,833.5 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 580.7 | 223.1 | 2.60× faster |
| squared length | 128 values, packed bool | 155.1 | 59.6 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,062.5 | 792.0 | 2.60× faster |
| integer abs | 3 elements, int64 | 231.5 | 88.9 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 597.0 | 229.2 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 577.0 | 221.4 | 2.61× faster |
| integer absolute | 3 elements, int64 | 231.7 | 88.9 | 2.61× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 305,979.7 | 117,307.9 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 600.9 | 230.3 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 707.7 | 271.2 | 2.61× faster |
| sign | 1,024 elements | 978.1 | 374.3 | 2.61× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 304,972.6 | 116,690.0 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.5 | 220.9 | 2.61× faster |
| integer negative | 3 elements, int64 | 229.8 | 87.8 | 2.62× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,307.1 | 3,938.0 | 2.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,345.8 | 5,862.5 | 2.62× faster |
| integer remainder | 1,024 elements, int64 | 1,787.0 | 682.7 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.9 | 221.8 | 2.62× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 98,477,555.5 | 37,607,000.0 | 2.62× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,419.7 | 115,981.6 | 2.62× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,520.6 | 1,339.7 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.5 | 219.7 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 523.6 | 199.2 | 2.63× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.2 | 77.3 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 605.8 | 230.3 | 2.63× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 585.3 | 222.4 | 2.63× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 666,466.6 | 253,181.8 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,581.3 | 5,918.8 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 581.1 | 220.5 | 2.63× faster |
| rint | 3 elements | 236.9 | 89.9 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 525.4 | 199.4 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.7 | 218.1 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 704.1 | 266.6 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.1 | 219.4 | 2.64× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 255.6 | 96.7 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.4 | 226.9 | 2.65× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 665.5 | 251.5 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.7 | 217.8 | 2.65× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.1 | 268.1 | 2.65× faster |
| integer operator.power | 1,024 elements, int64 | 1,793.5 | 677.1 | 2.65× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,592.4 | 106,969.8 | 2.65× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,230.9 | 1,972.9 | 2.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.4 | 95.8 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,130.0 | 802.2 | 2.66× faster |
| unravel index | 1,024 elements | 1,901.0 | 715.6 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.8 | 217.1 | 2.66× faster |
| sign | 3 elements | 236.3 | 88.9 | 2.66× faster |
| integer mod | 1,024 elements, int64 | 1,798.0 | 676.5 | 2.66× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,653.9 | 622.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 708.5 | 266.3 | 2.66× faster |
| vstack | 1,024 elements | 1,493.6 | 561.4 | 2.66× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,620.3 | 106,442.3 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.9 | 86.3 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,375.0 | 2.67× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,861.0 | 1,072.8 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 584.3 | 219.1 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 586.9 | 220.1 | 2.67× faster |
| in-place power | 1,024 elements | 666.9 | 250.0 | 2.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,358.3 | 5,754.2 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,626.3 | 609.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 709.3 | 265.6 | 2.67× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,536,180.5 | 10,311,389.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.7 | 233.4 | 2.67× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,452.1 | 7,278.9 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.8 | 237.1 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.4 | 232.4 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,042.0 | 3,375.0 | 2.68× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 285,341.7 | 106,467.9 | 2.68× faster |
| bincount | 3 elements | 245.4 | 91.6 | 2.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,476.9 | 106,501.0 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 600.8 | 224.0 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 715.3 | 266.6 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,429.4 | 6,118.0 | 2.69× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,246.7 | 35,094.9 | 2.69× faster |
| searchsorted | 1,024 elements | 8,144.2 | 3,031.6 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 702.0 | 261.1 | 2.69× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,944.6 | 4,440.3 | 2.69× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 391.9 | 145.6 | 2.69× faster |
| diag | 32 elements | 898.1 | 333.5 | 2.69× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 817.1 | 303.4 | 2.69× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,932.6 | 4,431.0 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.4 | 233.2 | 2.69× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,360.6 | 34,991.9 | 2.70× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,056.2 | 391.6 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 577.0 | 213.9 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 213.2 | 2.70× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 246.6 | 91.2 | 2.70× faster |
| integer maximum | 3 elements, int64 | 253.0 | 93.6 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 629.2 | 232.6 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 578.8 | 213.8 | 2.71× faster |
| linalg.norm | 1,024 elements | 840.7 | 310.2 | 2.71× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 817.1 | 301.2 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.9 | 231.4 | 2.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 875.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.4 | 231.1 | 2.71× faster |
| fabs | 3 elements | 240.1 | 88.4 | 2.71× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 577.1 | 212.0 | 2.72× faster |
| trunc | 3 elements | 241.4 | 88.6 | 2.72× faster |
| Output reuse: square | 8 × 3, float64 | 208.8 | 76.7 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 10,307.9 | 3,784.5 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.9 | 232.9 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 729.0 | 267.4 | 2.73× faster |
| Output reuse: mean | 512 × 3, float64 | 5,194.7 | 1,905.2 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 744.0 | 272.8 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 231.3 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 10,324.2 | 3,784.7 | 2.73× faster |
| integer minimum | 3 elements, int64 | 253.2 | 92.8 | 2.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 236.8 | 86.7 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 725.1 | 265.3 | 2.73× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,316.7 | 481.2 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.9 | 232.7 | 2.74× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,022.4 | 739.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,666.5 | 3,166.5 | 2.74× faster |
| sqrt | 3 elements | 226.3 | 82.6 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.8 | 213.9 | 2.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,811.1 | 661.2 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 598.1 | 218.3 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,998.2 | 728.5 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.4 | 216.0 | 2.74× faster |
| operator.floordiv | 3 elements | 270.1 | 98.4 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 721.4 | 262.9 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 602.2 | 219.4 | 2.74× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,059.3 | 1,113.5 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 759.9 | 276.5 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.4 | 231.1 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.5 | 3,167.0 | 2.75× faster |
| column stack | 3 elements | 1,077.2 | 391.5 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 634.9 | 230.5 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 764.2 | 277.3 | 2.76× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,023.5 | 1,097.3 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 730.1 | 265.0 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 605.5 | 219.6 | 2.76× faster |
| absolute | 3 elements | 233.6 | 84.7 | 2.76× faster |
| arange | 3 elements | 260.2 | 94.3 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 741.0 | 268.6 | 2.76× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,865.4 | 1,400.7 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,627.8 | 589.8 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.0 | 217.0 | 2.76× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 554.1 | 200.6 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 606.0 | 219.4 | 2.76× faster |
| abs | 3 elements | 234.2 | 84.7 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.4 | 230.1 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.4 | 230.5 | 2.77× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 392.3 | 141.7 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 206.7 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,779.8 | 641.8 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.2 | 209.5 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.3 | 209.6 | 2.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.9 | 545.9 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,781.5 | 639.3 | 2.79× faster |
| Output reuse: floor | 8 × 3, float64 | 208.9 | 74.9 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.8 | 229.8 | 2.79× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,886.0 | 3,175.1 | 2.80× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 589.5 | 210.5 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 631.0 | 225.3 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.7 | 208.3 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| fmin | 3 elements | 274.4 | 97.8 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.4 | 208.7 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.0 | 207.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,940.6 | 689.6 | 2.81× faster |
| flip | 3 elements | 273.0 | 97.0 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.6 | 208.3 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.9 | 886.4 | 2.82× faster |
| ix | 1,024 elements | 1,302.0 | 462.1 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.4 | 886.4 | 2.82× faster |
| flip | 1,024 elements | 273.5 | 97.1 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.1 | 886.2 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.6 | 886.4 | 2.82× faster |
| Output reuse: rint | 8 × 3, float64 | 202.6 | 71.9 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 236.9 | 84.0 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 722.8 | 256.2 | 2.82× faster |
| diagonal | 1 × 3 | 402.9 | 142.7 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 768.6 | 272.1 | 2.82× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 612.7 | 216.8 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,397.5 | 1,202.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 738.0 | 261.1 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,074.8 | 81,026.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,503.3 | 885.4 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,768.8 | 80,915.9 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,968.1 | 695.8 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 238.0 | 84.1 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.3 | 222.0 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 267.4 | 94.4 | 2.83× faster |
| Output reuse: concatenate | 8 × 3, float64 | 528.0 | 186.4 | 2.83× faster |
| diagonal | 32 × 32 | 405.8 | 143.2 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,521.0 | 3,708.0 | 2.84× faster |
| fmax | 3 elements | 274.5 | 96.7 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,392.9 | 1,194.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 3D vector component-wise division | pre-existing rows | 266.3 | 93.7 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 680.9 | 239.6 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,033.2 | 715.3 | 2.84× faster |
| negative | 3 elements | 234.8 | 82.5 | 2.84× faster |
| Array method: astype | 1,024 elements | 649.6 | 228.2 | 2.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.4 | 73.5 | 2.85× faster |
| Output reuse: abs | 8 × 3, float64 | 210.4 | 73.9 | 2.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 594.2 | 208.4 | 2.85× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 592.2 | 207.7 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 897.9 | 314.5 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.4 | 246.8 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.8 | 245.8 | 2.86× faster |
| Output reuse: negative | 8 × 3, float64 | 212.5 | 74.3 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 236.8 | 82.7 | 2.86× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 592.6 | 207.0 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,097.8 | 730.6 | 2.87× faster |
| broadcast arrays | 3 elements | 751.9 | 261.4 | 2.88× faster |
| nonzero | 3 elements | 347.8 | 120.8 | 2.88× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 674.0 | 234.0 | 2.88× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,038.5 | 360.0 | 2.88× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,162.7 | 402.9 | 2.89× faster |
| column stack | 1,024 elements | 1,870.3 | 648.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,256.5 | 781.7 | 2.89× faster |
| around.decimals | 3 elements | 1,505.5 | 521.6 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.0 | 3,500.0 | 2.89× faster |
| squeeze | 1 × 3 | 199.6 | 69.1 | 2.89× faster |
| Output reuse: right shift | 512 × 3, int64 | 594.0 | 205.4 | 2.89× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 862.7 | 298.3 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,751.5 | 951.2 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 710.1 | 245.4 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,042.2 | 360.0 | 2.89× faster |
| Array method: sum | 1,024 elements | 570.2 | 196.9 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 234.5 | 2.90× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,122.3 | 3,490.8 | 2.90× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,861.7 | 1,331.7 | 2.90× faster |
| round.decimals | 3 elements | 1,452.1 | 500.3 | 2.90× faster |
| positive | 3 elements | 233.0 | 80.2 | 2.90× faster |
| integer positive | 3 elements, int64 | 232.8 | 80.2 | 2.90× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,134.3 | 3,487.5 | 2.91× faster |
| logical not | 3 elements | 235.2 | 80.8 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.4 | 238.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 714.7 | 245.6 | 2.91× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,726.4 | 3,683.6 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.9 | 237.6 | 2.92× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,556.8 | 2,931.6 | 2.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,584.0 | 3,624.9 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 792.0 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 432.9 | 148.1 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,312.5 | 790.9 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 658.3 | 225.0 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,818.9 | 963.4 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.9 | 233.7 | 2.93× faster |
| logical xor | 3 elements | 256.6 | 87.6 | 2.93× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,563.6 | 2,923.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.6 | 884.8 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.7 | 885.4 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.3 | 884.4 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.3 | 884.1 | 2.94× faster |
| bool | scalar 1,024 | 167.0 | 56.8 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.7 | 884.1 | 2.94× faster |
| bool | scalar 3 | 166.8 | 56.7 | 2.94× faster |
| ix | 3 elements | 1,301.1 | 441.3 | 2.95× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,945.6 | 1,336.6 | 2.95× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,650.2 | 2,929.7 | 2.95× faster |
| Output reuse: positive | 8 × 3, float64 | 214.4 | 72.6 | 2.95× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,417.0 | 1,834.0 | 2.95× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,017.5 | 1,698.0 | 2.95× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,417.0 | 1,833.1 | 2.96× faster |
| logical and: int64 / float scalar | 576 elements | 1,026.2 | 347.1 | 2.96× faster |
| fliplr | 3 elements | 234.7 | 79.4 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,461.4 | 1,170.4 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 757.8 | 256.2 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 4,604.5 | 2.96× faster |
| logical and: int64 / float scalar first | 576 elements | 1,025.5 | 346.4 | 2.96× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,116.8 | 714.9 | 2.96× faster |
| fliplr | 1,024 elements | 234.8 | 79.3 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,049.8 | 2,717.3 | 2.96× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,597.5 | 2,901.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,708.5 | 4,625.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 740.1 | 249.7 | 2.96× faster |
| random.uniform | 1,024 elements | 5,114.1 | 1,724.9 | 2.96× faster |
| floor | 3 elements | 232.4 | 78.4 | 2.97× faster |
| broadcast arrays | 1,024 elements | 750.3 | 252.9 | 2.97× faster |
| matmul | 1,024 elements | 656.9 | 221.1 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 229.5 | 2.97× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.6 | 120.3 | 2.97× faster |
| dot | 1,024 elements | 504.3 | 169.6 | 2.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 601.9 | 202.5 | 2.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,392.9 | 1,140.9 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 764.8 | 257.2 | 2.97× faster |
| true divide | 3 elements | 249.2 | 83.8 | 2.98× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,881.9 | 5,672.2 | 2.98× faster |
| Output reuse: clip | 512 × 3, float64 | 2,181.6 | 732.6 | 2.98× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.7 | 309.1 | 2.98× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.8 | 309.1 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.1 | 231.3 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 686.0 | 230.1 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 241.3 | 80.9 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 723.3 | 242.5 | 2.98× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,967.1 | 993.9 | 2.99× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,023.9 | 1,682.6 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.4 | 231.1 | 2.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,398.1 | 1,137.2 | 2.99× faster |
| in-place left shift | 1,024 elements | 625.0 | 209.0 | 2.99× faster |
| Output reuse: vecdot | 8 × 3, float64 | 544.8 | 182.1 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 730.8 | 244.1 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.1 | 228.2 | 2.99× faster |
| arange: float dtype | 576 elements | 473.5 | 158.1 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| divide | 3 elements | 249.5 | 83.2 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.6 | 153.6 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.0 | 231.8 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 3,417.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,251.3 | 750.5 | 3.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.1 | 3,000.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 451.8 | 150.4 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 740.4 | 246.4 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 17,104.8 | 5,688.4 | 3.01× faster |
| logical or | 3 elements | 259.3 | 86.2 | 3.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,863.6 | 950.8 | 3.01× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 630.9 | 209.5 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 774.7 | 256.8 | 3.02× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,026.4 | 1,664.0 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.8 | 230.5 | 3.02× faster |
| inner | 1,024 elements | 618.4 | 204.4 | 3.03× faster |
| add | 3 elements | 258.2 | 85.3 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 694.5 | 229.5 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 244.1 | 80.6 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.5 | 750.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,416.0 | 3.03× faster |
| subtract | 3 elements | 256.7 | 84.7 | 3.03× faster |
| Arguments: unique equal nan | 512 elements | 7,422.9 | 2,450.0 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.1 | 228.2 | 3.03× faster |
| Output reuse: sign | 8 × 3, float64 | 217.7 | 71.7 | 3.04× faster |
| diag | 3 elements | 649.2 | 213.5 | 3.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 2,958.0 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.8 | 239.3 | 3.05× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 615.0 | 201.8 | 3.05× faster |
| ceil | 3 elements | 232.4 | 76.2 | 3.05× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,025.9 | 1,648.3 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,811.5 | 921.9 | 3.05× faster |
| multiply | 3 elements | 256.8 | 84.1 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,813.6 | 921.5 | 3.05× faster |
| diff | 1,024 elements | 1,355.2 | 443.5 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 791.0 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 696.5 | 227.9 | 3.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 214.9 | 70.3 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,934.9 | 632.2 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,396.0 | 4,375.0 | 3.06× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,352.8 | 1,419.6 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,237.5 | 729.5 | 3.07× faster |
| integer operator.absolute | 3 elements, int64 | 243.6 | 79.3 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 739.0 | 240.5 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.0 | 2,813.1 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 716.8 | 3.08× faster |
| integer add | 3 elements, int64 | 247.3 | 80.2 | 3.08× faster |
| eye | 32 × 32 | 975.6 | 316.3 | 3.08× faster |
| linalg.det | 32 × 32 | 4,832.6 | 1,564.7 | 3.09× faster |
| determinant | 32 × 32 | 4,836.9 | 1,564.9 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.6 | 714.8 | 3.09× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,802.7 | 4,781.6 | 3.10× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,117.5 | 683.6 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.1 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 751.0 | 241.5 | 3.11× faster |
| floor divide | 3 elements | 265.7 | 85.3 | 3.11× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,920.4 | 3,184.1 | 3.12× faster |
| integer pow | 3 elements, int64 | 254.0 | 81.4 | 3.12× faster |
| distance | 1,024 elements | 1,322.5 | 423.7 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,185.6 | 7,096.8 | 3.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.6 | 72.4 | 3.13× faster |
| integer power | 3 elements, int64 | 255.4 | 81.6 | 3.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,838.9 | 2,821.3 | 3.13× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.7 | 566.8 | 3.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,860.7 | 2,821.1 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,500.2 | 795.9 | 3.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 2,770.6 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,081.0 | 2,250.5 | 3.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,898.2 | 1,873.4 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,895.7 | 2,818.7 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 792.0 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,897.1 | 2,818.4 | 3.16× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,777.3 | 562.5 | 3.16× faster |
| Output reuse: amax | 512 × 3, float64 | 6,579.9 | 2,082.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 762.4 | 241.2 | 3.16× faster |
| hypot | 1,024 elements | 2,274.0 | 719.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 790.9 | 3.16× faster |
| frombuffer.offset | 3 elements | 331.2 | 104.6 | 3.17× faster |
| hstack | 1,024 elements | 1,154.8 | 364.5 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 726.2 | 228.5 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 916.0 | 3.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,771.3 | 556.1 | 3.18× faster |
| 2D vector unary plus | pre-existing rows | 243.3 | 76.3 | 3.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 983.3 | 308.3 | 3.19× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,455.0 | 1,396.2 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,318.0 | 724.3 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 330.7 | 103.3 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,164.5 | 1,924.7 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,547.2 | 795.1 | 3.20× faster |
| integer operator.positive | 3 elements, int64 | 243.6 | 76.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.1 | 1,417.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 666.9 | 208.0 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,857.0 | 3,384.4 | 3.21× faster |
| integer less | 3 elements, int64 | 255.1 | 79.5 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,494.5 | 777.2 | 3.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,819.0 | 566.5 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 357.0 | 111.1 | 3.21× faster |
| integer not equal | 3 elements, int64 | 254.5 | 79.2 | 3.21× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 107,972.7 | 33,599.8 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,010.6 | 2,803.4 | 3.21× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,018.0 | 33,574.4 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 731.8 | 227.4 | 3.22× faster |
| fmin.different | 3 elements | 255.6 | 79.4 | 3.22× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 749.9 | 3.22× faster |
| integer equal | 3 elements, int64 | 254.1 | 78.9 | 3.22× faster |
| bitwise xor | 3 elements | 253.6 | 78.7 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 245.2 | 76.0 | 3.22× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,823.6 | 565.2 | 3.23× faster |
| sort | 3 elements, non-monotonic | 529.0 | 163.9 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,057.0 | 2,805.3 | 3.23× faster |
| random.rand | 3 elements | 360.0 | 111.5 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 916.0 | 3.23× faster |
| integer less equal | 3 elements, int64 | 256.2 | 79.3 | 3.23× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,007.1 | 33,407.8 | 3.23× faster |
| bitwise or | 3 elements | 253.4 | 78.3 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,918.2 | 3,374.3 | 3.24× faster |
| bitwise and | 3 elements | 253.7 | 78.3 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,025.2 | 33,354.6 | 3.24× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,560.3 | 790.5 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,500.0 | 4,167.0 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 731.9 | 225.9 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,409.0 | 743.5 | 3.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,837.5 | 566.7 | 3.24× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 291.7 | 3.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 380.9 | 117.4 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,458.0 | 4,145.5 | 3.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,604.5 | 1,417.0 | 3.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 380.9 | 117.2 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,328.1 | 6,557.7 | 3.25× faster |
| array | 1,024 elements | 20,038.1 | 6,159.3 | 3.25× faster |
| integer multiply | 3 elements, int64 | 252.8 | 77.7 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,395.5 | 3,500.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.5 | 828.1 | 3.26× faster |
| equal | 3 elements | 261.3 | 80.2 | 3.26× faster |
| greater equal | 3 elements | 261.4 | 80.2 | 3.26× faster |
| cumprod | 1,024 elements | 4,377.5 | 1,343.3 | 3.26× faster |
| greater | 3 elements | 261.6 | 80.2 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 828.1 | 3.26× faster |
| copy | 3 elements | 282.9 | 86.8 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,386.7 | 6,559.4 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.9 | 827.1 | 3.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,583.5 | 792.0 | 3.26× faster |
| less | 3 elements | 260.7 | 79.9 | 3.26× faster |
| integer greater | 3 elements, int64 | 257.2 | 78.8 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.9 | 827.1 | 3.26× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 618.0 | 189.3 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,701.2 | 826.8 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,437.5 | 3,500.0 | 3.27× faster |
| integer greater equal | 3 elements, int64 | 257.9 | 78.9 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,770.5 | 4,209.0 | 3.27× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.9 | 543.0 | 3.27× faster |
| logical and | 1,024 elements | 1,053.8 | 321.3 | 3.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,911.3 | 1,800.8 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,692.1 | 820.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,749.9 | 4,187.5 | 3.28× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 607.6 | 185.0 | 3.28× faster |
| stack | 1,024 elements | 1,578.9 | 480.5 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.1 | 3,459.0 | 3.29× faster |
| squared length | 1,024 elements | 522.2 | 158.8 | 3.29× faster |
| integer subtract | 3 elements, int64 | 252.0 | 76.6 | 3.29× faster |
| less equal | 3 elements | 260.6 | 79.2 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,720.0 | 826.3 | 3.29× faster |
| positive | 1,024 elements | 632.3 | 192.0 | 3.29× faster |
| not equal | 3 elements | 261.2 | 79.3 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,042.0 | 3,958.0 | 3.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 377.6 | 114.6 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,540.9 | 3,500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 739.7 | 224.3 | 3.30× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,647.3 | 1,105.3 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,733.4 | 825.8 | 3.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,816.7 | 1,756.9 | 3.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,819.1 | 1,755.9 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,396.0 | 4,042.1 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,391.2 | 419.7 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 3,959.1 | 3.32× faster |
| 2D vector negation | pre-existing rows | 245.1 | 73.9 | 3.32× faster |
| 3D vector negation | pre-existing rows | 245.8 | 74.1 | 3.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,388.6 | 418.5 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 916.5 | 3.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 995.9 | 300.0 | 3.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,041.6 | 3.32× faster |
| right shift | 3 elements | 252.2 | 75.8 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,729.1 | 81,016.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,791.5 | 3,541.5 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,591.0 | 80,919.7 | 3.33× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,104.5 | 10,227.1 | 3.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,804.5 | 1,739.7 | 3.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,447.2 | 1,331.6 | 3.34× faster |
| vecdot | 1,024 elements | 622.3 | 186.1 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,106.4 | 330.8 | 3.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,829.3 | 1,738.8 | 3.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,251.6 | 969.8 | 3.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,047.9 | 312.5 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,416.0 | 4,000.0 | 3.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,382.2 | 1,602.8 | 3.36× faster |
| count nonzero | 1,024 elements | 513.2 | 152.8 | 3.36× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 960.2 | 285.7 | 3.36× faster |
| Array method: max | 3 elements | 374.5 | 111.4 | 3.36× faster |
| Array protocol: repr | 1,024 int64 elements | 14,061.3 | 4,174.7 | 3.37× faster |
| left shift | 3 elements | 254.1 | 75.4 | 3.37× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,770.6 | 525.5 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,395.9 | 107,550.5 | 3.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 605.6 | 179.7 | 3.37× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,629.1 | 107,438.7 | 3.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.2 | 172.2 | 3.38× faster |
| Output reuse: divide | 8 × 3, float64 | 345.6 | 102.4 | 3.38× faster |
| rollaxis | 16 × 64 | 394.3 | 116.8 | 3.38× faster |
| remainder | 3 elements | 265.9 | 78.7 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 875.0 | 3.38× faster |
| eye | 2 × 2 | 675.3 | 199.7 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 541.5 | 3.38× faster |
| Output reuse: round | 512 × 3, float64 | 761.7 | 224.9 | 3.39× faster |
| Array method: min | 3 elements | 374.0 | 110.4 | 3.39× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 209.0 | 3.39× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 209.0 | 3.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.5 | 62.1 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| mod | 3 elements | 267.2 | 78.7 | 3.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,033.3 | 304.2 | 3.40× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 291.7 | 3.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.4 | 60.4 | 3.40× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,098.9 | 2,087.2 | 3.40× faster |
| flatnonzero | 3 elements | 591.0 | 173.6 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.1 | 3,459.0 | 3.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.1 | 61.9 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 747.7 | 219.0 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 3,459.0 | 3.42× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,208.1 | 1,229.5 | 3.42× faster |
| 3D vector subtraction | pre-existing rows | 271.9 | 79.4 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,960.8 | 572.3 | 3.43× faster |
| rollaxis | 1 × 3 | 394.8 | 115.2 | 3.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 569.3 | 166.0 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 747.9 | 218.1 | 3.43× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.0 | 61.8 | 3.43× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.6 | 79.7 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.1 | 958.0 | 3.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 348.6 | 101.5 | 3.44× faster |
| greater | 1,024 elements | 668.0 | 194.2 | 3.44× faster |
| vstack | 3 elements | 1,163.0 | 337.6 | 3.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,916.0 | 3,458.5 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 715.0 | 207.5 | 3.45× faster |
| equal | 1,024 elements | 667.4 | 193.6 | 3.45× faster |
| less | 1,024 elements | 667.5 | 193.6 | 3.45× faster |
| greater equal | 1,024 elements | 670.5 | 194.5 | 3.45× faster |
| less equal | 1,024 elements | 669.3 | 194.1 | 3.45× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,108.5 | 1,481.0 | 3.45× faster |
| 2D vector subtraction | pre-existing rows | 270.5 | 78.3 | 3.45× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.5 | 79.7 | 3.46× faster |
| logical not | 1,024 elements | 634.2 | 183.5 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.1 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.0 | 1,791.5 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,754.2 | 2,811.4 | 3.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,193.2 | 919.9 | 3.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,192.4 | 918.9 | 3.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 495.8 | 3.48× faster |
| full | 1,024 elements | 654.6 | 188.1 | 3.48× faster |
| operator.matmul | 1,024 elements | 669.8 | 192.4 | 3.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,155.1 | 618.8 | 3.48× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,567.7 | 736.4 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,694.0 | 2,490.9 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,642.0 | 39,133.9 | 3.49× faster |
| 3D vector addition | pre-existing rows | 276.3 | 79.1 | 3.49× faster |
| not equal | 1,024 elements | 673.1 | 192.4 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,571.9 | 39,008.9 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.1 | 249.9 | 3.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,560.5 | 1,016.8 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,723.0 | 491.7 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.1 | 937.5 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 594.6 | 169.3 | 3.51× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,382.0 | 1,528.3 | 3.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.5 | 165.4 | 3.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,946.3 | 551.6 | 3.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 350.5 | 99.3 | 3.53× faster |
| intp | scalar 3 | 196.3 | 55.5 | 3.53× faster |
| integer operator.not equal | 3 elements, int64 | 273.3 | 77.1 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 594.2 | 167.6 | 3.54× faster |
| integer operator.equal | 3 elements, int64 | 273.2 | 77.0 | 3.55× faster |
| integer operator.less | 3 elements, int64 | 275.5 | 77.7 | 3.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,051.0 | 26,477.6 | 3.55× faster |
| 2D vector addition | pre-existing rows | 275.0 | 77.4 | 3.55× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,116.9 | 26,477.1 | 3.55× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,055.1 | 1,140.1 | 3.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,500.0 | 3,791.1 | 3.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 353.5 | 99.3 | 3.56× faster |
| Output reuse: invert | 8 × 3, int64 | 204.1 | 57.3 | 3.56× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,211.1 | 26,402.2 | 3.57× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,084.1 | 26,356.7 | 3.57× faster |
| integer operator.less equal | 3 elements, int64 | 276.3 | 77.4 | 3.57× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,774.0 | 496.9 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,604.5 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,750.0 | 3.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,737.6 | 486.2 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,084.0 | 583.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 542.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 792.0 | 3.58× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,165.5 | 26,323.0 | 3.58× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,033.9 | 847.8 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,317.1 | 26,350.3 | 3.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.4 | 494.3 | 3.58× faster |
| Array method: prod | 3 elements | 456.7 | 127.5 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.6 | 697.3 | 3.58× faster |
| Array method: prod | 1,024 elements | 1,771.2 | 494.0 | 3.59× faster |
| integer operator.greater equal | 3 elements, int64 | 276.2 | 77.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.1 | 1,625.0 | 3.59× faster |
| Array protocol: iter | 3 int64 elements | 421.3 | 117.2 | 3.59× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,827.0 | 507.6 | 3.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,587.7 | 718.6 | 3.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,520.5 | 3,750.0 | 3.61× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,847.9 | 1,344.1 | 3.61× faster |
| integer operator.greater | 3 elements, int64 | 276.6 | 76.7 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.2 | 161.6 | 3.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,590.0 | 717.8 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,167.0 | 1,709.0 | 3.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 245.8 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 542.0 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,163.2 | 597.7 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,209.0 | 1,708.0 | 3.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,990.2 | 547.4 | 3.64× faster |
| Output reuse: add | 8 × 3, float64 | 352.0 | 96.8 | 3.64× faster |
| arange: float stop | 10,000 elements | 3,553.3 | 976.9 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,515.1 | 691.1 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,563.5 | 704.1 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,368.3 | 924.8 | 3.64× faster |
| operator.right shift | 3 elements | 270.5 | 74.2 | 3.64× faster |
| logical xor | 1,024 elements | 966.8 | 265.1 | 3.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.0 | 593.7 | 3.65× faster |
| diff | 3 elements | 1,140.5 | 312.6 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,854.5 | 1,604.6 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,646.3 | 998.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,583.0 | 3.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,970.8 | 6,550.0 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 917.0 | 250.1 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,165.2 | 590.3 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,089.5 | 6,566.6 | 3.67× faster |
| full like | 1,024 elements | 764.9 | 208.3 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,429.2 | 933.9 | 3.67× faster |
| integer operator.add | 3 elements, int64 | 271.8 | 74.0 | 3.67× faster |
| where | 1,024 elements | 1,047.0 | 285.0 | 3.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,167.0 | 3,583.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,534.5 | 2,321.3 | 3.68× faster |
| identity | 32 × 32 | 1,222.4 | 331.8 | 3.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 936.4 | 254.0 | 3.69× faster |
| operator.xor | 3 elements | 274.5 | 74.4 | 3.69× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,137.5 | 308.3 | 3.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,468.2 | 397.6 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,313.0 | 1,708.0 | 3.70× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.9 | 480.6 | 3.70× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.2 | 56.6 | 3.70× faster |
| operator.left shift | 3 elements | 272.1 | 73.6 | 3.70× faster |
| integer operator.subtract | 3 elements, int64 | 269.1 | 72.7 | 3.70× faster |
| integer operator.multiply | 3 elements, int64 | 273.2 | 73.7 | 3.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,146.0 | 3,542.1 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,623.2 | 2,320.6 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,389.6 | 1,450.0 | 3.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.9 | 577.3 | 3.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,395.8 | 1,448.0 | 3.73× faster |
| count nonzero | 128 values, packed bool | 154.6 | 41.5 | 3.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,137.5 | 572.9 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 792.0 | 3.74× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,901.6 | 3,450.9 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,458.0 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,384.0 | 1,171.0 | 3.74× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.5 | 73.9 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.6 | 694.3 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,562.5 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| int64 | scalar 1,024 | 207.1 | 55.2 | 3.75× faster |
| Array method: any | 3 elements | 730.9 | 194.8 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,561.5 | 948.4 | 3.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,800.0 | 479.2 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,191.7 | 583.4 | 3.76× faster |
| int64 | scalar 3 | 208.3 | 55.4 | 3.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.4 | 722.3 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,583.5 | 1,750.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,583.5 | 1,750.0 | 3.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.0 | 722.2 | 3.76× faster |
| array equiv | 3 elements | 928.4 | 246.6 | 3.77× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,550.0 | 6,518.8 | 3.77× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.2 | 74.0 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,558.3 | 6,510.4 | 3.77× faster |
| intp | scalar 1,024 | 207.9 | 55.1 | 3.77× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,957.5 | 3,960.0 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.4 | 886.1 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.6 | 884.8 | 3.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 209.0 | 3.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,343.6 | 883.1 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 649.1 | 171.4 | 3.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 792.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 792.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.8 | 884.1 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.9 | 883.1 | 3.80× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,945.9 | 7,357.9 | 3.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 208.5 | 3.80× faster |
| array equal | 3 elements | 792.2 | 208.4 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,875.0 | 1,541.0 | 3.81× faster |
| array equiv | 1,024 elements | 1,381.3 | 361.9 | 3.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,720.1 | 88,425.4 | 3.82× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 560,704.9 | 146,752.2 | 3.82× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,521.7 | 88,314.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,417.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,896.0 | 1,542.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,108.3 | 6,556.2 | 3.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 658.9 | 171.9 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 124.9 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,916.0 | 1,541.0 | 3.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,337.1 | 869.1 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,562.4 | 1,708.0 | 3.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.8 | 871.4 | 3.84× faster |
| logical or | 1,024 elements | 1,054.4 | 274.3 | 3.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,338.1 | 868.3 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,239.6 | 6,562.5 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 562.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,458.0 | 1,417.0 | 3.85× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,672.9 | 693.8 | 3.85× faster |
| trace | 32 × 32 | 735.7 | 190.8 | 3.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,789.4 | 723.3 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 804.2 | 208.3 | 3.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,346.7 | 866.5 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 705.4 | 182.6 | 3.86× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 451.4 | 116.8 | 3.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,640.0 | 2,490.9 | 3.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,640.3 | 2,490.9 | 3.87× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,707.9 | 958.0 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,340.8 | 863.0 | 3.87× faster |
| array equal | 1,024 elements | 1,252.9 | 323.5 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,673.3 | 948.6 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 699.7 | 180.7 | 3.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,445.9 | 6,566.7 | 3.88× faster |
| ones | 1,024 elements | 706.0 | 182.2 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,625.0 | 1,708.0 | 3.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,197.9 | 566.6 | 3.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,729.2 | 1,218.8 | 3.88× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,983.3 | 1,539.8 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,887.4 | 741.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.5 | 791.5 | 3.90× faster |
| integer true divide | 3 elements, int64 | 526.8 | 135.2 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,520.5 | 1,416.9 | 3.90× faster |
| Output reuse: minimum | 8 × 3, float64 | 359.1 | 92.1 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,848.3 | 730.1 | 3.90× faster |
| Output reuse: maximum | 8 × 3, float64 | 359.2 | 91.9 | 3.91× faster |
| arange: float dtype | 10,000 elements | 3,546.9 | 907.2 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,568.8 | 6,539.5 | 3.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,373.1 | 350.8 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,875.0 | 1,500.0 | 3.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,044.4 | 63,009.3 | 3.92× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,322.5 | 13,851.4 | 3.92× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.1 | 170.9 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.5 | 128.5 | 3.93× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 794.5 | 202.2 | 3.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.5 | 583.0 | 3.93× faster |
| integer divide | 3 elements, int64 | 530.9 | 135.1 | 3.93× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,093.4 | 63,060.9 | 3.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.2 | 115.1 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 792.0 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,923.8 | 62,560.2 | 3.95× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 329.2 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 169.6 | 3.95× faster |
| Array method: all | 1,024 elements | 1,068.6 | 270.4 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,131.0 | 2,816.4 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.1 | 130.3 | 3.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,533.2 | 62,590.6 | 3.95× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,697.6 | 1,944.3 | 3.96× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,458.0 | 1,125.0 | 3.96× faster |
| interp.unordered | 3 elements | 527.7 | 133.1 | 3.96× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,969.0 | 3,014.1 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,002.9 | 1,007.5 | 3.97× faster |
| Output reuse: copysign | 512 × 3, float64 | 944.2 | 237.3 | 3.98× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.8 | 145.2 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 653.6 | 164.1 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,017.1 | 1,007.2 | 3.99× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,665.6 | 1,169.4 | 3.99× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.9 | 130.8 | 3.99× faster |
| repeat | 1,024 elements | 1,273.5 | 319.1 | 3.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.1 | 792.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| Output reuse: prod | 512 × 3, float64 | 3,775.4 | 944.1 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.2 | 130.2 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 124.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,167.1 | 791.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.4 | 144.9 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,036.0 | 1,006.2 | 4.01× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 586.6 | 146.2 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,854.5 | 1,458.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,542.0 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,701.2 | 670.2 | 4.03× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,603.0 | 397.7 | 4.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,850.0 | 458.3 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.0 | 1,541.9 | 4.04× faster |
| ravel multi index | 3 elements | 633.7 | 156.9 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.0 | 144.0 | 4.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,658.2 | 1,151.4 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 854.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.9 | 875.0 | 4.05× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,888.5 | 3,430.1 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,542.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,542.0 | 4.05× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 622.4 | 153.2 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.2 | 126.8 | 4.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,543.7 | 379.2 | 4.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,125.0 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 674.3 | 165.4 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 589.2 | 144.4 | 4.08× faster |
| Arguments: index range | 512 × 3, float64 | 17,245.8 | 4,225.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,408.1 | 15,531.7 | 4.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 479.5 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.3 | 127.8 | 4.09× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,786.8 | 1,414.3 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.2 | 127.7 | 4.10× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 449.3 | 109.6 | 4.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,419.9 | 833.3 | 4.10× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,288.1 | 1,044.2 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 597.2 | 145.2 | 4.11× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 447.8 | 108.9 | 4.11× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,294.6 | 1,043.0 | 4.12× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,205.0 | 2,477.5 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.1 | 127.9 | 4.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,943.0 | 713.2 | 4.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 542.0 | 4.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.5 | 162.4 | 4.15× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 687.7 | 165.4 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.0 | 129.6 | 4.16× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 438.8 | 105.3 | 4.17× faster |
| round | 1,024 elements | 764.7 | 183.5 | 4.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,505.2 | 841.0 | 4.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 183.3 | 43.9 | 4.17× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,107.7 | 10,811.8 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 723.3 | 173.0 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.1 | 124.1 | 4.18× faster |
| meshgrid | two 32-element vectors | 6,553.9 | 1,565.0 | 4.19× faster |
| Arguments: take wrap | 8 × 3, float64 | 725.3 | 173.1 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.1 | 129.8 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 687.8 | 164.1 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,417.0 | 1,292.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 834.0 | 4.20× faster |
| squared length | 128 values, stepped bool | 204.2 | 48.6 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.2 | 129.8 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 726.1 | 172.9 | 4.20× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,589.5 | 378.1 | 4.20× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 622.1 | 147.9 | 4.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,120.8 | 266.2 | 4.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,266.6 | 537.5 | 4.22× faster |
| cumsum | 1,024 elements | 4,503.2 | 1,067.6 | 4.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 1,124.9 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,292.0 | 4.22× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 812.8 | 192.4 | 4.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,491.0 | 826.3 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.6 | 551.1 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,815.8 | 4,685.9 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,083.5 | 4.23× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,311.5 | 546.0 | 4.23× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,959.3 | 2,825.0 | 4.23× faster |
| trace | 1 × 3 | 732.4 | 172.9 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.1 | 162.4 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 520.5 | 4.24× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 204.4 | 48.2 | 4.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 203.1 | 47.9 | 4.24× faster |
| around | 1,024 elements | 815.9 | 192.2 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.2 | 127.2 | 4.25× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,016.5 | 709.0 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 202.5 | 47.5 | 4.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.8 | 128.1 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.0 | 181.8 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.2 | 161.1 | 4.26× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,967.1 | 695.7 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 197.3 | 46.2 | 4.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,032.3 | 22,033.7 | 4.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,182.5 | 22,045.1 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.7 | 127.3 | 4.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,150.1 | 21,969.9 | 4.29× faster |
| identity | 2 × 2 | 914.5 | 213.3 | 4.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,292.8 | 21,994.2 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.6 | 124.7 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 19,933.3 | 4,644.0 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 181.6 | 42.3 | 4.29× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,762.4 | 11,572.0 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,372.5 | 319.0 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 695.5 | 161.5 | 4.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,731.1 | 2,490.7 | 4.31× faster |
| interp | 3 elements | 521.5 | 120.8 | 4.32× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,591.3 | 599.3 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 539.2 | 124.7 | 4.32× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,908.9 | 1,584.6 | 4.36× faster |
| argmax | 1,024 elements | 1,305.1 | 299.2 | 4.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,297.0 | 755.5 | 4.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,729.5 | 1,083.0 | 4.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.9 | 593.9 | 4.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,603.4 | 825.0 | 4.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.5 | 589.7 | 4.39× faster |
| Output reuse: not equal | 512 × 3, float64 | 914.3 | 208.1 | 4.39× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,598.6 | 819.1 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,375.0 | 2,130.9 | 4.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 375.0 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 607.7 | 138.0 | 4.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,982.3 | 2,493.7 | 4.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.6 | 825.8 | 4.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,583.3 | 358.3 | 4.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 577.9 | 130.7 | 4.42× faster |
| Output reuse: var | 512 × 3, float64 | 12,840.4 | 2,898.3 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,659.0 | 825.2 | 4.43× faster |
| floor divide | 1,024 elements | 5,152.5 | 1,161.1 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 629.2 | 141.8 | 4.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,325.4 | 749.1 | 4.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,663.2 | 824.2 | 4.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 577.9 | 130.0 | 4.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,673.5 | 826.2 | 4.45× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,380.8 | 310.5 | 4.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,946.4 | 886.4 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 627.0 | 140.6 | 4.46× faster |
| divmod | 3 elements | 606.9 | 136.0 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 628.3 | 140.6 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 625.3 | 139.8 | 4.47× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,540.5 | 8,833.4 | 4.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,304.4 | 738.0 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 626.3 | 139.6 | 4.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,625.0 | 362.1 | 4.49× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,696.9 | 823.2 | 4.49× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,910.9 | 870.7 | 4.49× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,593.0 | 799.8 | 4.49× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 750.1 | 166.9 | 4.49× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,904.0 | 868.7 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 458.0 | 4.50× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.0 | 604.5 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 679.4 | 150.4 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 13,362.6 | 2,957.4 | 4.52× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,550.7 | 1,670.4 | 4.52× faster |
| Array method: mean | 1,024 elements | 1,414.7 | 312.8 | 4.52× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,238.9 | 1,158.3 | 4.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 797.1 | 176.0 | 4.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,590.5 | 571.9 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,889.6 | 1,079.2 | 4.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,726.2 | 601.2 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 620.3 | 136.7 | 4.54× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 840.0 | 185.0 | 4.54× faster |
| indices | 32 × 32 | 2,138.9 | 471.0 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 683.3 | 150.4 | 4.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.4 | 99.1 | 4.54× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,707.2 | 595.8 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 611.0 | 134.4 | 4.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,600.3 | 571.3 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 611.0 | 134.1 | 4.56× faster |
| 2D vector addition | existing row, tuple as right operand | 451.3 | 98.8 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,610.0 | 571.3 | 4.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 739.5 | 161.6 | 4.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,720.7 | 593.7 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 500.0 | 4.58× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 338.1 | 73.7 | 4.58× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,279.8 | 1,150.7 | 4.59× faster |
| Arguments: searchsorted right | 8 elements | 627.6 | 136.8 | 4.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,101.1 | 893.6 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 6,575.8 | 1,431.7 | 4.59× faster |
| ptp | 1,024 elements | 1,527.5 | 331.8 | 4.60× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,385.3 | 4,197.2 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.4 | 96.7 | 4.62× faster |
| Arguments: var correction | 512 × 3, float64 | 13,073.0 | 2,825.0 | 4.63× faster |
| Arguments: full like shape | 8 × 3, float64 | 801.7 | 173.0 | 4.63× faster |
| Arguments: index range | 8 × 3, float64 | 1,253.6 | 270.0 | 4.64× faster |
| Arguments: std correction | 512 × 3, float64 | 13,543.8 | 2,910.5 | 4.65× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,621.5 | 775.8 | 4.67× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,079.1 | 5,371.7 | 4.67× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,054.2 | 2,795.8 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.9 | 96.1 | 4.67× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,420.0 | 1,158.0 | 4.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,091.6 | 873.2 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,194.0 | 468.1 | 4.69× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,188.0 | 42,481.4 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.4 | 96.0 | 4.70× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,996.1 | 2,975.9 | 4.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,398.1 | 721.2 | 4.71× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,133.3 | 2,785.4 | 4.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,103.5 | 870.1 | 4.72× faster |
| bincount | 1,024 elements | 1,557.2 | 330.1 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 545.9 | 4.72× faster |
| 2D vector addition | existing row, tuple as left operand | 452.6 | 95.8 | 4.73× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,323.2 | 491.6 | 4.73× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,895.3 | 823.6 | 4.73× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 202,379.8 | 42,749.7 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.7 | 92.4 | 4.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,131.0 | 871.4 | 4.74× faster |
| vecdot | 3 elements | 478.5 | 100.9 | 4.74× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,587.5 | 2,864.6 | 4.74× faster |
| prod | 1,024 elements | 2,181.3 | 459.4 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,484.2 | 522.4 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.2 | 92.7 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,515.0 | 737.3 | 4.77× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 305,965.1 | 63,994.2 | 4.78× faster |
| full | 3 elements | 494.7 | 103.4 | 4.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,168.6 | 871.4 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,233.4 | 466.7 | 4.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.6 | 99.1 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 500.0 | 4.79× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 341.7 | 4.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,854.2 | 1,429.2 | 4.80× faster |
| broadcast shapes | 3 elements | 772.5 | 160.9 | 4.80× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.2 | 1,270.8 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,194.2 | 870.1 | 4.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,202.2 | 870.5 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,768.8 | 987.5 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.3 | 97.6 | 4.83× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,698.4 | 8,632.6 | 4.83× faster |
| broadcast shapes | 1,024 elements | 776.7 | 160.7 | 4.83× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,668.8 | 2,827.1 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 474.5 | 98.1 | 4.84× faster |
| ones like | 1,024 elements | 890.1 | 184.0 | 4.84× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,432.8 | 1,740.3 | 4.85× faster |
| zeros like | 1,024 elements | 795.2 | 164.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 583.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 290.9 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 746.7 | 153.0 | 4.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,483.9 | 713.7 | 4.88× faster |
| Output reuse: greater | 512 × 3, float64 | 915.1 | 187.3 | 4.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 914.7 | 187.1 | 4.89× faster |
| matmul | 3 elements | 519.5 | 106.2 | 4.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 914.9 | 187.0 | 4.89× faster |
| Output reuse: hypot | 8 × 3, float64 | 393.0 | 80.3 | 4.89× faster |
| full like | 3 elements | 609.6 | 124.4 | 4.90× faster |
| Output reuse: equal | 512 × 3, float64 | 914.4 | 186.6 | 4.90× faster |
| Output reuse: less | 512 × 3, float64 | 914.1 | 186.5 | 4.90× faster |
| moveaxis | 16 × 64 | 1,582.2 | 322.6 | 4.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,463.7 | 2,132.7 | 4.91× faster |
| moveaxis | 1 × 3 | 1,583.2 | 322.5 | 4.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 458.1 | 4.91× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 644.3 | 131.1 | 4.91× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 1,666.5 | 4.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 737.8 | 150.1 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.1 | 4.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,854.5 | 2,000.0 | 4.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,538.2 | 718.1 | 4.93× faster |
| Array method: sum | 3 elements | 377.4 | 76.6 | 4.93× faster |
| where | 3 elements | 520.3 | 105.4 | 4.93× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 678,195.4 | 137,384.3 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,290.9 | 666.0 | 4.94× faster |
| fromiter | 1,024 elements | 11,792.6 | 2,383.5 | 4.95× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,272.4 | 256.7 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.0 | 95.4 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.5 | 93.1 | 4.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,398.3 | 885.1 | 4.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,397.3 | 884.8 | 4.97× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,538.7 | 913.0 | 4.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,648.1 | 733.4 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.7 | 93.5 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.9 | 95.4 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.1 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,562.5 | 312.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,582.9 | 916.5 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 476.3 | 95.1 | 5.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,679.8 | 734.7 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 290.9 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 584.1 | 5.03× faster |
| remainder | 1,024 elements | 5,191.9 | 1,030.5 | 5.04× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,625.1 | 917.0 | 5.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,370.3 | 866.4 | 5.04× faster |
| mod | 1,024 elements | 5,206.7 | 1,030.1 | 5.05× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,343.4 | 6,001.8 | 5.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 587.0 | 115.9 | 5.06× faster |
| zeros like: dtype=float | 512 elements | 823.0 | 162.5 | 5.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 1,666.0 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| all | 1,024 elements | 1,479.9 | 292.1 | 5.07× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,180.7 | 2,994.6 | 5.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,502.6 | 885.1 | 5.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 416.7 | 5.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,355.7 | 265.4 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 562.5 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 841.7 | 164.5 | 5.12× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 1,958.6 | 5.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,707.8 | 724.0 | 5.12× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,242.8 | 3,748.8 | 5.13× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,874.1 | 1,923.1 | 5.13× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,628.6 | 901.1 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 583.9 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,999.9 | 583.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 583.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,307.8 | 642.6 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 665.4 | 129.2 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 542.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,314.3 | 642.7 | 5.16× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,574.9 | 886.1 | 5.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 667.3 | 129.2 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 500.0 | 5.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,321.1 | 642.6 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,584.0 | 499.9 | 5.17× faster |
| stack | 3 elements | 1,240.5 | 239.7 | 5.18× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,963.0 | 571.3 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 542.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,541.5 | 875.0 | 5.19× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 320.0 | 61.6 | 5.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 625.0 | 5.20× faster |
| repeat | 3 elements | 574.4 | 110.4 | 5.20× faster |
| Output reuse: stack | 8 × 3, float64 | 1,474.0 | 283.1 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,562.5 | 875.1 | 5.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 583.0 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,826.2 | 539.8 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 297.8 | 56.8 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,827.5 | 539.6 | 5.24× faster |
| sum | 1,024 elements | 1,044.0 | 199.1 | 5.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,195.0 | 418.3 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,624.9 | 500.0 | 5.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,785.5 | 5,668.8 | 5.25× faster |
| integer divide | 1,024 elements, int64 | 1,582.2 | 300.2 | 5.27× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,628.9 | 308.4 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,491.5 | 471.3 | 5.29× faster |
| broadcast to | 3 elements | 1,409.4 | 266.6 | 5.29× faster |
| broadcast to | 1,024 elements | 1,407.2 | 266.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.9 | 291.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.9 | 291.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 290.9 | 5.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 290.9 | 5.30× faster |
| integer operator.matmul | 3 elements, int64 | 495.4 | 93.4 | 5.30× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,605.7 | 302.8 | 5.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 542.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,932.9 | 740.9 | 5.31× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,609.4 | 303.1 | 5.31× faster |
| integer true divide | 1,024 elements, int64 | 1,586.7 | 298.8 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,648.0 | 498.0 | 5.32× faster |
| clip | 1,024 elements | 1,904.9 | 358.2 | 5.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 520.5 | 5.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 583.0 | 5.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,615.6 | 302.2 | 5.35× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 428.4 | 80.1 | 5.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 362.0 | 67.5 | 5.36× faster |
| Output reuse: greater | 8 × 3, float64 | 363.7 | 67.8 | 5.36× faster |
| Output reuse: greater equal | 8 × 3, float64 | 363.2 | 67.7 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,380.9 | 629.2 | 5.37× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,460.9 | 829.4 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,360.4 | 5,633.3 | 5.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 430.0 | 79.8 | 5.39× faster |
| Output reuse: equal | 8 × 3, float64 | 362.3 | 67.2 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,229.0 | 227.7 | 5.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 429.0 | 79.4 | 5.40× faster |
| Output reuse: less | 8 × 3, float64 | 362.8 | 67.1 | 5.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,490.9 | 275.6 | 5.41× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 429.7 | 79.4 | 5.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,707.9 | 500.0 | 5.42× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,435.2 | 634.2 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 292.1 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| nonzero | 1,024 elements | 2,397.5 | 442.2 | 5.42× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.4 | 287.5 | 5.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.2 | 717.3 | 5.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 363.6 | 66.9 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 290.9 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,293.5 | 21,903.6 | 5.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,347.1 | 247.3 | 5.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,775.0 | 6,012.5 | 5.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 84.0 | 5.47× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 270.5 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,216.8 | 21,785.2 | 5.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 653.2 | 119.1 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,791.5 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,604.0 | 292.1 | 5.49× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 557.8 | 101.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.1 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.1 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,520.5 | 458.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,230.5 | 767.9 | 5.51× faster |
| meshgrid | two 3-element vectors | 5,959.4 | 1,081.3 | 5.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,634.6 | 840.6 | 5.51× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,596.8 | 833.5 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,288.7 | 958.3 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 437.5 | 5.52× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,667.0 | 1,750.1 | 5.52× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,509.0 | 815.8 | 5.53× faster |
| amax | 1,024 elements | 913.1 | 165.1 | 5.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.5 | 459.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 541.5 | 5.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,384.4 | 610.7 | 5.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,112.5 | 5,970.8 | 5.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,863.9 | 695.4 | 5.56× faster |
| random.randint | 1,024 elements | 8,546.9 | 1,536.4 | 5.56× faster |
| amin | 1,024 elements | 920.1 | 165.4 | 5.56× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 220,710.0 | 39,665.1 | 5.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,831.2 | 508.3 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,632.5 | 652.1 | 5.57× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,514.5 | 810.3 | 5.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,603.9 | 287.9 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 437.5 | 5.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,236.8 | 760.4 | 5.57× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,873.3 | 694.0 | 5.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,423.8 | 613.3 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 249.9 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.6 | 249.9 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.6 | 249.9 | 5.58× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 195,460.6 | 34,968.5 | 5.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,408.2 | 965.2 | 5.60× faster |
| interp.unordered | 1,024 elements | 52,878.1 | 9,432.2 | 5.61× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,482.7 | 263.9 | 5.62× faster |
| argwhere | 1,024 elements | 3,764.5 | 669.4 | 5.62× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,691.5 | 832.7 | 5.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,141.3 | 733.1 | 5.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.4 | 368.8 | 5.66× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,375.1 | 26,916.8 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.1 | 250.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 250.1 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.1 | 5.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,289.6 | 404.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 500.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 197,503.1 | 34,744.8 | 5.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,433.1 | 955.6 | 5.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,218.3 | 34,829.9 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| Array method: any | 1,024 elements | 1,129.1 | 198.2 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 125.0 | 5.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,223.0 | 214.5 | 5.70× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 224,431.1 | 39,343.2 | 5.70× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 84.1 | 5.70× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,542.4 | 620.7 | 5.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,624.9 | 459.0 | 5.72× faster |
| linspace: dtype=float64 | 512 samples | 3,027.1 | 529.1 | 5.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,355.6 | 585.9 | 5.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.2 | 358.3 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 125.0 | 5.73× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,537.8 | 616.2 | 5.74× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,916.8 | 508.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 249.9 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 249.9 | 5.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 249.9 | 5.75× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 133.3 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 332.9 | 5.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,193.7 | 554.2 | 5.76× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,950.8 | 685.2 | 5.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 375.0 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 1,833.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.0 | 417.0 | 5.79× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 202,007.6 | 34,836.6 | 5.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,533.5 | 607.7 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.1 | 458.4 | 5.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 458.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.6 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.6 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 500.0 | 5.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 323.2 | 55.3 | 5.84× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,454.9 | 249.0 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 323.6 | 55.3 | 5.85× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.4 | 283.4 | 5.85× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,758.3 | 642.1 | 5.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,164.4 | 539.7 | 5.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,810.6 | 40,142.7 | 5.87× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,529.9 | 770.4 | 5.88× faster |
| rad2deg | 1,024 elements | 1,270.6 | 215.9 | 5.89× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,688.2 | 39,994.0 | 5.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,707.9 | 458.9 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 395.5 | 5.90× faster |
| tile | 1,024 elements | 1,900.0 | 321.8 | 5.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,207.0 | 204.1 | 5.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 250.1 | 5.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 249.9 | 5.92× faster |
| degrees | 1,024 elements | 1,271.3 | 214.6 | 5.92× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,421.5 | 914.6 | 5.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,087.5 | 352.1 | 5.93× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,565.0 | 769.8 | 5.93× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,134.7 | 9,632.8 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 667.1 | 5.93× faster |
| isneginf | 1,024 elements | 1,156.7 | 194.9 | 5.93× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,767.1 | 465.2 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.1 | 5.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,979.6 | 39,306.9 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 83.9 | 5.96× faster |
| in-place right shift | 3 elements | 500.0 | 83.9 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 973.8 | 163.1 | 5.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 973.8 | 163.1 | 5.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 416.1 | 69.6 | 5.98× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,841.5 | 641.3 | 5.99× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 418.1 | 69.8 | 5.99× faster |
| inner | 3 elements | 473.2 | 79.0 | 5.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,008.3 | 1,168.8 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,370.4 | 228.5 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 429.7 | 71.6 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 195,265.6 | 32,531.3 | 6.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,944.1 | 38,954.7 | 6.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 332.9 | 6.01× faster |
| array split | 1,024 elements | 3,601.7 | 599.0 | 6.01× faster |
| split | 1,024 elements | 3,925.8 | 652.7 | 6.01× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,667.7 | 609.8 | 6.01× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 416.0 | 69.2 | 6.02× faster |
| radians | 1,024 elements | 1,270.1 | 211.0 | 6.02× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,193.0 | 197.9 | 6.03× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 430.7 | 71.3 | 6.05× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,680.8 | 608.9 | 6.05× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,962.0 | 820.5 | 6.05× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,681.6 | 608.3 | 6.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.7 | 270.9 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,350.8 | 222.7 | 6.07× faster |
| deg2rad | 1,024 elements | 1,270.4 | 209.4 | 6.07× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 426.8 | 70.3 | 6.07× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 707.3 | 116.5 | 6.07× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 937.5 | 154.2 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 250.1 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,521.0 | 250.1 | 6.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,673.0 | 275.0 | 6.08× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,756.3 | 616.7 | 6.09× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,916.3 | 641.9 | 6.10× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 197,746.7 | 32,404.6 | 6.10× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 431.0 | 70.5 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,385.0 | 389.6 | 6.12× faster |
| expand dims | 3 elements | 928.1 | 151.5 | 6.13× faster |
| expand dims | 1,024 elements | 927.7 | 151.4 | 6.13× faster |
| take | 3 elements | 596.4 | 97.3 | 6.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 645.5 | 6.13× faster |
| operator.matmul | 3 elements | 516.5 | 84.2 | 6.14× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,743.4 | 2,239.7 | 6.14× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,904.2 | 4,705.9 | 6.14× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,887.2 | 632.2 | 6.15× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 446.6 | 72.5 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 250.1 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 250.1 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.5 | 250.1 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,852.1 | 300.0 | 6.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,675.0 | 270.8 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,943.7 | 959.3 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,944.8 | 959.3 | 6.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 208.0 | 6.21× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,592.9 | 578.9 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,234.2 | 198.7 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| argsort | 3 elements, non-monotonic | 735.2 | 118.3 | 6.21× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 244,585.1 | 39,293.3 | 6.22× faster |
| hstack | 3 elements | 820.9 | 131.4 | 6.25× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 244,842.5 | 39,198.5 | 6.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 250.1 | 6.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,084.0 | 333.0 | 6.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,644.2 | 582.2 | 6.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 882.8 | 140.9 | 6.26× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 184,471.2 | 29,441.7 | 6.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,773.6 | 442.5 | 6.27× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,337.1 | 213.1 | 6.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.8 | 385.4 | 6.28× faster |
| searchsorted | 3 elements | 602.1 | 95.8 | 6.28× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 4,458.7 | 709.4 | 6.29× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 331,981.1 | 52,806.7 | 6.29× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,448.4 | 11,515.2 | 6.29× faster |
| around | 3 elements | 629.6 | 99.9 | 6.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,331.6 | 686.7 | 6.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 417.3 | 66.1 | 6.31× faster |
| argmin | 3 elements | 620.7 | 98.3 | 6.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 417.6 | 66.1 | 6.31× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 316.7 | 50.1 | 6.32× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,991.6 | 1,579.2 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 250.1 | 6.33× faster |
| Array method: mean | 3 elements | 1,211.6 | 191.4 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 249.9 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.5 | 249.9 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,067.2 | 168.3 | 6.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,367.7 | 1,002.4 | 6.35× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,658.6 | 575.7 | 6.35× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,474.1 | 703.8 | 6.36× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,466.5 | 701.0 | 6.37× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,715.3 | 425.6 | 6.38× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,257.6 | 823.2 | 6.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,943.9 | 772.9 | 6.40× faster |
| array split | 3 elements | 3,113.4 | 486.5 | 6.40× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,040.2 | 20,455.2 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.1 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| split | 3 elements | 3,458.9 | 539.3 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,639.8 | 566.9 | 6.42× faster |
| argmax | 3 elements | 620.4 | 96.6 | 6.43× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,912.3 | 20,351.8 | 6.43× faster |
| Output reuse: stack | 512 × 3, float64 | 6,064.9 | 939.6 | 6.45× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,638.9 | 563.4 | 6.46× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,480.4 | 997.6 | 6.50× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,479.1 | 997.3 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,437.5 | 375.1 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 208.0 | 6.51× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,882.4 | 594.4 | 6.53× faster |
| linspace: dtype=int64 | 512 samples | 3,785.5 | 579.2 | 6.54× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,639.5 | 709.3 | 6.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,112.5 | 475.0 | 6.55× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 195,697.9 | 29,855.9 | 6.55× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,657.3 | 29,645.2 | 6.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,637.1 | 703.0 | 6.60× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,018.4 | 759.8 | 6.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 845.4 | 127.9 | 6.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 845.4 | 127.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,622.3 | 698.5 | 6.62× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,721.0 | 712.8 | 6.62× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,585.5 | 840.8 | 6.64× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,502.9 | 978.8 | 6.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,704.1 | 1,158.3 | 6.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,675.0 | 702.5 | 6.65× faster |
| diagflat | 32 elements | 2,494.9 | 374.2 | 6.67× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,538.2 | 979.5 | 6.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 209.0 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 863.1 | 129.2 | 6.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,634.5 | 1,290.9 | 6.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 882.0 | 131.8 | 6.69× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,394.2 | 954.0 | 6.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,769.0 | 709.8 | 6.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 229.5 | 6.72× faster |
| 3D vector dot product | pre-existing rows | 365.9 | 54.3 | 6.74× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 198,050.4 | 29,385.2 | 6.74× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,149.9 | 29,243.6 | 6.74× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,100.8 | 607.6 | 6.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,193.8 | 325.0 | 6.75× faster |
| dot | 3 elements | 367.0 | 54.3 | 6.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,977.1 | 588.2 | 6.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,141.7 | 316.6 | 6.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,812.8 | 858.9 | 6.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,204.2 | 325.0 | 6.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,481.9 | 512.6 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.9 | 208.5 | 6.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,474.7 | 510.8 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,541.9 | 666.9 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D vector dot product | pre-existing rows | 365.8 | 53.6 | 6.83× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 201,770.1 | 29,550.3 | 6.83× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,698.2 | 28,988.2 | 6.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,999.9 | 875.0 | 6.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,543.8 | 370.9 | 6.86× faster |
| mean | 1,024 elements | 1,601.5 | 233.3 | 6.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 666.9 | 6.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,194.0 | 173.5 | 6.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 375.0 | 6.89× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,579.0 | 229.2 | 6.89× faster |
| ones | 3 elements | 540.1 | 78.4 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 417.0 | 6.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 806.3 | 116.9 | 6.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.6 | 248.3 | 6.90× faster |
| round | 3 elements | 580.1 | 84.0 | 6.91× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,583.4 | 229.2 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,085.0 | 156.8 | 6.92× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 202,017.3 | 29,095.5 | 6.94× faster |
| Output reuse: round | 8 × 3, float64 | 569.6 | 82.0 | 6.95× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,302.4 | 763.1 | 6.95× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,091.5 | 21,850.1 | 6.96× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,633.4 | 521.5 | 6.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,968.3 | 712.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 375.1 | 7.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 745.8 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.1 | 249.9 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.6 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 291.0 | 7.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,179.2 | 735.2 | 7.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,967.8 | 704.6 | 7.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,714.3 | 242.9 | 7.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,554.7 | 643.9 | 7.07× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,854.9 | 544.9 | 7.07× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,808.2 | 538.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 250.0 | 7.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 845.1 | 119.3 | 7.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 212,752.8 | 29,834.3 | 7.13× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 199,331.1 | 27,903.0 | 7.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,665.1 | 512.5 | 7.15× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,813.6 | 812.4 | 7.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 500.0 | 7.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 620.9 | 7.19× faster |
| Output reuse: sum | 8 × 3, float64 | 1,108.3 | 153.8 | 7.21× faster |
| 3D vector squared length | pre-existing rows | 382.4 | 53.0 | 7.22× faster |
| squared length | 3 elements | 382.4 | 53.0 | 7.22× faster |
| fabs | 1,024 elements | 1,293.0 | 179.0 | 7.23× faster |
| Output reuse: all | 512 × 3, float64 | 4,421.1 | 611.6 | 7.23× faster |
| Arguments: unique options | 512 elements | 20,183.3 | 2,787.5 | 7.24× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,264.6 | 726.9 | 7.24× faster |
| unique: return index | 8 elements | 2,629.2 | 362.5 | 7.25× faster |
| isclose | 1,024 elements | 9,723.4 | 1,338.3 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.9 | 625.0 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.1 | 625.0 | 7.27× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,662.0 | 501.8 | 7.30× faster |
| 2D vector squared length | pre-existing rows | 381.6 | 52.3 | 7.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,533.4 | 755.9 | 7.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 395.5 | 7.32× faster |
| ones like | 3 elements | 720.5 | 98.3 | 7.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,409.2 | 465.2 | 7.33× faster |
| linspace: dtype=bool | 512 samples | 3,422.9 | 466.7 | 7.33× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,870.1 | 527.3 | 7.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 392.9 | 53.4 | 7.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,409.5 | 462.4 | 7.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 417.0 | 7.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 207.9 | 7.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 358.1 | 48.2 | 7.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,510.9 | 741.2 | 7.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 392.9 | 52.7 | 7.45× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,525.7 | 875.8 | 7.45× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,376.3 | 34,976.5 | 7.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,375.7 | 583.9 | 7.49× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,804.4 | 34,890.7 | 7.50× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 168,151.6 | 22,382.4 | 7.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,145.8 | 152.5 | 7.51× faster |
| unique: return index | 512 elements | 13,673.0 | 1,818.8 | 7.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,395.4 | 584.2 | 7.52× faster |
| allclose | 1,024 elements | 10,752.6 | 1,426.4 | 7.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.1 | 270.5 | 7.55× faster |
| argmin | 1,024 elements | 1,310.5 | 173.5 | 7.55× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,847.3 | 641.6 | 7.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,874.7 | 43,579.4 | 7.57× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,771.7 | 43,498.8 | 7.58× faster |
| linspace: dtype=int64 | 8 samples | 2,987.5 | 393.8 | 7.59× faster |
| Output reuse: amax | 8 × 3, float64 | 1,161.0 | 152.9 | 7.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 125.0 | 7.60× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,357.4 | 703.4 | 7.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,054.9 | 662.8 | 7.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,059.1 | 662.9 | 7.63× faster |
| outer | 3 elements | 1,091.0 | 142.9 | 7.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 199,803.0 | 26,078.1 | 7.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| isposinf | 1,024 elements | 1,483.3 | 193.1 | 7.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,151.1 | 149.7 | 7.69× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 202,248.5 | 26,295.4 | 7.69× faster |
| linspace: dtype=float64 | 8 samples | 2,595.8 | 337.5 | 7.69× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,080.1 | 4,293.6 | 7.70× faster |
| Arguments: interp period | 8 elements | 5,370.5 | 695.7 | 7.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 458.0 | 7.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.1 | 7.73× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,865.2 | 498.8 | 7.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,250.0 | 1,579.2 | 7.76× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 574.2 | 74.0 | 7.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,476.2 | 446.8 | 7.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,473.2 | 188.9 | 7.80× faster |
| isneginf | 3 elements | 793.6 | 101.7 | 7.81× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 34,271.8 | 4,388.5 | 7.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,300.3 | 550.6 | 7.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 416.1 | 7.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.0 | 541.0 | 7.82× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,116.6 | 142.7 | 7.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 249.9 | 7.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,959.0 | 250.0 | 7.84× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,117.2 | 142.4 | 7.85× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,838.6 | 616.3 | 7.85× faster |
| Output reuse: prod | 8 × 3, float64 | 1,079.9 | 137.5 | 7.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 166.9 | 7.86× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,641.0 | 463.0 | 7.86× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,250.7 | 665.8 | 7.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 375.0 | 7.89× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 166.0 | 7.91× faster |
| coplanar: integer points | 10,000 elements | 90,815.0 | 11,463.9 | 7.92× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 569,078.9 | 71,675.8 | 7.94× faster |
| random.uniform | 3 elements | 1,085.0 | 136.6 | 7.95× faster |
| cumsum | 3 elements | 871.1 | 109.5 | 7.96× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.1 | 166.9 | 7.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,639.3 | 455.6 | 7.99× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,738.2 | 342.8 | 7.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,627.9 | 454.0 | 7.99× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.0 | 1,479.5 | 8.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,102.2 | 262.7 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.1 | 332.9 | 8.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,952.1 | 2,606.2 | 8.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,632.8 | 451.1 | 8.05× faster |
| outer | 1,024 elements | 8,396.0 | 1,039.3 | 8.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 249.9 | 8.08× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,867.6 | 33,489.8 | 8.09× faster |
| 3D vector squared distance | pre-existing rows | 621.2 | 76.8 | 8.09× faster |
| take | 1,024 elements | 2,928.9 | 361.0 | 8.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,166.1 | 143.7 | 8.11× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 285,398.1 | 35,145.8 | 8.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,680.0 | 453.1 | 8.12× faster |
| squared distance | 3 elements | 622.6 | 76.7 | 8.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,707.9 | 332.9 | 8.13× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,840.2 | 20,116.5 | 8.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.4 | 451.1 | 8.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,522.0 | 551.9 | 8.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,716.6 | 209.4 | 8.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,536.9 | 552.8 | 8.21× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,661.6 | 19,846.4 | 8.25× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,870.2 | 468.6 | 8.26× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,736.3 | 330.5 | 8.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,928.4 | 47,883.2 | 8.29× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,243.8 | 150.0 | 8.29× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,987.4 | 47,810.8 | 8.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,491.6 | 300.0 | 8.31× faster |
| linspace: dtype=bool | 8 samples | 2,770.8 | 333.3 | 8.31× faster |
| linspace: endpoint=False | 512 samples | 2,650.0 | 318.7 | 8.31× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,678.9 | 201.8 | 8.32× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,668.1 | 440.1 | 8.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,485.4 | 297.9 | 8.34× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,878.2 | 464.9 | 8.34× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,950.1 | 592.9 | 8.35× faster |
| diagflat | 3 elements | 2,212.9 | 264.9 | 8.35× faster |
| linspace: retstep=True | 512 samples | 2,854.1 | 341.6 | 8.36× faster |
| 2D vector squared distance | pre-existing rows | 619.2 | 74.1 | 8.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 417.0 | 8.39× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,795.6 | 571.0 | 8.40× faster |
| std | 1,024 elements | 5,552.7 | 660.5 | 8.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.0 | 8.41× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 281,383.4 | 33,413.5 | 8.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,477.4 | 531.6 | 8.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,333.0 | 395.5 | 8.43× faster |
| var | 1,024 elements | 5,304.1 | 627.8 | 8.45× faster |
| cross | 1,024 × 3 | 14,977.3 | 1,771.9 | 8.45× faster |
| cumprod | 3 elements | 803.6 | 95.0 | 8.46× faster |
| Output reuse: logical xor | 8 × 3, float64 | 875.7 | 103.5 | 8.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 167.1 | 8.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 954.8 | 111.9 | 8.53× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,833.3 | 331.3 | 8.55× faster |
| indices | 2 × 2 | 1,557.5 | 181.6 | 8.58× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,659.2 | 542.9 | 8.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,768.2 | 437.5 | 8.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 208.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| logical and: int64 / int scalar first | 576 elements | 1,099.1 | 127.0 | 8.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,483.3 | 633.4 | 8.66× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,897.8 | 1,489.8 | 8.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,333.5 | 500.0 | 8.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,749.5 | 1,354.5 | 8.67× faster |
| Output reuse: all | 8 × 3, float64 | 1,103.5 | 127.1 | 8.68× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,288.9 | 17,479.8 | 8.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,110.1 | 127.2 | 8.73× faster |
| logical and: int64 / int scalar | 576 elements | 1,101.3 | 126.1 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 167.1 | 8.73× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 803.2 | 92.0 | 8.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 375.0 | 8.78× faster |
| zeros like | 3 elements | 634.0 | 72.2 | 8.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 125.0 | 8.80× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 401.6 | 45.5 | 8.82× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 402.3 | 45.5 | 8.84× faster |
| linspace: retstep=True | 8 samples | 2,435.4 | 275.0 | 8.86× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,689.5 | 302.8 | 8.88× faster |
| linspace: endpoint=False | 8 samples | 2,220.9 | 250.0 | 8.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 243,725.0 | 27,366.5 | 8.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,768.9 | 422.7 | 8.92× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,144.6 | 240.5 | 8.92× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 243,560.2 | 27,218.7 | 8.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.1 | 209.0 | 8.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,135.5 | 2,243.7 | 8.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 167.0 | 8.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 166.9 | 8.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 166.9 | 8.99× faster |
| Output reuse: any | 512 × 3, float64 | 4,105.1 | 456.5 | 8.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 333.5 | 8.99× faster |
| ptp | 3 elements | 1,344.3 | 148.7 | 9.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,277.6 | 582.4 | 9.06× faster |
| Output reuse: logical and | 8 × 3, float64 | 883.1 | 97.2 | 9.09× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,045.5 | 114.9 | 9.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 882.9 | 96.7 | 9.13× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,283.9 | 140.4 | 9.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.1 | 612.5 | 9.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,897.9 | 644.4 | 9.15× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,687.3 | 293.1 | 9.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 209.0 | 9.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 167.1 | 9.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,094.7 | 118.4 | 9.24× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,711.6 | 33,427.9 | 9.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,100.7 | 118.6 | 9.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 458.0 | 9.28× faster |
| interp.periodic | 3 elements | 5,364.6 | 577.8 | 9.28× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,948.6 | 29,178.2 | 9.29× faster |
| 3D vector distance | pre-existing rows | 963.9 | 103.7 | 9.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 311,742.0 | 33,507.8 | 9.30× faster |
| distance | 3 elements | 964.7 | 103.6 | 9.31× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,790.4 | 513.3 | 9.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,651.8 | 29,097.7 | 9.34× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,303.9 | 139.3 | 9.36× faster |
| any | 3 elements | 1,103.8 | 117.1 | 9.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,906.1 | 307.9 | 9.44× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,177.1 | 124.7 | 9.44× faster |
| prod | 3 elements | 861.4 | 91.1 | 9.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,325.2 | 27,381.1 | 9.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,176.3 | 439.0 | 9.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,136.6 | 27,283.9 | 9.53× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,371.3 | 27,307.3 | 9.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,147.9 | 225.0 | 9.55× faster |
| nansum | 1,024 elements, finite/NaN | 4,147.3 | 434.4 | 9.55× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 129,674.6 | 13,579.2 | 9.55× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,414.0 | 27,267.6 | 9.55× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,425.2 | 27,231.7 | 9.56× faster |
| linspace | 1,024 elements | 2,988.3 | 312.2 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,179.1 | 227.1 | 9.60× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,292.6 | 27,118.4 | 9.60× faster |
| 2D vector distance | pre-existing rows | 963.2 | 100.1 | 9.62× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,428.1 | 27,033.6 | 9.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,648.5 | 27,055.8 | 9.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,240.9 | 37,785.0 | 9.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,130.2 | 37,719.9 | 9.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,555.9 | 159.7 | 9.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,413.1 | 26,787.9 | 9.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,492.4 | 152.6 | 9.78× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,591.4 | 1,181.5 | 9.81× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,308.2 | 26,572.2 | 9.83× faster |
| Array method: all | 3 elements | 661.7 | 67.1 | 9.87× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,166.7 | 118.1 | 9.88× faster |
| Output reuse: take | 512 × 3, float64 | 3,847.9 | 387.6 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,208.5 | 625.0 | 9.93× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,581.7 | 158.9 | 9.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,229.0 | 625.0 | 9.97× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,556.1 | 156.1 | 9.97× faster |
| Output reuse: take | 8 × 3, float64 | 968.9 | 97.0 | 9.99× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 100,035.0 | 10,009.3 | 9.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 625.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 625.0 | 10.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,114.8 | 510.5 | 10.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,357.2 | 532.2 | 10.07× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,712.7 | 567.3 | 10.07× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,713.5 | 565.6 | 10.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 417.0 | 10.14× faster |
| clip | 3 elements | 1,174.5 | 115.7 | 10.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,447.9 | 1,220.9 | 10.20× faster |
| isposinf | 3 elements | 1,025.0 | 100.5 | 10.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 167.1 | 10.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,115.9 | 401.0 | 10.26× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,121.6 | 401.1 | 10.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,131.3 | 304.2 | 10.29× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,359.3 | 14,708.4 | 10.36× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,345.7 | 14,621.1 | 10.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,521.1 | 624.9 | 10.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,624.2 | 155.2 | 10.46× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,600.5 | 152.8 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,562.0 | 625.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,562.4 | 625.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,583.0 | 625.0 | 10.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,264.5 | 1,158.4 | 10.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,329.2 | 1,162.5 | 10.61× faster |
| roll | 1,024 elements | 3,546.0 | 331.1 | 10.71× faster |
| sum | 3 elements | 845.0 | 78.5 | 10.77× faster |
| amax | 3 elements | 820.3 | 76.0 | 10.79× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,597.1 | 147.2 | 10.85× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,838.0 | 24,958.5 | 10.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,835.9 | 24,953.2 | 10.85× faster |
| amin | 3 elements | 818.8 | 75.3 | 10.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,630.2 | 149.4 | 10.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,933.7 | 24,706.1 | 10.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,639.5 | 149.4 | 10.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,678.5 | 24,705.7 | 11.00× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,169.6 | 376.8 | 11.07× faster |
| 3D vector length (norm) | pre-existing rows | 686.7 | 61.7 | 11.13× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,721.7 | 19,158.2 | 11.21× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,717.0 | 19,154.8 | 11.21× faster |
| squared length | 16,384 values, stepped bool | 5,438.7 | 483.3 | 11.25× faster |
| linalg.norm | 3 elements | 694.5 | 61.7 | 11.26× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,029.1 | 91.0 | 11.30× faster |
| 2D vector length (norm) | pre-existing rows | 686.9 | 60.7 | 11.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,528.5 | 18,926.6 | 11.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,561.8 | 18,926.7 | 11.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,362.5 | 648.0 | 11.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 209.0 | 11.57× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,245.9 | 107.1 | 11.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,576.5 | 135.4 | 11.64× faster |
| interp | 1,024 elements | 4,953.2 | 424.1 | 11.68× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,800.3 | 409.4 | 11.73× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,077.4 | 426.0 | 11.92× faster |
| random.randint | 3 elements | 2,271.1 | 190.4 | 11.93× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,116.6 | 339.8 | 12.12× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,066.5 | 12,502.3 | 12.16× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,260.1 | 12,511.3 | 12.17× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,442.6 | 447.2 | 12.17× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,033.0 | 12,484.2 | 12.18× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 456,636.9 | 37,327.7 | 12.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,270.8 | 1,241.7 | 12.30× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.7 | 120.9 | 12.34× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,072.7 | 86.0 | 12.47× faster |
| mean | 3 elements | 1,396.7 | 111.5 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,834.0 | 458.5 | 12.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,134.0 | 402.7 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,854.5 | 459.0 | 12.76× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,943.9 | 152.0 | 12.79× faster |
| any | 1,024 elements | 1,501.3 | 117.3 | 12.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,230.8 | 408.2 | 12.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,917.0 | 459.0 | 12.89× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,014.1 | 466.5 | 12.89× faster |
| determinant | 3 × 3 | 1,426.3 | 110.3 | 12.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,937.4 | 458.0 | 12.96× faster |
| all | 3 elements | 1,065.7 | 82.0 | 12.99× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,741.1 | 16,289.6 | 13.06× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,444.8 | 416.9 | 13.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 754.3 | 57.7 | 13.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 229.5 | 13.07× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,112.7 | 313.6 | 13.11× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,897.4 | 16,193.2 | 13.15× faster |
| Output reuse: mean | 8 × 3, float64 | 2,042.9 | 154.9 | 13.19× faster |
| linalg.det | 3 × 3 | 1,461.5 | 110.3 | 13.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 250.1 | 13.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,230.8 | 166.3 | 13.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,232.9 | 166.3 | 13.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,745.8 | 2,283.3 | 13.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,757.3 | 129.7 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,209.0 | 458.0 | 13.56× faster |
| Output reuse: clip | 8 × 3, float64 | 1,172.4 | 86.2 | 13.59× faster |
| sum | 128 values, packed bool | 1,249.4 | 91.6 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,270.5 | 458.0 | 13.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,270.5 | 458.0 | 13.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,271.0 | 458.0 | 13.69× faster |
| sum | 16,384 values, packed bool | 4,768.4 | 348.1 | 13.70× faster |
| argwhere | 3 elements | 1,264.4 | 91.6 | 13.80× faster |
| unique: return counts | 8 elements | 4,414.6 | 318.8 | 13.85× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,474.7 | 106.5 | 13.85× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,337.5 | 2,256.3 | 13.89× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,809.5 | 416.6 | 13.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.1 | 14.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.4 | 14.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,392.6 | 383.7 | 14.05× faster |
| linspace | 3 elements | 2,289.5 | 161.1 | 14.21× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,670.1 | 4,196.9 | 14.22× faster |
| tile | 3 elements | 1,629.3 | 114.0 | 14.30× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,729.4 | 190.2 | 14.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 208.0 | 14.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 375.0 | 14.45× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,021.5 | 139.7 | 14.47× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,983.2 | 18,555.9 | 14.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,614.6 | 525.0 | 14.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,011.1 | 18,496.0 | 14.54× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,039.4 | 345.7 | 14.58× faster |
| roll | 3 elements | 3,311.8 | 227.0 | 14.59× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,112.6 | 18,435.7 | 14.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,109.0 | 18,423.3 | 14.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,666.5 | 249.9 | 14.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,922.9 | 18,312.5 | 14.69× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,794.3 | 18,332.4 | 14.72× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,738.3 | 18,326.4 | 14.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,704.2 | 2,287.5 | 14.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,078.3 | 141.0 | 14.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,948.5 | 18,225.1 | 14.76× faster |
| normalize | 3 elements | 1,097.5 | 74.2 | 14.79× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,629.5 | 379.0 | 14.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,493.8 | 1,829.2 | 15.03× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,560.4 | 1,829.2 | 15.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,100.0 | 2,260.5 | 15.09× faster |
| 3D vector normalization | pre-existing rows | 1,120.1 | 74.2 | 15.10× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,236.8 | 344.3 | 15.21× faster |
| 2D vector normalization | pre-existing rows | 1,119.9 | 72.9 | 15.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,207.9 | 208.0 | 15.42× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,429.2 | 91.6 | 15.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.1 | 208.0 | 15.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,316.2 | 146.8 | 15.78× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,693.8 | 1,804.2 | 15.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,800.2 | 426.7 | 15.94× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,490.5 | 156.1 | 15.95× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,066.7 | 1,808.3 | 16.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,395.5 | 334.0 | 16.15× faster |
| Output reuse: var | 8 × 3, float64 | 4,989.4 | 308.9 | 16.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 354.5 | 16.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,395.5 | 209.1 | 16.24× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,128.5 | 315.6 | 16.25× faster |
| Arguments: unique equal nan | 8 elements | 4,251.7 | 261.1 | 16.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,887.1 | 1,692.3 | 16.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,962.5 | 420.9 | 16.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,715.3 | 768.1 | 16.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,006.2 | 1,566.7 | 16.60× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,410.4 | 17,781.1 | 16.61× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,600.5 | 17,763.0 | 16.64× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,532.9 | 17,747.1 | 16.65× faster |
| random.seed | seed value | 1,520.5 | 90.7 | 16.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,275.0 | 1,562.5 | 16.82× faster |
| Arguments: unique options | 8 elements | 7,509.9 | 441.9 | 17.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 985.8 | 57.7 | 17.08× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 306,122.9 | 17,750.7 | 17.25× faster |
| nanmin | 3 elements, finite/NaN | 1,548.0 | 89.6 | 17.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,727.1 | 1,537.5 | 17.38× faster |
| nanmax | 3 elements, finite/NaN | 1,554.9 | 89.4 | 17.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.0 | 291.0 | 17.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,103.9 | 292.0 | 17.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,834.0 | 333.5 | 17.49× faster |
| Output reuse: std | 8 × 3, float64 | 5,325.0 | 302.1 | 17.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,314.6 | 1,545.8 | 17.67× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,634.5 | 11,980.4 | 17.92× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,762.9 | 11,874.2 | 18.09× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,235.1 | 612.3 | 18.35× faster |
| Array protocol: contains | 3 int64 elements | 940.9 | 50.8 | 18.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,194.1 | 278.8 | 18.63× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 292.0 | 18.84× faster |
| Arguments: var correction | 8 × 3, float64 | 5,101.9 | 263.1 | 19.39× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,709.0 | 292.1 | 19.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,888.0 | 146.8 | 19.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,757.3 | 14,049.5 | 19.91× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,678.2 | 14,026.0 | 19.94× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 279,549.4 | 14,014.1 | 19.95× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 279,733.3 | 14,010.7 | 19.97× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,477.1 | 675.0 | 19.97× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,350.9 | 502.9 | 20.58× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,553.9 | 10,902.9 | 20.60× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,579.9 | 10,898.0 | 20.61× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,898.0 | 10,926.8 | 20.77× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,749.9 | 10,895.9 | 20.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,157.6 | 10,130.9 | 20.94× faster |
| unique: return counts | 512 elements | 7,466.6 | 354.2 | 21.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,590.7 | 10,085.0 | 21.18× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,313.5 | 10,014.0 | 21.20× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,747.2 | 10,029.7 | 21.31× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,654.0 | 9,970.0 | 21.43× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,500.5 | 256.7 | 21.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,605.9 | 9,910.7 | 21.55× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,610.8 | 9,906.5 | 21.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,277.1 | 105.5 | 21.58× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,746.3 | 9,865.9 | 21.67× faster |
| unique | 3 elements | 3,375.0 | 155.4 | 21.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,073.4 | 230.2 | 22.04× faster |
| Arguments: std correction | 8 × 3, float64 | 5,394.5 | 237.9 | 22.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,415.2 | 231.9 | 23.35× faster |
| nansum | 3 elements, finite/NaN | 2,159.6 | 92.1 | 23.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,501.8 | 147.0 | 23.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,937.2 | 162.1 | 24.29× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,890.6 | 156.1 | 24.92× faster |
| coplanar: integer points | 576 elements | 18,607.9 | 693.3 | 26.84× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,132.2 | 151.1 | 27.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,679.3 | 9,131.4 | 27.34× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,355.0 | 9,045.0 | 27.57× faster |
| unique | 1,024 elements | 13,535.4 | 485.3 | 27.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,889.5 | 6,166.7 | 28.04× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,978.5 | 1,351.7 | 28.10× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,488.9 | 358.3 | 29.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,068.7 | 591.7 | 30.54× faster |
| unique: axis=0, return index | 8 × 2 | 12,972.9 | 420.8 | 30.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,141.4 | 10,806.7 | 31.10× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,228.0 | 10,723.8 | 31.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,697.1 | 491.1 | 31.96× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,088.1 | 866.3 | 32.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 309,385.9 | 9,540.7 | 32.43× faster |
| unique: axis=0, return counts | 512 × 2 | 127,025.0 | 3,883.3 | 32.71× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 309,339.6 | 9,441.9 | 32.76× faster |
| unique: axis=0, return counts | 8 × 2 | 14,583.4 | 431.2 | 33.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,397.9 | 4,075.0 | 34.70× faster |
| std | 3 elements | 4,758.4 | 124.0 | 38.39× faster |
| unique: axis=0, return index | 512 × 2 | 133,925.0 | 3,377.0 | 39.66× faster |
| isclose | 3 elements | 7,559.2 | 190.4 | 39.70× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,982.2 | 1,406.9 | 44.06× faster |
| var | 3 elements | 4,484.3 | 94.5 | 47.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,175.4 | 6,520.9 | 47.72× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 312,509.4 | 6,428.2 | 48.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,782.6 | 4,850.2 | 50.47× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 246,757.9 | 4,843.3 | 50.95× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,772.2 | 4,757.0 | 51.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,661.6 | 4,712.2 | 52.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 321,198.6 | 5,804.8 | 55.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 294,482.1 | 5,245.0 | 56.15× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,341.5 | 5,695.6 | 56.59× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 294,743.4 | 5,152.7 | 57.20× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 297,969.8 | 4,864.0 | 61.26× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 298,132.7 | 4,740.7 | 62.89× faster |
| allclose | 3 elements | 8,454.0 | 123.0 | 68.72× faster |
| 3D vector cross product | pre-existing rows | 9,629.2 | 78.8 | 122.21× faster |
| cross | 3 elements | 9,688.9 | 79.1 | 122.56× faster |
| Array protocol: repr | 3 int64 elements | 10,064.4 | 80.8 | 124.49× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,380.6 | 131.8 | 192.61× faster |
| coplanar | 4 points | 11,704.5 | 50.1 | 233.61× faster |
| coplanar | 1,024 points | 702,677.5 | 1,088.2 | 645.71× faster |
| get vector math | Python setting | — | 40.9 | — |
| set vector math | Python setting | — | 40.3 | — |
| vector math | Python setting | — | 764.5 | — |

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
