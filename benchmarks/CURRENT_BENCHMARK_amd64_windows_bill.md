# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-22 01:43 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2887/2905**
Output reuse at or above 2.0× NumPy: **739/854**
Median nvarray vs NumPy: **3.83× faster** · Average nvarray vs NumPy: **5.79× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 15,356.2 | 204,094.7 | 13.29× slower |
| mean: empty rows **NumPy wins** | 576 elements | 9,061.8 | 13,010.0 | 1.44× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,280.5 | 18,543.2 | 1.30× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 14,713.0 | 15,846.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,500.0 | 22,052.3 | 1.08× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,286.0 | 15,252.5 | 1.07× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 78,378.3 | 83,383.0 | 1.06× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,860.0 | 8,350.5 | 1.06× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,364.1 | 1,412.9 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 20,596.9 | 21,329.3 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 86.5 | 89.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 87.0 | 89.5 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,399.6 | 1,437.1 | 1.03× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 3,896.7 | 3,999.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 87.3 | 89.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.4 | 51.3 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 86.8 | 87.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.5 | 50.6 | 1.00× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 12,158.0 | 11,955.0 | 1.02× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,784.8 | 5,609.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 257.4 | 249.3 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,258.5 | 9,891.2 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,010.0 | 18,301.0 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,624.0 | 11,884.0 | 1.06× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,107.0 | 24,425.8 | 1.07× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,227.0 | 8,628.3 | 1.07× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,878.3 | 8,297.8 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,932.5 | 11,122.5 | 1.07× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,093.2 | 7,539.0 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,197.0 | 6,704.0 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,536.0 | 11,559.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 103.3 | 95.1 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,016.6 | 38,455.9 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,192.5 | 23,951.2 | 1.09× faster |
| log1p | 1,024 elements | 7,868.7 | 7,107.5 | 1.11× faster |
| log10 | 1,024 elements | 6,096.0 | 5,505.0 | 1.11× faster |
| log2 | 1,024 elements | 9,296.3 | 8,338.3 | 1.11× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,284.5 | 11,012.5 | 1.12× faster |
| arcsinh | 1,024 elements | 19,028.2 | 17,048.3 | 1.12× faster |
| expm1 | 1,024 elements | 6,522.0 | 5,826.7 | 1.12× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,662.0 | 8,626.0 | 1.12× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,085.8 | 11,632.0 | 1.12× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,014.0 | 10,635.5 | 1.13× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,603.0 | 3,184.0 | 1.13× faster |
| sinh | 1,024 elements | 9,244.0 | 8,119.3 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 98,505.5 | 86,331.5 | 1.14× faster |
| arcsin | 1,024 elements | 6,849.5 | 5,998.0 | 1.14× faster |
| Array method: tolist | 3 elements | 139.3 | 121.9 | 1.14× faster |
| log | 1,024 elements | 5,869.5 | 5,120.5 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| arange: integer step float dtype | 10,000 elements | 5,427.0 | 4,698.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 16,970.0 | 14,671.0 | 1.16× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,802.8 | 1,552.5 | 1.16× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,063.7 | 6,880.0 | 1.17× faster |
| exp | 1,024 elements | 5,632.5 | 4,799.7 | 1.17× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,324.2 | 18,170.0 | 1.17× faster |
| arange: float stop | 10,000 elements | 5,352.0 | 4,553.3 | 1.18× faster |
| arange: fractional step | 10,000 elements | 5,527.5 | 4,696.3 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,167.7 | 48,515.8 | 1.18× faster |
| negative | 1,024 elements | 652.6 | 551.7 | 1.18× faster |
| Array method: reshape | 1,024 elements | 219.9 | 185.5 | 1.19× faster |
| arange: descending float | 10,000 elements | 5,568.8 | 4,695.0 | 1.19× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,792.5 | 1,504.0 | 1.19× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,797.0 | 1,507.2 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 134.0 | 112.2 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 339.8 | 283.6 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 246.0 | 205.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,750.0 | 1.20× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,938.7 | 1,612.3 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,854.2 | 61,196.8 | 1.21× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 83,977.3 | 69,399.5 | 1.21× faster |
| arange: float dtype | 10,000 elements | 5,427.8 | 4,460.7 | 1.22× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 721.3 | 590.7 | 1.22× faster |
| sin out **Below 2.0×** | 512 elements | 2,970.0 | 2,430.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.3 | 113.0 | 1.22× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,980.5 | 25,264.7 | 1.23× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,625.0 | 2,120.5 | 1.24× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,928.8 | 3,963.7 | 1.24× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,921.0 | 1,543.0 | 1.24× faster |
| arctan | 1,024 elements | 6,117.0 | 4,910.5 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,593.9 | 2,074.4 | 1.25× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 7,432.8 | 5,936.7 | 1.25× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,973.5 | 11,131.2 | 1.26× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,943.2 | 1,534.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,441.0 | 10,609.8 | 1.27× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,864.5 | 3,041.7 | 1.27× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 731.7 | 569.7 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,498.3 | 10,428.3 | 1.29× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,263.0 | 2,515.0 | 1.30× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,860.0 | 2,193.5 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,631.5 | 1,251.3 | 1.30× faster |
| Array method: reshape | 3 elements | 219.5 | 168.3 | 1.30× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,912.0 | 12,183.8 | 1.31× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,185.8 | 18,504.3 | 1.31× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,979.2 | 2,268.0 | 1.31× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 804.3 | 608.5 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 143.0 | 108.0 | 1.32× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 738.5 | 557.0 | 1.33× faster |
| logical and: int64 / float scalar | 10,000 elements | 16,387.0 | 12,316.7 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.0 | 130.7 | 1.33× faster |
| pow | 3 elements | 494.2 | 371.0 | 1.33× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 16,010.7 | 12,018.5 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,266.7 | 3,950.3 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 848,773.3 | 633,794.8 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 850,936.0 | 632,822.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 846,372.0 | 628,629.0 | 1.35× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 748.5 | 554.2 | 1.35× faster |
| power | 3 elements | 496.6 | 367.4 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 118,657.2 | 86,701.8 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 118,090.0 | 86,141.5 | 1.37× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 784.3 | 570.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 843,710.3 | 613,535.0 | 1.38× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,140.0 | 22,566.3 | 1.38× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,492.3 | 11,219.7 | 1.38× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 16,621.8 | 12,008.2 | 1.38× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 32,691.6 | 23,604.1 | 1.38× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,241.0 | 23,276.0 | 1.39× faster |
| arange: integer step float dtype | 576 elements | 775.0 | 559.5 | 1.39× faster |
| Array method: transpose | 1,024 elements | 332.7 | 235.5 | 1.41× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,257.6 | 7,242.5 | 1.42× faster |
| Array method: transpose | 3 elements | 341.0 | 240.8 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 849.9 | 600.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| float64 | scalar 3 | 129.0 | 90.5 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 1,400.0 | 1.43× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,845.7 | 11,067.5 | 1.43× faster |
| float64 | scalar 1,024 | 128.8 | 89.5 | 1.44× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,420.8 | 18,821.8 | 1.46× faster |
| arange: integer step | 576 elements | 716.3 | 485.5 | 1.48× faster |
| sqrt | 1,024 elements | 1,132.8 | 758.7 | 1.49× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,673.2 | 2,456.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,212.3 | 2,120.0 | 1.52× faster |
| floor | 1,024 elements | 694.2 | 457.1 | 1.52× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 190,365.8 | 124,580.7 | 1.53× faster |
| minimum | 512 × 1, float64 | 673.5 | 440.7 | 1.53× faster |
| ceil | 1,024 elements | 671.4 | 439.1 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 449.0 | 292.7 | 1.53× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,291.0 | 9,948.8 | 1.54× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 546.5 | 353.8 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 587.5 | 378.7 | 1.55× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 11,816.8 | 7,612.6 | 1.55× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 612.8 | 391.3 | 1.57× faster |
| add | 3 elements | 417.9 | 264.5 | 1.58× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 502.0 | 317.0 | 1.58× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,399.5 | 881.3 | 1.59× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,957.3 | 1,227.3 | 1.59× faster |
| Array method: ravel | 1,024 elements | 145.7 | 91.1 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| multiply | 3 elements | 441.1 | 275.4 | 1.60× faster |
| sqrt out **Below 2.0×** | 512 elements | 770.0 | 480.0 | 1.60× faster |
| Array method: ravel | 3 elements | 145.9 | 90.8 | 1.61× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,760.5 | 2,335.5 | 1.61× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 569.2 | 352.0 | 1.62× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 454,841.3 | 280,904.3 | 1.62× faster |
| 3D vector component-wise multiplication | pre-existing rows | 455.3 | 281.1 | 1.62× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 500.5 | 307.8 | 1.63× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,834.2 | 7,890.9 | 1.63× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,620.5 | 9,600.3 | 1.63× faster |
| iterable | 1,024 elements | 143.2 | 88.0 | 1.63× faster |
| integer minimum | 1,024 elements, int64 | 780.4 | 475.4 | 1.64× faster |
| subtract | 3 elements | 441.1 | 268.4 | 1.64× faster |
| 2D vector addition | pre-existing rows | 443.3 | 269.6 | 1.64× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 515.0 | 311.3 | 1.65× faster |
| iterable | 3 elements | 143.7 | 86.8 | 1.66× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,423.5 | 3,873.9 | 1.66× faster |
| arange: bool | 1 elements | 294.0 | 177.2 | 1.66× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,161.5 | 700.0 | 1.66× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 515.5 | 308.0 | 1.67× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,705.7 | 2,209.8 | 1.68× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 27,632.5 | 16,474.0 | 1.68× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 651.5 | 388.0 | 1.68× faster |
| trunc | 1,024 elements | 837.2 | 497.5 | 1.68× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 490.0 | 291.0 | 1.68× faster |
| zeros | 3 elements | 184.6 | 109.6 | 1.68× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 457.5 | 270.8 | 1.69× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 453.5 | 268.3 | 1.69× faster |
| 3D vector addition | pre-existing rows | 446.9 | 264.0 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,680.0 | 1,583.0 | 1.69× faster |
| arange: bool | 2 elements | 302.5 | 177.8 | 1.70× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,387.5 | 1,982.0 | 1.71× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 693.0 | 404.7 | 1.71× faster |
| maximum | 1,024 elements | 826.7 | 481.5 | 1.72× faster |
| fmax | 1,024 elements | 905.0 | 526.7 | 1.72× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 28,075.7 | 16,322.0 | 1.72× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,819.2 | 9,760.7 | 1.72× faster |
| divide | 1,024 elements | 1,154.8 | 664.1 | 1.74× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,146.2 | 11,558.3 | 1.74× faster |
| minimum | 1,024 elements | 827.7 | 474.2 | 1.75× faster |
| arange: descending float | 576 elements | 865.7 | 494.2 | 1.75× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 443,074.3 | 252,321.7 | 1.76× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,451.1 | 3,671.3 | 1.76× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,927.5 | 6,766.3 | 1.76× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,711.0 | 11,743.2 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 460.9 | 260.9 | 1.77× faster |
| fmin | 1,024 elements | 940.5 | 531.0 | 1.77× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 537.0 | 302.2 | 1.78× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 569.0 | 319.8 | 1.78× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 592.8 | 332.7 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,087.0 | 609.2 | 1.78× faster |
| true divide | 1,024 elements | 1,024.8 | 574.1 | 1.78× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 501.8 | 280.5 | 1.79× faster |
| fmin.different | 1,024 elements | 878.0 | 489.7 | 1.79× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,209.5 | 2,347.7 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,566.6 | 1,429.2 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,058.7 | 8,384.9 | 1.80× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,055.0 | 1,700.0 | 1.80× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 31,609.2 | 17,561.6 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,572.5 | 1,425.0 | 1.81× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 394,443.5 | 218,376.2 | 1.81× faster |
| arange: fractional step | 576 elements | 919.3 | 506.5 | 1.81× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 12,315.5 | 6,784.5 | 1.82× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,863.8 | 2,125.7 | 1.82× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 574.5 | 315.8 | 1.82× faster |
| nvarray | 3 elements | 193.9 | 106.5 | 1.82× faster |
| linalg.norm | 1,024 elements | 1,565.8 | 857.4 | 1.83× faster |
| isfinite | 1,024 elements | 786.2 | 430.5 | 1.83× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 504.5 | 276.0 | 1.83× faster |
| integer absolute | 1,024 elements, int64 | 1,028.3 | 560.7 | 1.83× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 608.7 | 331.5 | 1.84× faster |
| empty | 3 elements | 190.5 | 103.6 | 1.84× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 545.5 | 296.7 | 1.84× faster |
| zeros | 1,024 elements | 319.1 | 173.4 | 1.84× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,047.2 | 4,367.0 | 1.84× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 419,778.2 | 227,584.0 | 1.84× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 177,674.3 | 96,274.5 | 1.85× faster |
| interp.periodic | 1,024 elements | 52,737.2 | 28,503.0 | 1.85× faster |
| integer abs | 1,024 elements, int64 | 1,041.2 | 560.3 | 1.86× faster |
| logical and | 1,024 elements | 1,509.3 | 810.8 | 1.86× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 885.2 | 475.5 | 1.86× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,866.0 | 8,511.1 | 1.86× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 411,944.5 | 220,863.3 | 1.87× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,431.8 | 1,836.8 | 1.87× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 177,461.5 | 94,627.2 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,556.6 | 1,893.0 | 1.88× faster |
| abs | 1,024 elements | 747.2 | 397.6 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 472.4 | 251.1 | 1.88× faster |
| size | 3 elements | 259.5 | 137.5 | 1.89× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 22,303.2 | 11,817.3 | 1.89× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,976.8 | 4,750.0 | 1.89× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 513,514.8 | 271,704.5 | 1.89× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 486.7 | 257.0 | 1.89× faster |
| floor divide | 3 elements | 451.9 | 238.5 | 1.89× faster |
| absolute | 1,024 elements | 748.5 | 395.0 | 1.90× faster |
| size | 1,024 elements | 260.3 | 137.2 | 1.90× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,345.5 | 192,735.0 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 518.7 | 272.8 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 7,718.9 | 4,054.9 | 1.90× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 367,207.2 | 192,728.0 | 1.91× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 416,947.0 | 218,423.0 | 1.91× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 589.3 | 308.5 | 1.91× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,505.0 | 784.0 | 1.92× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 407,476.7 | 211,930.7 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| subtract | 1,024 elements | 786.3 | 408.8 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 8,625.6 | 4,484.5 | 1.92× faster |
| normalize | 1,024 elements | 3,152.5 | 1,634.7 | 1.93× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 97,286.5 | 50,428.0 | 1.93× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 430,956.0 | 223,188.8 | 1.93× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,324.5 | 3,792.0 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,681.3 | 1,387.1 | 1.93× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,457.8 | 1,783.8 | 1.94× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 538.3 | 277.5 | 1.94× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,750.7 | 5,024.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,080.1 | 553.8 | 1.95× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,858.5 | 42,992.0 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 364,325.8 | 186,762.0 | 1.95× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,192.5 | 2,149.0 | 1.95× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,857.4 | 4,022.8 | 1.95× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 364,783.3 | 186,554.3 | 1.96× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 417,636.0 | 213,561.0 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 596.0 | 304.7 | 1.96× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 609.2 | 311.0 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 503.5 | 257.0 | 1.96× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 25,426.0 | 12,921.0 | 1.97× faster |
| frombuffer.writable | 1,024 elements | 296.7 | 150.7 | 1.97× faster |
| Arguments: empty like shape | 8 × 3, float64 | 404.8 | 205.0 | 1.97× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 516.0 | 261.2 | 1.98× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 84,934.5 | 42,838.0 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,499.2 | 1,260.0 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,456.6 | 1,738.3 | 1.99× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,212.2 | 609.5 | 1.99× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,320.0 | 3,679.5 | 1.99× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 706.0 | 354.5 | 1.99× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 644.7 | 323.5 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 559.4 | 280.5 | 1.99× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,868.8 | 1,930.0 | 2.00× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,921.7 | 2,455.0 | 2.00× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 23,378.3 | 11,660.5 | 2.00× faster |
| Output reuse: assign float to float | 576 elements | 569.0 | 283.5 | 2.01× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 608.2 | 303.0 | 2.01× faster |
| Output reuse: assign int to int | 576 elements | 557.5 | 277.5 | 2.01× faster |
| Array method: max | 1,024 elements | 909.6 | 451.7 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,379.3 | 1,678.1 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 646.5 | 321.0 | 2.01× faster |
| isscalar | 3 elements | 666.5 | 330.7 | 2.02× faster |
| nvarray | 1,024 elements | 341.9 | 169.4 | 2.02× faster |
| arcsinh | 3 elements | 509.8 | 252.5 | 2.02× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 456,815.5 | 226,163.3 | 2.02× faster |
| signbit | 1,024 elements | 735.2 | 362.8 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,445.7 | 1,700.0 | 2.03× faster |
| isscalar | 1,024 elements | 651.8 | 321.3 | 2.03× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 630.0 | 2.03× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,772.0 | 3,330.5 | 2.03× faster |
| mod | 1,024 elements | 15,122.0 | 7,422.5 | 2.04× faster |
| multiply | 1,024 elements | 813.3 | 399.1 | 2.04× faster |
| frombuffer.writable | 3 elements | 295.5 | 145.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,740.2 | 1,832.0 | 2.04× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 192,190,266.7 | 94,110,133.3 | 2.04× faster |
| expm1 | 3 elements | 481.0 | 235.0 | 2.05× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| arcsin | 3 elements | 465.0 | 227.0 | 2.05× faster |
| empty | 1,024 elements | 238.8 | 116.6 | 2.05× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,668.0 | 3,251.0 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,659.1 | 3,245.8 | 2.05× faster |
| Output reuse: assign float to int | 576 elements | 618.0 | 300.5 | 2.06× faster |
| power | 1,024 elements | 17,906.0 | 8,705.2 | 2.06× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 43,586.0 | 21,178.6 | 2.06× faster |
| Array method: min | 1,024 elements | 902.5 | 438.4 | 2.06× faster |
| arctan | 3 elements | 441.0 | 213.8 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,127.3 | 1,998.0 | 2.07× faster |
| pow | 1,024 elements | 17,953.0 | 8,670.7 | 2.07× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 117,818.7 | 56,739.7 | 2.08× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,197.2 | 1,539.5 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 910.2 | 438.2 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,173.4 | 1,525.8 | 2.08× faster |
| Output reuse: assign bool to bool | 576 elements | 561.8 | 269.8 | 2.08× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 43,827.6 | 21,041.2 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,460.0 | 700.0 | 2.09× faster |
| Output reuse: tan | 8 × 3, float64 | 510.5 | 244.5 | 2.09× faster |
| remainder | 1,024 elements | 15,156.0 | 7,243.9 | 2.09× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 559.2 | 267.3 | 2.09× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 435,315.5 | 207,715.5 | 2.10× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,035.8 | 3,349.2 | 2.10× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,289.3 | 1,565.2 | 2.10× faster |
| exp | 3 elements | 469.5 | 223.3 | 2.10× faster |
| log2 | 3 elements | 478.7 | 227.3 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,402.0 | 1,612.9 | 2.11× faster |
| sin | 3 elements | 379.2 | 179.1 | 2.12× faster |
| arctan2 | 1,024 elements | 14,264.5 | 6,733.9 | 2.12× faster |
| sinh | 3 elements | 503.0 | 237.3 | 2.12× faster |
| Column-major output: less | 16 × 8, float64, transposed | 555.0 | 261.7 | 2.12× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 701,798.8 | 330,813.3 | 2.12× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 118,141.3 | 55,666.0 | 2.12× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 556.7 | 262.2 | 2.12× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 573.8 | 270.3 | 2.12× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 625.8 | 294.5 | 2.12× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 554.5 | 260.5 | 2.13× faster |
| arctan2 | 3 elements | 480.6 | 225.7 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 564.0 | 263.3 | 2.14× faster |
| log | 3 elements | 469.7 | 219.2 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,509.2 | 16,101.2 | 2.14× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 570.5 | 265.3 | 2.15× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,949.0 | 5,554.0 | 2.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,968.5 | 3,702.2 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,380.0 | 640.0 | 2.16× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,069.5 | 3,275.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,378.5 | 1,562.5 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,466.0 | 1,600.8 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,958.5 | 3,669.0 | 2.17× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,180.5 | 12,064.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 640.0 | 2.17× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,557.8 | 1,637.8 | 2.17× faster |
| frombuffer | 1,024 elements | 303.5 | 139.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,496.9 | 1,600.4 | 2.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 12,139.8 | 5,555.0 | 2.19× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,729.5 | 1,704.0 | 2.19× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,746.3 | 1,254.5 | 2.19× faster |
| integer mod | 3 elements, int64 | 436.3 | 199.1 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,701.6 | 1,688.3 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,764.5 | 1,716.8 | 2.19× faster |
| frombuffer | 3 elements | 304.2 | 138.8 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,763.3 | 803.5 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 768.9 | 350.3 | 2.19× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,497.5 | 1,593.5 | 2.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 385.8 | 175.8 | 2.19× faster |
| matmul | 1,024 elements | 1,130.3 | 514.7 | 2.20× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 644.2 | 292.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,299.9 | 2,400.0 | 2.21× faster |
| Output reuse: sin | 8 × 3, float64 | 471.7 | 213.0 | 2.21× faster |
| log1p | 3 elements | 486.7 | 219.7 | 2.22× faster |
| cumprod | 1,024 elements | 4,924.4 | 2,220.0 | 2.22× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,840.2 | 3,067.8 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,131.3 | 1,403.5 | 2.23× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 641.0 | 287.3 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,584.8 | 709.4 | 2.23× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 23,019.8 | 10,302.8 | 2.23× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 690.0 | 308.5 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,278.1 | 571.1 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,566.0 | 699.2 | 2.24× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,997.6 | 1,783.9 | 2.24× faster |
| empty like | 3 elements | 327.8 | 146.2 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,453.2 | 2,431.5 | 2.24× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 585.5 | 261.0 | 2.24× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 580.0 | 258.2 | 2.25× faster |
| Output reuse: add | 1,024 elements, packed float64 | 684.5 | 304.2 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 506.7 | 224.5 | 2.26× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,437.5 | 4,616.5 | 2.26× faster |
| integer floor divide | 3 elements, int64 | 440.1 | 194.2 | 2.27× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,395.7 | 4,577.5 | 2.27× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,849.6 | 1,689.8 | 2.28× faster |
| squared length | 16,384 values, packed bool | 821.2 | 360.5 | 2.28× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,535.5 | 673.3 | 2.28× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,959.0 | 9,182.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.9 | 2,800.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,547.3 | 1,551.2 | 2.29× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,414.8 | 618.3 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 839.7 | 366.8 | 2.29× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 702.7 | 306.8 | 2.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,633.5 | 3,330.3 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,559.7 | 2,424.8 | 2.29× faster |
| sqrt out | 8 elements | 390.0 | 170.0 | 2.29× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,377.2 | 5,394.8 | 2.29× faster |
| integer negative | 1,024 elements, int64 | 648.1 | 282.4 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,157.8 | 1,810.9 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,782.4 | 1,643.7 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 571.1 | 247.7 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 569.5 | 246.9 | 2.31× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 609.5 | 263.7 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.3 | 1,576.6 | 2.31× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,767.0 | 2,916.2 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,499.9 | 2,800.0 | 2.32× faster |
| Output reuse: cos | 8 × 3, float64 | 477.3 | 205.5 | 2.32× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 597.7 | 257.2 | 2.32× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 527.7 | 227.0 | 2.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,744.8 | 4,619.5 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,966.4 | 1,702.3 | 2.33× faster |
| isinf | 1,024 elements | 818.0 | 351.0 | 2.33× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 720.7 | 309.3 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,527.0 | 4,506.0 | 2.34× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 555.7 | 237.7 | 2.34× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,182.0 | 505.5 | 2.34× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,554.5 | 1,942.5 | 2.34× faster |
| argmax | 1,024 elements | 1,263.7 | 538.3 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.8 | 1,533.6 | 2.35× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 529.0 | 225.2 | 2.35× faster |
| arccos | 3 elements | 417.9 | 177.9 | 2.35× faster |
| where(condition): 1d | 8 elements | 400.0 | 170.0 | 2.35× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,728.5 | 4,982.3 | 2.35× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,660.8 | 2,828.2 | 2.36× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 528.0 | 224.0 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,310.0 | 2.36× faster |
| dot | 1,024 elements | 857.2 | 363.2 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,925.0 | 1,662.5 | 2.36× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 7,030.0 | 2,976.2 | 2.36× faster |
| Output reuse: subtract | 512 × 3, float64 | 911.0 | 385.5 | 2.36× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 528.2 | 223.5 | 2.36× faster |
| Output reuse: greater | 512 × 3, float64 | 867.2 | 366.8 | 2.36× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 558.3 | 236.0 | 2.37× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,180.8 | 2,610.1 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,172.7 | 1,761.7 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,610.5 | 1,523.4 | 2.37× faster |
| square | 3 elements | 462.5 | 194.8 | 2.37× faster |
| Output reuse: amax | 512 × 3, float64 | 15,502.8 | 6,523.5 | 2.38× faster |
| log10 | 3 elements | 516.0 | 217.0 | 2.38× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 623.5 | 262.0 | 2.38× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 697,357.5 | 292,642.0 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,459.2 | 2,290.2 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.0 | 8,199.9 | 2.38× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 42,248.0 | 17,715.5 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,007.8 | 1,680.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 8,300.0 | 2.39× faster |
| radians | 3 elements | 371.7 | 155.7 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,752.3 | 1,571.5 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 454.2 | 190.2 | 2.39× faster |
| Output reuse: radians | 8 × 3, float64 | 385.3 | 161.3 | 2.39× faster |
| deg2rad | 3 elements | 374.7 | 156.6 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 487.2 | 203.6 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,735.5 | 1,560.2 | 2.39× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 749.3 | 312.5 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.6 | 625.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,038.7 | 1,682.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,361.7 | 566.8 | 2.40× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 458.0 | 190.5 | 2.40× faster |
| isfinite | 3 elements | 469.0 | 195.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,171.9 | 1,318.8 | 2.41× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,510.5 | 5,189.5 | 2.41× faster |
| equal | 1,024 elements | 673.7 | 279.3 | 2.41× faster |
| Column-major output: add | 16 × 8, float64, transposed | 633.2 | 262.2 | 2.41× faster |
| cos | 3 elements | 377.6 | 156.2 | 2.42× faster |
| ndim | 1,024 elements | 229.0 | 94.7 | 2.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 943.3 | 390.3 | 2.42× faster |
| Arguments: bincount weights | 512 elements | 1,065.0 | 440.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| Array protocol: pickle | 3 int64 elements | 5,460.9 | 2,252.1 | 2.42× faster |
| signbit | 3 elements | 443.3 | 182.8 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,837.5 | 757.4 | 2.43× faster |
| Arguments: transpose axes | 8 × 3, float64 | 495.0 | 204.0 | 2.43× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 280.0 | 2.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,605.0 | 660.5 | 2.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 368.3 | 151.5 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,158.2 | 1,710.2 | 2.43× faster |
| tan | 3 elements | 384.7 | 158.2 | 2.43× faster |
| Output reuse: amin | 512 × 3, float64 | 15,372.5 | 6,318.5 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,330.9 | 546.9 | 2.43× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,097.8 | 4,558.7 | 2.43× faster |
| floor | 3 elements | 394.4 | 162.0 | 2.43× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,263.0 | 5,031.2 | 2.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,191.3 | 898.5 | 2.44× faster |
| isnan | 3 elements | 420.7 | 172.5 | 2.44× faster |
| Output reuse: square | 8 × 3, float64 | 374.5 | 153.5 | 2.44× faster |
| integer operator.power | 1,024 elements, int64 | 2,197.2 | 900.5 | 2.44× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 554.5 | 227.0 | 2.44× faster |
| integer remainder | 3 elements, int64 | 464.4 | 190.1 | 2.44× faster |
| greater equal | 1,024 elements | 693.0 | 283.4 | 2.45× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 647.2 | 264.5 | 2.45× faster |
| isinf | 3 elements | 474.3 | 193.7 | 2.45× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 670.5 | 273.8 | 2.45× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 200.0 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 614.5 | 250.8 | 2.45× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 172,885.5 | 70,516.2 | 2.45× faster |
| not equal | 1,024 elements | 724.6 | 295.5 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,822.3 | 1,150.4 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,766.8 | 1,534.8 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,600.0 | 8,800.0 | 2.45× faster |
| ndim | 3 elements | 229.0 | 93.3 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,843.4 | 1,564.8 | 2.46× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,712.3 | 4,767.5 | 2.46× faster |
| floor divide | 1,024 elements | 14,610.0 | 5,944.8 | 2.46× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,308.5 | 1,345.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,950.0 | 7,699.9 | 2.46× faster |
| Output reuse: sign | 512 × 3, float64 | 1,449.0 | 588.5 | 2.46× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 636.5 | 258.5 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 614.5 | 249.2 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,892.2 | 1,578.1 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,858.2 | 1,963.7 | 2.47× faster |
| logical and | 3 elements | 421.9 | 170.5 | 2.47× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 495.0 | 200.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,869.9 | 1,562.1 | 2.48× faster |
| degrees | 3 elements | 372.2 | 150.1 | 2.48× faster |
| fromiter | 3 elements | 706.5 | 284.7 | 2.48× faster |
| ceil | 3 elements | 413.4 | 166.6 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,694.5 | 682.8 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,395.7 | 562.1 | 2.48× faster |
| Output reuse: square | 512 × 3, float64 | 734.5 | 295.7 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,292.6 | 520.3 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,244.5 | 500.8 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,053.5 | 1,630.5 | 2.49× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 158,464.5 | 63,716.8 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,158.2 | 1,671.9 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,046.5 | 1,626.6 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,357.0 | 1,751.2 | 2.49× faster |
| less equal | 1,024 elements | 696.0 | 279.5 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,800.0 | 7,550.0 | 2.49× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,742.6 | 699.2 | 2.49× faster |
| greater | 1,024 elements | 701.9 | 281.5 | 2.49× faster |
| Array method: flatten | 3 elements | 284.9 | 114.2 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,768.0 | 1,510.2 | 2.50× faster |
| integer pow | 1,024 elements, int64 | 2,031.4 | 813.9 | 2.50× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,374.5 | 3,753.7 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,478.5 | 591.8 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,979.3 | 1,590.2 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,777.3 | 1,509.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 10,500.1 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,800.0 | 8,700.1 | 2.51× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 157,554.3 | 62,849.2 | 2.51× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 800,947.0 | 319,161.5 | 2.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,494.9 | 2,185.9 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,426.2 | 567.2 | 2.51× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 58,400,916.7 | 23,224,866.7 | 2.51× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,619.5 | 1,439.3 | 2.51× faster |
| column stack | 1,024 elements | 3,476.2 | 1,381.8 | 2.52× faster |
| less | 1,024 elements | 708.1 | 281.4 | 2.52× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,971.5 | 2,371.8 | 2.52× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,519.0 | 8,941.5 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,991.8 | 1,584.4 | 2.52× faster |
| operator.matmul | 1,024 elements | 996.0 | 395.3 | 2.52× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 498.2 | 197.5 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.1 | 4,000.0 | 2.52× faster |
| logical or | 1,024 elements | 1,431.8 | 566.0 | 2.53× faster |
| 2D vector component-wise division | pre-existing rows | 501.3 | 198.1 | 2.53× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,107.2 | 3,200.9 | 2.53× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 29,731.5 | 11,735.3 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,423.8 | 561.7 | 2.53× faster |
| Arguments: interp period | 512 elements | 21,095.0 | 8,320.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,226.0 | 2,454.0 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,317.6 | 519.1 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 623.8 | 245.3 | 2.54× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,218.5 | 4,012.7 | 2.55× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,074.5 | 3,169.8 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,860.0 | 730.0 | 2.55× faster |
| transpose | 1 × 3 | 443.3 | 173.8 | 2.55× faster |
| Output reuse: isnan | 512 × 3, float64 | 600.2 | 235.3 | 2.55× faster |
| integer power | 1,024 elements, int64 | 2,085.6 | 816.8 | 2.55× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,414.0 | 2,903.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,148.8 | 1,623.8 | 2.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,063.5 | 4,321.3 | 2.56× faster |
| empty like | 1,024 elements | 375.7 | 146.7 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,750.0 | 8,100.0 | 2.56× faster |
| integer operator.negative | 1,024 elements, int64 | 681.9 | 266.1 | 2.56× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,070.7 | 3,143.2 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 453,004.0 | 176,222.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 45,007.0 | 17,502.0 | 2.57× faster |
| squeeze | 1 × 16 × 64 | 433.0 | 168.3 | 2.57× faster |
| Output reuse: add | 512 × 3, float64 | 1,025.0 | 398.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,207.8 | 1,245.3 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,300.1 | 10,200.0 | 2.58× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,485.0 | 2,902.5 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,482.4 | 1,737.9 | 2.58× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,550.0 | 2.58× faster |
| hypot | 3 elements | 423.6 | 164.1 | 2.58× faster |
| Array method: copy | 3 elements | 284.1 | 110.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,784.4 | 1,465.2 | 2.58× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 462.3 | 178.8 | 2.59× faster |
| Output reuse: less | 512 × 3, float64 | 842.5 | 325.8 | 2.59× faster |
| logical not | 1,024 elements | 1,152.7 | 445.0 | 2.59× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,123.5 | 1,205.0 | 2.59× faster |
| rad2deg | 3 elements | 389.5 | 150.2 | 2.59× faster |
| rint | 1,024 elements | 801.7 | 309.0 | 2.59× faster |
| squared length | 1,024 elements | 901.5 | 347.4 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,350.4 | 520.3 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,130.1 | 1,205.9 | 2.60× faster |
| logical and: int64 / float scalar first | 576 elements | 2,074.8 | 798.7 | 2.60× faster |
| squared length | 128 values, packed bool | 256.0 | 98.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| interp.unordered | 1,024 elements | 43,290.0 | 16,645.3 | 2.60× faster |
| Column-major output: square | 16 × 8, float64, transposed | 572.7 | 220.0 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,182.7 | 4,677.5 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 6,280.0 | 2,410.0 | 2.61× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 573,026.8 | 219,861.0 | 2.61× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 573,309.0 | 219,941.3 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,435.5 | 550.0 | 2.61× faster |
| rint | 3 elements | 425.8 | 163.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,450.0 | 4,000.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,450.0 | 4,000.0 | 2.61× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,639.2 | 2,924.0 | 2.61× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,477.5 | 248,862.5 | 2.61× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,136.5 | 3,109.8 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 10,050.0 | 2.62× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,331.5 | 1,271.5 | 2.62× faster |
| shape | 1,024 elements | 244.5 | 93.3 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 10,100.0 | 2.62× faster |
| Array method: astype | 3 elements | 386.4 | 147.2 | 2.62× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,104.5 | 3,088.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 4,000.0 | 2.62× faster |
| bitwise not | 3 elements | 401.9 | 153.1 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,309.8 | 1,260.2 | 2.63× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 688,366.7 | 262,051.0 | 2.63× faster |
| logical and: int64 / float scalar | 576 elements | 2,134.0 | 812.2 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,400.0 | 7,000.1 | 2.63× faster |
| arange: float stop | 576 elements | 733.5 | 279.0 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,560.5 | 1,734.4 | 2.63× faster |
| Output reuse: not equal | 512 × 3, float64 | 844.8 | 320.7 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,015.3 | 385.3 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,494.9 | 1,705.5 | 2.64× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,220.8 | 3,876.2 | 2.64× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 153,739.0 | 58,270.8 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 435.2 | 164.9 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,632.8 | 1,754.7 | 2.64× faster |
| Arguments: astype dtype | 8 × 3, float64 | 408.2 | 154.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: astype | 1,024 elements | 1,030.8 | 390.0 | 2.64× faster |
| integer less | 1,024 elements, int64 | 776.3 | 293.5 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,246.3 | 2,360.2 | 2.65× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 12,962.0 | 4,896.3 | 2.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 562.7 | 212.5 | 2.65× faster |
| Array protocol: unpickle | 3 int64 elements | 3,741.8 | 1,412.3 | 2.65× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 155,076.2 | 58,523.3 | 2.65× faster |
| shape | 3 elements | 245.5 | 92.5 | 2.65× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,189.8 | 825.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,658.6 | 1,753.9 | 2.66× faster |
| Output reuse: less equal | 512 × 3, float64 | 846.0 | 318.5 | 2.66× faster |
| invert | 3 elements | 377.3 | 142.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.3 | 1,676.6 | 2.66× faster |
| frombuffer.offset | 1,024 elements | 759.2 | 285.7 | 2.66× faster |
| atleast 1d | 3 elements | 287.0 | 108.0 | 2.66× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,107.5 | 2,671.7 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,948.8 | 1,860.2 | 2.66× faster |
| bitwise invert | 3 elements | 406.1 | 152.6 | 2.66× faster |
| atleast 1d | 1,024 elements | 287.5 | 108.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,275.4 | 478.9 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,014.5 | 380.5 | 2.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,500.0 | 2.67× faster |
| transpose | 16 × 64 | 442.5 | 165.5 | 2.67× faster |
| integer less equal | 1,024 elements, int64 | 781.1 | 291.8 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.1 | 1,564.1 | 2.68× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,044.5 | 2,257.7 | 2.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,144.9 | 7,882.0 | 2.68× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,184.0 | 813.7 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,403.9 | 523.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,284.8 | 1,222.7 | 2.69× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,541.7 | 3,175.3 | 2.69× faster |
| 2D vector absolute value | pre-existing rows | 384.7 | 142.9 | 2.69× faster |
| integer greater | 1,024 elements, int64 | 781.7 | 290.4 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 389.5 | 144.6 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,927.0 | 715.2 | 2.69× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,023.2 | 750.7 | 2.69× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,481.7 | 125,223.3 | 2.70× faster |
| allclose | 128 × 128, strided float64, broadcast column | 74,104.2 | 27,493.5 | 2.70× faster |
| Output reuse: equal | 512 × 3, float64 | 846.5 | 314.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,400.0 | 10,900.0 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,687.9 | 1,736.7 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 20,935.5 | 7,751.6 | 2.70× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 356,975.7 | 132,163.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,979.7 | 1,103.1 | 2.70× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,518.2 | 124,569.7 | 2.70× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 13,958.2 | 5,163.5 | 2.70× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,962.3 | 5,533.5 | 2.70× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 926,673.7 | 342,469.5 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,112.5 | 410.9 | 2.71× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,192.2 | 26,662.3 | 2.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,717.0 | 3,956.0 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,115.2 | 411.3 | 2.71× faster |
| operator.divmod | 3 elements | 1,183.2 | 436.2 | 2.71× faster |
| inner | 1,024 elements | 1,251.7 | 461.3 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,348.0 | 1,233.6 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,063.0 | 391.2 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,799.9 | 2,499.9 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 357,297.8 | 131,318.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,450.0 | 10,800.0 | 2.73× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,088.2 | 1,132.5 | 2.73× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,764.5 | 2,479.2 | 2.73× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 456.7 | 167.3 | 2.73× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 388,532.0 | 142,211.5 | 2.73× faster |
| integer negative | 3 elements, int64 | 394.4 | 144.2 | 2.73× faster |
| integer greater equal | 1,024 elements, int64 | 794.3 | 290.4 | 2.74× faster |
| around.decimals | 3 elements | 3,158.5 | 1,154.5 | 2.74× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 411,110.5 | 150,040.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,600.0 | 10,800.1 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,984.0 | 1,451.7 | 2.74× faster |
| concatenate | 1,024 elements | 1,326.2 | 483.0 | 2.75× faster |
| count nonzero | 3 elements | 294.7 | 107.3 | 2.75× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,379.0 | 1,229.2 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| copysign | 3 elements | 481.3 | 175.0 | 2.75× faster |
| atleast 2d | 1,024 elements | 568.5 | 206.5 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,415.6 | 513.7 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,089.1 | 7,651.6 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 7,399.9 | 2.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,694.5 | 614.5 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,293.8 | 468.7 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,541.8 | 1,644.5 | 2.76× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 748.3 | 270.8 | 2.76× faster |
| bincount | 3 elements | 427.0 | 154.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,699.9 | 1,700.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 373.2 | 135.0 | 2.76× faster |
| operator.floordiv | 3 elements | 488.8 | 176.6 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,650.0 | 2,400.0 | 2.77× faster |
| reshape | 1,024 elements | 848.3 | 306.0 | 2.77× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 837.5 | 302.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,384.4 | 1,219.5 | 2.78× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 52,919.5 | 19,067.3 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,287.9 | 1,184.4 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,166.8 | 1,140.2 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 918.5 | 330.5 | 2.78× faster |
| Column-major output: add | 16 × 8, int64, transposed | 781.7 | 281.3 | 2.78× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 950.2 | 341.5 | 2.78× faster |
| Output reuse: floor | 8 × 3, float64 | 368.0 | 132.2 | 2.78× faster |
| squared distance | 1,024 elements | 1,928.6 | 692.9 | 2.78× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 713.3 | 256.2 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,312.1 | 1,188.7 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,336.8 | 838.5 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,316.4 | 1,189.8 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,143.4 | 1,486.3 | 2.79× faster |
| maximum | 3 elements | 453.3 | 162.6 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,353.5 | 485.2 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,507.0 | 1,614.5 | 2.79× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 413,144.0 | 147,929.5 | 2.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,527.7 | 546.9 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,380.9 | 1,210.2 | 2.79× faster |
| unravel index | 3 elements | 1,045.8 | 374.2 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 7,300.1 | 2.79× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,992.8 | 2,143.2 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 464.8 | 2.80× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 400.0 | 2.80× faster |
| Array protocol: contains | 1,024 int64 elements | 2,103.0 | 750.7 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,596.9 | 569.5 | 2.80× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,021.3 | 3,211.0 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,649.6 | 587.1 | 2.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 397.0 | 141.2 | 2.81× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,539.5 | 547.7 | 2.81× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 782,881.5 | 278,373.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,037.1 | 1,789.5 | 2.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.5 | 149.2 | 2.82× faster |
| result type | 3 elements | 235.3 | 83.5 | 2.82× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,131.0 | 3,589.2 | 2.82× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,831.5 | 4,188.7 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 673.4 | 238.3 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,335.5 | 1,533.2 | 2.83× faster |
| array | 3 elements | 380.6 | 134.6 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,518.4 | 536.7 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.3 | 464.1 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,913.7 | 1,735.2 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,334.0 | 1,529.7 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,002.3 | 1,410.5 | 2.84× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,560.2 | 2,663.9 | 2.84× faster |
| trunc | 3 elements | 447.0 | 157.5 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 783.2 | 275.8 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 936.0 | 329.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,150.0 | 2.84× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 459.3 | 161.5 | 2.84× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,940.8 | 1,385.5 | 2.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,506.6 | 529.7 | 2.84× faster |
| minimum | 3 elements | 458.3 | 161.0 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 785.2 | 275.8 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,383.6 | 485.5 | 2.85× faster |
| Array method: flatten | 1,024 elements | 524.7 | 183.9 | 2.85× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,250.0 | 1,840.0 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,144.5 | 400.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 9,400.1 | 2.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,036.0 | 362.0 | 2.86× faster |
| result type | 1,024 elements | 237.5 | 83.0 | 2.86× faster |
| count nonzero | 16,384 values, packed bool | 801.0 | 279.8 | 2.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 701.0 | 244.5 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,394.1 | 485.9 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,275.8 | 1,489.5 | 2.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,118.7 | 389.5 | 2.87× faster |
| integer divmod | 3 elements, int64 | 1,092.5 | 380.3 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,661.7 | 1,622.3 | 2.87× faster |
| sign | 3 elements | 384.4 | 133.8 | 2.87× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 9,219.6 | 3,206.8 | 2.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,333.2 | 463.7 | 2.88× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 635.7 | 221.0 | 2.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.1 | 397.7 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,938.3 | 1,714.8 | 2.88× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 500.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,871.5 | 1,689.8 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,350.0 | 468.0 | 2.88× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 22,538.5 | 7,809.7 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,958.7 | 3,450.3 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,098.4 | 1,419.5 | 2.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 996.3 | 345.0 | 2.89× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,817.0 | 117,675.8 | 2.89× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 174,829.3 | 60,524.8 | 2.89× faster |
| Array method: copy | 1,024 elements | 527.5 | 182.5 | 2.89× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,369.2 | 118,741.5 | 2.89× faster |
| isnan | 1,024 elements | 739.0 | 255.5 | 2.89× faster |
| Output reuse: rint | 8 × 3, float64 | 359.5 | 124.3 | 2.89× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 170,837.7 | 59,035.5 | 2.89× faster |
| logical xor | 1,024 elements | 2,142.7 | 740.2 | 2.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,398.4 | 482.8 | 2.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.3 | 457.8 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,377.3 | 475.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,941.8 | 1,703.9 | 2.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,284.8 | 443.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,405.5 | 484.4 | 2.90× faster |
| round.decimals | 3 elements | 3,599.5 | 1,240.0 | 2.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,324.6 | 456.3 | 2.90× faster |
| concatenate | 3 elements | 803.8 | 276.8 | 2.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.2 | 395.7 | 2.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 996.5 | 343.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,684.8 | 1,612.1 | 2.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 668.5 | 230.0 | 2.91× faster |
| reshape | 3 elements | 827.7 | 284.7 | 2.91× faster |
| integer abs | 3 elements, int64 | 384.2 | 132.1 | 2.91× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,384.3 | 145,752.5 | 2.91× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,637.5 | 562.3 | 2.91× faster |
| Arguments: bincount weights | 8 elements | 591.5 | 203.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,397.3 | 479.3 | 2.92× faster |
| fmax | 3 elements | 502.3 | 172.3 | 2.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,014.2 | 347.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,807.4 | 1,642.6 | 2.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,059.8 | 362.0 | 2.93× faster |
| integer absolute | 3 elements, int64 | 384.5 | 131.2 | 2.93× faster |
| count nonzero | 1,024 elements | 986.0 | 336.5 | 2.93× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,085.0 | 370.0 | 2.93× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,654.0 | 1,245.5 | 2.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 993.7 | 338.5 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 418.4 | 2.94× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 707.2 | 240.5 | 2.94× faster |
| fabs | 3 elements | 450.0 | 153.0 | 2.94× faster |
| sqrt | 3 elements | 373.9 | 127.1 | 2.94× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,206.3 | 9,242.7 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,299.9 | 1,800.0 | 2.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,326.6 | 450.0 | 2.95× faster |
| atleast 2d | 3 elements | 569.7 | 193.3 | 2.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,000.0 | 7,799.9 | 2.95× faster |
| Output reuse: abs | 8 × 3, float64 | 407.0 | 138.0 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,278.9 | 433.6 | 2.95× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,530.5 | 518.8 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,145.7 | 388.3 | 2.95× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,600.5 | 1,219.5 | 2.95× faster |
| Output reuse: sign | 8 × 3, float64 | 376.5 | 127.5 | 2.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,712.9 | 579.7 | 2.95× faster |
| isclose | 128 × 128, strided int64, broadcast column | 81,748.7 | 27,647.5 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,238.7 | 418.7 | 2.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,533.6 | 518.4 | 2.96× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,864.8 | 14,482.5 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,393.0 | 470.3 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,052.5 | 692.8 | 2.96× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 621,205.0 | 209,658.0 | 2.96× faster |
| fmin | 3 elements | 503.0 | 169.8 | 2.96× faster |
| add | 1,024 elements | 779.1 | 262.9 | 2.96× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 19,808.3 | 6,679.9 | 2.97× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,730.0 | 920.0 | 2.97× faster |
| integer equal | 1,024 elements, int64 | 729.6 | 245.9 | 2.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 413,697.5 | 139,381.2 | 2.97× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 165,180.0 | 55,629.5 | 2.97× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,287.5 | 433.6 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,444.5 | 486.3 | 2.97× faster |
| integer operator.less | 1,024 elements, int64 | 821.5 | 276.4 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,060.9 | 1,029.7 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 988.5 | 332.5 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,254.3 | 421.9 | 2.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,405.5 | 472.7 | 2.97× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,407.0 | 473.0 | 2.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,396.8 | 469.4 | 2.98× faster |
| diagonal | 1 × 3 | 717.0 | 240.8 | 2.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,904.3 | 639.1 | 2.98× faster |
| Output reuse: negative | 8 × 3, float64 | 410.7 | 137.8 | 2.98× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,165.0 | 2,067.3 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,347.3 | 451.6 | 2.98× faster |
| arange | 3 elements | 445.7 | 149.4 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,353.5 | 1,791.4 | 2.99× faster |
| divide | 3 elements | 450.3 | 150.6 | 2.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,019.8 | 2,012.3 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.7 | 385.9 | 2.99× faster |
| 2D tile | 48 × 64, reps (2, 3) | 10,086.5 | 3,369.5 | 2.99× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,128.0 | 9,716.5 | 3.00× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 621,213.5 | 207,100.3 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 6,800.1 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,347.7 | 449.2 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,049.2 | 682.2 | 3.00× faster |
| square | 1,024 elements | 815.5 | 271.5 | 3.00× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 163,419.5 | 54,387.2 | 3.00× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,170.5 | 389.5 | 3.01× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 893,211.3 | 297,004.5 | 3.01× faster |
| nonzero | 3 elements | 595.5 | 198.0 | 3.01× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,924.5 | 3,964.8 | 3.01× faster |
| random.rand | 1,024 elements | 7,886.5 | 2,621.5 | 3.01× faster |
| true divide | 3 elements | 426.3 | 141.7 | 3.01× faster |
| absolute | 3 elements | 413.1 | 137.0 | 3.02× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.9 | 418.8 | 3.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 6,100.0 | 3.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,400.0 | 6,100.0 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,371.9 | 454.7 | 3.02× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,108.5 | 367.2 | 3.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,265.7 | 419.2 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,409.8 | 1,791.4 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.0 | 8,700.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,000.1 | 8,600.0 | 3.02× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,163.8 | 2,038.5 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,122.3 | 370.7 | 3.03× faster |
| diagonal | 32 × 32 | 730.0 | 240.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,866.0 | 1,600.0 | 3.04× faster |
| abs | 3 elements | 416.2 | 136.8 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,327.0 | 435.9 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 8,600.1 | 3.05× faster |
| flip | 1,024 elements | 506.5 | 166.3 | 3.05× faster |
| flip | 3 elements | 503.5 | 165.3 | 3.05× faster |
| Output reuse: invert | 8 × 3, int64 | 369.5 | 121.2 | 3.05× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,177.7 | 3,338.5 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,117.6 | 1,022.3 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,499.9 | 1,800.0 | 3.06× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,794.8 | 1,241.7 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,350.0 | 8,600.1 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,295.3 | 1,728.1 | 3.06× faster |
| Output reuse: ceil | 8 × 3, float64 | 368.8 | 120.2 | 3.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,205.0 | 1,370.0 | 3.07× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,151.2 | 375.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 364.7 | 118.7 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 21,105.9 | 6,861.7 | 3.08× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,015.2 | 330.0 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,960.5 | 1,612.1 | 3.08× faster |
| Output reuse: positive | 8 × 3, float64 | 399.3 | 129.8 | 3.08× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,760.2 | 571.9 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,371.9 | 1,419.5 | 3.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,725.0 | 560.0 | 3.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,063.5 | 345.0 | 3.08× faster |
| frombuffer.offset | 3 elements | 640.3 | 207.5 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,834.4 | 1,566.4 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,643.0 | 1,504.3 | 3.09× faster |
| Arguments: fromiter count | 8 Python integers | 906.5 | 293.2 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.3 | 370.3 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.2 | 419.5 | 3.10× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,437,787.3 | 463,721.5 | 3.10× faster |
| logical xor | 3 elements | 445.4 | 143.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,453.5 | 468.0 | 3.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 693.5 | 223.2 | 3.11× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,077.5 | 2,599.8 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,104.7 | 355.5 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,106.3 | 355.9 | 3.11× faster |
| integer not equal | 1,024 elements, int64 | 762.1 | 245.1 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,372.7 | 441.4 | 3.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 21,045.7 | 6,757.8 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,867.2 | 1,241.4 | 3.12× faster |
| negative | 3 elements | 395.9 | 127.1 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,000.0 | 3,850.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,752.7 | 561.7 | 3.12× faster |
| where | 1,024 elements | 2,150.2 | 688.8 | 3.12× faster |
| Column-major output: less | 128 × 256, float64, transposed | 10,099.4 | 3,233.9 | 3.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,716.0 | 549.2 | 3.12× faster |
| integer operator.remainder | 3 elements, int64 | 516.2 | 164.8 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 21,201.2 | 6,766.8 | 3.13× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,110.5 | 354.3 | 3.13× faster |
| linspace: dtype=float64 | 512 samples | 6,270.0 | 2,000.0 | 3.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,803.5 | 1,212.9 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.8 | 357.8 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,816.8 | 1,533.6 | 3.14× faster |
| integer operator.greater | 1,024 elements, int64 | 860.5 | 273.9 | 3.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.9 | 428.1 | 3.14× faster |
| integer positive | 3 elements, int64 | 390.5 | 124.3 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,149.2 | 365.6 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,825.4 | 1,216.4 | 3.14× faster |
| positive | 3 elements | 383.9 | 122.0 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,160.5 | 368.8 | 3.15× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 10,100.0 | 3,209.0 | 3.15× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,618.7 | 1,147.5 | 3.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 887.2 | 281.3 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,400.4 | 1,393.4 | 3.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 384.0 | 121.5 | 3.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 872.6 | 276.1 | 3.16× faster |
| logical or | 3 elements | 432.2 | 136.6 | 3.16× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,757.2 | 10,039.0 | 3.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 373.5 | 118.0 | 3.17× faster |
| integer maximum | 3 elements, int64 | 427.0 | 134.9 | 3.17× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 10,174.5 | 3,207.8 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,399.9 | 1,700.0 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.9 | 446.9 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.3 | 353.1 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,406.3 | 1,700.4 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,361.3 | 428.1 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,217.5 | 697.3 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,145.7 | 360.2 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.6 | 358.6 | 3.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,040.0 | 8,170.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,350.0 | 9,200.0 | 3.19× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,484.0 | 3,284.7 | 3.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,531.6 | 1,732.4 | 3.19× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,307.3 | 1,974.7 | 3.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,411.7 | 1,693.4 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,804.3 | 1,189.5 | 3.20× faster |
| logical not | 3 elements | 382.7 | 119.6 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 499.9 | 3.20× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,386.0 | 433.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,375.8 | 429.7 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.4 | 361.3 | 3.20× faster |
| integer minimum | 3 elements, int64 | 428.8 | 133.7 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,912.5 | 1,532.0 | 3.21× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,185.5 | 369.5 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,693.7 | 1,774.2 | 3.21× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,568.2 | 2,668.2 | 3.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 10,195.9 | 3,172.0 | 3.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,115.2 | 346.9 | 3.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,762.1 | 548.0 | 3.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,989.0 | 2,484.5 | 3.22× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 10,175.5 | 3,162.2 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,696.9 | 1,769.5 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,450.1 | 7,900.0 | 3.22× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,110.5 | 344.5 | 3.22× faster |
| argmin | 1,024 elements | 1,279.8 | 396.8 | 3.23× faster |
| Output reuse: concatenate | 8 × 3, float64 | 954.2 | 295.7 | 3.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,690.0 | 8,270.0 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,371.1 | 1,044.5 | 3.23× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,567.7 | 2,964.3 | 3.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.2 | 435.5 | 3.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,350.0 | 8,150.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,550.1 | 7,900.0 | 3.23× faster |
| linspace: dtype=int64 | 512 samples | 7,780.0 | 2,405.0 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.7 | 431.2 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,300.0 | 9,050.0 | 3.24× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 350,288.0 | 108,192.5 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 404.9 | 125.0 | 3.24× faster |
| 3D vector unary plus | pre-existing rows | 404.7 | 125.0 | 3.24× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,378.5 | 2,585.0 | 3.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,045.5 | 322.5 | 3.24× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,759.8 | 1,159.3 | 3.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,231.6 | 996.1 | 3.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,125.8 | 346.1 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,184.4 | 364.1 | 3.25× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,563,633.5 | 480,541.7 | 3.25× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,700.0 | 2,980.0 | 3.26× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,752.0 | 3,601.7 | 3.26× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,333.0 | 1,936.7 | 3.27× faster |
| integer operator.negative | 3 elements, int64 | 416.5 | 127.3 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.1 | 357.8 | 3.27× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,194.5 | 1,281.5 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,454.7 | 1,360.9 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,254.2 | 688.5 | 3.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.7 | 433.6 | 3.28× faster |
| divmod | 1,024 elements | 14,235.0 | 4,341.4 | 3.28× faster |
| operator.divmod | 1,024 elements | 9,872.1 | 3,009.6 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,403.1 | 427.7 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,600.0 | 3.28× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 10,243.0 | 3,119.2 | 3.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,118.3 | 340.5 | 3.28× faster |
| Output reuse: isinf | 8 × 3, float64 | 374.5 | 114.0 | 3.29× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,452,318.5 | 442,023.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,599.9 | 1,400.0 | 3.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,700.0 | 6,299.9 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,488.7 | 1,365.6 | 3.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.2 | 337.5 | 3.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,319.0 | 704.8 | 3.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 5,499.9 | 3.29× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,841.9 | 2,990.2 | 3.29× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,625.2 | 5,049.3 | 3.29× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,610.8 | 5,042.0 | 3.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.1 | 350.0 | 3.29× faster |
| equal | 3 elements | 414.2 | 125.6 | 3.30× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,150.2 | 1,258.5 | 3.30× faster |
| integer divmod | 1,024 elements, int64 | 8,895.8 | 2,695.4 | 3.30× faster |
| Output reuse: fabs | 8 × 3, float64 | 393.0 | 119.0 | 3.30× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 30,815.5 | 9,327.3 | 3.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.0 | 425.8 | 3.30× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,585.0 | 5,017.2 | 3.31× faster |
| eye | 32 × 32 | 1,703.3 | 515.0 | 3.31× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,427,898.0 | 431,711.2 | 3.31× faster |
| linspace: dtype=bool | 512 samples | 7,235.0 | 2,185.0 | 3.31× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 353,863.3 | 106,847.0 | 3.31× faster |
| fliplr | 3 elements | 468.8 | 141.2 | 3.32× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,672.2 | 503.8 | 3.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 447,768.0 | 134,882.8 | 3.32× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 72,547.8 | 21,849.2 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,376.2 | 414.5 | 3.32× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,353.8 | 4,922.2 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,396.9 | 420.3 | 3.32× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 354,807.3 | 106,739.0 | 3.32× faster |
| integer operator.invert | 3 elements, int64 | 413.4 | 124.3 | 3.33× faster |
| integer subtract | 1,024 elements, int64 | 1,010.9 | 303.7 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,203.9 | 962.5 | 3.33× faster |
| Array method: prod | 1,024 elements | 2,120.0 | 636.2 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 151,213.0 | 45,306.3 | 3.34× faster |
| 3D vector negation | pre-existing rows | 419.5 | 125.6 | 3.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.9 | 413.3 | 3.34× faster |
| vecdot | 1,024 elements | 970.0 | 290.0 | 3.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,577.0 | 471.1 | 3.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,595.0 | 1,970.0 | 3.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,177.0 | 351.6 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| linspace: retstep=True | 512 samples | 5,520.0 | 1,645.0 | 3.36× faster |
| column stack | 3 elements | 2,267.3 | 675.5 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,776.2 | 528.9 | 3.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,119.1 | 333.2 | 3.36× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,444.7 | 1,025.2 | 3.36× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,937.2 | 2,657.0 | 3.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 327.7 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,437.5 | 426.6 | 3.37× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 41,317.0 | 12,255.3 | 3.37× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,044.8 | 6,538.3 | 3.37× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,191.4 | 353.1 | 3.37× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 833.7 | 247.0 | 3.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,127.0 | 333.6 | 3.38× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 150,411.8 | 44,518.2 | 3.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,407.0 | 416.4 | 3.38× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,432,591.5 | 423,698.8 | 3.38× faster |
| not equal | 3 elements | 451.2 | 133.3 | 3.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 492.2 | 145.3 | 3.39× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 8,167.3 | 2,411.3 | 3.39× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,487.5 | 1,029.2 | 3.39× faster |
| integer multiply | 1,024 elements, int64 | 1,067.5 | 315.0 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.2 | 385.9 | 3.39× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,970.5 | 2,350.2 | 3.39× faster |
| squeeze | 1 × 3 | 432.5 | 127.5 | 3.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 333.6 | 3.39× faster |
| diag | 3 elements | 1,177.2 | 346.8 | 3.40× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,873.3 | 1,729.7 | 3.40× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,260.2 | 2,137.0 | 3.40× faster |
| integer add | 3 elements, int64 | 414.3 | 121.9 | 3.40× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,127.0 | 2,096.7 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| integer subtract | 3 elements, int64 | 415.2 | 122.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.2 | 343.0 | 3.40× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,364.2 | 400.7 | 3.40× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,305.0 | 2,145.2 | 3.41× faster |
| less equal | 3 elements | 429.3 | 126.0 | 3.41× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 340.2 | 3.41× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 396.1 | 3.41× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,410.0 | 1,000.0 | 3.41× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,489.3 | 1,022.7 | 3.41× faster |
| around.decimals | 1,024 elements | 4,856.0 | 1,422.8 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,541.8 | 451.6 | 3.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,453.9 | 425.8 | 3.41× faster |
| fmin.different | 3 elements | 475.5 | 139.2 | 3.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,550.0 | 3.42× faster |
| eye | 2 × 2 | 1,262.8 | 369.0 | 3.42× faster |
| integer multiply | 3 elements, int64 | 421.8 | 123.2 | 3.42× faster |
| integer equal | 3 elements, int64 | 418.1 | 122.1 | 3.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,980.0 | 870.0 | 3.43× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 470,511.0 | 137,291.8 | 3.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.4 | 364.8 | 3.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.8 | 325.8 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.1 | 372.7 | 3.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.8 | 388.3 | 3.43× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,945.0 | 2,313.5 | 3.43× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,195.2 | 3,549.4 | 3.44× faster |
| diag | 32 elements | 1,563.8 | 455.0 | 3.44× faster |
| bool | scalar 1,024 | 296.5 | 86.3 | 3.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,558.6 | 453.1 | 3.44× faster |
| integer less equal | 3 elements, int64 | 424.1 | 123.2 | 3.44× faster |
| integer greater | 3 elements, int64 | 421.7 | 122.5 | 3.44× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,265.7 | 1,238.7 | 3.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,418.4 | 411.7 | 3.44× faster |
| integer less | 3 elements, int64 | 422.2 | 122.5 | 3.45× faster |
| greater equal | 3 elements | 430.1 | 124.8 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 435.2 | 3.45× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,063.0 | 888.2 | 3.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 600.0 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,134.8 | 328.9 | 3.45× faster |
| bool | scalar 3 | 296.7 | 86.0 | 3.45× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,996.7 | 2,896.3 | 3.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,357.0 | 393.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,532.0 | 1,602.0 | 3.45× faster |
| less | 3 elements | 437.5 | 126.7 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,260.5 | 1,232.8 | 3.46× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,249.8 | 361.5 | 3.46× faster |
| 2D vector negation | pre-existing rows | 428.1 | 123.8 | 3.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,269.1 | 366.4 | 3.46× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,812.5 | 1,387.3 | 3.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,446.5 | 993.4 | 3.47× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,090.5 | 2,618.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.1 | 1,900.0 | 3.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.4 | 378.9 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,403.9 | 403.9 | 3.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.7 | 321.5 | 3.48× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,533.2 | 1,014.8 | 3.48× faster |
| left shift | 3 elements | 417.3 | 119.8 | 3.48× faster |
| isneginf | 1,024 elements | 2,440.0 | 700.3 | 3.48× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 23,163.8 | 6,642.5 | 3.49× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,918.4 | 1,409.0 | 3.49× faster |
| integer not equal | 3 elements, int64 | 422.2 | 120.9 | 3.49× faster |
| fliplr | 1,024 elements | 472.3 | 135.2 | 3.49× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,148.0 | 328.5 | 3.49× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,552.0 | 1,301.2 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| ix | 1,024 elements | 2,209.2 | 631.2 | 3.50× faster |
| integer operator.not equal | 1,024 elements, int64 | 815.4 | 232.9 | 3.50× faster |
| round.decimals | 1,024 elements | 5,019.7 | 1,432.8 | 3.50× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,569.8 | 3,016.3 | 3.50× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 18,029.0 | 5,141.1 | 3.51× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,873.2 | 2,244.7 | 3.51× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,959.8 | 1,414.1 | 3.51× faster |
| bitwise or | 3 elements | 454.4 | 129.5 | 3.51× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,846.5 | 1,666.2 | 3.51× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,197.5 | 341.2 | 3.51× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,047,813.0 | 298,300.5 | 3.51× faster |
| greater | 3 elements | 441.3 | 125.5 | 3.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,374.0 | 390.8 | 3.52× faster |
| logical and: int64 / int scalar | 10,000 elements | 17,627.5 | 5,007.8 | 3.52× faster |
| random.uniform | 1,024 elements | 10,133.8 | 2,876.2 | 3.52× faster |
| arange | 1,024 elements | 788.7 | 223.7 | 3.53× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,728.0 | 3,042.8 | 3.53× faster |
| nanmax | 1,024 elements, finite/NaN | 3,478.5 | 986.0 | 3.53× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,716.7 | 2,753.7 | 3.53× faster |
| integer floor divide | 1,024 elements, int64 | 7,865.2 | 2,228.7 | 3.53× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,127.8 | 2,869.8 | 3.53× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 55,444.5 | 15,707.5 | 3.53× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,146.2 | 2,024.2 | 3.53× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,909.2 | 1,673.7 | 3.53× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,413.5 | 400.2 | 3.53× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 597,623.7 | 169,098.2 | 3.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,364.0 | 2,365.2 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 992.5 | 280.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,587.5 | 1,293.0 | 3.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,353.5 | 381.3 | 3.55× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,874.3 | 2,499.5 | 3.55× faster |
| integer power | 3 elements, int64 | 427.3 | 120.3 | 3.55× faster |
| Output reuse: sum | 512 × 3, float64 | 7,287.7 | 2,052.2 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,138.7 | 1,728.5 | 3.55× faster |
| right shift | 3 elements | 443.4 | 124.7 | 3.56× faster |
| integer greater equal | 3 elements, int64 | 435.9 | 122.5 | 3.56× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 594,471.2 | 167,089.8 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,290.6 | 1,204.7 | 3.56× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,633.0 | 6,070.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.2 | 277.7 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,010.3 | 1,404.5 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 393.5 | 110.2 | 3.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.7 | 371.9 | 3.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 502.3 | 140.6 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 975.8 | 272.5 | 3.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,315.2 | 1,204.7 | 3.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.7 | 369.1 | 3.58× faster |
| integer operator.equal | 1,024 elements, int64 | 820.7 | 229.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.4 | 390.6 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,815.5 | 1,622.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,500.0 | 3.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.3 | 368.8 | 3.59× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 501.6 | 139.8 | 3.59× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 161,871.5 | 45,086.5 | 3.59× faster |
| bitwise and | 3 elements | 439.2 | 122.2 | 3.59× faster |
| nanmin | 1,024 elements, finite/NaN | 3,514.7 | 977.5 | 3.60× faster |
| operator.floordiv | 1,024 elements | 7,902.0 | 2,196.5 | 3.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,750.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,327.5 | 368.7 | 3.60× faster |
| bincount | 1,024 elements | 1,496.3 | 415.5 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,352.0 | 375.4 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,348.0 | 374.2 | 3.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 655.7 | 182.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.1 | 1,189.5 | 3.60× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 164,990.5 | 45,725.3 | 3.61× faster |
| integer operator.absolute | 3 elements, int64 | 416.7 | 115.4 | 3.61× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,853.0 | 5,497.7 | 3.61× faster |
| bitwise invert | 1,024 elements | 1,039.3 | 287.6 | 3.61× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,338.3 | 370.3 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 496,523.5 | 137,315.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,399.9 | 3.62× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,015.2 | 280.6 | 3.62× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 595,750.8 | 164,513.8 | 3.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.2 | 376.6 | 3.63× faster |
| Array method: prod | 3 elements | 894.7 | 246.8 | 3.63× faster |
| integer operator.positive | 3 elements, int64 | 410.5 | 113.1 | 3.63× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,109.2 | 1,683.0 | 3.63× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 161,313.8 | 44,425.3 | 3.63× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,599.0 | 2,918.0 | 3.63× faster |
| count nonzero | 128 values, packed bool | 255.2 | 70.2 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 3,300.0 | 3.64× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 161,488.0 | 44,406.0 | 3.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 597,219.2 | 164,202.3 | 3.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 669.2 | 183.7 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,418.0 | 389.1 | 3.64× faster |
| Output reuse: add | 8 × 3, float64 | 608.8 | 167.0 | 3.65× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,129,763.2 | 309,849.5 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,335.9 | 1,737.1 | 3.65× faster |
| cumsum | 1,024 elements | 4,144.0 | 1,135.8 | 3.65× faster |
| sort | 3 elements, non-monotonic | 1,178.0 | 322.5 | 3.65× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,180.0 | 870.0 | 3.66× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 164,131.8 | 44,884.2 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,800.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 996.4 | 272.3 | 3.66× faster |
| sign | 1,024 elements | 1,483.3 | 405.3 | 3.66× faster |
| integer add | 1,024 elements, int64 | 1,099.5 | 300.2 | 3.66× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 988.2 | 269.8 | 3.66× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 381.6 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 978.5 | 267.1 | 3.66× faster |
| remainder | 3 elements | 480.7 | 131.2 | 3.66× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,359.0 | 370.3 | 3.67× faster |
| ix | 3 elements | 2,193.5 | 597.6 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,650.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,020.7 | 277.7 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 964.8 | 262.2 | 3.68× faster |
| bitwise not | 1,024 elements | 1,067.2 | 289.9 | 3.68× faster |
| distance | 1,024 elements | 2,762.0 | 749.1 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,650.0 | 1,800.0 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,022.1 | 276.6 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,837.0 | 8,874.2 | 3.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.3 | 381.3 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,250.0 | 3,300.0 | 3.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,163.8 | 313.5 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,192.2 | 321.1 | 3.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 4,300.0 | 3.72× faster |
| mod | 3 elements | 484.8 | 130.3 | 3.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.1 | 377.3 | 3.72× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,628.9 | 2,854.0 | 3.72× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,890.0 | 1,850.0 | 3.72× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,081.5 | 2,167.8 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,599.9 | 1,500.0 | 3.73× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,199.0 | 321.0 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| sort | 64 × 64, bool, strided axis 0 | 23,668.3 | 6,331.8 | 3.74× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 11,050.8 | 2,955.7 | 3.74× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,960.6 | 3,464.5 | 3.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,578.5 | 421.9 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,350.0 | 3,300.0 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,642.6 | 1,240.2 | 3.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.1 | 345.3 | 3.75× faster |
| broadcast arrays | 3 elements | 1,360.8 | 363.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,641.8 | 969.5 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,700.0 | 3.76× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,419.5 | 377.7 | 3.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,350.2 | 359.3 | 3.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.1 | 380.5 | 3.76× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,358.3 | 361.2 | 3.76× faster |
| diff | 3 elements | 2,006.2 | 533.5 | 3.76× faster |
| Array method: all | 1,024 elements | 2,294.0 | 609.2 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,029.2 | 273.2 | 3.77× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,330.5 | 2,742.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,004.7 | 266.6 | 3.77× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,652.7 | 2,826.0 | 3.77× faster |
| Output reuse: subtract | 8 × 3, float64 | 567.0 | 150.2 | 3.77× faster |
| Array method: min | 3 elements | 692.2 | 183.3 | 3.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 807,715.2 | 213,538.5 | 3.78× faster |
| Output reuse: invert | 512 × 3, int64 | 1,134.0 | 299.8 | 3.78× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,571.0 | 2,790.8 | 3.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.1 | 336.7 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,377.5 | 362.8 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| invert | 1,024 elements | 1,031.3 | 270.2 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,650.0 | 3.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,025.8 | 530.5 | 3.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.9 | 368.0 | 3.82× faster |
| ptp | 1,024 elements | 3,110.8 | 813.7 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,174.0 | 1,091.3 | 3.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,397.3 | 2,715.3 | 3.83× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 893,080.0 | 233,140.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,639.7 | 427.8 | 3.83× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 151,403.3 | 39,490.2 | 3.83× faster |
| flatnonzero | 3 elements | 1,159.3 | 301.7 | 3.84× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,242.5 | 323.0 | 3.85× faster |
| linspace: endpoint=False | 512 samples | 5,005.0 | 1,300.0 | 3.85× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,681.5 | 39,639.0 | 3.85× faster |
| Output reuse: divide | 8 × 3, float64 | 604.7 | 157.0 | 3.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,453.5 | 377.3 | 3.85× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 894,235.5 | 232,094.2 | 3.85× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,126,394.7 | 292,133.5 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,666.0 | 950.8 | 3.86× faster |
| bitwise xor | 1,024 elements | 1,094.1 | 283.7 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,399.9 | 1,400.0 | 3.86× faster |
| Array method: sum | 1,024 elements | 964.0 | 249.9 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,040.0 | 3,380.0 | 3.86× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,308.3 | 857.0 | 3.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,434.0 | 371.1 | 3.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,446.1 | 374.2 | 3.86× faster |
| Array protocol: iter | 1,024 int64 elements | 31,248.0 | 8,070.4 | 3.87× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 14,134.8 | 3,649.4 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 3,200.0 | 3.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.9 | 1,102.3 | 3.88× faster |
| amax | 1,024 elements | 1,590.7 | 410.3 | 3.88× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,124.6 | 3,125.8 | 3.88× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,051,293.7 | 270,657.8 | 3.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 553.1 | 142.2 | 3.89× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,695.3 | 435.8 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,064.4 | 273.6 | 3.89× faster |
| Array method: max | 3 elements | 701.6 | 180.0 | 3.90× faster |
| random.rand | 3 elements | 799.2 | 205.0 | 3.90× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 548.4 | 140.6 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.8 | 1,076.6 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,051.4 | 269.3 | 3.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 530.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,699.9 | 3.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,482.0 | 888.3 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,058.5 | 269.9 | 3.92× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.6 | 333.6 | 3.92× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.6 | 333.6 | 3.92× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,650.0 | 2,713.5 | 3.92× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,159.4 | 295.3 | 3.93× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,139.5 | 290.2 | 3.93× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,079.2 | 2,057.5 | 3.93× faster |
| intp | scalar 1,024 | 325.0 | 82.8 | 3.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,773.2 | 1,979.0 | 3.93× faster |
| searchsorted | 1,024 elements | 14,602.0 | 3,716.5 | 3.93× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,357.7 | 853.2 | 3.94× faster |
| int64 | scalar 1,024 | 325.8 | 82.8 | 3.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,150.2 | 292.0 | 3.94× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 807,953.5 | 205,094.2 | 3.94× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,166.2 | 295.8 | 3.94× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,385.3 | 858.5 | 3.94× faster |
| array equal | 1,024 elements | 2,275.3 | 576.7 | 3.94× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 493,346.3 | 124,969.7 | 3.95× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,175.0 | 550.0 | 3.95× faster |
| int64 | scalar 3 | 327.3 | 82.8 | 3.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,514.7 | 1,899.5 | 3.96× faster |
| intp | scalar 3 | 327.5 | 82.8 | 3.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,300.0 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,073.8 | 270.9 | 3.96× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,061.5 | 2,536.7 | 3.97× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,506.5 | 1,885.5 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,288.3 | 323.4 | 3.98× faster |
| Output reuse: positive | 512 × 3, float64 | 962.3 | 241.5 | 3.98× faster |
| Output reuse: multiply | 8 × 3, float64 | 612.0 | 153.3 | 3.99× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,574.0 | 6,403.7 | 3.99× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,768.5 | 2,695.5 | 3.99× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,637.8 | 2,661.7 | 4.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 802,403.3 | 200,519.7 | 4.00× faster |
| isclose | 1,024 elements | 19,615.3 | 4,897.0 | 4.01× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,964.0 | 1,986.5 | 4.01× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,318.8 | 2,823.2 | 4.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 81,130.7 | 20,234.0 | 4.01× faster |
| copysign | 1,024 elements | 2,858.7 | 712.0 | 4.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,525.7 | 1,375.7 | 4.02× faster |
| diff | 1,024 elements | 2,647.2 | 659.0 | 4.02× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 504.3 | 125.5 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 851.4 | 211.8 | 4.02× faster |
| rollaxis | 16 × 64 | 803.3 | 199.8 | 4.02× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 801,072.5 | 198,982.5 | 4.03× faster |
| integer operator.invert | 1,024 elements, int64 | 1,040.9 | 258.0 | 4.03× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,303.5 | 2,057.7 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,500.0 | 2,600.0 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 772.5 | 191.3 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,122.3 | 277.7 | 4.04× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,757.0 | 1,671.7 | 4.04× faster |
| squared length | 128 values, stepped bool | 326.7 | 80.8 | 4.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,532.4 | 872.7 | 4.05× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,422.8 | 844.8 | 4.05× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 61,567.5 | 15,192.5 | 4.05× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,559.7 | 384.8 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,600.0 | 3,600.0 | 4.06× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,635.8 | 14,451.0 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,446.3 | 2,574.3 | 4.06× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,149.2 | 282.8 | 4.06× faster |
| amin | 1,024 elements | 1,593.5 | 392.0 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,120.7 | 275.5 | 4.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,948.4 | 1,213.7 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.0 | 2,550.0 | 4.08× faster |
| rollaxis | 1 × 3 | 813.2 | 198.7 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,150.0 | 3,700.0 | 4.09× faster |
| clip | 1,024 elements | 2,810.8 | 685.7 | 4.10× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 903.0 | 220.0 | 4.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,585.3 | 629.0 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,105.9 | 268.8 | 4.11× faster |
| Array protocol: iter | 3 int64 elements | 573.4 | 139.3 | 4.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,543.8 | 860.2 | 4.12× faster |
| bitwise and | 1,024 elements | 1,102.2 | 267.5 | 4.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 560.2 | 135.9 | 4.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 84,397.0 | 20,474.0 | 4.12× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 59,261.7 | 14,373.7 | 4.12× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,150.0 | 4,400.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,347.3 | 326.6 | 4.13× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 14,272.2 | 3,456.5 | 4.13× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,524.5 | 1,579.3 | 4.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,200.0 | 1,500.0 | 4.13× faster |
| vstack | 1,024 elements | 3,169.5 | 765.8 | 4.14× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,245.0 | 2,474.3 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,200.0 | 2,700.0 | 4.15× faster |
| array equiv | 3 elements | 2,055.3 | 495.0 | 4.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 3,600.0 | 4.15× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,210.7 | 291.5 | 4.15× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,574.7 | 2,542.0 | 4.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,151.5 | 276.7 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,710.0 | 410.0 | 4.17× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,664.5 | 878.5 | 4.17× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 644,558.5 | 154,523.8 | 4.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,586.5 | 2,537.3 | 4.17× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 588,108.7 | 140,944.0 | 4.17× faster |
| determinant | 32 × 32 | 10,583.0 | 2,534.2 | 4.18× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 586,075.0 | 140,253.7 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,450.0 | 2,500.0 | 4.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,471.5 | 1,069.1 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,146.9 | 274.2 | 4.18× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 587,180.2 | 140,371.2 | 4.18× faster |
| vstack | 3 elements | 2,401.5 | 573.8 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 584,608.0 | 139,649.8 | 4.19× faster |
| allclose | 1,024 elements | 21,797.3 | 5,194.7 | 4.20× faster |
| Arguments: searchsorted right | 8 elements | 1,099.5 | 262.0 | 4.20× faster |
| operator.right shift | 3 elements | 463.1 | 110.4 | 4.20× faster |
| array equal | 3 elements | 1,640.5 | 390.5 | 4.20× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,652.2 | 2,530.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,900.0 | 3,300.0 | 4.21× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,208.9 | 286.8 | 4.21× faster |
| integer operator.add | 1,024 elements, int64 | 1,186.5 | 281.5 | 4.21× faster |
| positive | 1,024 elements | 800.4 | 189.9 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,424.6 | 337.9 | 4.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 609.2 | 144.5 | 4.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,483.6 | 351.6 | 4.22× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,213.8 | 1,234.5 | 4.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,419.5 | 1,044.5 | 4.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,490.2 | 352.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,000.0 | 3,300.0 | 4.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,342.5 | 2,673.2 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.1 | 1,600.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| integer operator.less | 3 elements, int64 | 460.3 | 108.2 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,391.0 | 561.7 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,773.0 | 1,355.5 | 4.26× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 765.0 | 179.2 | 4.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 619,431.5 | 145,093.8 | 4.27× faster |
| integer operator.add | 3 elements, int64 | 456.9 | 107.0 | 4.27× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 885.7 | 207.3 | 4.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,710.0 | 400.0 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,257.0 | 1,931.3 | 4.28× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.5 | 108.6 | 4.28× faster |
| operator.xor | 3 elements | 465.8 | 108.9 | 4.28× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 323,980.8 | 75,711.3 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 773.2 | 180.5 | 4.28× faster |
| trace | 32 × 32 | 1,322.0 | 308.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 673.0 | 157.0 | 4.29× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,679.3 | 2,491.3 | 4.29× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,076.5 | 1,649.5 | 4.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,060.0 | 480.0 | 4.29× faster |
| array equiv | 1,024 elements | 2,761.3 | 642.7 | 4.30× faster |
| identity | 2 × 2 | 1,703.7 | 396.3 | 4.30× faster |
| integer operator.equal | 3 elements, int64 | 468.4 | 108.9 | 4.30× faster |
| Array method: any | 3 elements | 1,740.7 | 404.5 | 4.30× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,413.5 | 2,419.8 | 4.30× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,270.8 | 1,921.0 | 4.31× faster |
| Output reuse: not equal | 8 × 3, float64 | 625.5 | 145.2 | 4.31× faster |
| bitwise or | 1,024 elements | 1,241.6 | 288.3 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 771.1 | 178.9 | 4.31× faster |
| cross | 1,024 × 3 | 27,589.0 | 6,396.6 | 4.31× faster |
| operator.left shift | 3 elements | 467.7 | 108.4 | 4.31× faster |
| integer operator.less equal | 3 elements, int64 | 469.0 | 108.7 | 4.31× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 3,499.9 | 4.31× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,830.5 | 887.7 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 324.2 | 4.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,059.3 | 2,097.7 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 779.5 | 180.4 | 4.32× faster |
| Arguments: take clip | 8 × 3, float64 | 1,176.8 | 272.3 | 4.32× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 327,521.5 | 75,746.5 | 4.32× faster |
| integer operator.not equal | 3 elements, int64 | 463.6 | 107.2 | 4.32× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,765.5 | 1,333.2 | 4.32× faster |
| 3D vector addition | existing row, tuple as right operand | 812.0 | 187.7 | 4.33× faster |
| identity | 32 × 32 | 2,264.0 | 523.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,863.2 | 1,353.0 | 4.33× faster |
| integer operator.greater | 3 elements, int64 | 469.1 | 108.2 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,383.2 | 549.2 | 4.34× faster |
| integer operator.subtract | 3 elements, int64 | 463.5 | 106.7 | 4.34× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 328,032.5 | 75,433.5 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,438.7 | 330.5 | 4.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 389,321.5 | 89,428.5 | 4.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.1 | 308.6 | 4.36× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 321,275.5 | 73,756.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,250.0 | 3,500.0 | 4.36× faster |
| integer operator.multiply | 3 elements, int64 | 463.1 | 106.2 | 4.36× faster |
| integer operator.greater equal | 3 elements, int64 | 472.4 | 108.4 | 4.36× faster |
| Output reuse: less | 8 × 3, float64 | 634.8 | 145.5 | 4.36× faster |
| Output reuse: copysign | 8 × 3, float64 | 687.2 | 157.5 | 4.36× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,437.3 | 2,614.3 | 4.37× faster |
| linalg.det | 32 × 32 | 11,053.0 | 2,524.0 | 4.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,565.0 | 1,270.0 | 4.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,485.9 | 339.1 | 4.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,800.5 | 639.0 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 772.3 | 176.1 | 4.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 628.3 | 143.2 | 4.39× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 615,520.5 | 140,129.0 | 4.39× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 775.5 | 176.5 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 805.3 | 183.2 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 805.5 | 183.2 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.1 | 1,500.0 | 4.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 477.1 | 108.4 | 4.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,841.5 | 2,235.0 | 4.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 614,559.2 | 139,561.0 | 4.40× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,700.0 | 840.0 | 4.40× faster |
| interp.unordered | 3 elements | 1,141.3 | 258.7 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.1 | 1,700.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.1 | 1,700.0 | 4.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 814.3 | 184.6 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,363.7 | 308.6 | 4.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 2,850.0 | 4.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.0 | 400.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 2,800.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| isposinf | 1,024 elements | 3,191.5 | 720.2 | 4.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,314.0 | 296.5 | 4.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 611,436.0 | 137,929.0 | 4.43× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 389,582.5 | 87,877.0 | 4.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,475.8 | 332.8 | 4.43× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 479,930.3 | 108,214.3 | 4.44× faster |
| Output reuse: greater | 8 × 3, float64 | 628.8 | 141.7 | 4.44× faster |
| copy | 3 elements | 648.7 | 146.2 | 4.44× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 332.8 | 75.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.1 | 1,600.0 | 4.44× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 332.8 | 75.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 1,700.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,000.0 | 3,600.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 819.2 | 184.3 | 4.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,476.2 | 331.6 | 4.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,421.2 | 319.3 | 4.45× faster |
| interp | 3 elements | 1,132.5 | 254.2 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,899.9 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,899.9 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,907.0 | 1,774.7 | 4.46× faster |
| copy | 1,024 elements | 997.3 | 223.7 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,382.8 | 310.2 | 4.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,456.7 | 2,566.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,850.0 | 3,100.0 | 4.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 646.5 | 144.5 | 4.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,393.7 | 311.5 | 4.47× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 479,440.5 | 107,153.5 | 4.47× faster |
| 3D vector addition | existing row, tuple as left operand | 810.5 | 181.0 | 4.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,765.0 | 840.0 | 4.48× faster |
| Output reuse: equal | 8 × 3, float64 | 689.3 | 153.5 | 4.49× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,101.3 | 2,026.7 | 4.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,613.7 | 2,140.0 | 4.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,823.8 | 1,739.2 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,950.0 | 1,100.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.3 | 310.2 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.3 | 317.2 | 4.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,150.0 | 4.51× faster |
| trace | 1 × 3 | 1,269.3 | 281.5 | 4.51× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,155.5 | 1,586.3 | 4.51× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,299.0 | 1,837.7 | 4.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,355.0 | 300.0 | 4.52× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.3 | 312.5 | 4.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,050.0 | 4.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,599.9 | 1,900.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| integer divide | 3 elements, int64 | 1,006.8 | 222.2 | 4.53× faster |
| 3D vector subtraction | existing row, tuple as left operand | 817.0 | 180.2 | 4.53× faster |
| operator.xor | 1,024 elements | 1,172.7 | 258.6 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.1 | 312.9 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,482.0 | 4,729.3 | 4.54× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,401.0 | 2,289.2 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 776.5 | 170.9 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,100.0 | 3,099.9 | 4.55× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 886,472.0 | 194,859.0 | 4.55× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,581.5 | 1,886.0 | 4.55× faster |
| bitwise xor | 3 elements | 557.0 | 122.4 | 4.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,400.0 | 3,600.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,529.3 | 4,719.1 | 4.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,498.8 | 1,204.3 | 4.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,343.8 | 1,388.7 | 4.57× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 23,750.2 | 5,196.7 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,993.3 | 436.0 | 4.57× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 335.9 | 73.4 | 4.57× faster |
| ravel multi index | 3 elements | 1,354.5 | 295.5 | 4.58× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 408,852.0 | 89,166.5 | 4.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,050.0 | 1,100.0 | 4.59× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 409,187.5 | 89,122.7 | 4.59× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 351.6 | 76.6 | 4.59× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 140,846.2 | 30,659.3 | 4.59× faster |
| integer true divide | 3 elements, int64 | 1,020.8 | 222.2 | 4.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,522.5 | 2,072.2 | 4.60× faster |
| Output reuse: round | 512 × 3, float64 | 1,743.0 | 379.0 | 4.60× faster |
| integer positive | 1,024 elements, int64 | 881.5 | 191.7 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,899.9 | 1,500.0 | 4.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,448.5 | 314.5 | 4.61× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,419.7 | 307.5 | 4.62× faster |
| rad2deg | 1,024 elements | 1,958.4 | 423.4 | 4.63× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 810.8 | 175.2 | 4.63× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 25,108.2 | 5,424.7 | 4.63× faster |
| degrees | 1,024 elements | 1,933.5 | 417.7 | 4.63× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,742.5 | 1,671.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,099.9 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 2,200.0 | 4.64× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,707.2 | 98,285.2 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 483,862.8 | 104,020.2 | 4.65× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,205.1 | 258.9 | 4.65× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,146.5 | 246.1 | 4.66× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,346.1 | 503.5 | 4.66× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 328.1 | 70.3 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,050.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.1 | 1,500.0 | 4.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,173.0 | 1,748.0 | 4.68× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,402.8 | 300.0 | 4.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,023.5 | 98,776.0 | 4.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,706.7 | 97,422.5 | 4.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,450.5 | 310.0 | 4.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,644.8 | 1,633.0 | 4.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.4 | 245.7 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,300.0 | 5,400.0 | 4.69× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,417.2 | 302.0 | 4.69× faster |
| hstack | 1,024 elements | 2,460.3 | 523.9 | 4.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,717.2 | 1,217.2 | 4.70× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,114.3 | 2,151.7 | 4.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,199.3 | 255.1 | 4.70× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 9,850.7 | 2,095.3 | 4.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,284.0 | 910.9 | 4.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,413.0 | 2,425.5 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 6,546.0 | 1,390.7 | 4.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,950.0 | 3,600.0 | 4.71× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,178.3 | 674.7 | 4.71× faster |
| flatnonzero | 1,024 elements | 4,768.3 | 1,012.3 | 4.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,334.7 | 1,768.0 | 4.71× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 140,551.2 | 29,809.7 | 4.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.8 | 308.6 | 4.72× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.1 | 242.2 | 4.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,651.3 | 1,617.0 | 4.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,385.2 | 2,403.0 | 4.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,400.8 | 2,404.3 | 4.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,471.9 | 1,152.7 | 4.75× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 150,301.5 | 31,650.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.3 | 293.8 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,388.3 | 1,343.0 | 4.76× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,197.2 | 1,722.0 | 4.76× faster |
| vecdot | 3 elements | 843.5 | 177.0 | 4.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.4 | 286.7 | 4.77× faster |
| divmod | 3 elements | 1,293.6 | 270.8 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,800.0 | 5,400.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 4,750.0 | 4.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,218.0 | 673.2 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 4,699.9 | 4.79× faster |
| coplanar: integer points | 10,000 elements | 116,294.7 | 24,281.5 | 4.79× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.1 | 1,899.9 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,020.0 | 630.0 | 4.79× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 500.0 | 4.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.1 | 238.3 | 4.80× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,450.0 | 510.0 | 4.80× faster |
| nonzero | 1,024 elements | 4,383.7 | 911.7 | 4.81× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,134.8 | 13,957.0 | 4.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,407.8 | 292.6 | 4.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,099.9 | 4,800.0 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,459.4 | 303.1 | 4.81× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,175.5 | 658.8 | 4.82× faster |
| stack | 1,024 elements | 3,301.1 | 684.5 | 4.82× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,335.3 | 2,142.2 | 4.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.5 | 286.7 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 624,606.8 | 129,211.7 | 4.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,756.0 | 1,811.3 | 4.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 474,076.3 | 98,054.3 | 4.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,100.0 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,476.6 | 4,437.1 | 4.84× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 17,468.8 | 3,607.7 | 4.84× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,269.7 | 3,770.4 | 4.85× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,293.5 | 2,123.3 | 4.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.7 | 236.7 | 4.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,700.0 | 5,300.0 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,470.3 | 303.1 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,800.0 | 4,700.0 | 4.85× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 950.0 | 4.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,710.0 | 970.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,799.9 | 1,400.0 | 4.86× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,221.0 | 2,308.3 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 4,700.0 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,572.3 | 4,434.4 | 4.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,800.0 | 5,300.0 | 4.87× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 17,857.2 | 3,667.2 | 4.87× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 147,016.3 | 30,177.8 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,399.9 | 4,800.0 | 4.87× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 148,941.3 | 30,549.5 | 4.88× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,586.7 | 4,426.6 | 4.88× faster |
| prod | 1,024 elements | 2,555.2 | 523.8 | 4.88× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,470.7 | 1,939.5 | 4.88× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,456.3 | 502.7 | 4.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 538,856.0 | 110,250.3 | 4.89× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 343.8 | 70.3 | 4.89× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,300.1 | 1,900.0 | 4.89× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,148.4 | 4,320.3 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,500.0 | 4,800.0 | 4.90× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,480.0 | 710.0 | 4.90× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,201.2 | 4,325.4 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,791.4 | 568.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 148,581.0 | 30,191.2 | 4.92× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,660.0 | 540.0 | 4.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,423.4 | 1,100.8 | 4.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 1,400.0 | 4.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,249.9 | 4,700.0 | 4.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,823.0 | 570.3 | 4.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 610,211.0 | 123,117.3 | 4.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,350.0 | 3,500.0 | 4.96× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 537,336.7 | 108,237.0 | 4.96× faster |
| full like | 3 elements | 1,192.0 | 240.0 | 4.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,100.0 | 4.97× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 17,701.9 | 3,561.2 | 4.97× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,555.9 | 4,331.3 | 4.98× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 680,503.8 | 136,678.2 | 4.98× faster |
| full like | 1,024 elements | 1,432.5 | 287.5 | 4.98× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 18,279.2 | 3,665.9 | 4.99× faster |
| arange: float dtype | 576 elements | 883.0 | 177.0 | 4.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.9 | 231.2 | 4.99× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,590.0 | 3,520.7 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,055.0 | 1,210.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,878.1 | 774.2 | 5.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,771.9 | 4,143.7 | 5.01× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,476.0 | 2,089.2 | 5.01× faster |
| matmul | 3 elements | 1,010.3 | 201.5 | 5.01× faster |
| integer operator.positive | 1,024 elements, int64 | 914.6 | 182.4 | 5.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,754.5 | 1,147.0 | 5.02× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,353.7 | 2,063.0 | 5.02× faster |
| right shift | 1,024 elements | 1,927.4 | 383.5 | 5.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.8 | 1,073.8 | 5.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 611,205.0 | 121,474.5 | 5.03× faster |
| full | 3 elements | 920.3 | 182.5 | 5.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,150.0 | 5.04× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 401,994.2 | 79,546.8 | 5.05× faster |
| all | 1,024 elements | 3,505.9 | 692.5 | 5.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 585,035.0 | 115,504.8 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,117.6 | 4,168.0 | 5.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 228.5 | 5.07× faster |
| moveaxis | 16 × 64 | 2,585.2 | 509.3 | 5.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,920.0 | 1,560.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 480,488.3 | 94,518.5 | 5.08× faster |
| 2D vector cross product | pre-existing rows | 492.6 | 96.8 | 5.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 580,039.5 | 113,886.7 | 5.09× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,336.5 | 654.8 | 5.10× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,042.3 | 1,578.0 | 5.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,640.0 | 910.0 | 5.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 712.0 | 139.5 | 5.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,730.0 | 730.0 | 5.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,914.5 | 1,156.2 | 5.12× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 482,599.3 | 94,036.3 | 5.13× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 577,484.3 | 112,506.5 | 5.13× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,751.2 | 1,509.3 | 5.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,199.9 | 1,400.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,682.0 | 1,102.7 | 5.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,562.5 | 497.0 | 5.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,492.6 | 1,258.6 | 5.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 615,775.0 | 119,357.7 | 5.16× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,788.5 | 540.5 | 5.16× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 585,770.0 | 113,517.2 | 5.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,565.6 | 1,077.3 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,061.2 | 205.2 | 5.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,866.5 | 1,519.0 | 5.18× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,942.5 | 1,532.0 | 5.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,909.0 | 753.9 | 5.18× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,326.8 | 1,991.5 | 5.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,950.0 | 4,999.9 | 5.19× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,610.3 | 1,465.8 | 5.19× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,911.0 | 14,019.3 | 5.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,500.0 | 4,900.0 | 5.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,176.7 | 2,146.5 | 5.21× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 88,803.5 | 17,045.7 | 5.21× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,900.1 | 1,900.0 | 5.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,913.7 | 367.0 | 5.21× faster |
| Output reuse: mean | 512 × 3, float64 | 10,401.5 | 1,994.0 | 5.22× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,844.8 | 1,694.8 | 5.22× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,767.2 | 1,678.2 | 5.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,078.0 | 1,546.0 | 5.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,835.0 | 1,689.7 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 649.9 | 5.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,550.0 | 4,500.0 | 5.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,050.0 | 4,400.0 | 5.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,705.0 | 1,470.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,152.0 | 4,415.6 | 5.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,308.2 | 249.2 | 5.25× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 87,870.0 | 16,739.3 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.5 | 227.3 | 5.25× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 711.7 | 135.3 | 5.26× faster |
| moveaxis | 1 × 3 | 2,579.8 | 490.0 | 5.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,224.0 | 1,562.0 | 5.27× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 56,884.2 | 10,798.7 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,098.0 | 4,194.1 | 5.27× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,925.0 | 1,503.8 | 5.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 549.9 | 5.27× faster |
| unique: return index | 512 elements | 15,820.0 | 2,995.0 | 5.28× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 179,095.2 | 33,892.7 | 5.28× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 625,416.3 | 118,329.8 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,076.6 | 4,173.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,258.5 | 3,637.5 | 5.29× faster |
| logical and: int64 / int scalar first | 576 elements | 2,220.3 | 419.3 | 5.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 900.0 | 5.30× faster |
| Array protocol: repr | 1,024 int64 elements | 31,147.0 | 5,875.0 | 5.30× faster |
| logical and: int64 / int scalar | 576 elements | 2,207.5 | 416.2 | 5.30× faster |
| round | 1,024 elements | 1,494.7 | 281.8 | 5.30× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,882.0 | 1,483.3 | 5.31× faster |
| full | 1,024 elements | 1,208.2 | 227.0 | 5.32× faster |
| fabs | 1,024 elements | 2,603.8 | 488.8 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.1 | 1,500.0 | 5.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,916.4 | 4,105.1 | 5.34× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,264.5 | 424.0 | 5.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,020.0 | 2,062.7 | 5.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,019.5 | 4,116.0 | 5.35× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,281.2 | 239.5 | 5.35× faster |
| repeat | 3 elements | 1,049.5 | 196.0 | 5.35× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,287.7 | 427.3 | 5.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,618.8 | 1,049.2 | 5.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,512.1 | 1,212.9 | 5.37× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 68,434.3 | 12,741.2 | 5.37× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,241.3 | 1,534.3 | 5.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,562.1 | 1,034.4 | 5.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,285.5 | 239.1 | 5.38× faster |
| broadcast shapes | 3 elements | 1,468.8 | 273.0 | 5.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,108.5 | 2,064.0 | 5.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,628.5 | 1,417.3 | 5.38× faster |
| broadcast shapes | 1,024 elements | 1,449.5 | 269.3 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,649.6 | 306.2 | 5.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,116.0 | 4,105.1 | 5.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,144.5 | 3,552.7 | 5.39× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,318.8 | 244.5 | 5.39× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,277.0 | 236.7 | 5.39× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 488,055.8 | 90,412.5 | 5.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,099.9 | 1,500.0 | 5.40× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,360.7 | 1,730.7 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| outer | 1,024 elements | 17,294.2 | 3,189.8 | 5.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,334.8 | 246.1 | 5.42× faster |
| hypot | 1,024 elements | 5,121.6 | 943.7 | 5.43× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,815.2 | 1,623.2 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,879.7 | 714.1 | 5.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 680,862.3 | 125,244.2 | 5.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 2,500.0 | 5.44× faster |
| searchsorted | 3 elements | 1,047.3 | 192.3 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.1 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.1 | 1,300.0 | 5.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 756.5 | 138.5 | 5.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,126.0 | 1,486.8 | 5.47× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,918.8 | 1,448.5 | 5.47× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,231.0 | 4,246.0 | 5.47× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 14,535.8 | 2,649.7 | 5.49× faster |
| Arguments: fromiter count | 512 Python integers | 8,725.0 | 1,590.0 | 5.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,302.3 | 237.1 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,987.2 | 1,086.2 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,305.1 | 236.7 | 5.51× faster |
| where | 3 elements | 956.8 | 173.5 | 5.52× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,162.0 | 1,479.7 | 5.52× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,655.0 | 1,750.0 | 5.52× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 19,480.7 | 3,530.6 | 5.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,632.8 | 295.7 | 5.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 767.8 | 139.0 | 5.52× faster |
| indices | 32 × 32 | 3,955.0 | 715.2 | 5.53× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,590.0 | 1,730.0 | 5.54× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,377.3 | 246.9 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,833.2 | 507.8 | 5.58× faster |
| operator.right shift | 1,024 elements | 1,983.9 | 355.4 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.1 | 1,200.0 | 5.58× faster |
| integer operator.true divide | 3 elements, int64 | 1,084.5 | 194.1 | 5.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,325.8 | 237.1 | 5.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,000.0 | 2,500.0 | 5.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,216.0 | 2,002.5 | 5.60× faster |
| Arguments: index range | 512 × 3, float64 | 29,955.0 | 5,340.0 | 5.61× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,117.3 | 1,445.5 | 5.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,598.2 | 1,350.3 | 5.63× faster |
| Array method: mean | 1,024 elements | 3,254.8 | 578.0 | 5.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,200.8 | 1,987.2 | 5.64× faster |
| Output reuse: right shift | 8 × 3, int64 | 768.0 | 136.2 | 5.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,300.1 | 2,000.0 | 5.65× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,928.3 | 1,048.5 | 5.65× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,397.3 | 246.9 | 5.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.1 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.1 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.1 | 1,200.0 | 5.67× faster |
| argmax | 3 elements | 1,029.0 | 181.5 | 5.67× faster |
| meshgrid | two 32-element vectors | 13,843.0 | 2,440.0 | 5.67× faster |
| array | 1,024 elements | 36,684.5 | 6,465.9 | 5.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,021.3 | 1,409.2 | 5.69× faster |
| around | 1,024 elements | 2,392.7 | 419.5 | 5.70× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,536.8 | 3,585.2 | 5.73× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 16,540.2 | 2,887.0 | 5.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,078.7 | 1,758.5 | 5.73× faster |
| broadcast to | 3 elements | 2,568.0 | 447.3 | 5.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,196.3 | 1,426.7 | 5.74× faster |
| argmin | 3 elements | 1,005.5 | 175.0 | 5.75× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,095.5 | 1,060.8 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,899.9 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| fromiter | 1,024 elements | 19,048.0 | 3,306.0 | 5.76× faster |
| Output reuse: left shift | 8 × 3, int64 | 734.5 | 127.0 | 5.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,725.3 | 80,119.8 | 5.79× faster |
| broadcast to | 1,024 elements | 2,609.0 | 450.7 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 499.9 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 499.9 | 5.80× faster |
| left shift | 1,024 elements | 1,548.7 | 266.9 | 5.80× faster |
| Arguments: unique equal nan | 512 elements | 14,490.0 | 2,495.0 | 5.81× faster |
| integer operator.matmul | 3 elements, int64 | 940.6 | 161.7 | 5.82× faster |
| integer pow | 3 elements, int64 | 810.5 | 139.2 | 5.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 513,200.8 | 88,092.0 | 5.83× faster |
| interp | 1,024 elements | 8,431.5 | 1,446.5 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,873.8 | 1,005.9 | 5.84× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 786.0 | 134.5 | 5.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,885.9 | 1,003.1 | 5.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 1,200.0 | 5.87× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,909.7 | 1,345.3 | 5.88× faster |
| Column-major output: add | 128 × 256, int64, transposed | 24,674.5 | 4,193.7 | 5.88× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 742.5 | 126.0 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 2,578.7 | 436.7 | 5.90× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 2,100.0 | 5.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 600.0 | 5.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,099.9 | 1,200.0 | 5.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.1 | 1,200.0 | 5.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 513,392.2 | 86,675.3 | 5.92× faster |
| random.randint | 1,024 elements | 12,774.7 | 2,156.5 | 5.92× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 760.2 | 128.2 | 5.93× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,620.0 | 1,790.0 | 5.93× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 1,445.2 | 243.0 | 5.95× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 454,108.0 | 76,240.0 | 5.96× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,270.3 | 549.0 | 5.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,903.0 | 1,494.3 | 5.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,200.0 | 5.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 2,400.0 | 5.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,821.1 | 640.6 | 5.96× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 394,746.8 | 66,153.7 | 5.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 737.3 | 123.0 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,999.9 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 550.0 | 6.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,657.0 | 441.0 | 6.02× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,359.5 | 2,051.3 | 6.03× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 555,193.8 | 92,139.0 | 6.03× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,031.7 | 999.5 | 6.03× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 229,243.5 | 37,981.2 | 6.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,100.0 | 2,500.0 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,839.8 | 634.8 | 6.05× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 444,370.5 | 73,438.7 | 6.05× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,348.3 | 222.8 | 6.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,350.0 | 387.5 | 6.06× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,999.7 | 989.2 | 6.06× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 465,950.0 | 76,730.5 | 6.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,694.5 | 3,735.5 | 6.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,600.0 | 6.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,500.0 | 6.08× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 402,884.0 | 66,160.2 | 6.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,744.9 | 614.1 | 6.10× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,429.0 | 26,617.3 | 6.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,082.0 | 1,324.2 | 6.10× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,949.0 | 1,302.0 | 6.11× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,111.5 | 1,327.7 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 899.9 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,476.2 | 241.4 | 6.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,485.0 | 2,035.0 | 6.14× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 555,195.5 | 90,423.8 | 6.14× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,543.5 | 1,879.5 | 6.14× faster |
| sum | 1,024 elements | 1,777.4 | 288.4 | 6.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,903.5 | 1,280.5 | 6.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.1 | 1,100.0 | 6.18× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 550.0 | 6.18× faster |
| zeros like: dtype=float | 512 elements | 1,485.0 | 240.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.1 | 1,600.0 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,051.0 | 974.2 | 6.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 450.0 | 6.22× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,319.0 | 1,657.7 | 6.22× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 18,808.6 | 3,013.2 | 6.24× faster |
| argsort | 3 elements, non-monotonic | 1,512.0 | 241.7 | 6.25× faster |
| take | 3 elements | 1,066.2 | 170.3 | 6.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 593,412.0 | 94,733.5 | 6.26× faster |
| expand dims | 1,024 elements | 1,642.7 | 262.2 | 6.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,132.2 | 499.8 | 6.27× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,180.3 | 1,304.8 | 6.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 1,100.0 | 6.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.1 | 1,100.0 | 6.27× faster |
| expand dims | 3 elements | 1,632.2 | 259.5 | 6.29× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,912.5 | 1,257.5 | 6.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,185.2 | 1,299.8 | 6.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 595,744.0 | 94,593.0 | 6.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,610.9 | 732.0 | 6.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,249.6 | 832.0 | 6.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,119.7 | 1,284.5 | 6.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,170.0 | 500.0 | 6.34× faster |
| Output reuse: stack | 8 × 3, float64 | 2,765.8 | 435.5 | 6.35× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,693.5 | 53,443.0 | 6.36× faster |
| argwhere | 1,024 elements | 7,541.2 | 1,186.3 | 6.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,500.0 | 6.36× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,988.8 | 1,254.7 | 6.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,265.0 | 1,297.5 | 6.37× faster |
| stack | 3 elements | 2,562.6 | 402.2 | 6.37× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,543.3 | 1,025.7 | 6.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.1 | 1,550.0 | 6.39× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,086.5 | 1,265.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 905,461.7 | 141,142.5 | 6.42× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,275.8 | 666.0 | 6.42× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,714.8 | 266.8 | 6.43× faster |
| operator.left shift | 1,024 elements | 1,652.2 | 256.9 | 6.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,745.0 | 1,980.0 | 6.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 523,951.0 | 81,390.3 | 6.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,509.0 | 1,165.8 | 6.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 906,956.5 | 140,697.8 | 6.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,013.5 | 932.3 | 6.45× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 523,593.7 | 81,015.3 | 6.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,586.7 | 245.3 | 6.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,848.5 | 1,213.0 | 6.47× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,013.0 | 1,237.5 | 6.48× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 904,220.5 | 139,581.0 | 6.48× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,809.0 | 1,359.3 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 595,484.5 | 91,570.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,591.0 | 244.5 | 6.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,178.5 | 2,021.5 | 6.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,161.3 | 2,017.5 | 6.52× faster |
| Output reuse: stack | 512 × 3, float64 | 7,349.0 | 1,125.8 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,428.1 | 371.9 | 6.53× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,147.8 | 482.0 | 6.53× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,790.0 | 10,810.0 | 6.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,620.0 | 2,690.0 | 6.55× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 602,721.0 | 91,935.8 | 6.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 2,599.9 | 6.58× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| Arguments: index range | 8 × 3, float64 | 2,756.0 | 418.0 | 6.59× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 200.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.1 | 1,500.0 | 6.60× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,124.0 | 51,328.0 | 6.61× faster |
| sort | 1,024 elements, non-monotonic, repeated | 23,513.5 | 3,553.5 | 6.62× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,757.3 | 1,172.0 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,183.0 | 1,986.7 | 6.64× faster |
| around | 3 elements | 1,339.5 | 201.8 | 6.64× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 468,464.7 | 70,528.0 | 6.64× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 895,026.5 | 134,437.0 | 6.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 449.9 | 6.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 471,165.8 | 70,656.2 | 6.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 691,682.7 | 103,620.5 | 6.68× faster |
| ravel multi index | 1,024 elements | 6,822.0 | 1,021.2 | 6.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,056.3 | 905.5 | 6.69× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,174.0 | 624.0 | 6.69× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 471,790.3 | 70,464.2 | 6.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,590.0 | 10,690.0 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,050.0 | 1,500.0 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,050.0 | 1,500.0 | 6.70× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 470,595.8 | 70,223.3 | 6.70× faster |
| deg2rad | 1,024 elements | 1,927.3 | 287.1 | 6.71× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,574.2 | 2,315.5 | 6.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 1,500.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 399.9 | 6.75× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,653.0 | 50,247.5 | 6.76× faster |
| Array method: sum | 3 elements | 653.8 | 96.7 | 6.76× faster |
| take | 1,024 elements | 4,462.3 | 657.8 | 6.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,730.5 | 1,139.0 | 6.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,799.9 | 1,000.0 | 6.80× faster |
| radians | 1,024 elements | 1,944.0 | 285.8 | 6.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,354.7 | 786.3 | 6.81× faster |
| operator.matmul | 3 elements | 924.0 | 135.3 | 6.83× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,809.5 | 1,141.5 | 6.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 2,800.0 | 6.86× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 514,166.5 | 74,972.7 | 6.86× faster |
| Array method: mean | 3 elements | 2,684.5 | 391.0 | 6.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,616.0 | 961.3 | 6.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,899.9 | 2,600.0 | 6.88× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,899.9 | 2,600.0 | 6.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,000.0 | 2,900.0 | 6.90× faster |
| ones | 1,024 elements | 1,253.1 | 181.2 | 6.92× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 346,108.5 | 50,020.5 | 6.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 1,400.0 | 6.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,400.0 | 6.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,376.0 | 919.0 | 6.94× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 210.0 | 6.95× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 2,400.0 | 6.96× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,568.5 | 225.0 | 6.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,929.8 | 849.8 | 6.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 459,271.0 | 65,686.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,599.9 | 800.0 | 7.00× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 180.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 800.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,629.7 | 232.8 | 7.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,922.2 | 558.7 | 7.02× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,078.3 | 1,148.8 | 7.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 2,400.0 | 7.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,710.0 | 950.0 | 7.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 749.9 | 7.07× faster |
| split | 1,024 elements | 6,922.5 | 979.0 | 7.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,600.0 | 3,900.0 | 7.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 449.9 | 7.11× faster |
| sin | 1,024 elements | 4,052.5 | 569.8 | 7.11× faster |
| meshgrid | two 3-element vectors | 12,195.0 | 1,712.5 | 7.12× faster |
| cos | 1,024 elements | 4,067.3 | 570.1 | 7.13× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,600.5 | 364.0 | 7.14× faster |
| array split | 1,024 elements | 6,477.0 | 905.5 | 7.15× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,415.0 | 9,280.0 | 7.16× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,150.0 | 4,070.0 | 7.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,679.3 | 234.4 | 7.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,210.0 | 860.0 | 7.22× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 449,692.3 | 62,168.5 | 7.23× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 462,727.5 | 63,865.2 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,075.0 | 8,970.0 | 7.25× faster |
| indices | 2 × 2 | 2,532.8 | 348.0 | 7.28× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,063.8 | 1,930.5 | 7.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,490.2 | 203.9 | 7.31× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,583.7 | 216.5 | 7.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 590.0 | 7.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,939.8 | 810.7 | 7.33× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,130,087.5 | 154,080.5 | 7.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,592.2 | 898.0 | 7.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,732.5 | 917.0 | 7.34× faster |
| Arguments: take clip | 512 × 3, float64 | 6,120.0 | 830.0 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,700.0 | 2,400.0 | 7.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,123.0 | 45,702.7 | 7.38× faster |
| split | 3 elements | 6,255.5 | 843.5 | 7.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,450.0 | 600.0 | 7.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,345.0 | 720.0 | 7.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 349.9 | 7.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,099.7 | 282.5 | 7.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,345.0 | 450.0 | 7.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,122,338.5 | 150,883.0 | 7.44× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,890.8 | 1,058.0 | 7.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,856.6 | 1,053.1 | 7.46× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,823.7 | 1,048.2 | 7.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,900.0 | 790.0 | 7.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,877.5 | 1,050.5 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 240.0 | 7.50× faster |
| round | 3 elements | 1,087.5 | 145.0 | 7.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,657.7 | 2,083.5 | 7.52× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 337,351.5 | 44,560.0 | 7.57× faster |
| array split | 3 elements | 5,745.3 | 758.2 | 7.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,887.5 | 1,040.5 | 7.58× faster |
| ones like | 1,024 elements | 1,712.0 | 225.5 | 7.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,876.0 | 1,037.0 | 7.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,608.2 | 211.7 | 7.60× faster |
| inner | 3 elements | 989.0 | 130.0 | 7.61× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,667.7 | 2,057.7 | 7.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 790,007.3 | 103,210.5 | 7.65× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 789,049.0 | 102,879.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 11,437.3 | 1,490.3 | 7.67× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 902,535.7 | 117,560.0 | 7.68× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,272.5 | 3,549.0 | 7.68× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 821,983.0 | 106,895.8 | 7.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,367.2 | 307.8 | 7.69× faster |
| Output reuse: amin | 8 × 3, float64 | 2,261.0 | 294.0 | 7.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,934.2 | 44,065.5 | 7.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,500.0 | 455.0 | 7.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,644.2 | 1,639.3 | 7.71× faster |
| Output reuse: std | 512 × 3, float64 | 29,326.8 | 3,801.0 | 7.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.0 | 450.0 | 7.73× faster |
| Output reuse: amax | 8 × 3, float64 | 2,296.3 | 296.7 | 7.74× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,490.0 | 1,612.7 | 7.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,021.5 | 1,807.8 | 7.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,362.7 | 819.5 | 7.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 337,940.7 | 43,256.2 | 7.81× faster |
| Array method: any | 1,024 elements | 3,178.8 | 406.8 | 7.81× faster |
| ones like | 3 elements | 1,340.5 | 170.8 | 7.85× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,125,607.7 | 143,369.8 | 7.85× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,595.0 | 39,875.0 | 7.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,775.0 | 480.0 | 7.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,700.0 | 3,900.0 | 7.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 480,516.5 | 60,970.3 | 7.88× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,242.0 | 132,806.7 | 7.90× faster |
| zeros like | 1,024 elements | 1,373.8 | 173.5 | 7.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,515.0 | 440.0 | 7.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,085.9 | 886.7 | 7.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 482,001.2 | 59,972.3 | 8.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,725.7 | 587.5 | 8.04× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,042.0 | 253.5 | 8.06× faster |
| ones | 3 elements | 952.6 | 117.8 | 8.08× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 711,369.0 | 87,934.0 | 8.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 514,818.3 | 63,594.0 | 8.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,499.9 | 2,900.0 | 8.10× faster |
| Output reuse: round | 8 × 3, float64 | 1,172.5 | 144.5 | 8.11× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 466,005.0 | 57,421.3 | 8.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 465,826.8 | 57,162.5 | 8.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 2,999.9 | 8.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,699.9 | 2,900.0 | 8.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 515,954.0 | 63,129.0 | 8.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,046.7 | 372.7 | 8.17× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 467,848.8 | 57,050.7 | 8.20× faster |
| linspace | 1,024 elements | 6,458.5 | 787.3 | 8.20× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 467,688.7 | 56,833.5 | 8.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,455.0 | 540.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,089.1 | 1,691.4 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,292.7 | 2,192.2 | 8.34× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,036,742.0 | 123,879.0 | 8.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,591.2 | 1,731.0 | 8.43× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.1 | 3,000.0 | 8.43× faster |
| hstack | 3 elements | 1,743.4 | 206.1 | 8.46× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 15,375.0 | 1,816.7 | 8.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,817.6 | 918.0 | 8.52× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,581.3 | 3,232.5 | 8.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,350.0 | 860.0 | 8.55× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,560.0 | 650.0 | 8.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,590.0 | 535.0 | 8.58× faster |
| cumsum | 3 elements | 1,645.5 | 191.2 | 8.60× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,650.7 | 1,585.0 | 8.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,690.0 | 660.0 | 8.62× faster |
| random.uniform | 3 elements | 2,377.5 | 275.8 | 8.62× faster |
| prod | 3 elements | 1,490.3 | 172.7 | 8.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 599.9 | 8.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,599.2 | 1,566.0 | 8.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,726.2 | 883.8 | 8.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 600.0 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,109,666.5 | 126,544.0 | 8.77× faster |
| isneginf | 3 elements | 1,616.0 | 184.2 | 8.77× faster |
| repeat | 1,024 elements | 7,015.3 | 799.2 | 8.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 963,963.3 | 109,654.5 | 8.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 964,093.0 | 109,615.5 | 8.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 500.0 | 8.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,264.3 | 257.3 | 8.80× faster |
| 2D vector dot product | pre-existing rows | 768.4 | 87.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,680.0 | 190.0 | 8.84× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,778.5 | 879.5 | 8.84× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,721.0 | 194.3 | 8.86× faster |
| Output reuse: var | 512 × 3, float64 | 27,595.5 | 3,114.0 | 8.86× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,134.5 | 240.5 | 8.88× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 462,042.7 | 52,030.7 | 8.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,804.0 | 878.3 | 8.89× faster |
| clip | 3 elements | 2,139.0 | 239.9 | 8.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,153.8 | 129.3 | 8.93× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,950.5 | 1,337.5 | 8.93× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.3 | 228.2 | 8.94× faster |
| dot | 3 elements | 745.6 | 83.4 | 8.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,130,412.0 | 126,382.0 | 8.94× faster |
| mean | 1,024 elements | 3,207.8 | 358.0 | 8.96× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,813.3 | 871.0 | 8.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 460,977.5 | 51,349.5 | 8.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,963.7 | 217.8 | 9.02× faster |
| linspace: dtype=int64 | 8 samples | 6,430.0 | 710.0 | 9.06× faster |
| diagflat | 32 elements | 4,801.5 | 529.7 | 9.06× faster |
| Arguments: std correction | 512 × 3, float64 | 28,750.0 | 3,170.0 | 9.07× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,213.0 | 242.8 | 9.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 468,844.8 | 51,414.0 | 9.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,390.0 | 590.0 | 9.14× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 902.3 | 98.4 | 9.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,324.8 | 50,477.5 | 9.22× faster |
| outer | 3 elements | 2,324.8 | 252.0 | 9.23× faster |
| tile | 1,024 elements | 3,535.2 | 382.3 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,699.9 | 400.0 | 9.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 925.0 | 100.0 | 9.25× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 472,313.3 | 50,992.5 | 9.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,200.0 | 50,510.7 | 9.27× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,136,520.2 | 122,442.2 | 9.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,105.0 | 3,130.0 | 9.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,895.0 | 3,210.0 | 9.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,940.7 | 208.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 35,416.0 | 3,788.0 | 9.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,185.0 | 3,120.0 | 9.35× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 918.0 | 97.7 | 9.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 925.8 | 98.4 | 9.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,705.0 | 5,815.0 | 9.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,620.0 | 5,800.0 | 9.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 920.3 | 96.9 | 9.50× faster |
| zeros like | 3 elements | 1,083.3 | 113.6 | 9.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.1 | 700.0 | 9.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,930.0 | 6,340.0 | 9.61× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 933.6 | 96.9 | 9.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,899.9 | 300.0 | 9.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,798.5 | 186.0 | 9.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 746,113.5 | 77,089.2 | 9.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,730.0 | 5,750.0 | 9.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 749,728.0 | 77,149.2 | 9.72× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,960.0 | 510.0 | 9.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 55,500.0 | 5,700.0 | 9.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,752.0 | 280.9 | 9.80× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 754.7 | 77.0 | 9.80× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,470.0 | 2,900.0 | 9.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,155.0 | 5,920.0 | 9.82× faster |
| linspace: dtype=float64 | 8 samples | 5,410.0 | 550.0 | 9.84× faster |
| tan | 1,024 elements | 6,028.4 | 609.8 | 9.89× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,284.0 | 230.8 | 9.90× faster |
| squared length | 16,384 values, stepped bool | 7,109.8 | 713.5 | 9.96× faster |
| interp.periodic | 3 elements | 11,349.2 | 1,135.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,314.0 | 231.3 | 10.01× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,437.0 | 1,641.8 | 10.01× faster |
| diagflat | 3 elements | 4,227.5 | 421.3 | 10.04× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,828.8 | 381.5 | 10.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,540.0 | 3,240.0 | 10.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| any | 3 elements | 2,258.8 | 223.7 | 10.09× faster |
| ptp | 3 elements | 2,476.2 | 245.3 | 10.10× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,561.0 | 252.7 | 10.13× faster |
| Arguments: var correction | 512 × 3, float64 | 29,035.0 | 2,860.0 | 10.15× faster |
| cumprod | 3 elements | 1,468.7 | 144.6 | 10.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,823.5 | 179.5 | 10.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,035.0 | 200.0 | 10.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| arccos | 1,024 elements | 6,693.0 | 654.8 | 10.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,370.5 | 231.0 | 10.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,040,753.3 | 101,100.8 | 10.29× faster |
| Output reuse: take | 512 × 3, float64 | 5,819.0 | 564.2 | 10.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,041,859.2 | 100,553.7 | 10.36× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 818.7 | 79.0 | 10.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,925.0 | 5,870.0 | 10.38× faster |
| unique: return index | 8 elements | 5,625.0 | 540.0 | 10.42× faster |
| amin | 3 elements | 1,337.7 | 127.8 | 10.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,151.2 | 300.8 | 10.48× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,415.0 | 2,690.0 | 10.56× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 888,490.5 | 84,053.3 | 10.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,399.9 | 700.0 | 10.57× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,610.0 | 530.0 | 10.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 886,909.0 | 83,690.2 | 10.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 500.0 | 10.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 500.0 | 10.60× faster |
| 3D vector dot product | pre-existing rows | 934.5 | 87.8 | 10.64× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,365.0 | 5,480.0 | 10.65× faster |
| amax | 3 elements | 1,359.9 | 127.7 | 10.65× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 459,224.3 | 43,023.3 | 10.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,463.2 | 418.0 | 10.68× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 458,637.5 | 42,860.8 | 10.70× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,650.3 | 340.7 | 10.71× faster |
| Arguments: unique options | 512 elements | 32,995.0 | 3,080.0 | 10.71× faster |
| Output reuse: clip | 8 × 3, float64 | 2,330.7 | 216.0 | 10.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,049,852.8 | 97,181.0 | 10.80× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,043,107.8 | 96,515.8 | 10.81× faster |
| std | 1,024 elements | 12,214.0 | 1,128.7 | 10.82× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,520.0 | 510.0 | 10.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| linspace: dtype=bool | 8 samples | 6,010.0 | 550.0 | 10.93× faster |
| Output reuse: all | 512 × 3, float64 | 9,531.5 | 857.8 | 11.11× faster |
| 2D vector squared length | pre-existing rows | 884.4 | 79.6 | 11.11× faster |
| nansum | 1,024 elements, finite/NaN | 10,298.0 | 920.5 | 11.19× faster |
| Output reuse: all | 8 × 3, float64 | 2,173.8 | 193.3 | 11.25× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,703.3 | 239.8 | 11.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,077.8 | 184.0 | 11.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.1 | 600.0 | 11.33× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 821,923.7 | 72,282.0 | 11.37× faster |
| sum | 3 elements | 1,405.4 | 123.1 | 11.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,550.0 | 2,499.9 | 11.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,240.0 | 370.0 | 11.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,050.0 | 700.0 | 11.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 874,109.5 | 75,920.7 | 11.51× faster |
| isposinf | 3 elements | 2,092.7 | 181.7 | 11.51× faster |
| unique: axis=0, return counts | 512 × 2 | 223,885.0 | 19,440.0 | 11.52× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.1 | 2,100.0 | 11.57× faster |
| Output reuse: take | 8 × 3, float64 | 1,851.2 | 159.8 | 11.59× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,350.0 | 2,100.0 | 11.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,300.0 | 370.0 | 11.62× faster |
| squared length | 3 elements | 829.1 | 71.2 | 11.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,930.0 | 39,315.5 | 11.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,545.0 | 475.0 | 11.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,861.3 | 158.7 | 11.72× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,310.0 | 620.0 | 11.79× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 458,887.7 | 38,828.0 | 11.82× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,749.9 | 2,600.0 | 11.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,590.7 | 38,671.8 | 11.86× faster |
| Output reuse: any | 8 × 3, float64 | 2,304.0 | 194.3 | 11.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,968.7 | 250.0 | 11.87× faster |
| var | 1,024 elements | 14,194.0 | 1,193.0 | 11.90× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 460,518.7 | 38,682.5 | 11.91× faster |
| linspace: retstep=True | 8 samples | 5,120.0 | 430.0 | 11.91× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,000.0 | 4,350.0 | 11.95× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,357.7 | 38,319.3 | 11.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 461,865.7 | 38,424.5 | 12.02× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,764.0 | 38,462.7 | 12.03× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 464,319.3 | 38,531.5 | 12.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,200.0 | 4,300.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,100.0 | 12.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,899.9 | 400.0 | 12.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,710.0 | 220.0 | 12.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,104.3 | 252.0 | 12.32× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,743.5 | 221.5 | 12.39× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,331.0 | 268.3 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,750.0 | 1,100.0 | 12.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.0 | 300.0 | 12.50× faster |
| 3D vector squared length | pre-existing rows | 898.4 | 71.5 | 12.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,100.0 | 12.64× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,441.5 | 270.7 | 12.71× faster |
| linspace: endpoint=False | 8 samples | 4,580.0 | 360.0 | 12.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,537.8 | 120.3 | 12.79× faster |
| unique: axis=0, return index | 512 × 2 | 257,055.0 | 19,825.0 | 12.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 675,738.2 | 51,628.7 | 13.09× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,774.0 | 211.7 | 13.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,918.7 | 296.9 | 13.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,921.5 | 296.1 | 13.24× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 727,891.5 | 54,768.7 | 13.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,388.7 | 1,223.8 | 13.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,750.0 | 1,100.0 | 13.41× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 679,486.3 | 50,383.3 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,552.0 | 850.4 | 13.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 1,100.0 | 13.59× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 688,590.5 | 50,662.8 | 13.59× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 690,189.8 | 50,634.5 | 13.63× faster |
| mean | 3 elements | 2,642.0 | 193.0 | 13.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,353.1 | 1,192.2 | 13.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,185.0 | 20,270.0 | 13.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,271.5 | 238.3 | 13.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,499.9 | 400.0 | 13.75× faster |
| random.seed | seed value | 1,512.5 | 109.5 | 13.81× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 236,981.0 | 17,143.5 | 13.82× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,200.0 | 1,600.0 | 13.87× faster |
| tile | 3 elements | 2,875.5 | 206.5 | 13.92× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,401.2 | 243.0 | 14.00× faster |
| unravel index | 1,024 elements | 17,062.5 | 1,208.0 | 14.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,528.8 | 248.3 | 14.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,740.0 | 1,520.0 | 14.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,020.0 | 490.0 | 14.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,640.0 | 1,230.0 | 14.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,614.1 | 803.5 | 14.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,970.0 | 1,440.0 | 14.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,870.0 | 1,430.0 | 14.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,385.0 | 4,200.0 | 14.62× faster |
| 3D vector distance | pre-existing rows | 2,187.3 | 149.4 | 14.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,480.0 | 4,155.0 | 14.80× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,621.0 | 649.0 | 14.82× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,749.8 | 252.7 | 14.84× faster |
| sum | 128 values, packed bool | 2,565.0 | 172.5 | 14.87× faster |
| any | 1,024 elements | 3,415.8 | 228.0 | 14.98× faster |
| distance | 3 elements | 2,102.2 | 138.5 | 15.18× faster |
| squared distance | 3 elements | 1,342.4 | 88.3 | 15.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,295.0 | 3,810.0 | 15.30× faster |
| 3D vector length (norm) | pre-existing rows | 1,543.9 | 100.0 | 15.45× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,199.9 | 1,500.0 | 15.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,327.2 | 150.2 | 15.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,854.2 | 119.3 | 15.55× faster |
| Array method: all | 3 elements | 1,469.0 | 94.0 | 15.63× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 448,879.3 | 28,568.7 | 15.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,135.0 | 3,755.0 | 15.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,510.0 | 1,680.0 | 15.78× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 674,052.5 | 42,577.0 | 15.83× faster |
| linalg.norm | 3 elements | 1,504.6 | 95.0 | 15.84× faster |
| all | 3 elements | 2,239.6 | 141.0 | 15.88× faster |
| 2D vector distance | pre-existing rows | 2,318.7 | 144.0 | 16.10× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 448,541.5 | 27,835.5 | 16.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 446,981.3 | 27,586.5 | 16.20× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 195,080.0 | 12,007.5 | 16.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,695.5 | 227.2 | 16.26× faster |
| argwhere | 3 elements | 2,463.4 | 151.3 | 16.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,341.2 | 1,836.8 | 16.52× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 452,281.3 | 27,309.7 | 16.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,000.0 | 180.0 | 16.67× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 448,712.0 | 26,917.7 | 16.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 452,806.5 | 26,883.8 | 16.84× faster |
| 3D vector squared distance | pre-existing rows | 1,501.9 | 89.1 | 16.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 447,407.5 | 26,484.5 | 16.89× faster |
| 2D vector length (norm) | pre-existing rows | 1,660.6 | 98.1 | 16.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 448,737.5 | 26,412.5 | 16.99× faster |
| in-place mod | 1,024 elements | 8,500.1 | 500.0 | 17.00× faster |
| roll | 1,024 elements | 8,195.8 | 479.5 | 17.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| determinant | 3 × 3 | 2,975.3 | 172.9 | 17.21× faster |
| random.randint | 3 elements | 6,099.0 | 354.0 | 17.23× faster |
| linalg.det | 3 × 3 | 2,997.0 | 173.9 | 17.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,700.0 | 900.0 | 17.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,520.0 | 200.0 | 17.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,928.5 | 959.4 | 17.65× faster |
| Output reuse: any | 512 × 3, float64 | 8,946.5 | 505.5 | 17.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,000.0 | 900.0 | 17.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,000.0 | 900.0 | 17.78× faster |
| 2D vector squared distance | pre-existing rows | 1,550.3 | 86.6 | 17.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,943.0 | 937.5 | 18.07× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,285.2 | 235.2 | 18.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,650.0 | 800.0 | 18.31× faster |
| roll | 3 elements | 7,353.0 | 401.2 | 18.33× faster |
| normalize | 3 elements | 2,265.1 | 122.6 | 18.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,750.0 | 900.0 | 18.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.0 | 899.9 | 18.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,000.0 | 900.0 | 18.89× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,340.8 | 228.0 | 19.04× faster |
| unique | 1,024 elements | 13,743.5 | 720.5 | 19.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,327.0 | 223.4 | 19.37× faster |
| nanmax | 3 elements, finite/NaN | 3,000.5 | 154.3 | 19.45× faster |
| nanmin | 3 elements, finite/NaN | 3,096.0 | 157.5 | 19.66× faster |
| Output reuse: var | 8 × 3, float64 | 10,651.0 | 541.3 | 19.68× faster |
| unique: return counts | 8 elements | 9,725.0 | 490.0 | 19.85× faster |
| Output reuse: mean | 8 × 3, float64 | 4,644.5 | 233.8 | 19.87× faster |
| 2D vector normalization | pre-existing rows | 2,636.4 | 132.7 | 19.87× faster |
| 3D vector normalization | pre-existing rows | 2,661.9 | 133.1 | 20.01× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 7,264.7 | 361.7 | 20.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 70,735.0 | 3,455.0 | 20.47× faster |
| linspace | 3 elements | 4,912.3 | 239.9 | 20.48× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,301.0 | 306.5 | 20.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,612.9 | 223.4 | 20.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 600.0 | 20.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,900.0 | 650.0 | 21.38× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 72,980.0 | 3,400.0 | 21.46× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,375.0 | 3,880.0 | 21.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,741.0 | 219.5 | 21.60× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,395.0 | 2,430.0 | 21.97× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,220.0 | 730.0 | 22.22× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,318.2 | 282.3 | 22.39× faster |
| allclose | 16 × 16, strided float64, broadcast column | 23,792.2 | 1,060.7 | 22.43× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,062.8 | 671.0 | 22.45× faster |
| Output reuse: std | 8 × 3, float64 | 12,136.8 | 536.5 | 22.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 54,880.0 | 2,375.0 | 23.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,855.0 | 3,405.0 | 23.16× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,990.0 | 2,330.0 | 23.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,455.0 | 790.0 | 23.36× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,500.0 | 700.0 | 23.57× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 37,869.5 | 1,577.7 | 24.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,960.0 | 2,315.0 | 24.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 500.0 | 24.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,550.1 | 600.0 | 24.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,600.0 | 600.0 | 24.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,280.3 | 462.5 | 24.39× faster |
| Arguments: unique equal nan | 8 elements | 9,782.0 | 396.7 | 24.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,601.7 | 226.0 | 24.79× faster |
| Array protocol: contains | 3 int64 elements | 1,646.1 | 66.4 | 24.79× faster |
| Arguments: var correction | 8 × 3, float64 | 11,196.5 | 435.0 | 25.74× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,376.7 | 853.0 | 26.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,000.0 | 600.0 | 26.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,435.8 | 166.0 | 26.72× faster |
| coplanar: integer points | 576 elements | 37,196.0 | 1,386.5 | 26.83× faster |
| Arguments: unique options | 8 elements | 18,542.8 | 684.3 | 27.10× faster |
| nansum | 3 elements, finite/NaN | 4,531.5 | 164.0 | 27.63× faster |
| unique: return counts | 512 elements | 13,415.0 | 465.0 | 28.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,705.8 | 391.3 | 29.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,926.0 | 349.0 | 31.31× faster |
| Arguments: std correction | 8 × 3, float64 | 11,658.2 | 366.0 | 31.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,500.5 | 357.0 | 32.21× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,541.2 | 715.5 | 32.90× faster |
| unique | 3 elements | 7,999.9 | 221.7 | 36.08× faster |
| isclose | 3 elements | 14,557.7 | 371.0 | 39.24× faster |
| sum | 16,384 values, packed bool | 15,256.8 | 357.8 | 42.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 47,455.7 | 867.0 | 54.74× faster |
| unique: axis=0, return index | 8 × 2 | 33,965.0 | 620.0 | 54.78× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 127,233.0 | 2,315.8 | 54.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,290.0 | 860.0 | 59.64× faster |
| unique: axis=0, return counts | 8 × 2 | 40,025.0 | 605.0 | 66.16× faster |
| allclose | 3 elements | 16,715.3 | 248.8 | 67.20× faster |
| std | 3 elements | 17,742.0 | 259.5 | 68.37× faster |
| var | 3 elements | 13,611.0 | 186.7 | 72.88× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 33,077.0 | 266.8 | 124.00× faster |
| cross | 3 elements | 17,853.0 | 133.6 | 133.59× faster |
| 3D vector cross product | pre-existing rows | 19,691.0 | 134.8 | 146.08× faster |
| Array protocol: repr | 3 int64 elements | 20,683.0 | 102.1 | 202.51× faster |
| coplanar | 4 points | 24,493.0 | 80.5 | 304.26× faster |
| coplanar | 1,024 points | 1,497,640.0 | 2,193.0 | 682.92× faster |
| get vector math | Python setting | — | 67.4 | — |
| set vector math | Python setting | — | 58.9 | — |
| vector math | Python setting | — | 1,248.3 | — |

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
