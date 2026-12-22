# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-21 23:26 MST on **george2**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2880/2905**
Output reuse at or above 2.0× NumPy: **685/854**
Median nvarray vs NumPy: **3.39× faster** · Average nvarray vs NumPy: **5.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 14,026.1 | 137,902.9 | 9.83× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 16,407.0 | 22,370.9 | 1.36× slower |
| mean: empty rows **NumPy wins** | 576 elements | 7,061.4 | 8,798.1 | 1.25× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,281.1 | 1,590.2 | 1.24× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,297.2 | 1,543.8 | 1.19× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,839.1 | 18,300.4 | 1.16× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,419.3 | 28,685.3 | 1.09× slower |
| Temporary arrays: subtract **NumPy wins** | 9,801 elements, float64, vector/scalar | 4,824.2 | 5,222.3 | 1.08× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,176.0 | 18,423.0 | 1.07× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,770.4 | 9,372.4 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 86.4 | 1.05× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 23,605.9 | 24,603.4 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 86.0 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 6,125.0 | 6,374.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 86.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 85.9 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 25,993.1 | 26,636.8 | 1.02× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,196.6 | 22,715.0 | 1.02× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,205.4 | 17,511.8 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 47.7 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 16,673.7 | 16,870.0 | 1.01× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 867.5 | 877.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 16,701.6 | 16,874.6 | 1.01× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,522.0 | 90,119.3 | 1.01× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,534.0 | 16,546.8 | 1.00× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,454.7 | 26,435.9 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,867.9 | 8,837.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.6 | 47.4 | 1.00× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,576.7 | 13,488.2 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,001.4 | 20,849.8 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,714.0 | 27,490.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,763.5 | 40,434.0 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,728.0 | 12,616.2 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,329.8 | 10,222.0 | 1.01× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,077.5 | 1,066.0 | 1.01× faster |
| arcsinh | 1,024 elements | 17,058.2 | 16,845.6 | 1.01× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,577.4 | 1,556.5 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,953.9 | 24,617.5 | 1.01× faster |
| sqrt | 1,024 elements | 1,152.5 | 1,136.6 | 1.01× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,806.1 | 1,776.0 | 1.02× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 855.0 | 840.5 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,177.9 | 9,022.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,230.5 | 40,469.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,075.5 | 49,097.0 | 1.02× faster |
| sinh | 1,024 elements | 13,975.8 | 13,690.9 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,439.5 | 49,316.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,922.5 | 24,362.5 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,533.2 | 11,255.8 | 1.02× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 950.4 | 926.5 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 14,171.3 | 13,799.5 | 1.03× faster |
| log1p | 1,024 elements | 8,406.3 | 8,165.5 | 1.03× faster |
| log10 | 1,024 elements | 9,420.6 | 9,140.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,526.6 | 17,963.1 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,452.5 | 20,791.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,450.0 | 9,154.3 | 1.03× faster |
| expm1 | 1,024 elements | 7,499.3 | 7,262.7 | 1.03× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 909.0 | 880.0 | 1.03× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,635.9 | 8,356.8 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,608.5 | 20,908.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,712.9 | 18,096.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,355.0 | 24,504.0 | 1.03× faster |
| arctan | 1,024 elements | 6,248.7 | 6,036.2 | 1.04× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 920.0 | 887.5 | 1.04× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,219.5 | 1,175.5 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,935.5 | 16,319.4 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,903.0 | 21,095.5 | 1.04× faster |
| arccos | 1,024 elements | 6,320.5 | 6,083.9 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,747.0 | 18,969.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,081.5 | 17,365.5 | 1.04× faster |
| arctan2 | 1,024 elements | 16,675.1 | 15,986.3 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,855.0 | 19,000.0 | 1.05× faster |
| arcsin | 1,024 elements | 6,263.2 | 5,990.7 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,627.5 | 20,684.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,993.5 | 18,133.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,003.0 | 18,141.5 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,559.4 | 21,508.7 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,144.5 | 17,293.0 | 1.05× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,323.1 | 5,993.4 | 1.06× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 987.6 | 935.0 | 1.06× faster |
| exp | 1,024 elements | 6,051.4 | 5,712.0 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,787.6 | 10,173.1 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,168.0 | 19,959.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,422.0 | 16,391.5 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,339.6 | 10,622.6 | 1.07× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 736.5 | 689.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 4,000.0 | 3,729.7 | 1.07× faster |
| tan | 1,024 elements | 8,360.7 | 7,778.9 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 216.2 | 200.3 | 1.08× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,422.5 | 36,521.2 | 1.08× faster |
| arange: integer step | 10,000 elements | 3,407.1 | 3,152.5 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,320.4 | 64,984.0 | 1.08× faster |
| log2 | 1,024 elements | 7,520.4 | 6,911.2 | 1.09× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,025.5 | 19,288.8 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.2 | 124.6 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,757.0 | 58,299.9 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,994.5 | 19,162.5 | 1.10× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 657.5 | 595.7 | 1.10× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 19,463.5 | 17,614.2 | 1.10× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 71,890.1 | 64,932.9 | 1.11× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 18,352.8 | 16,517.3 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,679.9 | 9,602.0 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,727.9 | 4,242.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,475.0 | 19,249.0 | 1.12× faster |
| cos | 1,024 elements | 7,669.2 | 6,859.6 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,180.3 | 1,943.9 | 1.12× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 518.6 | 460.9 | 1.13× faster |
| Array method: tolist | 3 elements | 124.4 | 110.6 | 1.13× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,222.5 | 2,860.8 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,204.6 | 1,956.6 | 1.13× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,184.9 | 1,938.8 | 1.13× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 545.8 | 482.3 | 1.13× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 454.7 | 401.3 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.6 | 109.7 | 1.14× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 503.2 | 442.2 | 1.14× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,171.0 | 1,906.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 237.4 | 208.1 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,717.9 | 2,380.4 | 1.14× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,181.0 | 1,907.9 | 1.14× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,199.5 | 1,915.8 | 1.15× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 473.9 | 411.1 | 1.15× faster |
| sin | 1,024 elements | 7,829.3 | 6,784.2 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 283.9 | 245.6 | 1.16× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 387,539.9 | 334,555.4 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.8 | 179.4 | 1.16× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 390,164.1 | 336,353.9 | 1.16× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,326.6 | 5,446.3 | 1.16× faster |
| Array method: tolist | 1,024 elements | 13,814.0 | 11,847.8 | 1.17× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 452.2 | 386.4 | 1.17× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 487.0 | 413.6 | 1.18× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 463.6 | 393.7 | 1.18× faster |
| divmod | 1,024 elements | 10,254.6 | 8,670.4 | 1.18× faster |
| Array method: transpose | 3 elements | 243.7 | 205.9 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.3 | 120.8 | 1.19× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,518.1 | 7,991.7 | 1.19× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,610.2 | 10,539.6 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.8 | 150.0 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 147.1 | 122.6 | 1.20× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,261.3 | 14,902.9 | 1.23× faster |
| Array method: tobytes | 3 elements | 106.9 | 87.2 | 1.23× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,200.8 | 7,504.5 | 1.23× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 942.4 | 768.5 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 134.8 | 109.7 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,341.5 | 53,119.0 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,247.5 | 1,822.5 | 1.23× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,768.3 | 7,906.3 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,021.2 | 11,237.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 820.6 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 974.5 | 778.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,101.0 | 2,466.5 | 1.26× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,271.2 | 1,805.8 | 1.26× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 958.4 | 757.5 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,555.4 | 1,218.7 | 1.28× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,310.1 | 5,711.4 | 1.28× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,252.4 | 11,129.6 | 1.28× faster |
| Column-major output: add | 16 × 8, float64, transposed | 524.2 | 405.0 | 1.29× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,378.1 | 4,922.3 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,055.0 | 1,581.5 | 1.30× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,287.1 | 4,811.6 | 1.31× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 714.5 | 545.4 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,665.4 | 9,631.9 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.3 | 121.1 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,675.2 | 9,621.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,479.2 | 44,327.8 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 716.6 | 543.0 | 1.32× faster |
| Array method: reshape | 3 elements | 207.8 | 157.2 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 538,541.2 | 404,948.0 | 1.33× faster |
| square | 3 elements | 385.6 | 289.5 | 1.33× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 556.2 | 415.6 | 1.34× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,957.1 | 10,370.1 | 1.35× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 21,229.8 | 15,733.0 | 1.35× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 578.4 | 425.3 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 545,355.5 | 399,300.7 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,646.0 | 1,202.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,530.5 | 1,115.0 | 1.37× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,363.3 | 987.7 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 658,053.9 | 476,022.8 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 837,139.4 | 605,328.6 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.9 | 105.1 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,230.1 | 1,605.9 | 1.39× faster |
| floor | 1,024 elements | 604.5 | 433.4 | 1.39× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 624.2 | 446.7 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.4 | 99.6 | 1.40× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,501.9 | 3,210.8 | 1.40× faster |
| Array method: ravel | 3 elements | 139.3 | 99.3 | 1.40× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,761.3 | 330,198.4 | 1.40× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 92,162.7 | 65,615.8 | 1.40× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 540.2 | 383.3 | 1.41× faster |
| ceil | 1,024 elements | 603.4 | 426.8 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 337.6 | 238.4 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,405.0 | 991.5 | 1.42× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 340.5 | 240.3 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 847,990.7 | 597,482.1 | 1.42× faster |
| arange: float stop | 10,000 elements | 5,558.3 | 3,904.8 | 1.42× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,176.8 | 5,037.3 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 847,740.5 | 594,340.8 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 909.5 | 1.43× faster |
| arange: integer step float dtype | 10,000 elements | 5,510.5 | 3,854.9 | 1.43× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 932.7 | 650.1 | 1.43× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 654,674.4 | 456,131.0 | 1.44× faster |
| arange: descending float | 10,000 elements | 5,538.7 | 3,848.7 | 1.44× faster |
| arange: fractional step | 10,000 elements | 5,577.9 | 3,847.2 | 1.45× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 656,824.2 | 452,863.3 | 1.45× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 497,462.0 | 342,821.8 | 1.45× faster |
| arange: float dtype | 10,000 elements | 5,474.9 | 3,767.3 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,275.5 | 876.0 | 1.46× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 702.3 | 481.6 | 1.46× faster |
| float64 | scalar 1,024 | 132.5 | 90.6 | 1.46× faster |
| float64 | scalar 3 | 132.6 | 90.5 | 1.46× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,389.9 | 945.5 | 1.47× faster |
| isfinite | 1,024 elements | 626.9 | 426.3 | 1.47× faster |
| sqrt out **Below 2.0×** | 512 elements | 785.3 | 534.0 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,432.5 | 974.0 | 1.47× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 845,855.7 | 572,800.1 | 1.48× faster |
| normalize | 1,024 elements | 2,541.0 | 1,705.1 | 1.49× faster |
| true divide | 1,024 elements | 936.6 | 626.8 | 1.49× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,268.3 | 843.2 | 1.50× faster |
| Array method: all | 1,024 elements | 1,289.1 | 856.9 | 1.50× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,542.0 | 2,346.1 | 1.51× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 744.3 | 491.2 | 1.52× faster |
| divide | 1,024 elements | 947.2 | 625.0 | 1.52× faster |
| subtract | 1,024 elements | 745.4 | 491.6 | 1.52× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,436.9 | 5,551.4 | 1.52× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,632.1 | 5,679.4 | 1.52× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,630.4 | 5,665.7 | 1.52× faster |
| absolute | 1,024 elements | 589.2 | 386.4 | 1.52× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 96,073.9 | 62,940.9 | 1.53× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 457.0 | 299.3 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,406.3 | 1,574.9 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,371.4 | 897.5 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,410.5 | 1,577.1 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,795.5 | 3,132.9 | 1.53× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 457.7 | 298.4 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,797.7 | 3,125.3 | 1.54× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,704.6 | 5,657.6 | 1.54× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,040.3 | 5,870.6 | 1.54× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 665,649.8 | 431,565.0 | 1.54× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,819.2 | 8,939.9 | 1.55× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 587.5 | 379.4 | 1.55× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,993.9 | 3,223.9 | 1.55× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,842.1 | 5,708.3 | 1.55× faster |
| abs | 1,024 elements | 596.5 | 385.0 | 1.55× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,889.2 | 5,733.2 | 1.55× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 391,012.3 | 251,502.1 | 1.55× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,900.8 | 8,934.9 | 1.56× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,911.7 | 8,936.7 | 1.56× faster |
| integer negative | 1,024 elements, int64 | 526.7 | 337.5 | 1.56× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,381.4 | 884.8 | 1.56× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,992.2 | 8,952.4 | 1.56× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,798.7 | 5,608.7 | 1.57× faster |
| in-place floor divide | 1,024 elements | 2,015.6 | 1,284.5 | 1.57× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 600.2 | 382.3 | 1.57× faster |
| zeros | 1,024 elements | 289.2 | 183.8 | 1.57× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,869.5 | 5,613.8 | 1.58× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,328.9 | 4,638.1 | 1.58× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,962.6 | 5,638.0 | 1.59× faster |
| arange: bool | 1 elements | 274.5 | 172.6 | 1.59× faster |
| arange: integer step | 576 elements | 634.7 | 398.5 | 1.59× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.6 | 867.4 | 1.60× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 574.5 | 357.5 | 1.61× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,470.5 | 7,136.4 | 1.61× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 627.2 | 389.9 | 1.61× faster |
| iterable | 1,024 elements | 133.8 | 83.1 | 1.61× faster |
| integer add | 1,024 elements, int64 | 648.4 | 402.2 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,438.3 | 891.0 | 1.61× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 572.7 | 354.7 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,479.8 | 1,535.4 | 1.62× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,633.2 | 6,549.6 | 1.62× faster |
| random.rand | 1,024 elements | 6,214.6 | 3,822.4 | 1.63× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,293.5 | 1,404.0 | 1.63× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 455,820.1 | 278,907.3 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,273.0 | 1,390.5 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 646.8 | 395.6 | 1.63× faster |
| arange: integer step float dtype | 576 elements | 720.8 | 440.4 | 1.64× faster |
| arange: bool | 2 elements | 282.8 | 172.7 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,433.8 | 873.7 | 1.64× faster |
| iterable | 3 elements | 135.9 | 82.8 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,076.1 | 1,262.1 | 1.64× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 270,781.8 | 164,551.2 | 1.65× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 641.6 | 389.8 | 1.65× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,433.9 | 5,722.3 | 1.65× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 915.9 | 555.0 | 1.65× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 456,522.6 | 276,302.2 | 1.65× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 353,655.7 | 213,950.2 | 1.65× faster |
| empty | 3 elements | 167.0 | 101.0 | 1.65× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,490.1 | 5,715.5 | 1.66× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 499.4 | 300.7 | 1.66× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 393,707.8 | 237,001.1 | 1.66× faster |
| zeros | 3 elements | 169.0 | 101.6 | 1.66× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 273,004.8 | 163,996.4 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 824.7 | 494.3 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,466.5 | 878.5 | 1.67× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 576.0 | 344.3 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,371.0 | 819.4 | 1.67× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 725.4 | 433.2 | 1.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,096.3 | 653.7 | 1.68× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,717.5 | 2,190.3 | 1.70× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 470.8 | 276.8 | 1.70× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,899.7 | 2,869.6 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,405.0 | 820.0 | 1.71× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,992.6 | 6,993.2 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,561.8 | 12,538.6 | 1.72× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 910.2 | 528.6 | 1.72× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 605.4 | 351.2 | 1.72× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 380,291.4 | 220,514.3 | 1.72× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 2,239.3 | 1,295.1 | 1.73× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 427,301.8 | 247,051.9 | 1.73× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 726.7 | 420.1 | 1.73× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 363,753.6 | 210,017.9 | 1.73× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 382,171.5 | 220,519.3 | 1.73× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,287.4 | 3,049.9 | 1.73× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 382,397.0 | 220,570.6 | 1.73× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 382,465.5 | 220,342.6 | 1.74× faster |
| add | 3 elements | 436.0 | 251.2 | 1.74× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 475.9 | 273.9 | 1.74× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 428,736.9 | 246,634.5 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 428,935.3 | 246,603.2 | 1.74× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 363,400.5 | 208,804.6 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,376.0 | 789.0 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 430,047.1 | 246,523.2 | 1.74× faster |
| multiply | 3 elements | 368.4 | 211.1 | 1.75× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 478.3 | 273.9 | 1.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 430,294.8 | 246,423.3 | 1.75× faster |
| minimum | 512 × 1, float64 | 660.6 | 378.2 | 1.75× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 494.0 | 282.7 | 1.75× faster |
| nvarray | 3 elements | 169.1 | 96.7 | 1.75× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,581.0 | 60,351.3 | 1.75× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,277.2 | 5,298.8 | 1.75× faster |
| nvarray | 1,024 elements | 290.8 | 166.0 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,406.3 | 802.5 | 1.75× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 568.5 | 324.4 | 1.75× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,848.8 | 5,047.2 | 1.75× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 562.2 | 320.2 | 1.76× faster |
| Array method: astype | 1,024 elements | 819.7 | 465.8 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,635.3 | 88,966.5 | 1.76× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,112.4 | 6,309.5 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,440.8 | 88,774.4 | 1.76× faster |
| size | 3 elements | 219.0 | 124.2 | 1.76× faster |
| subtract | 3 elements | 368.5 | 208.7 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 922.2 | 522.1 | 1.77× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,930.6 | 19,774.5 | 1.77× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,205.4 | 3,512.5 | 1.77× faster |
| negative | 1,024 elements | 552.6 | 312.8 | 1.77× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 361,804.6 | 204,701.9 | 1.77× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 362,036.8 | 204,778.6 | 1.77× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,329.0 | 4,139.9 | 1.77× faster |
| sinh | 3 elements | 408.0 | 230.4 | 1.77× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,307.0 | 11,458.3 | 1.77× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,255.3 | 59,897.1 | 1.77× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 732.0 | 412.2 | 1.78× faster |
| arcsinh | 3 elements | 415.7 | 233.6 | 1.78× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,143.6 | 640.5 | 1.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,107.3 | 619.1 | 1.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,303.8 | 726.9 | 1.79× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,956.6 | 150,506.3 | 1.79× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.7 | 678.5 | 1.80× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,133.6 | 629.4 | 1.80× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,225.3 | 7,340.2 | 1.80× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.7 | 675.3 | 1.80× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,759.7 | 19,254.3 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,239.7 | 7,333.5 | 1.81× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,501.3 | 50,127.9 | 1.81× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 386,353.5 | 213,633.7 | 1.81× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 384,407.9 | 212,428.6 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,159.6 | 150,175.7 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,531.8 | 11,328.6 | 1.81× faster |
| sin out **Below 2.0×** | 8 elements | 433.9 | 239.0 | 1.81× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,881.8 | 3,789.9 | 1.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,584.8 | 4,176.4 | 1.82× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.4 | 698.0 | 1.82× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,763.1 | 55,367.9 | 1.82× faster |
| integer operator.negative | 1,024 elements, int64 | 582.8 | 320.2 | 1.82× faster |
| size | 1,024 elements | 219.5 | 120.5 | 1.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,947.3 | 3,806.7 | 1.82× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,210.4 | 7,238.4 | 1.83× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,256.2 | 7,262.2 | 1.83× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,329.4 | 2,916.8 | 1.83× faster |
| Arguments: empty like shape | 8 × 3, float64 | 377.5 | 206.5 | 1.83× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,258.0 | 7,247.7 | 1.83× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,127.9 | 615.9 | 1.83× faster |
| empty | 1,024 elements | 220.3 | 120.1 | 1.83× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,454.1 | 7,328.1 | 1.84× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,210.0 | 658.3 | 1.84× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,632.7 | 4,152.3 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 377,870.5 | 205,277.1 | 1.84× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,122.0 | 608.6 | 1.84× faster |
| Column-major output: add | 128 × 256, float64, transposed | 13,734.2 | 7,441.2 | 1.85× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,531.4 | 19,250.9 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 513.6 | 278.1 | 1.85× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 471,152.7 | 254,995.1 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,173.3 | 634.9 | 1.85× faster |
| Array method: min | 1,024 elements | 757.3 | 409.6 | 1.85× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,125.0 | 608.1 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 947.3 | 511.8 | 1.85× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,456.7 | 7,263.9 | 1.85× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,430.3 | 7,247.7 | 1.85× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.2 | 700.7 | 1.85× faster |
| Array method: max | 1,024 elements | 756.8 | 408.1 | 1.85× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,279.5 | 689.6 | 1.86× faster |
| less | 1,024 elements | 541.2 | 291.6 | 1.86× faster |
| arctan2 | 3 elements | 407.6 | 219.5 | 1.86× faster |
| isinf | 1,024 elements | 613.7 | 329.9 | 1.86× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 981.9 | 527.1 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,541.4 | 827.2 | 1.86× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 887.8 | 474.8 | 1.87× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,361.8 | 3,400.4 | 1.87× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 947.5 | 506.4 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,221.7 | 652.6 | 1.87× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 918.5 | 489.7 | 1.88× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 945.5 | 503.7 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,294.1 | 688.5 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,219.1 | 1,179.7 | 1.88× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.1 | 665.9 | 1.88× faster |
| log1p | 3 elements | 392.6 | 208.4 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,845.8 | 3,633.3 | 1.88× faster |
| log10 | 3 elements | 396.5 | 210.0 | 1.89× faster |
| less equal | 1,024 elements | 549.8 | 291.0 | 1.89× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 554.8 | 293.6 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 246.4 | 130.4 | 1.89× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 550.3 | 291.0 | 1.89× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,555.8 | 3,993.1 | 1.89× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,863.4 | 3,626.9 | 1.89× faster |
| integer maximum | 1,024 elements, int64 | 694.9 | 366.8 | 1.89× faster |
| frombuffer.writable | 3 elements | 246.7 | 130.1 | 1.90× faster |
| expm1 | 3 elements | 393.8 | 207.6 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,961.5 | 1,560.6 | 1.90× faster |
| searchsorted | 1,024 elements | 13,718.0 | 7,228.0 | 1.90× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,593.4 | 4,000.6 | 1.90× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 705.8 | 371.6 | 1.90× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,301.2 | 684.8 | 1.90× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 515.7 | 271.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,237.9 | 1,699.3 | 1.91× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.4 | 702.3 | 1.91× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,221.3 | 1,687.5 | 1.91× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,021.6 | 5,247.9 | 1.91× faster |
| not equal | 1,024 elements | 553.7 | 289.8 | 1.91× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,223.7 | 12,147.3 | 1.91× faster |
| signbit | 1,024 elements | 557.1 | 290.9 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 419.7 | 219.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,142.4 | 594.9 | 1.92× faster |
| greater | 1,024 elements | 555.2 | 288.5 | 1.92× faster |
| equal | 1,024 elements | 560.0 | 290.9 | 1.92× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,948.4 | 2,568.3 | 1.93× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 921.1 | 477.3 | 1.93× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,871.2 | 2,523.0 | 1.93× faster |
| arctan | 3 elements | 387.4 | 200.6 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,127.3 | 583.7 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,855.7 | 1,478.5 | 1.93× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,507.2 | 11,125.8 | 1.93× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,306.9 | 3,258.9 | 1.94× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,143.4 | 12,975.9 | 1.94× faster |
| trunc | 1,024 elements | 693.3 | 357.5 | 1.94× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 940.2 | 484.2 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,131.7 | 582.7 | 1.94× faster |
| log2 | 3 elements | 388.3 | 199.9 | 1.94× faster |
| arcsin | 3 elements | 387.6 | 199.2 | 1.95× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,953.9 | 1,516.6 | 1.95× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,043.3 | 14,393.5 | 1.95× faster |
| exp | 3 elements | 387.7 | 198.9 | 1.95× faster |
| log | 3 elements | 387.3 | 198.7 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,544.6 | 791.2 | 1.95× faster |
| greater equal | 1,024 elements | 563.3 | 288.2 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,966.8 | 1,515.5 | 1.96× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,203.4 | 12,873.7 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,109.4 | 566.5 | 1.96× faster |
| integer remainder | 3 elements, int64 | 384.2 | 196.1 | 1.96× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,112.7 | 5,159.6 | 1.96× faster |
| integer mod | 3 elements, int64 | 384.2 | 195.9 | 1.96× faster |
| 3D vector addition | pre-existing rows | 399.2 | 203.4 | 1.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,181.1 | 601.8 | 1.96× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,080.7 | 550.4 | 1.96× faster |
| 2D vector addition | pre-existing rows | 399.0 | 202.9 | 1.97× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,646.1 | 1,849.9 | 1.97× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 984.6 | 499.1 | 1.97× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 684.0 | 346.6 | 1.97× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 633.2 | 320.7 | 1.97× faster |
| integer operator.power | 3 elements, int64 | 388.1 | 195.9 | 1.98× faster |
| cumprod | 1,024 elements | 5,169.8 | 2,605.5 | 1.98× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,316.6 | 2,676.9 | 1.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,322.0 | 1,169.0 | 1.99× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,407.9 | 708.8 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 297.2 | 149.6 | 1.99× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,252.8 | 18,750.0 | 1.99× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 421.8 | 212.2 | 1.99× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,299.0 | 653.4 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,030.5 | 1,524.2 | 1.99× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.7 | 225.9 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,021.6 | 1,512.8 | 2.00× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 514.2 | 257.3 | 2.00× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,171.9 | 5,090.2 | 2.00× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 922.0 | 461.1 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,027.2 | 1,513.2 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,130.3 | 2,061.9 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.7 | 232.7 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,059.5 | 528.0 | 2.01× faster |
| integer multiply | 1,024 elements, int64 | 754.4 | 375.3 | 2.01× faster |
| multiply | 1,024 elements | 635.8 | 315.9 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,179.3 | 585.1 | 2.02× faster |
| random.uniform | 1,024 elements | 7,934.9 | 3,934.0 | 2.02× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 511.1 | 253.3 | 2.02× faster |
| integer minimum | 1,024 elements, int64 | 686.4 | 340.0 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,023.1 | 506.5 | 2.02× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,921.0 | 4,908.5 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 936.8 | 462.2 | 2.03× faster |
| operator.divmod | 3 elements | 949.0 | 467.8 | 2.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,209.9 | 8,472.5 | 2.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,282.0 | 8,495.9 | 2.03× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,001.3 | 491.4 | 2.04× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,459.5 | 715.5 | 2.04× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 522.2 | 256.0 | 2.04× faster |
| sin | 3 elements | 341.5 | 167.3 | 2.04× faster |
| cos | 3 elements | 343.2 | 168.0 | 2.04× faster |
| frombuffer | 1,024 elements | 253.9 | 124.3 | 2.04× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 599.6 | 293.1 | 2.05× faster |
| frombuffer | 3 elements | 255.1 | 124.6 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 395.6 | 193.2 | 2.05× faster |
| arccos | 3 elements | 336.7 | 164.4 | 2.05× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 540.5 | 263.9 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,881.7 | 1,895.5 | 2.05× faster |
| empty like | 3 elements | 285.0 | 139.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.7 | 222.2 | 2.05× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 605.5 | 294.9 | 2.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,674.0 | 2,275.0 | 2.05× faster |
| Column-major output: less | 16 × 8, float64, transposed | 601.7 | 292.8 | 2.05× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 574.8 | 279.7 | 2.05× faster |
| Column-major output: add | 16 × 8, int64, transposed | 620.0 | 301.7 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 396.7 | 193.0 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,089.1 | 529.1 | 2.06× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 590.6 | 286.7 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 2,021.5 | 2.06× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,453.4 | 5,069.0 | 2.06× faster |
| arange: descending float | 576 elements | 802.1 | 388.8 | 2.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 193.6 | 2.06× faster |
| ndim | 3 elements | 180.0 | 87.2 | 2.06× faster |
| arange: fractional step | 576 elements | 802.6 | 388.6 | 2.07× faster |
| ndim | 1,024 elements | 180.2 | 87.1 | 2.07× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,404.9 | 5,032.4 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 385.2 | 186.2 | 2.07× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,286.6 | 2,555.4 | 2.07× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.2 | 192.9 | 2.07× faster |
| pow | 3 elements | 409.8 | 197.9 | 2.07× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,321.3 | 637.9 | 2.07× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 488.6 | 235.8 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 994.2 | 479.5 | 2.07× faster |
| power | 3 elements | 410.7 | 197.9 | 2.07× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 537.4 | 258.5 | 2.08× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 514.6 | 247.6 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.9 | 549.7 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.2 | 181.3 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,055.1 | 505.9 | 2.09× faster |
| interp.periodic | 1,024 elements | 38,696.4 | 18,540.9 | 2.09× faster |
| concatenate | 1,024 elements | 1,128.4 | 540.4 | 2.09× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,128.5 | 1,975.3 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,403.1 | 671.0 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,099.7 | 525.8 | 2.09× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 543.5 | 259.8 | 2.09× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 453.6 | 216.7 | 2.09× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,633.4 | 2,213.2 | 2.09× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 564.4 | 269.3 | 2.10× faster |
| Output reuse: greater | 512 × 3, float64 | 730.8 | 347.8 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,056.3 | 502.3 | 2.10× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,845.9 | 1,828.5 | 2.10× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 600.9 | 285.7 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 734.0 | 348.6 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,990.1 | 1,417.7 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 940.8 | 445.7 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,993.5 | 1,417.6 | 2.11× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 496.8 | 235.2 | 2.11× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 21,087.6 | 9,974.9 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,186.7 | 1,974.9 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,101.0 | 518.7 | 2.12× faster |
| Column-major output: square | 16 × 8, float64, transposed | 591.7 | 278.2 | 2.13× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 515.5 | 242.3 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,116.0 | 994.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,111.1 | 521.8 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,290.0 | 2,014.0 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,094.9 | 513.2 | 2.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,535.6 | 4,932.0 | 2.14× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 506.0 | 236.9 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,717.5 | 96,640.7 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,016.2 | 475.0 | 2.14× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,211.7 | 565.9 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,055.3 | 1,426.7 | 2.14× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,038.8 | 484.9 | 2.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,095.9 | 96,570.7 | 2.14× faster |
| integer less | 1,024 elements, int64 | 654.2 | 304.8 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.1 | 433.4 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,411.3 | 656.8 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,414.3 | 658.0 | 2.15× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 529.7 | 246.4 | 2.15× faster |
| integer greater | 1,024 elements, int64 | 651.0 | 302.7 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,328.7 | 1,547.8 | 2.15× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 671.2 | 311.7 | 2.15× faster |
| where(condition): 1d | 8 elements | 374.2 | 173.4 | 2.16× faster |
| Arguments: interp period | 512 elements | 16,523.8 | 7,657.5 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,040.9 | 1,871.4 | 2.16× faster |
| integer less equal | 1,024 elements, int64 | 659.4 | 304.5 | 2.17× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,627.5 | 10,443.3 | 2.17× faster |
| column stack | 1,024 elements | 2,866.8 | 1,321.8 | 2.17× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 477.8 | 220.2 | 2.17× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,700.4 | 9,985.1 | 2.17× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 590.3 | 271.5 | 2.17× faster |
| floor | 3 elements | 339.6 | 156.1 | 2.17× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,208.2 | 7,905.2 | 2.18× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,075.2 | 7,832.1 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 808.2 | 370.1 | 2.18× faster |
| integer greater equal | 1,024 elements, int64 | 660.9 | 302.5 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 936.6 | 428.1 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,435.1 | 2,027.0 | 2.19× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 634.3 | 289.8 | 2.19× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 36,951.3 | 16,880.0 | 2.19× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,634.4 | 1,660.2 | 2.19× faster |
| integer divmod | 3 elements, int64 | 927.6 | 423.5 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,085.9 | 495.7 | 2.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,087.7 | 496.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,732.5 | 3,982.0 | 2.19× faster |
| Array method: flatten | 3 elements | 255.2 | 116.3 | 2.19× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,111.5 | 16,878.2 | 2.20× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,898.1 | 2,224.8 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,449.6 | 1,566.0 | 2.20× faster |
| add | 1,024 elements | 718.7 | 325.6 | 2.21× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,640.4 | 1,649.3 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 589.2 | 266.7 | 2.21× faster |
| degrees | 3 elements | 329.1 | 148.6 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 543.3 | 245.2 | 2.22× faster |
| Arguments: bincount weights | 8 elements | 495.0 | 223.4 | 2.22× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,136.1 | 4,122.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,994.2 | 1,349.7 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,098.5 | 494.9 | 2.22× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 531.7 | 239.5 | 2.22× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 594.0 | 267.5 | 2.22× faster |
| deg2rad | 3 elements | 327.5 | 147.4 | 2.22× faster |
| fmax | 1,024 elements | 803.8 | 361.0 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,194.2 | 536.3 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,723.5 | 8,404.8 | 2.23× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 570.9 | 256.0 | 2.23× faster |
| ceil | 3 elements | 338.5 | 151.8 | 2.23× faster |
| hypot | 3 elements | 376.5 | 168.6 | 2.23× faster |
| Output reuse: add | 32,768 elements, packed float64 | 13,843.7 | 6,196.1 | 2.23× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,508.4 | 4,701.0 | 2.24× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,524.1 | 4,707.5 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,173.3 | 524.0 | 2.24× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,105,301.0 | 492,900.0 | 2.24× faster |
| fromiter | 3 elements | 542.9 | 241.9 | 2.24× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,096.6 | 3,161.3 | 2.24× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 710.9 | 316.5 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,073.3 | 477.2 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 19,155.7 | 8,512.3 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 595.7 | 264.6 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,572.5 | 2,030.5 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,452.4 | 1,976.9 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,510.2 | 2,002.4 | 2.25× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 637.6 | 282.9 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 814.7 | 361.3 | 2.26× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,852.5 | 821.2 | 2.26× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 56,942.6 | 25,238.5 | 2.26× faster |
| Array method: copy | 3 elements | 250.2 | 110.8 | 2.26× faster |
| argmax | 1,024 elements | 1,130.3 | 500.6 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,018.9 | 450.9 | 2.26× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,564.5 | 4,674.3 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,019.3 | 450.7 | 2.26× faster |
| floor divide | 1,024 elements | 9,464.4 | 4,184.6 | 2.26× faster |
| rad2deg | 3 elements | 328.8 | 145.2 | 2.26× faster |
| radians | 3 elements | 328.0 | 144.9 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,520.1 | 1,111.8 | 2.27× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,958.8 | 14,096.1 | 2.27× faster |
| concatenate | 3 elements | 585.1 | 257.9 | 2.27× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,511.7 | 4,631.9 | 2.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,879.3 | 7,435.2 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,879.9 | 1,708.5 | 2.27× faster |
| sqrt out | 8 elements | 385.6 | 169.6 | 2.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,131.4 | 7,528.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 412.8 | 181.4 | 2.28× faster |
| Array method: astype | 3 elements | 324.2 | 142.4 | 2.28× faster |
| rint | 1,024 elements | 692.4 | 303.7 | 2.28× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,044.4 | 14,049.6 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.7 | 483.2 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,968.5 | 1,737.0 | 2.28× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,527.0 | 6,791.1 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 415.4 | 2.29× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 714.9 | 312.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 746.7 | 325.7 | 2.29× faster |
| fmin.different | 1,024 elements | 740.4 | 322.8 | 2.29× faster |
| logical and | 3 elements | 373.5 | 162.9 | 2.29× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,524.3 | 1,535.2 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 553.3 | 240.7 | 2.30× faster |
| fmin | 1,024 elements | 790.3 | 343.6 | 2.30× faster |
| integer operator.greater | 1,024 elements, int64 | 676.7 | 293.7 | 2.30× faster |
| integer operator.less | 1,024 elements, int64 | 677.7 | 293.5 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.1 | 478.1 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 751.7 | 325.4 | 2.31× faster |
| isfinite | 3 elements | 390.3 | 168.9 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 611.6 | 264.6 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,092.5 | 472.5 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 410.4 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.3 | 478.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,726.5 | 8,083.0 | 2.32× faster |
| integer equal | 1,024 elements, int64 | 580.7 | 250.6 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 352.9 | 152.1 | 2.32× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 432.1 | 185.9 | 2.32× faster |
| integer operator.less equal | 1,024 elements, int64 | 684.3 | 294.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 830.7 | 357.0 | 2.33× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,827.8 | 4,221.2 | 2.33× faster |
| signbit | 3 elements | 375.9 | 161.3 | 2.33× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 639.4 | 274.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 759.8 | 326.0 | 2.33× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 637.9 | 273.3 | 2.33× faster |
| Arguments: fromiter count | 8 Python integers | 694.2 | 297.3 | 2.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 504.5 | 216.1 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,363.5 | 4,009.0 | 2.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 682.2 | 292.0 | 2.34× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 583.0 | 249.5 | 2.34× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 555.2 | 237.5 | 2.34× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,372.3 | 1,869.3 | 2.34× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,790.2 | 4,183.5 | 2.34× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,640.3 | 1,127.9 | 2.34× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,314.8 | 1,415.1 | 2.34× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,398.7 | 1,023.9 | 2.34× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,038.5 | 2,147.2 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,778.3 | 1,610.1 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.1 | 1,994.9 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,696.5 | 7,957.0 | 2.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,457.7 | 620.3 | 2.35× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 542.5 | 230.8 | 2.35× faster |
| squared distance | 1,024 elements | 1,543.3 | 656.0 | 2.35× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,217.3 | 517.4 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,107.9 | 470.8 | 2.35× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,547.4 | 4,055.4 | 2.35× faster |
| integer operator.add | 1,024 elements, int64 | 711.3 | 301.9 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,017.6 | 431.7 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,789.8 | 1,607.9 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,124.2 | 476.9 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,993.9 | 1,268.3 | 2.36× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 399,310.0 | 169,038.3 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,213.5 | 513.2 | 2.36× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,267.3 | 74,091.7 | 2.37× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 555.4 | 234.8 | 2.37× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,326.6 | 74,097.8 | 2.37× faster |
| Array protocol: unpickle | 3 int64 elements | 2,763.3 | 1,166.7 | 2.37× faster |
| Output reuse: multiply | 8 × 3, float64 | 559.4 | 236.0 | 2.37× faster |
| integer operator.subtract | 1,024 elements, int64 | 712.4 | 300.4 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.2 | 466.7 | 2.37× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,336.2 | 1,405.6 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.5 | 466.1 | 2.37× faster |
| array | 3 elements | 318.7 | 134.1 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 556.8 | 234.2 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 760.0 | 319.2 | 2.38× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,133.8 | 1,733.2 | 2.39× faster |
| diff | 1,024 elements | 2,310.5 | 967.6 | 2.39× faster |
| minimum | 1,024 elements | 663.1 | 277.6 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 545.2 | 228.2 | 2.39× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 622.2 | 260.4 | 2.39× faster |
| arange | 1,024 elements | 666.1 | 278.6 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 831.6 | 347.8 | 2.39× faster |
| bitwise not | 3 elements | 329.7 | 137.8 | 2.39× faster |
| invert | 3 elements | 330.2 | 138.0 | 2.39× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,531.8 | 3,980.6 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,021.5 | 7,522.0 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,969.5 | 1,656.0 | 2.40× faster |
| Output reuse: less | 512 × 3, float64 | 729.0 | 304.1 | 2.40× faster |
| bitwise invert | 3 elements | 330.4 | 137.8 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.9 | 467.1 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,196.0 | 498.2 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,130.7 | 470.7 | 2.40× faster |
| isnan | 1,024 elements | 586.5 | 244.1 | 2.40× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 807.9 | 336.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,089.9 | 453.4 | 2.40× faster |
| atleast 1d | 1,024 elements | 243.9 | 101.4 | 2.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,809.3 | 752.4 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 813.4 | 337.8 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,146.5 | 475.8 | 2.41× faster |
| transpose | 1 × 3 | 372.2 | 154.4 | 2.41× faster |
| Output reuse: not equal | 512 × 3, float64 | 729.6 | 302.3 | 2.41× faster |
| atleast 1d | 3 elements | 244.3 | 101.1 | 2.42× faster |
| Output reuse: add | 1,024 elements, packed float64 | 785.6 | 325.1 | 2.42× faster |
| isnan | 3 elements | 390.4 | 161.4 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,022.3 | 422.3 | 2.42× faster |
| all | 1,024 elements | 2,120.9 | 875.5 | 2.42× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,439.7 | 1,419.8 | 2.42× faster |
| maximum | 1,024 elements | 670.2 | 276.7 | 2.42× faster |
| rint | 3 elements | 372.2 | 153.6 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,116.3 | 460.4 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.4 | 459.6 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,024.4 | 422.4 | 2.42× faster |
| Output reuse: less equal | 512 × 3, float64 | 733.8 | 302.4 | 2.43× faster |
| transpose | 16 × 64 | 374.6 | 154.4 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,845.6 | 1,996.5 | 2.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 529.3 | 218.0 | 2.43× faster |
| Output reuse: equal | 512 × 3, float64 | 729.0 | 300.2 | 2.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 351.6 | 144.7 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,928.0 | 2,028.5 | 2.43× faster |
| empty like | 1,024 elements | 346.8 | 142.7 | 2.43× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 386,202.9 | 158,709.5 | 2.43× faster |
| arange: float stop | 576 elements | 758.7 | 311.5 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 829.9 | 340.5 | 2.44× faster |
| nanmax | 1,024 elements, finite/NaN | 2,856.2 | 1,170.9 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,137.4 | 465.6 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,650.6 | 1,083.3 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,088.0 | 443.0 | 2.46× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,016.7 | 1,634.6 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 907.8 | 369.3 | 2.46× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,103.8 | 4,513.9 | 2.46× faster |
| logical and | 1,024 elements | 1,594.4 | 647.9 | 2.46× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,484.5 | 1,415.2 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,200.0 | 7,391.5 | 2.46× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 17,140.6 | 6,942.9 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 617.0 | 249.8 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,197.6 | 484.8 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 826.7 | 334.2 | 2.47× faster |
| integer not equal | 1,024 elements, int64 | 607.0 | 245.3 | 2.47× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 413.3 | 166.8 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,429.6 | 576.8 | 2.48× faster |
| isinf | 3 elements | 393.8 | 158.8 | 2.48× faster |
| where(condition): 2d | 8 × 2 | 659.3 | 265.7 | 2.48× faster |
| isscalar | 3 elements | 675.6 | 272.2 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 924.1 | 372.1 | 2.48× faster |
| shape | 3 elements | 205.4 | 82.7 | 2.49× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,325.9 | 1,336.6 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,188.9 | 2,082.9 | 2.49× faster |
| operator.floordiv | 3 elements | 415.2 | 166.6 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,126.0 | 2,056.5 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,533.6 | 1,417.6 | 2.49× faster |
| where | 1,024 elements | 1,685.0 | 675.8 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 772.7 | 309.8 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 922.4 | 369.8 | 2.49× faster |
| shape | 1,024 elements | 205.5 | 82.4 | 2.49× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 647.1 | 259.3 | 2.50× faster |
| isscalar | 1,024 elements | 678.6 | 271.7 | 2.50× faster |
| Array method: flatten | 1,024 elements | 456.0 | 182.6 | 2.50× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,515.4 | 9,011.8 | 2.50× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,534.3 | 1,414.6 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,076.9 | 2,031.4 | 2.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,738.2 | 1,494.9 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,734.8 | 6,691.2 | 2.50× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,645.6 | 9,047.8 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,147.5 | 7,649.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,108.1 | 442.5 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,123.0 | 2,043.9 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,248.0 | 6,879.5 | 2.51× faster |
| reshape | 1,024 elements | 703.2 | 280.0 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,749.1 | 6,666.2 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 779.3 | 310.0 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.1 | 440.4 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,163.4 | 2,053.4 | 2.51× faster |
| frombuffer.offset | 1,024 elements | 481.5 | 191.4 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 594.3 | 236.1 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.8 | 439.9 | 2.52× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,485.6 | 4,559.1 | 2.52× faster |
| isclose | 128 × 128, strided float64, broadcast column | 71,707.1 | 28,439.7 | 2.52× faster |
| trunc | 3 elements | 390.0 | 154.7 | 2.52× faster |
| bitwise xor | 1,024 elements | 673.7 | 267.1 | 2.52× faster |
| copysign | 3 elements | 410.2 | 162.3 | 2.53× faster |
| Arguments: tobytes order | 8 × 3, float64 | 364.9 | 144.3 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,513.3 | 1,388.7 | 2.53× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,218.9 | 876.7 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,070.7 | 422.8 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,393.0 | 7,263.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 598.2 | 236.1 | 2.53× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,411.9 | 3,713.6 | 2.53× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,387.9 | 219,262.8 | 2.54× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,552.9 | 1,399.5 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,078.3 | 1,212.3 | 2.54× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,479.5 | 218,948.1 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,561.0 | 7,688.4 | 2.54× faster |
| result type | 3 elements | 183.6 | 72.1 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,077.9 | 423.2 | 2.55× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,593.5 | 1,410.8 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,213.5 | 1,654.0 | 2.55× faster |
| diagonal | 1 × 3 | 609.3 | 239.1 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,507.1 | 6,868.4 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,557.6 | 1,395.5 | 2.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,546.1 | 606.1 | 2.55× faster |
| Array method: copy | 1,024 elements | 442.4 | 173.4 | 2.55× faster |
| result type | 1,024 elements | 183.4 | 71.8 | 2.55× faster |
| integer abs | 3 elements, int64 | 331.2 | 129.7 | 2.55× faster |
| integer absolute | 3 elements, int64 | 330.6 | 129.5 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,171.7 | 2,024.8 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.4 | 365.0 | 2.55× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 852.9 | 333.9 | 2.55× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 383,581.2 | 149,745.4 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 939.3 | 366.6 | 2.56× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 975.1 | 380.4 | 2.56× faster |
| count nonzero | 16,384 values, packed bool | 1,030.0 | 401.6 | 2.56× faster |
| integer operator.equal | 1,024 elements, int64 | 609.7 | 237.6 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,629.1 | 1,413.7 | 2.57× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,951.2 | 759.9 | 2.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,557.2 | 6,446.2 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 403.6 | 157.1 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,005.5 | 7,391.5 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,948.0 | 1,534.0 | 2.57× faster |
| sign | 3 elements | 341.1 | 132.3 | 2.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 589.9 | 228.8 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 915.5 | 355.1 | 2.58× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 19,610.5 | 7,607.1 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,578.5 | 7,206.5 | 2.58× faster |
| count nonzero | 3 elements | 274.9 | 106.6 | 2.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 382,369.9 | 148,222.4 | 2.58× faster |
| frombuffer.offset | 3 elements | 484.5 | 187.7 | 2.58× faster |
| allclose | 128 × 128, strided float64, broadcast column | 74,002.8 | 28,650.6 | 2.58× faster |
| diagonal | 32 × 32 | 617.5 | 239.1 | 2.58× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,103.5 | 427.1 | 2.58× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 955.4 | 369.7 | 2.58× faster |
| Output reuse: square | 512 × 3, float64 | 730.7 | 282.7 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,110.6 | 1,588.9 | 2.59× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 908.1 | 350.8 | 2.59× faster |
| squeeze | 1 × 3 | 286.9 | 110.7 | 2.59× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,972.0 | 1,532.0 | 2.59× faster |
| integer negative | 3 elements, int64 | 362.8 | 139.9 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,775.9 | 684.7 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,098.2 | 423.4 | 2.59× faster |
| true divide | 3 elements | 357.4 | 137.7 | 2.60× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 383,523.2 | 147,750.6 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 913.9 | 352.0 | 2.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,128.9 | 434.7 | 2.60× faster |
| divide | 3 elements | 357.4 | 137.6 | 2.60× faster |
| nonzero | 3 elements | 510.5 | 196.3 | 2.60× faster |
| Output reuse: invert | 512 × 3, int64 | 620.3 | 238.5 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,360.9 | 7,441.0 | 2.60× faster |
| arange | 3 elements | 368.3 | 141.5 | 2.60× faster |
| interp.unordered | 3 elements | 835.8 | 321.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,135.0 | 1,586.5 | 2.61× faster |
| 2D vector component-wise division | pre-existing rows | 402.9 | 154.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,373.5 | 2,057.5 | 2.61× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 382,962.1 | 146,625.6 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,382.5 | 2,060.5 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,723.5 | 6,399.0 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.3 | 356.4 | 2.62× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,821.2 | 2,224.7 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,006.5 | 6,880.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,190.5 | 1,219.0 | 2.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,326.4 | 66,985.6 | 2.62× faster |
| invert | 1,024 elements | 563.4 | 215.0 | 2.62× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 684.4 | 260.8 | 2.62× faster |
| bitwise and | 1,024 elements | 675.6 | 257.3 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,436.1 | 1,688.6 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,156.9 | 440.2 | 2.63× faster |
| positive | 3 elements | 334.6 | 127.3 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 952.2 | 361.5 | 2.63× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,403.7 | 1,292.2 | 2.63× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 18,159.3 | 6,891.7 | 2.63× faster |
| squared length | 16,384 values, packed bool | 1,037.0 | 393.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,545.0 | 6,277.9 | 2.64× faster |
| matmul | 1,024 elements | 885.1 | 335.8 | 2.64× faster |
| bincount | 3 elements | 380.7 | 144.4 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 930.4 | 352.8 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 929.0 | 351.9 | 2.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,364.0 | 66,406.4 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,200.2 | 3,482.6 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,584.6 | 1,732.4 | 2.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,505.1 | 945.6 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 937.5 | 353.8 | 2.65× faster |
| unravel index | 3 elements | 813.0 | 306.8 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,188.3 | 448.4 | 2.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,399.9 | 1,659.2 | 2.65× faster |
| atleast 2d | 1,024 elements | 505.6 | 190.4 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 947.5 | 356.6 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 400.9 | 150.9 | 2.66× faster |
| minimum | 3 elements | 381.7 | 143.6 | 2.66× faster |
| maximum | 3 elements | 381.2 | 143.4 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,308.6 | 1,619.3 | 2.66× faster |
| fabs | 3 elements | 384.2 | 144.3 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 945.2 | 355.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 340.4 | 127.8 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,191.8 | 447.4 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,042.5 | 1,517.4 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,313.9 | 1,618.6 | 2.67× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,468.7 | 5,428.5 | 2.67× faster |
| interp | 3 elements | 839.3 | 314.7 | 2.67× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 384,110.3 | 143,972.2 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,699.5 | 9,248.5 | 2.67× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,284.3 | 2,350.7 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 929.9 | 347.7 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 946.0 | 353.6 | 2.68× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,120.3 | 3,409.1 | 2.68× faster |
| bitwise invert | 1,024 elements | 561.8 | 209.7 | 2.68× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,010.0 | 1,494.9 | 2.68× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,583.2 | 1,334.3 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 948.8 | 353.3 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.7 | 1,518.9 | 2.69× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 632.9 | 235.6 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,147.5 | 4,894.0 | 2.69× faster |
| bitwise not | 1,024 elements | 563.6 | 209.8 | 2.69× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,272.0 | 3,078.3 | 2.69× faster |
| copysign | 1,024 elements | 1,313.4 | 488.7 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 956.0 | 355.7 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,502.5 | 2,046.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,140.9 | 424.1 | 2.69× faster |
| right shift | 1,024 elements | 767.0 | 285.1 | 2.69× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 206,432.4 | 76,649.3 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,075.4 | 1,512.5 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.4 | 437.9 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 940.2 | 348.2 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 940.4 | 348.3 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,097.1 | 1,517.3 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 902.9 | 334.3 | 2.70× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,002.9 | 2,963.3 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,089.3 | 1,514.1 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,127.3 | 417.3 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,559.0 | 9,830.5 | 2.70× faster |
| integer operator.not equal | 1,024 elements, int64 | 632.9 | 234.2 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,091.2 | 1,513.7 | 2.70× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,900.5 | 5,137.9 | 2.71× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,164.1 | 3,386.2 | 2.71× faster |
| reshape | 3 elements | 701.2 | 258.9 | 2.71× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 382,637.6 | 141,250.5 | 2.71× faster |
| logical xor | 3 elements | 370.4 | 136.7 | 2.71× faster |
| floor divide | 3 elements | 391.7 | 144.4 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 948.3 | 349.5 | 2.71× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,926.6 | 5,127.1 | 2.72× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,960.1 | 5,138.6 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,337.0 | 1,595.4 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 960.0 | 353.0 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,825.8 | 671.2 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,005.0 | 1,471.6 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,629.5 | 2,067.5 | 2.72× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 207,063.9 | 75,996.2 | 2.72× faster |
| Output reuse: radians | 8 × 3, float64 | 351.5 | 128.7 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,859.1 | 1,412.8 | 2.73× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,002.8 | 1,465.3 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,256.0 | 1,191.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,358.1 | 1,594.4 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,149.8 | 1,516.4 | 2.74× faster |
| bitwise or | 1,024 elements | 683.3 | 249.7 | 2.74× faster |
| Array protocol: pickle | 3 int64 elements | 4,263.9 | 1,555.8 | 2.74× faster |
| left shift | 1,024 elements | 676.8 | 246.9 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,737.5 | 6,834.5 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,694.0 | 982.2 | 2.74× faster |
| atleast 2d | 3 elements | 522.3 | 190.3 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 652.3 | 237.6 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,017.6 | 370.7 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,108.1 | 403.6 | 2.75× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,046.4 | 5,113.5 | 2.75× faster |
| square | 1,024 elements | 693.9 | 252.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,350.0 | 1,218.5 | 2.75× faster |
| integer maximum | 3 elements, int64 | 372.5 | 135.4 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,026.3 | 372.9 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 654.5 | 237.7 | 2.75× faster |
| dot | 1,024 elements | 652.0 | 236.7 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,141.5 | 9,853.5 | 2.75× faster |
| integer divide | 3 elements, int64 | 846.2 | 307.2 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 655.2 | 237.4 | 2.76× faster |
| integer minimum | 3 elements, int64 | 372.0 | 134.7 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,336.5 | 1,208.0 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,199.0 | 434.1 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,417.0 | 6,306.0 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,181.2 | 1,513.8 | 2.76× faster |
| Arguments: bincount weights | 512 elements | 1,022.7 | 370.1 | 2.76× faster |
| sqrt | 3 elements | 327.0 | 118.3 | 2.76× faster |
| fmin | 3 elements | 446.8 | 161.6 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,131.9 | 408.5 | 2.77× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,560.8 | 16,438.8 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,896.5 | 9,329.1 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,473.4 | 530.6 | 2.78× faster |
| negative | 3 elements | 343.7 | 123.8 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,047.5 | 376.5 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,049.0 | 376.5 | 2.79× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,876.1 | 192,255.4 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,307.4 | 1,544.9 | 2.79× faster |
| in-place right shift | 1,024 elements | 1,394.5 | 500.0 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,046.0 | 375.0 | 2.79× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,208.2 | 2,224.0 | 2.79× faster |
| fmax | 3 elements | 444.2 | 159.1 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,168.0 | 417.8 | 2.80× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,527.1 | 1,260.0 | 2.80× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,132.4 | 404.2 | 2.80× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 908.6 | 324.2 | 2.80× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,280.4 | 2,240.1 | 2.80× faster |
| Arguments: take clip | 512 × 3, float64 | 2,395.4 | 854.0 | 2.80× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,074.8 | 13,217.9 | 2.80× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,023.9 | 3,216.2 | 2.81× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,032.6 | 8,199.1 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,029.2 | 366.2 | 2.81× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 540,173.6 | 192,175.5 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 925.7 | 329.0 | 2.81× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,350.9 | 479.9 | 2.82× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,334.4 | 7,222.0 | 2.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 351.0 | 124.6 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.2 | 1,420.1 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 343.6 | 122.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,009.3 | 1,422.9 | 2.82× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,276.2 | 2,937.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 932.9 | 331.0 | 2.82× faster |
| absolute | 3 elements | 343.1 | 121.7 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,201.1 | 3,263.7 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,982.9 | 1,412.5 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,185.3 | 420.3 | 2.82× faster |
| integer true divide | 3 elements, int64 | 868.1 | 307.8 | 2.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 691.9 | 245.0 | 2.82× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,113.6 | 3,224.4 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 344.1 | 121.7 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,193.5 | 4,666.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,405.5 | 2,265.0 | 2.83× faster |
| operator.xor | 1,024 elements | 705.2 | 249.4 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,167.4 | 412.7 | 2.83× faster |
| where(condition): 2d | 512 × 2 | 5,413.6 | 1,913.3 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,047.8 | 370.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,049.1 | 370.1 | 2.83× faster |
| abs | 3 elements | 342.7 | 120.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 926.7 | 326.8 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,027.5 | 361.8 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,012.5 | 9,156.5 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,843.2 | 1,000.4 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,059.3 | 372.6 | 2.84× faster |
| logical xor | 1,024 elements | 1,588.0 | 558.3 | 2.84× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 211,136.7 | 74,227.3 | 2.84× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 210,554.5 | 74,017.1 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,234.4 | 1,488.5 | 2.84× faster |
| logical not | 3 elements | 342.0 | 120.2 | 2.85× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 211,035.0 | 74,166.1 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,522.1 | 2,289.5 | 2.85× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 210,775.7 | 73,893.1 | 2.85× faster |
| logical and: int64 / float scalar first | 576 elements | 1,817.9 | 637.3 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,017.5 | 356.3 | 2.86× faster |
| round.decimals | 3 elements | 2,407.3 | 842.9 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,261.5 | 9,187.5 | 2.86× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,716.5 | 600.5 | 2.86× faster |
| around.decimals | 3 elements | 2,410.5 | 842.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,261.3 | 1,488.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,151.5 | 402.0 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 932.7 | 325.4 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,082.2 | 1,420.9 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,406.0 | 1,185.0 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 931.3 | 324.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,617.5 | 2,300.0 | 2.88× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 929.1 | 322.6 | 2.88× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 252,884,012.2 | 87,710,878.3 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,851.0 | 8,605.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,087.9 | 376.6 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,293.9 | 1,486.2 | 2.89× faster |
| logical and: int64 / float scalar | 576 elements | 1,831.6 | 633.9 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,811.5 | 8,586.0 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,746.5 | 950.1 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,459.2 | 504.8 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,110.6 | 8,683.5 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,106.1 | 382.5 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,028.2 | 355.4 | 2.89× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 712.6 | 245.8 | 2.90× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,103.9 | 2,104.7 | 2.90× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,187.1 | 1,443.7 | 2.90× faster |
| Output reuse: sign | 512 × 3, float64 | 1,687.7 | 581.5 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,045.6 | 1,048.8 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 687.0 | 236.6 | 2.90× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 980,748.8 | 337,672.8 | 2.90× faster |
| hypot | 1,024 elements | 9,253.1 | 3,185.8 | 2.90× faster |
| integer positive | 1,024 elements, int64 | 591.3 | 203.6 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,162.4 | 2,120.5 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 686.8 | 236.2 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,707.0 | 2,306.5 | 2.91× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 688.8 | 236.8 | 2.91× faster |
| integer operator.invert | 3 elements, int64 | 349.9 | 120.2 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,029.7 | 353.6 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,114.6 | 382.7 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,893.5 | 1,336.5 | 2.91× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,856.2 | 2,009.7 | 2.91× faster |
| logical or | 3 elements | 374.5 | 128.5 | 2.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 844.9 | 289.9 | 2.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 328.5 | 112.7 | 2.91× faster |
| flip | 3 elements | 447.5 | 153.5 | 2.91× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,070.4 | 2,082.1 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,531.5 | 1,210.5 | 2.92× faster |
| isclose | 128 × 128, strided int64, broadcast column | 76,524.2 | 26,205.7 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 958.9 | 328.2 | 2.92× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,098.1 | 2,428.7 | 2.92× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 970.5 | 332.0 | 2.92× faster |
| Output reuse: clip | 512 × 3, float64 | 2,373.6 | 811.7 | 2.92× faster |
| flip | 1,024 elements | 449.2 | 153.6 | 2.92× faster |
| integer power | 3 elements, int64 | 364.3 | 124.5 | 2.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 780.0 | 266.6 | 2.93× faster |
| sign | 1,024 elements | 1,187.6 | 405.8 | 2.93× faster |
| fliplr | 1,024 elements | 370.9 | 126.7 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,028.2 | 351.3 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,638.4 | 6,025.3 | 2.93× faster |
| integer pow | 3 elements, int64 | 364.2 | 124.4 | 2.93× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,985.7 | 2,044.0 | 2.93× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,860.4 | 634.5 | 2.93× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,101.4 | 2,079.3 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.9 | 1,421.3 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,879.0 | 8,474.5 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,629.3 | 6,003.1 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 957.7 | 325.8 | 2.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,043.2 | 354.6 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,536.0 | 1,201.9 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,438.4 | 1,168.7 | 2.94× faster |
| isneginf | 1,024 elements | 1,778.8 | 604.0 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 966.4 | 328.1 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,769.5 | 1,279.5 | 2.95× faster |
| fliplr | 3 elements | 367.6 | 124.6 | 2.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,171.1 | 397.0 | 2.95× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,305.3 | 5,188.6 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,467.4 | 1,174.6 | 2.95× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,871.6 | 634.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,237.0 | 2,788.0 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,301.3 | 1,455.9 | 2.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 755.2 | 255.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,115.9 | 377.4 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.4 | 388.7 | 2.96× faster |
| bitwise or | 3 elements | 366.3 | 123.7 | 2.96× faster |
| operator.matmul | 1,024 elements | 875.6 | 295.7 | 2.96× faster |
| bitwise xor | 3 elements | 364.0 | 122.9 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,127.0 | 380.5 | 2.96× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,744.2 | 1,600.2 | 2.96× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,163.5 | 392.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,794.1 | 8,005.0 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,518.3 | 1,183.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,858.4 | 8,016.0 | 2.98× faster |
| logical not | 1,024 elements | 1,059.5 | 355.8 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,354.3 | 1,126.1 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.5 | 375.4 | 2.98× faster |
| Output reuse: floor | 8 × 3, float64 | 339.9 | 114.0 | 2.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,052.0 | 2,699.0 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,534.1 | 1,183.1 | 2.99× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,990.2 | 2,003.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,923.7 | 976.5 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,644.5 | 1,216.5 | 3.00× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 644.9 | 215.3 | 3.00× faster |
| integer less | 3 elements, int64 | 365.6 | 121.9 | 3.00× faster |
| operator.right shift | 1,024 elements | 811.1 | 270.4 | 3.00× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,129.2 | 2,375.8 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,492.8 | 1,163.8 | 3.00× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,261.1 | 2,085.9 | 3.00× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,324.2 | 2,772.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,989.5 | 1,328.5 | 3.00× faster |
| bitwise and | 3 elements | 367.2 | 122.2 | 3.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,612.2 | 68,735.9 | 3.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 21,471.3 | 7,138.3 | 3.01× faster |
| round.decimals | 1,024 elements | 3,743.5 | 1,244.5 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,494.6 | 1,161.7 | 3.01× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,849.6 | 68,685.6 | 3.01× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,796.1 | 596.0 | 3.01× faster |
| integer greater equal | 3 elements, int64 | 367.4 | 121.8 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 537,298.5 | 178,122.4 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,519.0 | 1,166.3 | 3.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,242.5 | 2,731.3 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,523.4 | 1,166.6 | 3.02× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,021.9 | 12,257.9 | 3.02× faster |
| around.decimals | 1,024 elements | 3,765.0 | 1,246.4 | 3.02× faster |
| integer greater | 3 elements, int64 | 366.3 | 121.2 | 3.02× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,043.9 | 2,661.4 | 3.02× faster |
| integer less equal | 3 elements, int64 | 366.5 | 121.1 | 3.03× faster |
| not equal | 3 elements | 377.0 | 124.5 | 3.03× faster |
| less equal | 3 elements | 376.6 | 124.3 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,556.0 | 2,163.0 | 3.03× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 540,207.3 | 177,961.3 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,077.1 | 354.6 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,111.3 | 365.4 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,123.3 | 369.2 | 3.04× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,151.4 | 7,606.7 | 3.04× faster |
| integer not equal | 3 elements, int64 | 365.6 | 120.1 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,327.3 | 1,092.9 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,098.5 | 360.7 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 717.4 | 235.5 | 3.05× faster |
| linspace: dtype=bool | 512 samples | 6,116.7 | 2,007.7 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,102.0 | 7,910.0 | 3.05× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,161.6 | 157,413.8 | 3.05× faster |
| integer equal | 3 elements, int64 | 365.6 | 119.8 | 3.05× faster |
| sort | 3 elements, non-monotonic | 835.6 | 273.7 | 3.05× faster |
| equal | 3 elements | 379.1 | 124.1 | 3.05× faster |
| Output reuse: sign | 8 × 3, float64 | 357.9 | 117.2 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,309.0 | 7,956.5 | 3.06× faster |
| Arguments: searchsorted right | 512 elements | 963.1 | 314.9 | 3.06× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 478,691.4 | 156,478.5 | 3.06× faster |
| operator.left shift | 1,024 elements | 714.6 | 233.5 | 3.06× faster |
| in-place floor divide | 3 elements | 979.5 | 320.0 | 3.06× faster |
| less | 3 elements | 378.7 | 123.7 | 3.06× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,740.2 | 1,221.0 | 3.06× faster |
| Output reuse: rint | 8 × 3, float64 | 326.8 | 106.7 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,916.0 | 1,277.9 | 3.06× faster |
| integer operator.invert | 1,024 elements, int64 | 575.4 | 187.7 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,194.0 | 1,368.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,559.6 | 4,420.2 | 3.07× faster |
| copy | 3 elements | 430.2 | 140.2 | 3.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 339.9 | 110.6 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,173.5 | 381.8 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,339.8 | 1,086.1 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,709.5 | 1,531.0 | 3.08× faster |
| greater equal | 3 elements | 378.2 | 122.9 | 3.08× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,111.0 | 2,634.8 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,766.5 | 7,393.5 | 3.08× faster |
| random.rand | 3 elements | 543.6 | 176.5 | 3.08× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,327.0 | 12,113.6 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,197.7 | 388.6 | 3.08× faster |
| inner | 1,024 elements | 891.7 | 289.1 | 3.08× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,401.8 | 2,398.6 | 3.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 643.1 | 208.2 | 3.09× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,301.0 | 2,362.7 | 3.09× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,248,322.8 | 20,465,156.3 | 3.09× faster |
| isposinf | 1,024 elements | 2,245.0 | 726.4 | 3.09× faster |
| column stack | 3 elements | 1,734.4 | 561.0 | 3.09× faster |
| Output reuse: signbit | 8 × 3, float64 | 331.0 | 107.0 | 3.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,895.5 | 612.4 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,857.5 | 1,568.5 | 3.10× faster |
| in-place left shift | 1,024 elements | 1,264.0 | 408.0 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,315.0 | 1,391.0 | 3.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,048.0 | 982.5 | 3.10× faster |
| remainder | 3 elements | 389.9 | 125.7 | 3.10× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,639.8 | 2,462.3 | 3.10× faster |
| integer operator.absolute | 3 elements, int64 | 351.7 | 113.3 | 3.10× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,395.7 | 8,501.6 | 3.10× faster |
| squared length | 1,024 elements | 727.7 | 234.4 | 3.10× faster |
| mod | 3 elements | 389.3 | 125.3 | 3.11× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 162,650.6 | 52,371.3 | 3.11× faster |
| integer add | 3 elements, int64 | 363.6 | 117.0 | 3.11× faster |
| ptp | 1,024 elements | 2,457.4 | 790.7 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,964.0 | 7,388.5 | 3.11× faster |
| bool | scalar 1,024 | 260.4 | 83.8 | 3.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,794.6 | 4,757.5 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,104.9 | 355.3 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,463.7 | 1,112.9 | 3.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,656.7 | 1,817.0 | 3.11× faster |
| integer multiply | 3 elements, int64 | 363.7 | 116.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,823.5 | 1,227.0 | 3.12× faster |
| nanmin | 1,024 elements, finite/NaN | 2,827.1 | 905.7 | 3.12× faster |
| vecdot | 1,024 elements | 859.2 | 275.2 | 3.12× faster |
| Output reuse: negative | 8 × 3, float64 | 338.6 | 108.4 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.3 | 355.0 | 3.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,923.4 | 1,255.0 | 3.13× faster |
| bool | scalar 3 | 260.5 | 83.3 | 3.13× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 926.2 | 295.9 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 381.6 | 121.9 | 3.13× faster |
| argmin | 1,024 elements | 1,145.4 | 365.8 | 3.13× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,249.7 | 1,037.5 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,848.3 | 1,547.3 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,230.5 | 1,668.5 | 3.13× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,590.8 | 1,145.2 | 3.14× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 162,381.7 | 51,765.7 | 3.14× faster |
| greater | 3 elements | 379.5 | 121.0 | 3.14× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,175.8 | 2,921.5 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,320.1 | 419.8 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,164.7 | 370.4 | 3.14× faster |
| right shift | 3 elements | 362.4 | 114.9 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,758.4 | 1,190.6 | 3.16× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,051.1 | 60,188.5 | 3.16× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,481.8 | 1,102.5 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,120.6 | 987.7 | 3.16× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,633.9 | 176,155.3 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 10,985.8 | 3,475.5 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,060.2 | 5,712.3 | 3.16× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,269.7 | 2,299.3 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,123.1 | 987.3 | 3.16× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,304.7 | 1,044.4 | 3.16× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,319.8 | 60,126.9 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,120.8 | 354.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,255.5 | 1,660.0 | 3.17× faster |
| distance | 1,024 elements | 2,277.1 | 718.2 | 3.17× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,768.3 | 175,892.2 | 3.17× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,250.6 | 1,024.5 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,071.3 | 5,695.2 | 3.17× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,046.8 | 1,904.1 | 3.18× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 942.0 | 296.6 | 3.18× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,474.5 | 464.2 | 3.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,356.1 | 1,055.8 | 3.18× faster |
| array equal | 1,024 elements | 1,650.8 | 519.0 | 3.18× faster |
| integer subtract | 3 elements, int64 | 363.1 | 114.0 | 3.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,595.3 | 1,442.7 | 3.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,489.5 | 466.5 | 3.19× faster |
| squared length | 128 values, packed bool | 250.2 | 78.3 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,506.3 | 471.2 | 3.20× faster |
| Output reuse: abs | 8 × 3, float64 | 342.1 | 107.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,386.3 | 1,059.2 | 3.20× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,072.9 | 648.1 | 3.20× faster |
| Output reuse: isnan | 8 × 3, float64 | 345.9 | 108.1 | 3.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 309.8 | 96.8 | 3.20× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.9 | 114.5 | 3.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,036.8 | 1,258.9 | 3.21× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,476.9 | 460.6 | 3.21× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,631.0 | 1,131.0 | 3.21× faster |
| vstack | 1,024 elements | 2,570.2 | 800.2 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,502.3 | 1,713.1 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,912.0 | 1,217.9 | 3.21× faster |
| Arguments: take wrap | 8 × 3, float64 | 955.1 | 297.3 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 686.6 | 213.7 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,608.7 | 1,123.1 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,909.6 | 1,216.7 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 968.4 | 301.3 | 3.21× faster |
| linspace: dtype=int64 | 512 samples | 7,082.1 | 2,203.2 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,509.8 | 1,713.5 | 3.22× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 40,210.5 | 12,499.3 | 3.22× faster |
| ix | 1,024 elements | 1,956.5 | 606.8 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,601.0 | 1,425.9 | 3.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,818.8 | 1,493.4 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,374.1 | 1,043.8 | 3.23× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,757.1 | 1,161.7 | 3.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,732.5 | 1,154.0 | 3.23× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,391.0 | 4,756.5 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,213.9 | 1,300.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,271.0 | 3,476.5 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,221.4 | 1,301.8 | 3.24× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,798.0 | 4,555.5 | 3.25× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,242.5 | 2,536.6 | 3.25× faster |
| in-place power | 1,024 elements | 827.5 | 254.5 | 3.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,001.5 | 615.5 | 3.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,387.8 | 1,656.8 | 3.25× faster |
| Array protocol: contains | 1,024 int64 elements | 1,784.1 | 548.3 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,602.3 | 1,106.2 | 3.26× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,842.5 | 1,179.1 | 3.26× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,302.2 | 5,614.6 | 3.26× faster |
| left shift | 3 elements | 368.5 | 112.8 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,625.3 | 1,109.4 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,175.0 | 4,643.0 | 3.27× faster |
| 2D vector unary plus | pre-existing rows | 374.3 | 114.3 | 3.28× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,306.6 | 58,078.4 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.9 | 1,405.6 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,245.4 | 1,293.8 | 3.28× faster |
| Array method: prod | 1,024 elements | 1,759.3 | 536.0 | 3.28× faster |
| integer operator.true divide | 3 elements, int64 | 891.7 | 271.5 | 3.28× faster |
| fmin.different | 3 elements | 413.5 | 125.9 | 3.28× faster |
| Output reuse: positive | 8 × 3, float64 | 339.4 | 103.3 | 3.29× faster |
| 3D vector unary plus | pre-existing rows | 374.7 | 113.9 | 3.29× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,365.8 | 1,022.4 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,181.5 | 1,269.5 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,127.9 | 1,554.0 | 3.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,472.8 | 1,959.3 | 3.30× faster |
| in-place power | 3 elements | 481.5 | 145.5 | 3.31× faster |
| Arguments: take clip | 8 × 3, float64 | 959.9 | 290.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,038.5 | 917.7 | 3.31× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,150.8 | 2,760.7 | 3.31× faster |
| Output reuse: isfinite | 8 × 3, float64 | 346.8 | 104.5 | 3.32× faster |
| flatnonzero | 3 elements | 929.8 | 279.7 | 3.32× faster |
| integer operator.positive | 3 elements, int64 | 380.0 | 114.3 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,806.0 | 1,144.5 | 3.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 310.6 | 93.3 | 3.33× faster |
| ix | 3 elements | 1,955.3 | 587.1 | 3.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 955.0 | 286.7 | 3.33× faster |
| array equiv | 1,024 elements | 2,010.6 | 603.6 | 3.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 313.3 | 94.0 | 3.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,246.0 | 143,030.2 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,772.0 | 4,724.5 | 3.34× faster |
| cumsum | 1,024 elements | 3,970.6 | 1,189.3 | 3.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,290.1 | 1,882.6 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,934.5 | 1,177.5 | 3.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,539.4 | 7,642.8 | 3.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 350.5 | 104.9 | 3.34× faster |
| copy | 1,024 elements | 702.8 | 210.1 | 3.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.4 | 544.8 | 3.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,418.0 | 1,917.5 | 3.35× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,959.0 | 2,377.4 | 3.35× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,148.8 | 142,863.7 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,355.4 | 3,385.5 | 3.35× faster |
| diag | 3 elements | 1,166.5 | 347.6 | 3.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 346.8 | 103.3 | 3.36× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,097.4 | 2,412.3 | 3.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,277.7 | 7,800.8 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 5,660.8 | 1,679.9 | 3.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 305.9 | 90.7 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,137.0 | 1,227.0 | 3.37× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,891.8 | 1,153.2 | 3.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,435.7 | 1,018.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,513.0 | 1,928.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,594.0 | 3,430.5 | 3.38× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,612.3 | 1,068.3 | 3.38× faster |
| Array method: sum | 1,024 elements | 813.5 | 240.4 | 3.38× faster |
| diag | 32 elements | 1,494.8 | 441.8 | 3.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,828.0 | 7,626.6 | 3.39× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 314.6 | 92.7 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,295.5 | 3,327.5 | 3.39× faster |
| 2D vector negation | pre-existing rows | 362.8 | 106.7 | 3.40× faster |
| Array method: max | 3 elements | 573.8 | 168.7 | 3.40× faster |
| Array method: min | 3 elements | 576.8 | 169.4 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,460.6 | 1,014.7 | 3.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 317.4 | 93.0 | 3.41× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,028.4 | 1,179.9 | 3.41× faster |
| 3D vector negation | pre-existing rows | 363.5 | 106.3 | 3.42× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,686.8 | 1,078.4 | 3.42× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,094.0 | 2,365.3 | 3.42× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,460.7 | 718.7 | 3.42× faster |
| full | 1,024 elements | 1,037.7 | 303.1 | 3.42× faster |
| rollaxis | 16 × 64 | 618.2 | 180.4 | 3.43× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,864.4 | 1,127.3 | 3.43× faster |
| Output reuse: invert | 8 × 3, int64 | 332.7 | 97.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,372.3 | 983.5 | 3.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,453.4 | 1,881.5 | 3.43× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 744.2 | 216.6 | 3.44× faster |
| integer operator.positive | 1,024 elements, int64 | 626.6 | 182.4 | 3.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 961.4 | 279.6 | 3.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,437.8 | 4,482.7 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,631.5 | 3,664.5 | 3.45× faster |
| broadcast arrays | 1,024 elements | 1,230.3 | 356.9 | 3.45× faster |
| broadcast arrays | 3 elements | 1,220.4 | 354.0 | 3.45× faster |
| diff | 3 elements | 1,763.0 | 510.7 | 3.45× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,393.5 | 403.5 | 3.45× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,823.1 | 1,104.6 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,722.1 | 1,940.4 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,765.0 | 3,395.0 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,108.0 | 319.7 | 3.47× faster |
| full like | 1,024 elements | 1,198.6 | 345.4 | 3.47× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,264.0 | 364.0 | 3.47× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,735.7 | 123,344.3 | 3.48× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,818.0 | 1,097.4 | 3.48× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 492,439.1 | 141,392.0 | 3.48× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,297.9 | 8,986.2 | 3.48× faster |
| Array method: prod | 3 elements | 681.8 | 195.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,553.5 | 1,305.0 | 3.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 485,108.7 | 139,020.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,754.1 | 1,362.0 | 3.49× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,870.8 | 21,735.6 | 3.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.9 | 547.3 | 3.49× faster |
| arange: float dtype | 576 elements | 715.8 | 204.8 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,870.9 | 3,676.0 | 3.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 9,895.3 | 2,824.8 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 29,345.7 | 8,366.8 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,784.4 | 1,078.6 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,691.5 | 3,613.5 | 3.51× faster |
| eye | 2 × 2 | 1,138.7 | 324.0 | 3.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,312.9 | 373.5 | 3.51× faster |
| trace | 32 × 32 | 1,019.0 | 289.7 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,642.9 | 3,306.0 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,461.5 | 5,523.4 | 3.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,496.2 | 991.8 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,615.9 | 1,309.0 | 3.53× faster |
| hstack | 1,024 elements | 1,862.1 | 528.0 | 3.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,315.2 | 372.8 | 3.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,605.5 | 1,021.4 | 3.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,373.3 | 1,521.5 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,835.5 | 1,084.7 | 3.54× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,876.4 | 8,448.2 | 3.54× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,083.2 | 21,792.7 | 3.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,072.6 | 2,281.2 | 3.54× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,270.4 | 2,049.7 | 3.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,387.5 | 1,518.9 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,998.0 | 3,662.4 | 3.55× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,275.0 | 359.0 | 3.55× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,186.8 | 2,586.5 | 3.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,399.7 | 1,518.2 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,102.1 | 870.3 | 3.56× faster |
| Array method: any | 3 elements | 1,146.6 | 321.5 | 3.57× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,926.2 | 156,112.0 | 3.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,081.7 | 863.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,786.1 | 1,339.0 | 3.57× faster |
| Output reuse: fmin | 8 × 3, float64 | 569.9 | 159.3 | 3.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,428.2 | 1,517.3 | 3.58× faster |
| rollaxis | 1 × 3 | 616.6 | 172.2 | 3.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 433,948.4 | 121,145.8 | 3.58× faster |
| linspace: retstep=True | 512 samples | 5,132.0 | 1,432.6 | 3.58× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,320.2 | 368.4 | 3.58× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,718.7 | 1,872.6 | 3.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,691.5 | 1,305.9 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,408.0 | 5,400.0 | 3.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,365.3 | 379.7 | 3.60× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,321.5 | 154,647.9 | 3.60× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,868.9 | 7,734.3 | 3.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,324.0 | 2,031.8 | 3.60× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,306.0 | 362.3 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,841.1 | 1,065.5 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,038.0 | 3,055.5 | 3.61× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,308.5 | 362.2 | 3.61× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,408.0 | 389.5 | 3.62× faster |
| int64 | scalar 3 | 294.4 | 81.4 | 3.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,744.6 | 1,311.0 | 3.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 975.5 | 269.5 | 3.62× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 220,050.6 | 60,728.6 | 3.62× faster |
| cross | 1,024 × 3 | 22,983.8 | 6,338.7 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,719.6 | 1,025.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,497.5 | 3,715.5 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,918.0 | 3,279.1 | 3.63× faster |
| int64 | scalar 1,024 | 294.9 | 81.1 | 3.64× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,463.1 | 55,072.9 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,682.0 | 1,010.5 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 979.9 | 268.9 | 3.64× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,863.5 | 54,555.8 | 3.65× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,878.4 | 1,611.8 | 3.65× faster |
| intp | scalar 3 | 294.8 | 80.8 | 3.65× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 723.4 | 198.3 | 3.65× faster |
| intp | scalar 1,024 | 294.6 | 80.7 | 3.65× faster |
| linspace: endpoint=False | 512 samples | 4,617.2 | 1,265.4 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,849.0 | 2,972.0 | 3.65× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,649.1 | 2,094.6 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,069.0 | 1,386.0 | 3.66× faster |
| integer operator.greater equal | 3 elements, int64 | 395.4 | 108.1 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,210.9 | 1,421.5 | 3.67× faster |
| integer operator.less | 3 elements, int64 | 397.7 | 108.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,844.0 | 1,320.5 | 3.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,141.0 | 583.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,925.0 | 2,977.5 | 3.67× faster |
| integer operator.less equal | 3 elements, int64 | 394.8 | 107.6 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,472.9 | 1,762.9 | 3.67× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 61,355.1 | 16,707.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,843.1 | 1,317.5 | 3.68× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,233.6 | 335.3 | 3.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,918.5 | 1,065.1 | 3.68× faster |
| eye | 32 × 32 | 1,548.0 | 420.6 | 3.68× faster |
| integer operator.equal | 3 elements, int64 | 396.2 | 107.6 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,675.5 | 1,268.0 | 3.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,259.1 | 1,426.0 | 3.69× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,537.5 | 1,500.7 | 3.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,370.1 | 1,997.0 | 3.69× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,024.2 | 548.2 | 3.69× faster |
| argwhere | 1,024 elements | 5,136.5 | 1,390.8 | 3.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,353.0 | 1,719.5 | 3.69× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,921.2 | 1,060.4 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,190.2 | 1,403.6 | 3.70× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,686.4 | 2,078.3 | 3.70× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,935.9 | 9,170.6 | 3.70× faster |
| integer operator.not equal | 3 elements, int64 | 394.7 | 106.5 | 3.71× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,841.6 | 12,096.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,993.5 | 2,965.4 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,201.0 | 3,290.1 | 3.71× faster |
| tan | 3 elements | 649.7 | 175.1 | 3.71× faster |
| stack | 1,024 elements | 2,617.9 | 705.4 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,392.1 | 1,182.0 | 3.72× faster |
| integer operator.greater | 3 elements, int64 | 395.2 | 106.2 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,357.4 | 1,171.0 | 3.72× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,242.1 | 1,676.4 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,046.0 | 2,966.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,065.5 | 3,238.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,402.3 | 1,181.2 | 3.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,128.9 | 1,643.8 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,388.2 | 1,176.1 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,387.8 | 1,175.4 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,368.4 | 1,170.2 | 3.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 979.8 | 262.3 | 3.74× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,150.9 | 2,446.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,734.0 | 3,669.9 | 3.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,791.8 | 1,012.9 | 3.74× faster |
| array equal | 3 elements | 1,249.6 | 333.7 | 3.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,041.9 | 1,345.5 | 3.75× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,236.1 | 329.9 | 3.75× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,880.7 | 1,569.1 | 3.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,855.0 | 1,294.5 | 3.75× faster |
| trace | 1 × 3 | 1,009.4 | 269.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,679.0 | 1,246.5 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,834.6 | 1,285.5 | 3.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,386.7 | 1,431.1 | 3.76× faster |
| count nonzero | 128 values, packed bool | 249.0 | 66.1 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,227.0 | 1,386.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,342.9 | 1,416.0 | 3.77× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,514.4 | 400.5 | 3.78× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,159.0 | 834.9 | 3.78× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,321.2 | 16,727.7 | 3.79× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 982.4 | 259.5 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,727.5 | 1,247.5 | 3.79× faster |
| integer operator.add | 3 elements, int64 | 394.3 | 103.9 | 3.79× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 63,590.4 | 16,750.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,406.5 | 3,268.0 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,731.8 | 5,194.5 | 3.80× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 232,661.4 | 61,246.5 | 3.80× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 370,687.0 | 97,564.1 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 907.8 | 238.8 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,338.0 | 1,404.1 | 3.80× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,003.8 | 263.8 | 3.81× faster |
| Output reuse: fmax | 8 × 3, float64 | 575.7 | 151.3 | 3.81× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,861.1 | 8,100.9 | 3.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,146.9 | 1,349.8 | 3.81× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,032.1 | 70,984.3 | 3.82× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,197.4 | 313.6 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,632.0 | 1,211.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,897.5 | 2,848.5 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.1 | 310.8 | 3.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 998.6 | 260.5 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,782.0 | 3,589.0 | 3.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,093.2 | 70,482.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,059.5 | 3,652.5 | 3.85× faster |
| array equiv | 3 elements | 1,565.0 | 406.3 | 3.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 833.0 | 216.3 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,301.2 | 856.6 | 3.85× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,919.6 | 757.5 | 3.85× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,957.4 | 5,171.6 | 3.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,686.1 | 1,729.2 | 3.87× faster |
| operator.right shift | 3 elements | 394.1 | 101.9 | 3.87× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,791.3 | 462.8 | 3.87× faster |
| ravel multi index | 3 elements | 1,005.8 | 259.8 | 3.87× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,149.3 | 2,104.4 | 3.87× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 42,080.6 | 10,832.6 | 3.88× faster |
| integer operator.multiply | 3 elements, int64 | 393.8 | 101.3 | 3.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 404.9 | 103.9 | 3.90× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,247.8 | 319.8 | 3.90× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,995.6 | 1,280.0 | 3.90× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,262.0 | 1,600.9 | 3.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,239.0 | 2,103.6 | 3.92× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,576.3 | 1,168.4 | 3.92× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,005.2 | 256.4 | 3.92× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.5 | 300.8 | 3.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,122.8 | 286.0 | 3.93× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,236.1 | 569.4 | 3.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,441.8 | 367.1 | 3.93× faster |
| linalg.norm | 1,024 elements | 1,247.3 | 317.6 | 3.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,595.6 | 1,169.3 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,341.5 | 1,103.5 | 3.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,830.7 | 972.3 | 3.94× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,745.0 | 1,458.1 | 3.94× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,654.4 | 927.5 | 3.94× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 793.4 | 201.3 | 3.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 447.4 | 113.3 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,185.5 | 1,566.0 | 3.95× faster |
| integer operator.subtract | 3 elements, int64 | 391.3 | 99.0 | 3.95× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,205.5 | 304.9 | 3.95× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 479.2 | 121.1 | 3.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,306.1 | 1,088.5 | 3.96× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,590.5 | 654.6 | 3.96× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,332.9 | 1,094.4 | 3.96× faster |
| operator.left shift | 3 elements | 399.0 | 100.7 | 3.96× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,927.4 | 486.3 | 3.96× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 478.9 | 120.8 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 837.2 | 211.0 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,316.1 | 1,591.0 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,313.1 | 2,345.0 | 3.97× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,592.0 | 399.9 | 3.98× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,613.0 | 907.6 | 3.98× faster |
| vstack | 3 elements | 1,925.5 | 483.6 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 842.2 | 211.5 | 3.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,704.0 | 1,432.1 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.4 | 293.7 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.3 | 234.1 | 3.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,819.5 | 5,212.5 | 3.99× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,140.5 | 1,536.0 | 4.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,629.6 | 407.2 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 838.8 | 209.4 | 4.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 921.2 | 229.8 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,725.9 | 1,677.2 | 4.01× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,158.7 | 288.7 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,090.6 | 3,261.5 | 4.01× faster |
| Output reuse: copysign | 8 × 3, float64 | 550.0 | 136.8 | 4.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 938.8 | 233.4 | 4.02× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,995.8 | 495.3 | 4.03× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,551.5 | 385.0 | 4.03× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,908.8 | 969.6 | 4.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 935.5 | 232.0 | 4.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,598.0 | 396.2 | 4.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.2 | 302.9 | 4.04× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,650.1 | 904.0 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 858.8 | 212.3 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,149.8 | 284.2 | 4.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,533.8 | 626.1 | 4.05× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,409.5 | 1,336.4 | 4.05× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 184,058.3 | 45,427.9 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,271.5 | 3,274.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,120.5 | 1,262.1 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 851.7 | 209.8 | 4.06× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 496.8 | 122.3 | 4.06× faster |
| rad2deg | 1,024 elements | 1,731.2 | 426.3 | 4.06× faster |
| logical or | 1,024 elements | 1,603.2 | 394.6 | 4.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,184.9 | 291.5 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 857.4 | 210.7 | 4.07× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,919.4 | 962.5 | 4.07× faster |
| operator.xor | 3 elements | 416.3 | 102.2 | 4.07× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 634,727.6 | 155,719.6 | 4.08× faster |
| degrees | 1,024 elements | 1,736.7 | 426.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,369.5 | 3,278.5 | 4.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,093.0 | 757.9 | 4.08× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,686.0 | 1,637.3 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,144.0 | 1,747.0 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,494.5 | 1,097.6 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,333.0 | 3,254.0 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,965.7 | 479.6 | 4.10× faster |
| divmod | 3 elements | 932.4 | 227.5 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 861.2 | 210.0 | 4.10× faster |
| outer | 1,024 elements | 12,390.1 | 3,017.3 | 4.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 871.2 | 212.1 | 4.11× faster |
| Output reuse: argmin | 8 × 3, float64 | 868.7 | 211.4 | 4.11× faster |
| Arguments: fromiter count | 512 Python integers | 10,219.0 | 2,485.1 | 4.11× faster |
| linalg.det | 32 × 32 | 9,605.2 | 2,333.4 | 4.12× faster |
| determinant | 32 × 32 | 9,644.4 | 2,342.3 | 4.12× faster |
| squared length | 128 values, stepped bool | 287.3 | 69.8 | 4.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,468.5 | 1,084.4 | 4.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 948.7 | 229.8 | 4.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,203.6 | 291.5 | 4.13× faster |
| Array protocol: iter | 3 int64 elements | 570.3 | 137.9 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 875.8 | 211.8 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 840.4 | 203.2 | 4.14× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 182,931.3 | 44,170.6 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 929.1 | 223.9 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 885.1 | 213.2 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,201.3 | 289.2 | 4.15× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 166,384.0 | 40,048.4 | 4.15× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,159.5 | 1,240.2 | 4.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,114.0 | 1,229.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,545.5 | 611.5 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,677.5 | 643.0 | 4.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,627.0 | 49,611.2 | 4.16× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 417,601.4 | 100,242.3 | 4.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,186.8 | 524.9 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,578.5 | 5,419.0 | 4.17× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,277.3 | 49,026.8 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,649.0 | 635.5 | 4.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 570.3 | 136.8 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 934.4 | 224.0 | 4.17× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,959.9 | 1,187.6 | 4.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,821.1 | 48,557.2 | 4.18× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,860.2 | 11,691.7 | 4.18× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,824.0 | 1,631.3 | 4.18× faster |
| Output reuse: minimum | 8 × 3, float64 | 571.3 | 136.5 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,113.5 | 5,043.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,188.0 | 1,239.0 | 4.19× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.2 | 287.8 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,495.5 | 5,372.0 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,830.5 | 5,212.5 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,702.0 | 1,598.0 | 4.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 943.7 | 225.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 891.6 | 212.5 | 4.20× faster |
| positive | 1,024 elements | 815.1 | 194.1 | 4.20× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,626.1 | 48,237.2 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,397.0 | 1,283.9 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,405.6 | 1,048.0 | 4.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,539.5 | 2,979.5 | 4.21× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 415,544.7 | 98,682.0 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 889.6 | 211.3 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.7 | 288.3 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 885.4 | 210.1 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,209.5 | 998.0 | 4.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,851.1 | 675.8 | 4.22× faster |
| ones | 1,024 elements | 1,099.4 | 260.6 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,133.0 | 1,216.5 | 4.22× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,166.1 | 513.0 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.5 | 281.2 | 4.22× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 166,277.3 | 39,347.2 | 4.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,851.5 | 673.8 | 4.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,301.6 | 1,250.0 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,162.5 | 274.1 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,389.0 | 563.0 | 4.24× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,035.4 | 1,186.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,954.0 | 931.0 | 4.25× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,009.3 | 708.2 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.5 | 578.0 | 4.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,189.7 | 1,690.7 | 4.25× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,399.7 | 798.9 | 4.26× faster |
| full like | 3 elements | 889.4 | 208.9 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,746.8 | 879.1 | 4.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,395.8 | 1,969.0 | 4.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,994.7 | 1,405.6 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,815.5 | 894.0 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 922.5 | 216.1 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,165.5 | 272.9 | 4.27× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,549.7 | 830.9 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,607.6 | 1,777.4 | 4.28× faster |
| amin | 1,024 elements | 1,472.7 | 344.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,599.5 | 606.9 | 4.28× faster |
| amax | 1,024 elements | 1,464.0 | 341.5 | 4.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,025.3 | 938.3 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,205.2 | 280.8 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 872.6 | 203.3 | 4.29× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,926.5 | 1,380.4 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,527.2 | 1,519.9 | 4.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,269.0 | 761.0 | 4.30× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,987.8 | 1,160.7 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,698.9 | 860.6 | 4.30× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,642.5 | 1,312.8 | 4.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.3 | 288.6 | 4.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,159.7 | 2,124.1 | 4.31× faster |
| full | 3 elements | 717.5 | 166.2 | 4.32× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 524.3 | 121.4 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,496.5 | 578.0 | 4.32× faster |
| repeat | 3 elements | 820.2 | 189.8 | 4.32× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 195,544.0 | 45,213.4 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.8 | 278.5 | 4.33× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,386.0 | 551.0 | 4.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,463.1 | 17,656.5 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,631.5 | 606.5 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,652.5 | 5,212.0 | 4.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,775.0 | 866.5 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,764.0 | 5,223.6 | 4.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,854.5 | 5,013.5 | 4.36× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,228.4 | 1,428.5 | 4.36× faster |
| fromiter | 1,024 elements | 20,102.3 | 4,609.0 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,195.5 | 274.0 | 4.36× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,128.4 | 1,404.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.5 | 562.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,893.5 | 891.5 | 4.37× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,910.9 | 98,205.8 | 4.37× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,353.0 | 1,910.9 | 4.37× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,002.4 | 1,143.7 | 4.37× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,099.4 | 708.2 | 4.38× faster |
| logical and: int64 / int scalar first | 576 elements | 1,883.7 | 430.4 | 4.38× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,437.8 | 17,685.9 | 4.38× faster |
| Output reuse: positive | 512 × 3, float64 | 975.2 | 222.6 | 4.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 432,245.9 | 98,640.8 | 4.38× faster |
| interp | 1,024 elements | 7,384.7 | 1,684.5 | 4.38× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,546.4 | 1,489.2 | 4.40× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,939.9 | 1,350.3 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,020.6 | 232.0 | 4.40× faster |
| take | 1,024 elements | 2,338.6 | 531.4 | 4.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,376.0 | 1,219.7 | 4.41× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,300.1 | 44,302.1 | 4.41× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,608.6 | 44,133.5 | 4.41× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 896.6 | 203.2 | 4.41× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 380,503.8 | 86,220.7 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,189.8 | 495.7 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,158.7 | 262.2 | 4.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,210.8 | 1,405.4 | 4.42× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,484.8 | 1,467.1 | 4.42× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,206.0 | 724.4 | 4.43× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,223.5 | 728.3 | 4.43× faster |
| Arguments: index range | 512 × 3, float64 | 26,845.9 | 6,063.8 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,166.1 | 263.1 | 4.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,466.6 | 1,458.7 | 4.43× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 380,876.4 | 85,915.6 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,465.5 | 555.0 | 4.44× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 518,464.0 | 116,698.7 | 4.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,393.8 | 1,212.7 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,317.5 | 521.0 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,587.7 | 356.4 | 4.45× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 521,581.3 | 117,023.3 | 4.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,492.5 | 559.0 | 4.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 537.0 | 120.4 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,790.1 | 6,001.5 | 4.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 521,295.8 | 116,636.1 | 4.47× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,734.4 | 1,282.9 | 4.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,352.0 | 1,644.1 | 4.47× faster |
| Output reuse: sum | 512 × 3, float64 | 8,836.7 | 1,971.5 | 4.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,632.7 | 809.1 | 4.49× faster |
| logical and: int64 / int scalar | 576 elements | 1,916.6 | 426.6 | 4.49× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,201.7 | 712.3 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,806.0 | 846.5 | 4.50× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 526,258.9 | 116,985.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.5 | 564.0 | 4.51× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 828.7 | 183.8 | 4.51× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,217.1 | 2,042.8 | 4.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,997.5 | 885.0 | 4.52× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 527.3 | 116.7 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,646.5 | 585.5 | 4.52× faster |
| where | 3 elements | 771.7 | 170.4 | 4.53× faster |
| Array method: any | 1,024 elements | 1,482.3 | 326.9 | 4.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,076.3 | 1,779.9 | 4.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 431,455.2 | 95,048.0 | 4.54× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,453.5 | 320.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,307.2 | 5,998.5 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,045.8 | 229.6 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,514.0 | 4,503.5 | 4.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 528.0 | 115.9 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 917.8 | 201.4 | 4.56× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,103.1 | 42,785.9 | 4.56× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,215.9 | 704.9 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,050.6 | 230.1 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,216.0 | 485.3 | 4.57× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 983.0 | 215.2 | 4.57× faster |
| coplanar: integer points | 10,000 elements | 123,938.1 | 27,093.6 | 4.57× faster |
| fabs | 1,024 elements | 1,831.8 | 400.4 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,661.5 | 4,513.0 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,861.9 | 1,061.5 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,840.8 | 1,056.4 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,110.1 | 242.2 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,572.0 | 559.5 | 4.60× faster |
| count nonzero | 1,024 elements | 785.4 | 170.7 | 4.60× faster |
| round | 1,024 elements | 1,273.0 | 276.6 | 4.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 559.9 | 121.6 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,467.9 | 536.0 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,015.7 | 437.0 | 4.61× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,115.7 | 42,084.1 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,071.0 | 232.0 | 4.62× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,567.1 | 43,873.0 | 4.62× faster |
| 2D vector addition | existing row, tuple as right operand | 670.8 | 145.3 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,210.6 | 695.0 | 4.62× faster |
| identity | 2 × 2 | 1,619.0 | 350.4 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,192.5 | 905.5 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.2 | 226.8 | 4.63× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,427.0 | 44,131.9 | 4.63× faster |
| interp.unordered | 1,024 elements | 61,452.4 | 13,261.0 | 4.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 547.6 | 118.0 | 4.64× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 484,988.2 | 104,467.6 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,920.0 | 1,274.6 | 4.64× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,958.7 | 420.9 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,056.7 | 226.7 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,359.5 | 506.0 | 4.66× faster |
| vecdot | 3 elements | 738.8 | 158.4 | 4.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,018.6 | 2,574.9 | 4.67× faster |
| matmul | 3 elements | 790.9 | 169.4 | 4.67× faster |
| moveaxis | 16 × 64 | 2,117.7 | 453.4 | 4.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,792.3 | 1,239.7 | 4.67× faster |
| moveaxis | 1 × 3 | 2,106.5 | 450.7 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,761.0 | 590.5 | 4.68× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,659.4 | 1,209.9 | 4.68× faster |
| Output reuse: greater | 8 × 3, float64 | 550.7 | 117.6 | 4.68× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,754.1 | 43,295.8 | 4.68× faster |
| identity | 32 × 32 | 2,107.7 | 450.1 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,184.5 | 4,523.0 | 4.68× faster |
| Output reuse: less | 8 × 3, float64 | 548.6 | 117.1 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,538.0 | 541.0 | 4.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 491,559.7 | 104,741.2 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,570.0 | 547.5 | 4.69× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,144.3 | 2,793.8 | 4.70× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,875.7 | 823.4 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,979.0 | 1,267.0 | 4.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,111.0 | 870.5 | 4.72× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,755.5 | 1,429.9 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,401.5 | 4,528.5 | 4.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,957.9 | 836.8 | 4.73× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,998.7 | 422.0 | 4.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 427,791.2 | 90,179.3 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,392.5 | 925.4 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,238.9 | 893.0 | 4.75× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,605.9 | 1,811.8 | 4.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 556.1 | 117.0 | 4.75× faster |
| Output reuse: equal | 8 × 3, float64 | 551.3 | 116.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,669.0 | 561.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,085.5 | 1,694.0 | 4.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,965.4 | 830.5 | 4.77× faster |
| ones like | 1,024 elements | 1,400.1 | 293.2 | 4.78× faster |
| repeat | 1,024 elements | 2,892.5 | 605.3 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,612.5 | 546.5 | 4.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,965.0 | 1,247.0 | 4.78× faster |
| stack | 3 elements | 1,775.9 | 370.9 | 4.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,057.1 | 2,098.2 | 4.79× faster |
| around | 1,024 elements | 1,518.7 | 316.8 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,298.5 | 4,442.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,959.7 | 1,241.9 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,433.0 | 4,465.5 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,732.3 | 777.1 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,434.0 | 506.5 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,072.6 | 223.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,389.5 | 1,743.5 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,073.0 | 223.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,468.0 | 512.6 | 4.81× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,062.2 | 100,362.3 | 4.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,889.9 | 2,457.6 | 4.84× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,671.5 | 552.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,590.0 | 534.5 | 4.85× faster |
| in-place bitwise xor | 1,024 elements | 1,234.1 | 254.5 | 4.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,221.3 | 2,107.5 | 4.85× faster |
| 2D vector subtraction | existing row, tuple as left operand | 679.2 | 140.0 | 4.85× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,942.4 | 107,785.2 | 4.85× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,521.8 | 1,137.8 | 4.85× faster |
| bincount | 1,024 elements | 1,307.5 | 269.3 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,136.5 | 234.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,441.0 | 502.5 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,080.4 | 222.4 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,336.5 | 1,098.0 | 4.86× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,213.4 | 107,592.2 | 4.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,624.0 | 1,156.4 | 4.86× faster |
| random.randint | 1,024 elements | 11,886.2 | 2,442.9 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 666.1 | 136.9 | 4.87× faster |
| clip | 1,024 elements | 2,260.4 | 464.4 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,607.0 | 535.5 | 4.87× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,432.0 | 294.0 | 4.87× faster |
| in-place bitwise or | 1,024 elements | 1,193.0 | 244.9 | 4.87× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 273,093.8 | 56,065.7 | 4.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,056.4 | 107,140.9 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,413.0 | 495.1 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,813.5 | 576.5 | 4.88× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,974.0 | 1,019.2 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 674.6 | 138.2 | 4.88× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,949.6 | 107,148.7 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,578.5 | 528.0 | 4.88× faster |
| integer power | 1,024 elements, int64 | 2,359.9 | 483.0 | 4.89× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,370.3 | 13,380.0 | 4.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,477.5 | 4,598.5 | 4.89× faster |
| nonzero | 1,024 elements | 2,976.1 | 608.7 | 4.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,391.5 | 1,714.9 | 4.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,353.9 | 1,093.3 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,146.7 | 234.0 | 4.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,258.5 | 868.6 | 4.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,986.7 | 812.3 | 4.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,280.0 | 870.8 | 4.91× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 273,762.1 | 55,680.2 | 4.92× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,272.7 | 1,478.8 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,526.1 | 4,578.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,594.0 | 526.4 | 4.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,887.0 | 991.5 | 4.93× faster |
| integer pow | 1,024 elements, int64 | 2,391.6 | 484.5 | 4.94× faster |
| in-place bitwise and | 1,024 elements | 1,264.4 | 256.0 | 4.94× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,961.9 | 36,403.0 | 4.94× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 335,630.1 | 67,887.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,617.0 | 529.0 | 4.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,734.8 | 1,158.1 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,591.0 | 523.0 | 4.95× faster |
| array | 1,024 elements | 30,181.9 | 6,090.7 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,681.0 | 540.5 | 4.96× faster |
| prod | 1,024 elements | 2,372.9 | 476.8 | 4.98× faster |
| 2D vector addition | existing row, tuple as left operand | 701.6 | 140.9 | 4.98× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,834.4 | 67,809.7 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,372.0 | 476.1 | 4.98× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,124.1 | 1,429.4 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,567.0 | 1,116.0 | 4.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,918.9 | 1,987.3 | 4.99× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 338,991.7 | 67,809.9 | 5.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,375.0 | 3,673.7 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,464.5 | 492.6 | 5.00× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,026.1 | 35,927.6 | 5.01× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,950.1 | 8,765.3 | 5.01× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 339,722.5 | 67,735.6 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,728.0 | 1,141.0 | 5.02× faster |
| 3D vector addition | existing row, tuple as left operand | 706.2 | 140.6 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 702.3 | 139.5 | 5.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,723.0 | 938.0 | 5.04× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,852.5 | 2,351.9 | 5.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 697.3 | 138.3 | 5.04× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,894.4 | 573.8 | 5.04× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,547.5 | 1,099.4 | 5.05× faster |
| 3D vector addition | existing row, tuple as right operand | 730.6 | 144.7 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,754.5 | 1,139.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.0 | 498.5 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,796.5 | 552.5 | 5.06× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,094.4 | 1,203.7 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,532.0 | 500.0 | 5.06× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,961.9 | 1,176.7 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.5 | 512.5 | 5.07× faster |
| Output reuse: stack | 8 × 3, float64 | 2,284.5 | 450.2 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,460.4 | 483.5 | 5.09× faster |
| broadcast to | 3 elements | 2,059.3 | 404.1 | 5.10× faster |
| broadcast to | 1,024 elements | 2,062.9 | 404.7 | 5.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,472.5 | 485.0 | 5.10× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,727.1 | 1,318.0 | 5.10× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,245.1 | 1,027.6 | 5.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,850.0 | 949.5 | 5.11× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,419.6 | 14,362.8 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 708.6 | 138.6 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,246.7 | 439.4 | 5.11× faster |
| Array protocol: repr | 1,024 int64 elements | 29,727.1 | 5,808.3 | 5.12× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,686.9 | 68,305.6 | 5.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,597.5 | 507.0 | 5.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,632.0 | 512.5 | 5.14× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,619.4 | 5,374.1 | 5.14× faster |
| zeros like: dtype=bool | 8 elements | 1,068.9 | 207.9 | 5.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 683.4 | 132.9 | 5.14× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,621.5 | 67,934.8 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,035.0 | 1,172.0 | 5.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 722.5 | 140.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,737.5 | 1,111.0 | 5.16× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,155.9 | 1,578.5 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,754.2 | 920.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,886.5 | 1,138.0 | 5.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,220.5 | 429.2 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,758.5 | 533.1 | 5.17× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,015.2 | 52,362.2 | 5.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,518.5 | 486.5 | 5.18× faster |
| broadcast shapes | 3 elements | 1,274.1 | 245.5 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,856.4 | 1,127.5 | 5.19× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 8,793.0 | 1,692.1 | 5.20× faster |
| take | 3 elements | 898.6 | 172.9 | 5.20× faster |
| broadcast shapes | 1,024 elements | 1,273.3 | 244.9 | 5.20× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,985.9 | 1,535.9 | 5.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,862.5 | 52,061.4 | 5.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 520.8 | 99.9 | 5.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,530.0 | 485.0 | 5.22× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,659.3 | 49,759.5 | 5.22× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,649.2 | 2,232.2 | 5.22× faster |
| Arguments: index range | 8 × 3, float64 | 2,086.4 | 399.7 | 5.22× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,016.6 | 12,261.9 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,488.0 | 1,051.0 | 5.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,434.5 | 465.5 | 5.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,767.0 | 528.9 | 5.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,625.5 | 883.5 | 5.24× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 482,957.9 | 92,242.4 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,423.7 | 1,226.3 | 5.24× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,623.7 | 71,889.3 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,530.5 | 482.9 | 5.24× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,896.0 | 72,219.4 | 5.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,660.0 | 506.5 | 5.25× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,571.1 | 34,736.8 | 5.26× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,093.0 | 1,157.7 | 5.26× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,140.2 | 4,203.1 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,411.5 | 1,026.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,546.0 | 1,047.0 | 5.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 731.9 | 138.1 | 5.30× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,263.2 | 238.3 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,985.5 | 1,126.6 | 5.31× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 755.0 | 142.0 | 5.32× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,636.3 | 1,059.0 | 5.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,902.4 | 920.2 | 5.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 728.8 | 136.7 | 5.33× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,498.4 | 656.4 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,115.5 | 1,147.0 | 5.33× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 185,144.7 | 34,699.6 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,725.0 | 510.5 | 5.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,612.9 | 489.5 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,930.5 | 1,110.5 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,227.1 | 229.7 | 5.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,638.5 | 1,429.3 | 5.34× faster |
| zeros like: dtype=int | 8 elements | 1,064.3 | 199.1 | 5.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,327.0 | 1,743.5 | 5.35× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 314,146.4 | 58,695.4 | 5.35× faster |
| zeros like: dtype=float | 8 elements | 1,063.5 | 198.7 | 5.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,215.1 | 226.9 | 5.35× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,551.6 | 2,157.0 | 5.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,621.9 | 862.5 | 5.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,204.5 | 1,716.0 | 5.36× faster |
| meshgrid | two 32-element vectors | 12,404.1 | 2,310.6 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,489.5 | 1,022.5 | 5.37× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,227.4 | 228.4 | 5.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,187.3 | 1,150.4 | 5.38× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,445.2 | 454.6 | 5.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 715.1 | 132.8 | 5.38× faster |
| flatnonzero | 1,024 elements | 3,493.2 | 648.5 | 5.39× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,181.1 | 1,146.9 | 5.39× faster |
| zeros like: dtype=bool | 512 elements | 1,161.6 | 215.4 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,602.0 | 1,038.5 | 5.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,562.6 | 660.4 | 5.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 756.2 | 140.2 | 5.39× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,509.8 | 649.8 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,682.5 | 1,049.0 | 5.42× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 317,750.4 | 58,653.4 | 5.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,170.0 | 1,322.4 | 5.42× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,625.8 | 1,037.3 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,991.5 | 920.0 | 5.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,971.2 | 1,097.8 | 5.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,517.5 | 462.5 | 5.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,775.5 | 1,611.7 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,235.6 | 226.8 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,981.6 | 1,098.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,649.5 | 486.0 | 5.45× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,939.3 | 1,088.6 | 5.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,473.3 | 2,285.0 | 5.46× faster |
| zeros like: dtype=int | 512 elements | 1,277.9 | 233.7 | 5.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,977.6 | 361.6 | 5.47× faster |
| indices | 32 × 32 | 3,474.4 | 634.9 | 5.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,930.5 | 901.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 773.5 | 141.3 | 5.47× faster |
| deg2rad | 1,024 elements | 1,727.5 | 315.5 | 5.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,873.5 | 1,071.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,787.5 | 508.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,522.0 | 459.5 | 5.49× faster |
| radians | 1,024 elements | 1,725.4 | 314.3 | 5.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,746.5 | 864.0 | 5.49× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 661.0 | 119.8 | 5.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,127.5 | 745.9 | 5.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,625.0 | 835.3 | 5.54× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,875.4 | 2,144.5 | 5.54× faster |
| Array method: mean | 1,024 elements | 2,395.7 | 432.3 | 5.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,369.5 | 427.5 | 5.54× faster |
| zeros like: dtype=float | 512 elements | 1,285.7 | 231.7 | 5.55× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,372.0 | 427.5 | 5.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,491.5 | 449.0 | 5.55× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,486.3 | 1,524.9 | 5.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,291.0 | 769.5 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,881.7 | 872.0 | 5.60× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,777.6 | 495.9 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,424.0 | 611.1 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,465.0 | 439.5 | 5.61× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,586.3 | 995.9 | 5.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,373.5 | 423.0 | 5.61× faster |
| Arguments: interp period | 8 elements | 9,217.4 | 1,641.9 | 5.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,433.5 | 432.9 | 5.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 661.3 | 117.5 | 5.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,473.5 | 972.5 | 5.63× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,568.6 | 989.3 | 5.63× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,664.7 | 1,006.0 | 5.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,205.7 | 924.4 | 5.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 664.1 | 117.9 | 5.63× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,205.1 | 1,101.4 | 5.63× faster |
| outer | 3 elements | 1,917.6 | 340.3 | 5.64× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,687.3 | 129,471.6 | 5.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,096.9 | 129,678.9 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,027.0 | 891.5 | 5.64× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,567.1 | 1,163.7 | 5.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,877.0 | 509.1 | 5.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,614.5 | 993.0 | 5.65× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,483.0 | 438.5 | 5.66× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,573.7 | 1,159.1 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,861.0 | 1,031.0 | 5.68× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 645.4 | 113.4 | 5.69× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 646.5 | 113.5 | 5.70× faster |
| Output reuse: mean | 512 × 3, float64 | 11,309.2 | 1,974.2 | 5.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 433,724.9 | 75,680.6 | 5.73× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,771.2 | 10,076.9 | 5.73× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,916.2 | 2,076.5 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,036.0 | 876.0 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,430.5 | 422.5 | 5.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,407.3 | 417.9 | 5.76× faster |
| Output reuse: radians | 512 × 3, float64 | 2,391.2 | 414.8 | 5.76× faster |
| searchsorted | 3 elements | 949.2 | 164.4 | 5.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,475.0 | 428.5 | 5.78× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,663.8 | 806.9 | 5.78× faster |
| argsort | 3 elements, non-monotonic | 1,178.3 | 203.7 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,380.5 | 929.5 | 5.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,563.0 | 442.4 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,667.5 | 460.1 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.5 | 439.5 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,616.0 | 449.9 | 5.81× faster |
| 2D vector cross product | pre-existing rows | 445.7 | 76.6 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,853.5 | 833.0 | 5.83× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,477.7 | 27,189.7 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,020.9 | 346.3 | 5.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,668.5 | 456.9 | 5.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,351.9 | 402.5 | 5.84× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 760.5 | 130.0 | 5.85× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,458.5 | 1,616.8 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,736.0 | 809.4 | 5.85× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,010.0 | 53,647.3 | 5.85× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 312,082.0 | 53,302.7 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,325.6 | 397.0 | 5.86× faster |
| integer operator.power | 1,024 elements, int64 | 3,734.4 | 637.5 | 5.86× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,811.0 | 990.0 | 5.87× faster |
| expand dims | 3 elements | 1,340.1 | 228.0 | 5.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,617.9 | 615.2 | 5.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,831.2 | 991.3 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,339.5 | 397.5 | 5.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,578.5 | 437.5 | 5.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,444.6 | 583.9 | 5.90× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,216.4 | 1,052.5 | 5.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,010.1 | 340.3 | 5.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 405.5 | 5.91× faster |
| expand dims | 1,024 elements | 1,352.9 | 228.5 | 5.92× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,438.0 | 26,731.5 | 5.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,251.2 | 1,054.6 | 5.93× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,207.8 | 1,215.8 | 5.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,277.0 | 721.0 | 5.93× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 768.1 | 129.5 | 5.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,138.0 | 865.7 | 5.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,533.5 | 426.4 | 5.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,565.5 | 431.4 | 5.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,674.4 | 1,121.3 | 5.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,709.5 | 455.0 | 5.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,787.5 | 467.5 | 5.96× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,448.4 | 410.5 | 5.96× faster |
| Array method: sum | 3 elements | 587.4 | 98.4 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,302.5 | 719.2 | 5.98× faster |
| Output reuse: right shift | 8 × 3, int64 | 664.5 | 111.0 | 5.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,359.0 | 393.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,678.7 | 445.1 | 6.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,781.5 | 462.0 | 6.02× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,519.5 | 418.0 | 6.03× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,655.5 | 439.5 | 6.04× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,426.5 | 401.5 | 6.04× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,578.5 | 426.5 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,992.5 | 825.0 | 6.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,431.6 | 567.0 | 6.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,562.0 | 423.1 | 6.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,777.6 | 458.5 | 6.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,545.5 | 420.0 | 6.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,728.0 | 450.0 | 6.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,695.1 | 1,104.2 | 6.06× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,347.0 | 386.5 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,762.5 | 784.0 | 6.07× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,132.6 | 350.7 | 6.08× faster |
| unique: return index | 512 elements | 14,656.4 | 2,407.9 | 6.09× faster |
| around | 3 elements | 1,017.3 | 167.1 | 6.09× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,628.5 | 430.5 | 6.11× faster |
| inner | 3 elements | 759.6 | 124.3 | 6.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,227.9 | 200.9 | 6.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 429.5 | 6.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 668.8 | 109.3 | 6.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,628.0 | 429.6 | 6.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,581.6 | 1,074.2 | 6.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,482.5 | 405.0 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,316.0 | 702.5 | 6.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,523.4 | 1,061.0 | 6.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,971.6 | 4,223.7 | 6.15× faster |
| operator.matmul | 3 elements | 799.2 | 129.9 | 6.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,784.8 | 1,102.3 | 6.16× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,667.7 | 920.1 | 6.16× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,186.6 | 841.4 | 6.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,976.2 | 4,202.3 | 6.18× faster |
| Output reuse: stack | 512 × 3, float64 | 7,275.2 | 1,176.0 | 6.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,690.8 | 273.2 | 6.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,321.0 | 375.0 | 6.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,752.5 | 444.5 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,303.6 | 1,340.5 | 6.19× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 163,561.7 | 26,398.7 | 6.20× faster |
| interp.periodic | 3 elements | 9,042.2 | 1,458.0 | 6.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,737.5 | 441.1 | 6.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,240.5 | 198.9 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,285.0 | 1,326.0 | 6.25× faster |
| split | 1,024 elements | 6,487.0 | 1,037.8 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.5 | 404.5 | 6.25× faster |
| argmin | 3 elements | 922.8 | 147.5 | 6.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,057.4 | 1,127.7 | 6.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,873.0 | 1,094.3 | 6.28× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,027.1 | 1,275.1 | 6.30× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,012.1 | 952.0 | 6.32× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,643.8 | 893.6 | 6.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,185.0 | 662.5 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,634.5 | 1,364.9 | 6.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,702.5 | 427.1 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,593.0 | 1,357.0 | 6.33× faster |
| sum | 1,024 elements | 1,572.0 | 247.9 | 6.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,836.5 | 605.0 | 6.34× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,905.0 | 773.3 | 6.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,981.8 | 1,257.8 | 6.35× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,675.8 | 894.1 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,448.0 | 1,015.5 | 6.35× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,226.3 | 1,136.8 | 6.36× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,350.2 | 212.2 | 6.36× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,355.0 | 526.9 | 6.37× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 480,520.5 | 75,222.1 | 6.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,893.5 | 609.5 | 6.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,795.6 | 437.3 | 6.39× faster |
| argmax | 3 elements | 922.4 | 144.3 | 6.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,538.0 | 396.0 | 6.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,837.0 | 442.2 | 6.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,669.5 | 415.5 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,782.5 | 1,365.0 | 6.43× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,542.2 | 1,945.6 | 6.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,978.0 | 1,236.8 | 6.45× faster |
| array split | 1,024 elements | 6,051.0 | 937.6 | 6.45× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,637.8 | 54,123.3 | 6.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,408.8 | 527.4 | 6.46× faster |
| in-place bitwise or | 3 elements | 921.4 | 142.5 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,550.5 | 1,321.0 | 6.47× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 44,626.9 | 6,894.1 | 6.47× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,813.2 | 53,985.1 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,966.0 | 611.5 | 6.49× faster |
| in-place bitwise xor | 3 elements | 941.5 | 145.1 | 6.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,081.8 | 936.3 | 6.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,880.5 | 442.8 | 6.50× faster |
| hstack | 3 elements | 1,209.8 | 185.8 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,543.0 | 1,309.0 | 6.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,054.0 | 1,080.5 | 6.53× faster |
| in-place bitwise and | 3 elements | 941.0 | 144.0 | 6.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,701.0 | 1,331.5 | 6.53× faster |
| in-place right shift | 3 elements | 940.6 | 143.5 | 6.55× faster |
| in-place mod | 3 elements | 918.1 | 140.0 | 6.56× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,787.0 | 50,440.2 | 6.56× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,423.7 | 50,314.9 | 6.57× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,860.0 | 1,801.8 | 6.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,735.8 | 1,628.5 | 6.59× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,822.3 | 275.9 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,998.5 | 605.0 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,494.5 | 377.0 | 6.62× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,956.3 | 1,504.2 | 6.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,030.3 | 1,213.0 | 6.62× faster |
| in-place left shift | 3 elements | 954.5 | 144.0 | 6.63× faster |
| split | 3 elements | 5,742.0 | 866.0 | 6.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,218.2 | 937.7 | 6.63× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,403.0 | 10,153.0 | 6.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,760.6 | 1,620.2 | 6.64× faster |
| ptp | 3 elements | 2,058.1 | 309.1 | 6.66× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,957.7 | 442.4 | 6.69× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,719.8 | 1,600.4 | 6.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,749.8 | 1,598.1 | 6.73× faster |
| ones like | 3 elements | 1,058.7 | 157.3 | 6.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,433.7 | 510.1 | 6.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,061.5 | 1,048.0 | 6.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,114.3 | 610.4 | 6.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,813.3 | 1,895.6 | 6.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,675.0 | 543.0 | 6.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,681.8 | 839.2 | 6.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,223.5 | 10,071.4 | 6.77× faster |
| remainder | 1,024 elements | 8,044.2 | 1,185.4 | 6.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,008.7 | 296.0 | 6.79× faster |
| array split | 3 elements | 5,266.0 | 775.1 | 6.79× faster |
| mod | 1,024 elements | 8,051.2 | 1,184.5 | 6.80× faster |
| zeros like | 1,024 elements | 1,232.9 | 181.3 | 6.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,670.4 | 980.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,296.0 | 777.0 | 6.82× faster |
| Array method: mean | 3 elements | 1,992.1 | 291.9 | 6.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,159.6 | 902.4 | 6.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,331.0 | 341.5 | 6.83× faster |
| meshgrid | two 3-element vectors | 11,066.7 | 1,619.0 | 6.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,137.7 | 751.3 | 6.84× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,075.3 | 1,180.7 | 6.84× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 168,040.8 | 24,544.7 | 6.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,871.4 | 106,648.7 | 6.85× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 167,788.0 | 24,472.6 | 6.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,626.7 | 107,267.5 | 6.87× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,628.1 | 963.5 | 6.88× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,047.0 | 1,168.3 | 6.89× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,293.6 | 1,055.6 | 6.91× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 167,994.2 | 24,302.9 | 6.91× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 167,938.2 | 24,192.3 | 6.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,365.0 | 340.0 | 6.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,884.7 | 1,704.3 | 6.97× faster |
| round | 3 elements | 892.5 | 127.6 | 6.99× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,230.9 | 1,034.1 | 6.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,326.0 | 332.5 | 7.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,717.4 | 958.2 | 7.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,209.5 | 600.0 | 7.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,681.9 | 809.7 | 7.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,530.9 | 217.5 | 7.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,660.6 | 803.9 | 7.04× faster |
| linspace | 1,024 elements | 5,354.0 | 759.0 | 7.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,179.0 | 733.0 | 7.07× faster |
| Output reuse: all | 512 × 3, float64 | 8,382.0 | 1,183.2 | 7.08× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,458.2 | 23,778.2 | 7.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,187.8 | 871.8 | 7.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,118.5 | 438.9 | 7.10× faster |
| var | 1,024 elements | 10,211.1 | 1,429.8 | 7.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,436.5 | 341.0 | 7.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,638.4 | 369.0 | 7.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,493.1 | 348.5 | 7.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,511.5 | 349.5 | 7.19× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,475.5 | 344.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,592.5 | 1,606.5 | 7.22× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,286.4 | 3,776.8 | 7.22× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,481.1 | 204.9 | 7.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,880.5 | 675.0 | 7.23× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,685.1 | 2,446.0 | 7.23× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,601.5 | 221.0 | 7.25× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,956.0 | 269.6 | 7.25× faster |
| ravel multi index | 1,024 elements | 5,930.9 | 817.5 | 7.26× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,685.7 | 8,498.0 | 7.26× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,386.0 | 328.5 | 7.26× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 738.6 | 101.5 | 7.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,991.5 | 410.5 | 7.29× faster |
| Output reuse: take | 512 × 3, float64 | 3,608.7 | 494.1 | 7.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,905.0 | 396.0 | 7.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,471.0 | 336.5 | 7.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,208.5 | 299.5 | 7.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,095.9 | 419.0 | 7.39× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,530.1 | 477.7 | 7.39× faster |
| dot | 3 elements | 553.7 | 74.8 | 7.40× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,560.7 | 480.2 | 7.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,243.2 | 571.6 | 7.42× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,755.1 | 236.4 | 7.43× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,936.7 | 39,569.1 | 7.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,583.0 | 347.5 | 7.43× faster |
| ones | 3 elements | 792.6 | 106.5 | 7.44× faster |
| 3D vector dot product | pre-existing rows | 564.1 | 75.8 | 7.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,688.0 | 361.0 | 7.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,491.5 | 334.5 | 7.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,039.6 | 1,213.2 | 7.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,720.7 | 1,035.7 | 7.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,888.6 | 8,427.6 | 7.46× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,026.5 | 1,075.1 | 7.47× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 167,999.5 | 22,499.5 | 7.47× faster |
| cumsum | 3 elements | 1,382.2 | 184.7 | 7.48× faster |
| std | 1,024 elements | 10,991.6 | 1,466.5 | 7.50× faster |
| Output reuse: std | 512 × 3, float64 | 29,333.5 | 3,909.4 | 7.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,603.6 | 880.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,739.9 | 1,031.1 | 7.51× faster |
| 2D vector dot product | pre-existing rows | 568.0 | 75.4 | 7.53× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,286.6 | 303.4 | 7.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,668.5 | 619.5 | 7.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,151.0 | 417.1 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,457.8 | 192.7 | 7.56× faster |
| tile | 1,024 elements | 3,067.5 | 404.4 | 7.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,306.5 | 304.0 | 7.59× faster |
| Output reuse: round | 8 × 3, float64 | 867.1 | 114.3 | 7.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,384.5 | 705.5 | 7.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,835.5 | 371.5 | 7.63× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 403,816.5 | 52,857.2 | 7.64× faster |
| clip | 3 elements | 1,733.9 | 226.9 | 7.64× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,696.6 | 875.7 | 7.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,956.5 | 386.6 | 7.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,317.0 | 302.5 | 7.66× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,265.0 | 947.6 | 7.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,026.0 | 394.0 | 7.68× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,980.8 | 257.9 | 7.68× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,658.9 | 53,974.1 | 7.68× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,924.8 | 53,737.9 | 7.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,040.3 | 3,383.3 | 7.70× faster |
| indices | 2 × 2 | 2,436.8 | 316.1 | 7.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,688.0 | 348.5 | 7.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,251.0 | 417.5 | 7.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,225.0 | 671.0 | 7.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,301.3 | 552.0 | 7.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,978.5 | 379.0 | 7.86× faster |
| Arguments: std correction | 512 × 3, float64 | 29,123.2 | 3,698.7 | 7.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 399.5 | 7.89× faster |
| isneginf | 3 elements | 1,243.5 | 157.3 | 7.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,555.5 | 323.0 | 7.91× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 725.5 | 91.7 | 7.91× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,559.2 | 3,725.7 | 7.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,623.5 | 2,721.0 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 729.8 | 91.8 | 7.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,351.1 | 295.5 | 7.96× faster |
| random.uniform | 3 elements | 1,742.7 | 218.9 | 7.96× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,397.5 | 301.0 | 7.97× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,969.0 | 371.0 | 8.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 735.3 | 91.8 | 8.01× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,933.7 | 3,736.2 | 8.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,345.0 | 292.4 | 8.02× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,212.0 | 38,315.1 | 8.04× faster |
| Output reuse: amin | 512 × 3, float64 | 18,827.8 | 2,340.1 | 8.05× faster |
| squared length | 16,384 values, stepped bool | 5,898.6 | 733.1 | 8.05× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 740.7 | 91.9 | 8.06× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,420.9 | 38,198.4 | 8.07× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 740.3 | 91.6 | 8.08× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,415.5 | 38,241.0 | 8.09× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 311,123.1 | 38,424.3 | 8.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,472.0 | 305.0 | 8.10× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,306.5 | 284.0 | 8.12× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,049.5 | 251.6 | 8.15× faster |
| mean | 1,024 elements | 2,543.0 | 310.9 | 8.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,958.9 | 972.9 | 8.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,593.4 | 317.0 | 8.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,201.9 | 2,465.7 | 8.19× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 745.6 | 90.9 | 8.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,936.0 | 601.5 | 8.21× faster |
| operator.divmod | 1,024 elements | 10,133.3 | 1,233.9 | 8.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,806.6 | 2,409.8 | 8.22× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,483.0 | 302.0 | 8.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,776.3 | 702.3 | 8.23× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,302.5 | 399.7 | 8.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,676.5 | 565.7 | 8.27× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,334.5 | 522.9 | 8.29× faster |
| zeros like | 3 elements | 943.3 | 113.7 | 8.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,797.9 | 699.0 | 8.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,194.0 | 384.0 | 8.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 846.5 | 101.7 | 8.32× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,913.4 | 229.9 | 8.32× faster |
| diagflat | 32 elements | 4,368.1 | 524.6 | 8.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,337.0 | 280.5 | 8.33× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,912.7 | 348.2 | 8.37× faster |
| Output reuse: var | 512 × 3, float64 | 28,211.0 | 3,362.1 | 8.39× faster |
| squared length | 3 elements | 600.9 | 71.3 | 8.43× faster |
| isclose | 1,024 elements | 17,277.3 | 2,047.9 | 8.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,391.5 | 402.0 | 8.44× faster |
| cumprod | 3 elements | 1,230.9 | 145.8 | 8.44× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,522.2 | 416.6 | 8.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,378.9 | 281.0 | 8.47× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,052.9 | 76,618.4 | 8.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,678.4 | 1,023.7 | 8.48× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,236.5 | 735.5 | 8.48× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,576.2 | 76,571.3 | 8.48× faster |
| Output reuse: sum | 8 × 3, float64 | 1,836.0 | 216.3 | 8.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,855.5 | 571.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,835.0 | 568.5 | 8.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,219.6 | 730.9 | 8.51× faster |
| integer divmod | 1,024 elements, int64 | 10,089.0 | 1,185.4 | 8.51× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,338.9 | 3,206.3 | 8.53× faster |
| linspace: dtype=int64 | 8 samples | 5,710.8 | 668.8 | 8.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,547.5 | 297.5 | 8.56× faster |
| 2D vector squared length | pre-existing rows | 602.5 | 70.3 | 8.57× faster |
| Output reuse: amax | 512 × 3, float64 | 18,814.4 | 2,194.7 | 8.57× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,191.5 | 40,868.2 | 8.59× faster |
| 3D vector squared length | pre-existing rows | 609.4 | 70.9 | 8.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,953.6 | 226.5 | 8.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,372.6 | 274.9 | 8.63× faster |
| allclose | 1,024 elements | 19,377.8 | 2,242.5 | 8.64× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 459,702.7 | 53,178.3 | 8.64× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,092.3 | 40,610.6 | 8.65× faster |
| Arguments: var correction | 512 × 3, float64 | 28,378.1 | 3,273.4 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,433.1 | 280.5 | 8.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,842.5 | 53,339.4 | 8.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,155.0 | 594.0 | 8.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,578.0 | 296.6 | 8.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,717.0 | 1,226.9 | 8.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,489.4 | 169.7 | 8.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,335.7 | 40,310.0 | 8.79× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,959.9 | 3,285.0 | 8.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,283.5 | 259.0 | 8.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,451.9 | 40,325.7 | 8.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,857.7 | 2,244.4 | 8.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,238.3 | 252.7 | 8.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,663.5 | 300.5 | 8.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,879.9 | 323.5 | 8.90× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,520.2 | 3,198.7 | 8.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,626.6 | 405.5 | 8.94× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,516.0 | 3,180.5 | 8.97× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,357.0 | 262.5 | 8.98× faster |
| determinant | 3 × 3 | 2,378.8 | 264.8 | 8.98× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,417.1 | 51,045.7 | 9.02× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,276.2 | 252.2 | 9.02× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 647,071.0 | 71,639.3 | 9.03× faster |
| linalg.det | 3 × 3 | 2,397.1 | 265.3 | 9.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,385.8 | 50,935.3 | 9.04× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,319.3 | 36,611.2 | 9.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,847.8 | 535.5 | 9.05× faster |
| diagflat | 3 elements | 3,854.2 | 425.4 | 9.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,499.2 | 80,687.4 | 9.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,799.0 | 80,602.2 | 9.08× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,822.2 | 71,488.7 | 9.09× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,300.5 | 36,385.8 | 9.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,778.0 | 304.9 | 9.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,496.7 | 164.0 | 9.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,106.0 | 2,856.5 | 9.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,575.5 | 500.0 | 9.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,381.8 | 1,680.6 | 9.15× faster |
| Output reuse: prod | 8 × 3, float64 | 1,746.9 | 190.2 | 9.18× faster |
| unique: return index | 8 elements | 4,782.8 | 519.6 | 9.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,311.5 | 250.1 | 9.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,220.5 | 348.0 | 9.26× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 331,325.8 | 35,593.6 | 9.31× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,589.5 | 170.7 | 9.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,731.8 | 1,581.5 | 9.32× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,660.9 | 37,819.2 | 9.32× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 331,372.6 | 35,506.9 | 9.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,249.5 | 3,024.0 | 9.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,769.2 | 1,580.5 | 9.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,633.4 | 602.7 | 9.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,953.0 | 37,638.6 | 9.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.1 | 1,612.4 | 9.37× faster |
| linspace: dtype=float64 | 8 samples | 4,887.4 | 521.5 | 9.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,764.5 | 614.4 | 9.38× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,289.4 | 48,915.2 | 9.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,125.8 | 1,607.2 | 9.41× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,758.9 | 1,142.3 | 9.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,679.1 | 602.4 | 9.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,013.9 | 49,011.0 | 9.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 358,718.2 | 37,871.5 | 9.47× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,403.4 | 253.6 | 9.48× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 334,024.5 | 35,114.7 | 9.51× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,306.9 | 242.2 | 9.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,805.6 | 504.2 | 9.53× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 334,509.2 | 35,074.5 | 9.54× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,812.9 | 190.0 | 9.54× faster |
| prod | 3 elements | 1,304.0 | 136.7 | 9.54× faster |
| any | 3 elements | 1,792.2 | 187.5 | 9.56× faster |
| Output reuse: amin | 8 × 3, float64 | 2,056.5 | 213.7 | 9.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,561.0 | 577.0 | 9.64× faster |
| Output reuse: amax | 8 × 3, float64 | 2,040.0 | 211.6 | 9.64× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,599.0 | 890.7 | 9.65× faster |
| linspace: dtype=bool | 8 samples | 5,332.1 | 550.6 | 9.68× faster |
| Array method: all | 3 elements | 991.0 | 101.0 | 9.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,670.1 | 272.0 | 9.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,801.9 | 183.3 | 9.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,715.5 | 579.9 | 9.86× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,845.5 | 287.9 | 9.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,687.6 | 270.9 | 9.92× faster |
| linspace: endpoint=False | 8 samples | 3,915.7 | 394.6 | 9.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,881.6 | 189.4 | 9.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 377,549.2 | 37,933.1 | 9.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,163.0 | 41,561.7 | 9.97× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 385,754.3 | 38,652.5 | 9.98× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,792.8 | 37,934.9 | 9.99× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,586.6 | 37,695.7 | 9.99× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,313.3 | 41,349.7 | 10.00× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,445.3 | 38,164.9 | 10.05× faster |
| Output reuse: prod | 512 × 3, float64 | 8,524.8 | 847.9 | 10.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,459.0 | 144.9 | 10.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,581.6 | 3,132.3 | 10.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,902.8 | 188.6 | 10.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,853.4 | 477.3 | 10.17× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,271.6 | 222.2 | 10.23× faster |
| Output reuse: any | 8 × 3, float64 | 1,853.2 | 181.0 | 10.24× faster |
| Arguments: unique options | 512 elements | 31,119.2 | 3,035.6 | 10.25× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,122.5 | 206.7 | 10.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,782.2 | 36,379.8 | 10.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,476.7 | 143.2 | 10.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,041.5 | 36,271.2 | 10.31× faster |
| isposinf | 3 elements | 1,613.6 | 156.5 | 10.31× faster |
| linspace: retstep=True | 8 samples | 4,443.0 | 420.7 | 10.56× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,298.5 | 216.5 | 10.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,871.2 | 38,672.5 | 10.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,889.0 | 38,746.4 | 10.68× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 697.0 | 65.2 | 10.68× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 696.6 | 64.7 | 10.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,624.5 | 1,165.0 | 10.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,763.2 | 162.2 | 10.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,665.5 | 1,163.5 | 10.89× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,916.0 | 357.3 | 10.96× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,945.3 | 359.2 | 10.98× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,180.1 | 106.4 | 11.09× faster |
| any | 1,024 elements | 2,141.2 | 192.7 | 11.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,567.0 | 1,125.0 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,959.0 | 1,151.5 | 11.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,610.8 | 32,898.6 | 11.36× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,015.7 | 32,772.2 | 11.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,228.5 | 1,321.8 | 11.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,338.1 | 1,985.7 | 11.75× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 335,484.9 | 28,477.9 | 11.78× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 320,225.0 | 26,923.5 | 11.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,318.4 | 529.8 | 11.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,688.5 | 1,141.1 | 12.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,081.9 | 256.7 | 12.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,182.1 | 26,556.8 | 12.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,200.0 | 26,476.8 | 12.06× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,786.3 | 230.2 | 12.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,079.6 | 1,484.6 | 12.18× faster |
| sum | 3 elements | 1,291.8 | 105.6 | 12.23× faster |
| 3D vector length (norm) | pre-existing rows | 1,082.9 | 87.5 | 12.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,489.0 | 1,089.5 | 12.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,135.5 | 1,141.5 | 12.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,801.2 | 27,747.0 | 12.39× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,567.7 | 27,598.2 | 12.41× faster |
| linalg.norm | 3 elements | 1,081.1 | 87.0 | 12.43× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,272.0 | 27,636.8 | 12.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,564.9 | 1,086.5 | 12.48× faster |
| amax | 3 elements | 1,270.8 | 101.8 | 12.49× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,334.7 | 27,480.4 | 12.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,687.1 | 27,302.2 | 12.51× faster |
| integer remainder | 1,024 elements, int64 | 8,458.9 | 675.4 | 12.52× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,666.5 | 27,322.6 | 12.54× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,683.6 | 213.7 | 12.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 343,545.1 | 27,308.5 | 12.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,778.2 | 220.8 | 12.58× faster |
| integer mod | 1,024 elements, int64 | 8,454.9 | 671.0 | 12.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,096.5 | 404.4 | 12.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,928.5 | 390.0 | 12.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,739.0 | 27,114.4 | 12.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,943.5 | 391.0 | 12.64× faster |
| amin | 3 elements | 1,283.9 | 101.1 | 12.70× faster |
| 2D vector length (norm) | pre-existing rows | 1,098.1 | 85.7 | 12.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,686.1 | 29,014.5 | 12.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,620.3 | 4,699.3 | 12.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,620.5 | 2,217.0 | 12.91× faster |
| argwhere | 3 elements | 1,991.9 | 153.9 | 12.94× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,834.1 | 28,807.7 | 12.98× faster |
| 3D vector squared distance | pre-existing rows | 1,023.9 | 78.9 | 12.98× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,480.9 | 653.1 | 12.98× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,814.7 | 216.7 | 12.99× faster |
| integer floor divide | 1,024 elements, int64 | 8,370.2 | 642.8 | 13.02× faster |
| mean | 3 elements | 2,230.5 | 170.5 | 13.08× faster |
| distance | 3 elements | 1,590.4 | 121.3 | 13.11× faster |
| squared distance | 3 elements | 1,032.9 | 78.7 | 13.13× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,706.3 | 4,597.4 | 13.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,307.2 | 628.9 | 13.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,538.2 | 20,686.1 | 13.22× faster |
| unique: axis=0, return counts | 512 × 2 | 195,741.7 | 14,798.7 | 13.23× faster |
| 2D vector squared distance | pre-existing rows | 1,032.1 | 77.9 | 13.24× faster |
| operator.floordiv | 1,024 elements | 8,284.2 | 625.2 | 13.25× faster |
| tile | 3 elements | 2,436.9 | 182.9 | 13.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 367.5 | 13.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,715.7 | 4,626.7 | 13.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,756.3 | 1,552.1 | 13.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,181.1 | 4,715.4 | 13.40× faster |
| random.seed | seed value | 1,384.6 | 102.6 | 13.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,825.0 | 1,985.1 | 13.51× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,783.2 | 131.8 | 13.53× faster |
| 2D vector distance | pre-existing rows | 1,623.2 | 119.7 | 13.56× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,768.7 | 4,543.9 | 13.59× faster |
| 3D vector distance | pre-existing rows | 1,652.4 | 121.3 | 13.62× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,460.6 | 4,657.5 | 13.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,181.1 | 892.0 | 13.66× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,102.3 | 2,702.2 | 13.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,595.9 | 1,202.9 | 13.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,102.2 | 4,634.7 | 13.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,952.5 | 356.0 | 13.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,044.5 | 4,598.1 | 13.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,934.5 | 1,427.7 | 13.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,940.6 | 1,415.4 | 14.09× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,114.8 | 221.0 | 14.10× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,799.2 | 4,432.0 | 14.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 647,637.0 | 45,625.7 | 14.19× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 648,876.3 | 45,521.4 | 14.25× faster |
| unravel index | 1,024 elements | 15,485.4 | 1,085.9 | 14.26× faster |
| unique: axis=0, return index | 512 × 2 | 209,192.9 | 14,663.0 | 14.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,640.0 | 323.5 | 14.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,074.5 | 839.5 | 14.38× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,554.5 | 107.9 | 14.41× faster |
| all | 3 elements | 1,759.5 | 121.5 | 14.49× faster |
| roll | 1,024 elements | 7,024.3 | 482.4 | 14.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,660.5 | 180.5 | 14.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,725.0 | 4,386.0 | 14.76× faster |
| Output reuse: any | 512 × 3, float64 | 7,596.5 | 511.4 | 14.85× faster |
| normalize | 3 elements | 1,727.7 | 116.0 | 14.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,804.5 | 786.4 | 15.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,062.5 | 790.0 | 15.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,547.5 | 4,423.9 | 15.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,941.1 | 14,917.4 | 15.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,005.5 | 769.5 | 15.60× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,874.0 | 1,839.1 | 15.70× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,086.2 | 4,396.2 | 15.71× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,161.0 | 20,307.0 | 15.72× faster |
| 3D vector normalization | pre-existing rows | 1,851.9 | 117.6 | 15.74× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 318,237.6 | 20,212.9 | 15.74× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,105.9 | 20,170.7 | 15.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,855.5 | 1,817.0 | 15.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,896.0 | 370.5 | 15.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,208.0 | 818.5 | 16.14× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,217.6 | 198.7 | 16.20× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 179,593.3 | 11,085.5 | 16.20× faster |
| 2D vector normalization | pre-existing rows | 1,868.6 | 115.1 | 16.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,211.0 | 813.6 | 16.24× faster |
| random.randint | 3 elements | 4,478.0 | 272.5 | 16.43× faster |
| sum | 128 values, packed bool | 1,999.0 | 121.3 | 16.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 334,443.1 | 20,296.9 | 16.48× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,764.1 | 20,126.3 | 16.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,757.8 | 20,076.1 | 16.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,784.8 | 19,978.4 | 16.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 209.3 | 16.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,380.4 | 19,873.2 | 16.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,916.5 | 767.5 | 16.83× faster |
| linspace | 3 elements | 4,260.6 | 252.1 | 16.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,927.5 | 763.5 | 16.93× faster |
| nanmin | 3 elements, finite/NaN | 2,319.3 | 135.3 | 17.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,942.5 | 345.1 | 17.22× faster |
| nansum | 1,024 elements, finite/NaN | 7,303.9 | 422.5 | 17.29× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,087.5 | 292.3 | 17.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,640.1 | 208.9 | 17.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,303.5 | 358.0 | 17.61× faster |
| Output reuse: mean | 8 × 3, float64 | 3,870.0 | 218.4 | 17.72× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,067.5 | 284.3 | 17.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,740.0 | 319.5 | 17.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,681.0 | 594.5 | 17.97× faster |
| nanmax | 3 elements, finite/NaN | 2,427.9 | 134.1 | 18.10× faster |
| unique: return counts | 8 elements | 8,709.5 | 479.2 | 18.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,834.6 | 209.4 | 18.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,593.0 | 796.8 | 18.31× faster |
| unique | 1,024 elements | 10,179.5 | 553.5 | 18.39× faster |
| roll | 3 elements | 6,292.7 | 337.9 | 18.62× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,117.6 | 269.6 | 18.98× faster |
| Output reuse: var | 8 × 3, float64 | 9,602.6 | 502.3 | 19.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,612.1 | 555.0 | 19.12× faster |
| Arguments: unique equal nan | 8 elements | 8,213.2 | 424.0 | 19.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,859.6 | 147.6 | 19.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,286.0 | 576.0 | 19.59× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,965.5 | 1,113.5 | 19.73× faster |
| Output reuse: std | 8 × 3, float64 | 10,215.2 | 504.0 | 20.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,910.5 | 481.9 | 20.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,834.4 | 234.5 | 20.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,086.5 | 534.5 | 20.74× faster |
| Arguments: var correction | 8 × 3, float64 | 9,635.9 | 458.9 | 21.00× faster |
| coplanar: integer points | 576 elements | 34,143.0 | 1,623.2 | 21.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,513.4 | 214.2 | 21.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,285.0 | 1,140.9 | 21.29× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,854.7 | 918.5 | 21.62× faster |
| Array protocol: contains | 3 int64 elements | 1,459.1 | 67.3 | 21.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,648.1 | 2,832.3 | 21.77× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,981.5 | 1,139.0 | 21.93× faster |
| sum | 16,384 values, packed bool | 9,752.8 | 439.9 | 22.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,980.8 | 2,770.4 | 22.37× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,422.8 | 2,723.8 | 22.92× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,590.0 | 2,722.6 | 22.99× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,479.0 | 1,486.5 | 23.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,809.4 | 757.3 | 23.52× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,513.5 | 528.5 | 23.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,710.6 | 404.9 | 23.98× faster |
| Arguments: unique options | 8 elements | 17,161.2 | 698.3 | 24.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,386.5 | 414.0 | 25.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,264.1 | 485.0 | 25.29× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,789.9 | 820.1 | 25.35× faster |
| nansum | 3 elements, finite/NaN | 3,602.2 | 141.9 | 25.39× faster |
| in-place mod | 1,024 elements | 9,146.5 | 349.5 | 26.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,761.0 | 515.0 | 26.72× faster |
| Arguments: std correction | 8 × 3, float64 | 10,123.6 | 378.5 | 26.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,968.5 | 510.5 | 27.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,103.8 | 368.8 | 27.40× faster |
| isclose | 3 elements | 13,390.3 | 482.3 | 27.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,104.7 | 2,052.4 | 28.31× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,098.9 | 1,973.2 | 29.44× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,955.8 | 1,987.3 | 29.67× faster |
| unique: return counts | 512 elements | 12,258.6 | 408.9 | 29.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,226.7 | 1,898.6 | 31.20× faster |
| unique | 3 elements | 7,736.0 | 233.4 | 33.15× faster |
| allclose | 3 elements | 15,219.8 | 348.9 | 43.62× faster |
| std | 3 elements | 9,192.0 | 197.4 | 46.57× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 121,095.4 | 2,354.3 | 51.44× faster |
| unique: axis=0, return index | 8 × 2 | 33,177.9 | 640.0 | 51.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,800.6 | 762.5 | 54.82× faster |
| var | 3 elements | 8,669.4 | 157.7 | 54.98× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,330.2 | 904.2 | 57.88× faster |
| unique: axis=0, return counts | 8 × 2 | 39,427.3 | 659.8 | 59.76× faster |
| 3D vector cross product | pre-existing rows | 14,552.3 | 121.7 | 119.59× faster |
| cross | 3 elements | 14,713.0 | 119.7 | 122.88× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,609.7 | 249.7 | 126.60× faster |
| Array protocol: repr | 3 int64 elements | 19,793.2 | 101.9 | 194.33× faster |
| coplanar | 4 points | 21,042.0 | 69.3 | 303.49× faster |
| coplanar | 1,024 points | 1,141,876.6 | 2,327.9 | 490.51× faster |
| get vector math | Python setting | — | 57.2 | — |
| set vector math | Python setting | — | 60.0 | — |
| vector math | Python setting | — | 1,073.6 | — |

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
