# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-22 03:13 MST on **fluffy**

Transcendental math: **scalar default**

**5881 benchmark measurements** · **2939 NumPy comparisons**

nvarray faster than NumPy: **2917/2939**
Output reuse at or above 2.0× NumPy: **721/854**
Median nvarray vs NumPy: **3.18× faster** · Average nvarray vs NumPy: **4.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 7,891.2 | 33,450.7 | 4.24× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 689.1 | 870.7 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 733.6 | 893.7 | 1.22× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 14,258.2 | 16,193.0 | 1.14× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 413.8 | 467.3 | 1.13× slower |
| Arguments: identity dtype **NumPy wins** | 512 × 512, int64 | 20,520.0 | 23,115.0 | 1.13× slower |
| Arguments: ravel multi index order **NumPy wins** | 512 coordinates, F order | 3,160.0 | 3,370.0 | 1.07× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,025.7 | 1,092.0 | 1.06× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 6,555.3 | 6,971.8 | 1.06× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,433.9 | 8,752.6 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,152.7 | 11,491.4 | 1.03× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,100.0 | 11,400.0 | 1.03× slower |
| arccos **NumPy wins** | 1,024 elements | 4,296.5 | 4,406.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.3 | 67.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.8 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 69.7 | 71.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 66.8 | 67.5 | 1.01× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,853.7 | 9,877.7 | 1.00× slower |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,835.2 | 5,845.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.4 | 1.00× slower |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,978.0 | 10,972.2 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 14,050.0 | 1.00× faster |
| Array method: tolist | 3 elements | 128.5 | 127.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,249.0 | 6,176.7 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,750.0 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,316.0 | 11,135.9 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,614.5 | 7,458.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,700.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,500.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,700.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,436.2 | 6,275.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,844.3 | 27,132.7 | 1.03× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,826.8 | 27,071.2 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,505.2 | 1,464.2 | 1.03× faster |
| arcsinh | 1,024 elements | 7,118.5 | 6,912.2 | 1.03× faster |
| log10 | 1,024 elements | 5,302.7 | 5,148.7 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,700.0 | 1.03× faster |
| log1p | 1,024 elements | 5,240.3 | 5,081.5 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,751.7 | 7,512.5 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,669.0 | 11,296.2 | 1.03× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,463.4 | 9,153.5 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,760.2 | 9,435.4 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,800.0 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,215.2 | 5,018.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,123.7 | 8,761.1 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 220.6 | 211.6 | 1.04× faster |
| arcsin | 1,024 elements | 4,350.0 | 4,168.3 | 1.04× faster |
| expm1 | 1,024 elements | 4,092.2 | 3,919.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,200.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 6,066.7 | 5,805.2 | 1.05× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,570.7 | 5,330.2 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,100.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,832.6 | 83,965.8 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,860.6 | 7,476.3 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 950.0 | 1.05× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,803.8 | 7,411.3 | 1.05× faster |
| Array method: reshape | 1,024 elements | 166.3 | 157.4 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,423.3 | 72,205.6 | 1.06× faster |
| arctan | 1,024 elements | 3,657.5 | 3,452.5 | 1.06× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,944.2 | 1,832.0 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| sin | 1,024 elements | 3,967.3 | 3,725.3 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,900.0 | 5,530.7 | 1.07× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,968.7 | 1,845.2 | 1.07× faster |
| sinh | 1,024 elements | 6,721.2 | 6,285.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 16,350.0 | 15,264.0 | 1.07× faster |
| tan | 1,024 elements | 4,411.5 | 4,107.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 11,900.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 113.0 | 105.0 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,090.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,483.8 | 6,004.8 | 1.08× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,966.5 | 1,816.7 | 1.08× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,949.5 | 1,800.8 | 1.08× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,987.8 | 1,829.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 10,900.0 | 1.09× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,973.5 | 1,793.2 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,498.9 | 66,545.9 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.7 | 88.2 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,866.6 | 2,572.7 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 111.0 | 99.5 | 1.12× faster |
| zeros | 1,024 elements | 192.9 | 172.6 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| cos | 1,024 elements | 4,874.3 | 4,288.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,208.4 | 53,843.4 | 1.14× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,878.6 | 2,527.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 268.7 | 235.9 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| pow | 1,024 elements | 6,827.7 | 5,937.1 | 1.15× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,142.1 | 1,849.1 | 1.16× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 421.2 | 361.5 | 1.17× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 350.0 | 300.0 | 1.17× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 424.0 | 363.3 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,240.7 | 8,760.0 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 216.5 | 184.5 | 1.17× faster |
| power | 1,024 elements | 7,207.1 | 6,141.4 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,227.0 | 1,042.0 | 1.18× faster |
| Array method: transpose | 3 elements | 192.3 | 163.2 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.2 | 118.3 | 1.20× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 429.8 | 354.0 | 1.21× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 402.8 | 330.2 | 1.22× faster |
| log2 | 1,024 elements | 3,852.7 | 3,149.7 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 254.7 | 208.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 114.2 | 92.8 | 1.23× faster |
| Array method: transpose | 1,024 elements | 197.0 | 160.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.0 | 102.5 | 1.24× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,113.1 | 1,691.6 | 1.25× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 280.0 | 1.25× faster |
| Array method: ravel | 3 elements | 113.5 | 90.7 | 1.25× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 418.0 | 332.0 | 1.26× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 303.5 | 240.0 | 1.26× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,381.0 | 4,247.5 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 376.7 | 296.0 | 1.27× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,562.5 | 4,369.7 | 1.27× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 308.0 | 241.5 | 1.28× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 435.5 | 341.0 | 1.28× faster |
| log | 1,024 elements | 3,705.5 | 2,894.2 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: reshape | 3 elements | 166.7 | 129.6 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 371.2 | 288.3 | 1.29× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 405.8 | 315.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,403.0 | 1,059.7 | 1.32× faster |
| nvarray | 1,024 elements | 202.7 | 152.5 | 1.33× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 396.5 | 298.2 | 1.33× faster |
| empty | 1,024 elements | 152.6 | 114.7 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 325.0 | 243.7 | 1.33× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,624.0 | 8,717.0 | 1.33× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 414.7 | 310.5 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 484,795.5 | 361,624.4 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 7,350.0 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 734.3 | 544.8 | 1.35× faster |
| exp | 1,024 elements | 3,345.8 | 2,476.5 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 490,405.0 | 359,451.7 | 1.36× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,758.0 | 4,919.5 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.2 | 233.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,176.0 | 849.7 | 1.38× faster |
| Arguments: empty dtype | 8 × 3, int64 | 213.0 | 153.8 | 1.39× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 217.0 | 156.5 | 1.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 489,325.1 | 352,744.7 | 1.39× faster |
| nvarray | 3 elements | 129.7 | 93.2 | 1.39× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,918.5 | 3,534.8 | 1.39× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 292.8 | 209.5 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 290.5 | 205.7 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 488,672.9 | 345,566.8 | 1.41× faster |
| Arguments: empty dtype | 512 × 3, int64 | 290.0 | 205.0 | 1.41× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,859.2 | 4,833.2 | 1.42× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 305.2 | 214.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| arange: bool | 1 elements | 202.5 | 141.0 | 1.44× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,919.5 | 4,813.0 | 1.44× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,886.5 | 4,781.3 | 1.44× faster |
| empty | 3 elements | 123.5 | 85.7 | 1.44× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 287.8 | 198.0 | 1.45× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 330.0 | 225.0 | 1.47× faster |
| sin out **Below 2.0×** | 8 elements | 310.0 | 210.0 | 1.48× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,768.7 | 1,874.5 | 1.48× faster |
| sqrt | 1,024 elements | 613.4 | 411.4 | 1.49× faster |
| arange: bool | 2 elements | 212.8 | 142.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| zeros | 3 elements | 128.0 | 85.3 | 1.50× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,804.1 | 1,859.6 | 1.51× faster |
| float64 | scalar 1,024 | 128.7 | 85.3 | 1.51× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,539.6 | 110,251.5 | 1.51× faster |
| float64 | scalar 3 | 130.0 | 85.5 | 1.52× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 164,707.8 | 106,895.3 | 1.54× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 305.0 | 196.5 | 1.55× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,277.5 | 4,677.4 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,787.5 | 1,148.8 | 1.56× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,589.8 | 5,494.5 | 1.56× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 314.5 | 201.0 | 1.56× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 164,423.1 | 104,824.5 | 1.57× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,992.8 | 105,638.2 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,705.0 | 1,080.0 | 1.58× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 285.5 | 180.5 | 1.58× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 280.5 | 177.3 | 1.58× faster |
| arange: integer step float dtype | 576 elements | 499.5 | 313.5 | 1.59× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 293.3 | 183.8 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 280.5 | 175.0 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,600.0 | 1.61× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,021.5 | 5,616.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,801.2 | 1,120.3 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,500.0 | 1.61× faster |
| arcsinh | 3 elements | 266.2 | 164.0 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 306.0 | 188.0 | 1.63× faster |
| sinh | 3 elements | 265.0 | 162.2 | 1.63× faster |
| sqrt out **Below 2.0×** | 512 elements | 490.0 | 300.0 | 1.63× faster |
| log10 | 3 elements | 242.8 | 147.5 | 1.65× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 289.0 | 175.0 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.3 | 193.5 | 1.66× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 251,744.7 | 151,382.5 | 1.66× faster |
| arcsin | 3 elements | 254.7 | 152.5 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 249,450.5 | 149,265.9 | 1.67× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,402.7 | 5,612.1 | 1.68× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 370.0 | 220.0 | 1.68× faster |
| iterable | 1,024 elements | 113.2 | 67.3 | 1.68× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 288.5 | 171.3 | 1.68× faster |
| log1p | 3 elements | 255.5 | 151.2 | 1.69× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,454.3 | 112,743.8 | 1.69× faster |
| arctan2 | 3 elements | 257.7 | 152.3 | 1.69× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,112.0 | 1,248.0 | 1.69× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 186,817.6 | 110,089.7 | 1.70× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.8 | 182.0 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,817.9 | 1,653.1 | 1.70× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.0 | 192.5 | 1.71× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,679.3 | 3,907.4 | 1.71× faster |
| iterable | 3 elements | 113.2 | 66.3 | 1.71× faster |
| expm1 | 3 elements | 256.3 | 149.7 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,829.0 | 1,653.0 | 1.71× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,678.1 | 3,896.8 | 1.71× faster |
| Array method: flatten | 3 elements | 175.7 | 101.8 | 1.73× faster |
| arctan | 3 elements | 259.2 | 150.0 | 1.73× faster |
| log2 | 3 elements | 240.3 | 139.0 | 1.73× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 370.5 | 214.2 | 1.73× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,980.8 | 1,140.0 | 1.74× faster |
| Array method: copy | 1,024 elements | 337.2 | 194.0 | 1.74× faster |
| sin | 3 elements | 218.7 | 125.8 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.5 | 188.7 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 957.4 | 548.4 | 1.75× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,526.1 | 107,158.8 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| tan | 3 elements | 218.0 | 124.5 | 1.75× faster |
| mean: empty rows | 576 elements | 4,780.7 | 2,731.5 | 1.75× faster |
| Array method: flatten | 1,024 elements | 341.7 | 195.2 | 1.75× faster |
| Array method: copy | 3 elements | 172.9 | 98.8 | 1.75× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,087.1 | 4,044.4 | 1.75× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 242,716.5 | 138,436.2 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 689.1 | 393.0 | 1.75× faster |
| log | 3 elements | 239.5 | 136.5 | 1.75× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 380.7 | 216.5 | 1.76× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 430,790.7 | 244,700.4 | 1.76× faster |
| exp | 3 elements | 255.8 | 145.2 | 1.76× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 426,644.3 | 242,247.4 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,768.4 | 4,965.2 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 700.0 | 396.1 | 1.77× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,821.8 | 3,855.7 | 1.77× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 357.7 | 202.0 | 1.77× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 363.3 | 205.0 | 1.77× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 436,449.1 | 246,198.1 | 1.77× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.5 | 192.8 | 1.78× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 243,844.8 | 137,217.6 | 1.78× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,765.4 | 2,118.1 | 1.78× faster |
| deg2rad | 3 elements | 226.1 | 127.0 | 1.78× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 373.0 | 209.2 | 1.78× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,168.1 | 1,777.1 | 1.78× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 366.7 | 205.5 | 1.78× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,255.6 | 107,722.1 | 1.78× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 364.3 | 204.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 940.2 | 526.6 | 1.79× faster |
| radians | 3 elements | 214.5 | 120.1 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 473.6 | 264.2 | 1.79× faster |
| Column-major output: square | 16 × 8, float64, transposed | 329.0 | 183.5 | 1.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,994.7 | 1,108.0 | 1.80× faster |
| rad2deg | 3 elements | 214.7 | 119.2 | 1.80× faster |
| arccos | 3 elements | 219.5 | 121.7 | 1.80× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,785.5 | 2,091.5 | 1.81× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 40,840.3 | 22,558.5 | 1.81× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 376.3 | 207.7 | 1.81× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,929.8 | 1,065.3 | 1.81× faster |
| Column-major output: less | 16 × 8, float64, transposed | 369.3 | 203.7 | 1.81× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.2 | 198.0 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 653.5 | 359.8 | 1.82× faster |
| Column-major output: add | 16 × 8, int64, transposed | 376.0 | 206.7 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 350.3 | 192.5 | 1.82× faster |
| Column-major output: add | 16 × 8, float64, transposed | 361.2 | 198.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,581.2 | 868.7 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 201.3 | 110.5 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 359.3 | 196.8 | 1.83× faster |
| degrees | 3 elements | 228.5 | 125.1 | 1.83× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 373.7 | 204.5 | 1.83× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,098.7 | 1,147.0 | 1.83× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.3 | 181.0 | 1.84× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 349.5 | 190.2 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,844.8 | 2,092.0 | 1.84× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 351.0 | 190.7 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 442,104.7 | 240,169.0 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 674.2 | 366.0 | 1.84× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 350.0 | 190.0 | 1.84× faster |
| frombuffer.writable | 3 elements | 200.0 | 108.5 | 1.84× faster |
| true divide | 1,024 elements | 480.8 | 260.4 | 1.85× faster |
| integer multiply | 1,024 elements, int64 | 628.7 | 340.5 | 1.85× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 332.5 | 180.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 683.6 | 369.5 | 1.85× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 387.3 | 209.2 | 1.85× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,164.0 | 1,168.8 | 1.85× faster |
| integer operator.power | 3 elements, int64 | 260.6 | 140.7 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,598.4 | 862.9 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 456.5 | 246.3 | 1.85× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 339.7 | 183.2 | 1.85× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,839.7 | 2,070.8 | 1.85× faster |
| bitwise xor | 1,024 elements | 475.0 | 256.0 | 1.86× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,216.4 | 1,730.1 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 326.5 | 175.5 | 1.86× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 42,831.9 | 23,010.0 | 1.86× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 188,318.2 | 100,780.8 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 689.1 | 368.8 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,587.9 | 849.6 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 639.1 | 341.8 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 290.0 | 155.0 | 1.87× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.2 | 190.2 | 1.87× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 497.8 | 265.7 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 664.8 | 354.7 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.0 | 182.0 | 1.88× faster |
| integer equal | 1,024 elements, int64 | 415.3 | 220.9 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,201.2 | 4,889.1 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 397.8 | 211.0 | 1.89× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 267.8 | 142.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,602.3 | 849.6 | 1.89× faster |
| cos | 3 elements | 243.3 | 128.9 | 1.89× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,824.7 | 2,025.8 | 1.89× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 195,300.1 | 103,390.9 | 1.89× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,786.9 | 1,471.7 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,262.9 | 4,889.5 | 1.89× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,106.0 | 1,111.3 | 1.90× faster |
| divide | 1,024 elements | 496.4 | 261.3 | 1.90× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,418.0 | 1,799.2 | 1.90× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 235,774.9 | 123,967.0 | 1.90× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,194.1 | 1,676.8 | 1.90× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 351.2 | 184.3 | 1.91× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,990.7 | 3,140.0 | 1.91× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 524.3 | 274.7 | 1.91× faster |
| integer less | 1,024 elements, int64 | 407.8 | 213.7 | 1.91× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,164.4 | 1,657.1 | 1.91× faster |
| concatenate | 1,024 elements | 761.5 | 398.5 | 1.91× faster |
| add | 1,024 elements | 450.2 | 235.4 | 1.91× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 762.5 | 398.4 | 1.91× faster |
| Arguments: tobytes order | 8 × 3, float64 | 243.5 | 127.0 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,330.9 | 4,864.1 | 1.92× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,897.7 | 3,588.7 | 1.92× faster |
| Arguments: empty like shape | 8 × 3, float64 | 308.5 | 160.5 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 346.0 | 180.0 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 474.9 | 247.0 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 372.7 | 193.8 | 1.92× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 198,347.4 | 103,028.1 | 1.93× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 383.8 | 199.2 | 1.93× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 655.0 | 340.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 242.7 | 126.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 500.1 | 259.1 | 1.93× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 368.3 | 190.5 | 1.93× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,521.1 | 3,373.2 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 901.5 | 466.0 | 1.93× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,141.7 | 4,715.5 | 1.94× faster |
| operator.divmod | 3 elements | 565.5 | 291.7 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 707.4 | 364.8 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 650.8 | 335.5 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 651.6 | 335.9 | 1.94× faster |
| integer operator.multiply | 1,024 elements, int64 | 651.7 | 335.7 | 1.94× faster |
| maximum | 1,024 elements | 452.2 | 232.9 | 1.94× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 390.5 | 201.0 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.0 | 175.5 | 1.94× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 861.0 | 443.0 | 1.94× faster |
| concatenate | 3 elements | 405.8 | 208.7 | 1.94× faster |
| greater equal | 1,024 elements | 416.0 | 214.0 | 1.94× faster |
| integer less equal | 1,024 elements, int64 | 432.1 | 222.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 238.7 | 122.5 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| greater | 1,024 elements | 416.1 | 213.3 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 229,795.6 | 117,732.2 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 896.0 | 458.2 | 1.96× faster |
| integer greater equal | 1,024 elements, int64 | 438.2 | 223.8 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 662.5 | 338.3 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 367.8 | 187.7 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 701.2 | 357.8 | 1.96× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 394.5 | 201.3 | 1.96× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 395.0 | 201.5 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 8,000.0 | 1.96× faster |
| integer mod | 3 elements, int64 | 239.8 | 122.1 | 1.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 668.8 | 340.6 | 1.96× faster |
| power | 3 elements | 260.7 | 132.7 | 1.96× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,886.2 | 2,996.0 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 520.0 | 264.5 | 1.97× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 492.5 | 250.3 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 416.2 | 211.4 | 1.97× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 355.7 | 180.3 | 1.97× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,080.5 | 1,053.7 | 1.97× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,117.2 | 3,097.8 | 1.97× faster |
| less equal | 1,024 elements | 420.6 | 212.8 | 1.98× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,751.6 | 4,426.2 | 1.98× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 728.0 | 368.0 | 1.98× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 541.0 | 273.4 | 1.98× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 541.4 | 273.4 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 503.5 | 254.2 | 1.98× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,070.0 | 540.0 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 346.9 | 1.98× faster |
| subtract | 1,024 elements | 448.6 | 226.2 | 1.98× faster |
| array | 3 elements | 215.1 | 108.4 | 1.98× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,194.3 | 3,624.7 | 1.98× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,059.8 | 1,037.5 | 1.99× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,047.1 | 3,044.7 | 1.99× faster |
| Array method: astype | 3 elements | 232.2 | 116.9 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 473.5 | 238.3 | 1.99× faster |
| empty like | 3 elements | 213.3 | 107.2 | 1.99× faster |
| less | 1,024 elements | 421.9 | 211.9 | 1.99× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,816.1 | 6,435.3 | 1.99× faster |
| bitwise and | 1,024 elements | 509.2 | 255.7 | 1.99× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 588.3 | 295.3 | 1.99× faster |
| operator.xor | 1,024 elements | 499.5 | 250.8 | 1.99× faster |
| bitwise or | 1,024 elements | 537.1 | 269.6 | 1.99× faster |
| multiply | 1,024 elements | 450.9 | 226.2 | 1.99× faster |
| integer divmod | 3 elements, int64 | 545.7 | 273.7 | 1.99× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 397.3 | 199.2 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 803.9 | 403.1 | 1.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 662.5 | 332.0 | 2.00× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 418.2 | 209.5 | 2.00× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,479.2 | 740.7 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 417.0 | 208.5 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 482.3 | 241.0 | 2.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,788.3 | 4,890.2 | 2.00× faster |
| equal | 1,024 elements | 424.1 | 211.8 | 2.00× faster |
| minimum | 1,024 elements | 452.7 | 225.9 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 464.5 | 231.5 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 539.5 | 268.8 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 728.5 | 362.9 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 841.0 | 418.8 | 2.01× faster |
| fmin.different | 1,024 elements | 479.5 | 238.5 | 2.01× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 229,858.0 | 114,225.2 | 2.01× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 400.3 | 198.7 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 673.8 | 334.4 | 2.02× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,822.1 | 6,361.8 | 2.02× faster |
| integer operator.greater equal | 1,024 elements, int64 | 437.1 | 216.5 | 2.02× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 347.3 | 172.0 | 2.02× faster |
| arange: fractional step | 576 elements | 548.2 | 271.5 | 2.02× faster |
| fmax | 1,024 elements | 520.5 | 257.8 | 2.02× faster |
| Arguments: eye dtype | 512 × 3, int64 | 990.0 | 490.0 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 689.8 | 341.4 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,298.0 | 1,136.4 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 687.9 | 339.8 | 2.02× faster |
| pow | 3 elements | 256.0 | 126.3 | 2.03× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,223.3 | 1,096.9 | 2.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 8,689.4 | 4,283.6 | 2.03× faster |
| Output reuse: rint | 512 × 3, float64 | 399.5 | 196.8 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 723.4 | 356.3 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,600.0 | 2.03× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 427.0 | 210.0 | 2.03× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 362.5 | 178.3 | 2.03× faster |
| logical and | 3 elements | 245.8 | 120.9 | 2.03× faster |
| isinf | 1,024 elements | 413.5 | 203.3 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 511.5 | 251.3 | 2.04× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 389.5 | 191.3 | 2.04× faster |
| hypot | 3 elements | 243.3 | 119.4 | 2.04× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,423.5 | 51,684.7 | 2.04× faster |
| arange: descending float | 576 elements | 557.8 | 273.2 | 2.04× faster |
| arange: float stop | 576 elements | 516.0 | 252.8 | 2.04× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 368.5 | 180.5 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 240.0 | 2.04× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 349.8 | 171.2 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 528.0 | 258.5 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.2 | 251.2 | 2.04× faster |
| Arguments: bincount weights | 8 elements | 362.7 | 177.5 | 2.04× faster |
| bitwise invert | 3 elements | 213.0 | 104.2 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 480.5 | 235.0 | 2.04× faster |
| isscalar | 1,024 elements | 558.3 | 273.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 493.3 | 241.0 | 2.05× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,476.3 | 7,557.9 | 2.05× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,230.0 | 600.0 | 2.05× faster |
| integer remainder | 3 elements, int64 | 248.6 | 121.2 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 655.5 | 319.5 | 2.05× faster |
| square | 1,024 elements | 451.5 | 220.0 | 2.05× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 370.5 | 180.5 | 2.05× faster |
| Output reuse: sign | 512 × 3, float64 | 912.0 | 444.0 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 474.7 | 231.0 | 2.06× faster |
| integer add | 1,024 elements, int64 | 474.1 | 230.5 | 2.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 9,255.5 | 4,499.6 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 505.0 | 245.5 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 256.9 | 124.9 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,465.5 | 712.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,650.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 516.4 | 250.6 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 600.0 | 2.07× faster |
| square | 3 elements | 252.2 | 122.0 | 2.07× faster |
| Output reuse: isfinite | 512 × 3, float64 | 371.5 | 179.5 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 326.0 | 157.5 | 2.07× faster |
| arange: integer step | 576 elements | 569.0 | 274.7 | 2.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.8 | 211.7 | 2.07× faster |
| sign | 1,024 elements | 729.1 | 351.8 | 2.07× faster |
| integer operator.greater | 1,024 elements, int64 | 430.9 | 207.9 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,965.2 | 947.7 | 2.07× faster |
| trunc | 1,024 elements | 426.3 | 205.5 | 2.07× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 508.8 | 245.2 | 2.07× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 396.3 | 191.0 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 524.0 | 252.5 | 2.08× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,710.8 | 823.5 | 2.08× faster |
| isnan | 3 elements | 244.8 | 117.8 | 2.08× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 233,329.3 | 112,223.4 | 2.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,105.1 | 4,378.5 | 2.08× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 528.0 | 253.8 | 2.08× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 598,744.9 | 287,646.3 | 2.08× faster |
| Output reuse: divide | 512 × 3, float64 | 636.0 | 305.5 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,404.2 | 674.0 | 2.08× faster |
| signbit | 3 elements | 250.0 | 119.7 | 2.09× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,084.2 | 2,913.0 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 679.7 | 325.0 | 2.09× faster |
| absolute | 1,024 elements | 405.3 | 193.8 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,400.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 405.3 | 193.6 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 705.1 | 336.7 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 694.9 | 331.6 | 2.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 8,952.3 | 4,266.4 | 2.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,959.8 | 4,269.1 | 2.10× faster |
| isinf | 3 elements | 254.0 | 121.0 | 2.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,062.9 | 4,314.5 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 545.8 | 259.7 | 2.10× faster |
| integer operator.equal | 1,024 elements, int64 | 455.1 | 216.4 | 2.10× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,503.4 | 7,370.4 | 2.10× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,952.6 | 927.8 | 2.10× faster |
| isnan | 1,024 elements | 412.5 | 196.0 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,356.2 | 1,119.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 675.0 | 320.7 | 2.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,902.5 | 903.2 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 719.5 | 341.4 | 2.11× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 17,146.0 | 8,123.0 | 2.11× faster |
| isfinite | 3 elements | 257.0 | 121.8 | 2.11× faster |
| Arguments: fromiter count | 8 Python integers | 507.7 | 240.5 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 377.0 | 178.5 | 2.11× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,521.0 | 7,349.7 | 2.11× faster |
| Array method: astype | 1,024 elements | 477.8 | 226.2 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 229.2 | 108.5 | 2.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 689.1 | 325.8 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 475.5 | 224.7 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 693.0 | 327.3 | 2.12× faster |
| fmin | 1,024 elements | 544.5 | 257.0 | 2.12× faster |
| Output reuse: fmin | 512 × 3, float64 | 753.7 | 355.8 | 2.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 335.0 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 642.5 | 303.0 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 451.2 | 212.8 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 735.5 | 346.5 | 2.12× faster |
| absolute | 3 elements | 217.6 | 102.5 | 2.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,107.1 | 50,423.6 | 2.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 756.3 | 356.0 | 2.12× faster |
| in-place mod | 3 elements | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 684.0 | 321.9 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,018.0 | 949.6 | 2.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 676.6 | 318.4 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 837.9 | 394.1 | 2.13× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,918.8 | 902.3 | 2.13× faster |
| abs | 1,024 elements | 400.2 | 188.0 | 2.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,023.4 | 950.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 379.7 | 178.1 | 2.13× faster |
| not equal | 1,024 elements | 452.5 | 212.3 | 2.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,339.0 | 9,540.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 530.0 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,029.3 | 951.6 | 2.13× faster |
| fromiter | 3 elements | 443.5 | 207.7 | 2.13× faster |
| integer minimum | 3 elements, int64 | 238.8 | 111.8 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,458.2 | 1,150.0 | 2.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,033.2 | 4,223.0 | 2.14× faster |
| isscalar | 3 elements | 571.2 | 266.7 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 256.3 | 2.14× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 333,712.8 | 155,671.8 | 2.14× faster |
| minimum | 3 elements | 243.6 | 113.6 | 2.14× faster |
| sign | 3 elements | 220.1 | 102.6 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 354.0 | 165.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,387.9 | 1,112.9 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,521.1 | 1,173.4 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 677.0 | 314.8 | 2.15× faster |
| rint | 3 elements | 246.2 | 114.5 | 2.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 657.8 | 305.5 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.4 | 1,094.5 | 2.15× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 692.2 | 321.1 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,421.1 | 1,122.7 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,400.0 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,394.5 | 1,108.6 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 665.2 | 307.8 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 9,300.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.7 | 107.2 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 430.0 | 2.16× faster |
| integer abs | 3 elements, int64 | 213.5 | 98.6 | 2.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,895.2 | 1,799.7 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 239.2 | 110.3 | 2.17× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,152.5 | 2,835.0 | 2.17× faster |
| empty like | 1,024 elements | 242.0 | 111.5 | 2.17× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,730.0 | 2,640.0 | 2.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,888.2 | 1,790.6 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 701.6 | 323.0 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 694.5 | 319.5 | 2.17× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 161.0 | 2.17× faster |
| invert | 3 elements | 224.6 | 103.3 | 2.17× faster |
| bitwise not | 3 elements | 228.1 | 104.9 | 2.17× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 6,086.9 | 2,798.9 | 2.17× faster |
| right shift | 1,024 elements | 565.1 | 259.5 | 2.18× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 828.5 | 380.5 | 2.18× faster |
| signbit | 1,024 elements | 382.3 | 175.5 | 2.18× faster |
| Output reuse: add | 1,024 elements, packed float64 | 421.5 | 193.5 | 2.18× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 408.5 | 187.5 | 2.18× faster |
| integer negative | 3 elements, int64 | 215.3 | 98.8 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,073.0 | 950.8 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,952.3 | 895.3 | 2.18× faster |
| Arguments: unravel index order | 8 coordinates, F order | 705.5 | 323.5 | 2.18× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,512.5 | 21,318.7 | 2.18× faster |
| integer not equal | 1,024 elements, int64 | 486.6 | 223.0 | 2.18× faster |
| Output reuse: radians | 8 × 3, float64 | 219.2 | 100.3 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 374.2 | 171.1 | 2.19× faster |
| column stack | 1,024 elements | 1,756.2 | 801.5 | 2.19× faster |
| ndim | 3 elements | 160.0 | 73.0 | 2.19× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 244.0 | 111.2 | 2.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 695.3 | 316.8 | 2.19× faster |
| maximum | 3 elements | 247.9 | 112.8 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,921.7 | 2,691.4 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 623.4 | 283.2 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 578.5 | 262.5 | 2.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,910.3 | 1,773.8 | 2.20× faster |
| fabs | 3 elements | 247.3 | 112.0 | 2.21× faster |
| unravel index | 3 elements | 559.8 | 253.5 | 2.21× faster |
| size | 3 elements | 197.7 | 89.5 | 2.21× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,955.5 | 2,692.2 | 2.21× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,033.8 | 919.0 | 2.21× faster |
| trunc | 3 elements | 238.5 | 107.7 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 529.5 | 239.0 | 2.22× faster |
| isfinite | 1,024 elements | 409.5 | 184.8 | 2.22× faster |
| floor | 1,024 elements | 429.3 | 193.4 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,077.3 | 935.9 | 2.22× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,706.2 | 1,669.6 | 2.22× faster |
| integer absolute | 3 elements, int64 | 219.3 | 98.8 | 2.22× faster |
| ndim | 1,024 elements | 161.0 | 72.5 | 2.22× faster |
| negative | 1,024 elements | 409.0 | 184.1 | 2.22× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 408.3 | 183.7 | 2.22× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,968.1 | 885.8 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,977.3 | 889.8 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 545.3 | 245.3 | 2.22× faster |
| ceil | 1,024 elements | 428.0 | 192.4 | 2.22× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 245.2 | 110.2 | 2.22× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 443,002.1 | 199,088.3 | 2.23× faster |
| Output reuse: greater | 512 × 3, float64 | 533.0 | 239.5 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,080.9 | 934.4 | 2.23× faster |
| size | 1,024 elements | 200.0 | 89.7 | 2.23× faster |
| operator.floordiv | 3 elements | 262.3 | 117.6 | 2.23× faster |
| left shift | 1,024 elements | 534.4 | 239.6 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,713.2 | 3,006.4 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,000.8 | 895.7 | 2.23× faster |
| negative | 3 elements | 217.2 | 97.2 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 534.0 | 239.0 | 2.23× faster |
| Output reuse: add | 512 × 3, float64 | 601.7 | 269.3 | 2.23× faster |
| 3D vector absolute value | pre-existing rows | 216.4 | 96.8 | 2.24× faster |
| rint | 1,024 elements | 447.2 | 199.8 | 2.24× faster |
| Array protocol: unpickle | 3 int64 elements | 2,473.2 | 1,104.4 | 2.24× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,184.6 | 1,421.3 | 2.24× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,140.0 | 954.7 | 2.24× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 770.0 | 343.2 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 4,900.0 | 2.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 384.5 | 171.3 | 2.25× faster |
| arange | 3 elements | 278.4 | 123.9 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 713.7 | 317.6 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 9,700.0 | 2.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 535.5 | 238.2 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,135.9 | 949.6 | 2.25× faster |
| Output reuse: clip | 512 × 3, float64 | 1,695.0 | 753.5 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 545.7 | 242.6 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 250.0 | 2.25× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,590.0 | 1,595.0 | 2.25× faster |
| Array method: min | 1,024 elements | 512.4 | 227.6 | 2.25× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,921.4 | 2,629.2 | 2.25× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,958.8 | 869.5 | 2.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,948.9 | 1,752.3 | 2.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 386.5 | 171.5 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,850.0 | 2.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 222.0 | 98.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 734.8 | 325.8 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,011.3 | 891.4 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 617.6 | 273.4 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 739.8 | 327.3 | 2.26× faster |
| Arguments: ones dtype | 512 × 3, int64 | 995.0 | 440.0 | 2.26× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 255.0 | 112.7 | 2.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 623.4 | 275.0 | 2.27× faster |
| reshape | 1,024 elements | 510.7 | 225.2 | 2.27× faster |
| Output reuse: invert | 512 × 3, int64 | 542.5 | 239.2 | 2.27× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,616.5 | 6,887.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 211.9 | 93.5 | 2.27× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,961.1 | 864.3 | 2.27× faster |
| sqrt | 3 elements | 212.0 | 93.3 | 2.27× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,703.8 | 748.8 | 2.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 697.3 | 306.3 | 2.28× faster |
| logical not | 3 elements | 222.3 | 97.6 | 2.28× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,300.0 | 1,010.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 203.2 | 89.3 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 563.8 | 247.5 | 2.28× faster |
| integer operator.add | 1,024 elements, int64 | 496.2 | 217.8 | 2.28× faster |
| integer operator.not equal | 1,024 elements, int64 | 492.6 | 216.2 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 484.3 | 212.5 | 2.28× faster |
| Output reuse: less | 512 × 3, float64 | 544.3 | 238.8 | 2.28× faster |
| abs | 3 elements | 218.1 | 95.6 | 2.28× faster |
| Array method: max | 1,024 elements | 496.2 | 217.5 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 678.5 | 296.9 | 2.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 455.0 | 2.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,999.5 | 874.5 | 2.29× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,055.0 | 898.2 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 635.5 | 277.7 | 2.29× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 287,964.5 | 125,832.5 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 216.5 | 94.6 | 2.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,805.5 | 2,533.3 | 2.29× faster |
| atleast 2d | 1,024 elements | 372.0 | 162.2 | 2.29× faster |
| atleast 1d | 3 elements | 205.2 | 89.5 | 2.29× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,470.0 | 1,512.5 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 273.1 | 118.9 | 2.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 570.0 | 2.30× faster |
| copysign | 1,024 elements | 788.8 | 343.0 | 2.30× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 287,091.2 | 124,792.7 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 625.8 | 271.9 | 2.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 539.8 | 234.4 | 2.30× faster |
| divide | 3 elements | 235.4 | 102.2 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 623.0 | 270.3 | 2.30× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,156.5 | 2,669.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 4,400.0 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 546.5 | 236.7 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 723.8 | 313.3 | 2.31× faster |
| positive | 3 elements | 217.4 | 94.1 | 2.31× faster |
| logical and | 1,024 elements | 773.9 | 334.9 | 2.31× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,503.2 | 3,677.6 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 689.1 | 297.7 | 2.31× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,772.0 | 1,629.2 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 729.3 | 314.8 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 408.0 | 176.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 452.8 | 195.2 | 2.32× faster |
| Arguments: eye dtype | 8 × 3, int64 | 806.8 | 347.8 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.9 | 238.7 | 2.32× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 488,995.1 | 210,463.8 | 2.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,297.7 | 1,419.1 | 2.32× faster |
| operator.right shift | 1,024 elements | 593.4 | 255.3 | 2.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 574.7 | 247.2 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 639.5 | 275.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 566.8 | 243.8 | 2.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,909.7 | 6,840.0 | 2.33× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 246.0 | 105.8 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 453.9 | 195.1 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,567.7 | 3,246.2 | 2.33× faster |
| integer operator.negative | 1,024 elements, int64 | 447.2 | 191.8 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 693.4 | 297.3 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 766.4 | 328.5 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.2 | 243.0 | 2.33× faster |
| result type | 3 elements | 164.6 | 70.5 | 2.34× faster |
| ceil | 3 elements | 227.9 | 97.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,700.0 | 5,000.0 | 2.34× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,710.5 | 2,012.0 | 2.34× faster |
| atleast 2d | 3 elements | 378.7 | 161.7 | 2.34× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,934.1 | 158,789.8 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 230.5 | 2.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,000.2 | 853.5 | 2.34× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,817.0 | 5,468.7 | 2.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 344.8 | 147.0 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.5 | 228.1 | 2.35× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,096.2 | 3,022.7 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 548.4 | 233.6 | 2.35× faster |
| true divide | 3 elements | 235.3 | 100.1 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,189.5 | 931.2 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.8 | 231.2 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 529.3 | 225.0 | 2.35× faster |
| logical xor | 3 elements | 243.0 | 103.3 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 761.3 | 323.4 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 633.2 | 268.7 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.7 | 242.2 | 2.36× faster |
| result type | 1,024 elements | 164.5 | 69.8 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 445.0 | 2.36× faster |
| logical or | 1,024 elements | 765.7 | 324.2 | 2.36× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,719.1 | 3,691.8 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 542.6 | 229.7 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,480.9 | 1,049.6 | 2.36× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,488.5 | 1,474.8 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 563.7 | 238.3 | 2.37× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,747.7 | 2,006.8 | 2.37× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,845.6 | 1,625.2 | 2.37× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,253.0 | 1,373.1 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 776.2 | 327.3 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 597.3 | 251.6 | 2.37× faster |
| Output reuse: concatenate | 8 × 3, float64 | 471.0 | 198.3 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 243.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 722.3 | 303.9 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 637.1 | 268.0 | 2.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,320.0 | 555.0 | 2.38× faster |
| Output reuse: floor divide | 8 × 3, float64 | 430.0 | 180.7 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 720.7 | 302.7 | 2.38× faster |
| operator.left shift | 1,024 elements | 568.3 | 238.7 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 541.4 | 227.3 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| integer positive | 1,024 elements, int64 | 462.5 | 194.1 | 2.38× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 503.5 | 211.2 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 434.0 | 182.0 | 2.38× faster |
| copysign | 3 elements | 273.8 | 114.8 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 683.6 | 286.3 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 236.3 | 99.0 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 666.8 | 278.9 | 2.39× faster |
| add | 3 elements | 255.9 | 107.0 | 2.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 1,003.1 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 534.4 | 223.4 | 2.39× faster |
| column stack | 3 elements | 1,239.2 | 517.7 | 2.39× faster |
| integer pow | 3 elements, int64 | 238.9 | 99.8 | 2.39× faster |
| subtract | 3 elements | 243.4 | 101.6 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 680.0 | 283.7 | 2.40× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,053.3 | 439.5 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 624.2 | 260.2 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 999.6 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| integer greater equal | 3 elements, int64 | 245.2 | 102.1 | 2.40× faster |
| bincount | 3 elements | 257.5 | 107.2 | 2.40× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,842.9 | 7,425.6 | 2.40× faster |
| frombuffer | 1,024 elements | 235.3 | 97.7 | 2.41× faster |
| fmax | 3 elements | 281.8 | 117.0 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 256.3 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,281.2 | 945.3 | 2.41× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,928.5 | 3,697.5 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 235.9 | 2.42× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,890.9 | 3,680.6 | 2.42× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,095.2 | 3,765.1 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| floor | 3 elements | 230.1 | 95.2 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,197.7 | 908.6 | 2.42× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,095.0 | 4,580.2 | 2.42× faster |
| operator.divmod | 1,024 elements | 1,940.0 | 800.8 | 2.42× faster |
| integer power | 3 elements, int64 | 240.9 | 99.3 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,295.3 | 946.1 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 392.3 | 161.5 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,180.5 | 897.7 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 234.3 | 96.4 | 2.43× faster |
| fmin | 3 elements | 285.2 | 117.3 | 2.43× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 16,871.2 | 6,932.5 | 2.43× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,169.2 | 2,531.1 | 2.44× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,517.0 | 1,441.8 | 2.44× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,845.2 | 3,625.2 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 391.0 | 160.0 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.5 | 236.7 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.8 | 228.9 | 2.45× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 632.4 | 258.6 | 2.45× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,964.6 | 802.8 | 2.45× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 865.2 | 353.5 | 2.45× faster |
| frombuffer | 3 elements | 238.3 | 97.2 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 423.0 | 172.7 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,523.0 | 1,029.7 | 2.45× faster |
| Output reuse: sqrt | 8 × 3, float64 | 204.0 | 83.3 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 915.5 | 373.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,209.3 | 491.9 | 2.46× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 636.7 | 259.0 | 2.46× faster |
| around.decimals | 3 elements | 1,636.0 | 665.2 | 2.46× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,920.9 | 3,622.0 | 2.46× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,340.0 | 950.0 | 2.46× faster |
| logical or | 3 elements | 256.8 | 104.2 | 2.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,689.5 | 9,607.0 | 2.47× faster |
| searchsorted | 1,024 elements | 9,240.5 | 3,745.8 | 2.47× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,725.0 | 6,373.2 | 2.47× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 691.5 | 280.2 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 588.5 | 238.5 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 620.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,700.0 | 2.47× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,579.7 | 4,689.7 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 1,936.9 | 783.9 | 2.47× faster |
| multiply | 3 elements | 242.8 | 98.3 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.0 | 225.4 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.8 | 229.3 | 2.47× faster |
| diag | 32 elements | 1,043.3 | 422.0 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 610.5 | 246.9 | 2.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 574.6 | 232.0 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,744.9 | 703.9 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,241.8 | 903.9 | 2.48× faster |
| integer add | 3 elements, int64 | 243.0 | 98.0 | 2.48× faster |
| Output reuse: square | 8 × 3, float64 | 207.7 | 83.8 | 2.48× faster |
| unravel index | 1,024 elements | 1,971.7 | 794.7 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 254.7 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,346.1 | 945.3 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,326.2 | 937.1 | 2.48× faster |
| copy | 1,024 elements | 487.5 | 196.3 | 2.48× faster |
| bitwise not | 1,024 elements | 475.9 | 191.5 | 2.48× faster |
| floor divide | 3 elements | 249.8 | 100.4 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 234.3 | 94.1 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 731.2 | 293.7 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 653.5 | 262.5 | 2.49× faster |
| divmod | 1,024 elements | 5,256.5 | 2,111.2 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 543.0 | 218.0 | 2.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 621.1 | 249.2 | 2.49× faster |
| greater equal | 3 elements | 248.0 | 99.3 | 2.50× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,561.7 | 5,425.2 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 236.9 | 94.8 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,499.5 | 4,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 300.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,761.7 | 704.3 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 649.2 | 259.4 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 649.6 | 259.4 | 2.50× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,851.5 | 3,533.6 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,386.7 | 951.6 | 2.51× faster |
| arange: fractional step | 10,000 elements | 3,701.3 | 1,475.0 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 657.0 | 261.7 | 2.51× faster |
| arange: integer step float dtype | 10,000 elements | 3,715.8 | 1,479.7 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 585.2 | 232.8 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.8 | 189.9 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,527.7 | 1,004.3 | 2.52× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,930.6 | 767.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.8 | 288.3 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 502.4 | 199.5 | 2.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,212.9 | 1,275.8 | 2.52× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 512.5 | 203.5 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,405.5 | 954.7 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 931.6 | 369.1 | 2.52× faster |
| operator.floordiv | 1,024 elements | 1,237.2 | 490.2 | 2.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 400.0 | 2.53× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,867.7 | 1,927.3 | 2.53× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,668.1 | 2,639.6 | 2.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 420.0 | 166.2 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 757.7 | 299.7 | 2.53× faster |
| integer less equal | 3 elements, int64 | 241.1 | 95.2 | 2.53× faster |
| full | 1,024 elements | 738.5 | 291.8 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.8 | 952.0 | 2.53× faster |
| round.decimals | 3 elements | 1,679.7 | 663.2 | 2.53× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,731.0 | 1,078.2 | 2.53× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,670.7 | 3,423.2 | 2.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 759.2 | 299.7 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.5 | 218.4 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,430.1 | 2,531.8 | 2.54× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,159.1 | 1,243.1 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,600.0 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.5 | 214.1 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 644.1 | 253.1 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 673.0 | 264.5 | 2.55× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,683.7 | 3,411.9 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 634.4 | 249.2 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.7 | 223.4 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 640.6 | 251.6 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,200.0 | 2.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,268.4 | 1,282.8 | 2.55× faster |
| round.decimals | 1,024 elements | 2,339.2 | 917.5 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.1 | 213.3 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.2 | 218.0 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 540.6 | 211.7 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,350.0 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,965.0 | 1,160.0 | 2.56× faster |
| bitwise invert | 1,024 elements | 469.7 | 183.7 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 653.1 | 255.5 | 2.56× faster |
| integer not equal | 3 elements, int64 | 254.0 | 99.3 | 2.56× faster |
| integer greater | 3 elements, int64 | 242.8 | 94.9 | 2.56× faster |
| nanmin | 1,024 elements, finite/NaN | 1,911.2 | 747.0 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.8 | 212.5 | 2.56× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,508.7 | 47,050.7 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.4 | 241.4 | 2.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 735.3 | 287.0 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 578.5 | 225.8 | 2.56× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,802.5 | 1,874.3 | 2.56× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,404.5 | 2,498.7 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.9 | 284.4 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 384.8 | 150.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,950.0 | 1,150.0 | 2.57× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,840.7 | 1,495.9 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 635.9 | 247.7 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.2 | 217.2 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 594.9 | 231.2 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 433.2 | 168.4 | 2.57× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,671.8 | 2,981.0 | 2.57× faster |
| integer less | 3 elements, int64 | 254.5 | 98.9 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.9 | 211.7 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,000.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 384.4 | 149.2 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.9 | 240.6 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 3,900.0 | 2.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,980.3 | 768.3 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,150.0 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 480.2 | 186.2 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,269.5 | 879.7 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,600.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 513.5 | 198.8 | 2.58× faster |
| not equal | 3 elements | 246.4 | 95.2 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 218.0 | 2.59× faster |
| Arguments: array dtype | 512 × 3, int64 | 87,335.0 | 33,725.0 | 2.59× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,009.7 | 46,712.5 | 2.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 564.8 | 218.0 | 2.59× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,824.9 | 3,405.3 | 2.59× faster |
| invert | 1,024 elements | 478.7 | 184.7 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 682.4 | 263.3 | 2.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 212.3 | 81.8 | 2.60× faster |
| greater | 3 elements | 246.7 | 95.0 | 2.60× faster |
| less | 3 elements | 247.3 | 95.2 | 2.60× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,917.5 | 40,365.4 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,459.8 | 946.1 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,000.0 | 2.60× faster |
| equal | 3 elements | 247.1 | 94.9 | 2.60× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,403.3 | 74,637.8 | 2.60× faster |
| Output reuse: sign | 8 × 3, float64 | 228.7 | 87.7 | 2.61× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,994.8 | 3,450.2 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 686.7 | 263.3 | 2.61× faster |
| bitwise xor | 3 elements | 251.8 | 96.5 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.2 | 243.0 | 2.61× faster |
| less equal | 3 elements | 248.4 | 95.0 | 2.62× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,673.0 | 2,549.3 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,200.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 631.2 | 241.0 | 2.62× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,232.8 | 40,547.4 | 2.62× faster |
| bool | scalar 1,024 | 196.5 | 75.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,355.1 | 898.8 | 2.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,046.6 | 39,321.2 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 663.7 | 253.1 | 2.62× faster |
| shape | 3 elements | 182.3 | 69.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 261.7 | 2.63× faster |
| arange: descending float | 10,000 elements | 3,742.5 | 1,422.5 | 2.63× faster |
| 2D vector negation | pre-existing rows | 236.5 | 89.9 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| reshape | 3 elements | 550.8 | 209.2 | 2.63× faster |
| 3D vector negation | pre-existing rows | 237.8 | 90.3 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 245.5 | 93.2 | 2.63× faster |
| integer multiply | 3 elements, int64 | 238.5 | 90.5 | 2.64× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,160.0 | 440.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,600.0 | 2.64× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,338.2 | 885.7 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.5 | 251.6 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.7 | 247.7 | 2.64× faster |
| shape | 1,024 elements | 181.7 | 68.8 | 2.64× faster |
| bitwise or | 3 elements | 240.6 | 91.0 | 2.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,921.1 | 726.3 | 2.65× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 98,294.6 | 37,126.3 | 2.65× faster |
| Array method: prod | 3 elements | 433.7 | 163.7 | 2.65× faster |
| mod | 3 elements | 249.4 | 94.1 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,381.6 | 897.7 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,503.9 | 942.2 | 2.66× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,838.7 | 3,324.8 | 2.66× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,593.0 | 2,479.8 | 2.66× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 98,252.9 | 36,938.5 | 2.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,095.0 | 4,920.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 210.2 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 680.1 | 255.5 | 2.66× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,376.2 | 2,392.6 | 2.66× faster |
| integer equal | 3 elements, int64 | 253.2 | 95.0 | 2.67× faster |
| transpose | 16 × 64 | 316.0 | 118.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| Array protocol: pickle | 3 int64 elements | 4,049.2 | 1,518.2 | 2.67× faster |
| 3D vector unary plus | pre-existing rows | 247.4 | 92.7 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,407.8 | 902.3 | 2.67× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 98,996.7 | 37,066.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.7 | 239.1 | 2.67× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,183.7 | 2,688.7 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 243.8 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,300.0 | 2.67× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,852.1 | 3,308.5 | 2.68× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,829.1 | 71,298.9 | 2.68× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,868.5 | 5,926.5 | 2.68× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,623.6 | 2,473.7 | 2.68× faster |
| bool | scalar 3 | 199.5 | 74.5 | 2.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,925.0 | 5,200.0 | 2.68× faster |
| bitwise and | 3 elements | 243.7 | 90.9 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,339.8 | 873.0 | 2.68× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 470.0 | 175.3 | 2.68× faster |
| around.decimals | 1,024 elements | 2,303.7 | 859.0 | 2.68× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,926.4 | 36,479.0 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,307.0 | 1,602.7 | 2.69× faster |
| diag | 3 elements | 822.5 | 306.0 | 2.69× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 405.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 935.9 | 347.7 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| ones | 1,024 elements | 820.0 | 304.6 | 2.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,085.0 | 5,230.0 | 2.69× faster |
| diagonal | 32 × 32 | 536.8 | 199.2 | 2.69× faster |
| transpose | 1 × 3 | 318.2 | 118.0 | 2.70× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,385.0 | 72,056.9 | 2.70× faster |
| left shift | 3 elements | 240.8 | 89.3 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,984.7 | 735.5 | 2.70× faster |
| integer subtract | 3 elements, int64 | 240.4 | 89.1 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| remainder | 3 elements | 253.2 | 93.8 | 2.70× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,654.6 | 69,865.4 | 2.70× faster |
| nonzero | 3 elements | 432.2 | 160.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,700.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,400.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 440.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,400.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,335.8 | 862.2 | 2.71× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,291.8 | 1,583.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| diagonal | 1 × 3 | 543.8 | 200.0 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,110.0 | 2,615.0 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 601.2 | 221.1 | 2.72× faster |
| Output reuse: floor | 8 × 3, float64 | 208.7 | 76.8 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,010.5 | 69,450.1 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 239.8 | 2.72× faster |
| Array method: max | 3 elements | 357.6 | 131.3 | 2.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,407.7 | 1,617.2 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| arange: integer step | 10,000 elements | 3,404.7 | 1,248.2 | 2.73× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,548.6 | 2,399.9 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,369.5 | 868.4 | 2.73× faster |
| Output reuse: ceil | 8 × 3, float64 | 208.2 | 76.2 | 2.73× faster |
| Output reuse: positive | 8 × 3, float64 | 222.7 | 81.5 | 2.73× faster |
| Output reuse: negative | 8 × 3, float64 | 220.7 | 80.8 | 2.73× faster |
| eye | 2 × 2 | 764.3 | 279.2 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.6 | 240.6 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 419.9 | 153.1 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 223.0 | 2.74× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,300.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,550.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: rint | 8 × 3, float64 | 214.5 | 78.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| outer | 1,024 elements | 6,682.2 | 2,426.7 | 2.75× faster |
| Output reuse: abs | 8 × 3, float64 | 220.5 | 80.0 | 2.76× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,165.1 | 70,805.7 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.2 | 248.4 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 692.2 | 250.8 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.6 | 238.3 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.0 | 234.4 | 2.77× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,042.9 | 3,993.1 | 2.77× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 9,125.0 | 3,299.1 | 2.77× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 9,003.6 | 3,254.2 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| full like | 1,024 elements | 905.8 | 327.0 | 2.77× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,869.0 | 5,355.7 | 2.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 704.5 | 253.7 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.0 | 105.5 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 687.9 | 247.7 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 899.9 | 2.78× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,827.5 | 6,412.7 | 2.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.3 | 95.0 | 2.78× faster |
| arange | 1,024 elements | 615.2 | 221.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,430.1 | 872.7 | 2.78× faster |
| eye | 32 × 32 | 1,089.7 | 391.3 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,555.9 | 917.6 | 2.79× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,291.4 | 4,051.9 | 2.79× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.7 | 75.2 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,562.9 | 918.8 | 2.79× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,605.2 | 2,367.6 | 2.79× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,382.4 | 1,212.3 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.5 | 911.3 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,450.0 | 4,100.0 | 2.79× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,203.5 | 2,932.0 | 2.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.2 | 73.0 | 2.80× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,109.0 | 91,869.5 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 706.7 | 252.3 | 2.80× faster |
| Output reuse: isfinite | 8 × 3, float64 | 217.2 | 77.5 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.3 | 75.0 | 2.80× faster |
| Output reuse: invert | 8 × 3, int64 | 205.5 | 73.3 | 2.81× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,122.1 | 1,825.3 | 2.81× faster |
| Array method: min | 3 elements | 388.5 | 138.4 | 2.81× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,776.7 | 2,412.4 | 2.81× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,745.2 | 621.2 | 2.81× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,960.6 | 697.8 | 2.81× faster |
| Array method: all | 1,024 elements | 804.3 | 285.9 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,210.0 | 430.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,668.0 | 947.7 | 2.82× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 710.5 | 252.0 | 2.82× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,215.0 | 430.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.5 | 898.4 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.8 | 898.4 | 2.83× faster |
| vstack | 1,024 elements | 1,667.2 | 589.7 | 2.83× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,527.7 | 2,308.8 | 2.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,309.7 | 463.2 | 2.83× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,281.7 | 807.0 | 2.83× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,073.0 | 1,440.0 | 2.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.0 | 94.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| Array method: any | 3 elements | 733.5 | 259.2 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,491.0 | 880.1 | 2.83× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,485.1 | 90,962.3 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.7 | 227.3 | 2.83× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,344.0 | 1,533.6 | 2.83× faster |
| count nonzero | 3 elements | 220.2 | 77.8 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,050.0 | 4,600.0 | 2.84× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,702.2 | 2,362.0 | 2.84× faster |
| floor divide | 1,024 elements | 4,866.9 | 1,712.6 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.8 | 228.1 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,551.2 | 896.9 | 2.84× faster |
| 3D vector subtraction | pre-existing rows | 264.4 | 93.0 | 2.84× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,161.2 | 1,110.8 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,900.0 | 2.85× faster |
| 3D vector addition | pre-existing rows | 264.2 | 92.8 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 330.0 | 2.85× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 9,084.2 | 3,188.8 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,000.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 265.4 | 93.1 | 2.85× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,993.4 | 1,749.5 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,796.1 | 979.3 | 2.86× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,164.7 | 1,108.1 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| fmin.different | 3 elements | 258.7 | 90.5 | 2.86× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 186,553.4 | 65,245.4 | 2.86× faster |
| right shift | 3 elements | 253.8 | 88.8 | 2.86× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,127.0 | 743.5 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,050.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 5,900.0 | 2.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 388.5 | 135.6 | 2.87× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,347.5 | 1,515.1 | 2.87× faster |
| Output reuse: sum | 512 × 3, float64 | 4,693.5 | 1,634.5 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,477.7 | 862.1 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,750.0 | 1,650.0 | 2.88× faster |
| 3D vector component-wise division | pre-existing rows | 271.9 | 94.4 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,787.5 | 620.3 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| logical and: int64 / float scalar first | 576 elements | 1,046.3 | 362.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,683.0 | 1,273.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,622.7 | 906.2 | 2.89× faster |
| 2D vector addition | pre-existing rows | 266.9 | 92.2 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,488.3 | 859.0 | 2.90× faster |
| integer operator.greater equal | 3 elements, int64 | 267.2 | 92.2 | 2.90× faster |
| 2D vector subtraction | pre-existing rows | 270.0 | 93.1 | 2.90× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,311.0 | 1,484.6 | 2.90× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,519.0 | 1,554.3 | 2.91× faster |
| flip | 1,024 elements | 347.0 | 119.2 | 2.91× faster |
| logical and: int64 / float scalar | 576 elements | 1,048.7 | 360.3 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,400.0 | 4,600.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,100.0 | 2.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 186,530.9 | 63,996.6 | 2.91× faster |
| integer operator.equal | 3 elements, int64 | 278.8 | 95.6 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,118.5 | 1,412.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 4,350.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,350.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 265.2 | 90.8 | 2.92× faster |
| Output reuse: fabs | 8 × 3, float64 | 223.5 | 76.5 | 2.92× faster |
| Output reuse: trunc | 8 × 3, float64 | 207.7 | 71.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,400.0 | 2.93× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,356.2 | 803.5 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,300.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| copy | 3 elements | 309.2 | 105.3 | 2.94× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,131.8 | 725.5 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 695.7 | 236.7 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,667.2 | 907.0 | 2.94× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,019.6 | 64,882.6 | 2.94× faster |
| integer operator.less equal | 3 elements, int64 | 271.7 | 92.2 | 2.95× faster |
| arange: float dtype | 576 elements | 498.0 | 169.0 | 2.95× faster |
| flip | 3 elements | 348.0 | 118.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 4,300.0 | 2.95× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,176.7 | 1,412.2 | 2.96× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 387.5 | 131.0 | 2.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 983.3 | 332.2 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 543.4 | 183.6 | 2.96× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,971.3 | 666.0 | 2.96× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,133.5 | 720.2 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,124.6 | 716.8 | 2.96× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,625.5 | 885.5 | 2.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,522.0 | 513.3 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,300.0 | 2.97× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 110,923.2 | 37,402.5 | 2.97× faster |
| random.rand | 3 elements | 445.5 | 150.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,710.0 | 3,265.0 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 235.2 | 2.98× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,289.3 | 6,476.0 | 2.98× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,985.7 | 1,337.5 | 2.98× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,350.7 | 6,490.2 | 2.98× faster |
| integer operator.multiply | 3 elements, int64 | 263.3 | 88.3 | 2.98× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 420.0 | 2.99× faster |
| sort | 3 elements, non-monotonic | 614.2 | 205.5 | 2.99× faster |
| squeeze | 1 × 3 | 242.2 | 81.0 | 2.99× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 399.0 | 133.2 | 2.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 631.2 | 210.5 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,390.2 | 5,120.0 | 3.01× faster |
| integer operator.not equal | 3 elements, int64 | 277.3 | 92.2 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 232.8 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.8 | 734.4 | 3.01× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 194,678.3 | 64,686.1 | 3.01× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.6 | 88.3 | 3.01× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,507.5 | 1,165.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,050.0 | 4,000.0 | 3.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 826.0 | 274.0 | 3.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,217.7 | 1,067.1 | 3.02× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,959.8 | 649.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,250.0 | 3.02× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,414.9 | 1,128.8 | 3.03× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,938.6 | 640.8 | 3.03× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 387.3 | 127.8 | 3.03× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 110,791.7 | 36,545.0 | 3.03× faster |
| int64 | scalar 3 | 224.5 | 74.0 | 3.03× faster |
| operator.left shift | 3 elements | 269.1 | 88.6 | 3.04× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,090.3 | 359.0 | 3.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,028.0 | 667.5 | 3.04× faster |
| intp | scalar 1,024 | 224.3 | 73.7 | 3.04× faster |
| fliplr | 1,024 elements | 284.7 | 93.5 | 3.05× faster |
| integer operator.add | 3 elements, int64 | 263.9 | 86.6 | 3.05× faster |
| frombuffer.offset | 1,024 elements | 437.2 | 143.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,197.7 | 1,048.6 | 3.05× faster |
| int64 | scalar 1,024 | 225.0 | 73.7 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| fliplr | 3 elements | 286.2 | 93.7 | 3.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,129.7 | 2,658.7 | 3.06× faster |
| operator.xor | 3 elements | 267.1 | 87.3 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,270.5 | 1,394.5 | 3.06× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,133.2 | 1,022.0 | 3.07× faster |
| interp.periodic | 1,024 elements | 26,240.2 | 8,558.0 | 3.07× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 373.5 | 121.8 | 3.07× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.5 | 178.1 | 3.07× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,094.4 | 3,941.3 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,800.8 | 586.7 | 3.07× faster |
| frombuffer.offset | 3 elements | 442.5 | 144.0 | 3.07× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,932.5 | 5,184.7 | 3.07× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,084.5 | 352.7 | 3.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,226.0 | 34,195.4 | 3.08× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,585.9 | 15,767.7 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,220.2 | 1,044.3 | 3.08× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,003.9 | 1,620.6 | 3.09× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,097.8 | 1,002.8 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 640.0 | 3.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.1 | 86.2 | 3.10× faster |
| normalize | 1,024 elements | 2,115.4 | 682.7 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,335.3 | 430.6 | 3.10× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,320.7 | 1,068.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,350.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,687.9 | 863.7 | 3.11× faster |
| Array protocol: iter | 3 int64 elements | 454.4 | 145.8 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,972.3 | 953.1 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| operator.right shift | 3 elements | 269.6 | 86.2 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,350.5 | 431.0 | 3.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,205.4 | 1,021.8 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,973.4 | 628.5 | 3.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,967.8 | 626.5 | 3.14× faster |
| logical xor | 1,024 elements | 869.7 | 276.7 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,007.0 | 638.3 | 3.14× faster |
| intp | scalar 3 | 231.3 | 73.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| trace | 32 × 32 | 792.5 | 251.5 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,459.9 | 1,097.3 | 3.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,980.9 | 626.6 | 3.16× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,092.7 | 34,189.6 | 3.16× faster |
| ix | 1,024 elements | 1,635.1 | 516.8 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 414.0 | 130.5 | 3.17× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,949.8 | 614.0 | 3.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,995.7 | 942.2 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,236.3 | 701.6 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,050.0 | 3.19× faster |
| matmul | 3 elements | 454.7 | 142.4 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 541.4 | 169.5 | 3.19× faster |
| Arguments: take clip | 512 × 3, float64 | 1,980.0 | 620.0 | 3.19× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,470.3 | 43,927.2 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.6 | 169.5 | 3.20× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 138,097.0 | 43,145.3 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,917.2 | 598.8 | 3.20× faster |
| Array protocol: repr | 1,024 int64 elements | 17,524.5 | 5,455.9 | 3.21× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,137.9 | 1,599.3 | 3.21× faster |
| count nonzero | 1,024 elements | 509.2 | 158.5 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 345.5 | 107.5 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 345.5 | 107.5 | 3.21× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 10,994.7 | 3,420.2 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 5,000.0 | 3.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,209.4 | 685.9 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,216.4 | 686.7 | 3.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,849.6 | 882.8 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,400.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| array equiv | 1,024 elements | 1,413.7 | 437.5 | 3.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,116.0 | 654.7 | 3.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.4 | 216.4 | 3.24× faster |
| fromiter | 1,024 elements | 13,609.5 | 4,204.0 | 3.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.2 | 177.3 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 710.0 | 3.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 168.0 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,857.0 | 881.2 | 3.24× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,083.3 | 642.5 | 3.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,970.7 | 913.7 | 3.25× faster |
| integer operator.subtract | 3 elements, int64 | 279.1 | 85.8 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,150.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,012.5 | 618.0 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,976.2 | 913.3 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,016.8 | 617.3 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 690.0 | 3.27× faster |
| logical not | 1,024 elements | 688.0 | 210.4 | 3.27× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,284.7 | 1,615.5 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,098.4 | 641.4 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,942.2 | 898.8 | 3.27× faster |
| integer pow | 1,024 elements, int64 | 1,507.3 | 460.3 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,750.8 | 839.8 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,099.6 | 946.1 | 3.28× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,806.0 | 34,704.0 | 3.28× faster |
| array equal | 1,024 elements | 1,189.3 | 362.3 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 719.5 | 219.1 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: full dtype | 8 × 3, int64 | 651.2 | 198.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,450.0 | 5,000.0 | 3.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,380.3 | 419.5 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,800.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,116.4 | 945.7 | 3.30× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 115,608.2 | 35,078.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,020.3 | 916.4 | 3.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 2,220.0 | 3.30× faster |
| trace | 1 × 3 | 789.7 | 239.5 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,966.0 | 898.4 | 3.30× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,284.0 | 994.2 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,885.9 | 873.4 | 3.30× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,450.2 | 3,763.7 | 3.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,639.2 | 797.5 | 3.31× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,271.5 | 1,290.0 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,001.6 | 906.3 | 3.31× faster |
| positive | 1,024 elements | 641.6 | 193.7 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 4,600.0 | 3.32× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,978.5 | 77,805.8 | 3.32× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 124,283,327.8 | 37,431,322.5 | 3.32× faster |
| ix | 3 elements | 1,623.7 | 488.4 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,379.7 | 715.6 | 3.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 4,900.0 | 3.33× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,091.7 | 628.7 | 3.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 530.5 | 159.3 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| random.randint | 1,024 elements | 9,419.7 | 2,824.0 | 3.34× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 257,384.9 | 77,158.2 | 3.34× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,150.5 | 3,638.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,401.2 | 1,316.2 | 3.34× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,960.3 | 586.0 | 3.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 256,837.0 | 76,754.8 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.4 | 149.2 | 3.35× faster |
| integer power | 1,024 elements, int64 | 1,518.9 | 453.6 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 650.0 | 3.35× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,148.0 | 640.0 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 723.8 | 215.6 | 3.36× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,446.2 | 36,456.5 | 3.36× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,471.2 | 3,116.7 | 3.36× faster |
| broadcast arrays | 3 elements | 956.3 | 284.5 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,209.3 | 359.5 | 3.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 728.1 | 216.4 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| broadcast arrays | 1,024 elements | 953.5 | 283.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,059.4 | 907.0 | 3.37× faster |
| integer remainder | 1,024 elements, int64 | 1,641.3 | 486.4 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.9 | 158.6 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 533.6 | 157.8 | 3.38× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,304.9 | 35,862.2 | 3.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,082.2 | 2,093.2 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,637.1 | 483.8 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| mod | 1,024 elements | 4,953.8 | 1,461.1 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,374.2 | 700.0 | 3.39× faster |
| vstack | 3 elements | 1,270.0 | 374.2 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 168.0 | 3.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 338.0 | 99.5 | 3.40× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,995.3 | 587.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,797.5 | 1,410.4 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,228.5 | 948.0 | 3.41× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 280,212.3 | 82,159.8 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,127.7 | 623.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.1 | 148.7 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.9 | 147.3 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,350.0 | 3.43× faster |
| diff | 1,024 elements | 1,764.3 | 515.0 | 3.43× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,084.5 | 3,526.7 | 3.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,801.5 | 79,686.0 | 3.44× faster |
| vecdot | 3 elements | 434.3 | 126.2 | 3.44× faster |
| Output reuse: add | 8 × 3, float64 | 373.2 | 108.5 | 3.44× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,059.3 | 598.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.1 | 147.2 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| remainder | 1,024 elements | 5,033.7 | 1,458.9 | 3.45× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 276,380.4 | 80,029.9 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.2 | 148.8 | 3.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,232.7 | 356.5 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,263.7 | 943.7 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 257,692.4 | 74,477.2 | 3.46× faster |
| divmod | 3 elements | 552.1 | 159.4 | 3.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.7 | 155.5 | 3.46× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 829.3 | 239.2 | 3.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 850.0 | 3.47× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,483.6 | 79,386.7 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 580.0 | 3.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 310.0 | 3.48× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 893.7 | 256.5 | 3.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 157.0 | 3.49× faster |
| Array method: prod | 1,024 elements | 1,719.2 | 493.0 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.4 | 149.5 | 3.49× faster |
| take | 1,024 elements | 1,403.5 | 402.2 | 3.49× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,625.0 | 465.0 | 3.49× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,696.5 | 1,343.6 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 162.9 | 3.50× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,662.1 | 74,220.2 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,749.5 | 500.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 520.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 520.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 599.9 | 3.50× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,425.4 | 74,082.5 | 3.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 902.8 | 257.8 | 3.50× faster |
| array equiv | 3 elements | 1,121.2 | 320.0 | 3.50× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,057.0 | 1,440.3 | 3.51× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,117.3 | 603.0 | 3.51× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,578.5 | 733.6 | 3.51× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,072.7 | 589.0 | 3.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,400.4 | 682.0 | 3.52× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,039.5 | 863.0 | 3.52× faster |
| where | 3 elements | 479.4 | 136.0 | 3.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,738.9 | 492.9 | 3.53× faster |
| identity | 32 × 32 | 1,409.5 | 399.5 | 3.53× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,352.0 | 666.5 | 3.53× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,208.7 | 13,376.2 | 3.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,407.8 | 682.0 | 3.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 623.8 | 176.6 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 526.0 | 148.8 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.0 | 149.7 | 3.53× faster |
| Output reuse: divide | 8 × 3, float64 | 336.7 | 95.2 | 3.54× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 412.5 | 116.6 | 3.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,707.8 | 482.8 | 3.54× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 773.2 | 218.5 | 3.54× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 495.5 | 140.0 | 3.54× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,252.5 | 353.7 | 3.54× faster |
| diff | 3 elements | 1,454.5 | 410.2 | 3.55× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 965.3 | 272.2 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.6 | 147.7 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 623.4 | 175.8 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 632.4 | 178.1 | 3.55× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,084.2 | 587.0 | 3.55× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,766.3 | 497.3 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 602.3 | 169.5 | 3.55× faster |
| ones like | 1,024 elements | 1,051.8 | 296.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as left operand | 528.2 | 148.5 | 3.56× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,429.2 | 13,616.5 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 633.6 | 178.1 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.1 | 148.2 | 3.56× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,979.6 | 555.0 | 3.57× faster |
| Output reuse: positive | 512 × 3, float64 | 787.2 | 220.3 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,685.9 | 751.2 | 3.58× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,577.7 | 1,279.5 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 618.0 | 172.7 | 3.58× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 718.0 | 200.5 | 3.58× faster |
| Array method: sum | 1,024 elements | 575.1 | 160.4 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.7 | 146.9 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,713.7 | 477.3 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 732.0 | 203.9 | 3.59× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,422.8 | 674.5 | 3.59× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,785.5 | 3,002.5 | 3.59× faster |
| ravel multi index | 3 elements | 672.5 | 187.0 | 3.60× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,976.2 | 1,382.5 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| arange: float stop | 10,000 elements | 3,691.5 | 1,025.0 | 3.60× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,688.2 | 3,519.7 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 620.0 | 3.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 4,400.0 | 3.61× faster |
| random.rand | 1,024 elements | 3,984.0 | 1,102.0 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 622.3 | 171.9 | 3.62× faster |
| Array method: any | 1,024 elements | 906.7 | 250.3 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 682.4 | 188.3 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,814.1 | 775.4 | 3.63× faster |
| rollaxis | 16 × 64 | 506.5 | 139.5 | 3.63× faster |
| integer divide | 3 elements, int64 | 530.9 | 146.2 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,820.3 | 775.8 | 3.64× faster |
| integer true divide | 3 elements, int64 | 531.9 | 146.3 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,055.0 | 290.0 | 3.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 732.0 | 201.2 | 3.64× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 37,107,820.3 | 10,196,508.3 | 3.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 705.5 | 193.8 | 3.64× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,268.0 | 6,387.0 | 3.64× faster |
| Arguments: take clip | 8 × 3, float64 | 788.0 | 216.0 | 3.65× faster |
| argmax | 1,024 elements | 1,066.7 | 292.3 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 522.4 | 142.7 | 3.66× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,123.0 | 579.7 | 3.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 704.8 | 192.3 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 899.9 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 6,323.2 | 1,723.8 | 3.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,100.0 | 4,660.0 | 3.67× faster |
| stack | 1,024 elements | 1,826.2 | 497.5 | 3.67× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,675.4 | 33,664.2 | 3.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,494.7 | 406.2 | 3.68× faster |
| flatnonzero | 3 elements | 890.5 | 242.0 | 3.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,012.5 | 275.0 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.7 | 116.7 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 349.0 | 94.7 | 3.68× faster |
| Arguments: full like dtype | 8 × 3, int64 | 824.3 | 223.8 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 636.7 | 172.7 | 3.69× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,745.2 | 473.0 | 3.69× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 857.3 | 232.2 | 3.69× faster |
| 2D vector addition | existing row, tuple as right operand | 424.9 | 115.1 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| Output reuse: subtract | 8 × 3, float64 | 343.5 | 93.0 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 477.1 | 129.2 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 551.5 | 149.3 | 3.69× faster |
| random.uniform | 1,024 elements | 4,935.2 | 1,335.2 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 688.3 | 185.9 | 3.70× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,675.9 | 32,860.5 | 3.70× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,671.5 | 1,260.0 | 3.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.3 | 116.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,995.7 | 537.5 | 3.71× faster |
| array equal | 3 elements | 913.5 | 246.0 | 3.71× faster |
| squared length | 16,384 values, packed bool | 816.7 | 219.7 | 3.72× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,860.0 | 500.0 | 3.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,439.5 | 655.0 | 3.72× faster |
| Output reuse: maximum | 8 × 3, float64 | 348.3 | 93.5 | 3.72× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,195.7 | 32,775.0 | 3.73× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,544.2 | 28,570.0 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,632.4 | 705.1 | 3.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,580.0 | 3.73× faster |
| squared length | 128 values, packed bool | 197.0 | 52.7 | 3.73× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,643.0 | 1,511.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,101.2 | 562.5 | 3.74× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,927.2 | 32,335.2 | 3.74× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,414.1 | 1,179.7 | 3.74× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,628.7 | 6,041.0 | 3.75× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,284.0 | 28,372.5 | 3.75× faster |
| squared distance | 1,024 elements | 1,291.2 | 344.5 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| count nonzero | 16,384 values, packed bool | 813.5 | 216.7 | 3.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,444.9 | 1,183.6 | 3.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,705.5 | 453.9 | 3.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 183,640.2 | 48,760.9 | 3.77× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,691.0 | 3,633.7 | 3.77× faster |
| Output reuse: multiply | 8 × 3, float64 | 353.2 | 93.8 | 3.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 561.1 | 148.9 | 3.77× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 846.2 | 224.3 | 3.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,100.3 | 2,409.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,627.0 | 1,223.8 | 3.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,689.7 | 1,238.7 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,162.1 | 570.3 | 3.79× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,242.0 | 1,118.2 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 628.9 | 165.6 | 3.80× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,633.0 | 1,220.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 999.9 | 3.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,177.3 | 572.7 | 3.80× faster |
| hstack | 1,024 elements | 1,352.7 | 355.7 | 3.80× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 210.0 | 3.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,319.5 | 1,133.5 | 3.81× faster |
| where | 1,024 elements | 1,081.9 | 283.8 | 3.81× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,770.0 | 1,250.0 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 973.2 | 255.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,282.7 | 1,121.0 | 3.82× faster |
| 3D vector addition | existing row, tuple as right operand | 442.1 | 115.7 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,547.3 | 665.6 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,319.9 | 605.9 | 3.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.9 | 116.7 | 3.83× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 451.2 | 117.8 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.0 | 142.7 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Array method: sum | 3 elements | 355.7 | 92.8 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 444.3 | 115.7 | 3.84× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,305.0 | 600.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,755.2 | 3,559.5 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,149.2 | 555.5 | 3.87× faster |
| rollaxis | 1 × 3 | 515.7 | 133.2 | 3.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 804.2 | 207.5 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,373.8 | 870.3 | 3.88× faster |
| integer operator.true divide | 3 elements, int64 | 542.8 | 139.9 | 3.88× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 181,447.5 | 46,714.4 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: ones dtype | 8 × 3, int64 | 632.7 | 162.0 | 3.91× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,661.7 | 1,193.2 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,371.5 | 862.5 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,315.6 | 591.4 | 3.92× faster |
| identity | 2 × 2 | 1,166.5 | 297.5 | 3.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 848.3 | 216.2 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| deg2rad | 1,024 elements | 1,220.6 | 310.1 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,085.0 | 1,800.0 | 3.94× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,552.0 | 5,727.5 | 3.94× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,381.7 | 26,499.3 | 3.94× faster |
| matmul | 1,024 elements | 886.7 | 225.1 | 3.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 849.8 | 215.5 | 3.94× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,443.2 | 619.0 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,121.9 | 537.5 | 3.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,100.0 | 1,290.0 | 3.95× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,038.2 | 1,021.0 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 456.8 | 115.4 | 3.96× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,104.8 | 26,753.3 | 3.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,746.1 | 692.2 | 3.97× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,673.7 | 1,176.0 | 3.97× faster |
| linalg.norm | 1,024 elements | 1,246.8 | 312.9 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,717.7 | 1,182.2 | 3.99× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,758.5 | 2,695.7 | 3.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,799.2 | 450.8 | 3.99× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,275.2 | 819.5 | 4.00× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,282.7 | 1,070.8 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 850.0 | 4.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,457.3 | 26,336.3 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 736.5 | 183.7 | 4.01× faster |
| 2D vector addition | existing row, tuple as left operand | 446.6 | 111.1 | 4.02× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,006.5 | 497.5 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,442.2 | 357.5 | 4.03× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,139.5 | 530.3 | 4.03× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,394.5 | 26,117.2 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.4 | 111.0 | 4.04× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,378.0 | 3,307.5 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.7 | 116.1 | 4.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,395.3 | 592.2 | 4.04× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,353.7 | 1,076.3 | 4.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 864.0 | 213.5 | 4.05× faster |
| count nonzero | 128 values, packed bool | 200.0 | 49.3 | 4.06× faster |
| full like | 3 elements | 623.5 | 153.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,271.0 | 804.5 | 4.07× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,496.0 | 25,687.2 | 4.07× faster |
| repeat | 1,024 elements | 1,977.5 | 485.5 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.9 | 111.1 | 4.08× faster |
| radians | 1,024 elements | 1,207.8 | 296.1 | 4.08× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,268.0 | 4,230.7 | 4.08× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 28,119.0 | 6,871.5 | 4.09× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,824.0 | 5,332.2 | 4.09× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 415.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 460.7 | 111.7 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,069.2 | 25,931.2 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,671.2 | 15,419.0 | 4.13× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,016.5 | 488.0 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 731.3 | 176.6 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,326.6 | 561.7 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: round | 512 × 3, float64 | 916.2 | 221.0 | 4.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.3 | 561.7 | 4.15× faster |
| degrees | 1,024 elements | 1,281.5 | 308.6 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,360.0 | 1,290.0 | 4.16× faster |
| arange: float dtype | 10,000 elements | 3,800.7 | 914.5 | 4.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,651.0 | 1,118.5 | 4.16× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,276.7 | 787.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 463.2 | 111.1 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 755.5 | 181.3 | 4.17× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 106,503.6 | 25,530.0 | 4.17× faster |
| rad2deg | 1,024 elements | 1,229.0 | 294.6 | 4.17× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 860.0 | 4.17× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,662.2 | 1,116.7 | 4.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,218.4 | 530.9 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 755.1 | 180.5 | 4.18× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,315.3 | 791.5 | 4.19× faster |
| operator.matmul | 3 elements | 430.5 | 102.8 | 4.19× faster |
| integer true divide | 1,024 elements, int64 | 1,315.2 | 313.4 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,566.7 | 2,992.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 827.0 | 196.9 | 4.20× faster |
| squared length | 128 values, stepped bool | 223.7 | 53.2 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 736.7 | 175.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 743.4 | 176.6 | 4.21× faster |
| 2D vector cross product | pre-existing rows | 323.0 | 76.7 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 448.2 | 106.4 | 4.21× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,681.2 | 1,110.8 | 4.21× faster |
| integer divide | 1,024 elements, int64 | 1,327.6 | 314.8 | 4.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.8 | 189.8 | 4.22× faster |
| Output reuse: equal | 8 × 3, float64 | 344.8 | 81.2 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.0 | 110.8 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 185.9 | 43.8 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 185.9 | 43.7 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 767.2 | 180.5 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 731.6 | 171.9 | 4.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,124.2 | 733.6 | 4.26× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,611.0 | 1,082.0 | 4.26× faster |
| all | 1,024 elements | 1,328.1 | 311.1 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 734.0 | 171.9 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,613.5 | 1,080.0 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 841.0 | 196.9 | 4.27× faster |
| Output reuse: greater | 8 × 3, float64 | 349.5 | 81.8 | 4.28× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,353.3 | 784.3 | 4.28× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,456.3 | 573.5 | 4.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,131.0 | 264.0 | 4.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,698.7 | 1,096.0 | 4.29× faster |
| moveaxis | 16 × 64 | 2,155.7 | 502.2 | 4.29× faster |
| meshgrid | two 32-element vectors | 7,939.2 | 1,849.0 | 4.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.0 | 589.5 | 4.30× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,370.2 | 1,016.3 | 4.30× faster |
| full | 3 elements | 499.0 | 116.0 | 4.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,850.0 | 430.0 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 743.4 | 172.7 | 4.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,373.0 | 550.8 | 4.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,343.7 | 543.8 | 4.31× faster |
| interp.unordered | 3 elements | 627.5 | 145.5 | 4.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,633.6 | 841.8 | 4.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,991.7 | 1,156.3 | 4.32× faster |
| broadcast shapes | 1,024 elements | 923.0 | 213.7 | 4.32× faster |
| indices | 32 × 32 | 2,372.7 | 549.2 | 4.32× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,964.0 | 1,149.1 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 773.0 | 178.9 | 4.32× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,638.0 | 1,073.3 | 4.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.4 | 589.1 | 4.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 490.0 | 4.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,200.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,406.7 | 324.5 | 4.34× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,376.7 | 1,009.5 | 4.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,266.4 | 522.7 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 749.6 | 172.7 | 4.34× faster |
| broadcast shapes | 3 elements | 921.3 | 212.0 | 4.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,275.0 | 752.3 | 4.35× faster |
| cumsum | 1,024 elements | 4,694.2 | 1,078.0 | 4.35× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 220.0 | 4.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 350.2 | 80.3 | 4.36× faster |
| array | 1,024 elements | 18,558.0 | 4,248.4 | 4.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 515.0 | 4.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 184.4 | 42.2 | 4.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,347.5 | 993.7 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,352.8 | 993.0 | 4.38× faster |
| interp | 3 elements | 578.0 | 131.7 | 4.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 356.5 | 81.3 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,990.2 | 679.7 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,027.5 | 460.8 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 193.0 | 43.8 | 4.41× faster |
| Output reuse: amax | 512 × 3, float64 | 8,521.0 | 1,931.7 | 4.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,269.3 | 740.0 | 4.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,377.2 | 988.5 | 4.43× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 193.7 | 43.8 | 4.43× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 110,074.5 | 24,850.0 | 4.43× faster |
| stack | 3 elements | 1,302.6 | 294.0 | 4.43× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,129.7 | 23,425.5 | 4.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.5 | 570.3 | 4.45× faster |
| Output reuse: less | 8 × 3, float64 | 375.7 | 84.5 | 4.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,392.5 | 987.2 | 4.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,405.0 | 990.0 | 4.45× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 320.5 | 72.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 360.0 | 80.8 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 490.0 | 4.46× faster |
| Array protocol: iter | 1,024 int64 elements | 22,006.0 | 4,933.0 | 4.46× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 725.4 | 162.5 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,799.5 | 850.0 | 4.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,292.5 | 736.5 | 4.47× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| vecdot | 1,024 elements | 913.2 | 204.0 | 4.48× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,288.7 | 957.0 | 4.48× faster |
| around | 1,024 elements | 999.5 | 222.3 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| repeat | 3 elements | 671.8 | 149.2 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,052.3 | 677.7 | 4.50× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,234.0 | 718.0 | 4.50× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,226.8 | 714.7 | 4.51× faster |
| clip | 1,024 elements | 1,665.0 | 368.6 | 4.52× faster |
| Arguments: index range | 8 × 3, float64 | 1,402.0 | 310.2 | 4.52× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 372.0 | 82.0 | 4.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,953.5 | 2,628.9 | 4.55× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,343.5 | 295.4 | 4.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,238.0 | 710.5 | 4.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,362.9 | 518.4 | 4.56× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,892.2 | 11,381.5 | 4.56× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,895.0 | 5,890.0 | 4.57× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,098.5 | 459.5 | 4.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,795.0 | 610.0 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 127,879.0 | 27,864.8 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| unique: return index | 512 elements | 8,650.0 | 1,880.0 | 4.60× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,603.8 | 27,922.8 | 4.61× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,081.0 | 668.5 | 4.61× faster |
| interp | 1,024 elements | 3,373.5 | 731.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,029.7 | 871.7 | 4.62× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 374.5 | 81.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| hypot | 1,024 elements | 4,244.7 | 916.5 | 4.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,722.3 | 803.5 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,510.0 | 6,140.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,183.6 | 2,622.7 | 4.65× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,297.0 | 5,653.2 | 4.65× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,226.2 | 692.5 | 4.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,500.0 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,262.5 | 2,630.1 | 4.66× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 52,221.1 | 11,199.8 | 4.66× faster |
| operator.matmul | 1,024 elements | 872.2 | 187.0 | 4.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 758.2 | 162.5 | 4.67× faster |
| distance | 1,024 elements | 1,813.8 | 388.7 | 4.67× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,190.5 | 5,825.7 | 4.67× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,425.3 | 733.3 | 4.67× faster |
| round | 1,024 elements | 871.0 | 186.4 | 4.67× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,095.0 | 1,088.5 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,970.7 | 848.0 | 4.68× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 620.0 | 4.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,020.0 | 6,170.0 | 4.70× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,241.8 | 689.0 | 4.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 460.0 | 4.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,206.6 | 680.5 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,571.5 | 545.3 | 4.72× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,582.0 | 758.8 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,879.3 | 821.1 | 4.72× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,260.7 | 689.2 | 4.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,325.0 | 1,125.0 | 4.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,299.2 | 696.5 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,860.9 | 2,501.2 | 4.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.3 | 801.6 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 990.0 | 4.75× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 292,502.6 | 61,536.2 | 4.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,586.8 | 21,999.8 | 4.75× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,982.2 | 416.7 | 4.76× faster |
| argwhere | 1,024 elements | 3,507.9 | 737.2 | 4.76× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,177.2 | 457.5 | 4.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 210,834.5 | 44,287.7 | 4.76× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,037.0 | 26,876.0 | 4.76× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,162.2 | 662.5 | 4.77× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,289.0 | 898.5 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 294,728.8 | 61,718.5 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,150.0 | 4.78× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,345.0 | 6,130.0 | 4.79× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,080.3 | 642.5 | 4.79× faster |
| Arguments: searchsorted right | 8 elements | 755.3 | 157.5 | 4.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,284.5 | 893.2 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,268.4 | 472.7 | 4.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.0 | 4.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,494.8 | 21,936.6 | 4.81× faster |
| Output reuse: prod | 512 × 3, float64 | 4,484.7 | 932.0 | 4.81× faster |
| Output reuse: argmax | 8 × 3, float64 | 692.0 | 143.7 | 4.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,136.8 | 21,834.0 | 4.82× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,095.8 | 642.2 | 4.82× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 733.0 | 152.0 | 4.82× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,549.1 | 21,876.8 | 4.82× faster |
| 2D vector dot product | pre-existing rows | 352.1 | 72.8 | 4.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,097.7 | 639.8 | 4.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,620.5 | 334.5 | 4.84× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,305.8 | 26,480.8 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,650.0 | 2,400.0 | 4.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,393.4 | 493.0 | 4.85× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,623.3 | 9,600.9 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,100.0 | 637.5 | 4.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 197.7 | 40.6 | 4.87× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,232.7 | 663.5 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| ptp | 1,024 elements | 1,658.2 | 339.7 | 4.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,580.7 | 323.7 | 4.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,295.0 | 470.0 | 4.88× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 390.0 | 4.90× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,237.5 | 5,152.0 | 4.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,658.8 | 745.0 | 4.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,663.7 | 542.2 | 4.91× faster |
| Output reuse: radians | 512 × 3, float64 | 1,651.0 | 336.0 | 4.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 810.9 | 164.8 | 4.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,150.2 | 637.5 | 4.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 343.7 | 69.5 | 4.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,954.7 | 798.8 | 4.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 719.9 | 145.3 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 1,100.0 | 4.95× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,785.5 | 360.0 | 4.96× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,358.0 | 676.7 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,378.1 | 277.7 | 4.96× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 800.0 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,315.0 | 668.0 | 4.96× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,154.5 | 1,844.2 | 4.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 410.0 | 4.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,327.7 | 668.5 | 4.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 401.7 | 80.5 | 4.99× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 406.7 | 81.5 | 4.99× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,591.2 | 2,721.2 | 4.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,322.7 | 664.8 | 5.00× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,852.2 | 32,980.5 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,303.9 | 1,060.9 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,719.2 | 743.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,394.1 | 278.5 | 5.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,480.1 | 495.3 | 5.01× faster |
| 3D vector dot product | pre-existing rows | 372.2 | 74.1 | 5.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 406.0 | 80.8 | 5.03× faster |
| dot | 3 elements | 379.8 | 75.5 | 5.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,250.0 | 5.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,203.5 | 635.5 | 5.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 365.0 | 5.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,807.5 | 358.5 | 5.04× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,804.5 | 357.3 | 5.05× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,347.3 | 662.5 | 5.05× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 116,642.2 | 23,078.5 | 5.05× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,685.9 | 22,091.5 | 5.06× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,699.5 | 6,664.0 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,379.7 | 272.7 | 5.06× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 776.5 | 153.3 | 5.07× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,359.3 | 58,287.7 | 5.07× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,818.7 | 358.8 | 5.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,491.8 | 491.4 | 5.07× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,306.0 | 651.8 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,948.4 | 776.6 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,497.6 | 57,836.7 | 5.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,945.3 | 1,166.3 | 5.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,960.5 | 579.7 | 5.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 871.1 | 170.3 | 5.11× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 113,693.9 | 22,208.0 | 5.12× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,578.0 | 1,479.2 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,259.8 | 635.5 | 5.13× faster |
| moveaxis | 1 × 3 | 2,043.2 | 398.0 | 5.13× faster |
| broadcast to | 3 elements | 1,675.7 | 326.3 | 5.14× faster |
| inner | 3 elements | 503.7 | 98.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 350.0 | 5.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 350.0 | 5.14× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,543.5 | 21,864.5 | 5.15× faster |
| inner | 1,024 elements | 973.5 | 188.7 | 5.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 410.0 | 5.16× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,566.4 | 21,781.0 | 5.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,910.0 | 1,143.6 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,316.4 | 254.7 | 5.17× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,179.8 | 614.5 | 5.17× faster |
| bincount | 1,024 elements | 1,265.2 | 244.2 | 5.18× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 241,839.4 | 46,670.7 | 5.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,851.0 | 935.8 | 5.18× faster |
| linalg.det | 32 × 32 | 6,238.0 | 1,202.4 | 5.19× faster |
| broadcast to | 1,024 elements | 1,688.8 | 325.5 | 5.19× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,186.4 | 21,809.2 | 5.19× faster |
| prod | 1,024 elements | 2,336.5 | 449.7 | 5.20× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,742.4 | 37,676.0 | 5.20× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 722.5 | 139.0 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,300.3 | 827.3 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 60.9 | 5.21× faster |
| determinant | 32 × 32 | 6,214.8 | 1,193.5 | 5.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,154.3 | 605.5 | 5.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,519.5 | 483.6 | 5.21× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 318.0 | 60.9 | 5.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,792.6 | 535.2 | 5.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,237.5 | 1,003.1 | 5.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 200.0 | 5.22× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,870.0 | 549.2 | 5.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,438.3 | 655.5 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,532.8 | 292.2 | 5.25× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,136.7 | 597.2 | 5.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,784.9 | 58,582.0 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,952.3 | 561.7 | 5.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 402.7 | 76.5 | 5.26× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 117,292.7 | 22,252.5 | 5.27× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 272.7 | 5.27× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,664.3 | 315.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,116.9 | 36,341.5 | 5.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,728.0 | 704.7 | 5.29× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,074.7 | 579.2 | 5.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 404.0 | 76.0 | 5.32× faster |
| linspace: dtype=bool | 512 samples | 3,620.0 | 680.0 | 5.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 102,382.0 | 19,165.2 | 5.34× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,407.4 | 263.3 | 5.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,707.3 | 880.5 | 5.35× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,051.5 | 383.2 | 5.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 862.5 | 160.9 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 869.5 | 162.1 | 5.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,638.7 | 491.8 | 5.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,866.8 | 1,092.6 | 5.37× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,243.0 | 603.8 | 5.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,727.7 | 879.0 | 5.38× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,207.7 | 595.8 | 5.38× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 430.0 | 5.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,493.0 | 461.7 | 5.40× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,264.0 | 604.5 | 5.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,684.7 | 866.8 | 5.40× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,765.3 | 1,251.5 | 5.41× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,279.3 | 605.0 | 5.42× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,995.0 | 1,289.7 | 5.42× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,930.9 | 724.8 | 5.42× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,235.7 | 596.5 | 5.42× faster |
| Array method: mean | 1,024 elements | 1,645.5 | 302.5 | 5.44× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,782.0 | 1,246.0 | 5.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.0 | 450.0 | 5.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,416.1 | 1,178.3 | 5.45× faster |
| diagflat | 32 elements | 2,685.0 | 492.8 | 5.45× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,888.5 | 1,080.3 | 5.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,196.8 | 53,902.2 | 5.46× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 107,615.2 | 19,710.2 | 5.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,733.7 | 317.3 | 5.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 750.0 | 5.47× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 295,623.9 | 54,040.2 | 5.47× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,830.6 | 53,782.2 | 5.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,614.0 | 841.5 | 5.48× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,155.3 | 50,655.0 | 5.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,096.1 | 53,682.7 | 5.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,630.0 | 660.0 | 5.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,942.5 | 535.0 | 5.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,185.0 | 760.0 | 5.51× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,515.0 | 456.0 | 5.52× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,379.9 | 49,879.2 | 5.52× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,779.5 | 37,994.4 | 5.52× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 889.1 | 160.9 | 5.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,483.0 | 992.3 | 5.53× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,661.4 | 54,391.5 | 5.53× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 308,552.4 | 55,795.7 | 5.53× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,935.7 | 1,250.7 | 5.55× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,990.6 | 53,539.2 | 5.55× faster |
| flatnonzero | 1,024 elements | 2,759.5 | 497.3 | 5.55× faster |
| nonzero | 1,024 elements | 2,538.5 | 457.2 | 5.55× faster |
| dot | 1,024 elements | 872.3 | 157.1 | 5.55× faster |
| array split | 1,024 elements | 4,724.0 | 850.7 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,569.9 | 282.0 | 5.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,526.8 | 992.6 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| split | 1,024 elements | 4,906.7 | 880.3 | 5.57× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,167.1 | 52,839.0 | 5.59× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,089.5 | 552.2 | 5.59× faster |
| isneginf | 1,024 elements | 1,239.5 | 221.5 | 5.60× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,114.1 | 1,805.9 | 5.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 580.0 | 5.60× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,173.7 | 1,636.0 | 5.61× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,951.0 | 347.8 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 900.0 | 5.61× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,737.6 | 52,759.0 | 5.62× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,608.8 | 285.7 | 5.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 296,730.9 | 52,703.5 | 5.63× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 420.0 | 5.63× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,357.8 | 1,127.1 | 5.64× faster |
| hstack | 3 elements | 900.4 | 159.5 | 5.65× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,758.4 | 664.3 | 5.66× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,058.2 | 1,598.0 | 5.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,692.5 | 1,177.2 | 5.68× faster |
| take | 3 elements | 696.5 | 122.5 | 5.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,729.5 | 655.5 | 5.69× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,352.2 | 6,563.0 | 5.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,530.6 | 52,727.2 | 5.70× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,159.5 | 552.7 | 5.72× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,139.0 | 548.0 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 399.8 | 69.8 | 5.73× faster |
| squared length | 3 elements | 407.1 | 71.0 | 5.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 340.6 | 59.4 | 5.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,767.8 | 656.5 | 5.74× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,104.2 | 714.5 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,943.7 | 338.0 | 5.75× faster |
| Output reuse: take | 512 × 3, float64 | 2,053.5 | 357.0 | 5.75× faster |
| Arguments: unique options | 512 elements | 16,975.0 | 2,950.0 | 5.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 332.8 | 57.8 | 5.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,929.5 | 1,029.8 | 5.76× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,139.0 | 545.0 | 5.76× faster |
| 3D vector squared length | pre-existing rows | 404.6 | 70.2 | 5.76× faster |
| Output reuse: stack | 512 × 3, float64 | 4,673.5 | 809.3 | 5.78× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,123.2 | 540.2 | 5.78× faster |
| squared length | 1,024 elements | 894.6 | 154.7 | 5.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,319.5 | 228.1 | 5.78× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,457.0 | 941.0 | 5.80× faster |
| zeros like | 1,024 elements | 916.8 | 157.7 | 5.81× faster |
| ravel multi index | 1,024 elements | 3,999.7 | 688.0 | 5.81× faster |
| split | 3 elements | 4,358.5 | 747.5 | 5.83× faster |
| isclose | 1,024 elements | 10,539.0 | 1,806.3 | 5.83× faster |
| meshgrid | two 3-element vectors | 7,319.0 | 1,252.5 | 5.84× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,208.5 | 548.8 | 5.85× faster |
| array split | 3 elements | 3,878.2 | 662.2 | 5.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,213.5 | 206.5 | 5.88× faster |
| around | 3 elements | 735.0 | 125.0 | 5.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,140.5 | 533.2 | 5.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,311.5 | 562.0 | 5.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,147.0 | 533.5 | 5.90× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,303.9 | 4,795.5 | 5.90× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,122.8 | 529.0 | 5.90× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,440.8 | 920.0 | 5.91× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 346.9 | 58.6 | 5.92× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,146.5 | 700.0 | 5.92× faster |
| Array method: mean | 3 elements | 1,476.0 | 248.8 | 5.93× faster |
| Array protocol: contains | 1,024 int64 elements | 1,207.7 | 203.5 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,068.5 | 1,190.0 | 5.94× faster |
| coplanar: integer points | 10,000 elements | 77,477.7 | 13,027.2 | 5.95× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,604.3 | 46,647.0 | 5.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,263.3 | 546.2 | 5.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,035.0 | 2,850.0 | 5.98× faster |
| linspace: endpoint=False | 512 samples | 2,875.0 | 480.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 190.0 | 6.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,227.7 | 537.5 | 6.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,781.3 | 296.3 | 6.01× faster |
| amax | 1,024 elements | 1,065.0 | 177.1 | 6.01× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 913.3 | 151.6 | 6.03× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 510.0 | 6.04× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,219.5 | 531.7 | 6.05× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,195.8 | 45,597.2 | 6.06× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,311.0 | 546.5 | 6.06× faster |
| amin | 1,024 elements | 1,070.9 | 175.6 | 6.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,974.4 | 45,064.0 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,673.8 | 928.9 | 6.11× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,802.7 | 44,824.5 | 6.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,260.0 | 531.5 | 6.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,495.7 | 405.5 | 6.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 892.6 | 144.9 | 6.16× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,960.0 | 1,130.0 | 6.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,946.2 | 640.5 | 6.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,315.0 | 700.0 | 6.16× faster |
| Output reuse: var | 512 × 3, float64 | 14,534.5 | 2,356.5 | 6.17× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,122.6 | 1,963.2 | 6.18× faster |
| Output reuse: std | 512 × 3, float64 | 15,354.0 | 2,486.2 | 6.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,488.9 | 563.5 | 6.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,127.9 | 44,721.0 | 6.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,512.5 | 566.8 | 6.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,338.0 | 538.5 | 6.20× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,207.1 | 44,389.5 | 6.20× faster |
| ones | 3 elements | 562.4 | 90.4 | 6.22× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,699.9 | 44,272.7 | 6.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,504.9 | 44,697.7 | 6.23× faster |
| Arguments: var correction | 512 × 3, float64 | 14,620.0 | 2,340.0 | 6.25× faster |
| expand dims | 1,024 elements | 1,204.5 | 192.8 | 6.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 351.6 | 56.3 | 6.25× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,207.7 | 1,153.2 | 6.25× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,142.0 | 981.8 | 6.26× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,683.7 | 588.3 | 6.26× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,688.0 | 3,939.2 | 6.27× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,214.7 | 1,309.5 | 6.27× faster |
| random.uniform | 3 elements | 1,160.7 | 185.0 | 6.27× faster |
| argmin | 1,024 elements | 1,076.3 | 171.2 | 6.28× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 276,474.7 | 43,964.0 | 6.29× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,728.9 | 44,249.0 | 6.30× faster |
| outer | 3 elements | 1,165.7 | 184.7 | 6.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,775.0 | 2,340.0 | 6.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,905.0 | 460.0 | 6.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,408.4 | 43,761.5 | 6.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,220.0 | 2,405.0 | 6.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,361.5 | 689.0 | 6.33× faster |
| searchsorted | 3 elements | 656.7 | 103.7 | 6.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,070.0 | 2,380.0 | 6.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,450.0 | 700.0 | 6.36× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,340.0 | 840.0 | 6.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,595.0 | 2,290.0 | 6.37× faster |
| expand dims | 3 elements | 1,196.7 | 187.5 | 6.38× faster |
| Output reuse: amin | 512 × 3, float64 | 8,554.5 | 1,339.0 | 6.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 510.0 | 6.41× faster |
| tile | 1,024 elements | 2,249.7 | 350.7 | 6.41× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 275,697.9 | 42,715.0 | 6.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,561.4 | 547.3 | 6.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,113.4 | 632.0 | 6.51× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,211.3 | 185.8 | 6.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.8 | 489.8 | 6.53× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,702.9 | 566.8 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| ones like | 3 elements | 778.2 | 118.5 | 6.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,360.0 | 1,120.0 | 6.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 967.8 | 147.3 | 6.57× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,915.4 | 42,117.5 | 6.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 600.0 | 6.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,070.9 | 41,444.5 | 6.61× faster |
| argsort | 3 elements, non-monotonic | 911.2 | 137.8 | 6.62× faster |
| Arguments: std correction | 512 × 3, float64 | 15,900.0 | 2,400.0 | 6.62× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,030.1 | 41,374.5 | 6.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,268.7 | 490.6 | 6.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| linspace | 1,024 elements | 3,215.5 | 481.2 | 6.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,139.7 | 618.3 | 6.70× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,126.5 | 466.7 | 6.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 550.0 | 6.73× faster |
| linspace: dtype=float64 | 512 samples | 3,299.9 | 490.0 | 6.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 365,311.3 | 54,156.9 | 6.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,155.5 | 1,354.7 | 6.76× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 430.0 | 6.77× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,017.0 | 150.2 | 6.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 365,817.8 | 54,008.9 | 6.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 367,659.3 | 54,052.6 | 6.80× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 370,882.2 | 54,360.4 | 6.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,159.8 | 463.0 | 6.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,485.0 | 2,410.0 | 6.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 440.0 | 6.84× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,167.0 | 461.8 | 6.86× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,420.7 | 498.5 | 6.86× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,663.5 | 242.0 | 6.87× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 398,837.2 | 58,010.5 | 6.88× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,482.9 | 506.5 | 6.88× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,300.0 | 770.0 | 6.88× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,927.7 | 568.3 | 6.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.0 | 600.0 | 6.92× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,331.3 | 57,991.8 | 6.92× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,031.7 | 293.5 | 6.92× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 390.0 | 6.92× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,671.1 | 29,246.0 | 6.96× faster |
| isneginf | 3 elements | 852.2 | 122.3 | 6.97× faster |
| Array method: all | 3 elements | 609.8 | 87.5 | 6.97× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,780.2 | 255.3 | 6.97× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 380.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,085.0 | 440.0 | 7.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 390.0 | 7.03× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,234.3 | 1,883.2 | 7.03× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,970.0 | 1,130.0 | 7.05× faster |
| logical and: int64 / int scalar | 576 elements | 1,113.3 | 157.8 | 7.06× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 350.0 | 7.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| unique: return index | 8 elements | 2,840.0 | 400.0 | 7.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 1,800.0 | 7.11× faster |
| allclose | 1,024 elements | 11,922.2 | 1,675.5 | 7.12× faster |
| cumsum | 3 elements | 1,083.5 | 152.2 | 7.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,262.9 | 317.6 | 7.13× faster |
| round | 3 elements | 676.8 | 94.5 | 7.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| argmax | 3 elements | 783.5 | 109.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 539.5 | 74.7 | 7.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,733.3 | 240.0 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,050.0 | 7.24× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,530.2 | 487.3 | 7.24× faster |
| sum | 1,024 elements | 1,133.3 | 155.5 | 7.29× faster |
| isposinf | 1,024 elements | 1,594.2 | 218.5 | 7.30× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,073.7 | 558.0 | 7.30× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,176.5 | 160.0 | 7.35× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,762.7 | 66,973.4 | 7.40× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,570.8 | 27,318.0 | 7.42× faster |
| logical and: int64 / int scalar first | 576 elements | 1,233.0 | 166.0 | 7.43× faster |
| argmin | 3 elements | 809.2 | 107.3 | 7.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 801.0 | 105.5 | 7.59× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.5 | 167.2 | 7.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| zeros like | 3 elements | 678.5 | 89.2 | 7.61× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,946.7 | 255.8 | 7.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| diagflat | 3 elements | 2,810.0 | 366.5 | 7.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,109.9 | 3,405.0 | 7.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,595.0 | 47,753.8 | 7.70× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,668.4 | 476.3 | 7.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,288.7 | 427.0 | 7.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,135.0 | 3,390.0 | 7.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 371,100.9 | 47,886.3 | 7.75× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,236.4 | 25,681.5 | 7.76× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,400.1 | 43,618.9 | 7.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,334.7 | 24,730.0 | 7.78× faster |
| Output reuse: sum | 8 × 3, float64 | 1,231.8 | 158.2 | 7.78× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,162.4 | 24,798.7 | 7.79× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,950.1 | 26,253.7 | 7.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 476.6 | 60.9 | 7.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,123.9 | 25,432.5 | 7.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 340,553.7 | 43,347.4 | 7.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 340,080.3 | 43,256.4 | 7.86× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 2,044.5 | 260.0 | 7.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 341,022.8 | 43,314.9 | 7.87× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,820.7 | 231.0 | 7.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,120.0 | 3,430.0 | 7.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,684.9 | 3,370.0 | 7.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 482.8 | 60.9 | 7.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,350.0 | 800.0 | 7.94× faster |
| indices | 2 × 2 | 1,706.7 | 215.0 | 7.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 484.4 | 60.9 | 7.95× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,248.7 | 157.0 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 485.2 | 60.9 | 7.96× faster |
| Arguments: interp period | 8 elements | 6,105.5 | 766.3 | 7.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,337.1 | 167.6 | 7.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,294.9 | 3,420.0 | 7.98× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,743.4 | 13,235.2 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,825.1 | 25,189.2 | 8.01× faster |
| cumprod | 3 elements | 941.2 | 117.4 | 8.02× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,408.9 | 424.3 | 8.03× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 572.5 | 71.3 | 8.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,535.9 | 190.6 | 8.06× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,900.0 | 1,600.0 | 8.06× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 231,767.5 | 28,673.4 | 8.08× faster |
| Output reuse: prod | 8 × 3, float64 | 1,222.7 | 151.2 | 8.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 8,500.0 | 1,050.0 | 8.10× faster |
| any | 3 elements | 1,203.0 | 148.0 | 8.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,343.4 | 164.8 | 8.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,180.0 | 3,580.0 | 8.15× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 487.5 | 59.4 | 8.21× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 350.0 | 8.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,972.5 | 28,621.6 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Output reuse: round | 8 × 3, float64 | 679.0 | 82.3 | 8.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,450.0 | 900.0 | 8.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,895.0 | 3,360.0 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,583.2 | 190.6 | 8.31× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 483.6 | 57.8 | 8.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,980.0 | 3,580.0 | 8.37× faster |
| 3D vector squared distance | pre-existing rows | 613.9 | 73.0 | 8.41× faster |
| interp.unordered | 1,024 elements | 45,027.7 | 5,337.0 | 8.44× faster |
| 2D vector squared distance | pre-existing rows | 616.2 | 73.0 | 8.44× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 436.7 | 51.5 | 8.48× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 390.0 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| interp.periodic | 3 elements | 5,948.2 | 698.8 | 8.51× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,570.3 | 183.7 | 8.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,455.0 | 1,220.0 | 8.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 861.8 | 100.5 | 8.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 896.5 | 104.2 | 8.60× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 445.3 | 51.7 | 8.60× faster |
| ptp | 3 elements | 1,504.2 | 174.5 | 8.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,434.8 | 23,248.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 108,383.9 | 12,474.2 | 8.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,445.0 | 1,545.0 | 8.70× faster |
| Output reuse: amax | 8 × 3, float64 | 1,439.2 | 165.2 | 8.71× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,529.9 | 12,045.7 | 8.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,260.0 | 1,170.0 | 8.77× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,625.2 | 23,172.2 | 8.79× faster |
| isposinf | 3 elements | 1,084.5 | 123.0 | 8.82× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,176.2 | 11,765.2 | 8.85× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,098.3 | 23,117.5 | 8.87× faster |
| squared distance | 3 elements | 641.8 | 72.3 | 8.88× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.8 | 136.3 | 8.89× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,235.7 | 22,221.5 | 8.92× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,762.2 | 4,783.5 | 8.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 189,067.9 | 21,125.2 | 8.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,450.9 | 11,660.7 | 8.96× faster |
| Output reuse: amin | 8 × 3, float64 | 1,309.0 | 146.0 | 8.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,315.7 | 146.5 | 8.98× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,393.7 | 155.0 | 8.99× faster |
| var | 1,024 elements | 5,683.2 | 630.0 | 9.02× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 190,828.4 | 21,150.5 | 9.02× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,568.5 | 173.7 | 9.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 260.0 | 9.04× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,366.4 | 22,809.7 | 9.05× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,604.2 | 22,046.7 | 9.05× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,080.2 | 22,192.5 | 9.06× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,886.7 | 11,564.5 | 9.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 749.5 | 9.07× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 193,046.5 | 21,273.5 | 9.07× faster |
| Output reuse: any | 8 × 3, float64 | 1,218.5 | 134.3 | 9.08× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,280.2 | 141.0 | 9.08× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,542.2 | 22,083.5 | 9.08× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 192,949.9 | 21,232.5 | 9.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,333.5 | 146.5 | 9.10× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,628.2 | 22,009.0 | 9.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,598.2 | 22,196.5 | 9.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,170.0 | 1,110.0 | 9.16× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,002.2 | 21,960.7 | 9.20× faster |
| any | 1,024 elements | 1,387.8 | 150.3 | 9.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 864.7 | 93.5 | 9.25× faster |
| cross | 1,024 × 3 | 16,486.0 | 1,782.0 | 9.25× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,512.6 | 21,213.8 | 9.26× faster |
| clip | 3 elements | 1,313.4 | 141.8 | 9.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,728.2 | 186.0 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| std | 1,024 elements | 6,441.0 | 690.3 | 9.33× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,215.5 | 130.2 | 9.33× faster |
| prod | 3 elements | 1,036.3 | 110.7 | 9.36× faster |
| squared length | 16,384 values, stepped bool | 5,099.7 | 542.8 | 9.40× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,544.4 | 19,154.7 | 9.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,043.2 | 19,372.2 | 9.45× faster |
| 3D vector length (norm) | pre-existing rows | 788.1 | 83.4 | 9.45× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,592.7 | 167.5 | 9.51× faster |
| mean | 1,024 elements | 1,922.2 | 201.7 | 9.53× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,005.0 | 105.2 | 9.55× faster |
| 2D vector length (norm) | pre-existing rows | 799.6 | 83.6 | 9.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,197.2 | 18,943.5 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| roll | 1,024 elements | 4,615.2 | 478.5 | 9.65× faster |
| linalg.norm | 3 elements | 788.9 | 81.7 | 9.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,635.5 | 168.0 | 9.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,655.0 | 170.0 | 9.74× faster |
| 2D vector distance | pre-existing rows | 1,065.9 | 109.4 | 9.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,913.7 | 18,996.7 | 9.79× faster |
| amax | 3 elements | 966.6 | 97.3 | 9.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,611.0 | 657.5 | 10.05× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,137.0 | 113.0 | 10.06× faster |
| 3D vector distance | pre-existing rows | 1,048.5 | 104.1 | 10.07× faster |
| amin | 3 elements | 914.5 | 90.5 | 10.10× faster |
| sum | 3 elements | 942.0 | 93.1 | 10.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,197.0 | 314.3 | 10.17× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 216,027.8 | 21,197.8 | 10.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,009.8 | 196.9 | 10.21× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,475.0 | 830.0 | 10.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,126.6 | 207.0 | 10.27× faster |
| distance | 3 elements | 1,081.8 | 103.7 | 10.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,828.2 | 1,899.5 | 10.44× faster |
| Output reuse: isneginf | 8 × 3, float64 | 762.2 | 72.5 | 10.51× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,976.7 | 188.0 | 10.51× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,060.3 | 20,600.5 | 10.54× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,485.2 | 232.3 | 10.70× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 247,342.2 | 22,949.6 | 10.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,704.2 | 156.5 | 10.89× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 244,787.6 | 22,436.3 | 10.91× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,845.5 | 168.7 | 10.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,059.2 | 96.8 | 10.95× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.1 | 600.0 | 11.00× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,427.7 | 129.7 | 11.00× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 184,175.4 | 16,649.5 | 11.06× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,347.0 | 17,413.8 | 11.10× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,172.4 | 16,594.5 | 11.16× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,575.5 | 17,436.5 | 11.16× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,130.4 | 16,644.5 | 11.18× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,153.4 | 16,586.7 | 11.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 180.0 | 11.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,948.7 | 438.5 | 11.29× faster |
| linalg.det | 3 × 3 | 1,498.9 | 131.2 | 11.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,130.3 | 98.8 | 11.45× faster |
| fabs | 1,024 elements | 2,306.5 | 200.3 | 11.52× faster |
| determinant | 3 × 3 | 1,515.3 | 131.1 | 11.56× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,118.3 | 15,636.8 | 11.58× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,432.2 | 1,670.7 | 11.63× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 185,726.8 | 15,788.5 | 11.76× faster |
| random.randint | 3 elements | 2,746.7 | 231.8 | 11.85× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,729.5 | 145.5 | 11.89× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 600.0 | 12.00× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 96,952.2 | 7,982.7 | 12.15× faster |
| all | 3 elements | 1,131.7 | 93.2 | 12.15× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 600.0 | 12.25× faster |
| mean | 3 elements | 1,678.0 | 136.5 | 12.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 230,431.1 | 18,655.9 | 12.35× faster |
| nansum | 1,024 elements, finite/NaN | 4,413.2 | 357.0 | 12.36× faster |
| linspace | 3 elements | 2,467.8 | 198.9 | 12.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,433.1 | 18,326.9 | 12.46× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,962.6 | 157.1 | 12.49× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 231,187.4 | 18,466.4 | 12.52× faster |
| Output reuse: all | 512 × 3, float64 | 5,014.0 | 397.5 | 12.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,024.4 | 18,112.6 | 12.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,068.4 | 162.5 | 12.73× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,406.7 | 110.5 | 12.73× faster |
| Output reuse: clip | 8 × 3, float64 | 1,334.7 | 104.5 | 12.77× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,768.7 | 138.3 | 12.79× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,123.8 | 164.8 | 12.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,330.0 | 955.0 | 12.91× faster |
| normalize | 3 elements | 1,196.9 | 92.7 | 12.91× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 113,173.3 | 8,698.0 | 13.01× faster |
| 2D vector normalization | pre-existing rows | 1,180.3 | 89.7 | 13.16× faster |
| unique: return counts | 8 elements | 5,085.0 | 385.0 | 13.21× faster |
| argwhere | 3 elements | 1,547.9 | 116.0 | 13.34× faster |
| tile | 3 elements | 2,025.2 | 149.2 | 13.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,930.0 | 2,120.0 | 13.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,483.6 | 180.5 | 13.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 999.0 | 72.5 | 13.78× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,305.2 | 14,067.2 | 13.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,915.0 | 570.0 | 13.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,260.2 | 162.5 | 13.91× faster |
| 3D vector normalization | pre-existing rows | 1,237.1 | 88.9 | 13.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,835.0 | 2,200.0 | 14.02× faster |
| roll | 3 elements | 4,243.3 | 301.7 | 14.06× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,729.7 | 12,472.0 | 14.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,237.5 | 369.8 | 14.16× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 177,417.2 | 12,478.5 | 14.22× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,224.2 | 13,998.9 | 14.23× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,431.4 | 12,533.7 | 14.24× faster |
| Output reuse: mean | 8 × 3, float64 | 2,289.5 | 160.7 | 14.24× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,029.7 | 12,499.0 | 14.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,570.9 | 13,814.2 | 14.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,323.8 | 161.7 | 14.37× faster |
| random.seed | seed value | 1,461.7 | 101.5 | 14.40× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,670.0 | 2,120.0 | 14.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,932.9 | 13,176.0 | 14.64× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,112.4 | 13,040.2 | 14.66× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,799.7 | 13,050.0 | 14.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,144.6 | 13,780.9 | 14.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,340.2 | 13,081.5 | 14.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 204,688.4 | 13,823.7 | 14.81× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,743.7 | 13,044.7 | 14.85× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,320.0 | 2,090.0 | 14.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,713.7 | 12,815.7 | 15.04× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,875.0 | 590.0 | 15.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,285.9 | 12,788.7 | 15.11× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,682.0 | 508.0 | 15.12× faster |
| Output reuse: std | 8 × 3, float64 | 5,477.2 | 357.3 | 15.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,045.2 | 197.7 | 15.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 215,030.6 | 13,910.4 | 15.46× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,655.0 | 3,787.7 | 15.49× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,998.1 | 11,675.3 | 15.50× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 215,422.4 | 13,826.2 | 15.58× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,310.1 | 11,569.7 | 15.58× faster |
| nanmax | 3 elements, finite/NaN | 1,750.0 | 112.0 | 15.62× faster |
| Array protocol: contains | 3 int64 elements | 1,008.6 | 64.5 | 15.63× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,935.9 | 11,507.2 | 15.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,668.9 | 11,502.2 | 15.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,553.4 | 11,378.5 | 15.87× faster |
| nanmin | 3 elements, finite/NaN | 2,320.0 | 146.0 | 15.89× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,779.9 | 11,282.7 | 15.93× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,308.9 | 11,331.5 | 16.00× faster |
| Arguments: unique equal nan | 8 elements | 4,965.2 | 309.8 | 16.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,380.7 | 11,314.2 | 16.03× faster |
| sum | 128 values, packed bool | 1,328.5 | 82.7 | 16.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,898.9 | 11,260.5 | 16.15× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,832.2 | 11,247.0 | 16.26× faster |
| Arguments: unique options | 8 elements | 8,912.5 | 547.8 | 16.27× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,070.0 | 1,710.0 | 16.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,585.0 | 1,670.0 | 16.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,610.0 | 1,660.0 | 16.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,375.2 | 321.8 | 16.71× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,849.0 | 169.0 | 16.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,632.5 | 155.3 | 16.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,160.0 | 1,640.0 | 17.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,817.2 | 104.5 | 17.39× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 221,525.5 | 12,605.2 | 17.57× faster |
| Arguments: var correction | 8 × 3, float64 | 5,337.0 | 299.2 | 17.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,190.0 | 1,410.0 | 18.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,679.5 | 305.0 | 18.62× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,224.0 | 10,333.3 | 19.09× faster |
| unique | 1,024 elements | 8,318.1 | 432.5 | 19.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,090.0 | 1,440.0 | 19.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,210.0 | 1,390.0 | 19.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,150.0 | 1,430.0 | 19.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,601.8 | 284.0 | 19.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,543.5 | 278.2 | 19.92× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,880.7 | 9,848.0 | 20.09× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,713.2 | 184.8 | 20.10× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,466.2 | 600.2 | 20.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,550.2 | 793.8 | 20.85× faster |
| unique: return counts | 512 elements | 7,170.0 | 340.0 | 21.09× faster |
| nansum | 3 elements, finite/NaN | 2,311.7 | 109.0 | 21.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,892.0 | 277.5 | 21.23× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,806.7 | 173.0 | 22.00× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,224.0 | 469.5 | 23.91× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,363.0 | 461.3 | 24.64× faster |
| coplanar: integer points | 576 elements | 20,357.2 | 807.8 | 25.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,869.2 | 886.5 | 25.80× faster |
| unique | 3 elements | 4,900.0 | 186.8 | 26.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,569.0 | 651.0 | 30.06× faster |
| sum | 16,384 values, packed bool | 7,965.2 | 247.5 | 32.18× faster |
| unique: axis=0, return index | 8 × 2 | 16,180.0 | 500.0 | 32.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,200.0 | 680.0 | 32.65× faster |
| unique: axis=0, return counts | 512 × 2 | 140,730.0 | 4,310.0 | 32.65× faster |
| std | 3 elements | 5,421.7 | 163.3 | 33.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,069.9 | 4,470.0 | 33.35× faster |
| unique: axis=0, return counts | 8 × 2 | 19,225.0 | 570.0 | 33.73× faster |
| isclose | 3 elements | 8,812.5 | 260.5 | 33.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,260.0 | 5,625.0 | 34.00× faster |
| unique: axis=0, return index | 512 × 2 | 140,760.0 | 3,900.0 | 36.09× faster |
| var | 3 elements | 4,736.2 | 122.5 | 38.66× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 71,517.1 | 1,840.0 | 38.87× faster |
| allclose | 3 elements | 9,980.5 | 156.3 | 63.88× faster |
| 3D vector cross product | pre-existing rows | 10,984.0 | 96.7 | 113.62× faster |
| cross | 3 elements | 11,034.5 | 92.5 | 119.23× faster |
| Array protocol: repr | 3 int64 elements | 12,889.5 | 106.5 | 120.99× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,161.7 | 156.0 | 135.65× faster |
| coplanar | 4 points | 14,400.5 | 57.0 | 252.64× faster |
| coplanar | 1,024 points | 731,098.3 | 1,027.0 | 711.88× faster |
| get vector math | Python setting | — | 57.5 | — |
| set vector math | Python setting | — | 59.4 | — |
| vector math | Python setting | — | 1,041.9 | — |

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
