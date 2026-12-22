# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-22 03:18 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**5881 benchmark measurements** · **2939 NumPy comparisons**

nvarray faster than NumPy: **2921/2939**
Output reuse at or above 2.0× NumPy: **726/854**
Median nvarray vs NumPy: **3.70× faster** · Average nvarray vs NumPy: **5.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 14,014.0 | 197,024.5 | 14.06× slower |
| mean: empty rows **NumPy wins** | 576 elements | 8,725.5 | 11,955.0 | 1.37× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 16,108.0 | 21,339.2 | 1.32× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 19,541.0 | 24,324.2 | 1.24× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,282.4 | 1,425.0 | 1.11× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 7,869.8 | 8,465.0 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 19,575.8 | 20,853.1 | 1.07× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 73,540.0 | 78,307.5 | 1.06× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 16,272.0 | 17,038.5 | 1.05× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 15,827.5 | 16,570.0 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,329.7 | 1,374.6 | 1.03× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 11,156.5 | 11,514.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 80.0 | 81.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 80.3 | 81.8 | 1.02× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,841.5 | 12,041.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.0 | 50.3 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 82.8 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 83.8 | 84.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 50.3 | 50.3 | 1.00× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 9,985.0 | 9,894.0 | 1.01× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,821.5 | 12,635.5 | 1.01× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,601.2 | 5,477.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 95.9 | 91.7 | 1.05× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,615.5 | 8,222.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 253.7 | 239.5 | 1.06× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 12,850.0 | 12,108.5 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 18,903.5 | 17,706.2 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,144.0 | 11,357.3 | 1.07× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,639.3 | 23,925.2 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,220.2 | 6,720.8 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,965.8 | 8,312.0 | 1.08× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 50,566.2 | 46,753.2 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,095.7 | 7,480.5 | 1.08× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 4,076.6 | 3,758.2 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,635.5 | 2,428.0 | 1.09× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,723.8 | 1,586.2 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 11,873.2 | 10,881.5 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 25,614.2 | 23,441.7 | 1.09× faster |
| arcsinh | 1,024 elements | 17,602.8 | 16,108.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,015.5 | 5,488.8 | 1.10× faster |
| log1p | 1,024 elements | 7,317.0 | 6,670.0 | 1.10× faster |
| sinh | 1,024 elements | 8,258.0 | 7,478.7 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 2,940.0 | 2,660.0 | 1.11× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,476.2 | 8,537.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 103,165.3 | 92,848.5 | 1.11× faster |
| log2 | 1,024 elements | 8,660.5 | 7,784.7 | 1.11× faster |
| exp | 1,024 elements | 5,124.5 | 4,588.8 | 1.12× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,671.7 | 8,639.5 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 266.0 | 237.2 | 1.12× faster |
| Array method: tolist | 3 elements | 132.4 | 117.6 | 1.13× faster |
| arcsin | 1,024 elements | 6,393.8 | 5,673.2 | 1.13× faster |
| log | 1,024 elements | 5,454.7 | 4,838.8 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,826.0 | 1,614.3 | 1.13× faster |
| log10 | 1,024 elements | 5,788.5 | 5,109.2 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 88,098.5 | 77,665.2 | 1.13× faster |
| arange: integer step float dtype | 10,000 elements | 5,101.8 | 4,454.0 | 1.15× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,723.0 | 1,502.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 16,210.0 | 14,092.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,895.5 | 5,963.8 | 1.16× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,058.5 | 6,938.7 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 132.0 | 113.5 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 320.8 | 273.3 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| arange: descending float | 10,000 elements | 5,235.8 | 4,448.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 134.5 | 114.2 | 1.18× faster |
| arange: float dtype | 10,000 elements | 5,043.2 | 4,266.7 | 1.18× faster |
| arange: fractional step | 10,000 elements | 5,155.2 | 4,356.7 | 1.18× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 720.2 | 607.7 | 1.19× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,748.0 | 1,466.0 | 1.19× faster |
| arange: float stop | 10,000 elements | 4,984.0 | 4,175.7 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,798.3 | 1,497.8 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 257.0 | 214.0 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 83,051.2 | 68,899.0 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 67,201.7 | 55,613.3 | 1.21× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 30,375.8 | 25,077.3 | 1.21× faster |
| power | 3 elements | 450.1 | 369.5 | 1.22× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,464.5 | 18,397.0 | 1.22× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,796.2 | 1,459.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 209.9 | 169.7 | 1.24× faster |
| arctan | 1,024 elements | 5,810.5 | 4,678.2 | 1.24× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,938.8 | 3,957.7 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,978.7 | 2,378.5 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,189.0 | 10,416.5 | 1.27× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,311.5 | 11,282.7 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,190.3 | 10,379.0 | 1.27× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 34,156.0 | 26,795.7 | 1.27× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 722.7 | 566.0 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 1,034,644.8 | 802,224.0 | 1.29× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 5,954.7 | 4,589.8 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 139.5 | 107.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,626.5 | 1,250.5 | 1.30× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,860.0 | 4,495.0 | 1.30× faster |
| arange: integer step | 10,000 elements | 3,551.0 | 2,718.2 | 1.31× faster |
| Array method: transpose | 3 elements | 346.7 | 265.0 | 1.31× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 4,097.0 | 3,125.5 | 1.31× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,609.2 | 1,989.0 | 1.31× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,266.5 | 3,985.7 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 199.5 | 150.7 | 1.32× faster |
| pow | 3 elements | 451.8 | 341.3 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 867,458.5 | 654,045.2 | 1.33× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 146,628.3 | 110,228.7 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 848,214.5 | 637,365.8 | 1.33× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 723.5 | 543.3 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 1,500.0 | 1.33× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 746.0 | 559.3 | 1.33× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,409.0 | 2,555.5 | 1.33× faster |
| Arguments: empty dtype | 8 × 3, int64 | 263.0 | 196.8 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 853,170.7 | 637,912.0 | 1.34× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 15,564.2 | 11,477.9 | 1.36× faster |
| Array method: reshape | 3 elements | 208.9 | 153.5 | 1.36× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 18,807.0 | 13,683.8 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,099.9 | 800.0 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 756.0 | 548.5 | 1.38× faster |
| Array method: transpose | 1,024 elements | 324.5 | 235.0 | 1.38× faster |
| negative | 1,024 elements | 652.4 | 470.6 | 1.39× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,172.2 | 10,927.7 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 151,126.7 | 108,315.5 | 1.40× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 46,619.0 | 33,300.0 | 1.40× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 558.5 | 393.8 | 1.42× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 835.7 | 586.2 | 1.43× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,308.5 | 2,309.5 | 1.43× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,554.2 | 2,479.8 | 1.43× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,052.0 | 10,443.3 | 1.44× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 15,033.3 | 10,417.0 | 1.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,800.0 | 1.44× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,450.1 | 17,584.8 | 1.45× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 294.0 | 203.0 | 1.45× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 534.5 | 369.0 | 1.45× faster |
| arange: integer step float dtype | 576 elements | 710.5 | 488.0 | 1.46× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 24,719.3 | 16,971.8 | 1.46× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 46,776.2 | 31,984.5 | 1.46× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 26,414.6 | 17,965.3 | 1.47× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 15,242.8 | 10,352.7 | 1.47× faster |
| float64 | scalar 3 | 155.8 | 105.5 | 1.48× faster |
| sqrt | 1,024 elements | 1,119.2 | 757.6 | 1.48× faster |
| float64 | scalar 1,024 | 158.5 | 107.2 | 1.48× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 581.0 | 392.3 | 1.48× faster |
| logical and: int64 / float scalar | 10,000 elements | 15,412.0 | 10,373.7 | 1.49× faster |
| add | 3 elements | 400.9 | 269.1 | 1.49× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 186,212.7 | 124,162.7 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,292.0 | 2,170.3 | 1.52× faster |
| arange: bool | 2 elements | 280.2 | 184.7 | 1.52× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 476.3 | 313.5 | 1.52× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 540.8 | 355.3 | 1.52× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,615.7 | 12,869.3 | 1.52× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 550.0 | 360.0 | 1.53× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 18,226.0 | 11,929.8 | 1.53× faster |
| floor | 1,024 elements | 695.1 | 454.4 | 1.53× faster |
| minimum | 512 × 1, float64 | 774.5 | 504.3 | 1.54× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 581.5 | 378.5 | 1.54× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 474.5 | 307.8 | 1.54× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 457.3 | 296.5 | 1.54× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 19,007.5 | 12,307.2 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 2,105.5 | 1,357.2 | 1.55× faster |
| trunc | 1,024 elements | 762.2 | 490.0 | 1.56× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 551.5 | 354.3 | 1.56× faster |
| subtract | 3 elements | 398.0 | 255.3 | 1.56× faster |
| multiply | 3 elements | 400.0 | 256.4 | 1.56× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,852.3 | 13,994.0 | 1.56× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 488.8 | 312.3 | 1.57× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,150.8 | 733.8 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty dtype | 512 × 3, int64 | 335.0 | 210.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 29,426.7 | 18,343.1 | 1.60× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 4,074.5 | 2,536.5 | 1.61× faster |
| ceil | 1,024 elements | 779.5 | 484.9 | 1.61× faster |
| sqrt out **Below 2.0×** | 512 elements | 820.0 | 510.0 | 1.61× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 460,236.8 | 286,155.5 | 1.61× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 468.8 | 291.0 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,073.4 | 3,148.8 | 1.61× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 508.7 | 314.8 | 1.62× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 441.3 | 272.0 | 1.62× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,647.5 | 2,246.0 | 1.62× faster |
| Array method: ravel | 3 elements | 145.1 | 89.0 | 1.63× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,321.7 | 1,422.5 | 1.63× faster |
| maximum | 1,024 elements | 752.2 | 460.8 | 1.63× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 516.5 | 316.3 | 1.63× faster |
| Array method: ravel | 1,024 elements | 145.3 | 88.8 | 1.64× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 48,712.8 | 29,670.4 | 1.64× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,572.3 | 1,565.7 | 1.64× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 331.5 | 201.3 | 1.65× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 88,574.5 | 53,662.5 | 1.65× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 504.0 | 304.5 | 1.66× faster |
| argsort | 64 × 64, bool, strided axis 0 | 31,115.3 | 18,725.7 | 1.66× faster |
| arange: bool | 1 elements | 273.5 | 164.0 | 1.67× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,995.0 | 2,390.3 | 1.67× faster |
| minimum | 1,024 elements | 761.9 | 455.6 | 1.67× faster |
| integer abs | 1,024 elements, int64 | 987.9 | 587.6 | 1.68× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 496.3 | 295.0 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 989.3 | 587.9 | 1.68× faster |
| fmax | 1,024 elements | 1,050.5 | 621.3 | 1.69× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 514.5 | 304.0 | 1.69× faster |
| iterable | 1,024 elements | 129.3 | 76.2 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 433.0 | 254.2 | 1.70× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 350.0 | 205.0 | 1.71× faster |
| arange: integer step | 576 elements | 678.7 | 397.3 | 1.71× faster |
| true divide | 1,024 elements | 943.4 | 551.1 | 1.71× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 490,549.8 | 286,047.0 | 1.71× faster |
| divide | 1,024 elements | 944.1 | 550.3 | 1.72× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,398.3 | 814.8 | 1.72× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,505.5 | 10,127.2 | 1.73× faster |
| fmin.different | 1,024 elements | 1,028.8 | 595.0 | 1.73× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 492.5 | 283.8 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,416.5 | 815.5 | 1.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 433.5 | 249.5 | 1.74× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 436,653.0 | 251,093.0 | 1.74× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,352.5 | 1,925.3 | 1.74× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,004.8 | 577.0 | 1.74× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 485.0 | 278.5 | 1.74× faster |
| iterable | 3 elements | 130.3 | 74.7 | 1.74× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 417,095.2 | 238,692.3 | 1.75× faster |
| fmin | 1,024 elements | 1,052.5 | 598.5 | 1.76× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 581.0 | 329.7 | 1.76× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 455.7 | 258.5 | 1.76× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| interp.periodic | 1,024 elements | 56,994.3 | 32,051.8 | 1.78× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 411,726.0 | 230,968.7 | 1.78× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 539.8 | 302.0 | 1.79× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 528.2 | 294.5 | 1.79× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,717.5 | 2,071.8 | 1.79× faster |
| isfinite | 1,024 elements | 735.3 | 409.7 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,519.0 | 1,401.4 | 1.80× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 41,157.8 | 22,862.4 | 1.80× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 169,369.0 | 93,785.8 | 1.81× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,032.4 | 571.2 | 1.81× faster |
| arange: fractional step | 576 elements | 838.2 | 462.3 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,820.0 | 1,555.0 | 1.81× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 480.8 | 265.0 | 1.81× faster |
| zeros | 3 elements | 178.5 | 98.4 | 1.81× faster |
| floor divide | 3 elements | 435.2 | 239.8 | 1.81× faster |
| integer mod | 1,024 elements, int64 | 7,659.3 | 4,202.9 | 1.82× faster |
| zeros | 1,024 elements | 317.1 | 173.8 | 1.83× faster |
| arange: descending float | 576 elements | 862.8 | 472.2 | 1.83× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 22,213.3 | 12,158.8 | 1.83× faster |
| 3D vector addition | pre-existing rows | 434.2 | 237.5 | 1.83× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 505.3 | 276.3 | 1.83× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 516.5 | 282.3 | 1.83× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 39,669.3 | 21,646.1 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,570.9 | 1,402.7 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| nvarray | 3 elements | 187.8 | 102.4 | 1.83× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,230.2 | 4,479.0 | 1.84× faster |
| logical and | 1,024 elements | 1,475.0 | 801.1 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,459.0 | 1,875.8 | 1.84× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 547.5 | 296.8 | 1.84× faster |
| Array method: astype | 1,024 elements | 1,051.2 | 569.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,950.0 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 445.0 | 241.0 | 1.85× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,315.6 | 2,336.7 | 1.85× faster |
| absolute | 1,024 elements | 683.1 | 369.6 | 1.85× faster |
| Array method: max | 1,024 elements | 844.9 | 457.1 | 1.85× faster |
| normalize | 1,024 elements | 2,807.6 | 1,516.4 | 1.85× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,295.6 | 6,639.3 | 1.85× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 172,993.3 | 93,400.8 | 1.85× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 994.8 | 536.3 | 1.86× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,557.2 | 1,914.8 | 1.86× faster |
| 2D vector addition | pre-existing rows | 439.7 | 236.5 | 1.86× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,865.0 | 1,540.0 | 1.86× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 497,730.2 | 267,532.0 | 1.86× faster |
| abs | 1,024 elements | 687.7 | 369.0 | 1.86× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 556,378.2 | 298,319.2 | 1.87× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 371,369.0 | 198,859.3 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,002.9 | 8,030.1 | 1.87× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 523.2 | 280.0 | 1.87× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 528.2 | 282.0 | 1.87× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 375,188.0 | 200,044.2 | 1.88× faster |
| arcsinh | 3 elements | 468.5 | 249.5 | 1.88× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 417,619.0 | 221,884.5 | 1.88× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,957.8 | 4,756.3 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 443.2 | 235.3 | 1.88× faster |
| integer remainder | 1,024 elements, int64 | 7,770.7 | 4,122.8 | 1.88× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 908.3 | 481.5 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,593.5 | 1,374.2 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 306.8 | 162.5 | 1.89× faster |
| empty | 3 elements | 183.3 | 97.1 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,416.5 | 3,923.2 | 1.89× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 537.5 | 283.7 | 1.89× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 709.8 | 374.0 | 1.90× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 417,357.8 | 219,863.0 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.7 | 279.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 119,447.7 | 62,663.5 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 440.6 | 230.8 | 1.91× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 505.3 | 264.5 | 1.91× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,564.0 | 818.7 | 1.91× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 26,483.5 | 13,858.0 | 1.91× faster |
| mod | 1,024 elements | 13,909.0 | 7,272.1 | 1.91× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 408,982.5 | 213,684.2 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,260.5 | 1,699.6 | 1.92× faster |
| remainder | 1,024 elements | 13,878.0 | 7,233.2 | 1.92× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 622.5 | 324.3 | 1.92× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 87,600.0 | 45,586.5 | 1.92× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.5 | 203.5 | 1.92× faster |
| sin out **Below 2.0×** | 8 elements | 425.0 | 220.0 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 564.1 | 291.0 | 1.94× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 14,130.2 | 7,279.3 | 1.94× faster |
| subtract | 1,024 elements | 740.3 | 381.3 | 1.94× faster |
| frombuffer.writable | 3 elements | 309.8 | 159.5 | 1.94× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,696.5 | 1,903.2 | 1.94× faster |
| expm1 | 3 elements | 424.3 | 218.0 | 1.95× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 425,874.3 | 218,380.7 | 1.95× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,101.6 | 1,589.8 | 1.95× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,426.5 | 12,995.5 | 1.96× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,232.8 | 1,646.1 | 1.96× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,395.7 | 710.2 | 1.97× faster |
| nvarray | 1,024 elements | 319.2 | 162.3 | 1.97× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,360.0 | 690.0 | 1.97× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 344.5 | 174.5 | 1.97× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 636.0 | 321.0 | 1.98× faster |
| Array method: min | 1,024 elements | 853.9 | 429.9 | 1.99× faster |
| arctan | 3 elements | 409.5 | 206.0 | 1.99× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,221.3 | 1,620.2 | 1.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,794.2 | 3,916.0 | 1.99× faster |
| arcsin | 3 elements | 417.2 | 209.5 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,568.8 | 785.5 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 460.0 | 230.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 491.2 | 245.2 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 670.0 | 334.2 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,574.6 | 1,782.0 | 2.01× faster |
| size | 1,024 elements | 237.3 | 118.3 | 2.01× faster |
| log1p | 3 elements | 409.5 | 203.8 | 2.01× faster |
| size | 3 elements | 237.5 | 118.0 | 2.01× faster |
| isscalar | 1,024 elements | 756.5 | 375.5 | 2.01× faster |
| signbit | 1,024 elements | 699.8 | 347.3 | 2.02× faster |
| exp | 3 elements | 417.8 | 207.2 | 2.02× faster |
| sinh | 3 elements | 449.7 | 223.0 | 2.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 373,728.2 | 185,133.0 | 2.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 373,581.3 | 185,039.3 | 2.02× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 9,513.4 | 4,708.2 | 2.02× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,516.2 | 1,739.5 | 2.02× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 139,593.8 | 68,786.8 | 2.03× faster |
| Column-major output: less | 16 × 8, float64, transposed | 601.0 | 295.8 | 2.03× faster |
| Column-major output: add | 16 × 8, float64, transposed | 603.2 | 296.7 | 2.03× faster |
| log | 3 elements | 430.0 | 211.5 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,366.0 | 1,160.2 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 878.0 | 430.3 | 2.04× faster |
| log2 | 3 elements | 442.5 | 216.7 | 2.04× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,974.7 | 3,415.0 | 2.04× faster |
| log10 | 3 elements | 423.0 | 207.0 | 2.04× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 18,672.7 | 9,136.1 | 2.04× faster |
| rad2deg | 1,024 elements | 1,903.1 | 930.6 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,498.0 | 1,707.8 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,466.9 | 3,155.1 | 2.05× faster |
| isscalar | 3 elements | 949.0 | 461.8 | 2.06× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 583.8 | 283.7 | 2.06× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 572.0 | 278.0 | 2.06× faster |
| pow | 1,024 elements | 16,748.0 | 8,139.8 | 2.06× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,955.3 | 1,921.7 | 2.06× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,890.9 | 1,890.5 | 2.06× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 550.5 | 267.2 | 2.06× faster |
| power | 1,024 elements | 18,780.0 | 9,113.5 | 2.06× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 550.5 | 267.0 | 2.06× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 604.2 | 293.0 | 2.06× faster |
| arctan2 | 3 elements | 432.5 | 209.5 | 2.06× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,458.5 | 3,611.7 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,255.9 | 1,571.9 | 2.07× faster |
| empty | 1,024 elements | 228.9 | 110.4 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,410.0 | 680.0 | 2.07× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 222,673,550.0 | 107,350,983.3 | 2.07× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,116.8 | 1,502.5 | 2.07× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 557.5 | 268.8 | 2.07× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 8,698.2 | 4,191.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,370.0 | 660.0 | 2.08× faster |
| integer maximum | 1,024 elements, int64 | 771.6 | 371.6 | 2.08× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,495.0 | 1,676.7 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,351.6 | 1,607.0 | 2.09× faster |
| Arguments: transpose axes | 8 × 3, float64 | 472.2 | 226.2 | 2.09× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 6,092.3 | 2,917.1 | 2.09× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,983.5 | 5,703.2 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,050.0 | 2,400.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,850.0 | 2.11× faster |
| arctan2 | 1,024 elements | 12,959.5 | 6,148.5 | 2.11× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 562.7 | 266.3 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 648.7 | 306.5 | 2.12× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,666.3 | 785.0 | 2.12× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,425.0 | 1,142.2 | 2.12× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 171,137.7 | 80,559.5 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,515.6 | 713.3 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,594.9 | 1,691.4 | 2.13× faster |
| frombuffer | 3 elements | 326.0 | 153.3 | 2.13× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 642.2 | 301.7 | 2.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,906.7 | 5,591.7 | 2.13× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 536,717.7 | 251,605.0 | 2.13× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 671.3 | 312.2 | 2.15× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,020.0 | 5,589.5 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,266.8 | 589.1 | 2.15× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,636.7 | 1,691.0 | 2.15× faster |
| Output reuse: sin | 8 × 3, float64 | 458.8 | 213.2 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,474.6 | 684.0 | 2.16× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,436.0 | 3,912.0 | 2.16× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 410.0 | 190.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 420.6 | 194.9 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,645.7 | 1,687.5 | 2.16× faster |
| integer mod | 3 elements, int64 | 421.9 | 194.9 | 2.16× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 10,265.5 | 4,739.0 | 2.17× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,154.0 | 5,602.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,323.8 | 610.2 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,300.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 424.1 | 194.8 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,337.1 | 1,532.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,631.2 | 1,664.8 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 602.2 | 276.0 | 2.18× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 706.0 | 323.2 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,135.9 | 1,433.6 | 2.19× faster |
| multiply | 1,024 elements | 753.0 | 344.1 | 2.19× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 536.8 | 245.3 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,855.5 | 3,579.8 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,303.9 | 1,504.7 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,657.0 | 1,664.8 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,989.5 | 3,173.0 | 2.20× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 574.5 | 260.7 | 2.20× faster |
| floor | 3 elements | 374.6 | 170.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 15,153.3 | 6,866.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,800.0 | 8,500.0 | 2.21× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 575.3 | 260.0 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 650.5 | 294.0 | 2.21× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,041.0 | 4,989.7 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,339.5 | 1,507.8 | 2.21× faster |
| cumprod | 1,024 elements | 4,901.3 | 2,210.6 | 2.22× faster |
| frombuffer | 1,024 elements | 323.8 | 146.0 | 2.22× faster |
| square | 3 elements | 404.8 | 182.5 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,304.7 | 1,489.5 | 2.22× faster |
| Output reuse: cos | 8 × 3, float64 | 461.5 | 208.0 | 2.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 530.5 | 239.0 | 2.22× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 614.5 | 276.8 | 2.22× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 505.5 | 227.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,050.0 | 8,550.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,500.0 | 2.23× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 619.5 | 277.0 | 2.24× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 523.0 | 233.8 | 2.24× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 567.2 | 253.3 | 2.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,993.0 | 3,112.5 | 2.25× faster |
| empty like | 3 elements | 295.5 | 131.5 | 2.25× faster |
| argmax | 1,024 elements | 1,261.7 | 561.0 | 2.25× faster |
| count nonzero | 16,384 values, packed bool | 995.3 | 441.7 | 2.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,525.0 | 3,337.3 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,350.0 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 658,563.5 | 291,969.0 | 2.26× faster |
| Output reuse: amin | 512 × 3, float64 | 15,063.2 | 6,665.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,300.0 | 2.26× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,793.2 | 2,561.5 | 2.26× faster |
| isinf | 1,024 elements | 706.7 | 312.0 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 433.5 | 191.0 | 2.27× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,450.0 | 4,604.0 | 2.27× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,377.7 | 4,571.7 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,419.9 | 1,506.2 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 377.5 | 166.3 | 2.27× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 519.0 | 228.5 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,312.5 | 5,413.5 | 2.27× faster |
| Output reuse: greater equal | 512 × 3, float64 | 821.5 | 360.7 | 2.28× faster |
| matmul | 1,024 elements | 1,119.6 | 490.8 | 2.28× faster |
| arccos | 3 elements | 383.6 | 168.1 | 2.28× faster |
| integer minimum | 1,024 elements, int64 | 801.2 | 351.0 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 520.2 | 227.7 | 2.28× faster |
| dot | 1,024 elements | 794.8 | 347.8 | 2.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 363.5 | 159.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 569.1 | 248.8 | 2.29× faster |
| signbit | 3 elements | 409.7 | 178.8 | 2.29× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 569.5 | 248.3 | 2.29× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,383.5 | 1,908.7 | 2.30× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,532.7 | 5,021.0 | 2.30× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 31,859.0 | 13,851.8 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.1 | 1,473.4 | 2.30× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 608.0 | 263.7 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,998.4 | 1,733.6 | 2.31× faster |
| Output reuse: add | 32,768 elements, packed float64 | 15,674.5 | 6,793.8 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,535.5 | 1,532.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,287.5 | 557.8 | 2.31× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 35,546.5 | 15,381.5 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,813.7 | 1,647.7 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,300.0 | 7,899.9 | 2.32× faster |
| sin | 3 elements | 392.9 | 169.6 | 2.32× faster |
| isinf | 3 elements | 404.2 | 174.3 | 2.32× faster |
| where(condition): 1d | 8 elements | 395.0 | 170.0 | 2.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,999.3 | 4,731.0 | 2.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,860.0 | 800.0 | 2.32× faster |
| tan | 3 elements | 369.1 | 158.5 | 2.33× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 722.0 | 309.8 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 432.3 | 185.1 | 2.34× faster |
| rint | 1,024 elements | 1,170.8 | 501.0 | 2.34× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 561.5 | 239.8 | 2.34× faster |
| floor divide | 1,024 elements | 14,202.0 | 6,058.7 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 290.0 | 2.34× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,834.5 | 4,619.3 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 7,799.9 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 585.2 | 249.2 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,065.0 | 879.1 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,566.8 | 1,518.0 | 2.35× faster |
| integer operator.power | 1,024 elements, int64 | 2,170.0 | 922.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 7,799.9 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,873.8 | 796.5 | 2.35× faster |
| Arguments: interp period | 512 elements | 19,395.0 | 8,240.0 | 2.35× faster |
| greater equal | 1,024 elements | 638.6 | 271.3 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,600.0 | 7,900.0 | 2.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 355.3 | 150.7 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,939.5 | 1,670.3 | 2.36× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,467.0 | 4,861.5 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,338.3 | 567.2 | 2.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 588.3 | 249.2 | 2.36× faster |
| sqrt out | 8 elements | 425.0 | 180.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,877.3 | 1,641.4 | 2.36× faster |
| flip | 1,024 elements | 479.0 | 202.8 | 2.36× faster |
| where(condition): 2d | 512 × 2 | 6,190.0 | 2,620.0 | 2.36× faster |
| Output reuse: square | 8 × 3, float64 | 353.3 | 149.5 | 2.36× faster |
| integer negative | 1,024 elements, int64 | 655.8 | 277.5 | 2.36× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 519.0 | 219.5 | 2.36× faster |
| isfinite | 3 elements | 409.5 | 173.0 | 2.37× faster |
| isnan | 3 elements | 399.5 | 168.8 | 2.37× faster |
| Array method: copy | 3 elements | 280.7 | 118.4 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,931.2 | 1,655.1 | 2.38× faster |
| Array method: flatten | 3 elements | 268.6 | 113.0 | 2.38× faster |
| cos | 3 elements | 375.0 | 157.7 | 2.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 566.2 | 238.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,636.0 | 2,366.5 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,802.3 | 2,012.5 | 2.39× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 615.0 | 257.5 | 2.39× faster |
| Array method: astype | 3 elements | 358.7 | 150.2 | 2.39× faster |
| greater | 1,024 elements | 674.3 | 282.2 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,269.9 | 1,367.6 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 671,358.0 | 280,626.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,400.0 | 2.39× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 450.5 | 188.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,340.6 | 559.4 | 2.40× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,510.0 | 630.0 | 2.40× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,756.5 | 732.8 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,475.5 | 5,197.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,293.0 | 538.7 | 2.40× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 521.5 | 217.2 | 2.40× faster |
| Output reuse: greater | 512 × 3, float64 | 847.5 | 352.7 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,631.5 | 2,342.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,251.6 | 520.3 | 2.41× faster |
| squared length | 128 values, packed bool | 308.0 | 128.0 | 2.41× faster |
| Array protocol: unpickle | 3 int64 elements | 3,472.9 | 1,442.5 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,298.0 | 539.1 | 2.41× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 174,532.8 | 72,438.5 | 2.41× faster |
| ceil | 3 elements | 401.4 | 166.3 | 2.41× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 7,145.7 | 2,954.8 | 2.42× faster |
| degrees | 3 elements | 363.1 | 150.0 | 2.42× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,903.0 | 2,849.2 | 2.42× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,090.8 | 4,572.5 | 2.43× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 33,774.3 | 13,924.2 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,951.2 | 1,216.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,665.6 | 1,508.6 | 2.43× faster |
| equal | 1,024 elements | 675.4 | 277.9 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.1 | 532.8 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,750.0 | 3,999.9 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.6 | 478.9 | 2.44× faster |
| hypot | 3 elements | 396.8 | 162.8 | 2.44× faster |
| column stack | 1,024 elements | 3,161.7 | 1,296.2 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,907.0 | 781.6 | 2.44× faster |
| Array protocol: pickle | 3 int64 elements | 5,465.1 | 2,239.8 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,785.5 | 1,550.8 | 2.44× faster |
| Output reuse: square | 512 × 3, float64 | 747.8 | 306.3 | 2.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 931.8 | 381.5 | 2.44× faster |
| deg2rad | 3 elements | 365.1 | 149.3 | 2.45× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,997.2 | 4,902.5 | 2.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 919.5 | 375.5 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.9 | 1,657.8 | 2.45× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 155,305.8 | 63,367.2 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,703.5 | 1,510.9 | 2.45× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,541.0 | 628.5 | 2.45× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 156,349.7 | 63,766.0 | 2.45× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,157.8 | 880.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,204.7 | 1,712.9 | 2.45× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 602.3 | 245.3 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,257.0 | 1,733.2 | 2.46× faster |
| not equal | 1,024 elements | 676.0 | 275.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,700.0 | 7,199.9 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 879.8 | 357.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,356.3 | 550.8 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,554.0 | 631.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,500.0 | 7,100.1 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,725.8 | 1,511.3 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,407.0 | 2,193.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,699.9 | 1,500.0 | 2.47× faster |
| Column-major output: square | 16 × 8, float64, transposed | 608.2 | 246.2 | 2.47× faster |
| squeeze | 1 × 16 × 64 | 358.2 | 145.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.47× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,467.5 | 1,400.8 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,014.1 | 409.4 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,630.5 | 1,464.8 | 2.48× faster |
| less equal | 1,024 elements | 682.3 | 275.2 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,346.5 | 543.0 | 2.48× faster |
| Output reuse: add | 1,024 elements, packed float64 | 866.5 | 349.3 | 2.48× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 485.0 | 195.2 | 2.48× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,372.2 | 4,980.2 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 627.0 | 252.3 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,185.5 | 477.0 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 3,900.0 | 2.49× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,709.4 | 1,490.6 | 2.49× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 7,935.6 | 3,187.0 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,678.9 | 1,477.0 | 2.49× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 651,789.2 | 261,279.7 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,214.8 | 486.3 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,171.5 | 1,668.7 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| logical or | 1,024 elements | 1,465.9 | 585.9 | 2.50× faster |
| less | 1,024 elements | 686.7 | 274.2 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,352.3 | 539.8 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,791.8 | 1,512.9 | 2.51× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,045.3 | 2,411.5 | 2.51× faster |
| rad2deg | 3 elements | 377.4 | 150.5 | 2.51× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,876.3 | 2,742.3 | 2.51× faster |
| around.decimals | 3 elements | 3,153.3 | 1,257.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 628.5 | 250.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 10,300.0 | 2.51× faster |
| reshape | 1,024 elements | 684.5 | 272.0 | 2.52× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,327.3 | 2,911.0 | 2.52× faster |
| bitwise invert | 3 elements | 365.1 | 145.0 | 2.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,197.7 | 475.4 | 2.52× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,387.3 | 550.5 | 2.52× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,221.5 | 2,466.8 | 2.52× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,587.3 | 2,610.3 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,360.5 | 1,727.7 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,750.0 | 10,200.0 | 2.52× faster |
| squared length | 1,024 elements | 837.6 | 331.8 | 2.52× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 459,661.8 | 182,027.8 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 10,200.1 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,314.8 | 1,705.5 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,638.7 | 1,833.2 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,393.4 | 550.0 | 2.53× faster |
| logical and | 3 elements | 420.3 | 165.8 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,850.0 | 10,200.1 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,910.5 | 1,543.0 | 2.53× faster |
| bitwise not | 3 elements | 367.3 | 144.9 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,050.0 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.3 | 467.6 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,309.4 | 1,302.3 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.3 | 1,729.7 | 2.54× faster |
| Arguments: bincount weights | 512 elements | 1,095.0 | 430.0 | 2.55× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,319.5 | 1,303.0 | 2.55× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 577.8 | 226.7 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,041.4 | 408.6 | 2.55× faster |
| logical not | 1,024 elements | 1,144.2 | 448.8 | 2.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 438.9 | 172.0 | 2.55× faster |
| operator.floordiv | 3 elements | 470.3 | 184.3 | 2.55× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,412.2 | 2,903.5 | 2.55× faster |
| round.decimals | 3 elements | 3,172.8 | 1,242.7 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,032.4 | 404.3 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| clip | 64 × 64, int64, broadcast array bounds | 15,304.0 | 5,985.0 | 2.56× faster |
| unravel index | 3 elements | 1,391.5 | 544.0 | 2.56× faster |
| Output reuse: equal | 512 × 3, float64 | 799.5 | 312.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,700.0 | 2.56× faster |
| fromiter | 3 elements | 750.5 | 293.3 | 2.56× faster |
| invert | 3 elements | 368.6 | 144.0 | 2.56× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 153,374.5 | 59,892.5 | 2.56× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,344.3 | 915.0 | 2.56× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 637,787.3 | 248,930.5 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.6 | 532.8 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.9 | 538.3 | 2.57× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,834.7 | 4,221.7 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,934.8 | 1,532.8 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,155.9 | 1,228.1 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,278.9 | 497.7 | 2.57× faster |
| integer less | 1,024 elements, int64 | 753.4 | 292.9 | 2.57× faster |
| Output reuse: add | 512 × 3, float64 | 1,043.5 | 405.5 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,044.1 | 1,571.1 | 2.57× faster |
| Output reuse: radians | 8 × 3, float64 | 357.2 | 138.7 | 2.57× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 43,415.5 | 16,856.0 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,766.0 | 1,849.2 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,493.8 | 578.9 | 2.58× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,315.1 | 3,220.4 | 2.58× faster |
| empty like | 1,024 elements | 341.0 | 132.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,921.1 | 1,515.6 | 2.59× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,486.5 | 2,893.3 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,890.0 | 730.0 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 809.2 | 312.5 | 2.59× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,540.5 | 213,249.3 | 2.59× faster |
| integer greater | 1,024 elements, int64 | 751.4 | 289.9 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,441.8 | 556.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 906.0 | 349.5 | 2.59× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,072.2 | 1,184.7 | 2.59× faster |
| integer negative | 3 elements, int64 | 378.4 | 145.9 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,200.3 | 2,390.3 | 2.59× faster |
| operator.matmul | 1,024 elements | 1,015.7 | 391.5 | 2.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 545.0 | 210.0 | 2.60× faster |
| result type | 1,024 elements | 202.2 | 77.9 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 655.1 | 252.3 | 2.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,692.0 | 1,421.5 | 2.60× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,892.7 | 2,653.7 | 2.60× faster |
| Arguments: fromiter count | 8 Python integers | 750.3 | 288.8 | 2.60× faster |
| Output reuse: less | 512 × 3, float64 | 819.5 | 315.3 | 2.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,372.7 | 527.3 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,134.8 | 1,204.3 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,000.1 | 9,600.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,319.9 | 1,656.6 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,174.6 | 1,216.8 | 2.61× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,175.0 | 833.5 | 2.61× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,374.6 | 526.6 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,367.6 | 1,670.3 | 2.61× faster |
| result type | 3 elements | 206.3 | 78.8 | 2.62× faster |
| integer less equal | 1,024 elements, int64 | 767.1 | 292.9 | 2.62× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,016.0 | 2,297.0 | 2.62× faster |
| integer greater equal | 1,024 elements, int64 | 768.5 | 293.3 | 2.62× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 35,693.7 | 13,613.0 | 2.62× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,429.8 | 3,212.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,200.0 | 9,600.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,696.5 | 1,407.8 | 2.63× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.0 | 393.0 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,216.4 | 462.5 | 2.63× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,932.5 | 210,517.8 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,999.9 | 1,899.9 | 2.63× faster |
| Output reuse: not equal | 512 × 3, float64 | 802.8 | 305.0 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,287.9 | 1,628.9 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,309.4 | 1,635.9 | 2.63× faster |
| Output reuse: logical not | 8 × 3, float64 | 353.0 | 134.0 | 2.63× faster |
| atleast 1d | 1,024 elements | 276.0 | 104.8 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,300.0 | 9,600.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.9 | 523.8 | 2.64× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,645.5 | 2,899.0 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 373.3 | 141.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,282.8 | 485.9 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,800.0 | 7,500.0 | 2.64× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,393.0 | 3,177.2 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.0 | 517.6 | 2.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,380.5 | 522.3 | 2.64× faster |
| integer divmod | 3 elements, int64 | 1,014.6 | 383.7 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.5 | 498.8 | 2.65× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,734.0 | 1,411.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,400.0 | 9,600.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,239.5 | 1,224.2 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,748.4 | 1,415.6 | 2.65× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 632.3 | 238.8 | 2.65× faster |
| interp.unordered | 1,024 elements | 46,920.0 | 17,712.8 | 2.65× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,467.9 | 3,196.6 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,344.5 | 1,262.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| copysign | 3 elements | 539.5 | 203.5 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,308.2 | 493.0 | 2.65× faster |
| minimum | 3 elements | 412.9 | 155.5 | 2.65× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 695.0 | 261.7 | 2.66× faster |
| arange: float stop | 576 elements | 738.3 | 278.0 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,707.8 | 643.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,181.6 | 1,573.4 | 2.66× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 689.3 | 259.3 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.9 | 568.7 | 2.66× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,676.2 | 16,795.3 | 2.66× faster |
| maximum | 3 elements | 411.9 | 154.8 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,278.1 | 1,231.6 | 2.66× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,484.8 | 128,290.5 | 2.66× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 12,259.0 | 4,605.2 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,050.4 | 394.5 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,531.2 | 575.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,950.0 | 2.67× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 151,956.2 | 56,954.8 | 2.67× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,549.3 | 580.5 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,187.9 | 1,193.7 | 2.67× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,640.9 | 3,607.1 | 2.67× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 859.5 | 321.3 | 2.68× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,923.0 | 127,798.0 | 2.68× faster |
| integer operator.negative | 1,024 elements, int64 | 696.9 | 260.4 | 2.68× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,904.2 | 2,950.8 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.0 | 7,500.1 | 2.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 20,515.6 | 7,649.6 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,558.9 | 3,187.8 | 2.68× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.7 | 404.7 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,524.3 | 1,311.3 | 2.69× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,647.2 | 3,213.9 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 1,800.0 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,453.1 | 539.1 | 2.70× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 69,002,750.0 | 25,586,483.3 | 2.70× faster |
| integer operator.remainder | 3 elements, int64 | 467.0 | 173.1 | 2.70× faster |
| transpose | 1 × 3 | 406.0 | 150.5 | 2.70× faster |
| Column-major output: add | 16 × 8, int64, transposed | 703.0 | 260.5 | 2.70× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 688.2 | 255.0 | 2.70× faster |
| radians | 3 elements | 424.1 | 157.0 | 2.70× faster |
| atleast 2d | 3 elements | 490.2 | 181.5 | 2.70× faster |
| shape | 1,024 elements | 250.0 | 92.5 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.0 | 399.6 | 2.71× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 945.0 | 349.0 | 2.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 13,429.0 | 4,958.2 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,358.6 | 1,239.8 | 2.71× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,665.0 | 1,720.0 | 2.71× faster |
| transpose | 16 × 64 | 409.0 | 150.7 | 2.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 382.8 | 141.0 | 2.71× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,492.0 | 549.5 | 2.72× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 387,517.0 | 142,660.0 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,373.4 | 1,609.4 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 569.5 | 2.72× faster |
| reshape | 3 elements | 681.2 | 250.2 | 2.72× faster |
| sign | 3 elements | 374.7 | 137.5 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 358,813.5 | 131,630.5 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,093.8 | 400.4 | 2.73× faster |
| isnan | 1,024 elements | 671.5 | 245.8 | 2.73× faster |
| atleast 2d | 1,024 elements | 506.8 | 185.2 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,720.3 | 1,725.4 | 2.74× faster |
| operator.divmod | 3 elements | 1,120.4 | 409.4 | 2.74× faster |
| Output reuse: floor | 8 × 3, float64 | 345.5 | 126.3 | 2.74× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 37,307.5 | 13,630.2 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 20,507.4 | 7,491.0 | 2.74× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,659.7 | 3,162.9 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,045.3 | 1,477.3 | 2.74× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,375.2 | 1,232.0 | 2.74× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,494.3 | 3,828.1 | 2.74× faster |
| random.rand | 1,024 elements | 8,232.0 | 3,001.3 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,421.9 | 517.6 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,217.6 | 1,534.4 | 2.75× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,936.2 | 7,251.9 | 2.75× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 361,046.5 | 131,227.0 | 2.75× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,046.5 | 743.8 | 2.75× faster |
| Array method: flatten | 1,024 elements | 504.5 | 183.4 | 2.75× faster |
| fmax | 3 elements | 563.5 | 204.7 | 2.75× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,390.0 | 505.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,103.5 | 1,490.6 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.5 | 478.9 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,015.2 | 368.4 | 2.76× faster |
| logical and: int64 / float scalar first | 576 elements | 1,987.8 | 720.5 | 2.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,490.5 | 540.3 | 2.76× faster |
| integer pow | 1,024 elements, int64 | 2,239.6 | 811.7 | 2.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 412,848.0 | 149,495.8 | 2.76× faster |
| rint | 3 elements | 638.7 | 231.2 | 2.76× faster |
| diagonal | 32 × 32 | 702.0 | 254.0 | 2.76× faster |
| trunc | 3 elements | 405.0 | 146.5 | 2.76× faster |
| concatenate | 3 elements | 734.0 | 265.5 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,836.8 | 664.0 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,403.0 | 3,397.3 | 2.77× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,758.8 | 5,329.5 | 2.77× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,885.8 | 3,205.2 | 2.77× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,302.7 | 3,349.8 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 5,399.3 | 1,943.2 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,450.0 | 7,000.1 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 894.5 | 321.8 | 2.78× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 899,480.2 | 323,521.8 | 2.78× faster |
| count nonzero | 3 elements | 292.0 | 105.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,409.8 | 505.9 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,451.6 | 1,597.3 | 2.79× faster |
| array | 3 elements | 364.5 | 130.8 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,377.0 | 493.8 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,287.5 | 820.0 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,641.8 | 1,663.3 | 2.79× faster |
| logical and: int64 / float scalar | 576 elements | 2,047.7 | 733.7 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,134.8 | 1,839.5 | 2.79× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 411,650.8 | 147,465.0 | 2.79× faster |
| diagonal | 1 × 3 | 694.5 | 248.8 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,450.0 | 4,099.9 | 2.79× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 655.0 | 234.5 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,002.7 | 358.6 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,268.7 | 453.5 | 2.80× faster |
| Output reuse: remainder | 8 × 3, float64 | 943.7 | 337.3 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,575.4 | 561.7 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,052.7 | 375.0 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 695.3 | 247.7 | 2.81× faster |
| shape | 3 elements | 226.7 | 80.8 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,155.5 | 411.3 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,029.7 | 366.4 | 2.81× faster |
| squared distance | 1,024 elements | 1,830.5 | 651.0 | 2.81× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,276.6 | 453.9 | 2.81× faster |
| Output reuse: sign | 512 × 3, float64 | 1,416.8 | 503.5 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,341.8 | 476.6 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,318.8 | 468.4 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,900.0 | 6,350.0 | 2.82× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,305.0 | 3,655.0 | 2.82× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,657.3 | 587.5 | 2.82× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 75,651.8 | 26,809.3 | 2.82× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,773.5 | 1,337.0 | 2.82× faster |
| integer absolute | 3 elements, int64 | 368.7 | 130.6 | 2.82× faster |
| add | 1,024 elements | 744.6 | 263.7 | 2.82× faster |
| logical xor | 1,024 elements | 1,987.9 | 703.7 | 2.82× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 721,263.8 | 255,211.0 | 2.83× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 168,178.3 | 59,471.5 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 707.0 | 250.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,037.9 | 1,073.8 | 2.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 910.3 | 321.5 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,552.7 | 1,607.8 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| bincount | 3 elements | 425.7 | 150.2 | 2.83× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 169,104.5 | 59,655.0 | 2.83× faster |
| Output reuse: sign | 8 × 3, float64 | 353.7 | 124.8 | 2.84× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 33,590.3 | 11,844.1 | 2.84× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,391.3 | 490.5 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 949.5 | 334.5 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,313.3 | 462.5 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 725,808.5 | 255,418.5 | 2.84× faster |
| integer abs | 3 elements, int64 | 371.1 | 130.6 | 2.84× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,622.0 | 1,274.2 | 2.84× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,375.0 | 3,297.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,578.9 | 1,609.8 | 2.84× faster |
| fabs | 3 elements | 406.3 | 142.7 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 851.8 | 299.2 | 2.85× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 21,689.5 | 7,617.5 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,465.6 | 1,216.8 | 2.85× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,804.3 | 11,868.2 | 2.85× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,534.8 | 1,240.0 | 2.85× faster |
| sqrt | 3 elements | 357.2 | 125.3 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,353.1 | 474.2 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,039.5 | 364.1 | 2.86× faster |
| Output reuse: rint | 8 × 3, float64 | 338.5 | 118.5 | 2.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,022.7 | 358.0 | 2.86× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,055.8 | 2,117.5 | 2.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 988.5 | 345.5 | 2.86× faster |
| integer operator.power | 3 elements, int64 | 533.7 | 186.3 | 2.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,050.0 | 6,300.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,877.0 | 654.5 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 893.5 | 311.5 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 711.7 | 248.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,800.0 | 6,900.1 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.7 | 425.4 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,759.4 | 1,658.2 | 2.87× faster |
| arange | 3 elements | 421.2 | 146.7 | 2.87× faster |
| inner | 1,024 elements | 1,634.5 | 569.0 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 893.7 | 311.0 | 2.87× faster |
| nanmin | 1,024 elements, finite/NaN | 4,041.7 | 1,405.5 | 2.88× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 1,151.5 | 400.3 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,036.3 | 360.2 | 2.88× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,115.5 | 119,206.2 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,428.9 | 496.1 | 2.88× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,154.7 | 748.0 | 2.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,148.4 | 398.4 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,037.1 | 359.8 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,052.3 | 364.8 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,050.4 | 364.1 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,045.3 | 362.1 | 2.89× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 163,213.5 | 56,498.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| Output reuse: negative | 8 × 3, float64 | 393.3 | 136.0 | 2.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,310.5 | 453.1 | 2.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,709.2 | 2,664.2 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.0 | 441.0 | 2.90× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,717.0 | 3,354.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,568.8 | 541.4 | 2.90× faster |
| atleast 1d | 3 elements | 302.2 | 104.2 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,326.6 | 457.4 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,171.1 | 1,780.5 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.5 | 416.8 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,101.6 | 1,756.3 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,600.0 | 2.91× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 348,475.5 | 119,753.5 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,259.0 | 1,119.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,349.6 | 463.3 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,650.0 | 8,800.0 | 2.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,770.0 | 950.0 | 2.92× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 25,532.9 | 8,753.8 | 2.92× faster |
| fmin | 3 elements | 571.0 | 195.8 | 2.92× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,694.0 | 580.5 | 2.92× faster |
| Arguments: bincount weights | 8 elements | 582.5 | 199.5 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,842.2 | 7,475.8 | 2.92× faster |
| integer operator.less | 1,024 elements, int64 | 803.1 | 274.8 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 1,170.0 | 400.0 | 2.92× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,291.4 | 441.4 | 2.93× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,348.0 | 2,169.2 | 2.93× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,852.2 | 1,657.7 | 2.93× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 162,068.7 | 55,359.0 | 2.93× faster |
| divide | 3 elements | 388.9 | 132.8 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,119.5 | 382.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 8,800.1 | 2.93× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.5 | 425.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,850.0 | 8,800.0 | 2.94× faster |
| 3D vector absolute value | pre-existing rows | 371.5 | 126.4 | 2.94× faster |
| logical xor | 3 elements | 400.0 | 136.1 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,999.9 | 1,700.0 | 2.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.8 | 442.2 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,900.0 | 8,800.0 | 2.94× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,782.2 | 4,000.2 | 2.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,301.2 | 441.4 | 2.95× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 669,219.2 | 227,023.0 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,068.7 | 362.5 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,058.2 | 358.6 | 2.95× faster |
| Output reuse: abs | 8 × 3, float64 | 395.5 | 134.0 | 2.95× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,133.7 | 14,261.0 | 2.95× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 9,452.8 | 3,196.4 | 2.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,861.7 | 1,643.7 | 2.96× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,961.2 | 2,015.5 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,654.3 | 1,573.4 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,033.6 | 349.2 | 2.96× faster |
| absolute | 3 elements | 381.7 | 128.8 | 2.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,143.8 | 1,734.4 | 2.97× faster |
| abs | 3 elements | 377.7 | 127.3 | 2.97× faster |
| square | 1,024 elements | 755.0 | 254.3 | 2.97× faster |
| Output reuse: signbit | 8 × 3, float64 | 353.5 | 119.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,035.2 | 348.4 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,265.6 | 1,435.2 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 963.8 | 324.3 | 2.97× faster |
| true divide | 3 elements | 391.7 | 131.8 | 2.97× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 3,116.5 | 1,048.3 | 2.97× faster |
| negative | 3 elements | 386.1 | 129.9 | 2.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,718.0 | 2,595.5 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,238.3 | 416.4 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,938.7 | 1,659.4 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 964.5 | 323.8 | 2.98× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,229.7 | 412.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,582.4 | 530.1 | 2.99× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,025.8 | 343.0 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,840.2 | 1,615.6 | 3.00× faster |
| integer minimum | 3 elements, int64 | 406.3 | 135.5 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,162.5 | 387.5 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,203.5 | 401.2 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 599.9 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.1 | 403.9 | 3.00× faster |
| nonzero | 3 elements | 573.2 | 191.0 | 3.00× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,724.3 | 1,240.7 | 3.00× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 31,719.5 | 10,563.3 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,184.0 | 1,060.2 | 3.00× faster |
| positive | 3 elements | 370.1 | 123.2 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.9 | 350.8 | 3.00× faster |
| integer equal | 1,024 elements, int64 | 712.6 | 237.1 | 3.01× faster |
| Output reuse: ceil | 8 × 3, float64 | 354.7 | 118.0 | 3.01× faster |
| integer not equal | 1,024 elements, int64 | 746.7 | 248.3 | 3.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 430,846.8 | 143,240.5 | 3.01× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 637,470.2 | 211,775.5 | 3.01× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,019.9 | 338.3 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,623.4 | 1,532.8 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 5,816.0 | 1,928.0 | 3.02× faster |
| isclose | 128 × 128, strided float64, broadcast column | 90,171.5 | 29,891.8 | 3.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,500.0 | 5,800.0 | 3.02× faster |
| Output reuse: positive | 8 × 3, float64 | 387.0 | 128.3 | 3.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.6 | 403.1 | 3.02× faster |
| flip | 3 elements | 450.8 | 149.0 | 3.03× faster |
| isclose | 128 × 128, strided int64, broadcast column | 99,017.7 | 32,710.5 | 3.03× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,242.3 | 410.2 | 3.03× faster |
| Output reuse: isnan | 8 × 3, float64 | 362.0 | 119.5 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.6 | 349.2 | 3.03× faster |
| integer maximum | 3 elements, int64 | 414.8 | 136.8 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,151.6 | 1,039.1 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,259.0 | 1,403.9 | 3.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,300.0 | 5,700.0 | 3.04× faster |
| Arguments: array dtype | 512 × 3, int64 | 118,675.0 | 39,100.0 | 3.04× faster |
| ndim | 1,024 elements | 252.8 | 83.3 | 3.04× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 152,227.7 | 50,124.8 | 3.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,920.0 | 1,290.0 | 3.04× faster |
| logical or | 3 elements | 402.0 | 132.3 | 3.04× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,361.6 | 447.5 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,100.0 | 8,250.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,950.0 | 8,199.9 | 3.04× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,644.8 | 540.0 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,476.2 | 1,140.6 | 3.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 837.5 | 274.6 | 3.05× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,709.5 | 3,839.0 | 3.05× faster |
| logical not | 3 elements | 369.2 | 120.9 | 3.05× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 29,292.9 | 9,594.2 | 3.05× faster |
| Array method: copy | 1,024 elements | 544.6 | 178.3 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.4 | 346.1 | 3.06× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,143.8 | 373.8 | 3.06× faster |
| 2D vector absolute value | pre-existing rows | 375.3 | 122.5 | 3.06× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 914,982.0 | 298,467.0 | 3.07× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,477.7 | 482.0 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,363.7 | 444.5 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,109.8 | 361.7 | 3.07× faster |
| Output reuse: invert | 8 × 3, int64 | 346.0 | 112.8 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 20,140.6 | 6,562.5 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,040.6 | 339.1 | 3.07× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 995.3 | 324.2 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,134.8 | 369.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,731.2 | 1,865.2 | 3.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 845.4 | 275.1 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,250.0 | 8,200.0 | 3.08× faster |
| Output reuse: vecdot | 8 × 3, float64 | 959.3 | 311.5 | 3.08× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 10,933.0 | 3,549.8 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,035.9 | 336.3 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,950.0 | 8,100.1 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 652.3 | 211.5 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,028.9 | 333.6 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,417.6 | 1,755.5 | 3.09× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,633.2 | 1,501.3 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 20,681.6 | 6,696.5 | 3.09× faster |
| where | 1,024 elements | 2,089.8 | 676.5 | 3.09× faster |
| integer positive | 3 elements, int64 | 379.0 | 122.6 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 682.3 | 220.5 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,016.4 | 328.1 | 3.10× faster |
| Output reuse: isfinite | 8 × 3, float64 | 354.8 | 114.5 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,177.7 | 380.1 | 3.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,085.0 | 350.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,409.0 | 1,744.5 | 3.10× faster |
| integer operator.greater | 1,024 elements, int64 | 848.6 | 273.2 | 3.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 410,946.0 | 132,242.8 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,050.8 | 337.9 | 3.11× faster |
| divmod | 1,024 elements | 13,561.0 | 4,357.1 | 3.11× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 346,004.5 | 111,139.3 | 3.11× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,849.5 | 3,163.3 | 3.11× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,784.0 | 3,780.0 | 3.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,297.0 | 2,018.2 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,033.6 | 331.2 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,555.9 | 498.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 15,086.3 | 4,826.8 | 3.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,791.0 | 572.7 | 3.13× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.8 | 335.9 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.3 | 384.4 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,722.7 | 1,189.1 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 20,846.1 | 6,656.6 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,055.2 | 654.3 | 3.14× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,373.2 | 2,025.5 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,185.5 | 376.6 | 3.15× faster |
| column stack | 3 elements | 1,930.5 | 613.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,063.7 | 337.5 | 3.15× faster |
| frombuffer.offset | 3 elements | 665.0 | 211.0 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,765.6 | 1,194.5 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 666.0 | 211.3 | 3.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,020.3 | 323.4 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.6 | 372.7 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,182.8 | 374.2 | 3.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 925.3 | 292.5 | 3.16× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,206.0 | 2,593.5 | 3.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,175.0 | 7,950.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,261.7 | 398.4 | 3.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,240.0 | 1,970.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,296.5 | 1,355.1 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,374.0 | 748.5 | 3.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 963.4 | 303.2 | 3.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,240.0 | 7,940.0 | 3.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 355.3 | 111.7 | 3.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.7 | 443.8 | 3.18× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,576.5 | 495.5 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 415.2 | 130.5 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.9 | 370.3 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,057.4 | 332.0 | 3.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,116.4 | 350.0 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.6 | 337.5 | 3.19× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,286.4 | 2,910.1 | 3.19× faster |
| argmin | 1,024 elements | 1,253.7 | 392.8 | 3.19× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 26,886.7 | 8,414.2 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,387.1 | 433.6 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,136.5 | 667.5 | 3.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,134.8 | 3,473.7 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,554.7 | 1,727.0 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.5 | 371.9 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,058.6 | 328.9 | 3.22× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 15,179.2 | 4,709.5 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,285.0 | 398.5 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 148,741.2 | 46,053.5 | 3.23× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,286.0 | 2,564.3 | 3.23× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,170.0 | 980.0 | 3.23× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,203.1 | 371.9 | 3.24× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,485.8 | 3,858.2 | 3.24× faster |
| ndim | 3 elements | 318.2 | 98.2 | 3.24× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.7 | 398.8 | 3.24× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,683.8 | 2,676.0 | 3.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,280.5 | 394.5 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,391.4 | 1,044.5 | 3.25× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 1,275.2 | 392.8 | 3.25× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,730.0 | 840.0 | 3.25× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,440,993.5 | 443,356.7 | 3.25× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,481,042.0 | 455,379.0 | 3.25× faster |
| fliplr | 3 elements | 383.5 | 117.8 | 3.26× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 160,864.0 | 49,328.0 | 3.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 363.7 | 111.5 | 3.26× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,121.6 | 2,795.9 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,337.5 | 409.8 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 879.4 | 269.4 | 3.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,916.5 | 893.3 | 3.27× faster |
| 2D vector addition | indexed row, tuple as right operand | 925.9 | 283.5 | 3.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 986.7 | 302.0 | 3.27× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,649.5 | 3,258.0 | 3.27× faster |
| around.decimals | 1,024 elements | 4,885.0 | 1,492.0 | 3.27× faster |
| bitwise xor | 3 elements | 389.1 | 118.8 | 3.27× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,675.5 | 2,343.8 | 3.27× faster |
| squeeze | 1 × 3 | 356.2 | 108.5 | 3.28× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,439,727.7 | 438,478.5 | 3.28× faster |
| not equal | 3 elements | 410.4 | 124.9 | 3.28× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,436,234.3 | 437,076.5 | 3.29× faster |
| round.decimals | 1,024 elements | 4,833.8 | 1,470.5 | 3.29× faster |
| operator.divmod | 1,024 elements | 8,803.8 | 2,678.2 | 3.29× faster |
| random.uniform | 1,024 elements | 10,670.8 | 3,244.7 | 3.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,360.0 | 8,010.0 | 3.29× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 35,614.2 | 10,818.0 | 3.29× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,656.7 | 2,931.2 | 3.29× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,782.0 | 2,362.0 | 3.29× faster |
| Array method: prod | 1,024 elements | 2,196.5 | 666.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,386.3 | 420.3 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.1 | 2,000.0 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,075.4 | 325.8 | 3.30× faster |
| diag | 3 elements | 1,106.0 | 335.0 | 3.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 630.0 | 3.30× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,172.6 | 3,383.8 | 3.30× faster |
| squared length | 16,384 values, packed bool | 1,153.0 | 349.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,373.4 | 415.6 | 3.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,131.6 | 342.2 | 3.31× faster |
| integer divmod | 1,024 elements, int64 | 8,762.2 | 2,648.0 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,109.4 | 335.2 | 3.31× faster |
| concatenate | 1,024 elements | 1,454.3 | 439.2 | 3.31× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,070.1 | 3,645.6 | 3.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,224.2 | 369.5 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,254.3 | 378.1 | 3.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.2 | 386.7 | 3.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,201.6 | 964.8 | 3.32× faster |
| integer pow | 3 elements, int64 | 429.1 | 129.3 | 3.32× faster |
| integer operator.invert | 3 elements, int64 | 414.9 | 125.0 | 3.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.5 | 382.4 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,650.0 | 1,400.0 | 3.32× faster |
| vecdot | 1,024 elements | 1,158.5 | 348.5 | 3.32× faster |
| bool | scalar 3 | 337.5 | 101.5 | 3.33× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,585.3 | 2,880.4 | 3.33× faster |
| bitwise and | 3 elements | 398.4 | 119.7 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.9 | 381.3 | 3.33× faster |
| less equal | 3 elements | 412.3 | 123.7 | 3.33× faster |
| sign | 1,024 elements | 1,455.0 | 436.7 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,376.6 | 713.3 | 3.33× faster |
| integer multiply | 3 elements, int64 | 408.5 | 122.6 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| integer power | 3 elements, int64 | 402.4 | 120.7 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,534.0 | 1,659.0 | 3.34× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,646.3 | 493.2 | 3.34× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 359.4 | 3.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 608,784.7 | 182,194.2 | 3.34× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,378.9 | 412.1 | 3.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,143.0 | 341.4 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,335.2 | 398.4 | 3.35× faster |
| greater | 3 elements | 412.4 | 123.0 | 3.35× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,169.2 | 2,434.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,423,459.0 | 423,692.0 | 3.36× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,162.2 | 2,429.3 | 3.36× faster |
| allclose | 128 × 128, strided float64, broadcast column | 102,236.5 | 30,423.2 | 3.36× faster |
| diag | 32 elements | 1,512.2 | 450.0 | 3.36× faster |
| left shift | 3 elements | 394.5 | 117.4 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 902.2 | 268.4 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,699.9 | 1,100.0 | 3.36× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 357,342.5 | 106,212.8 | 3.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,760.0 | 820.0 | 3.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.7 | 382.8 | 3.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 617.8 | 183.5 | 3.37× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,919.2 | 1,460.5 | 3.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,250.0 | 371.1 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 923.4 | 274.0 | 3.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.0 | 377.7 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,550.0 | 1,350.0 | 3.37× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 357,194.7 | 105,977.7 | 3.37× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,125.3 | 6,564.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,709.0 | 1,396.9 | 3.37× faster |
| greater equal | 3 elements | 417.4 | 123.8 | 3.37× faster |
| fmin.different | 3 elements | 525.5 | 155.8 | 3.37× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 72,018.5 | 21,342.2 | 3.37× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,362.7 | 996.3 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,322.7 | 1,575.8 | 3.38× faster |
| integer less equal | 3 elements, int64 | 411.3 | 121.7 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,939.5 | 1,165.6 | 3.38× faster |
| integer subtract | 3 elements, int64 | 403.9 | 119.4 | 3.38× faster |
| bool | scalar 1,024 | 337.5 | 99.8 | 3.38× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,493.8 | 1,032.3 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,314.1 | 978.9 | 3.39× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 449,801.3 | 132,791.0 | 3.39× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 35,046.5 | 10,342.7 | 3.39× faster |
| less | 3 elements | 411.4 | 121.3 | 3.39× faster |
| sort | 3 elements, non-monotonic | 1,148.0 | 338.5 | 3.39× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,465.7 | 1,021.7 | 3.39× faster |
| integer equal | 3 elements, int64 | 406.8 | 119.9 | 3.39× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 15,025.3 | 4,424.8 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,407.4 | 414.1 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,900.0 | 3,500.0 | 3.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 504.7 | 148.4 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 3,499.9 | 3.40× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,004.2 | 6,177.3 | 3.40× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 1,265.8 | 372.3 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,627.0 | 3,713.0 | 3.40× faster |
| equal | 3 elements | 425.2 | 125.0 | 3.40× faster |
| integer less | 3 elements, int64 | 407.0 | 119.5 | 3.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,657.4 | 1,368.0 | 3.40× faster |
| integer add | 3 elements, int64 | 408.1 | 119.8 | 3.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,969.9 | 1,165.2 | 3.41× faster |
| eye | 2 × 2 | 1,109.5 | 325.5 | 3.41× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 454,456.0 | 133,241.3 | 3.41× faster |
| integer multiply | 1,024 elements, int64 | 1,065.2 | 312.3 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 511.7 | 150.0 | 3.41× faster |
| integer not equal | 3 elements, int64 | 407.1 | 119.3 | 3.41× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,459.6 | 6,579.3 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 930.9 | 272.6 | 3.41× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,929.7 | 2,906.5 | 3.42× faster |
| integer greater | 3 elements, int64 | 408.2 | 119.5 | 3.42× faster |
| bitwise or | 3 elements | 411.2 | 119.8 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 964.4 | 280.8 | 3.43× faster |
| right shift | 3 elements | 396.9 | 115.5 | 3.44× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,613.2 | 2,797.3 | 3.44× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,886.2 | 1,421.5 | 3.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.9 | 381.3 | 3.44× faster |
| count nonzero | 128 values, packed bool | 309.5 | 90.0 | 3.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 617,369.0 | 179,311.8 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 924.9 | 268.4 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 927.7 | 269.2 | 3.45× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,461.3 | 2,164.2 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,809.8 | 523.4 | 3.46× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.7 | 362.9 | 3.46× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 148,849.0 | 43,017.5 | 3.46× faster |
| nanmax | 1,024 elements, finite/NaN | 4,002.0 | 1,156.5 | 3.46× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,109,712.3 | 320,678.7 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,317.8 | 380.2 | 3.47× faster |
| integer greater equal | 3 elements, int64 | 414.2 | 119.5 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 930.8 | 268.5 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 968.6 | 279.4 | 3.47× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 433.5 | 125.0 | 3.47× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,857.0 | 535.3 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,800.0 | 3,400.0 | 3.47× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,898.5 | 1,698.3 | 3.47× faster |
| integer floor divide | 1,024 elements, int64 | 7,607.0 | 2,189.9 | 3.47× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,002.2 | 2,877.3 | 3.48× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,339.3 | 2,109.3 | 3.48× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 1,450.0 | 3.48× faster |
| count nonzero | 1,024 elements | 985.3 | 282.7 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 942.0 | 270.3 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.0 | 372.3 | 3.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,548.0 | 2,163.0 | 3.49× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,371.7 | 2,111.2 | 3.49× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,366.5 | 2,968.7 | 3.49× faster |
| bitwise not | 1,024 elements | 978.3 | 280.1 | 3.49× faster |
| isneginf | 1,024 elements | 2,245.0 | 642.7 | 3.49× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,464.1 | 991.4 | 3.49× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,997.0 | 1,715.3 | 3.50× faster |
| Output reuse: sum | 512 × 3, float64 | 7,138.8 | 2,041.7 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 510.9 | 146.1 | 3.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,233.2 | 3,211.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,129.3 | 322.7 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,164.8 | 1,189.1 | 3.50× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 16,181.3 | 4,616.3 | 3.51× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,340.5 | 2,090.0 | 3.51× faster |
| bincount | 1,024 elements | 1,476.7 | 420.3 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 908.2 | 258.4 | 3.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,742.2 | 2,200.0 | 3.52× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 957.9 | 272.2 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,109.5 | 314.5 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 929.2 | 263.3 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 963.1 | 272.6 | 3.53× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 486,312.0 | 137,580.8 | 3.53× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,450.0 | 410.0 | 3.54× faster |
| eye | 32 × 32 | 1,529.0 | 432.2 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,832.8 | 1,365.7 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,353.5 | 382.4 | 3.54× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 31,673.4 | 8,943.3 | 3.54× faster |
| integer operator.not equal | 1,024 elements, int64 | 803.2 | 226.7 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,395.3 | 393.7 | 3.54× faster |
| 3D vector addition | indexed row, tuple as left operand | 962.0 | 271.4 | 3.54× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| ix | 1,024 elements | 2,025.6 | 571.3 | 3.55× faster |
| 3D vector negation | pre-existing rows | 421.0 | 118.7 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,150.0 | 3,700.0 | 3.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,340.8 | 377.0 | 3.56× faster |
| operator.floordiv | 1,024 elements | 7,732.7 | 2,174.3 | 3.56× faster |
| bitwise invert | 1,024 elements | 978.4 | 274.8 | 3.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| integer subtract | 1,024 elements, int64 | 1,082.9 | 304.0 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,194.1 | 335.2 | 3.56× faster |
| invert | 1,024 elements | 979.1 | 274.7 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.8 | 373.4 | 3.57× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,440.5 | 3,201.2 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.0 | 3,300.0 | 3.58× faster |
| Array method: min | 3 elements | 650.5 | 181.9 | 3.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,277.0 | 1,193.4 | 3.58× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,418.0 | 2,069.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,635.2 | 1,292.6 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 997.0 | 278.0 | 3.59× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,613.8 | 1,563.7 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,071.5 | 298.4 | 3.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 157,321.3 | 43,809.8 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 16,173.2 | 4,496.7 | 3.60× faster |
| integer operator.equal | 1,024 elements, int64 | 804.2 | 223.5 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 156,856.5 | 43,569.2 | 3.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 652.8 | 181.2 | 3.60× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 55,916.0 | 15,522.7 | 3.60× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,335.0 | 2,867.2 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,611.3 | 1,278.9 | 3.61× faster |
| Arguments: searchsorted right | 8 elements | 1,029.5 | 285.5 | 3.61× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,570.0 | 3,485.0 | 3.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.3 | 357.0 | 3.61× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,008.3 | 279.3 | 3.61× faster |
| integer add | 1,024 elements, int64 | 1,094.0 | 302.6 | 3.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.4 | 414.8 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,219.1 | 336.7 | 3.62× faster |
| mod | 3 elements | 433.0 | 119.5 | 3.62× faster |
| in-place left shift | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,064.2 | 293.2 | 3.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,670.0 | 460.0 | 3.63× faster |
| 2D vector negation | pre-existing rows | 422.1 | 116.3 | 3.63× faster |
| bitwise and | 1,024 elements | 982.6 | 270.6 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.1 | 1,900.0 | 3.63× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,048.0 | 2,765.7 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,223.4 | 336.7 | 3.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,743.4 | 1,029.7 | 3.64× faster |
| integer operator.absolute | 3 elements, int64 | 404.5 | 111.3 | 3.64× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,207.5 | 2,807.3 | 3.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 583,195.2 | 160,285.0 | 3.64× faster |
| Array method: sum | 1,024 elements | 915.1 | 251.2 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,300.0 | 3,100.0 | 3.65× faster |
| ptp | 1,024 elements | 2,788.0 | 764.8 | 3.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,494.9 | 958.6 | 3.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,199.9 | 1,700.0 | 3.65× faster |
| integer operator.positive | 3 elements, int64 | 401.8 | 110.1 | 3.65× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,324.0 | 2,007.2 | 3.65× faster |
| cumsum | 1,024 elements | 3,797.2 | 1,040.0 | 3.65× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 7,337.5 | 2,009.5 | 3.65× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 569,957.5 | 156,088.5 | 3.65× faster |
| arange | 1,024 elements | 764.8 | 209.4 | 3.65× faster |
| 3D vector unary plus | pre-existing rows | 395.8 | 108.2 | 3.66× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 571,664.3 | 156,316.0 | 3.66× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 160,998.3 | 44,019.7 | 3.66× faster |
| ix | 3 elements | 2,019.6 | 551.7 | 3.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| Array method: max | 3 elements | 655.1 | 178.9 | 3.66× faster |
| distance | 1,024 elements | 2,578.8 | 702.5 | 3.67× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,510.0 | 2,045.0 | 3.67× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 160,023.3 | 43,530.5 | 3.68× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 153,148.2 | 41,659.2 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,500.0 | 3,399.9 | 3.68× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,224.5 | 333.0 | 3.68× faster |
| Array method: prod | 3 elements | 925.8 | 251.7 | 3.68× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,305.5 | 2,801.8 | 3.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,072.7 | 1,650.0 | 3.68× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,782.5 | 2,112.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 3,200.0 | 3.69× faster |
| rollaxis | 16 × 64 | 702.2 | 190.3 | 3.69× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,704.8 | 461.8 | 3.69× faster |
| random.rand | 3 elements | 801.5 | 217.0 | 3.69× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,586.8 | 1,783.0 | 3.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,065.2 | 288.3 | 3.70× faster |
| diff | 3 elements | 1,954.2 | 528.5 | 3.70× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 4,832.3 | 1,305.0 | 3.70× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 635,660.7 | 171,540.7 | 3.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,165.2 | 314.1 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,899.9 | 1,049.9 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,041.8 | 280.5 | 3.71× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,838.8 | 3,185.7 | 3.72× faster |
| broadcast arrays | 3 elements | 1,270.0 | 341.3 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,230.0 | 330.5 | 3.72× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,134,643.5 | 304,680.5 | 3.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,382.0 | 1,176.6 | 3.72× faster |
| Arguments: take clip | 8 × 3, float64 | 1,123.2 | 301.5 | 3.73× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,326.8 | 355.7 | 3.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,823.0 | 488.3 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,068.8 | 285.9 | 3.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,305.9 | 348.8 | 3.74× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 24,141.8 | 6,448.5 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,999.9 | 1,600.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,250.0 | 3,800.0 | 3.75× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 922,337.3 | 245,633.5 | 3.75× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 29,449.2 | 7,835.0 | 3.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 589,122.2 | 156,471.2 | 3.77× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,743.3 | 2,052.8 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,150.0 | 3,750.0 | 3.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,849.9 | 4,200.0 | 3.77× faster |
| 2D vector unary plus | pre-existing rows | 398.0 | 105.4 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,040.0 | 2,655.0 | 3.78× faster |
| fliplr | 1,024 elements | 465.3 | 123.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 3,700.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,000.0 | 3,700.0 | 3.78× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,305.8 | 345.0 | 3.78× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,900.0 | 4,200.0 | 3.79× faster |
| Output reuse: invert | 512 × 3, int64 | 1,094.3 | 288.7 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 754.3 | 198.9 | 3.79× faster |
| Output reuse: divide | 8 × 3, float64 | 583.0 | 153.8 | 3.79× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,632.3 | 430.2 | 3.79× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 93,845.3 | 24,711.5 | 3.80× faster |
| coplanar: integer points | 10,000 elements | 108,952.2 | 28,689.0 | 3.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,772.0 | 2,572.7 | 3.80× faster |
| amax | 1,024 elements | 1,457.1 | 383.5 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,400.0 | 3,000.0 | 3.80× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 1,323.7 | 348.2 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,109.5 | 2,133.2 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,550.0 | 3,300.0 | 3.80× faster |
| array equal | 1,024 elements | 2,058.7 | 540.8 | 3.81× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,109.2 | 6,856.8 | 3.81× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,210.0 | 580.0 | 3.81× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,818.3 | 2,313.0 | 3.81× faster |
| array equal | 3 elements | 1,412.0 | 370.3 | 3.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,052.3 | 275.8 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,450.0 | 3,000.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,450.0 | 3,000.0 | 3.82× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 28,568.2 | 7,475.3 | 3.82× faster |
| Output reuse: add | 8 × 3, float64 | 619.8 | 162.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,950.0 | 2,600.0 | 3.83× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 112,761.0 | 29,444.0 | 3.83× faster |
| array equiv | 1,024 elements | 2,395.3 | 625.3 | 3.83× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,559.4 | 5,363.7 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,650.0 | 3,300.0 | 3.83× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,977.8 | 2,602.0 | 3.83× faster |
| broadcast arrays | 1,024 elements | 1,244.5 | 324.5 | 3.84× faster |
| rollaxis | 1 × 3 | 698.5 | 182.0 | 3.84× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,512.0 | 7,948.8 | 3.84× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,228.3 | 2,142.8 | 3.84× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,649.3 | 2,771.5 | 3.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,150.0 | 1,600.0 | 3.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,000.0 | 3,900.0 | 3.85× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,212.7 | 835.0 | 3.85× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,770.0 | 460.0 | 3.85× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,008,164.7 | 262,002.0 | 3.85× faster |
| intp | scalar 3 | 381.2 | 99.0 | 3.85× faster |
| int64 | scalar 1,024 | 381.5 | 99.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,280.5 | 850.0 | 3.86× faster |
| operator.right shift | 3 elements | 448.5 | 116.0 | 3.87× faster |
| allclose | 1,024 elements | 21,310.5 | 5,508.8 | 3.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 3,900.0 | 3.87× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,528.8 | 911.2 | 3.87× faster |
| intp | scalar 1,024 | 380.5 | 98.2 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,192.2 | 565.6 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,300.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,700.0 | 2,500.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.1 | 2,500.0 | 3.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 557.8 | 143.8 | 3.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,248.0 | 321.5 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 796.9 | 205.2 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,771.9 | 1,228.5 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.8 | 927.0 | 3.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 573.0 | 147.5 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,080.9 | 1,050.4 | 3.89× faster |
| Output reuse: multiply | 8 × 3, float64 | 588.8 | 151.5 | 3.89× faster |
| int64 | scalar 3 | 380.0 | 97.7 | 3.89× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 15,346.6 | 3,942.8 | 3.89× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,087.0 | 2,587.5 | 3.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.6 | 331.3 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,323.3 | 1,364.0 | 3.90× faster |
| bitwise or | 1,024 elements | 1,012.8 | 259.5 | 3.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,304.5 | 1,870.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,600.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,600.0 | 3.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 488,041.0 | 124,921.8 | 3.91× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,269.3 | 835.5 | 3.91× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 796,973.2 | 203,576.7 | 3.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 857.0 | 218.9 | 3.92× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,350.0 | 600.0 | 3.92× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,327.3 | 849.5 | 3.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,297.7 | 331.2 | 3.92× faster |
| operator.xor | 3 elements | 451.8 | 115.3 | 3.92× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,560.5 | 1,673.5 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.9 | 1,300.0 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,264.5 | 832.0 | 3.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,570.0 | 400.0 | 3.93× faster |
| copy | 3 elements | 512.5 | 130.5 | 3.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 558.6 | 142.2 | 3.93× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,017,523.5 | 258,846.8 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,364.8 | 855.1 | 3.94× faster |
| bitwise xor | 1,024 elements | 1,060.7 | 269.0 | 3.94× faster |
| Array protocol: iter | 1,024 int64 elements | 30,732.0 | 7,792.8 | 3.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,840.6 | 1,226.2 | 3.95× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,898.5 | 480.5 | 3.95× faster |
| remainder | 3 elements | 464.6 | 117.5 | 3.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 628,738.7 | 159,058.0 | 3.95× faster |
| array equiv | 3 elements | 1,859.0 | 470.0 | 3.96× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 568.7 | 143.8 | 3.96× faster |
| 3D vector addition | existing row, tuple as left operand | 710.4 | 179.3 | 3.96× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 60,361.0 | 15,238.2 | 3.96× faster |
| amin | 1,024 elements | 1,466.9 | 370.1 | 3.96× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,086.0 | 274.0 | 3.96× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,823.5 | 1,972.7 | 3.97× faster |
| interp | 3 elements | 1,152.3 | 290.5 | 3.97× faster |
| Output reuse: not equal | 8 × 3, float64 | 582.3 | 146.7 | 3.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,180.4 | 297.4 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,150.0 | 1,800.0 | 3.97× faster |
| clip | 1,024 elements | 2,575.9 | 648.3 | 3.97× faster |
| flatnonzero | 3 elements | 1,089.3 | 273.7 | 3.98× faster |
| searchsorted | 1,024 elements | 14,733.5 | 3,702.5 | 3.98× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,938.3 | 2,494.7 | 3.98× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,395.5 | 350.0 | 3.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,130.0 | 2,784.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,345.7 | 836.7 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,200.0 | 2,800.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,200.0 | 2,800.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 1,800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 300.0 | 4.00× faster |
| integer operator.bitwise and | 3 elements, int64 | 455.9 | 113.9 | 4.00× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,789.8 | 2,694.8 | 4.00× faster |
| vstack | 3 elements | 2,108.5 | 526.5 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 761.0 | 190.0 | 4.01× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,361.7 | 1,088.7 | 4.01× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,830.0 | 1,704.5 | 4.01× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,975.5 | 2,486.8 | 4.01× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 805,157.7 | 200,372.8 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 712.5 | 177.1 | 4.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,385.5 | 2,580.7 | 4.02× faster |
| positive | 1,024 elements | 785.0 | 195.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,700.0 | 3,399.9 | 4.03× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,480.0 | 366.8 | 4.04× faster |
| operator.left shift | 3 elements | 464.2 | 114.9 | 4.04× faster |
| Array protocol: contains | 1,024 int64 elements | 2,116.2 | 523.6 | 4.04× faster |
| 3D vector addition | existing row, tuple as right operand | 797.9 | 197.4 | 4.04× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 15,165.0 | 3,750.3 | 4.04× faster |
| Array method: all | 1,024 elements | 2,508.3 | 620.2 | 4.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,368.8 | 1,080.1 | 4.04× faster |
| integer operator.add | 1,024 elements, int64 | 1,139.6 | 281.4 | 4.05× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 922,877.5 | 227,803.5 | 4.05× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,259.8 | 310.9 | 4.05× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,573.3 | 388.0 | 4.05× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 323.4 | 79.7 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 754.0 | 185.7 | 4.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 586.2 | 144.3 | 4.06× faster |
| integer operator.bitwise or | 3 elements, int64 | 464.1 | 114.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,400.0 | 2,800.0 | 4.07× faster |
| Output reuse: positive | 512 × 3, float64 | 967.0 | 237.5 | 4.07× faster |
| integer operator.subtract | 3 elements, int64 | 450.8 | 110.5 | 4.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,628.2 | 644.0 | 4.08× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,922.3 | 1,938.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,500.0 | 3,300.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,500.1 | 3,300.0 | 4.09× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 799,241.5 | 195,262.8 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,234.4 | 301.6 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 764.3 | 186.1 | 4.11× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,020.2 | 1,950.8 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.4 | 306.3 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.3 | 306.6 | 4.11× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 813,977.5 | 197,686.7 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,999.9 | 1,700.0 | 4.12× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 321.9 | 78.1 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 782.5 | 189.8 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.1 | 1,600.0 | 4.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 800.0 | 4.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 309.4 | 75.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,238.7 | 300.2 | 4.13× faster |
| Output reuse: copysign | 8 × 3, float64 | 630.5 | 152.7 | 4.13× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 1,740.0 | 421.5 | 4.13× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,457.5 | 353.0 | 4.13× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,375.0 | 1,785.0 | 4.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,199.9 | 1,500.0 | 4.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,199.9 | 1,500.0 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| degrees | 1,024 elements | 1,940.3 | 468.9 | 4.14× faster |
| logical and: int64 / int scalar first | 10,000 elements | 15,482.0 | 3,741.0 | 4.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,098.3 | 2,197.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| determinant | 32 × 32 | 10,466.0 | 2,522.8 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,503.5 | 1,085.2 | 4.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,529.3 | 609.3 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.8 | 301.2 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 784.1 | 188.8 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 740.5 | 178.0 | 4.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,362.1 | 1,048.4 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 811.0 | 194.9 | 4.16× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 1,136.2 | 273.0 | 4.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 312.5 | 75.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 76,697.5 | 18,395.3 | 4.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,803.5 | 4,989.5 | 4.17× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 15,651.5 | 3,751.8 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,275.4 | 544.9 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.1 | 1,700.0 | 4.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,238.0 | 2,688.2 | 4.18× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,506.6 | 838.7 | 4.18× faster |
| integer operator.add | 3 elements, int64 | 438.5 | 104.8 | 4.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,817.2 | 4,972.7 | 4.19× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,639.8 | 4,927.3 | 4.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.9 | 303.1 | 4.19× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 61,107.0 | 14,551.2 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,680.0 | 400.0 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,264.8 | 300.8 | 4.21× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,931.7 | 459.3 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 768.5 | 182.5 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,490.2 | 1,066.0 | 4.21× faster |
| copysign | 1,024 elements | 3,147.8 | 747.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,500.0 | 3,200.0 | 4.22× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 574,685.2 | 136,220.2 | 4.22× faster |
| trace | 32 × 32 | 1,225.8 | 290.5 | 4.22× faster |
| Output reuse: equal | 8 × 3, float64 | 626.7 | 148.5 | 4.22× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,037.5 | 1,903.7 | 4.22× faster |
| Output reuse: round | 512 × 3, float64 | 1,584.5 | 375.2 | 4.22× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,801.6 | 4,925.4 | 4.22× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,748.5 | 414.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 945.7 | 223.7 | 4.23× faster |
| cross | 1,024 × 3 | 24,959.0 | 5,895.5 | 4.23× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 580,825.8 | 137,038.5 | 4.24× faster |
| divmod | 3 elements | 1,099.7 | 259.4 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,058.6 | 4,730.9 | 4.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,948.4 | 1,166.8 | 4.24× faster |
| Array protocol: iter | 3 int64 elements | 591.3 | 139.3 | 4.25× faster |
| vstack | 1,024 elements | 3,039.2 | 715.7 | 4.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,354.3 | 553.7 | 4.25× faster |
| integer divide | 3 elements, int64 | 947.9 | 222.9 | 4.25× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,328.7 | 312.5 | 4.25× faster |
| interp.unordered | 3 elements | 1,198.5 | 281.7 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,835.0 | 2,075.0 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,150.0 | 4.26× faster |
| linalg.det | 32 × 32 | 10,749.0 | 2,522.5 | 4.26× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 453,276.8 | 106,284.0 | 4.26× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 328,079.7 | 76,908.3 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,643.4 | 1,321.9 | 4.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,973.8 | 4,909.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,699.9 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 647.5 | 151.5 | 4.27× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 453,469.8 | 106,064.5 | 4.28× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 573,102.5 | 133,988.0 | 4.28× faster |
| isposinf | 1,024 elements | 2,889.5 | 675.5 | 4.28× faster |
| Output reuse: less | 8 × 3, float64 | 608.5 | 142.2 | 4.28× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,686.8 | 106,280.3 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,803.5 | 1,354.3 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.1 | 300.8 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,600.0 | 840.0 | 4.29× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 572,166.3 | 133,398.8 | 4.29× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,137.7 | 2,594.2 | 4.29× faster |
| diff | 1,024 elements | 2,861.5 | 666.5 | 4.29× faster |
| logical and: int64 / int scalar | 10,000 elements | 16,185.0 | 3,768.8 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,023.4 | 238.3 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,040.2 | 242.2 | 4.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,794.0 | 1,814.5 | 4.30× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,743.0 | 2,498.8 | 4.30× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,347.3 | 313.3 | 4.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,932.8 | 1,379.3 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 747.9 | 173.8 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 309.4 | 71.9 | 4.30× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,670.0 | 620.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 456,612.5 | 105,930.7 | 4.31× faster |
| clip | 16 × 16, int64, broadcast array bounds | 4,600.0 | 1,066.5 | 4.31× faster |
| Output reuse: less equal | 8 × 3, float64 | 618.0 | 143.3 | 4.31× faster |
| integer operator.less equal | 3 elements, int64 | 452.5 | 104.9 | 4.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 950.0 | 4.32× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,903.8 | 1,366.0 | 4.32× faster |
| copy | 1,024 elements | 884.0 | 204.5 | 4.32× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,878.2 | 1,589.7 | 4.33× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 330,110.0 | 76,243.5 | 4.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 599.9 | 4.33× faster |
| integer operator.multiply | 3 elements, int64 | 449.7 | 103.7 | 4.34× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 72,967.0 | 16,819.0 | 4.34× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 329,890.0 | 76,012.5 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,275.8 | 293.7 | 4.34× faster |
| identity | 2 × 2 | 1,597.2 | 367.8 | 4.34× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,348.8 | 310.5 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,089.8 | 250.8 | 4.35× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 327,661.5 | 75,356.5 | 4.35× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 530.0 | 4.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 395,026.8 | 90,820.0 | 4.35× faster |
| integer operator.greater | 3 elements, int64 | 455.0 | 104.5 | 4.35× faster |
| integer operator.greater equal | 3 elements, int64 | 455.6 | 104.6 | 4.35× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,169.5 | 268.5 | 4.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,087.1 | 249.2 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,353.2 | 310.0 | 4.37× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,719.2 | 2,449.8 | 4.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 620.5 | 141.7 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 799.3 | 182.6 | 4.38× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 620,632.2 | 141,727.0 | 4.38× faster |
| identity | 32 × 32 | 2,070.0 | 472.3 | 4.38× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,316.5 | 1,669.0 | 4.38× faster |
| integer operator.not equal | 3 elements, int64 | 456.2 | 103.9 | 4.39× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,884.7 | 4,069.0 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,336.7 | 304.0 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.5 | 289.1 | 4.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,633.0 | 2,189.8 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 797.0 | 181.1 | 4.40× faster |
| squared length | 128 values, stepped bool | 361.2 | 82.0 | 4.41× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 18,472.8 | 4,189.3 | 4.41× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 396,892.0 | 89,919.2 | 4.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,845.2 | 1,776.5 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 620,924.5 | 140,576.5 | 4.42× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,771.2 | 1,759.3 | 4.42× faster |
| integer operator.less | 3 elements, int64 | 459.5 | 104.0 | 4.42× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 310.9 | 70.3 | 4.42× faster |
| ravel multi index | 3 elements | 1,791.5 | 405.0 | 4.42× faster |
| integer operator.equal | 3 elements, int64 | 461.3 | 104.3 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,099.9 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 472,409.2 | 106,549.5 | 4.43× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 19,177.8 | 4,324.0 | 4.44× faster |
| Output reuse: greater | 8 × 3, float64 | 641.3 | 144.5 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.3 | 280.5 | 4.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,023.0 | 2,256.5 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 474,459.5 | 106,804.3 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.7 | 284.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,075.3 | 2,041.8 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.2 | 294.5 | 4.45× faster |
| operator.xor | 1,024 elements | 1,183.5 | 265.8 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,079.7 | 242.2 | 4.46× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,786.8 | 400.5 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,110.9 | 1,369.5 | 4.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 614,546.0 | 137,673.7 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,464.5 | 1,223.4 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.1 | 1,500.0 | 4.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,385.0 | 310.0 | 4.47× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,405.0 | 2,105.0 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.1 | 265.6 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,086.3 | 243.0 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,116.4 | 249.6 | 4.47× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 18,854.3 | 4,210.7 | 4.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,341.2 | 299.5 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,131.3 | 1,368.0 | 4.48× faster |
| full like | 3 elements | 1,048.0 | 233.8 | 4.48× faster |
| Array method: any | 3 elements | 1,882.5 | 419.8 | 4.48× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,524.8 | 1,900.5 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,087.1 | 242.2 | 4.49× faster |
| full | 3 elements | 759.2 | 169.0 | 4.49× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 462,578.2 | 102,952.7 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,099.2 | 244.5 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,279.7 | 507.0 | 4.50× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 144,013.5 | 32,007.3 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,699.9 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,699.9 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place right shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 140,487.0 | 31,152.7 | 4.51× faster |
| stack | 1,024 elements | 2,972.3 | 658.2 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,550.0 | 1,450.0 | 4.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,795.0 | 840.0 | 4.52× faster |
| integer positive | 1,024 elements, int64 | 862.8 | 190.9 | 4.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,322.3 | 1,176.6 | 4.52× faster |
| Arguments: ones dtype | 8 × 3, int64 | 990.5 | 218.8 | 4.53× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,266.8 | 279.7 | 4.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,520.7 | 1,218.7 | 4.53× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,590.0 | 3,000.0 | 4.53× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,191.7 | 262.7 | 4.54× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,845.0 | 1,726.5 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,999.9 | 1,100.0 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,133.6 | 249.2 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,152.0 | 252.7 | 4.56× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,009.2 | 659.5 | 4.56× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,217.2 | 1,581.5 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,108.2 | 242.6 | 4.57× faster |
| isclose | 1,024 elements | 18,983.0 | 4,150.8 | 4.57× faster |
| around | 1,024 elements | 1,956.3 | 427.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,119.1 | 244.5 | 4.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.5 | 232.0 | 4.58× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,533.5 | 2,081.0 | 4.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.6 | 232.8 | 4.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,068.0 | 232.8 | 4.59× faster |
| matmul | 3 elements | 827.7 | 180.1 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,044.9 | 1,313.7 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,119.5 | 243.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,161.3 | 252.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,648.8 | 573.4 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,602.0 | 563.3 | 4.62× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,325.0 | 2,450.0 | 4.62× faster |
| trace | 1 × 3 | 1,239.0 | 268.0 | 4.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,335.0 | 720.0 | 4.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,067.5 | 2,172.8 | 4.63× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 6,810.8 | 1,469.5 | 4.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,799.9 | 4,700.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 417,970.0 | 89,909.2 | 4.65× faster |
| round | 1,024 elements | 1,469.2 | 316.0 | 4.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,459.0 | 1,171.1 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.1 | 2,100.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,500.0 | 4,600.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 4,600.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,500.0 | 4,600.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,999.9 | 4,700.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,550.0 | 4,600.0 | 4.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,310.0 | 920.0 | 4.68× faster |
| arange: float dtype | 576 elements | 811.7 | 173.3 | 4.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,811.8 | 2,307.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,500.1 | 1,600.0 | 4.69× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,762.5 | 1,655.3 | 4.69× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 9,258.5 | 1,973.0 | 4.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,453.3 | 309.5 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.1 | 4,700.0 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,650.0 | 4,600.0 | 4.71× faster |
| Arguments: fromiter count | 512 Python integers | 8,380.0 | 1,780.0 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 4,800.0 | 4.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,258.5 | 2,389.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.1 | 1,400.0 | 4.71× faster |
| full like | 1,024 elements | 1,332.5 | 282.5 | 4.72× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 474,193.0 | 100,505.7 | 4.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,350.0 | 1,555.0 | 4.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,304.7 | 2,389.8 | 4.73× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,104.0 | 655.8 | 4.73× faster |
| moveaxis | 1 × 3 | 2,303.0 | 486.3 | 4.74× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 102,435.2 | 21,616.8 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.1 | 4,700.0 | 4.74× faster |
| in-place mod | 3 elements | 949.9 | 200.0 | 4.75× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,772.7 | 1,636.0 | 4.75× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,893.7 | 1,661.3 | 4.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,470.0 | 730.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,350.1 | 4,700.0 | 4.76× faster |
| Column-major output: add | 128 × 256, int64, transposed | 18,318.7 | 3,850.0 | 4.76× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,683.5 | 352.8 | 4.77× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 10,200.2 | 2,136.2 | 4.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 9,139.5 | 1,912.3 | 4.78× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,190.0 | 667.0 | 4.78× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 55,713.2 | 11,640.5 | 4.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 11,559.3 | 2,413.0 | 4.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 927,485.0 | 193,527.5 | 4.79× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 146,940.8 | 30,647.5 | 4.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| vecdot | 3 elements | 1,026.0 | 213.7 | 4.80× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,130.5 | 2,109.0 | 4.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.0 | 930.0 | 4.81× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 662,905.2 | 137,881.0 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,899.9 | 4,550.0 | 4.81× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,600.0 | 2,200.0 | 4.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,677.3 | 4,289.8 | 4.82× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,262.8 | 468.2 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,899.9 | 600.0 | 4.83× faster |
| in-place bitwise or | 1,024 elements | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,694.9 | 4,692.2 | 4.84× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,719.5 | 4,282.0 | 4.84× faster |
| outer | 1,024 elements | 16,168.3 | 3,337.7 | 4.84× faster |
| full | 1,024 elements | 1,077.3 | 222.2 | 4.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.0 | 885.0 | 4.85× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 73,283.5 | 15,112.5 | 4.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 545,442.0 | 112,426.5 | 4.85× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 146,289.2 | 30,135.2 | 4.85× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 147,274.0 | 30,225.8 | 4.87× faster |
| unique: return index | 512 elements | 16,465.0 | 3,375.0 | 4.88× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,421.5 | 2,132.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,399.9 | 900.0 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,078.5 | 220.3 | 4.90× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,152.7 | 1,661.8 | 4.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,716.0 | 757.0 | 4.91× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 83,062.3 | 16,915.0 | 4.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,388.3 | 892.6 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,185.5 | 4,304.3 | 4.92× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 780.5 | 158.5 | 4.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,808.2 | 1,786.3 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.1 | 1,500.0 | 4.93× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 146,476.8 | 29,686.5 | 4.93× faster |
| prod | 1,024 elements | 2,394.5 | 484.7 | 4.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,950.0 | 999.9 | 4.95× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 546,635.0 | 110,338.0 | 4.95× faster |
| broadcast to | 1,024 elements | 2,128.5 | 429.5 | 4.96× faster |
| fromiter | 1,024 elements | 20,453.5 | 4,124.5 | 4.96× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,237.3 | 3,072.0 | 4.96× faster |
| all | 1,024 elements | 3,264.1 | 657.9 | 4.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,744.7 | 1,960.0 | 4.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,900.0 | 4,400.0 | 4.98× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 103,488.5 | 20,781.2 | 4.98× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 74,503.5 | 14,913.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,999.9 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,999.9 | 1,200.0 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 2,100.0 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,499.9 | 4,300.0 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,500.0 | 4,300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 471,321.2 | 94,207.5 | 5.00× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,112.8 | 2,217.0 | 5.01× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,816.0 | 760.9 | 5.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 470,957.5 | 93,646.8 | 5.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,150.1 | 4,400.0 | 5.03× faster |
| nonzero | 1,024 elements | 4,397.5 | 872.5 | 5.04× faster |
| moveaxis | 16 × 64 | 2,280.3 | 451.7 | 5.05× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 406,541.3 | 80,481.0 | 5.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 677.0 | 134.0 | 5.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 688.3 | 136.0 | 5.06× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 663,905.0 | 131,150.5 | 5.06× faster |
| searchsorted | 3 elements | 992.8 | 195.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 558,849.0 | 109,867.3 | 5.09× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 619,693.0 | 121,763.5 | 5.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 692.5 | 136.0 | 5.09× faster |
| broadcast shapes | 1,024 elements | 1,317.0 | 257.5 | 5.11× faster |
| integer operator.positive | 1,024 elements, int64 | 918.2 | 179.4 | 5.12× faster |
| flatnonzero | 1,024 elements | 4,863.0 | 949.5 | 5.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,180.5 | 1,593.7 | 5.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 598,049.5 | 116,449.2 | 5.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.0 | 880.0 | 5.14× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,777.2 | 1,513.8 | 5.14× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,131.3 | 1,582.3 | 5.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,872.0 | 1,726.0 | 5.14× faster |
| where | 3 elements | 906.7 | 176.4 | 5.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 584,816.3 | 113,553.7 | 5.15× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,613.5 | 1,672.0 | 5.15× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 584,956.8 | 113,533.5 | 5.15× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,651.7 | 513.5 | 5.16× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,595.7 | 502.3 | 5.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,610.0 | 505.0 | 5.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 614,402.7 | 118,403.3 | 5.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 616,212.5 | 118,615.7 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| hstack | 1,024 elements | 2,244.1 | 431.1 | 5.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,534.4 | 1,060.2 | 5.22× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,051.8 | 1,732.3 | 5.23× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,913.0 | 1,513.8 | 5.23× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,734.2 | 1,668.2 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,833.0 | 349.5 | 5.24× faster |
| broadcast shapes | 3 elements | 1,274.0 | 242.5 | 5.25× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 8,135.5 | 1,547.8 | 5.26× faster |
| Array protocol: repr | 1,024 int64 elements | 30,987.0 | 5,883.4 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,702.3 | 3,548.0 | 5.27× faster |
| integer operator.true divide | 3 elements, int64 | 996.8 | 189.0 | 5.27× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 225,811.7 | 42,805.5 | 5.28× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,913.3 | 1,498.5 | 5.28× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 716.2 | 135.3 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| meshgrid | two 32-element vectors | 15,786.5 | 2,977.2 | 5.30× faster |
| repeat | 3 elements | 1,108.8 | 209.0 | 5.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,629.7 | 307.0 | 5.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,000.0 | 1,130.0 | 5.31× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,951.0 | 1,495.7 | 5.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,620.3 | 304.7 | 5.32× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,902.0 | 1,483.0 | 5.33× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,824.5 | 1,468.0 | 5.33× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,947.8 | 1,114.5 | 5.34× faster |
| Arguments: unique equal nan | 512 elements | 13,040.0 | 2,440.0 | 5.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,573.8 | 1,042.2 | 5.35× faster |
| indices | 32 × 32 | 4,532.0 | 847.3 | 5.35× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,899.5 | 1,476.7 | 5.35× faster |
| Output reuse: mean | 512 × 3, float64 | 9,799.2 | 1,831.0 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,100.1 | 1,700.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| integer operator.matmul | 3 elements, int64 | 875.9 | 163.1 | 5.37× faster |
| fabs | 1,024 elements | 2,454.7 | 455.3 | 5.39× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,961.7 | 1,105.5 | 5.39× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,110.8 | 1,503.7 | 5.39× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,385.5 | 1,738.8 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 499.9 | 5.40× faster |
| broadcast to | 3 elements | 2,316.5 | 428.8 | 5.40× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 2,200.0 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,705.5 | 1,054.7 | 5.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 685.7 | 126.7 | 5.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,065.0 | 565.0 | 5.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,370.8 | 1,909.0 | 5.43× faster |
| linspace: dtype=int64 | 512 samples | 7,585.0 | 1,390.0 | 5.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,858.0 | 1,984.7 | 5.47× faster |
| right shift | 1,024 elements | 1,767.7 | 322.4 | 5.48× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,893.0 | 1,620.5 | 5.49× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,365.5 | 613.3 | 5.49× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 19,275.1 | 3,508.6 | 5.49× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 600.0 | 5.50× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,911.5 | 1,438.2 | 5.50× faster |
| Array method: mean | 1,024 elements | 3,197.0 | 579.8 | 5.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,272.0 | 412.0 | 5.51× faster |
| hypot | 1,024 elements | 5,031.2 | 911.2 | 5.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,470.0 | 1,170.0 | 5.53× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 2,350.0 | 5.53× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,896.0 | 1,969.3 | 5.53× faster |
| Output reuse: right shift | 8 × 3, int64 | 713.0 | 128.7 | 5.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,240.6 | 3,829.3 | 5.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,030.5 | 1,988.0 | 5.55× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,684.3 | 3,543.7 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| stack | 3 elements | 2,187.0 | 393.6 | 5.56× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,095,235.8 | 197,086.5 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,255.9 | 3,822.7 | 5.56× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,451.0 | 260.0 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,302.7 | 3,812.1 | 5.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,426.6 | 3,832.4 | 5.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,316.8 | 3,812.1 | 5.59× faster |
| meshgrid | two 3-element vectors | 14,217.2 | 2,540.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,050.0 | 900.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,000.0 | 1,600.0 | 5.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,000.0 | 1,600.0 | 5.63× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,900.0 | 515.0 | 5.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,836.0 | 2,095.2 | 5.65× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 16,265.7 | 2,872.6 | 5.66× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 863.0 | 152.2 | 5.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,091.5 | 1,073.5 | 5.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,014.8 | 1,058.7 | 5.68× faster |
| left shift | 1,024 elements | 1,500.3 | 263.5 | 5.69× faster |
| argmin | 3 elements | 982.2 | 172.5 | 5.69× faster |
| zeros like: dtype=bool | 8 elements | 1,140.0 | 200.0 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 459,405.3 | 80,090.0 | 5.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,800.0 | 2,400.0 | 5.75× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 8,848.3 | 1,536.7 | 5.76× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,166.0 | 1,069.0 | 5.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,811.3 | 660.5 | 5.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,650.0 | 5.77× faster |
| Arguments: index range | 512 × 3, float64 | 28,730.0 | 4,975.0 | 5.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,539.0 | 438.5 | 5.79× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,400.0 | 5.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,225.5 | 1,418.3 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,457.3 | 1,285.5 | 5.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,028.3 | 1,556.2 | 5.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,166.0 | 1,404.5 | 5.81× faster |
| interp | 1,024 elements | 9,388.0 | 1,611.8 | 5.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 519,769.5 | 89,193.5 | 5.83× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 453,071.7 | 77,611.5 | 5.84× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,774.7 | 817.5 | 5.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 652.3 | 111.5 | 5.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,100.1 | 1,550.0 | 5.87× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 2,500.0 | 5.88× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,675.0 | 1,640.0 | 5.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,499.9 | 1,100.0 | 5.91× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,937.5 | 1,004.2 | 5.91× faster |
| 2D vector cross product | pre-existing rows | 448.1 | 75.8 | 5.91× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,995.3 | 1,013.5 | 5.92× faster |
| take | 3 elements | 1,550.5 | 262.0 | 5.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 2,599.9 | 5.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 512,441.0 | 86,403.0 | 5.93× faster |
| argsort | 3 elements, non-monotonic | 1,523.8 | 256.5 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,889.8 | 991.4 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,686.3 | 620.3 | 5.94× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 400,782.2 | 67,423.3 | 5.94× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,805.3 | 1,313.0 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,913.3 | 993.0 | 5.96× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,600.0 | 5.96× faster |
| argmax | 3 elements | 1,043.0 | 174.8 | 5.97× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 188,825.3 | 31,633.0 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,835.9 | 642.6 | 5.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,927.3 | 992.7 | 5.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,136,578.5 | 190,252.0 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,857.8 | 645.3 | 5.98× faster |
| operator.right shift | 1,024 elements | 1,887.7 | 315.6 | 5.98× faster |
| logical and: int64 / int scalar first | 576 elements | 2,123.5 | 354.8 | 5.99× faster |
| sum | 1,024 elements | 1,575.3 | 262.6 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,999.9 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,599.9 | 1,100.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 449.9 | 6.00× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 453,132.7 | 75,507.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,204.7 | 367.2 | 6.00× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 213,679.2 | 35,578.7 | 6.01× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,717.7 | 1,284.7 | 6.01× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,932.0 | 1,320.0 | 6.01× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 11,961.0 | 1,989.8 | 6.01× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,784.2 | 1,294.7 | 6.01× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 32,134.5 | 5,321.0 | 6.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 566,637.5 | 93,818.0 | 6.04× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 452,998.0 | 74,971.2 | 6.04× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 407,620.5 | 67,428.5 | 6.05× faster |
| zeros like: dtype=int | 8 elements | 1,150.0 | 190.0 | 6.05× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 11,169.0 | 1,845.0 | 6.05× faster |
| Output reuse: radians | 512 × 3, float64 | 2,521.5 | 415.5 | 6.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,762.1 | 3,750.0 | 6.07× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,517.6 | 250.0 | 6.07× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 12,237.3 | 2,011.0 | 6.09× faster |
| Output reuse: stack | 8 × 3, float64 | 2,574.7 | 423.0 | 6.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,517.6 | 249.2 | 6.09× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 1,235.5 | 202.8 | 6.09× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,864.3 | 468.3 | 6.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,450.0 | 400.0 | 6.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,284.3 | 72,146.2 | 6.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,212.1 | 850.0 | 6.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 540,334.0 | 88,112.3 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,200.0 | 1,500.0 | 6.13× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,563.5 | 1,232.8 | 6.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,099.7 | 1,313.3 | 6.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,411.3 | 1,362.8 | 6.17× faster |
| logical and: int64 / int scalar | 576 elements | 2,160.8 | 350.0 | 6.17× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,871.0 | 1,274.3 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,222.3 | 359.4 | 6.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,627.0 | 1,395.0 | 6.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,600.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,950.0 | 800.0 | 6.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,515.6 | 244.9 | 6.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,600.0 | 6.19× faster |
| Arguments: randint dtype | 512 Boolean elements | 6,690.0 | 1,080.0 | 6.19× faster |
| zeros like: dtype=bool | 512 elements | 1,240.0 | 200.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,774.8 | 1,413.5 | 6.21× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,196.5 | 353.5 | 6.21× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,800.0 | 6.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,942.0 | 472.0 | 6.23× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,217.3 | 355.3 | 6.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| operator.left shift | 1,024 elements | 1,633.6 | 261.4 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 399.9 | 6.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 2,600.0 | 6.27× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,184.8 | 508.0 | 6.27× faster |
| inner | 3 elements | 1,461.5 | 233.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 1,450.0 | 6.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,518.0 | 241.4 | 6.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 998,549.3 | 158,291.3 | 6.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,155.0 | 500.0 | 6.31× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,057,922.5 | 167,589.5 | 6.31× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| Array method: sum | 3 elements | 601.4 | 95.1 | 6.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,334.0 | 2,104.3 | 6.34× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,920.5 | 934.2 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,007.0 | 316.5 | 6.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,541.4 | 243.0 | 6.34× faster |
| expand dims | 1,024 elements | 1,443.5 | 227.5 | 6.35× faster |
| expand dims | 3 elements | 1,424.5 | 224.5 | 6.35× faster |
| operator.matmul | 3 elements | 955.5 | 150.5 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,900.0 | 1,400.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,400.0 | 6.36× faster |
| linspace: dtype=bool | 512 samples | 6,810.0 | 1,070.0 | 6.36× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,324.6 | 2,721.9 | 6.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,350.2 | 1,152.3 | 6.38× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,765.0 | 11,560.0 | 6.38× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,460.0 | 2,735.0 | 6.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,423.7 | 223.0 | 6.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,415.6 | 1,003.1 | 6.40× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,500.0 | 1,950.0 | 6.41× faster |
| array | 1,024 elements | 34,217.0 | 5,335.6 | 6.41× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,022.0 | 1,405.3 | 6.42× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,515.0 | 11,575.0 | 6.44× faster |
| around | 3 elements | 1,331.3 | 206.8 | 6.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,203.3 | 960.5 | 6.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,605.0 | 1,175.5 | 6.47× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,613.5 | 1,175.7 | 6.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 530,843.7 | 81,924.7 | 6.48× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 531,245.5 | 81,981.5 | 6.48× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 598,482.8 | 92,297.7 | 6.48× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,585.0 | 1,940.0 | 6.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,695.7 | 877.3 | 6.49× faster |
| Output reuse: stack | 512 × 3, float64 | 7,074.0 | 1,088.8 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 603,643.0 | 92,764.8 | 6.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,445.0 | 990.0 | 6.51× faster |
| argwhere | 1,024 elements | 6,940.1 | 1,061.8 | 6.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 607,507.3 | 92,806.0 | 6.55× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,283.7 | 196.0 | 6.55× faster |
| sort | 1,024 elements, non-monotonic, repeated | 25,133.0 | 3,829.5 | 6.56× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,550.0 | 10,140.0 | 6.56× faster |
| zeros like: dtype=float | 512 elements | 1,380.0 | 210.0 | 6.57× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 626,049.5 | 95,047.2 | 6.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,707.0 | 713.7 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,185.0 | 10,315.0 | 6.61× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 464,192.0 | 70,180.2 | 6.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,719.5 | 562.2 | 6.62× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 457,561.7 | 69,127.7 | 6.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 2,900.0 | 6.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,459.0 | 2,032.8 | 6.62× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,837.8 | 1,178.3 | 6.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,779.0 | 1,167.5 | 6.66× faster |
| zeros like: dtype=int | 512 elements | 1,400.0 | 210.0 | 6.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,400.1 | 3,500.0 | 6.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 458,232.7 | 68,527.7 | 6.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 800.0 | 6.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,485.2 | 1,267.8 | 6.69× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 2,850.0 | 6.70× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 458,020.3 | 68,332.2 | 6.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,500.0 | 2,900.0 | 6.72× faster |
| deg2rad | 1,024 elements | 1,940.7 | 288.4 | 6.73× faster |
| random.randint | 1,024 elements | 13,549.7 | 2,012.0 | 6.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,704.5 | 846.0 | 6.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,506.6 | 223.4 | 6.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,899.9 | 2,950.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 686,294.3 | 101,582.0 | 6.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,305.8 | 340.7 | 6.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,489.5 | 219.9 | 6.77× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,655.0 | 49,969.0 | 6.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,400.0 | 3,000.0 | 6.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.4 | 1,025.0 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 600.0 | 6.83× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,993.2 | 49,953.5 | 6.85× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,838.3 | 1,144.5 | 6.85× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,373.5 | 1,075.5 | 6.86× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,315.5 | 49,693.3 | 6.87× faster |
| Array method: mean | 3 elements | 2,711.5 | 394.8 | 6.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.87× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 345,094.8 | 50,170.5 | 6.88× faster |
| integer operator.invert | 1,024 elements, int64 | 1,858.8 | 270.0 | 6.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,414.0 | 640.0 | 6.90× faster |
| ravel multi index | 1,024 elements | 9,080.0 | 1,313.3 | 6.91× faster |
| split | 1,024 elements | 7,067.5 | 1,021.0 | 6.92× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 13,540.8 | 1,956.0 | 6.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,900.5 | 851.0 | 6.93× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 710.2 | 102.3 | 6.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,534.0 | 1,085.8 | 6.94× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 923,517.8 | 133,001.0 | 6.94× faster |
| Output reuse: prod | 512 × 3, float64 | 6,283.5 | 902.0 | 6.97× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 925,104.7 | 132,378.0 | 6.99× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,910.0 | 3,850.0 | 6.99× faster |
| cos | 1,024 elements | 4,034.9 | 576.7 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,799.9 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,799.9 | 400.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,741.5 | 1,818.5 | 7.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 723.4 | 103.1 | 7.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,708.6 | 955.9 | 7.02× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,650.0 | 520.0 | 7.02× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,666.5 | 1,092.0 | 7.02× faster |
| ones | 1,024 elements | 1,198.7 | 170.5 | 7.03× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 725.0 | 103.1 | 7.03× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,789.5 | 396.7 | 7.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,399.9 | 2,899.9 | 7.03× faster |
| indices | 2 × 2 | 2,904.8 | 412.8 | 7.04× faster |
| take | 1,024 elements | 6,538.8 | 926.0 | 7.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 600.0 | 7.07× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,985.0 | 280.0 | 7.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 745.3 | 104.7 | 7.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 725.0 | 101.6 | 7.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 350.0 | 7.14× faster |
| Output reuse: amin | 8 × 3, float64 | 2,088.7 | 292.0 | 7.15× faster |
| Output reuse: amax | 8 × 3, float64 | 2,139.2 | 298.7 | 7.16× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 727.3 | 101.6 | 7.16× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 934,143.5 | 130,180.2 | 7.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,670.0 | 650.0 | 7.18× faster |
| array split | 1,024 elements | 6,483.5 | 902.0 | 7.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,380.0 | 470.0 | 7.19× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 2,471.8 | 343.2 | 7.20× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,085.7 | 1,121.3 | 7.21× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 453,683.7 | 62,875.2 | 7.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,842.0 | 1,085.7 | 7.22× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 946,740.5 | 130,973.8 | 7.23× faster |
| split | 3 elements | 6,136.5 | 847.8 | 7.24× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,899.9 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,859.0 | 1,079.0 | 7.28× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,900.0 | 4,100.0 | 7.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 441,077.5 | 60,441.0 | 7.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,617.0 | 1,727.8 | 7.30× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 2,600.0 | 7.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,325.0 | 455.0 | 7.31× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 461,613.3 | 63,053.5 | 7.32× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,757.2 | 2,152.0 | 7.32× faster |
| ones like | 1,024 elements | 1,592.3 | 216.7 | 7.35× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,850.0 | 2,700.0 | 7.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,310.0 | 450.0 | 7.36× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,192.5 | 841.0 | 7.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,285.0 | 445.0 | 7.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 570.0 | 7.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,879.8 | 1,878.0 | 7.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,700.0 | 230.0 | 7.39× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,662.5 | 59,843.3 | 7.40× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,813.2 | 2,137.2 | 7.40× faster |
| ones like | 3 elements | 1,228.0 | 165.8 | 7.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 349.9 | 7.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 349.9 | 7.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,266.5 | 841.0 | 7.45× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,820.0 | 779.0 | 7.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,664.5 | 883.6 | 7.54× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,706.0 | 1,813.5 | 7.56× faster |
| array split | 3 elements | 5,599.7 | 740.7 | 7.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 28,923.8 | 3,825.0 | 7.56× faster |
| zeros like | 1,024 elements | 1,319.8 | 174.2 | 7.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,097.0 | 1,198.0 | 7.59× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,923.0 | 253.0 | 7.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,553.9 | 1,779.7 | 7.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 801,002.7 | 104,963.0 | 7.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,135.0 | 540.0 | 7.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| Output reuse: std | 512 × 3, float64 | 30,742.5 | 4,009.2 | 7.67× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 346,592.0 | 45,165.0 | 7.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 801,343.0 | 104,343.5 | 7.68× faster |
| Array method: any | 1,024 elements | 3,333.2 | 433.8 | 7.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,311.3 | 299.2 | 7.72× faster |
| round | 3 elements | 1,005.9 | 129.9 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| sin | 1,024 elements | 4,287.0 | 552.1 | 7.76× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 357,386.0 | 45,820.7 | 7.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,589.7 | 1,870.2 | 7.80× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,127,917.2 | 143,746.3 | 7.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,599.9 | 3,000.0 | 7.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 479,590.0 | 60,938.2 | 7.87× faster |
| Arguments: take clip | 512 × 3, float64 | 6,635.0 | 840.0 | 7.90× faster |
| Arguments: interp period | 8 elements | 10,798.2 | 1,366.5 | 7.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,335.9 | 926.2 | 7.92× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,427.0 | 2,820.0 | 7.95× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,765.0 | 850.0 | 7.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,300.0 | 7.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,105.0 | 890.0 | 7.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,399.9 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 19,842.0 | 2,474.0 | 8.02× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 16,784.5 | 2,092.0 | 8.02× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 343,985.0 | 42,816.8 | 8.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,452.0 | 925.8 | 8.05× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 542,469.5 | 67,293.0 | 8.06× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,610.3 | 1,812.2 | 8.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.1 | 3,200.0 | 8.06× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 480,068.2 | 59,527.2 | 8.06× faster |
| radians | 1,024 elements | 2,123.7 | 262.4 | 8.09× faster |
| Output reuse: round | 8 × 3, float64 | 1,004.5 | 124.0 | 8.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 350,015.8 | 43,146.3 | 8.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,960.0 | 610.0 | 8.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 516,357.7 | 63,450.8 | 8.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,251.6 | 889.5 | 8.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,450.0 | 300.0 | 8.17× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 449,990.3 | 55,091.5 | 8.17× faster |
| random.uniform | 3 elements | 2,444.5 | 299.2 | 8.17× faster |
| cumsum | 3 elements | 1,517.7 | 185.5 | 8.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 450,239.0 | 54,890.3 | 8.20× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 451,509.7 | 55,002.8 | 8.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,627.0 | 1,659.8 | 8.21× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 450,625.8 | 54,811.0 | 8.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,115.0 | 3,295.0 | 8.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,430.0 | 780.0 | 8.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 663,000.5 | 80,348.5 | 8.25× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,695.2 | 930.0 | 8.27× faster |
| linspace: endpoint=False | 512 samples | 4,800.0 | 580.0 | 8.28× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 520.0 | 8.31× faster |
| ones | 3 elements | 898.3 | 107.9 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 600.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,125.3 | 255.0 | 8.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,000.0 | 8.37× faster |
| isneginf | 3 elements | 1,407.5 | 167.8 | 8.39× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 315,085.0 | 37,535.0 | 8.39× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 10,758.3 | 1,281.0 | 8.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 600.0 | 8.42× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,975.0 | 590.0 | 8.43× faster |
| clip | 3 elements | 1,931.1 | 228.5 | 8.45× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,108.8 | 249.0 | 8.47× faster |
| Output reuse: var | 512 × 3, float64 | 27,305.5 | 3,221.3 | 8.48× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,840.0 | 570.0 | 8.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,099.9 | 600.0 | 8.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,799.9 | 800.0 | 8.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 32,522.2 | 3,813.5 | 8.53× faster |
| prod | 3 elements | 1,276.3 | 149.5 | 8.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,630.0 | 190.0 | 8.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,124.8 | 944.8 | 8.60× faster |
| hstack | 3 elements | 1,559.4 | 181.3 | 8.60× faster |
| Arguments: std correction | 512 × 3, float64 | 28,280.0 | 3,280.0 | 8.62× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,753.2 | 202.8 | 8.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 979,327.8 | 113,185.2 | 8.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,713.7 | 891.2 | 8.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 600.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 600.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,831.0 | 903.3 | 8.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,545.0 | 3,290.0 | 8.68× faster |
| linspace: dtype=int64 | 8 samples | 5,910.0 | 680.0 | 8.69× faster |
| mean | 1,024 elements | 2,998.3 | 343.5 | 8.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 976,700.8 | 111,460.0 | 8.76× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 759,285.5 | 86,430.0 | 8.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,150.0 | 700.0 | 8.79× faster |
| repeat | 1,024 elements | 6,330.7 | 719.2 | 8.80× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,034.0 | 230.5 | 8.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 700.0 | 8.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 759,609.7 | 85,351.0 | 8.90× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,119,934.5 | 125,779.2 | 8.90× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 832,926.5 | 93,515.5 | 8.91× faster |
| diagflat | 32 elements | 4,514.0 | 506.0 | 8.92× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.7 | 228.5 | 8.93× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 834,125.8 | 93,059.7 | 8.96× faster |
| linspace: retstep=True | 512 samples | 5,480.0 | 610.0 | 8.98× faster |
| tile | 1,024 elements | 3,502.2 | 389.8 | 8.99× faster |
| linspace | 1,024 elements | 6,134.1 | 682.4 | 8.99× faster |
| dot | 3 elements | 688.1 | 76.5 | 8.99× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,120.5 | 235.8 | 8.99× faster |
| Output reuse: prod | 8 × 3, float64 | 1,891.5 | 210.3 | 9.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 968.3 | 107.5 | 9.01× faster |
| 3D vector dot product | pre-existing rows | 674.9 | 74.7 | 9.03× faster |
| interp.periodic | 3 elements | 12,850.0 | 1,417.2 | 9.07× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 932.8 | 102.5 | 9.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,725.0 | 3,590.0 | 9.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 468,398.3 | 51,257.5 | 9.14× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,130,333.3 | 123,465.5 | 9.16× faster |
| 2D vector dot product | pre-existing rows | 678.2 | 73.7 | 9.20× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,128,370.0 | 122,623.0 | 9.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,430.0 | 590.0 | 9.20× faster |
| zeros like | 3 elements | 1,083.3 | 117.5 | 9.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 472,422.5 | 51,195.0 | 9.23× faster |
| unique: return index | 8 elements | 5,445.0 | 590.0 | 9.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,064.5 | 1,411.2 | 9.26× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,760.2 | 49,846.8 | 9.26× faster |
| cumprod | 3 elements | 1,402.7 | 151.3 | 9.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,340.0 | 3,380.0 | 9.27× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,732.7 | 186.8 | 9.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,386.5 | 364.7 | 9.28× faster |
| Arguments: var correction | 512 × 3, float64 | 27,345.0 | 2,930.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,799.9 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 489,862.3 | 52,276.2 | 9.37× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 871.0 | 92.5 | 9.42× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,388.3 | 3,646.3 | 9.43× faster |
| ptp | 3 elements | 2,226.0 | 236.0 | 9.43× faster |
| outer | 3 elements | 2,147.3 | 227.2 | 9.45× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,015.0 | 1,373.5 | 9.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 300.0 | 9.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,780.7 | 395.0 | 9.57× faster |
| Arguments: identity dtype | 512 × 512, int64 | 316,090.0 | 32,945.0 | 9.59× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,702.0 | 177.0 | 9.62× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,835.0 | 2,890.0 | 9.63× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,257.0 | 234.3 | 9.64× faster |
| tan | 1,024 elements | 5,800.0 | 601.5 | 9.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| diagflat | 3 elements | 4,053.0 | 418.2 | 9.69× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 895,434.0 | 92,121.2 | 9.72× faster |
| linspace: dtype=float64 | 512 samples | 5,850.0 | 600.0 | 9.75× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 12,205.0 | 1,250.0 | 9.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 898,043.5 | 91,945.8 | 9.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 500.0 | 9.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,710.0 | 173.8 | 9.84× faster |
| Arguments: unique options | 512 elements | 31,200.0 | 3,170.0 | 9.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,320.0 | 540.0 | 9.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,899.9 | 700.0 | 9.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 700.0 | 9.86× faster |
| squared length | 16,384 values, stepped bool | 8,076.3 | 817.5 | 9.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,322.2 | 234.7 | 9.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 700.0 | 9.93× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,300.8 | 231.0 | 9.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,285.0 | 530.0 | 9.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,750.8 | 275.4 | 9.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,825.0 | 279.7 | 10.10× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 79,250.0 | 7,800.0 | 10.16× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,370.0 | 2,985.0 | 10.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.9 | 500.0 | 10.20× faster |
| amax | 3 elements | 1,229.0 | 119.7 | 10.27× faster |
| amin | 3 elements | 1,245.3 | 121.2 | 10.28× faster |
| arccos | 1,024 elements | 6,230.7 | 604.4 | 10.31× faster |
| any | 3 elements | 2,138.5 | 207.0 | 10.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,984.7 | 192.0 | 10.34× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 439,569.3 | 42,489.0 | 10.35× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 435,319.0 | 41,689.7 | 10.44× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 3,737.0 | 357.5 | 10.45× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 436,174.8 | 41,560.5 | 10.49× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,695.3 | 350.3 | 10.55× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 435,822.8 | 41,248.7 | 10.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,250.0 | 400.0 | 10.62× faster |
| Output reuse: take | 512 × 3, float64 | 5,845.5 | 549.0 | 10.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,190.0 | 5,275.0 | 10.65× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,025.0 | 190.0 | 10.66× faster |
| linspace: dtype=bool | 8 samples | 5,440.0 | 510.0 | 10.67× faster |
| unique: axis=0, return counts | 512 × 2 | 239,380.0 | 22,425.0 | 10.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,825.0 | 5,210.0 | 10.71× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,029,708.5 | 96,098.7 | 10.72× faster |
| nansum | 1,024 elements, finite/NaN | 9,266.5 | 864.2 | 10.72× faster |
| Output reuse: all | 8 × 3, float64 | 2,149.0 | 200.0 | 10.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,390.0 | 500.0 | 10.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,015.0 | 370.0 | 10.85× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,007,195.0 | 92,661.5 | 10.87× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,051,557.7 | 96,562.5 | 10.89× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,456.0 | 96,233.0 | 10.91× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,080.0 | 370.0 | 11.03× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,530.0 | 5,145.0 | 11.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,990.0 | 5,275.0 | 11.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,665.0 | 5,330.0 | 11.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 57,420.0 | 5,125.0 | 11.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,730.5 | 243.0 | 11.24× faster |
| sum | 3 elements | 1,284.5 | 113.7 | 11.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,125.0 | 5,225.0 | 11.32× faster |
| Output reuse: take | 8 × 3, float64 | 1,750.2 | 154.5 | 11.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,100.1 | 2,300.0 | 11.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,480.0 | 570.0 | 11.37× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,150.0 | 2,100.0 | 11.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 400.0 | 11.50× faster |
| 3D vector squared length | pre-existing rows | 742.8 | 64.5 | 11.52× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,200.0 | 2,100.0 | 11.52× faster |
| Output reuse: all | 512 × 3, float64 | 9,494.0 | 822.5 | 11.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,771.7 | 153.3 | 11.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,300.0 | 2,100.0 | 11.57× faster |
| squared length | 3 elements | 759.5 | 65.6 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,800.0 | 1,100.0 | 11.64× faster |
| Output reuse: any | 8 × 3, float64 | 2,242.5 | 192.5 | 11.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,963.7 | 254.3 | 11.66× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,450.0 | 210.0 | 11.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 485,055.5 | 41,449.5 | 11.70× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 496,005.5 | 42,335.2 | 11.72× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 483,319.8 | 41,250.0 | 11.72× faster |
| var | 1,024 elements | 19,699.2 | 1,678.7 | 11.73× faster |
| isposinf | 3 elements | 1,986.8 | 169.3 | 11.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 400.0 | 11.75× faster |
| std | 1,024 elements | 20,664.5 | 1,756.8 | 11.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 461,227.5 | 39,075.5 | 11.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 1,100.0 | 11.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 517,125.2 | 43,718.3 | 11.83× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 241,832.0 | 20,437.5 | 11.83× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 465,364.5 | 39,210.2 | 11.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,050.0 | 4,300.0 | 11.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,836.2 | 406.7 | 11.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 459,851.2 | 38,562.7 | 11.92× faster |
| 2D vector squared length | pre-existing rows | 764.2 | 64.0 | 11.94× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 460,657.5 | 38,544.3 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,150.0 | 1,100.0 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| unique: axis=0, return index | 512 × 2 | 259,380.0 | 21,575.0 | 12.02× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,174.0 | 261.5 | 12.14× faster |
| linspace: endpoint=False | 8 samples | 4,160.0 | 340.0 | 12.24× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,345.0 | 4,925.0 | 12.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,737.9 | 303.9 | 12.30× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,447.0 | 197.8 | 12.37× faster |
| linspace: retstep=True | 8 samples | 4,580.0 | 370.0 | 12.38× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 4,161.8 | 335.5 | 12.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 257,820.0 | 20,715.0 | 12.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 784,288.0 | 62,882.7 | 12.47× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 781,676.2 | 62,613.0 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,800.0 | 1,100.0 | 12.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,850.0 | 1,100.0 | 12.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,115.2 | 246.5 | 12.64× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 804,376.0 | 63,511.7 | 12.66× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 722,832.5 | 56,787.2 | 12.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,504.5 | 271.8 | 12.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,757.8 | 290.2 | 12.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,280.0 | 1,255.0 | 12.97× faster |
| Array method: all | 3 elements | 1,267.2 | 97.5 | 12.99× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,538.7 | 118.3 | 13.01× faster |
| mean | 3 elements | 2,418.5 | 184.5 | 13.11× faster |
| unravel index | 1,024 elements | 22,531.3 | 1,716.0 | 13.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 737,989.7 | 56,175.5 | 13.14× faster |
| tile | 3 elements | 2,797.3 | 212.3 | 13.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,005.9 | 1,212.1 | 13.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,900.0 | 1,050.0 | 13.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,025.0 | 530.0 | 13.25× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 670,177.2 | 50,292.7 | 13.33× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 699,246.8 | 52,473.7 | 13.33× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 670,573.5 | 50,213.5 | 13.35× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,291.8 | 245.5 | 13.41× faster |
| random.seed | seed value | 1,597.5 | 118.7 | 13.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,236.3 | 1,204.7 | 13.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,262.0 | 241.3 | 13.52× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 4,216.7 | 309.5 | 13.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,502.3 | 837.1 | 13.74× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,950.0 | 1,515.0 | 13.83× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,199.9 | 1,600.0 | 13.87× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 50,034.4 | 3,597.3 | 13.91× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,508.2 | 610.7 | 13.93× faster |
| sum | 128 values, packed bool | 2,905.5 | 208.3 | 13.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,235.0 | 1,440.0 | 14.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,385.0 | 1,440.0 | 14.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 350.0 | 14.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,218.3 | 155.3 | 14.29× faster |
| any | 1,024 elements | 3,144.8 | 218.5 | 14.39× faster |
| linalg.norm | 3 elements | 1,256.8 | 86.4 | 14.54× faster |
| linspace: dtype=float64 | 8 samples | 5,110.0 | 350.0 | 14.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,630.0 | 180.0 | 14.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.0 | 400.0 | 14.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,030.0 | 1,640.0 | 14.65× faster |
| 3D vector length (norm) | pre-existing rows | 1,243.9 | 84.7 | 14.69× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,782.7 | 393.0 | 14.71× faster |
| 2D vector distance | pre-existing rows | 1,838.7 | 124.2 | 14.81× faster |
| distance | 3 elements | 1,920.3 | 129.2 | 14.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 400.0 | 14.87× faster |
| 3D vector distance | pre-existing rows | 1,878.4 | 126.3 | 14.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,727.0 | 785.2 | 14.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,562.8 | 236.5 | 15.06× faster |
| 2D vector length (norm) | pre-existing rows | 1,263.0 | 83.5 | 15.12× faster |
| 3D vector squared distance | pre-existing rows | 1,209.6 | 79.4 | 15.23× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,575.0 | 3,910.0 | 15.24× faster |
| all | 3 elements | 2,008.1 | 131.2 | 15.31× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,495.0 | 3,885.0 | 15.31× faster |
| argwhere | 3 elements | 2,202.3 | 143.8 | 15.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,050.0 | 1,500.0 | 15.37× faster |
| roll | 1,024 elements | 7,442.5 | 483.2 | 15.40× faster |
| squared distance | 3 elements | 1,253.0 | 81.2 | 15.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,350.0 | 799.9 | 15.44× faster |
| random.randint | 3 elements | 5,516.0 | 357.0 | 15.45× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,432.3 | 222.0 | 15.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,199.9 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 800.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,400.0 | 799.9 | 15.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,225.0 | 3,815.0 | 15.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,836.5 | 116.3 | 15.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,700.0 | 800.0 | 15.87× faster |
| linalg.det | 3 × 3 | 2,790.1 | 174.8 | 15.96× faster |
| 2D vector squared distance | pre-existing rows | 1,218.4 | 76.2 | 16.00× faster |
| determinant | 3 × 3 | 2,803.1 | 175.0 | 16.02× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,550.0 | 3,780.0 | 16.02× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 449,479.5 | 27,649.3 | 16.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 300.0 | 16.33× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 454,231.7 | 27,752.3 | 16.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 450,487.5 | 27,479.7 | 16.39× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,081.3 | 28,797.0 | 16.43× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,198.0 | 27,392.7 | 16.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 452,096.0 | 27,411.5 | 16.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 448,017.0 | 27,084.0 | 16.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,712.3 | 1,785.5 | 16.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 449,907.0 | 26,752.3 | 16.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.87× faster |
| in-place mod | 1,024 elements | 8,499.9 | 500.0 | 17.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,410.0 | 200.0 | 17.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,053.9 | 926.6 | 17.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,479.7 | 1,063.7 | 17.37× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 316,011.5 | 17,989.5 | 17.57× faster |
| roll | 3 elements | 6,529.5 | 371.0 | 17.60× faster |
| nanmin | 3 elements, finite/NaN | 3,501.5 | 197.3 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,450.0 | 750.0 | 17.93× faster |
| unique: return counts | 8 elements | 9,330.0 | 520.0 | 17.94× faster |
| 3D vector normalization | pre-existing rows | 2,086.8 | 116.0 | 17.98× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,157.8 | 230.9 | 18.01× faster |
| unique | 1,024 elements | 12,858.0 | 709.3 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,600.0 | 750.0 | 18.13× faster |
| 2D vector normalization | pre-existing rows | 2,095.2 | 115.0 | 18.22× faster |
| normalize | 3 elements | 2,275.7 | 124.8 | 18.24× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 7,261.0 | 391.3 | 18.56× faster |
| Output reuse: mean | 8 × 3, float64 | 4,204.8 | 226.0 | 18.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,200.1 | 600.0 | 18.67× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 6,602.9 | 349.6 | 18.89× faster |
| linspace | 3 elements | 4,566.7 | 232.8 | 19.62× faster |
| nanmax | 3 elements, finite/NaN | 3,620.5 | 184.5 | 19.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,366.8 | 220.3 | 19.82× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,000.0 | 599.9 | 20.00× faster |
| coplanar: integer points | 576 elements | 34,702.5 | 1,723.2 | 20.14× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 10,435.7 | 514.8 | 20.27× faster |
| Output reuse: var | 8 × 3, float64 | 10,172.5 | 501.5 | 20.28× faster |
| Output reuse: any | 512 × 3, float64 | 8,870.8 | 429.7 | 20.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.9 | 214.8 | 20.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,660.0 | 705.0 | 20.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,792.7 | 659.5 | 20.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 550.0 | 21.09× faster |
| Output reuse: std | 8 × 3, float64 | 12,241.5 | 570.7 | 21.45× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,150.0 | 3,495.0 | 21.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,655.0 | 3,400.0 | 21.66× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,235.0 | 2,540.0 | 21.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,885.0 | 2,510.0 | 22.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,821.5 | 215.6 | 22.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,200.0 | 500.0 | 22.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,380.0 | 820.0 | 22.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,707.0 | 476.5 | 22.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,930.0 | 3,590.0 | 22.54× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 46,705.2 | 2,043.0 | 22.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,950.0 | 600.0 | 23.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,700.0 | 500.0 | 23.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,930.0 | 2,460.0 | 23.55× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,315.0 | 3,480.0 | 23.65× faster |
| Array protocol: contains | 3 int64 elements | 1,564.2 | 65.9 | 23.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,100.0 | 550.0 | 23.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,300.0 | 550.0 | 24.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,373.2 | 222.0 | 24.20× faster |
| Arguments: unique equal nan | 8 elements | 9,510.3 | 385.8 | 24.65× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,155.0 | 2,250.0 | 25.40× faster |
| nansum | 3 elements, finite/NaN | 4,061.3 | 158.5 | 25.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,225.8 | 435.0 | 25.81× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 8,685.0 | 335.0 | 25.93× faster |
| unique: return counts | 512 elements | 13,365.0 | 500.0 | 26.73× faster |
| Arguments: unique options | 8 elements | 18,007.0 | 657.0 | 27.41× faster |
| isclose | 16 × 16, strided float64, broadcast column | 26,619.0 | 955.5 | 27.86× faster |
| Arguments: var correction | 8 × 3, float64 | 10,719.5 | 381.7 | 28.08× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,609.5 | 160.8 | 28.67× faster |
| allclose | 16 × 16, strided float64, broadcast column | 43,502.2 | 1,442.3 | 30.16× faster |
| isclose | 16 × 16, strided int64, broadcast column | 28,445.7 | 922.8 | 30.83× faster |
| Arguments: std correction | 8 × 3, float64 | 11,266.0 | 354.0 | 31.82× faster |
| unique | 3 elements | 7,400.1 | 217.5 | 34.02× faster |
| sum | 16,384 values, packed bool | 17,475.8 | 513.5 | 34.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,012.0 | 349.5 | 34.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,498.5 | 346.5 | 36.07× faster |
| isclose | 3 elements | 14,299.3 | 374.5 | 38.18× faster |
| std | 3 elements | 17,353.5 | 353.5 | 49.09× faster |
| unique: axis=0, return index | 8 × 2 | 32,615.0 | 630.0 | 51.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,349.0 | 830.7 | 55.79× faster |
| var | 3 elements | 16,286.5 | 289.0 | 56.35× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 162,909.3 | 2,854.5 | 57.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 55,235.0 | 965.0 | 57.24× faster |
| unique: axis=0, return counts | 8 × 2 | 42,845.0 | 690.0 | 62.09× faster |
| allclose | 3 elements | 16,375.8 | 249.5 | 65.63× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 44,121.5 | 374.2 | 117.89× faster |
| cross | 3 elements | 16,271.0 | 125.2 | 129.98× faster |
| 3D vector cross product | pre-existing rows | 16,527.5 | 124.5 | 132.79× faster |
| Array protocol: repr | 3 int64 elements | 20,405.0 | 100.8 | 202.45× faster |
| coplanar | 4 points | 27,658.7 | 81.0 | 341.47× faster |
| coplanar | 1,024 points | 1,650,202.0 | 2,483.5 | 664.47× faster |
| get vector math | Python setting | — | 63.2 | — |
| set vector math | Python setting | — | 55.5 | — |
| vector math | Python setting | — | 1,220.0 | — |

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
