# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-22 01:14 MST on **fluffy**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2887/2905**
Output reuse at or above 2.0× NumPy: **733/854**
Median nvarray vs NumPy: **3.25× faster** · Average nvarray vs NumPy: **4.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 7,779.5 | 33,234.2 | 4.27× slower |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 436.3 | 571.3 | 1.31× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 684.4 | 825.0 | 1.21× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 691.4 | 802.7 | 1.16× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,456.3 | 15,374.6 | 1.14× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 412.3 | 469.8 | 1.14× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,161.4 | 11,977.8 | 1.07× slower |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 6,158.5 | 6,459.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.3 | 68.2 | 1.03× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,920.0 | 4,038.3 | 1.03× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 111.5 | 113.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.8 | 67.7 | 1.01× slower |
| Array method: tolist **NumPy wins** | 3 elements | 130.2 | 131.9 | 1.01× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,020.5 | 7,111.5 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,400.0 | 12,500.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 67.7 | 68.0 | 1.00× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 67.7 | 1.00× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 11,212.1 | 11,222.3 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,150.0 | 1.00× faster |
| sin | 1,024 elements | 3,990.2 | 3,952.4 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,005.5 | 7,926.8 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,850.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,241.9 | 11,030.9 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,782.8 | 6,653.8 | 1.02× faster |
| arange: integer step | 10,000 elements | 3,325.0 | 3,258.8 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 10,331.6 | 10,120.3 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,185.5 | 5,061.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,436.7 | 8,213.8 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,425.0 | 1,387.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 13,900.0 | 1.03× faster |
| sinh | 1,024 elements | 6,812.8 | 6,611.8 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,854.2 | 27,019.2 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,547.8 | 9,254.1 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,778.5 | 7,532.5 | 1.03× faster |
| arccos | 1,024 elements | 4,409.3 | 4,261.7 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,300.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.5 | 11,300.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,123.8 | 3,982.0 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,122.1 | 10,735.6 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,800.0 | 1.04× faster |
| log1p | 1,024 elements | 5,280.8 | 5,086.0 | 1.04× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,083.7 | 27,044.7 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,506.1 | 9,153.5 | 1.04× faster |
| Array method: tobytes | 3 elements | 96.3 | 92.7 | 1.04× faster |
| log10 | 1,024 elements | 5,318.8 | 5,100.3 | 1.04× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,669.8 | 6,395.3 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,819.0 | 7,492.5 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 10,900.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,598.7 | 71,288.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,271.9 | 85,222.8 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,850.5 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 6,223.3 | 5,915.8 | 1.05× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,669.5 | 6,329.5 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,856.5 | 7,447.0 | 1.05× faster |
| nvarray | 1,024 elements | 210.1 | 198.9 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 9,700.0 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 105.0 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,178.3 | 5,804.5 | 1.06× faster |
| arctan | 1,024 elements | 3,660.5 | 3,428.5 | 1.07× faster |
| tan | 1,024 elements | 4,418.9 | 4,131.5 | 1.07× faster |
| cos | 1,024 elements | 4,480.8 | 4,186.4 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 224.9 | 209.1 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 11,900.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 17,157.6 | 15,920.1 | 1.08× faster |
| Array method: transpose | 1,024 elements | 194.3 | 179.7 | 1.08× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,994.0 | 1,845.0 | 1.08× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,983.5 | 1,832.5 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 10,800.5 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,070.0 | 1.09× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 6,145.3 | 5,617.8 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,034.0 | 1,856.0 | 1.10× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,880.5 | 1,714.8 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,513.0 | 5,917.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,908.0 | 65,733.6 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,019.0 | 1,811.0 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,864.0 | 2,559.5 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,021.0 | 1,794.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.0 | 201.5 | 1.13× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,853.0 | 2,530.5 | 1.13× faster |
| pow | 1,024 elements | 6,888.5 | 6,085.9 | 1.13× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,957.1 | 52,282.3 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 122.3 | 1.16× faster |
| power | 1,024 elements | 7,197.9 | 6,184.6 | 1.16× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 417.2 | 357.3 | 1.17× faster |
| Array method: reshape | 1,024 elements | 168.4 | 143.8 | 1.17× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 419.8 | 358.3 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,237.1 | 8,736.1 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,224.5 | 1,044.3 | 1.17× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,177.0 | 1,844.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,850.5 | 1.19× faster |
| Array method: transpose | 3 elements | 207.0 | 171.5 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 401.5 | 328.2 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,100.0 | 1.23× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,586.0 | 4,545.5 | 1.23× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 412.7 | 335.3 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 126.5 | 102.5 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 402.8 | 322.5 | 1.25× faster |
| Array protocol: reversed | 3 int64 elements | 278.1 | 222.5 | 1.25× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,536.5 | 4,421.8 | 1.25× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 372.8 | 297.5 | 1.25× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 406.8 | 323.0 | 1.26× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 304.8 | 241.5 | 1.26× faster |
| log | 1,024 elements | 3,754.5 | 2,974.3 | 1.26× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,133.5 | 1,685.5 | 1.27× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 305.2 | 241.0 | 1.27× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 421.3 | 331.5 | 1.27× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 342.0 | 267.3 | 1.28× faster |
| Array method: reshape | 3 elements | 166.3 | 129.5 | 1.28× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 307.3 | 239.0 | 1.29× faster |
| log2 | 1,024 elements | 4,047.5 | 3,147.5 | 1.29× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,829.5 | 5,309.3 | 1.29× faster |
| Array method: ravel | 1,024 elements | 112.4 | 86.7 | 1.30× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,153.5 | 888.5 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,901.8 | 5,284.3 | 1.31× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 394.3 | 299.7 | 1.32× faster |
| exp | 1,024 elements | 3,200.5 | 2,433.0 | 1.32× faster |
| arange: integer step | 576 elements | 529.3 | 400.3 | 1.32× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 392.3 | 296.5 | 1.32× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 325.8 | 243.8 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 514,672.2 | 384,953.7 | 1.34× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,641.1 | 8,702.5 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,407.0 | 1,049.1 | 1.34× faster |
| zeros | 1,024 elements | 220.6 | 162.9 | 1.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 511,373.9 | 377,535.4 | 1.35× faster |
| Array method: ravel | 3 elements | 117.2 | 86.4 | 1.36× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 7,001.3 | 5,136.3 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,550.5 | 7,000.0 | 1.36× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 311.3 | 226.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,895.0 | 3,516.8 | 1.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 503,074.9 | 360,618.9 | 1.40× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,000.0 | 1.40× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 804.0 | 571.0 | 1.41× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 303.2 | 214.3 | 1.42× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.0 | 203.0 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 506,284.7 | 354,642.8 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 699.9 | 1.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 532.7 | 372.5 | 1.43× faster |
| arange: bool | 1 elements | 201.7 | 140.5 | 1.44× faster |
| nvarray | 3 elements | 129.6 | 89.1 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,845.5 | 4,700.3 | 1.46× faster |
| empty | 1,024 elements | 160.1 | 109.3 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,817.0 | 1,874.8 | 1.50× faster |
| arange: bool | 2 elements | 210.5 | 140.0 | 1.50× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 321.7 | 213.8 | 1.51× faster |
| float64 | scalar 1,024 | 130.5 | 86.2 | 1.51× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 296.5 | 195.5 | 1.52× faster |
| float64 | scalar 3 | 130.5 | 85.8 | 1.52× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 295.7 | 193.5 | 1.53× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,803.0 | 1,831.8 | 1.53× faster |
| arange: integer step float dtype | 576 elements | 486.5 | 317.5 | 1.53× faster |
| zeros | 3 elements | 129.2 | 83.8 | 1.54× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,252.1 | 108,527.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,752.4 | 1,119.5 | 1.57× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,556.7 | 5,465.7 | 1.57× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,924.5 | 106,236.1 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| empty | 3 elements | 131.6 | 83.7 | 1.57× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 167,324.0 | 106,396.1 | 1.57× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 305.0 | 1.57× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,464.5 | 107,184.1 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,250.0 | 1.59× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 284.5 | 179.3 | 1.59× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 314.8 | 197.5 | 1.59× faster |
| sqrt | 1,024 elements | 659.5 | 411.4 | 1.60× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 310.0 | 192.8 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,763.7 | 1,096.1 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,200.0 | 1.61× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 304.8 | 188.3 | 1.62× faster |
| arcsinh | 3 elements | 255.2 | 157.5 | 1.62× faster |
| iterable | 1,024 elements | 113.3 | 69.3 | 1.64× faster |
| iterable | 3 elements | 113.2 | 69.2 | 1.64× faster |
| sinh | 3 elements | 272.0 | 166.0 | 1.64× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.3 | 199.0 | 1.64× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 305.8 | 184.5 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,776.4 | 5,839.3 | 1.67× faster |
| arcsin | 3 elements | 257.5 | 153.8 | 1.67× faster |
| log10 | 3 elements | 245.0 | 146.3 | 1.68× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.2 | 196.0 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 334.2 | 198.8 | 1.68× faster |
| expm1 | 3 elements | 242.7 | 144.3 | 1.68× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,434.4 | 5,603.2 | 1.68× faster |
| sin out **Below 2.0×** | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,921.3 | 1,734.3 | 1.68× faster |
| log1p | 3 elements | 258.8 | 153.5 | 1.69× faster |
| arctan | 3 elements | 240.0 | 142.3 | 1.69× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,105.0 | 1,247.5 | 1.69× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,900.0 | 5,273.1 | 1.69× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,791.3 | 1,653.3 | 1.69× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 241,752.4 | 141,629.6 | 1.71× faster |
| log | 3 elements | 253.5 | 148.0 | 1.71× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 250,491.5 | 145,732.1 | 1.72× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,963.8 | 1,140.8 | 1.72× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,788.1 | 110,064.5 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,654.3 | 3,858.8 | 1.72× faster |
| exp | 3 elements | 240.5 | 139.3 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 249,462.4 | 143,974.6 | 1.73× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 364.3 | 210.0 | 1.73× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 41,204.3 | 23,711.1 | 1.74× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 525.0 | 301.7 | 1.74× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 238,975.9 | 137,201.1 | 1.74× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.5 | 202.8 | 1.74× faster |
| log2 | 3 elements | 241.5 | 138.5 | 1.74× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,087.3 | 1,196.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 345.5 | 197.9 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,175.3 | 1,804.0 | 1.76× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,179.5 | 1,236.8 | 1.76× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,085.7 | 23,289.6 | 1.76× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,038.0 | 3,984.5 | 1.77× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 355.5 | 201.3 | 1.77× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 196,348.6 | 111,004.3 | 1.77× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.0 | 186.7 | 1.77× faster |
| mean: empty rows | 576 elements | 4,567.5 | 2,574.8 | 1.77× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,808.8 | 110,355.0 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,743.4 | 4,918.4 | 1.78× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 362.3 | 203.5 | 1.78× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,999.3 | 3,930.8 | 1.78× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 372.8 | 209.3 | 1.78× faster |
| Array method: copy | 3 elements | 169.1 | 94.8 | 1.78× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 196,233.1 | 109,967.0 | 1.78× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,954.3 | 1,090.8 | 1.79× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 361.3 | 200.7 | 1.80× faster |
| integer multiply | 1,024 elements, int64 | 675.3 | 375.2 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 347.3 | 192.8 | 1.80× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,664.8 | 4,250.5 | 1.80× faster |
| Column-major output: square | 16 × 8, float64, transposed | 326.3 | 180.8 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,602.4 | 885.2 | 1.81× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,729.9 | 1,506.0 | 1.81× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.0 | 201.2 | 1.81× faster |
| Column-major output: add | 16 × 8, float64, transposed | 355.3 | 195.5 | 1.82× faster |
| Array method: copy | 1,024 elements | 340.5 | 187.4 | 1.82× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,781.0 | 2,076.8 | 1.82× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 426.5 | 234.0 | 1.82× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 346.5 | 190.0 | 1.82× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,048.0 | 1,121.0 | 1.83× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 190,826.1 | 104,285.5 | 1.83× faster |
| Column-major output: add | 16 × 8, int64, transposed | 374.5 | 204.5 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.3 | 192.5 | 1.84× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 362.0 | 197.2 | 1.84× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 370.0 | 201.5 | 1.84× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.0 | 180.8 | 1.84× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 343.3 | 186.8 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,796.3 | 2,064.3 | 1.84× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 190,967.6 | 103,741.0 | 1.84× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,812.8 | 2,067.3 | 1.84× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,292.5 | 1,780.5 | 1.85× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,848.0 | 2,080.5 | 1.85× faster |
| Column-major output: less | 16 × 8, float64, transposed | 370.5 | 200.2 | 1.85× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 382.7 | 206.5 | 1.85× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 382.0 | 205.8 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 685.2 | 368.8 | 1.86× faster |
| Arguments: tobytes order | 8 × 3, float64 | 242.0 | 130.0 | 1.86× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,081.0 | 1,117.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 339.0 | 181.8 | 1.87× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,367.5 | 1,804.3 | 1.87× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 359.0 | 192.0 | 1.87× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 353.8 | 189.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.0 | 889.9 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 799.9 | 1.88× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 340.5 | 181.2 | 1.88× faster |
| frombuffer.writable | 3 elements | 201.5 | 107.3 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 311.3 | 165.5 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 202.3 | 107.3 | 1.89× faster |
| concatenate | 1,024 elements | 748.0 | 396.5 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,774.7 | 4,650.8 | 1.89× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 450,746.6 | 238,621.9 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,226.6 | 4,879.7 | 1.89× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,372.3 | 1,780.3 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,845.4 | 4,663.7 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 344.3 | 181.5 | 1.90× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.3 | 177.3 | 1.90× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 658.2 | 345.3 | 1.91× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 506.3 | 265.3 | 1.91× faster |
| isinf | 1,024 elements | 437.3 | 228.5 | 1.91× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,197.0 | 1,669.3 | 1.92× faster |
| Array method: flatten | 3 elements | 184.0 | 96.0 | 1.92× faster |
| arctan2 | 3 elements | 273.5 | 142.7 | 1.92× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 196,542.5 | 102,466.2 | 1.92× faster |
| sin | 3 elements | 222.0 | 115.7 | 1.92× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 420.0 | 218.5 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,325.4 | 4,850.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 128.0 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,834.8 | 5,101.2 | 1.93× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,367.2 | 1,226.2 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 964.1 | 499.2 | 1.93× faster |
| Array method: astype | 3 elements | 219.8 | 113.7 | 1.93× faster |
| sqrt out **Below 2.0×** | 8 elements | 290.0 | 150.0 | 1.93× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 369.0 | 190.7 | 1.93× faster |
| divide | 1,024 elements | 491.9 | 254.2 | 1.94× faster |
| fmax | 1,024 elements | 503.3 | 260.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| concatenate | 3 elements | 403.0 | 207.8 | 1.94× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,231.3 | 3,723.8 | 1.94× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.8 | 203.5 | 1.94× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 454,715.8 | 233,698.1 | 1.95× faster |
| Arguments: empty like shape | 8 × 3, float64 | 314.5 | 161.5 | 1.95× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.3 | 185.0 | 1.95× faster |
| cos | 3 elements | 219.4 | 112.3 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 241.7 | 123.6 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 630.1 | 321.9 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 513.1 | 262.1 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,023.8 | 522.7 | 1.96× faster |
| tan | 3 elements | 217.5 | 111.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,613.3 | 822.7 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.5 | 7,700.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,650.0 | 1.97× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,996.8 | 3,043.8 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 521.5 | 264.0 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 388.8 | 196.8 | 1.98× faster |
| true divide | 1,024 elements | 499.7 | 252.8 | 1.98× faster |
| arange: float stop | 576 elements | 510.3 | 258.0 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 670.7 | 339.1 | 1.98× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 545.7 | 275.8 | 1.98× faster |
| fmin | 1,024 elements | 510.3 | 257.8 | 1.98× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 419.3 | 211.8 | 1.98× faster |
| radians | 3 elements | 215.2 | 108.7 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 684.4 | 345.3 | 1.98× faster |
| bitwise and | 1,024 elements | 497.1 | 250.6 | 1.98× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 391.5 | 197.3 | 1.98× faster |
| rad2deg | 3 elements | 216.9 | 109.3 | 1.99× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 462,451.5 | 232,756.9 | 1.99× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 482,382.8 | 242,753.4 | 1.99× faster |
| degrees | 3 elements | 218.4 | 109.9 | 1.99× faster |
| operator.divmod | 3 elements | 571.3 | 287.2 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,596.9 | 4,823.5 | 1.99× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,283.8 | 1,147.5 | 1.99× faster |
| arange: fractional step | 576 elements | 544.5 | 273.5 | 1.99× faster |
| greater equal | 1,024 elements | 429.7 | 215.7 | 1.99× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,763.3 | 4,396.9 | 1.99× faster |
| isnan | 1,024 elements | 445.0 | 223.2 | 1.99× faster |
| equal | 1,024 elements | 434.9 | 218.0 | 1.99× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 232,952.3 | 116,658.9 | 2.00× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,271.1 | 4,639.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 7,600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 361.0 | 180.3 | 2.00× faster |
| Output reuse: ceil | 512 × 3, float64 | 417.8 | 208.5 | 2.00× faster |
| arange: descending float | 576 elements | 546.0 | 272.5 | 2.00× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,048.4 | 3,016.7 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,638.3 | 816.8 | 2.01× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 391.2 | 195.0 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.3 | 389.1 | 2.01× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 345.0 | 171.8 | 2.01× faster |
| empty like | 3 elements | 211.5 | 105.3 | 2.01× faster |
| Output reuse: divmod | 8 × 3, float64 | 749.3 | 372.8 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 526.3 | 261.8 | 2.01× faster |
| Output reuse: negative | 512 × 3, float64 | 424.3 | 211.0 | 2.01× faster |
| Array method: min | 1,024 elements | 488.1 | 242.6 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 654.3 | 325.0 | 2.01× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 343.0 | 170.2 | 2.01× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,035.2 | 4,480.5 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 804.5 | 398.8 | 2.02× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,985.3 | 983.8 | 2.02× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 362.7 | 179.5 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 794.9 | 393.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 657.8 | 325.0 | 2.02× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 416.5 | 205.5 | 2.03× faster |
| square | 1,024 elements | 421.0 | 207.5 | 2.03× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 347.5 | 171.2 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 753.1 | 371.1 | 2.03× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,220.3 | 1,093.9 | 2.03× faster |
| Output reuse: floor | 512 × 3, float64 | 419.3 | 206.5 | 2.03× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 368.0 | 181.3 | 2.03× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 935.0 | 460.0 | 2.03× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,964.5 | 3,424.8 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 672.2 | 330.5 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 364.3 | 179.0 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,345.3 | 1,151.2 | 2.04× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.7 | 198.0 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 580.9 | 284.4 | 2.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 694.5 | 339.9 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 863.5 | 422.0 | 2.05× faster |
| integer minimum | 1,024 elements, int64 | 491.5 | 240.2 | 2.05× faster |
| Output reuse: rint | 512 × 3, float64 | 418.5 | 204.5 | 2.05× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 350.5 | 171.3 | 2.05× faster |
| add | 1,024 elements | 470.2 | 229.7 | 2.05× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,070.0 | 3,452.8 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 795.3 | 388.3 | 2.05× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,906.3 | 3,368.8 | 2.05× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,263.1 | 6,466.5 | 2.05× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,025.1 | 6,347.0 | 2.05× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 230,674.1 | 112,356.1 | 2.05× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 228,916.6 | 111,443.7 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 945.0 | 460.0 | 2.05× faster |
| deg2rad | 3 elements | 224.0 | 109.0 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 540.1 | 262.8 | 2.06× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 600,067.4 | 291,916.4 | 2.06× faster |
| bitwise or | 1,024 elements | 511.9 | 248.9 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,974.6 | 959.4 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 700.0 | 340.0 | 2.06× faster |
| isinf | 3 elements | 274.5 | 133.2 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 332.3 | 161.3 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 238,345.4 | 115,493.9 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 386.5 | 187.3 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.0 | 946.3 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,073.4 | 1,002.4 | 2.07× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,914.7 | 7,692.8 | 2.07× faster |
| trunc | 1,024 elements | 442.0 | 213.5 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 449.3 | 217.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,350.0 | 2.07× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,823.2 | 7,626.6 | 2.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,564.5 | 754.0 | 2.07× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,477.8 | 7,458.4 | 2.08× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 351.8 | 169.5 | 2.08× faster |
| unravel index | 1,024 elements | 1,827.3 | 879.5 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,080.5 | 1,000.8 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 541.0 | 260.2 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,868.0 | 4,261.4 | 2.08× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,976.3 | 2,871.7 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,093.4 | 1,005.5 | 2.08× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 436.7 | 209.7 | 2.08× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,118.4 | 9,661.1 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 240.0 | 2.08× faster |
| sign | 1,024 elements | 743.9 | 357.0 | 2.08× faster |
| integer remainder | 3 elements, int64 | 241.1 | 115.7 | 2.08× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 503.3 | 241.0 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 422.8 | 202.3 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 680.5 | 325.4 | 2.09× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,055.8 | 983.0 | 2.09× faster |
| isnan | 3 elements | 262.5 | 125.5 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,400.0 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 561.1 | 268.1 | 2.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,700.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 696.9 | 332.8 | 2.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,078.2 | 4,335.2 | 2.09× faster |
| fmin.different | 1,024 elements | 457.8 | 218.5 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 664.1 | 316.4 | 2.10× faster |
| square | 3 elements | 238.7 | 113.7 | 2.10× faster |
| Output reuse: divide | 512 × 3, float64 | 674.5 | 321.3 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 660.2 | 314.1 | 2.10× faster |
| signbit | 3 elements | 261.3 | 124.3 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 540.5 | 257.0 | 2.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,921.1 | 4,235.2 | 2.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 713.7 | 338.7 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 657.8 | 311.7 | 2.11× faster |
| subtract | 1,024 elements | 490.2 | 232.2 | 2.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 8,896.9 | 4,211.4 | 2.11× faster |
| size | 1,024 elements | 197.0 | 93.2 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 944.0 | 446.8 | 2.11× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 330,082.0 | 156,161.4 | 2.11× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 472.5 | 223.5 | 2.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,058.5 | 50,638.9 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,363.7 | 1,117.6 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,004.7 | 947.7 | 2.12× faster |
| operator.xor | 1,024 elements | 522.3 | 246.9 | 2.12× faster |
| ndim | 1,024 elements | 161.5 | 76.2 | 2.12× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,137.8 | 1,009.0 | 2.12× faster |
| ndim | 3 elements | 160.5 | 75.8 | 2.12× faster |
| greater | 1,024 elements | 455.3 | 214.8 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 293.7 | 138.6 | 2.12× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,667.5 | 786.0 | 2.12× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,737.6 | 2,704.3 | 2.12× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,714.8 | 1,749.8 | 2.12× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,404.7 | 50,078.3 | 2.12× faster |
| isfinite | 1,024 elements | 404.3 | 190.3 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.9 | 332.0 | 2.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 9,900.0 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 486.0 | 228.5 | 2.13× faster |
| integer less equal | 1,024 elements, int64 | 453.2 | 213.0 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 553.1 | 259.8 | 2.13× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,023.5 | 2,826.9 | 2.13× faster |
| isscalar | 3 elements | 537.5 | 252.3 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,026.6 | 950.0 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 489.2 | 229.2 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 765.3 | 358.5 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 500.0 | 234.0 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,469.3 | 21,738.4 | 2.14× faster |
| rint | 3 elements | 232.5 | 108.7 | 2.14× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,600.6 | 7,290.8 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 705.5 | 329.7 | 2.14× faster |
| integer mod | 3 elements, int64 | 254.2 | 118.8 | 2.14× faster |
| bitwise xor | 1,024 elements | 538.9 | 251.8 | 2.14× faster |
| integer divmod | 3 elements, int64 | 554.0 | 258.8 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 696.9 | 325.4 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 712.1 | 332.0 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 495.2 | 230.9 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,460.2 | 1,146.5 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 889.8 | 414.5 | 2.15× faster |
| Output reuse: add | 1,024 elements, packed float64 | 423.5 | 197.3 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 638.3 | 297.3 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 532.0 | 247.8 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 502.5 | 234.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 881.3 | 410.3 | 2.15× faster |
| rint | 1,024 elements | 413.0 | 192.3 | 2.15× faster |
| integer greater equal | 1,024 elements, int64 | 446.7 | 207.9 | 2.15× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,941.8 | 2,761.2 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,525.4 | 1,173.4 | 2.15× faster |
| array | 3 elements | 216.9 | 100.8 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 528.5 | 245.5 | 2.15× faster |
| isscalar | 1,024 elements | 536.3 | 249.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| integer less | 1,024 elements, int64 | 451.3 | 209.5 | 2.15× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 573.8 | 265.8 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 707.0 | 327.3 | 2.16× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 660.5 | 305.8 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 665.2 | 307.8 | 2.16× faster |
| less | 1,024 elements | 462.6 | 214.0 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 241.8 | 111.8 | 2.16× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 405.8 | 187.5 | 2.16× faster |
| column stack | 1,024 elements | 1,759.0 | 812.8 | 2.16× faster |
| arccos | 3 elements | 238.4 | 110.1 | 2.16× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,876.0 | 866.5 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,491.0 | 1,150.4 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 457.0 | 211.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| empty like | 1,024 elements | 246.0 | 113.5 | 2.17× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,961.4 | 2,747.4 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 691.8 | 318.8 | 2.17× faster |
| integer negative | 1,024 elements, int64 | 409.2 | 188.5 | 2.17× faster |
| size | 3 elements | 199.8 | 92.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 471.3 | 217.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 680.9 | 313.3 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 9,200.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 511.0 | 235.0 | 2.17× faster |
| bitwise invert | 3 elements | 215.5 | 99.0 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 527.5 | 242.3 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 731.6 | 335.9 | 2.18× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,030.0 | 930.5 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,200.0 | 550.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,373.8 | 1,087.9 | 2.18× faster |
| integer greater | 1,024 elements, int64 | 444.3 | 203.5 | 2.18× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 6,029.6 | 2,755.9 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,059.4 | 940.6 | 2.19× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,928.3 | 880.5 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,959.7 | 4,089.4 | 2.19× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,977.0 | 902.3 | 2.19× faster |
| hypot | 3 elements | 244.2 | 111.3 | 2.19× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,668.8 | 5,774.0 | 2.19× faster |
| isfinite | 3 elements | 282.5 | 128.8 | 2.19× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.5 | 105.0 | 2.20× faster |
| pow | 3 elements | 259.4 | 118.2 | 2.20× faster |
| multiply | 1,024 elements | 484.2 | 220.3 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.3 | 100.6 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| fromiter | 3 elements | 469.3 | 213.0 | 2.20× faster |
| signbit | 1,024 elements | 394.3 | 178.8 | 2.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,904.5 | 1,770.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 469.0 | 212.5 | 2.21× faster |
| minimum | 1,024 elements | 485.0 | 219.4 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 468.8 | 212.0 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 526.3 | 238.0 | 2.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 527.0 | 238.0 | 2.21× faster |
| Output reuse: greater | 512 × 3, float64 | 527.8 | 238.3 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 501.8 | 226.5 | 2.22× faster |
| power | 3 elements | 259.0 | 116.7 | 2.22× faster |
| less equal | 1,024 elements | 456.6 | 205.7 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 677.4 | 305.1 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,965.6 | 885.2 | 2.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 261.3 | 117.5 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,970.7 | 885.9 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 529.5 | 238.0 | 2.22× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,432.5 | 1,989.6 | 2.23× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,113.6 | 4,089.4 | 2.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,927.0 | 1,761.8 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,078.5 | 932.4 | 2.23× faster |
| integer operator.less | 1,024 elements, int64 | 475.0 | 213.0 | 2.23× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,447.3 | 7,808.5 | 2.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,921.3 | 1,754.3 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 595.8 | 266.5 | 2.24× faster |
| fabs | 3 elements | 234.8 | 105.0 | 2.24× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,917.6 | 1,752.1 | 2.24× faster |
| integer not equal | 1,024 elements, int64 | 466.2 | 208.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 730.9 | 326.6 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 702.4 | 313.7 | 2.24× faster |
| right shift | 1,024 elements | 575.6 | 257.0 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 414.5 | 185.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,992.2 | 889.1 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 572.7 | 255.5 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 680.1 | 303.1 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,091.8 | 932.0 | 2.24× faster |
| trunc | 3 elements | 252.0 | 112.2 | 2.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,282.0 | 1,905.3 | 2.25× faster |
| maximum | 3 elements | 258.2 | 114.8 | 2.25× faster |
| in-place left shift | 3 elements | 899.9 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 9,200.0 | 2.25× faster |
| in-place floor divide | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 810.0 | 360.0 | 2.25× faster |
| maximum | 1,024 elements | 495.0 | 220.0 | 2.25× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 253.3 | 112.5 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 744.9 | 330.9 | 2.25× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,591.8 | 6,925.0 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,501.2 | 1,110.2 | 2.25× faster |
| Output reuse: isinf | 512 × 3, float64 | 400.5 | 177.8 | 2.25× faster |
| Arguments: bincount weights | 8 elements | 397.8 | 176.5 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 666.4 | 295.7 | 2.25× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 819.3 | 363.5 | 2.25× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,117.3 | 939.3 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 542.6 | 240.6 | 2.25× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,030.8 | 900.5 | 2.26× faster |
| integer maximum | 3 elements, int64 | 242.7 | 107.6 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 538.8 | 238.5 | 2.26× faster |
| logical and | 3 elements | 251.3 | 111.2 | 2.26× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 241.5 | 106.8 | 2.26× faster |
| integer add | 1,024 elements, int64 | 506.3 | 223.4 | 2.27× faster |
| invert | 3 elements | 214.7 | 94.6 | 2.27× faster |
| integer minimum | 3 elements, int64 | 247.9 | 109.2 | 2.27× faster |
| copysign | 1,024 elements | 730.3 | 321.5 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 676.2 | 297.7 | 2.27× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,417.8 | 1,502.8 | 2.27× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,976.5 | 1,748.3 | 2.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 726.6 | 319.1 | 2.28× faster |
| bitwise not | 3 elements | 225.7 | 99.1 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,025.0 | 889.1 | 2.28× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,290.8 | 1,444.0 | 2.28× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,843.7 | 1,685.1 | 2.28× faster |
| Array protocol: unpickle | 3 int64 elements | 2,492.7 | 1,092.8 | 2.28× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,012.4 | 6,581.3 | 2.28× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.5 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,492.9 | 6,781.8 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 696.1 | 304.7 | 2.28× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| Output reuse: radians | 8 × 3, float64 | 231.5 | 101.3 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 666.4 | 291.4 | 2.29× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,956.5 | 2,604.6 | 2.29× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 791.3 | 2.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 238.5 | 104.3 | 2.29× faster |
| atleast 1d | 1,024 elements | 206.5 | 90.2 | 2.29× faster |
| not equal | 1,024 elements | 467.2 | 204.1 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 219.0 | 95.7 | 2.29× faster |
| integer negative | 3 elements, int64 | 215.7 | 94.2 | 2.29× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,551.5 | 3,296.5 | 2.29× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,515.2 | 3,715.9 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 4,800.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 632.0 | 275.8 | 2.29× faster |
| absolute | 1,024 elements | 429.5 | 187.3 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 738.7 | 321.9 | 2.29× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,469.8 | 1,511.8 | 2.30× faster |
| Output reuse: subtract | 512 × 3, float64 | 594.0 | 258.7 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.2 | 243.0 | 2.30× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 486,128.7 | 211,420.9 | 2.30× faster |
| in-place bitwise or | 1,024 elements | 1,150.0 | 500.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 679.7 | 295.3 | 2.30× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 452,645.0 | 196,656.1 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,040.2 | 886.3 | 2.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 407.5 | 177.0 | 2.30× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,990.5 | 864.5 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 702.0 | 304.7 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 237.3 | 102.8 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 689.5 | 298.4 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,185.2 | 945.3 | 2.31× faster |
| Output reuse: multiply | 512 × 3, float64 | 597.8 | 258.5 | 2.31× faster |
| atleast 1d | 3 elements | 206.5 | 89.2 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 485.0 | 209.5 | 2.32× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,416.0 | 3,200.0 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,296.1 | 989.9 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 699.2 | 300.8 | 2.32× faster |
| column stack | 3 elements | 1,157.8 | 498.0 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 357.8 | 153.9 | 2.32× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 762.3 | 327.8 | 2.33× faster |
| ceil | 1,024 elements | 412.6 | 177.2 | 2.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 674.6 | 289.5 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.7 | 234.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 542.6 | 232.4 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 744.1 | 318.7 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 538.3 | 230.5 | 2.34× faster |
| reshape | 1,024 elements | 513.5 | 219.8 | 2.34× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 9,004.7 | 3,852.6 | 2.34× faster |
| negative | 1,024 elements | 420.8 | 179.8 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 230.5 | 2.34× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 378,228.6 | 161,435.7 | 2.34× faster |
| frombuffer | 3 elements | 239.0 | 102.0 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.0 | 244.5 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 221.3 | 94.4 | 2.34× faster |
| integer abs | 3 elements, int64 | 215.3 | 91.9 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 244.9 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.9 | 317.2 | 2.35× faster |
| Arguments: fromiter count | 8 Python integers | 559.0 | 238.0 | 2.35× faster |
| atleast 2d | 3 elements | 383.3 | 163.0 | 2.35× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 291,723.2 | 123,965.7 | 2.35× faster |
| integer absolute | 3 elements, int64 | 227.0 | 96.4 | 2.35× faster |
| copy | 1,024 elements | 480.5 | 204.0 | 2.36× faster |
| copysign | 3 elements | 259.3 | 110.0 | 2.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,510.0 | 1,065.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,998.0 | 2,120.0 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 628.1 | 266.4 | 2.36× faster |
| fmax | 3 elements | 279.5 | 118.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 364.8 | 154.7 | 2.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,147.7 | 1,334.4 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 545.7 | 231.2 | 2.36× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,886.0 | 3,765.0 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 243.8 | 2.36× faster |
| frombuffer | 1,024 elements | 237.3 | 100.5 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 239.8 | 2.36× faster |
| abs | 1,024 elements | 425.5 | 180.0 | 2.36× faster |
| Array method: astype | 1,024 elements | 516.0 | 218.2 | 2.36× faster |
| floor | 1,024 elements | 437.9 | 185.2 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 370.0 | 2.36× faster |
| minimum | 3 elements | 257.4 | 108.7 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 4,600.0 | 2.37× faster |
| Output reuse: signbit | 512 × 3, float64 | 360.5 | 152.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,300.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 761.7 | 321.1 | 2.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 655.5 | 276.2 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 239.9 | 2.37× faster |
| Array method: max | 1,024 elements | 512.2 | 215.7 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 631.3 | 265.6 | 2.38× faster |
| logical or | 1,024 elements | 791.7 | 333.1 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 602.7 | 253.5 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 546.1 | 229.7 | 2.38× faster |
| integer operator.equal | 1,024 elements, int64 | 507.9 | 213.5 | 2.38× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,077.3 | 2,553.7 | 2.38× faster |
| atleast 2d | 1,024 elements | 386.8 | 162.5 | 2.38× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,042.0 | 4,637.9 | 2.38× faster |
| integer operator.not equal | 3 elements, int64 | 280.1 | 117.6 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 633.2 | 265.6 | 2.38× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 296,529.8 | 124,387.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 225.8 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 232.0 | 2.39× faster |
| add | 3 elements | 244.1 | 102.1 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 767.2 | 320.7 | 2.39× faster |
| fmin | 3 elements | 285.5 | 119.3 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 585.6 | 244.5 | 2.39× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 535.0 | 223.3 | 2.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,390.0 | 580.0 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 381.5 | 159.0 | 2.40× faster |
| left shift | 1,024 elements | 588.9 | 245.4 | 2.40× faster |
| in-place bitwise xor | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 636.7 | 265.2 | 2.40× faster |
| sqrt | 3 elements | 225.2 | 93.7 | 2.40× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,218.1 | 2,585.3 | 2.41× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,492.6 | 2,696.8 | 2.41× faster |
| Output reuse: concatenate | 8 × 3, float64 | 499.3 | 207.3 | 2.41× faster |
| operator.floordiv | 3 elements | 278.3 | 115.5 | 2.41× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 24,098.4 | 9,988.6 | 2.41× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,294.7 | 1,364.6 | 2.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 454.8 | 188.2 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,007.3 | 416.8 | 2.42× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,095.7 | 3,762.5 | 2.42× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 962.5 | 398.0 | 2.42× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,862.0 | 3,663.9 | 2.42× faster |
| result type | 3 elements | 165.8 | 68.5 | 2.42× faster |
| integer operator.negative | 1,024 elements, int64 | 474.8 | 196.1 | 2.42× faster |
| result type | 1,024 elements | 165.8 | 68.5 | 2.42× faster |
| positive | 3 elements | 217.4 | 89.8 | 2.42× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 495.1 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,623.8 | 669.8 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 691.8 | 284.4 | 2.43× faster |
| logical or | 3 elements | 256.1 | 105.3 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 735.2 | 302.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 4,600.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 228.1 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 599.6 | 246.1 | 2.44× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,528.7 | 3,498.7 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 272.9 | 111.9 | 2.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,415.0 | 580.0 | 2.44× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,037.5 | 1,654.0 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| sign | 3 elements | 228.9 | 93.7 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 776.6 | 318.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 224.2 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,350.0 | 2.44× faster |
| integer positive | 3 elements, int64 | 220.8 | 90.2 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,202.0 | 899.2 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 530.1 | 216.4 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 593.4 | 242.2 | 2.45× faster |
| searchsorted | 1,024 elements | 9,222.8 | 3,763.3 | 2.45× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,194.5 | 2,527.5 | 2.45× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,971.3 | 2,435.8 | 2.45× faster |
| logical and | 1,024 elements | 828.8 | 337.9 | 2.45× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,065.0 | 842.0 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 645.7 | 263.3 | 2.45× faster |
| operator.left shift | 1,024 elements | 601.3 | 245.1 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.4 | 223.1 | 2.46× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,714.2 | 1,508.8 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 250.4 | 2.46× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,729.8 | 1,515.0 | 2.46× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,625.9 | 2,691.0 | 2.46× faster |
| unravel index | 3 elements | 533.0 | 216.3 | 2.46× faster |
| absolute | 3 elements | 218.8 | 88.7 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 614.8 | 249.2 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.0 | 232.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 681.3 | 275.8 | 2.47× faster |
| abs | 3 elements | 219.0 | 88.6 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 549.2 | 222.3 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,224.6 | 899.6 | 2.47× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,484.4 | 4,640.6 | 2.47× faster |
| bincount | 3 elements | 263.0 | 106.2 | 2.48× faster |
| round.decimals | 3 elements | 1,668.0 | 673.5 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.4 | 235.2 | 2.48× faster |
| bool | scalar 3 | 193.3 | 78.0 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.4 | 218.4 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 716.8 | 289.1 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 684.0 | 275.8 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.8 | 219.1 | 2.48× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,652.9 | 2,678.9 | 2.48× faster |
| operator.divmod | 1,024 elements | 2,069.6 | 833.4 | 2.48× faster |
| Output reuse: not equal | 512 × 3, float64 | 591.3 | 238.0 | 2.48× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,578.5 | 2,647.2 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 603.9 | 243.0 | 2.49× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,804.0 | 1,932.8 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 649.6 | 261.3 | 2.49× faster |
| nanmax | 1,024 elements, finite/NaN | 1,887.5 | 758.8 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.8 | 247.7 | 2.49× faster |
| bool | scalar 1,024 | 192.5 | 77.3 | 2.49× faster |
| random.rand | 3 elements | 476.0 | 191.0 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 576.6 | 231.3 | 2.49× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,639.6 | 5,870.0 | 2.49× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,923.8 | 3,572.0 | 2.50× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,088.0 | 2,436.5 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,390.6 | 956.6 | 2.50× faster |
| arange | 3 elements | 283.9 | 113.6 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,150.0 | 460.0 | 2.50× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,466.2 | 2,586.3 | 2.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.5 | 500.0 | 2.50× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,272.3 | 1,308.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 637.5 | 254.7 | 2.50× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,151.9 | 4,447.0 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 630.0 | 2.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,060.0 | 1,220.0 | 2.51× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,104.9 | 4,427.0 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 632.0 | 252.0 | 2.51× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,536.1 | 2,602.1 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 218.8 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,524.2 | 1,003.1 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,550.5 | 3,000.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,420.7 | 960.9 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 245.3 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,543.8 | 1,009.8 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 673.4 | 267.2 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 382.0 | 151.6 | 2.52× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 513.3 | 203.5 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,536.0 | 1,005.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,406.7 | 953.9 | 2.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| arange: integer step float dtype | 10,000 elements | 3,700.5 | 1,464.3 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,416.0 | 955.9 | 2.53× faster |
| logical xor | 3 elements | 247.1 | 97.7 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 624.6 | 246.9 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 220.7 | 2.53× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,035.0 | 804.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.6 | 230.5 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.6 | 229.7 | 2.53× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 882.0 | 348.3 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,650.5 | 4,600.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 685.2 | 270.3 | 2.53× faster |
| floor | 3 elements | 217.3 | 85.7 | 2.53× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,528.3 | 2,575.3 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.0 | 950.4 | 2.54× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,815.8 | 1,896.5 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 641.0 | 252.3 | 2.54× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,684.4 | 2,631.3 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 707.0 | 278.1 | 2.54× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,958.6 | 3,524.0 | 2.54× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,520.8 | 5,709.5 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 243.7 | 95.8 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.4 | 255.5 | 2.55× faster |
| diag | 32 elements | 991.5 | 389.3 | 2.55× faster |
| around.decimals | 3 elements | 1,640.3 | 643.8 | 2.55× faster |
| around.decimals | 1,024 elements | 2,333.0 | 915.5 | 2.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,263.3 | 1,280.5 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,550.0 | 2.55× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,615.6 | 2,592.6 | 2.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,888.8 | 3,088.5 | 2.55× faster |
| arange: fractional step | 10,000 elements | 3,699.8 | 1,448.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 245.2 | 95.9 | 2.56× faster |
| nanmin | 1,024 elements, finite/NaN | 1,848.8 | 723.3 | 2.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 763.8 | 298.8 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,256.3 | 880.9 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.9 | 252.3 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 562.9 | 219.5 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 241.4 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 213.0 | 83.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 685.3 | 267.0 | 2.57× faster |
| full | 1,024 elements | 743.0 | 289.5 | 2.57× faster |
| operator.right shift | 1,024 elements | 638.0 | 248.3 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 948.4 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,916.9 | 745.5 | 2.57× faster |
| round.decimals | 1,024 elements | 2,329.0 | 905.8 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.8 | 239.8 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,078.3 | 808.0 | 2.57× faster |
| negative | 3 elements | 230.6 | 89.6 | 2.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 763.8 | 296.5 | 2.58× faster |
| integer operator.add | 1,024 elements, int64 | 539.0 | 209.1 | 2.58× faster |
| logical not | 3 elements | 231.8 | 89.9 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 510.8 | 198.0 | 2.58× faster |
| Output reuse: square | 8 × 3, float64 | 218.0 | 84.5 | 2.58× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,018.7 | 41,858.5 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 415.5 | 161.0 | 2.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,753.8 | 1,066.5 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 685.9 | 265.6 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 541.0 | 209.4 | 2.58× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,941.7 | 3,458.6 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 211.7 | 2.59× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,832.5 | 3,413.0 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 641.0 | 247.7 | 2.59× faster |
| invert | 1,024 elements | 511.1 | 197.4 | 2.59× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,666.6 | 3,347.2 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.2 | 209.4 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,465.3 | 951.6 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,265.2 | 873.8 | 2.59× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,876.2 | 3,421.7 | 2.59× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 105,623.8 | 40,702.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 638.7 | 246.1 | 2.60× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,874.1 | 3,416.4 | 2.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 98,786.4 | 38,031.5 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.5 | 4,100.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 123,588.7 | 47,527.3 | 2.60× faster |
| integer floor divide | 1,024 elements, int64 | 1,302.5 | 500.9 | 2.60× faster |
| Array protocol: pickle | 3 int64 elements | 3,887.5 | 1,494.3 | 2.60× faster |
| divmod | 1,024 elements | 5,492.5 | 2,108.7 | 2.60× faster |
| subtract | 3 elements | 244.4 | 93.8 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 418.3 | 160.5 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.2 | 221.1 | 2.61× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,666.1 | 73,544.3 | 2.61× faster |
| integer abs | 1,024 elements, int64 | 488.4 | 187.4 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 640.2 | 245.3 | 2.61× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,174.0 | 1,216.0 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 636.3 | 243.8 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.4 | 221.1 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.6 | 262.5 | 2.61× faster |
| shape | 1,024 elements | 183.5 | 70.2 | 2.61× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,192.3 | 838.8 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,365.1 | 1,670.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,426.2 | 927.3 | 2.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 448.3 | 171.3 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,414.9 | 922.3 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,351.2 | 896.9 | 2.62× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,574.5 | 1,744.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 914.9 | 348.4 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 662.9 | 252.4 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 249.2 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 385.9 | 146.9 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,300.0 | 2.63× faster |
| ceil | 3 elements | 219.5 | 83.5 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,498.8 | 950.4 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 641.0 | 243.8 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 445.3 | 169.1 | 2.63× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,736.7 | 75,103.2 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 665.6 | 252.7 | 2.63× faster |
| not equal | 3 elements | 248.0 | 94.2 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,600.0 | 2.64× faster |
| integer positive | 1,024 elements, int64 | 481.8 | 182.5 | 2.64× faster |
| diag | 3 elements | 765.0 | 289.3 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.8 | 220.3 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 643.4 | 243.0 | 2.65× faster |
| arange: descending float | 10,000 elements | 3,750.5 | 1,416.0 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.7 | 221.5 | 2.65× faster |
| integer pow | 3 elements, int64 | 253.8 | 95.8 | 2.65× faster |
| integer power | 3 elements, int64 | 253.7 | 95.7 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,319.5 | 875.0 | 2.65× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,670.3 | 42,100.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 678.1 | 255.5 | 2.65× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 124,581.9 | 46,932.3 | 2.65× faster |
| bitwise not | 1,024 elements | 510.3 | 192.1 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 676.6 | 254.7 | 2.66× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,531.6 | 2,458.3 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| operator.floordiv | 1,024 elements | 1,257.9 | 473.1 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,769.9 | 665.6 | 2.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,735.1 | 5,160.1 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 449.2 | 168.7 | 2.66× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,027.5 | 761.3 | 2.66× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 101,866.4 | 38,227.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.8 | 951.2 | 2.66× faster |
| shape | 3 elements | 185.3 | 69.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 3,900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,600.0 | 2.67× faster |
| Output reuse: logical not | 8 × 3, float64 | 226.8 | 85.0 | 2.67× faster |
| integer operator.positive | 1,024 elements, int64 | 514.2 | 192.7 | 2.67× faster |
| multiply | 3 elements | 256.2 | 95.9 | 2.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,810.1 | 5,170.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,364.1 | 884.4 | 2.67× faster |
| bitwise and | 3 elements | 243.2 | 91.0 | 2.67× faster |
| diagonal | 32 × 32 | 502.0 | 187.7 | 2.67× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,666.3 | 3,240.9 | 2.67× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 101,822.5 | 38,062.3 | 2.68× faster |
| 3D vector unary plus | pre-existing rows | 235.5 | 88.0 | 2.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 621.1 | 232.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.5 | 106.2 | 2.68× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,388.9 | 2,384.3 | 2.68× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,037.6 | 70,892.5 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,100.0 | 2.68× faster |
| Array method: max | 3 elements | 360.1 | 134.2 | 2.68× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 380.0 | 2.68× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,306.5 | 3,466.5 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 230.3 | 85.7 | 2.69× faster |
| divide | 3 elements | 238.0 | 88.6 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.5 | 246.5 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 234.5 | 87.2 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.5 | 3,700.0 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.0 | 254.3 | 2.69× faster |
| diagonal | 1 × 3 | 507.3 | 188.5 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 3,900.0 | 2.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,015.2 | 5,205.1 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.4 | 244.1 | 2.69× faster |
| nonzero | 3 elements | 412.8 | 153.3 | 2.69× faster |
| integer operator.absolute | 1,024 elements, int64 | 523.4 | 194.2 | 2.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,560.0 | 950.0 | 2.69× faster |
| bitwise invert | 1,024 elements | 517.4 | 191.8 | 2.70× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,474.2 | 2,400.0 | 2.70× faster |
| transpose | 16 × 64 | 337.3 | 125.0 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 248.1 | 91.9 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,315.5 | 858.0 | 2.70× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| integer less | 3 elements, int64 | 252.4 | 93.4 | 2.70× faster |
| integer add | 3 elements, int64 | 246.1 | 91.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 680.1 | 251.6 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,700.0 | 2.70× faster |
| integer multiply | 3 elements, int64 | 244.1 | 90.3 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 243.0 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,655.9 | 980.5 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 694.5 | 256.3 | 2.71× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,481.4 | 70,603.9 | 2.71× faster |
| integer greater | 3 elements, int64 | 245.0 | 90.3 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 689.1 | 253.9 | 2.71× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,787.1 | 70,667.4 | 2.71× faster |
| integer absolute | 1,024 elements, int64 | 506.9 | 186.8 | 2.71× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,439.0 | 1,634.0 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.8 | 643.8 | 2.72× faster |
| integer equal | 3 elements, int64 | 241.3 | 88.7 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 6,100.0 | 2.72× faster |
| transpose | 1 × 3 | 339.5 | 124.7 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.3 | 243.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 4,000.0 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,595.0 | 2,785.1 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 675.4 | 247.7 | 2.73× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 504.0 | 184.7 | 2.73× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,253.6 | 71,570.7 | 2.73× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,508.0 | 2,750.0 | 2.73× faster |
| Output reuse: invert | 512 × 3, int64 | 526.0 | 192.3 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,387.9 | 872.7 | 2.74× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,664.5 | 1,339.0 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,459.8 | 1,626.3 | 2.74× faster |
| eye | 32 × 32 | 1,065.5 | 388.5 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,371.5 | 864.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,210.0 | 440.0 | 2.75× faster |
| Array method: all | 1,024 elements | 799.5 | 290.7 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,031.5 | 738.5 | 2.75× faster |
| eye | 2 × 2 | 760.5 | 276.0 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.9 | 239.8 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,100.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 383.6 | 139.1 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 453.9 | 164.5 | 2.76× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,243.0 | 1,534.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,050.0 | 4,350.5 | 2.77× faster |
| less equal | 3 elements | 248.1 | 89.5 | 2.77× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,232.3 | 1,885.6 | 2.77× faster |
| integer greater equal | 3 elements, int64 | 247.2 | 89.1 | 2.78× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 99,398.2 | 35,814.0 | 2.78× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,680.8 | 5,645.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: negative | 8 × 3, float64 | 220.3 | 79.3 | 2.78× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 258,052.2 | 92,821.8 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 693.0 | 249.2 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 254.8 | 91.6 | 2.78× faster |
| integer less equal | 3 elements, int64 | 260.7 | 93.7 | 2.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 738.5 | 265.5 | 2.78× faster |
| Output reuse: abs | 8 × 3, float64 | 219.7 | 79.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,494.9 | 896.9 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 595.7 | 214.1 | 2.78× faster |
| arange: float dtype | 576 elements | 483.3 | 173.5 | 2.79× faster |
| less | 3 elements | 249.2 | 89.4 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,415.6 | 866.8 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,386.3 | 856.3 | 2.79× faster |
| Output reuse: rint | 8 × 3, float64 | 212.8 | 76.2 | 2.79× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,084.5 | 746.3 | 2.79× faster |
| outer | 1,024 elements | 6,804.0 | 2,435.3 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.5 | 3,400.0 | 2.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| fmin.different | 3 elements | 247.5 | 88.5 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.0 | 247.7 | 2.80× faster |
| bitwise xor | 3 elements | 241.4 | 86.3 | 2.80× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,155.0 | 1,127.3 | 2.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Array method: min | 3 elements | 358.6 | 128.0 | 2.80× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.3 | 696.5 | 2.80× faster |
| Output reuse: floor | 8 × 3, float64 | 222.3 | 79.3 | 2.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,305.8 | 465.5 | 2.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 781.3 | 278.5 | 2.81× faster |
| integer subtract | 3 elements, int64 | 243.3 | 86.7 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 4,200.0 | 2.81× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,392.0 | 851.0 | 2.81× faster |
| Output reuse: fmin | 8 × 3, float64 | 342.2 | 121.7 | 2.81× faster |
| integer operator.invert | 1,024 elements, int64 | 523.5 | 186.2 | 2.81× faster |
| full like | 1,024 elements | 902.8 | 321.0 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.9 | 235.6 | 2.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 208.6 | 2.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 216.8 | 77.0 | 2.81× faster |
| floor divide | 3 elements | 261.5 | 92.9 | 2.82× faster |
| copy | 3 elements | 304.8 | 108.2 | 2.82× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 193,307.4 | 68,656.1 | 2.82× faster |
| true divide | 3 elements | 249.2 | 88.5 | 2.82× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,720.0 | 92,921.5 | 2.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 6,000.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.5 | 228.9 | 2.82× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,245.3 | 2,918.8 | 2.82× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 745.3 | 263.5 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,306.3 | 1,518.3 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,689.5 | 948.1 | 2.84× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,220.0 | 430.0 | 2.84× faster |
| Output reuse: isnan | 8 × 3, float64 | 221.5 | 78.0 | 2.84× faster |
| Output reuse: isinf | 8 × 3, float64 | 221.5 | 78.0 | 2.84× faster |
| ones | 1,024 elements | 803.8 | 282.9 | 2.84× faster |
| integer not equal | 3 elements, int64 | 253.4 | 89.2 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,559.4 | 900.0 | 2.84× faster |
| left shift | 3 elements | 255.7 | 89.9 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,722.7 | 956.6 | 2.85× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,068.5 | 726.8 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,693.0 | 946.1 | 2.85× faster |
| Array method: prod | 3 elements | 444.8 | 156.3 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.6 | 213.7 | 2.85× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 753.0 | 264.3 | 2.85× faster |
| Output reuse: isfinite | 8 × 3, float64 | 221.7 | 77.8 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 721.8 | 253.0 | 2.85× faster |
| right shift | 3 elements | 241.9 | 84.8 | 2.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,071.5 | 726.0 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.0 | 248.4 | 2.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 657.8 | 230.5 | 2.85× faster |
| logical and: int64 / float scalar | 576 elements | 1,041.3 | 364.5 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 4,300.0 | 2.86× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,321.5 | 1,160.8 | 2.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 220.5 | 77.0 | 2.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 380.0 | 2.87× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,648.2 | 4,406.9 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 704.3 | 245.3 | 2.87× faster |
| equal | 3 elements | 259.0 | 90.2 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,159.8 | 1,445.8 | 2.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.2 | 135.6 | 2.88× faster |
| 2D vector addition | pre-existing rows | 265.4 | 92.2 | 2.88× faster |
| floor divide | 1,024 elements | 4,883.0 | 1,694.2 | 2.88× faster |
| flip | 3 elements | 351.8 | 122.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 4,500.0 | 2.89× faster |
| intp | scalar 1,024 | 221.0 | 76.5 | 2.89× faster |
| 3D vector negation | pre-existing rows | 246.9 | 85.4 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| intp | scalar 3 | 222.0 | 76.8 | 2.89× faster |
| Output reuse: invert | 8 × 3, int64 | 216.5 | 74.7 | 2.90× faster |
| arange | 1,024 elements | 624.7 | 215.7 | 2.90× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,227.1 | 5,939.0 | 2.90× faster |
| Output reuse: copysign | 512 × 3, float64 | 971.3 | 334.8 | 2.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.5 | 92.5 | 2.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,700.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,757.0 | 948.8 | 2.91× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,368.5 | 814.8 | 2.91× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,289.8 | 1,475.5 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,101.0 | 1,410.0 | 2.91× faster |
| greater equal | 3 elements | 260.3 | 89.5 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,164.2 | 68,112.9 | 2.91× faster |
| greater | 3 elements | 260.5 | 89.5 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.5 | 3,450.0 | 2.91× faster |
| count nonzero | 3 elements | 231.8 | 79.5 | 2.92× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,202.8 | 1,098.0 | 2.92× faster |
| int64 | scalar 3 | 223.3 | 76.5 | 2.92× faster |
| mod | 3 elements | 256.4 | 87.8 | 2.92× faster |
| bitwise or | 3 elements | 252.3 | 86.4 | 2.92× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,553.4 | 65,943.1 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,608.3 | 1,578.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.5 | 4,400.0 | 2.92× faster |
| vstack | 1,024 elements | 1,703.5 | 583.3 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,596.0 | 888.0 | 2.92× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,048.0 | 700.3 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,000.0 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,594.3 | 1,570.0 | 2.93× faster |
| int64 | scalar 1,024 | 224.0 | 76.5 | 2.93× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 190,402.6 | 64,991.4 | 2.93× faster |
| 2D vector negation | pre-existing rows | 250.6 | 85.4 | 2.93× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,735.3 | 591.5 | 2.93× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.5 | 3,800.0 | 2.93× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,598.8 | 6,673.4 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| squeeze | 1 × 3 | 242.8 | 82.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 899.9 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,800.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 642.2 | 217.6 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.3 | 207.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 4,350.5 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,300.5 | 4,500.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 550.4 | 185.9 | 2.96× faster |
| sort | 3 elements, non-monotonic | 611.0 | 206.3 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,150.0 | 4,100.0 | 2.96× faster |
| Output reuse: positive | 8 × 3, float64 | 229.8 | 77.5 | 2.96× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,139.5 | 1,059.0 | 2.96× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,336.3 | 1,122.5 | 2.97× faster |
| logical and: int64 / float scalar first | 576 elements | 1,046.8 | 352.0 | 2.97× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,273.8 | 15,557.3 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,682.4 | 900.8 | 2.98× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,654.7 | 37,749.7 | 2.98× faster |
| 3D vector addition | pre-existing rows | 267.7 | 89.7 | 2.98× faster |
| interp.periodic | 1,024 elements | 26,146.0 | 8,759.6 | 2.98× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 710.3 | 2.98× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,859.5 | 6,306.1 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,201.6 | 735.2 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.5 | 4,100.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 717.6 | 239.1 | 3.00× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,156.0 | 1,051.0 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,306.2 | 5,091.5 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,350.0 | 3.01× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 407.8 | 135.3 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 650.0 | 3.02× faster |
| frombuffer.offset | 3 elements | 445.8 | 147.5 | 3.02× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,259.6 | 6,039.8 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 4,200.0 | 3.02× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.4 | 179.7 | 3.02× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,067.5 | 353.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.5 | 4,100.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,000.0 | 3.03× faster |
| frombuffer.offset | 1,024 elements | 445.5 | 147.3 | 3.03× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,766.6 | 4,872.5 | 3.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 223.7 | 73.7 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,936.0 | 637.5 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 420.3 | 138.3 | 3.04× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,076.0 | 354.0 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 637.1 | 209.4 | 3.04× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,156.5 | 1,693.8 | 3.04× faster |
| 3D vector subtraction | pre-existing rows | 269.7 | 88.5 | 3.05× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,804.9 | 37,319.0 | 3.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 693.4 | 227.3 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 973.8 | 318.7 | 3.06× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 408.0 | 133.5 | 3.06× faster |
| flip | 1,024 elements | 373.0 | 122.0 | 3.06× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,445.5 | 472.5 | 3.06× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,189.0 | 36,011.5 | 3.06× faster |
| Arguments: bincount weights | 512 elements | 1,010.0 | 330.0 | 3.06× faster |
| Array protocol: repr | 1,024 int64 elements | 17,481.6 | 5,710.2 | 3.06× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,107.0 | 2,642.3 | 3.07× faster |
| remainder | 3 elements | 269.7 | 87.8 | 3.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,927.0 | 627.5 | 3.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,238.5 | 1,054.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.5 | 3.07× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 400.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,939.5 | 34,376.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,295.3 | 744.5 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 401.8 | 130.3 | 3.08× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,921.0 | 622.8 | 3.08× faster |
| Arguments: interp period | 512 elements | 10,335.0 | 3,350.1 | 3.09× faster |
| reshape | 3 elements | 678.0 | 219.3 | 3.09× faster |
| Array method: any | 3 elements | 759.8 | 245.5 | 3.09× faster |
| fliplr | 3 elements | 294.3 | 95.0 | 3.10× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,121.5 | 1,007.5 | 3.10× faster |
| fliplr | 1,024 elements | 290.0 | 93.5 | 3.10× faster |
| Output reuse: fabs | 8 × 3, float64 | 238.3 | 76.8 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,465.1 | 471.7 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,300.0 | 3.11× faster |
| 3D vector component-wise division | pre-existing rows | 260.0 | 83.6 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 430.8 | 138.2 | 3.12× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,130.0 | 1,003.5 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,864.9 | 918.4 | 3.12× faster |
| normalize | 1,024 elements | 2,004.4 | 642.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 3,900.0 | 3.13× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,272.5 | 1,365.8 | 3.13× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.6 | 89.3 | 3.13× faster |
| integer operator.power | 1,024 elements, int64 | 1,669.5 | 533.1 | 3.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,887.5 | 602.4 | 3.13× faster |
| count nonzero | 1,024 elements | 514.0 | 163.5 | 3.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,216.8 | 1,023.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,821.1 | 578.9 | 3.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,074.0 | 657.8 | 3.15× faster |
| Arguments: fromiter count | 512 Python integers | 7,350.0 | 2,330.0 | 3.15× faster |
| 2D vector subtraction | pre-existing rows | 276.5 | 87.6 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 2,020.1 | 640.0 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| integer operator.less equal | 3 elements, int64 | 293.8 | 93.0 | 3.16× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 632.0 | 200.0 | 3.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,179.5 | 1,005.3 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,689.1 | 848.4 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,063.0 | 648.3 | 3.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,956.7 | 928.9 | 3.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 345.5 | 108.5 | 3.18× faster |
| random.randint | 1,024 elements | 9,213.8 | 2,890.5 | 3.19× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,313.5 | 724.0 | 3.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 412.7 | 129.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,945.7 | 920.3 | 3.20× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,014.3 | 629.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 712.9 | 222.3 | 3.21× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 142,555.8 | 44,410.5 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,622.3 | 814.1 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,205.7 | 1,615.3 | 3.22× faster |
| operator.left shift | 3 elements | 270.0 | 83.8 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,190.2 | 678.9 | 3.23× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,317.1 | 35,414.9 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,809.0 | 869.5 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,161.3 | 668.8 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,873.8 | 578.9 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.5 | 800.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| trace | 32 × 32 | 795.0 | 244.5 | 3.25× faster |
| cumprod | 1,024 elements | 4,478.0 | 1,377.2 | 3.25× faster |
| array equiv | 1,024 elements | 1,353.5 | 415.8 | 3.26× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,064.0 | 633.3 | 3.26× faster |
| integer operator.multiply | 3 elements, int64 | 268.1 | 82.2 | 3.26× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 149,572.9 | 45,862.5 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,850.5 | 2,100.0 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,141.0 | 656.3 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,213.7 | 678.1 | 3.26× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,005.3 | 1,533.3 | 3.26× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.5 | 169.5 | 3.26× faster |
| matmul | 3 elements | 455.7 | 139.6 | 3.27× faster |
| Array method: sum | 1,024 elements | 537.4 | 164.6 | 3.27× faster |
| array equal | 1,024 elements | 1,199.3 | 367.3 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 592.6 | 181.3 | 3.27× faster |
| operator.xor | 3 elements | 266.5 | 81.5 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,716.8 | 830.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.9 | 177.3 | 3.28× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,101.0 | 641.0 | 3.28× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,657.3 | 79,662.5 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.5 | 3.28× faster |
| fromiter | 1,024 elements | 14,527.4 | 4,422.3 | 3.29× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,113.3 | 643.3 | 3.29× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,404.6 | 3,166.3 | 3.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.2 | 210.6 | 3.29× faster |
| operator.right shift | 3 elements | 283.3 | 86.1 | 3.29× faster |
| integer operator.greater | 1,024 elements, int64 | 796.8 | 242.2 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,966.0 | 901.6 | 3.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,123.1 | 948.4 | 3.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,026.6 | 918.8 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.3 | 949.2 | 3.30× faster |
| integer operator.less | 3 elements, int64 | 297.3 | 90.2 | 3.30× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,908.5 | 34,840.0 | 3.30× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,814.8 | 3,575.3 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 4,900.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,377.7 | 718.8 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,863.7 | 865.2 | 3.31× faster |
| vstack | 3 elements | 1,251.3 | 378.0 | 3.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,630.0 | 793.8 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,987.1 | 900.0 | 3.32× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,096.5 | 932.8 | 3.32× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 263,232.8 | 79,256.5 | 3.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 338.0 | 101.8 | 3.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,946.5 | 585.9 | 3.32× faster |
| broadcast arrays | 3 elements | 948.0 | 285.3 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,600.0 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,344.3 | 404.0 | 3.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 557.8 | 167.5 | 3.33× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 600.5 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 859.5 | 258.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 948.5 | 284.5 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,938.3 | 581.3 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.5 | 903.1 | 3.34× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,535.0 | 36,106.5 | 3.34× faster |
| trace | 1 × 3 | 776.5 | 232.5 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,876.2 | 560.9 | 3.34× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,968.0 | 587.3 | 3.35× faster |
| integer operator.subtract | 3 elements, int64 | 280.6 | 83.7 | 3.35× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,869.3 | 3,832.5 | 3.36× faster |
| diff | 1,024 elements | 1,677.5 | 499.3 | 3.36× faster |
| integer operator.add | 3 elements, int64 | 270.8 | 80.6 | 3.36× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 874.0 | 260.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| random.rand | 1,024 elements | 3,900.5 | 1,157.8 | 3.37× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,058.8 | 78,616.0 | 3.37× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,113.8 | 36,203.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,250.0 | 3.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.7 | 85.5 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,744.9 | 516.4 | 3.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 680.0 | 3.38× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,923.8 | 568.8 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 693.0 | 204.7 | 3.39× faster |
| Output reuse: add | 8 × 3, float64 | 363.3 | 107.2 | 3.39× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 277,627.0 | 81,964.5 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,914.9 | 860.6 | 3.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,971.9 | 877.4 | 3.39× faster |
| linspace: dtype=float64 | 512 samples | 3,320.0 | 980.1 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,300.0 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 470.1 | 138.6 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,223.0 | 360.5 | 3.39× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 272,996.3 | 80,448.5 | 3.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.5 | 160.9 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 4,400.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,266.0 | 666.8 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 4,750.0 | 3.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,351.0 | 4,500.0 | 3.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.1 | 159.4 | 3.41× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 278,539.6 | 81,545.2 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,550.3 | 1,331.0 | 3.42× faster |
| vecdot | 3 elements | 443.0 | 129.5 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,379.5 | 987.3 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 701.2 | 204.7 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,343.4 | 975.0 | 3.43× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,840.3 | 1,411.0 | 3.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 544.1 | 158.6 | 3.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,151.8 | 77,180.7 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,776.4 | 516.9 | 3.44× faster |
| random.uniform | 1,024 elements | 4,790.8 | 1,394.0 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 660.0 | 3.44× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,131.8 | 619.0 | 3.44× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,158.3 | 1,495.6 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 821.5 | 238.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| logical xor | 1,024 elements | 924.9 | 267.6 | 3.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 591.4 | 171.1 | 3.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,460.3 | 2,157.3 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 269,592.3 | 77,935.0 | 3.46× faster |
| flatnonzero | 3 elements | 759.8 | 219.3 | 3.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 157.8 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,103.1 | 895.3 | 3.47× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 264,984.1 | 76,402.9 | 3.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 660.0 | 3.47× faster |
| integer pow | 1,024 elements, int64 | 1,596.3 | 459.4 | 3.47× faster |
| identity | 32 × 32 | 1,397.3 | 402.0 | 3.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 586.7 | 168.8 | 3.48× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 968.5 | 278.5 | 3.48× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,684.5 | 1,345.0 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,536.4 | 728.1 | 3.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,300.0 | 3.49× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,566.4 | 734.4 | 3.49× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,942.5 | 555.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,308.6 | 943.8 | 3.51× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,398.8 | 13,510.6 | 3.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 313.0 | 89.2 | 3.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,939.1 | 552.3 | 3.51× faster |
| integer power | 1,024 elements, int64 | 1,608.9 | 458.3 | 3.51× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,728.1 | 3,339.8 | 3.51× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 283,078.3 | 80,510.8 | 3.52× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 769.5 | 218.5 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 550.0 | 3.53× faster |
| Array method: prod | 1,024 elements | 1,695.5 | 480.3 | 3.53× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,738.6 | 3,324.5 | 3.53× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,068.8 | 585.7 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.5 | 1,950.0 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.9 | 143.1 | 3.54× faster |
| argmax | 1,024 elements | 1,051.8 | 296.8 | 3.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,950.0 | 4,500.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,423.0 | 401.3 | 3.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,357.8 | 664.3 | 3.55× faster |
| array equiv | 3 elements | 1,075.3 | 302.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 499.8 | 140.5 | 3.56× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,014.5 | 1,409.8 | 3.56× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,401.2 | 675.0 | 3.56× faster |
| Output reuse: logical not | 512 × 3, float64 | 913.0 | 256.5 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,607.8 | 731.3 | 3.57× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 692.3 | 194.0 | 3.57× faster |
| logical not | 1,024 elements | 717.9 | 201.1 | 3.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 157.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| ix | 3 elements | 1,659.5 | 463.4 | 3.58× faster |
| positive | 1,024 elements | 658.7 | 183.9 | 3.58× faster |
| integer operator.equal | 3 elements, int64 | 328.9 | 91.8 | 3.58× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,540.3 | 3,779.3 | 3.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,423.5 | 675.4 | 3.59× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,227.0 | 897.8 | 3.59× faster |
| diff | 3 elements | 1,399.8 | 389.3 | 3.60× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,435.8 | 677.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 530.0 | 3.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,782.0 | 494.3 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.6 | 146.3 | 3.61× faster |
| ravel multi index | 3 elements | 637.3 | 176.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.3 | 140.2 | 3.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,338.0 | 370.0 | 3.62× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 137,687,525.0 | 38,062,714.8 | 3.62× faster |
| arange: float stop | 10,000 elements | 3,697.5 | 1,021.8 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 605.5 | 167.2 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 799.9 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 5,938.3 | 1,637.8 | 3.63× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,887.7 | 29,741.7 | 3.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,809.3 | 1,323.3 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| ones like | 1,024 elements | 1,073.8 | 295.3 | 3.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 741.8 | 203.5 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.3 | 145.7 | 3.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,048.4 | 561.7 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,489.8 | 32,917.5 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.1 | 134.7 | 3.66× faster |
| mod | 1,024 elements | 5,002.9 | 1,366.4 | 3.66× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,119.6 | 3,035.8 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 632.4 | 172.7 | 3.66× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 850.8 | 232.3 | 3.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.5 | 1,800.0 | 3.67× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,155.1 | 33,564.2 | 3.67× faster |
| array equal | 3 elements | 879.3 | 239.5 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 717.2 | 195.3 | 3.67× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 105,706.9 | 28,775.2 | 3.67× faster |
| squared length | 128 values, packed bool | 194.7 | 53.0 | 3.67× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,871.5 | 1,597.0 | 3.68× faster |
| remainder | 1,024 elements | 5,044.5 | 1,371.7 | 3.68× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,230.8 | 605.8 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,881.0 | 1,323.3 | 3.69× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,414.8 | 13,386.1 | 3.69× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 520.0 | 3.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,929.8 | 1,334.0 | 3.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,126.2 | 575.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: take clip | 8 × 3, float64 | 786.3 | 212.5 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,961.0 | 799.2 | 3.70× faster |
| count nonzero | 16,384 values, packed bool | 801.3 | 216.3 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 616.8 | 166.4 | 3.71× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 11,284.6 | 3,042.3 | 3.71× faster |
| Output reuse: maximum | 8 × 3, float64 | 345.8 | 93.0 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.3 | 137.0 | 3.72× faster |
| Output reuse: divide | 8 × 3, float64 | 363.5 | 97.8 | 3.72× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,944.8 | 1,060.8 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.3 | 134.1 | 3.72× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,574.0 | 691.3 | 3.72× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 189,173.0 | 50,758.3 | 3.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 748.5 | 200.5 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,724.6 | 461.7 | 3.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,543.8 | 948.4 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 616.4 | 164.8 | 3.74× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,013.7 | 538.3 | 3.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,320.0 | 620.0 | 3.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,834.8 | 757.0 | 3.74× faster |
| integer operator.greater | 3 elements, int64 | 339.6 | 90.7 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 528.0 | 140.8 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: subtract | 8 × 3, float64 | 360.3 | 96.0 | 3.75× faster |
| Output reuse: multiply | 8 × 3, float64 | 361.3 | 96.3 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 630.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,085.0 | 1,620.0 | 3.76× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 128,229.1 | 34,119.5 | 3.76× faster |
| identity | 2 × 2 | 1,123.8 | 299.0 | 3.76× faster |
| squared length | 16,384 values, packed bool | 803.0 | 213.5 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 841.8 | 223.7 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 711.7 | 189.1 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,620.8 | 1,226.8 | 3.77× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 125,071.1 | 33,169.7 | 3.77× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,282.9 | 5,909.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 522.1 | 138.4 | 3.77× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,492.5 | 395.5 | 3.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,106.7 | 557.8 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,705.1 | 450.8 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.3 | 110.0 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,534.0 | 669.5 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 615.6 | 162.5 | 3.79× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 950.0 | 3.79× faster |
| Output reuse: minimum | 8 × 3, float64 | 346.0 | 91.3 | 3.79× faster |
| rollaxis | 1 × 3 | 537.8 | 141.8 | 3.79× faster |
| rollaxis | 16 × 64 | 511.3 | 134.8 | 3.79× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,778.3 | 468.3 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,111.0 | 555.5 | 3.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,469.2 | 1,175.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.6 | 136.1 | 3.80× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,050.0 | 3.81× faster |
| Array method: sum | 3 elements | 355.0 | 93.1 | 3.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,305.0 | 1,128.8 | 3.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,043.0 | 535.2 | 3.82× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,768.8 | 1,245.8 | 3.83× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,974.9 | 3,649.0 | 3.83× faster |
| ix | 1,024 elements | 1,753.8 | 457.8 | 3.83× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,268.5 | 1,113.8 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 625.8 | 163.3 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,932.5 | 1,286.3 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 555.2 | 144.6 | 3.84× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 840.0 | 3.85× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,977.5 | 514.3 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 634.0 | 164.8 | 3.85× faster |
| divmod | 3 elements | 585.1 | 151.9 | 3.85× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 853.5 | 221.5 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.1 | 138.1 | 3.85× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,649.9 | 6,134.5 | 3.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 794.8 | 206.0 | 3.86× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 189,051.3 | 48,996.3 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,485.6 | 1,162.5 | 3.86× faster |
| where | 3 elements | 499.0 | 129.3 | 3.86× faster |
| Arguments: searchsorted right | 512 elements | 850.0 | 220.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.5 | 1,900.0 | 3.87× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,299.0 | 1,110.3 | 3.87× faster |
| where | 1,024 elements | 1,088.6 | 281.1 | 3.87× faster |
| Array method: any | 1,024 elements | 916.3 | 236.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,050.0 | 1,300.0 | 3.88× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,320.3 | 597.3 | 3.88× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,933.3 | 3,584.5 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,004.0 | 258.0 | 3.89× faster |
| linalg.norm | 1,024 elements | 1,221.8 | 313.2 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 618.7 | 158.6 | 3.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,644.8 | 1,190.5 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 637.5 | 163.3 | 3.90× faster |
| stack | 1,024 elements | 1,849.1 | 473.6 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,706.7 | 693.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,150.0 | 3.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,700.4 | 434.4 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,038.3 | 2,563.8 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 539.0 | 137.5 | 3.92× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 24,165.1 | 6,149.3 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 539.5 | 137.2 | 3.93× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,114.3 | 536.0 | 3.94× faster |
| squared distance | 1,024 elements | 1,331.6 | 337.3 | 3.95× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,971.5 | 499.2 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,055.0 | 520.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,191.0 | 553.9 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.2 | 109.9 | 3.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.5 | 138.7 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 432.7 | 109.2 | 3.96× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,358.2 | 26,820.7 | 3.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,747.1 | 27,421.9 | 3.97× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 989.0 | 249.0 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 744.5 | 187.1 | 3.98× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,248.3 | 1,318.0 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,051.2 | 514.8 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 691.8 | 173.4 | 3.99× faster |
| full like | 3 elements | 627.3 | 157.3 | 3.99× faster |
| count nonzero | 128 values, packed bool | 195.5 | 49.0 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 695.3 | 174.2 | 3.99× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 490.0 | 122.8 | 3.99× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,334.8 | 584.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.5 | 550.0 | 4.00× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,385.5 | 26,572.7 | 4.00× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,702.3 | 1,173.8 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 436.0 | 108.6 | 4.01× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,479.5 | 866.0 | 4.02× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,324.3 | 1,076.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 543.4 | 135.2 | 4.02× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,238.2 | 5,280.1 | 4.02× faster |
| squared length | 128 values, stepped bool | 224.5 | 55.8 | 4.03× faster |
| interp.unordered | 3 elements | 596.3 | 148.0 | 4.03× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,065.6 | 512.5 | 4.03× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,023.4 | 4,222.8 | 4.03× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,744.6 | 27,191.2 | 4.04× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,436.0 | 850.5 | 4.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,713.3 | 423.4 | 4.05× faster |
| hstack | 1,024 elements | 1,466.8 | 362.1 | 4.05× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,397.8 | 1,084.8 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 445.9 | 110.0 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,435.1 | 1,340.0 | 4.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,696.3 | 1,157.8 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.7 | 111.3 | 4.06× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,783.4 | 26,051.9 | 4.06× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 783.6 | 193.0 | 4.06× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,420.8 | 2,808.3 | 4.07× faster |
| repeat | 1,024 elements | 1,887.8 | 463.8 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 766.8 | 188.3 | 4.07× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,575.1 | 1,860.0 | 4.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,145.1 | 2,980.5 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 426.2 | 104.5 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 193.8 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 775.8 | 189.8 | 4.09× faster |
| integer divide | 3 elements, int64 | 540.0 | 131.9 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.1 | 1,335.0 | 4.10× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,105.5 | 1,489.5 | 4.10× faster |
| broadcast shapes | 3 elements | 907.3 | 220.8 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,563.5 | 623.0 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 736.3 | 178.9 | 4.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 735.9 | 178.1 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,475.8 | 840.8 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 443.3 | 107.1 | 4.14× faster |
| arange: float dtype | 10,000 elements | 3,682.3 | 888.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 723.8 | 174.6 | 4.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 113,279.2 | 27,321.9 | 4.15× faster |
| integer true divide | 3 elements, int64 | 524.9 | 126.4 | 4.15× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,730.8 | 1,137.0 | 4.16× faster |
| interp | 3 elements | 599.8 | 144.0 | 4.16× faster |
| full | 3 elements | 492.3 | 118.0 | 4.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,917.5 | 1,178.8 | 4.17× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,081.9 | 14,632.8 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 766.8 | 183.6 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 864.3 | 206.8 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.0 | 106.2 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,324.3 | 794.5 | 4.18× faster |
| integer operator.greater equal | 3 elements, int64 | 384.0 | 91.7 | 4.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,485.9 | 593.0 | 4.19× faster |
| take | 1,024 elements | 1,676.3 | 399.8 | 4.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.8 | 178.9 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,929.0 | 1,173.3 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 882.3 | 210.0 | 4.20× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 764.1 | 181.3 | 4.22× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,288.1 | 6,231.3 | 4.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,130.8 | 267.5 | 4.23× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 43,721,985.0 | 10,340,563.3 | 4.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,599.3 | 1,086.5 | 4.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.5 | 175.8 | 4.24× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,361.0 | 1,028.8 | 4.24× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,572.0 | 606.0 | 4.24× faster |
| meshgrid | two 32-element vectors | 7,997.1 | 1,883.8 | 4.25× faster |
| matmul | 1,024 elements | 924.5 | 217.6 | 4.25× faster |
| vecdot | 1,024 elements | 904.0 | 212.8 | 4.25× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 200.0 | 4.25× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,502.1 | 24,545.4 | 4.26× faster |
| broadcast shapes | 1,024 elements | 907.5 | 212.8 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 186.7 | 43.8 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,528.9 | 590.2 | 4.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,224.6 | 519.1 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 449.4 | 104.9 | 4.29× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 180.7 | 4.29× faster |
| Output reuse: round | 512 × 3, float64 | 893.5 | 208.0 | 4.30× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,260.0 | 758.5 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 21,416.7 | 4,980.9 | 4.30× faster |
| Output reuse: mean | 512 × 3, float64 | 7,050.8 | 1,636.3 | 4.31× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,356.5 | 1,011.0 | 4.31× faster |
| deg2rad | 1,024 elements | 1,223.1 | 283.5 | 4.31× faster |
| Output reuse: amax | 512 × 3, float64 | 8,976.3 | 2,080.5 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.0 | 42.2 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 452.2 | 104.7 | 4.32× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.8 | 102.5 | 4.32× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,815.0 | 420.0 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 189.1 | 43.8 | 4.32× faster |
| Output reuse: equal | 8 × 3, float64 | 345.8 | 80.0 | 4.32× faster |
| rad2deg | 1,024 elements | 1,282.2 | 296.7 | 4.32× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,648.5 | 1,074.0 | 4.33× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,644.8 | 1,072.5 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,866.8 | 430.5 | 4.34× faster |
| cumsum | 1,024 elements | 4,433.0 | 1,021.8 | 4.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.4 | 516.4 | 4.34× faster |
| Arguments: index range | 512 × 3, float64 | 21,225.1 | 4,890.1 | 4.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,403.5 | 552.3 | 4.35× faster |
| degrees | 1,024 elements | 1,232.3 | 282.9 | 4.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.7 | 580.5 | 4.36× faster |
| Output reuse: greater | 8 × 3, float64 | 349.8 | 80.2 | 4.36× faster |
| Output reuse: greater equal | 8 × 3, float64 | 349.3 | 80.0 | 4.37× faster |
| Output reuse: less | 8 × 3, float64 | 349.8 | 80.0 | 4.37× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,568.3 | 358.5 | 4.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,250.0 | 1,200.0 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,290.3 | 980.0 | 4.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 352.5 | 80.5 | 4.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,261.3 | 516.4 | 4.38× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,388.3 | 773.8 | 4.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,867.5 | 1,339.8 | 4.38× faster |
| operator.matmul | 3 elements | 452.5 | 103.2 | 4.38× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,377.8 | 998.0 | 4.39× faster |
| radians | 1,024 elements | 1,230.9 | 280.5 | 4.39× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,024.0 | 461.3 | 4.39× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 109,479.9 | 24,871.9 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 185.9 | 42.2 | 4.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,319.6 | 752.4 | 4.41× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,262.0 | 739.0 | 4.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 353.5 | 80.0 | 4.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,890.0 | 880.0 | 4.42× faster |
| indices | 32 × 32 | 2,565.3 | 580.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.5 | 106.3 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector addition | existing row, tuple as right operand | 467.8 | 105.6 | 4.43× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 110,307.1 | 24,878.4 | 4.43× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,311.5 | 746.8 | 4.43× faster |
| repeat | 3 elements | 639.5 | 144.0 | 4.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 930.8 | 209.3 | 4.45× faster |
| array | 1,024 elements | 18,560.1 | 4,172.1 | 4.45× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 379.8 | 85.3 | 4.45× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 305.3 | 68.5 | 4.46× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,968.5 | 440.3 | 4.47× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,567.2 | 6,158.5 | 4.48× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 189.1 | 42.2 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.3 | 105.8 | 4.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,840.0 | 410.0 | 4.49× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 381.5 | 85.0 | 4.49× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,306.5 | 736.3 | 4.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,106.7 | 691.4 | 4.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,723.0 | 1,050.3 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,983.6 | 883.2 | 4.51× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,421.9 | 535.9 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,868.8 | 2,622.7 | 4.53× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,268.8 | 28,781.9 | 4.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,670.1 | 1,030.0 | 4.53× faster |
| linspace: endpoint=False | 512 samples | 3,005.0 | 660.0 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 862.5 | 189.1 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 332.7 | 72.9 | 4.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,325.4 | 509.4 | 4.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,713.8 | 1,032.5 | 4.57× faster |
| ptp | 1,024 elements | 1,684.5 | 368.8 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,608.5 | 1,007.3 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 542.4 | 118.5 | 4.58× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,946.5 | 1,079.5 | 4.58× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,440.5 | 28,227.9 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 867.2 | 189.1 | 4.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 470.0 | 4.60× faster |
| all | 1,024 elements | 1,384.2 | 300.9 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,435.3 | 746.5 | 4.60× faster |
| integer true divide | 1,024 elements, int64 | 1,317.5 | 286.1 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,436.0 | 2,481.7 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,881.3 | 625.0 | 4.61× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 490.0 | 4.61× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,382.0 | 733.3 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,891.8 | 626.6 | 4.62× faster |
| around | 1,024 elements | 1,005.3 | 217.5 | 4.62× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,940.0 | 419.5 | 4.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,424.1 | 307.9 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.63× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,304.0 | 713.5 | 4.63× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,346.0 | 1,153.3 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 185.0 | 4.65× faster |
| hypot | 1,024 elements | 4,470.1 | 960.0 | 4.66× faster |
| integer divide | 1,024 elements, int64 | 1,326.7 | 284.9 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,639.1 | 2,494.5 | 4.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,200.0 | 4.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,500.0 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,984.3 | 851.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,404.0 | 299.3 | 4.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 480.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.3 | 800.8 | 4.72× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,378.0 | 715.3 | 4.72× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,679.7 | 5,859.0 | 4.72× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,828.9 | 22,606.9 | 4.73× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.0 | 658.5 | 4.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 1,500.0 | 4.73× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,255.1 | 5,535.1 | 4.74× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,990.0 | 630.0 | 4.75× faster |
| unique: return index | 512 elements | 8,640.0 | 1,820.0 | 4.75× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,408.3 | 28,101.2 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: index range | 8 × 3, float64 | 1,409.3 | 296.5 | 4.75× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,532.0 | 742.5 | 4.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,472.7 | 519.5 | 4.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.3 | 801.2 | 4.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,701.0 | 357.0 | 4.76× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,126.8 | 655.8 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,690.2 | 63,261.2 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 1,050.1 | 220.0 | 4.77× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,302.0 | 901.3 | 4.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,420.1 | 6,150.0 | 4.78× faster |
| distance | 1,024 elements | 1,839.2 | 383.8 | 4.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,389.5 | 707.0 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,500.8 | 521.1 | 4.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 195.3 | 40.6 | 4.81× faster |
| Output reuse: radians | 512 × 3, float64 | 1,696.5 | 352.2 | 4.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,291.8 | 475.8 | 4.82× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,934.4 | 2,475.0 | 4.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,292.0 | 682.3 | 4.83× faster |
| Output reuse: prod | 512 × 3, float64 | 4,264.8 | 883.3 | 4.83× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,399.0 | 911.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,370.2 | 5,875.0 | 4.83× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,327.8 | 687.8 | 4.84× faster |
| round | 1,024 elements | 887.4 | 183.2 | 4.84× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 107,338.9 | 22,130.4 | 4.85× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,496.7 | 62,147.7 | 4.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 747.3 | 153.9 | 4.86× faster |
| argwhere | 1,024 elements | 3,563.0 | 733.8 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,040.3 | 1,037.5 | 4.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 440.0 | 4.86× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,390.4 | 22,278.1 | 4.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 363.8 | 74.7 | 4.87× faster |
| 3D vector dot product | pre-existing rows | 376.3 | 77.2 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 217,711.2 | 44,631.0 | 4.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 704.7 | 4.88× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,280.0 | 672.3 | 4.88× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 54,351.1 | 11,131.8 | 4.88× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,437.9 | 22,189.4 | 4.89× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,040.0 | 1,030.0 | 4.89× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,607.0 | 23,212.4 | 4.89× faster |
| zeros like: dtype=bool | 512 elements | 930.0 | 190.0 | 4.89× faster |
| 2D vector dot product | pre-existing rows | 376.4 | 76.9 | 4.90× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 690.5 | 141.0 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 753.9 | 153.9 | 4.90× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,912.5 | 9,777.8 | 4.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,880.1 | 5,890.0 | 4.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,591.3 | 324.5 | 4.90× faster |
| clip | 1,024 elements | 1,750.7 | 356.8 | 4.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,351.6 | 682.8 | 4.91× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,348.5 | 681.3 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,253.5 | 660.5 | 4.93× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,794.5 | 364.3 | 4.93× faster |
| zeros like: dtype=float | 512 elements | 1,035.0 | 210.0 | 4.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,328.3 | 675.0 | 4.93× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,702.3 | 344.8 | 4.94× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,173.8 | 642.3 | 4.94× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,132.8 | 26,911.7 | 4.95× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,220.3 | 650.8 | 4.95× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,216.6 | 2,664.3 | 4.96× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,697.5 | 341.8 | 4.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,506.8 | 705.8 | 4.97× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,765.0 | 354.8 | 4.98× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,156.9 | 5,056.2 | 4.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,150.3 | 633.0 | 4.98× faster |
| Output reuse: argmax | 8 × 3, float64 | 692.8 | 139.0 | 4.98× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,293.0 | 660.5 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,624.0 | 725.5 | 5.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,516.8 | 703.8 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,852.8 | 770.7 | 5.00× faster |
| inner | 3 elements | 472.5 | 94.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| Arguments: searchsorted right | 8 elements | 819.3 | 163.5 | 5.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.3 | 452.8 | 5.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,705.0 | 340.0 | 5.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,144.0 | 60,044.1 | 5.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,199.3 | 637.8 | 5.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,474.6 | 692.6 | 5.02× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 425.3 | 84.8 | 5.02× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 168,873.1 | 33,611.0 | 5.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,510.0 | 698.5 | 5.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,648.5 | 725.0 | 5.03× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,196.3 | 22,890.2 | 5.03× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 776.8 | 154.3 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,922.7 | 778.5 | 5.04× faster |
| broadcast to | 1,024 elements | 1,630.8 | 323.5 | 5.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,656.7 | 725.0 | 5.04× faster |
| Output reuse: argmin | 8 × 3, float64 | 740.0 | 146.5 | 5.05× faster |
| stack | 3 elements | 1,315.9 | 260.1 | 5.06× faster |
| dot | 1,024 elements | 833.2 | 164.6 | 5.06× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 113,171.2 | 22,358.6 | 5.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 450.0 | 5.07× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,870.0 | 22,473.6 | 5.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,045.7 | 993.8 | 5.08× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,860.4 | 6,469.8 | 5.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,507.8 | 493.0 | 5.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 543.3 | 106.8 | 5.09× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,626.5 | 38,007.5 | 5.09× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 102,522.4 | 20,120.9 | 5.10× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,469.6 | 1,857.8 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,315.6 | 257.8 | 5.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,377.8 | 1,053.5 | 5.10× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,263.3 | 1,222.8 | 5.12× faster |
| interp | 1,024 elements | 3,540.0 | 690.5 | 5.13× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,524.5 | 22,121.1 | 5.13× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,438.0 | 669.3 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| inner | 1,024 elements | 919.5 | 178.8 | 5.14× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 431.0 | 83.8 | 5.15× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 428.5 | 83.3 | 5.15× faster |
| moveaxis | 16 × 64 | 2,179.8 | 423.0 | 5.15× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 242,009.6 | 46,939.6 | 5.16× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,459.4 | 19,479.4 | 5.16× faster |
| broadcast to | 3 elements | 1,687.3 | 327.0 | 5.16× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,210.5 | 58,457.1 | 5.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,921.3 | 1,145.0 | 5.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,960.5 | 958.8 | 5.17× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,839.5 | 21,754.1 | 5.19× faster |
| bincount | 1,024 elements | 1,263.8 | 243.5 | 5.19× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,832.5 | 1,122.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 350.0 | 5.20× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,914.3 | 560.3 | 5.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,068.8 | 589.8 | 5.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,003.0 | 37,280.2 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 60.9 | 5.21× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 116,501.3 | 22,379.4 | 5.21× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,206.3 | 614.8 | 5.22× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 370.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,150.0 | 5.22× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 318.0 | 60.9 | 5.22× faster |
| moveaxis | 1 × 3 | 2,207.5 | 423.0 | 5.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,905.0 | 365.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,962.1 | 566.4 | 5.23× faster |
| nonzero | 1,024 elements | 2,315.8 | 442.8 | 5.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,737.1 | 523.1 | 5.23× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,165.5 | 604.8 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 360.0 | 5.24× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,178.0 | 605.5 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,109.8 | 592.2 | 5.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,316.0 | 821.5 | 5.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,480.1 | 471.1 | 5.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,321.3 | 819.0 | 5.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.1 | 360.0 | 5.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 423.8 | 80.3 | 5.28× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,149.8 | 596.3 | 5.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 210.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 743.4 | 140.6 | 5.29× faster |
| prod | 1,024 elements | 2,275.0 | 429.0 | 5.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,339.1 | 252.0 | 5.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,976.8 | 934.3 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 309,826.8 | 58,082.6 | 5.33× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,535.5 | 1,224.8 | 5.34× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,416.8 | 452.4 | 5.34× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,200.8 | 598.5 | 5.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,667.8 | 870.5 | 5.36× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,236.4 | 52,749.8 | 5.37× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,883.8 | 350.8 | 5.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,674.0 | 870.3 | 5.37× faster |
| Array method: mean | 1,024 elements | 1,631.3 | 303.5 | 5.37× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,098.8 | 576.5 | 5.38× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,065.0 | 570.0 | 5.38× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,424.5 | 636.3 | 5.38× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,672.0 | 1,052.3 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,312.1 | 243.0 | 5.40× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,206.5 | 2,259.0 | 5.40× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,118.3 | 761.0 | 5.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,748.3 | 1,246.8 | 5.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,797.0 | 1,069.5 | 5.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 312,338.3 | 57,610.1 | 5.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.1 | 410.0 | 5.43× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,669.3 | 56,645.4 | 5.43× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,385.5 | 623.0 | 5.43× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,291.0 | 55,425.1 | 5.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 306,525.0 | 56,377.2 | 5.44× faster |
| Output reuse: left shift | 8 × 3, int64 | 427.0 | 78.5 | 5.44× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,844.8 | 1,074.5 | 5.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,951.2 | 54,890.1 | 5.45× faster |
| 3D vector squared length | pre-existing rows | 386.3 | 70.9 | 5.45× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,270.0 | 1,332.3 | 5.46× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,776.3 | 1,241.5 | 5.46× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,047.3 | 374.8 | 5.46× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,833.3 | 1,250.5 | 5.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,121.1 | 571.1 | 5.47× faster |
| squared length | 1,024 elements | 854.5 | 156.3 | 5.47× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,484.3 | 1,185.5 | 5.47× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,581.0 | 289.0 | 5.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,850.6 | 55,155.4 | 5.47× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,449.0 | 1,177.3 | 5.48× faster |
| dot | 3 elements | 406.9 | 74.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,765.2 | 55,187.1 | 5.50× faster |
| split | 1,024 elements | 5,200.0 | 943.8 | 5.51× faster |
| array split | 1,024 elements | 4,478.3 | 812.8 | 5.51× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,463.5 | 54,627.4 | 5.52× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,698.9 | 51,019.3 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,385.6 | 250.8 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,524.2 | 275.8 | 5.53× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 219,624.2 | 39,726.2 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 390.6 | 70.5 | 5.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 874.6 | 157.8 | 5.54× faster |
| operator.matmul | 1,024 elements | 1,045.3 | 188.5 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,796.5 | 684.5 | 5.55× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,501.2 | 55,357.9 | 5.55× faster |
| flatnonzero | 1,024 elements | 2,700.3 | 486.0 | 5.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 410.0 | 5.56× faster |
| diagflat | 32 elements | 2,592.3 | 465.8 | 5.57× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,279.5 | 1,846.9 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,896.0 | 340.0 | 5.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 310,886.8 | 55,723.7 | 5.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,711.7 | 484.4 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,433.2 | 255.9 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,685.0 | 300.5 | 5.61× faster |
| linalg.det | 32 × 32 | 6,779.2 | 1,208.3 | 5.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,455.9 | 259.0 | 5.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,425.0 | 430.0 | 5.64× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,127.8 | 554.3 | 5.64× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,343.0 | 590.8 | 5.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,771.0 | 665.5 | 5.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1,470.1 | 258.8 | 5.68× faster |
| isneginf | 1,024 elements | 1,196.8 | 210.5 | 5.69× faster |
| array split | 3 elements | 4,030.5 | 708.8 | 5.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,041.1 | 1,589.1 | 5.69× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,716.7 | 6,276.5 | 5.69× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,754.0 | 1,185.8 | 5.70× faster |
| determinant | 32 × 32 | 6,935.1 | 1,214.4 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,641.0 | 461.7 | 5.72× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,649.3 | 53,255.6 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 921.5 | 160.9 | 5.73× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,176.6 | 1,772.5 | 5.74× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,721.3 | 1,169.3 | 5.75× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,166.8 | 550.8 | 5.75× faster |
| split | 3 elements | 4,573.0 | 793.8 | 5.76× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 342.2 | 59.4 | 5.76× faster |
| amin | 1,024 elements | 1,091.1 | 189.3 | 5.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,637.1 | 455.5 | 5.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,726.3 | 298.0 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,410.6 | 243.4 | 5.80× faster |
| isclose | 1,024 elements | 10,432.6 | 1,799.5 | 5.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,320.0 | 400.0 | 5.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 750.0 | 5.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 344.5 | 59.4 | 5.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,517.5 | 1,121.3 | 5.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,518.8 | 432.8 | 5.82× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,141.8 | 538.5 | 5.83× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,260.0 | 730.0 | 5.84× faster |
| around | 3 elements | 748.8 | 128.3 | 5.84× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,970.0 | 680.0 | 5.84× faster |
| meshgrid | two 3-element vectors | 7,282.1 | 1,246.8 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 346.9 | 59.4 | 5.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,133.0 | 534.5 | 5.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 952.7 | 162.5 | 5.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 905.1 | 153.9 | 5.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,300.0 | 561.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 949.6 | 160.9 | 5.90× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,572.5 | 941.3 | 5.92× faster |
| take | 3 elements | 686.8 | 116.0 | 5.92× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,118.5 | 525.3 | 5.94× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,748.5 | 294.5 | 5.94× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,477.3 | 921.8 | 5.94× faster |
| squared length | 3 elements | 439.0 | 73.9 | 5.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,668.8 | 784.5 | 5.95× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,426.5 | 573.8 | 5.97× faster |
| coplanar: integer points | 10,000 elements | 77,949.7 | 13,039.8 | 5.98× faster |
| Array method: mean | 3 elements | 1,384.0 | 231.5 | 5.98× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,230.0 | 540.0 | 5.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,244.3 | 542.3 | 5.98× faster |
| random.uniform | 3 elements | 1,156.3 | 193.3 | 5.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,492.6 | 416.4 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,221.3 | 203.4 | 6.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,919.5 | 486.2 | 6.00× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,970.4 | 46,530.8 | 6.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,218.0 | 534.8 | 6.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,562.8 | 46,278.8 | 6.02× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,476.3 | 575.0 | 6.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,790.5 | 625.3 | 6.06× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,247.3 | 1,030.3 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,318.4 | 217.2 | 6.07× faster |
| argmin | 1,024 elements | 1,047.0 | 172.3 | 6.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,237.3 | 532.0 | 6.09× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,132.8 | 1,169.8 | 6.10× faster |
| amax | 1,024 elements | 1,063.3 | 173.9 | 6.11× faster |
| Output reuse: take | 512 × 3, float64 | 2,155.5 | 352.5 | 6.11× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,258.1 | 46,301.3 | 6.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,170.1 | 2,970.1 | 6.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,437.5 | 560.8 | 6.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,626.5 | 591.5 | 6.13× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 277,732.6 | 45,263.5 | 6.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,375.1 | 2,500.0 | 6.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,165.8 | 675.5 | 6.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,557.0 | 738.5 | 6.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,501.5 | 566.8 | 6.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,171.5 | 673.5 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,609.5 | 420.5 | 6.21× faster |
| zeros like | 1,024 elements | 939.5 | 151.3 | 6.21× faster |
| hstack | 3 elements | 963.4 | 155.2 | 6.21× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,765.2 | 45,025.3 | 6.21× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,311.2 | 45,185.8 | 6.23× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,877.8 | 622.3 | 6.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,770.3 | 44,565.5 | 6.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,765.8 | 602.5 | 6.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 928.1 | 148.4 | 6.25× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,891.4 | 3,980.8 | 6.25× faster |
| expand dims | 1,024 elements | 1,202.5 | 192.3 | 6.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,584.8 | 732.8 | 6.26× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,385.0 | 1,180.0 | 6.26× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 352.3 | 56.3 | 6.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,373.8 | 538.3 | 6.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,055.1 | 2,560.0 | 6.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 286,528.1 | 45,659.5 | 6.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,285.0 | 204.5 | 6.28× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 30,132.0 | 4,785.3 | 6.30× faster |
| expand dims | 3 elements | 1,203.8 | 190.8 | 6.31× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,905.1 | 45,294.3 | 6.31× faster |
| searchsorted | 3 elements | 669.3 | 106.0 | 6.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,563.5 | 562.8 | 6.33× faster |
| Arguments: var correction | 512 × 3, float64 | 15,485.1 | 2,445.0 | 6.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,204.3 | 190.0 | 6.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,310.1 | 2,410.0 | 6.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,890.1 | 2,500.0 | 6.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 929.7 | 146.1 | 6.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 420.0 | 6.38× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 280,500.6 | 43,948.3 | 6.38× faster |
| Arguments: std correction | 512 × 3, float64 | 16,050.1 | 2,505.0 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 210.0 | 6.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,090.3 | 636.3 | 6.43× faster |
| ones | 3 elements | 545.0 | 84.6 | 6.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,481.3 | 43,535.3 | 6.47× faster |
| argsort | 3 elements, non-monotonic | 903.0 | 139.5 | 6.47× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 280,723.2 | 43,235.3 | 6.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,720.0 | 880.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,677.5 | 565.3 | 6.51× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,921.2 | 43,441.5 | 6.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,911.3 | 600.5 | 6.51× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 53,097.5 | 8,141.5 | 6.52× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,426.3 | 677.0 | 6.54× faster |
| diagflat | 3 elements | 2,301.3 | 351.3 | 6.55× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 373,340.4 | 56,763.3 | 6.58× faster |
| ones like | 3 elements | 786.0 | 119.3 | 6.59× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 374,149.5 | 56,653.4 | 6.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,695.1 | 43,619.8 | 6.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,967.2 | 900.8 | 6.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,635.8 | 548.0 | 6.63× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,286.0 | 495.3 | 6.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 550.0 | 6.64× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,015.8 | 42,413.8 | 6.65× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,126.8 | 619.5 | 6.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,281.3 | 492.2 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,016.4 | 1,946.1 | 6.69× faster |
| outer | 3 elements | 1,211.5 | 180.2 | 6.72× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,020.8 | 1,191.5 | 6.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,672.5 | 248.0 | 6.74× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,643.8 | 539.5 | 6.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 375,411.0 | 55,560.3 | 6.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,749.0 | 257.5 | 6.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,279.1 | 58,476.3 | 6.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,725.1 | 2,460.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,840.1 | 1,150.0 | 6.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,151.2 | 1,342.2 | 6.82× faster |
| linspace | 1,024 elements | 3,289.2 | 481.9 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Array method: all | 3 elements | 636.4 | 93.1 | 6.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,807.1 | 58,778.1 | 6.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 380,957.5 | 55,706.9 | 6.84× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,325.0 | 485.3 | 6.85× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 478.0 | 69.8 | 6.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,370.3 | 491.4 | 6.86× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,434.3 | 499.3 | 6.88× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,107.0 | 886.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,050.0 | 6.90× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,744.5 | 251.8 | 6.93× faster |
| argmax | 3 elements | 770.3 | 111.0 | 6.94× faster |
| tile | 1,024 elements | 2,296.3 | 330.0 | 6.96× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,131.3 | 593.3 | 6.96× faster |
| sum | 1,024 elements | 1,146.3 | 164.5 | 6.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 425.0 | 7.01× faster |
| Output reuse: var | 512 × 3, float64 | 17,620.4 | 2,501.3 | 7.04× faster |
| isposinf | 1,024 elements | 1,481.8 | 210.0 | 7.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,415.0 | 1,190.0 | 7.07× faster |
| argmin | 3 elements | 772.5 | 109.0 | 7.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,269.2 | 318.7 | 7.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 507.0 | 71.0 | 7.14× faster |
| allclose | 1,024 elements | 11,793.3 | 1,650.5 | 7.15× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,285.4 | 28,768.2 | 7.17× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 400.0 | 7.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 400.0 | 7.18× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,834.8 | 531.8 | 7.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,348.0 | 463.8 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 3,415.0 | 470.0 | 7.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 370.0 | 7.27× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,690.3 | 505.8 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: std | 512 × 3, float64 | 19,163.4 | 2,614.5 | 7.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,050.0 | 7.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,780.1 | 3,500.0 | 7.37× faster |
| logical and: int64 / int scalar | 576 elements | 1,212.8 | 164.3 | 7.38× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,152.3 | 156.0 | 7.39× faster |
| unique: return index | 8 elements | 2,810.1 | 380.0 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 390.0 | 7.41× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,187.9 | 27,511.2 | 7.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,308.3 | 175.7 | 7.44× faster |
| logical and: int64 / int scalar first | 576 elements | 1,194.5 | 160.3 | 7.45× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,799.8 | 508.3 | 7.48× faster |
| indices | 2 × 2 | 1,670.3 | 223.0 | 7.49× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,217.5 | 162.5 | 7.49× faster |
| linspace: dtype=bool | 8 samples | 3,075.0 | 410.0 | 7.50× faster |
| round | 3 elements | 681.9 | 90.3 | 7.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 372,311.2 | 49,286.3 | 7.55× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,600.0 | 7.56× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 370.0 | 7.57× faster |
| cumsum | 3 elements | 1,088.0 | 143.7 | 7.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,760.1 | 3,390.0 | 7.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 374,017.7 | 48,914.5 | 7.65× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 347,813.8 | 45,445.8 | 7.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,842.8 | 240.5 | 7.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,637.4 | 25,362.2 | 7.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 341,901.5 | 44,391.8 | 7.70× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,975.8 | 256.5 | 7.70× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 343,031.2 | 44,520.1 | 7.71× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,830.2 | 3,610.1 | 7.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 344,267.0 | 44,541.8 | 7.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 459.4 | 59.4 | 7.74× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 803.0 | 103.8 | 7.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,480.1 | 3,550.0 | 7.74× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,313.3 | 64,086.4 | 7.74× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,797.0 | 232.0 | 7.75× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,096.1 | 27,364.4 | 7.75× faster |
| Output reuse: amin | 512 × 3, float64 | 10,378.3 | 1,337.5 | 7.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,637.7 | 26,110.7 | 7.76× faster |
| linspace: endpoint=False | 8 samples | 2,600.0 | 335.0 | 7.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,650.4 | 25,799.7 | 7.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 468.7 | 60.2 | 7.79× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 468.8 | 60.2 | 7.79× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 463.3 | 59.4 | 7.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,380.1 | 3,360.0 | 7.85× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,980.9 | 26,194.9 | 7.86× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,600.0 | 7.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,010.2 | 3,410.0 | 7.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,878.0 | 25,462.9 | 7.93× faster |
| isneginf | 3 elements | 1,015.3 | 128.0 | 7.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,246.8 | 157.0 | 7.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,307.4 | 414.9 | 7.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,076.5 | 135.0 | 7.97× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 238,095.4 | 29,795.9 | 7.99× faster |
| interp.unordered | 1,024 elements | 45,814.7 | 5,730.6 | 7.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.2 | 3,390.0 | 8.00× faster |
| ptp | 3 elements | 1,400.5 | 174.7 | 8.01× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,509.4 | 29,367.4 | 8.05× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 465.6 | 57.8 | 8.05× faster |
| any | 3 elements | 1,197.3 | 148.5 | 8.06× faster |
| Output reuse: prod | 8 × 3, float64 | 1,162.3 | 143.3 | 8.11× faster |
| Arguments: unique options | 512 elements | 21,745.1 | 2,680.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| zeros like | 3 elements | 689.6 | 84.5 | 8.16× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,669.0 | 447.8 | 8.19× faster |
| Output reuse: amax | 8 × 3, float64 | 1,333.0 | 162.3 | 8.22× faster |
| isposinf | 3 elements | 1,018.5 | 123.5 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,315.0 | 280.0 | 8.27× faster |
| 2D vector squared distance | pre-existing rows | 608.6 | 73.4 | 8.29× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 431.3 | 51.8 | 8.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 482.0 | 57.8 | 8.34× faster |
| 3D vector squared distance | pre-existing rows | 612.2 | 73.3 | 8.35× faster |
| Output reuse: logical and | 8 × 3, float64 | 845.0 | 101.0 | 8.37× faster |
| Output reuse: logical xor | 8 × 3, float64 | 835.8 | 99.8 | 8.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,349.6 | 160.9 | 8.39× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 434.3 | 51.5 | 8.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,000.4 | 23,827.6 | 8.48× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,695.2 | 24,581.6 | 8.49× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,346.5 | 158.5 | 8.50× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 191,855.4 | 22,404.9 | 8.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 699.9 | 8.57× faster |
| cumprod | 3 elements | 940.5 | 109.6 | 8.59× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,578.5 | 183.5 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,192.2 | 12,079.8 | 8.63× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,900.2 | 3,350.0 | 8.63× faster |
| interp.periodic | 3 elements | 5,691.8 | 659.5 | 8.63× faster |
| Arguments: interp period | 8 elements | 6,121.3 | 708.8 | 8.64× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 107,023.4 | 12,376.1 | 8.65× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 108,872.0 | 12,525.3 | 8.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,452.7 | 166.4 | 8.73× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,128.9 | 22,438.6 | 8.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 43,248.0 | 4,931.8 | 8.77× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,484.5 | 169.0 | 8.78× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,759.9 | 11,914.8 | 8.79× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,520.0 | 400.0 | 8.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 800.0 | 8.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,880.1 | 1,570.0 | 8.84× faster |
| cross | 1,024 × 3 | 16,540.6 | 1,870.8 | 8.84× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,915.2 | 22,824.4 | 8.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,962.5 | 22,627.1 | 8.88× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,619.9 | 182.0 | 8.90× faster |
| squared distance | 3 elements | 644.2 | 72.3 | 8.91× faster |
| prod | 3 elements | 957.3 | 107.2 | 8.93× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 192,384.9 | 21,531.4 | 8.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 850.5 | 8.94× faster |
| var | 1,024 elements | 5,602.6 | 626.5 | 8.94× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,770.7 | 11,804.1 | 8.96× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,207.2 | 22,837.2 | 8.99× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,256.3 | 139.5 | 9.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,287.3 | 142.7 | 9.02× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,442.7 | 22,779.7 | 9.02× faster |
| std | 1,024 elements | 6,000.8 | 664.5 | 9.03× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,639.1 | 181.3 | 9.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,363.5 | 150.5 | 9.06× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,131.4 | 21,533.6 | 9.06× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 198,095.2 | 21,851.6 | 9.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,084.7 | 22,456.9 | 9.09× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 270.0 | 9.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,383.0 | 151.0 | 9.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 213,382.5 | 23,285.1 | 9.16× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,291.2 | 22,170.6 | 9.17× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,614.0 | 176.0 | 9.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,915.1 | 1,190.0 | 9.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 106,327.4 | 11,589.1 | 9.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 856.0 | 93.3 | 9.18× faster |
| 2D vector length (norm) | pre-existing rows | 749.6 | 81.6 | 9.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,293.0 | 140.7 | 9.19× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,296.9 | 21,227.6 | 9.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,680.0 | 1,160.0 | 9.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,645.1 | 1,150.0 | 9.26× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,141.3 | 22,026.4 | 9.27× faster |
| clip | 3 elements | 1,323.8 | 142.3 | 9.30× faster |
| any | 1,024 elements | 1,405.5 | 150.8 | 9.32× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,971.5 | 19,968.9 | 9.36× faster |
| squared length | 16,384 values, stepped bool | 5,128.5 | 546.3 | 9.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,493.7 | 19,397.1 | 9.46× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,361.8 | 19,323.6 | 9.49× faster |
| 3D vector length (norm) | pre-existing rows | 753.5 | 78.9 | 9.55× faster |
| 2D vector distance | pre-existing rows | 1,049.6 | 109.7 | 9.57× faster |
| roll | 1,024 elements | 4,610.5 | 479.3 | 9.62× faster |
| 3D vector distance | pre-existing rows | 1,038.5 | 107.8 | 9.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,494.8 | 18,969.1 | 9.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,249.8 | 128.5 | 9.73× faster |
| integer operator.matmul | 3 elements, int64 | 1,239.6 | 127.2 | 9.74× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,130.0 | 115.5 | 9.78× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,862.5 | 190.3 | 9.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,084.0 | 109.7 | 9.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,415.5 | 143.3 | 9.88× faster |
| amin | 3 elements | 950.6 | 96.1 | 9.89× faster |
| amax | 3 elements | 922.5 | 92.2 | 10.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,867.3 | 186.5 | 10.01× faster |
| linalg.norm | 3 elements | 795.8 | 79.0 | 10.08× faster |
| sum | 3 elements | 949.3 | 94.2 | 10.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,806.8 | 178.2 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,868.3 | 570.8 | 10.28× faster |
| Output reuse: round | 8 × 3, float64 | 870.0 | 84.3 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.5 | 600.0 | 10.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,891.3 | 21,088.4 | 10.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 251,971.2 | 24,133.1 | 10.44× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,926.0 | 2,002.3 | 10.45× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,459.0 | 232.5 | 10.58× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.5 | 164.0 | 10.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 248,822.0 | 23,343.9 | 10.66× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,402.3 | 20,747.1 | 10.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,011.4 | 17,402.9 | 10.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 183,305.6 | 17,012.6 | 10.77× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: isneginf | 8 × 3, float64 | 818.5 | 75.5 | 10.84× faster |
| fabs | 1,024 elements | 2,158.0 | 199.0 | 10.84× faster |
| distance | 3 elements | 1,115.6 | 102.6 | 10.88× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,203.5 | 202.3 | 10.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,070.1 | 190.0 | 10.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,209.0 | 202.3 | 10.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,625.1 | 790.0 | 10.92× faster |
| Output reuse: take | 8 × 3, float64 | 1,036.5 | 94.7 | 10.94× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,252.1 | 16,988.9 | 10.96× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,426.3 | 129.8 | 10.99× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,766.3 | 160.5 | 11.00× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,321.2 | 17,835.9 | 11.23× faster |
| Output reuse: any | 512 × 3, float64 | 5,192.0 | 462.0 | 11.24× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,668.5 | 148.0 | 11.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,794.4 | 1,753.5 | 11.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,044.1 | 17,377.4 | 11.34× faster |
| all | 3 elements | 1,110.4 | 96.3 | 11.53× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 188,290.1 | 16,309.6 | 11.54× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,199.5 | 103.8 | 11.56× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,312.6 | 15,746.8 | 11.58× faster |
| nansum | 1,024 elements, finite/NaN | 4,519.0 | 390.3 | 11.58× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,975.7 | 16,871.8 | 11.62× faster |
| mean | 3 elements | 1,644.3 | 140.8 | 11.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,885.3 | 19,174.9 | 11.94× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 232,081.4 | 19,365.9 | 11.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,411.0 | 117.0 | 12.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,325.1 | 1,020.0 | 12.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,300.0 | 600.0 | 12.17× faster |
| determinant | 3 × 3 | 1,491.5 | 122.4 | 12.19× faster |
| mean | 1,024 elements | 2,569.8 | 210.5 | 12.21× faster |
| random.randint | 3 elements | 2,919.5 | 238.5 | 12.24× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,362.6 | 7,669.3 | 12.30× faster |
| Output reuse: all | 512 × 3, float64 | 5,256.5 | 420.5 | 12.50× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,050.3 | 162.3 | 12.64× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,928.7 | 18,655.6 | 12.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,073.1 | 160.9 | 12.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.5 | 108.5 | 12.91× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,154.0 | 166.5 | 12.94× faster |
| linalg.det | 3 × 3 | 1,574.9 | 121.6 | 12.95× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 113,981.9 | 8,732.8 | 13.05× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 235,259.9 | 17,820.9 | 13.20× faster |
| linspace | 3 elements | 2,455.9 | 184.6 | 13.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,967.0 | 146.3 | 13.45× faster |
| 3D vector normalization | pre-existing rows | 1,180.6 | 87.7 | 13.46× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,270.2 | 2,090.0 | 13.53× faster |
| normalize | 3 elements | 1,182.1 | 87.3 | 13.54× faster |
| 2D vector normalization | pre-existing rows | 1,184.5 | 86.9 | 13.63× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,031.0 | 75.5 | 13.66× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,603.3 | 12,945.3 | 13.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,283.6 | 163.3 | 13.99× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,263.7 | 161.7 | 14.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,925.2 | 2,060.0 | 14.04× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,494.9 | 177.4 | 14.07× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 199,198.6 | 14,144.6 | 14.08× faster |
| Output reuse: mean | 8 × 3, float64 | 2,206.3 | 156.5 | 14.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,011.6 | 13,818.3 | 14.18× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,470.8 | 12,499.3 | 14.20× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,744.8 | 12,555.1 | 14.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,394.2 | 13,904.3 | 14.34× faster |
| argwhere | 3 elements | 1,551.3 | 108.1 | 14.35× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,929.6 | 12,747.8 | 14.35× faster |
| roll | 3 elements | 4,263.5 | 295.0 | 14.45× faster |
| random.seed | seed value | 1,416.5 | 98.0 | 14.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,535.0 | 13,551.1 | 14.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,550.1 | 2,100.0 | 14.55× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,659.5 | 13,761.8 | 14.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,164.3 | 13,411.8 | 14.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 192,951.1 | 13,102.6 | 14.73× faster |
| sum | 128 values, packed bool | 1,330.0 | 90.2 | 14.74× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,002.5 | 13,289.1 | 14.82× faster |
| Output reuse: std | 8 × 3, float64 | 5,752.3 | 387.8 | 14.83× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,455.6 | 3,799.3 | 14.86× faster |
| unique: return counts | 8 elements | 5,060.1 | 340.0 | 14.88× faster |
| Output reuse: var | 8 × 3, float64 | 5,468.8 | 367.0 | 14.90× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,834.0 | 14,214.1 | 14.90× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,839.8 | 13,105.6 | 14.94× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 208,626.5 | 13,897.3 | 15.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,642.1 | 12,801.8 | 15.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,715.2 | 2,170.0 | 15.08× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,106.1 | 14,452.9 | 15.09× faster |
| tile | 3 elements | 2,265.8 | 149.3 | 15.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,901.9 | 13,031.1 | 15.19× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,595.9 | 12,486.3 | 15.26× faster |
| nanmax | 3 elements, finite/NaN | 1,663.5 | 108.7 | 15.30× faster |
| nanmin | 3 elements, finite/NaN | 1,668.8 | 108.3 | 15.42× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,635.6 | 12,000.6 | 15.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 183,913.0 | 11,867.1 | 15.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,920.0 | 510.0 | 15.53× faster |
| Array protocol: contains | 3 int64 elements | 1,060.5 | 68.0 | 15.59× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,920.6 | 11,768.6 | 15.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 216,974.6 | 13,805.9 | 15.72× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 186,068.0 | 11,782.3 | 15.79× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,675.8 | 11,906.8 | 15.93× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,323.3 | 207.0 | 16.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,099.9 | 11,390.6 | 16.16× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,623.6 | 11,778.1 | 16.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,816.3 | 11,395.1 | 16.22× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,852.8 | 171.7 | 16.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,335.0 | 560.0 | 16.67× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,550.1 | 1,650.0 | 16.70× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,415.2 | 1,640.0 | 16.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,626.5 | 336.2 | 16.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,751.5 | 104.3 | 16.80× faster |
| Arguments: var correction | 8 × 3, float64 | 5,240.5 | 308.0 | 17.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,247.3 | 484.5 | 17.02× faster |
| Arguments: unique equal nan | 8 elements | 5,171.5 | 303.5 | 17.04× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,964.5 | 170.7 | 17.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,435.1 | 1,695.0 | 17.37× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,490.2 | 1,690.0 | 17.45× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 224,422.5 | 12,595.6 | 17.82× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,411.8 | 297.0 | 18.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,710.1 | 1,385.0 | 18.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,745.1 | 1,380.0 | 18.66× faster |
| Arguments: unique options | 8 elements | 9,283.1 | 490.0 | 18.94× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,692.3 | 194.3 | 19.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,974.8 | 307.0 | 19.46× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,795.2 | 1,420.0 | 19.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,568.5 | 282.0 | 19.75× faster |
| Arguments: std correction | 8 × 3, float64 | 5,561.0 | 279.0 | 19.93× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,439.0 | 9,874.3 | 20.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,940.9 | 887.8 | 20.21× faster |
| unique | 1,024 elements | 8,378.1 | 412.7 | 20.30× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,296.2 | 9,806.8 | 20.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,995.1 | 1,350.0 | 20.74× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,384.1 | 595.3 | 20.80× faster |
| nansum | 3 elements, finite/NaN | 2,356.0 | 110.7 | 21.27× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,737.0 | 172.3 | 21.69× faster |
| unique: return counts | 512 elements | 7,270.0 | 320.0 | 22.72× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,195.3 | 466.5 | 24.00× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,364.3 | 462.5 | 24.57× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,565.4 | 898.8 | 25.11× faster |
| coplanar: integer points | 576 elements | 20,350.1 | 765.8 | 26.58× faster |
| unique | 3 elements | 5,100.0 | 183.4 | 27.81× faster |
| unique: axis=0, return counts | 512 × 2 | 141,725.8 | 4,480.0 | 31.64× faster |
| sum | 16,384 values, packed bool | 7,980.5 | 252.0 | 31.67× faster |
| std | 3 elements | 5,166.1 | 161.8 | 31.94× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,930.9 | 4,675.1 | 33.14× faster |
| isclose | 3 elements | 8,281.8 | 244.5 | 33.87× faster |
| unique: axis=0, return index | 8 × 2 | 16,985.1 | 490.0 | 34.66× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 211,231.3 | 5,870.1 | 35.98× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,590.9 | 550.0 | 37.44× faster |
| unique: axis=0, return index | 512 × 2 | 146,350.8 | 3,890.0 | 37.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,390.1 | 620.0 | 37.73× faster |
| unique: axis=0, return counts | 8 × 2 | 18,210.1 | 480.0 | 37.94× faster |
| var | 3 elements | 4,803.8 | 122.5 | 39.21× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 74,015.4 | 1,861.8 | 39.76× faster |
| allclose | 3 elements | 9,565.1 | 153.8 | 62.21× faster |
| 3D vector cross product | pre-existing rows | 11,062.1 | 94.6 | 116.92× faster |
| Array protocol: repr | 3 int64 elements | 12,880.1 | 104.6 | 123.14× faster |
| cross | 3 elements | 11,091.1 | 89.2 | 124.36× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,337.9 | 158.8 | 134.41× faster |
| coplanar | 4 points | 13,941.4 | 54.2 | 256.98× faster |
| coplanar | 1,024 points | 731,504.9 | 1,011.3 | 723.36× faster |
| get vector math | Python setting | — | 59.0 | — |
| set vector math | Python setting | — | 60.2 | — |
| vector math | Python setting | — | 1,029.8 | — |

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
