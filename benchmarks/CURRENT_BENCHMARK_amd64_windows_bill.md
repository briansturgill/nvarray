# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-18 09:23 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2285/2291**
Output reuse at or above 2.0× NumPy: **208/272**
Median nvarray vs NumPy: **3.74× faster** · Average nvarray vs NumPy: **5.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 163.0 | 220.2 | 1.35× slower |
| asarray **NumPy wins** | 1,024 elements | 102.5 | 135.7 | 1.32× slower |
| log1p **NumPy wins** | 1,024 elements | 8,339.5 | 9,538.3 | 1.14× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 58.9 | 61.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 58.5 | 59.4 | 1.02× slower |
| ascontiguousarray | 3 elements | 100.2 | 100.2 | same speed |
| Array method: tobytes | 3 elements | 111.6 | 111.1 | 1.00× faster |
| arcsinh | 1,024 elements | 21,600.3 | 20,877.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 298.2 | 285.2 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 11,244.7 | 10,737.5 | 1.05× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 9,230.8 | 8,745.5 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,184.0 | 20,839.5 | 1.06× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 31,010.2 | 28,926.7 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 15,418.0 | 14,172.8 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 45,820.2 | 42,118.3 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 10,639.3 | 9,762.2 | 1.09× faster |
| log2 | 1,024 elements | 10,276.2 | 9,429.0 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 31,684.5 | 29,050.0 | 1.09× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 9,649.0 | 8,816.3 | 1.09× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 11,246.3 | 10,272.2 | 1.09× faster |
| Array method: tolist | 3 elements | 152.4 | 139.0 | 1.10× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 9,061.5 | 8,258.0 | 1.10× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 10,982.8 | 9,889.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 93,066.7 | 82,627.2 | 1.13× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 42,979.4 | 37,638.9 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 2,100.0 | 1.14× faster |
| arcsin | 1,024 elements | 7,605.8 | 6,598.3 | 1.15× faster |
| expm1 | 1,024 elements | 8,826.7 | 7,624.5 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 81,666.7 | 70,505.7 | 1.16× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 14,999.7 | 12,912.5 | 1.16× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| log10 | 1,024 elements | 6,910.5 | 5,917.7 | 1.17× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 7,661.0 | 6,525.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,249.3 | 61,514.5 | 1.17× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,470.0 | 8,060.2 | 1.17× faster |
| Array method: tolist | 1,024 elements | 19,784.0 | 16,803.0 | 1.18× faster |
| sinh | 1,024 elements | 11,034.3 | 9,355.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,582.5 | 49,564.3 | 1.18× faster |
| sin out | 512 elements | 3,745.0 | 3,160.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.5 | 135.0 | 1.19× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 32,623.9 | 27,246.5 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 217.0 | 181.2 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,209.6 | 2,675.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: transpose | 3 elements | 263.7 | 219.3 | 1.20× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,416.0 | 4,453.3 | 1.22× faster |
| arctan | 1,024 elements | 6,740.5 | 5,510.8 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,457.2 | 12,597.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 185.0 | 150.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 249.8 | 201.5 | 1.24× faster |
| exp | 1,024 elements | 7,969.3 | 6,382.3 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| log | 1,024 elements | 7,667.5 | 6,097.3 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,868.7 | 12,597.5 | 1.26× faster |
| negative | 1,024 elements | 966.3 | 767.1 | 1.26× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 4,143.7 | 3,288.1 | 1.26× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 150.0 | 1.27× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,000.2 | 11,819.3 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| ascontiguousarray | 1,024 elements | 133.3 | 104.7 | 1.27× faster |
| Array protocol: reversed | 3 int64 elements | 457.1 | 358.5 | 1.28× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 827.5 | 644.3 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 699.9 | 1.29× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 824.3 | 637.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 271.3 | 208.7 | 1.30× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,635.2 | 25,016.2 | 1.30× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,629.7 | 24,899.2 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,800.2 | 1,369.7 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 136.5 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,836.5 | 4,419.5 | 1.32× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,673.3 | 11,744.0 | 1.33× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 37,522.2 | 28,072.2 | 1.34× faster |
| power | 3 elements | 654.3 | 488.2 | 1.34× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 843.0 | 625.2 | 1.35× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,541.1 | 22,642.8 | 1.35× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 3,320.5 | 2,452.3 | 1.35× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,812.7 | 7,967.2 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 173.5 | 127.5 | 1.36× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 127,162.5 | 93,288.2 | 1.36× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 127,030.3 | 92,952.5 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 929.5 | 671.0 | 1.39× faster |
| Array method: reshape | 3 elements | 253.4 | 182.6 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,200.0 | 2,300.0 | 1.39× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 629.5 | 452.3 | 1.39× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,904.8 | 12,079.0 | 1.40× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,736.7 | 11,907.0 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 140.0 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 4,018.6 | 2,792.8 | 1.44× faster |
| float64 | scalar 3 | 138.8 | 95.8 | 1.45× faster |
| float64 | scalar 1,024 | 139.5 | 95.8 | 1.46× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 23,114.5 | 15,598.0 | 1.48× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 20,910.3 | 13,995.2 | 1.49× faster |
| asarray | 3 elements | 150.2 | 100.5 | 1.49× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,224.8 | 4,145.2 | 1.50× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,709.0 | 20,286.0 | 1.51× faster |
| sqrt out | 512 elements | 940.0 | 620.0 | 1.52× faster |
| pow | 3 elements | 626.0 | 412.4 | 1.52× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 31,923.5 | 21,030.5 | 1.52× faster |
| sqrt | 1,024 elements | 1,739.5 | 1,145.7 | 1.52× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 34,342.7 | 22,439.0 | 1.53× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 651.0 | 425.3 | 1.53× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 24,451.1 | 15,959.7 | 1.53× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,530.7 | 10,722.3 | 1.54× faster |
| floor | 1,024 elements | 1,003.0 | 649.5 | 1.54× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 610.5 | 393.8 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,956.2 | 1,889.2 | 1.56× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 46,694.6 | 29,819.3 | 1.57× faster |
| add | 3 elements | 574.2 | 364.7 | 1.57× faster |
| iterable | 3 elements | 211.7 | 134.2 | 1.58× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,805.7 | 1,143.8 | 1.58× faster |
| Array method: ravel | 1,024 elements | 168.9 | 106.7 | 1.58× faster |
| subtract | 3 elements | 475.8 | 298.4 | 1.59× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,909.7 | 10,557.5 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,300.0 | 1.62× faster |
| multiply | 3 elements | 570.9 | 353.4 | 1.62× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 585.5 | 360.5 | 1.62× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 582.7 | 358.7 | 1.62× faster |
| Array method: ravel | 3 elements | 167.6 | 102.7 | 1.63× faster |
| in-place floor divide | 1,024 elements | 2,450.0 | 1,500.0 | 1.63× faster |
| ceil | 1,024 elements | 1,008.3 | 616.9 | 1.63× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 667.5 | 406.0 | 1.64× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,624.5 | 985.8 | 1.65× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 510,168.8 | 307,859.2 | 1.66× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 25,039.2 | 15,074.2 | 1.66× faster |
| trunc | 1,024 elements | 864.3 | 519.5 | 1.66× faster |
| integer maximum | 1,024 elements, int64 | 952.6 | 572.3 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 1,200.1 | 714.3 | 1.68× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 568.5 | 337.5 | 1.68× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 549.5 | 324.2 | 1.69× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,768.8 | 9,285.7 | 1.70× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 49,166.2 | 28,908.8 | 1.70× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 575.3 | 338.2 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,690.0 | 2,160.0 | 1.71× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 522.0 | 304.2 | 1.72× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 829.8 | 483.0 | 1.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,956.6 | 2,289.1 | 1.73× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,196.2 | 691.7 | 1.73× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,403.2 | 3,686.7 | 1.74× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,153.8 | 660.0 | 1.75× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,226.0 | 1,271.3 | 1.75× faster |
| fmax | 1,024 elements | 948.7 | 540.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,974.4 | 4,524.6 | 1.76× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 528.5 | 299.7 | 1.76× faster |
| interp.periodic | 1,024 elements | 52,115.3 | 29,524.3 | 1.77× faster |
| zeros | 1,024 elements | 369.7 | 209.2 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,994.9 | 1,687.6 | 1.77× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 457,558.0 | 257,242.7 | 1.78× faster |
| iterable | 1,024 elements | 243.0 | 135.5 | 1.79× faster |
| size | 3 elements | 436.7 | 243.0 | 1.80× faster |
| integer abs | 1,024 elements, int64 | 1,225.0 | 677.5 | 1.81× faster |
| logical and | 1,024 elements | 2,133.0 | 1,178.2 | 1.81× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 590.7 | 325.5 | 1.81× faster |
| 3D vector addition | pre-existing rows | 521.9 | 287.4 | 1.82× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D vector addition | pre-existing rows | 516.7 | 283.8 | 1.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,071.7 | 1,686.9 | 1.82× faster |
| linalg.norm | 1,024 elements | 2,139.8 | 1,174.2 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 537.3 | 294.5 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 627.0 | 343.2 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,128.5 | 2,255.1 | 1.83× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 24,828.0 | 13,542.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,684.5 | 1,460.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,500.0 | 1.84× faster |
| divide | 1,024 elements | 1,457.8 | 791.4 | 1.84× faster |
| fmin.different | 1,024 elements | 947.7 | 514.2 | 1.84× faster |
| isfinite | 1,024 elements | 1,162.7 | 630.0 | 1.85× faster |
| true divide | 1,024 elements | 1,456.4 | 788.9 | 1.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,460.0 | 790.0 | 1.85× faster |
| size | 1,024 elements | 448.0 | 242.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,921.1 | 2,098.0 | 1.87× faster |
| abs | 1,024 elements | 834.2 | 446.3 | 1.87× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,301.8 | 2,299.8 | 1.87× faster |
| integer true divide | 1,024 elements, int64 | 3,169.4 | 1,689.0 | 1.88× faster |
| absolute | 1,024 elements | 829.8 | 441.9 | 1.88× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 550,087.7 | 292,883.2 | 1.88× faster |
| nvarray | 3 elements | 260.7 | 138.3 | 1.89× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,251.3 | 663.7 | 1.89× faster |
| maximum | 1,024 elements | 1,195.7 | 633.3 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 104,134.7 | 55,131.5 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 588.3 | 311.3 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 849.2 | 448.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,252.7 | 2,239.8 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,923.8 | 2,062.5 | 1.90× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 516,957.0 | 271,668.0 | 1.90× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,861.0 | 976.5 | 1.91× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 602.8 | 315.2 | 1.91× faster |
| zeros | 3 elements | 214.3 | 112.0 | 1.91× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 860.9 | 449.2 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 3,100.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,500.0 | 1.92× faster |
| empty | 3 elements | 257.7 | 133.9 | 1.92× faster |
| log | 3 elements | 673.0 | 349.5 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 523.6 | 271.7 | 1.93× faster |
| arcsinh | 3 elements | 525.7 | 272.3 | 1.93× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 50,975.2 | 26,362.5 | 1.93× faster |
| remainder | 1,024 elements | 16,869.0 | 8,700.9 | 1.94× faster |
| log2 | 3 elements | 598.5 | 307.5 | 1.95× faster |
| mod | 1,024 elements | 20,457.5 | 10,496.0 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 535.9 | 274.9 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 536.4 | 275.1 | 1.95× faster |
| Array method: min | 1,024 elements | 1,043.7 | 534.8 | 1.95× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 661.0 | 338.5 | 1.95× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,645.3 | 5,450.2 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 543.5 | 278.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,144.3 | 3,138.5 | 1.96× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,211.2 | 2,657.5 | 1.96× faster |
| sin out | 8 elements | 510.0 | 260.0 | 1.96× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 882.3 | 449.5 | 1.96× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 734.5 | 374.0 | 1.96× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 4,076.0 | 2,075.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 2,419.0 | 1,230.4 | 1.97× faster |
| square | 3 elements | 588.5 | 299.2 | 1.97× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 563.5 | 286.0 | 1.97× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 650.8 | 330.0 | 1.97× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 740.0 | 375.0 | 1.97× faster |
| Array method: max | 1,024 elements | 1,038.2 | 524.3 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 2,579.6 | 1,302.6 | 1.98× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,661.7 | 1,848.8 | 1.98× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 648.7 | 327.0 | 1.98× faster |
| floor divide | 3 elements | 648.8 | 326.8 | 1.99× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 1,152.8 | 579.5 | 1.99× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 984.7 | 494.5 | 1.99× faster |
| log1p | 3 elements | 470.8 | 235.8 | 2.00× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 24,543.0 | 12,284.2 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 2,462.5 | 1,229.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,225.5 | 3,105.8 | 2.00× faster |
| expm1 | 3 elements | 485.8 | 242.2 | 2.01× faster |
| isinf | 3 elements | 607.0 | 302.2 | 2.01× faster |
| arctan2 | 3 elements | 604.3 | 300.6 | 2.01× faster |
| isscalar | 1,024 elements | 689.3 | 342.5 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,877.3 | 1,921.9 | 2.02× faster |
| arctan | 3 elements | 488.5 | 242.0 | 2.02× faster |
| isscalar | 3 elements | 704.5 | 348.3 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,726.6 | 1,839.5 | 2.03× faster |
| normalize | 1,024 elements | 4,744.6 | 2,340.7 | 2.03× faster |
| sinh | 3 elements | 504.0 | 248.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 3,200.0 | 2.03× faster |
| frombuffer.writable | 1,024 elements | 278.7 | 137.2 | 2.03× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 612.0 | 300.5 | 2.04× faster |
| Arguments: empty like shape | 8 × 3, float64 | 488.0 | 239.0 | 2.04× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 127,214.7 | 62,287.3 | 2.04× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,646.5 | 3,739.5 | 2.04× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,289.3 | 9,425.2 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,042.2 | 1,969.5 | 2.05× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 530.8 | 258.5 | 2.05× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 743.2 | 361.7 | 2.05× faster |
| log10 | 3 elements | 520.3 | 253.0 | 2.06× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 931.0 | 452.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,200.0 | 10,300.0 | 2.06× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 126,472.7 | 61,379.5 | 2.06× faster |
| Column-major output: less | 128 × 256, float64, transposed | 12,455.2 | 6,030.7 | 2.07× faster |
| pow | 1,024 elements | 25,215.0 | 12,172.0 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,777.7 | 857.8 | 2.07× faster |
| nvarray | 1,024 elements | 485.3 | 234.0 | 2.07× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 701.3 | 338.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,650.0 | 10,400.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,200.0 | 11,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,000.0 | 11,000.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,504.3 | 2,153.5 | 2.09× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 658.0 | 314.5 | 2.09× faster |
| frombuffer.writable | 3 elements | 278.0 | 132.8 | 2.09× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 487,748.3 | 232,608.8 | 2.10× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 565.5 | 269.5 | 2.10× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 725.2 | 345.5 | 2.10× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 675.8 | 321.5 | 2.10× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 713.5 | 339.0 | 2.10× faster |
| Output reuse: sin | 8 × 3, float64 | 508.2 | 240.8 | 2.11× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,685.5 | 795.5 | 2.12× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 724.0 | 341.7 | 2.12× faster |
| arcsin | 3 elements | 514.5 | 242.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,024.5 | 953.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,882.8 | 1,825.8 | 2.13× faster |
| subtract | 1,024 elements | 921.0 | 432.7 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,450.0 | 3,500.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,107.0 | 1,927.3 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,600.0 | 10,600.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 3,600.0 | 2.14× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 753.0 | 352.0 | 2.14× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,803.5 | 843.0 | 2.14× faster |
| Column-major output: less | 16 × 8, float64, transposed | 658.3 | 307.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 491.3 | 229.2 | 2.14× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 648.0 | 301.3 | 2.15× faster |
| empty | 1,024 elements | 331.0 | 153.8 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,800.0 | 9,200.0 | 2.15× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,790.0 | 830.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,841.8 | 1,779.7 | 2.16× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 19,526.5 | 9,044.3 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,941.8 | 1,824.6 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 5,600.0 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,064.1 | 1,878.1 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,628.9 | 2,136.7 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 3,500.0 | 2.17× faster |
| minimum | 1,024 elements | 1,161.1 | 534.6 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,974.6 | 2,282.8 | 2.18× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,024.5 | 2,303.9 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 3,000.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,800.0 | 5,400.0 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,084.8 | 952.2 | 2.19× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,675.0 | 764.8 | 2.19× faster |
| integer mod | 3 elements, int64 | 496.1 | 226.4 | 2.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,710.0 | 780.0 | 2.19× faster |
| arctan2 | 1,024 elements | 19,185.0 | 8,743.8 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,973.8 | 1,810.2 | 2.20× faster |
| radians | 3 elements | 423.8 | 193.0 | 2.20× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,356.7 | 3,349.6 | 2.20× faster |
| integer remainder | 3 elements, int64 | 498.2 | 226.7 | 2.20× faster |
| empty like | 3 elements | 437.5 | 199.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,208.6 | 2,364.8 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,050.0 | 3,200.0 | 2.20× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 23,283.0 | 10,554.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| signbit | 1,024 elements | 1,063.5 | 481.5 | 2.21× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 652.3 | 295.2 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,947.3 | 1,782.0 | 2.22× faster |
| cumprod | 1,024 elements | 5,896.4 | 2,659.7 | 2.22× faster |
| matmul | 1,024 elements | 1,448.0 | 652.3 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 783.2 | 352.7 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 574.8 | 258.8 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,550.0 | 5,200.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,700.0 | 13,800.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,137.5 | 1,858.6 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,702.7 | 764.1 | 2.23× faster |
| clip | 64 × 64, int64, broadcast array bounds | 13,332.0 | 5,980.7 | 2.23× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 765.8 | 343.5 | 2.23× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 13,473.2 | 6,039.3 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,968.0 | 881.6 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 32,650.0 | 14,600.0 | 2.24× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 798.3 | 356.2 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,689.5 | 753.1 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.4 | 846.9 | 2.24× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 597.5 | 266.0 | 2.25× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,076.5 | 924.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,406.6 | 1,958.6 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,156.3 | 1,847.3 | 2.25× faster |
| count nonzero | 16,384 values, packed bool | 846.2 | 375.8 | 2.25× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 944.8 | 418.7 | 2.26× faster |
| Output reuse: concatenate | 512 × 3, float64 | 8,070.7 | 3,574.3 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 32,650.0 | 14,450.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,750.0 | 5,200.0 | 2.26× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,088.8 | 4,901.5 | 2.26× faster |
| Output reuse: cos | 8 × 3, float64 | 511.5 | 226.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 23,100.0 | 10,200.0 | 2.26× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 647.0 | 285.3 | 2.27× faster |
| exp | 3 elements | 634.0 | 279.0 | 2.27× faster |
| integer remainder | 1,024 elements, int64 | 9,463.7 | 4,160.3 | 2.27× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 23,574.3 | 10,358.5 | 2.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,620.0 | 1,590.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,142.2 | 1,815.6 | 2.28× faster |
| integer minimum | 1,024 elements, int64 | 940.0 | 412.0 | 2.28× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,780.0 | 780.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,150.0 | 13,200.0 | 2.28× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 652.3 | 285.5 | 2.28× faster |
| Column-major output: add | 16 × 8, float64, transposed | 958.5 | 419.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,935.5 | 2,157.4 | 2.29× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 720.7 | 314.7 | 2.29× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 676.2 | 295.0 | 2.29× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 631.5 | 275.3 | 2.29× faster |
| arccos | 3 elements | 456.3 | 198.9 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,517.2 | 2,403.1 | 2.30× faster |
| integer mod | 1,024 elements, int64 | 9,252.9 | 4,030.2 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| rint | 1,024 elements | 836.0 | 363.5 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,163.7 | 1,809.4 | 2.30× faster |
| Output reuse: amin | 512 × 3, float64 | 18,718.2 | 8,133.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,761.3 | 2,068.7 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 509.9 | 221.4 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,942.6 | 1,711.3 | 2.30× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 674.5 | 292.5 | 2.31× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,000.2 | 433.7 | 2.31× faster |
| where(condition): 2d | 512 × 2 | 7,855.0 | 3,405.0 | 2.31× faster |
| squared length | 16,384 values, packed bool | 925.8 | 401.2 | 2.31× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 836.7 | 362.5 | 2.31× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 69,814.8 | 30,226.5 | 2.31× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 675.0 | 291.8 | 2.31× faster |
| fmin | 1,024 elements | 1,288.2 | 556.8 | 2.31× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 655.5 | 283.2 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,400.0 | 10,100.0 | 2.32× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 920.5 | 397.2 | 2.32× faster |
| frombuffer | 3 elements | 295.5 | 127.2 | 2.32× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,680.0 | 1,153.5 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 725.0 | 310.9 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,396.9 | 1,885.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| where(condition): 1d | 8 elements | 490.0 | 210.0 | 2.33× faster |
| dot | 1,024 elements | 1,171.6 | 502.0 | 2.33× faster |
| ndim | 3 elements | 233.5 | 100.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,289.8 | 1,834.4 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,212.9 | 945.7 | 2.34× faster |
| frombuffer | 1,024 elements | 295.5 | 126.2 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 508.0 | 216.8 | 2.34× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 677.0 | 288.8 | 2.34× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 610.0 | 260.0 | 2.35× faster |
| sqrt out | 8 elements | 470.0 | 200.0 | 2.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,557.4 | 660.9 | 2.36× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 14,863.1 | 6,302.6 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 31,850.0 | 13,500.0 | 2.36× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 667.2 | 282.7 | 2.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 434.5 | 184.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,950.0 | 13,500.0 | 2.37× faster |
| ndim | 1,024 elements | 232.2 | 98.0 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,468.0 | 1,884.8 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,978.1 | 2,098.8 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 503.2 | 212.0 | 2.37× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 717.8 | 301.8 | 2.38× faster |
| cos | 3 elements | 534.2 | 224.6 | 2.38× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 481.3 | 202.3 | 2.38× faster |
| sign | 3 elements | 425.3 | 178.4 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,928.9 | 809.0 | 2.38× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,304.5 | 2,224.5 | 2.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,539.5 | 3,997.1 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| where(condition): 2d | 8 × 2 | 920.0 | 385.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 32,750.0 | 13,700.0 | 2.39× faster |
| integer negative | 1,024 elements, int64 | 775.6 | 324.1 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,868.4 | 2,034.0 | 2.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 477.2 | 199.0 | 2.40× faster |
| Output reuse: sign | 512 × 3, float64 | 1,627.3 | 678.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| floor divide | 1,024 elements | 20,848.0 | 8,642.6 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,516.8 | 1,871.9 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,493.5 | 1,033.3 | 2.41× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,408.2 | 2,655.3 | 2.41× faster |
| Output reuse: add | 512 × 3, float64 | 1,184.7 | 489.7 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.8 | 1,860.2 | 2.42× faster |
| tan | 3 elements | 534.2 | 220.7 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 468.2 | 193.3 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,050.0 | 9,100.0 | 2.42× faster |
| sin | 3 elements | 516.0 | 212.9 | 2.42× faster |
| logical and | 3 elements | 569.6 | 235.0 | 2.42× faster |
| multiply | 1,024 elements | 1,147.7 | 473.3 | 2.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 4,217.5 | 1,739.2 | 2.42× faster |
| Output reuse: square | 512 × 3, float64 | 1,055.0 | 435.0 | 2.43× faster |
| atleast 1d | 1,024 elements | 394.2 | 162.5 | 2.43× faster |
| Array method: flatten | 3 elements | 319.7 | 131.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 755.9 | 310.9 | 2.43× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,188.5 | 488.5 | 2.43× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,180.2 | 484.8 | 2.43× faster |
| Output reuse: greater | 512 × 3, float64 | 1,083.5 | 445.0 | 2.43× faster |
| Array method: astype | 3 elements | 407.7 | 167.4 | 2.44× faster |
| atleast 2d | 3 elements | 722.0 | 295.7 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| isinf | 1,024 elements | 1,174.0 | 479.0 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,551.2 | 1,448.4 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,150.0 | 2,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,800.0 | 9,700.0 | 2.45× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,138.3 | 1,684.4 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,616.7 | 1,065.0 | 2.46× faster |
| Array method: copy | 3 elements | 314.2 | 127.7 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,726.6 | 701.6 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 7,000.4 | 2,844.4 | 2.46× faster |
| Arguments: interp period | 512 elements | 24,615.0 | 10,000.0 | 2.46× faster |
| Output reuse: trunc | 8 × 3, float64 | 424.7 | 172.5 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,160.2 | 2,095.3 | 2.46× faster |
| Output reuse: amax | 512 × 3, float64 | 18,836.0 | 7,623.7 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,480.9 | 599.2 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,900.0 | 2.47× faster |
| Column-major output: square | 16 × 8, float64, transposed | 676.5 | 272.7 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 437.0 | 176.0 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,485.2 | 1,804.3 | 2.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,766.8 | 1,515.2 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,128.1 | 2,061.3 | 2.49× faster |
| Arguments: astype dtype | 8 × 3, float64 | 477.2 | 191.5 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,418.0 | 1,771.9 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,546.9 | 620.3 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,885.9 | 1,959.0 | 2.49× faster |
| Output reuse: square | 8 × 3, float64 | 408.2 | 163.5 | 2.50× faster |
| column stack | 1,024 elements | 5,079.0 | 2,034.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,935.2 | 774.2 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,888.3 | 755.1 | 2.50× faster |
| Array protocol: unpickle | 3 int64 elements | 4,320.1 | 1,727.2 | 2.50× faster |
| floor | 3 elements | 556.9 | 222.4 | 2.50× faster |
| not equal | 1,024 elements | 1,008.6 | 401.8 | 2.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,988.3 | 2,384.4 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,786.7 | 710.9 | 2.51× faster |
| less equal | 1,024 elements | 996.1 | 396.3 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,634.4 | 649.2 | 2.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 686.2 | 272.5 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,562.1 | 620.3 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 5,148.4 | 2,044.1 | 2.52× faster |
| integer greater | 1,024 elements, int64 | 860.1 | 341.1 | 2.52× faster |
| fromiter | 3 elements | 695.0 | 275.5 | 2.52× faster |
| integer less | 1,024 elements, int64 | 889.3 | 352.1 | 2.53× faster |
| Array method: astype | 1,024 elements | 1,150.4 | 455.2 | 2.53× faster |
| isnan | 3 elements | 648.8 | 256.5 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,060.5 | 2,000.0 | 2.53× faster |
| logical not | 1,024 elements | 1,550.5 | 612.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 3,000.0 | 2.53× faster |
| Arguments: stack dtype | 512 × 3, float64 | 6,045.0 | 2,380.0 | 2.54× faster |
| integer less equal | 1,024 elements, int64 | 896.1 | 352.6 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,823.8 | 1,897.7 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,107.5 | 435.5 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,399.6 | 1,729.3 | 2.54× faster |
| transpose | 16 × 64 | 987.8 | 388.0 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,748.8 | 686.7 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,900.0 | 3,100.0 | 2.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,608.5 | 1,808.0 | 2.55× faster |
| bitwise not | 3 elements | 438.7 | 172.1 | 2.55× faster |
| signbit | 3 elements | 635.8 | 249.3 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 25,250.0 | 9,900.0 | 2.55× faster |
| less | 1,024 elements | 1,008.2 | 394.3 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,066.4 | 1,980.1 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,606.6 | 2,580.9 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,300.0 | 8,700.0 | 2.56× faster |
| where(condition): 1d | 512 elements | 2,310.0 | 900.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,691.0 | 658.6 | 2.57× faster |
| round.decimals | 3 elements | 2,791.5 | 1,086.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,298.8 | 893.0 | 2.57× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,320.0 | 900.5 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,010.9 | 1,944.9 | 2.58× faster |
| isfinite | 3 elements | 642.5 | 249.3 | 2.58× faster |
| degrees | 3 elements | 533.3 | 206.7 | 2.58× faster |
| Output reuse: equal | 512 × 3, float64 | 985.0 | 381.7 | 2.58× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,253.8 | 4,360.5 | 2.58× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 760.7 | 294.7 | 2.58× faster |
| Output reuse: add | 1,024 elements, packed float64 | 820.5 | 317.7 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| interp.unordered | 1,024 elements | 42,879.0 | 16,582.5 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,006.0 | 388.8 | 2.59× faster |
| hypot | 3 elements | 590.3 | 228.0 | 2.59× faster |
| integer negative | 3 elements, int64 | 444.6 | 171.6 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 32,400.0 | 12,500.0 | 2.59× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,215.8 | 1,240.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,819.1 | 1,472.3 | 2.59× faster |
| Output reuse: radians | 8 × 3, float64 | 432.7 | 166.8 | 2.59× faster |
| rad2deg | 3 elements | 532.0 | 204.9 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 713.0 | 274.5 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,366.8 | 526.2 | 2.60× faster |
| shape | 1,024 elements | 257.2 | 99.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 2,463.2 | 946.7 | 2.60× faster |
| transpose | 1 × 3 | 463.3 | 178.0 | 2.60× faster |
| around.decimals | 3 elements | 2,808.0 | 1,078.3 | 2.60× faster |
| inner | 1,024 elements | 1,128.5 | 432.8 | 2.61× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 452.5 | 173.5 | 2.61× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 10,715.4 | 4,108.4 | 2.61× faster |
| Output reuse: less | 512 × 3, float64 | 1,048.0 | 401.7 | 2.61× faster |
| argmax | 1,024 elements | 2,031.8 | 777.5 | 2.61× faster |
| integer greater equal | 1,024 elements, int64 | 921.8 | 352.7 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| equal | 1,024 elements | 1,034.2 | 394.8 | 2.62× faster |
| arange | 1,024 elements | 1,150.1 | 438.1 | 2.63× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 24,611.7 | 9,372.2 | 2.63× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 2,279.5 | 868.0 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,744.5 | 1,425.4 | 2.63× faster |
| integer operator.negative | 1,024 elements, int64 | 828.3 | 315.0 | 2.63× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 11,208.8 | 4,261.1 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,301.6 | 1,633.6 | 2.63× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 644.0 | 244.2 | 2.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,469.1 | 557.0 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,150.0 | 435.2 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,000.0 | 8,700.0 | 2.64× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 10,609.8 | 4,009.7 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,499.2 | 566.4 | 2.65× faster |
| result type | 1,024 elements | 286.1 | 108.0 | 2.65× faster |
| greater equal | 1,024 elements | 1,055.9 | 398.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,687.9 | 2,520.7 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.1 | 494.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,350.0 | 8,800.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,587.9 | 1,728.1 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,821.9 | 685.9 | 2.66× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,860.0 | 700.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,850.0 | 2,200.0 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,809.4 | 1,808.6 | 2.66× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,000.0 | 18,424.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 32,200.0 | 12,100.0 | 2.66× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 10,428.4 | 3,916.0 | 2.66× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 25,006.5 | 9,380.3 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,208.2 | 2,328.1 | 2.67× faster |
| invert | 3 elements | 528.6 | 198.1 | 2.67× faster |
| bitwise invert | 3 elements | 437.5 | 163.9 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,337.1 | 1,999.2 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,876.6 | 1,826.6 | 2.67× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,038.3 | 388.7 | 2.67× faster |
| fabs | 3 elements | 574.5 | 215.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,283.6 | 1,973.8 | 2.68× faster |
| bincount | 3 elements | 596.8 | 222.8 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 463.3 | 172.8 | 2.68× faster |
| shape | 3 elements | 258.8 | 96.5 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 799.2 | 297.7 | 2.68× faster |
| isclose | 128 × 128, strided float64, broadcast column | 79,469.0 | 29,588.5 | 2.69× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 10,642.2 | 3,959.5 | 2.69× faster |
| concatenate | 3 elements | 1,065.0 | 396.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,939.5 | 1,464.5 | 2.69× faster |
| Output reuse: logical not | 8 × 3, float64 | 415.2 | 154.3 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 296.9 | 2.69× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 10,557.6 | 3,917.7 | 2.69× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 34,574.7 | 12,829.3 | 2.69× faster |
| deg2rad | 3 elements | 540.2 | 200.2 | 2.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 695.3 | 257.5 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,757.4 | 2,130.9 | 2.70× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 796.0 | 294.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,686.7 | 622.7 | 2.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 12,018.5 | 4,436.8 | 2.71× faster |
| rint | 3 elements | 458.8 | 169.2 | 2.71× faster |
| result type | 3 elements | 285.6 | 105.3 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,163.3 | 1,903.5 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,663.7 | 2,087.9 | 2.71× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,337.5 | 491.4 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,663.3 | 610.9 | 2.72× faster |
| operator.floordiv | 3 elements | 552.9 | 203.0 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,502.7 | 551.6 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,350.0 | 8,200.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.8 | 2,071.9 | 2.73× faster |
| isnan | 1,024 elements | 1,065.7 | 390.8 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,662.9 | 608.2 | 2.73× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 807.5 | 295.2 | 2.74× faster |
| squared length | 128 values, packed bool | 300.5 | 109.8 | 2.74× faster |
| copysign | 3 elements | 501.5 | 183.2 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.8 | 1,771.1 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 539.9 | 196.8 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,120.7 | 408.5 | 2.74× faster |
| maximum | 3 elements | 580.9 | 211.7 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,600.0 | 11,150.0 | 2.74× faster |
| Arguments: bincount weights | 512 elements | 1,400.0 | 510.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,505.9 | 548.4 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,546.1 | 562.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 31,650.0 | 11,500.0 | 2.75× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 995.8 | 361.7 | 2.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,174.5 | 789.5 | 2.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,217.6 | 1,531.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,073.8 | 389.8 | 2.75× faster |
| minimum | 3 elements | 581.6 | 211.1 | 2.76× faster |
| concatenate | 1,024 elements | 1,871.5 | 679.2 | 2.76× faster |
| Array method: flatten | 1,024 elements | 601.1 | 217.7 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,276.2 | 2,634.4 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,894.9 | 685.9 | 2.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,881.0 | 680.5 | 2.76× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D tile | 48 × 64, reps (2, 3) | 14,280.8 | 5,165.3 | 2.76× faster |
| Column-major output: add | 16 × 8, int64, transposed | 888.3 | 321.0 | 2.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,935.2 | 698.4 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,934.0 | 697.7 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,072.0 | 386.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,434.0 | 1,959.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,072.3 | 1,827.7 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,573.4 | 566.4 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 822.7 | 296.1 | 2.78× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,954.0 | 1,422.0 | 2.78× faster |
| power | 1,024 elements | 26,780.5 | 9,623.0 | 2.78× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,090.5 | 391.5 | 2.79× faster |
| logical xor | 3 elements | 542.1 | 194.4 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| allclose | 128 × 128, strided float64, broadcast column | 81,887.0 | 29,318.0 | 2.79× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 483.3 | 172.8 | 2.80× faster |
| Output reuse: sign | 8 × 3, float64 | 419.7 | 150.0 | 2.80× faster |
| integer divmod | 3 elements, int64 | 1,266.4 | 452.3 | 2.80× faster |
| in-place power | 1,024 elements | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: fromiter count | 8 Python integers | 1,017.8 | 363.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,669.1 | 596.1 | 2.80× faster |
| trunc | 3 elements | 480.5 | 171.5 | 2.80× faster |
| isclose | 128 × 128, strided int64, broadcast column | 79,753.5 | 28,453.2 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,614.1 | 575.8 | 2.80× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,382.2 | 2,631.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,061.0 | 378.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 32,050.0 | 11,400.0 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,657.4 | 589.1 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,663.7 | 2,011.7 | 2.82× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 10,871.0 | 3,860.4 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| diagonal | 1 × 3 | 1,007.2 | 356.5 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,048.7 | 371.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,000.0 | 4,950.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| integer absolute | 3 elements, int64 | 448.4 | 158.1 | 2.84× faster |
| Arguments: bincount weights | 8 elements | 672.0 | 236.5 | 2.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 475.5 | 167.0 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,106.2 | 388.5 | 2.85× faster |
| reshape | 3 elements | 1,117.2 | 392.2 | 2.85× faster |
| integer abs | 3 elements, int64 | 438.5 | 153.9 | 2.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 1,140.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,553.9 | 544.5 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| operator.matmul | 1,024 elements | 1,866.0 | 652.3 | 2.86× faster |
| operator.divmod | 3 elements | 1,340.5 | 468.1 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,666.4 | 1,280.1 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,579.7 | 551.2 | 2.87× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 788.5 | 275.0 | 2.87× faster |
| Array method: copy | 1,024 elements | 608.4 | 212.0 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,555.1 | 1,933.2 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,053.0 | 366.3 | 2.87× faster |
| logical xor | 1,024 elements | 2,849.0 | 989.9 | 2.88× faster |
| 3D vector absolute value | pre-existing rows | 440.8 | 152.9 | 2.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,582.0 | 547.7 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,899.6 | 2,039.1 | 2.89× faster |
| empty like | 1,024 elements | 810.2 | 280.0 | 2.89× faster |
| integer equal | 1,024 elements, int64 | 836.1 | 288.8 | 2.90× faster |
| Output reuse: floor | 8 × 3, float64 | 410.8 | 141.8 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| atleast 2d | 1,024 elements | 767.7 | 264.7 | 2.90× faster |
| sqrt | 3 elements | 517.9 | 178.1 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| unravel index | 3 elements | 1,030.7 | 354.3 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,927.7 | 1,691.4 | 2.91× faster |
| Arguments: searchsorted right | 512 elements | 1,370.0 | 470.0 | 2.91× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 28,886.2 | 9,909.7 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,582.0 | 542.2 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,080.9 | 2,082.4 | 2.92× faster |
| array | 3 elements | 504.6 | 172.7 | 2.92× faster |
| squared length | 1,024 elements | 1,369.8 | 468.3 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,544.5 | 527.7 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,630.5 | 556.2 | 2.93× faster |
| add | 1,024 elements | 1,172.7 | 399.6 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,464.8 | 1,859.8 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,634.5 | 555.0 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,507.4 | 511.7 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,350.0 | 10,300.0 | 2.95× faster |
| positive | 3 elements | 513.1 | 174.1 | 2.95× faster |
| true divide | 3 elements | 442.1 | 150.0 | 2.95× faster |
| square | 1,024 elements | 1,158.3 | 392.7 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| integer positive | 3 elements, int64 | 435.7 | 147.6 | 2.95× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 12,047.0 | 4,077.8 | 2.95× faster |
| fmin | 3 elements | 524.5 | 177.5 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,594.9 | 1,893.0 | 2.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 863.7 | 292.2 | 2.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,246.0 | 421.5 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,775.0 | 600.0 | 2.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,634.8 | 552.3 | 2.96× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,454.3 | 491.2 | 2.96× faster |
| negative | 3 elements | 531.4 | 179.4 | 2.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 24,300.0 | 8,200.0 | 2.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,094.5 | 369.0 | 2.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,848.0 | 623.0 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 858.2 | 289.1 | 2.97× faster |
| integer operator.less | 1,024 elements, int64 | 990.2 | 333.3 | 2.97× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 802.5 | 269.5 | 2.98× faster |
| random.rand | 1,024 elements | 7,435.0 | 2,496.0 | 2.98× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,654.8 | 9,941.5 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,637.1 | 548.4 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,306.2 | 437.1 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,571.1 | 1,863.3 | 2.99× faster |
| 2D vector absolute value | pre-existing rows | 452.2 | 151.2 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,685.5 | 563.3 | 2.99× faster |
| absolute | 3 elements | 455.5 | 152.2 | 2.99× faster |
| fmax | 3 elements | 525.3 | 175.5 | 2.99× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.8 | 2,136.7 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.3 | 440.6 | 3.00× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 20,974.0 | 6,998.7 | 3.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 12,630.0 | 4,214.2 | 3.00× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 15,502.3 | 5,170.4 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.4 | 2,100.8 | 3.00× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,199.8 | 400.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| abs | 3 elements | 461.8 | 153.9 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,077.5 | 359.0 | 3.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,111.9 | 370.3 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,659.4 | 552.3 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,537.5 | 511.7 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,885.2 | 1,292.0 | 3.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,124.9 | 373.6 | 3.01× faster |
| Output reuse: sqrt | 8 × 3, float64 | 431.0 | 143.0 | 3.01× faster |
| Output reuse: isnan | 8 × 3, float64 | 418.0 | 138.5 | 3.02× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,364.2 | 1,445.0 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,873.0 | 1,944.5 | 3.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,343.8 | 444.5 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,150.0 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,661.3 | 549.2 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,850.0 | 3.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,143.7 | 377.7 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,582.8 | 1,512.9 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.8 | 544.9 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,907.4 | 1,289.1 | 3.03× faster |
| Output reuse: signbit | 8 × 3, float64 | 408.7 | 134.8 | 3.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,820.0 | 600.0 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,295.3 | 427.0 | 3.03× faster |
| Output reuse: ceil | 8 × 3, float64 | 411.2 | 135.3 | 3.04× faster |
| linspace: dtype=float64 | 512 samples | 7,635.0 | 2,510.0 | 3.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,378.5 | 453.1 | 3.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| integer minimum | 3 elements, int64 | 484.9 | 159.0 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.4 | 433.6 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,264.5 | 414.1 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,580.1 | 517.2 | 3.06× faster |
| divide | 3 elements | 543.2 | 177.7 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,296.1 | 2,059.4 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,332.4 | 435.5 | 3.06× faster |
| Output reuse: invert | 8 × 3, int64 | 414.0 | 135.3 | 3.06× faster |
| integer not equal | 1,024 elements, int64 | 893.1 | 291.7 | 3.06× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,809.8 | 591.0 | 3.06× faster |
| around.decimals | 1,024 elements | 4,258.5 | 1,388.7 | 3.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,350.0 | 440.0 | 3.07× faster |
| nonzero | 3 elements | 689.3 | 224.3 | 3.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,419.9 | 461.7 | 3.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.7 | 341.5 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,391.0 | 452.0 | 3.08× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,135.8 | 368.7 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,771.1 | 573.4 | 3.09× faster |
| integer operator.negative | 3 elements, int64 | 474.0 | 153.1 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,435.2 | 2,077.3 | 3.10× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 135.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.0 | 1,825.8 | 3.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,037.9 | 334.1 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,716.8 | 552.3 | 3.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 995.5 | 320.1 | 3.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.8 | 465.6 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 596.3 | 191.3 | 3.12× faster |
| Output reuse: negative | 8 × 3, float64 | 438.3 | 140.5 | 3.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 7,499.6 | 2,402.3 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,894.5 | 606.3 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,726.2 | 551.2 | 3.13× faster |
| flip | 3 elements | 540.3 | 172.5 | 3.13× faster |
| Output reuse: rint | 8 × 3, float64 | 402.0 | 128.3 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,687.5 | 538.3 | 3.13× faster |
| flip | 1,024 elements | 542.0 | 172.8 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,543.8 | 2,402.0 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,418.7 | 451.2 | 3.14× faster |
| integer maximum | 3 elements, int64 | 483.7 | 153.8 | 3.14× faster |
| integer operator.invert | 3 elements, int64 | 468.9 | 148.4 | 3.16× faster |
| Output reuse: abs | 8 × 3, float64 | 441.8 | 139.7 | 3.16× faster |
| where | 1,024 elements | 2,546.1 | 804.2 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.3 | 443.0 | 3.17× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,739.1 | 548.0 | 3.17× faster |
| round.decimals | 1,024 elements | 4,337.7 | 1,366.8 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,723.8 | 543.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.5 | 418.8 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,815.2 | 570.3 | 3.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.5 | 132.0 | 3.19× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 32,735.8 | 10,273.5 | 3.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,250.0 | 9,800.0 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 818.5 | 256.5 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,372.3 | 429.7 | 3.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,905.1 | 596.1 | 3.20× faster |
| ceil | 3 elements | 551.8 | 172.6 | 3.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,500.0 | 9,845.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,000.0 | 2,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,680.1 | 525.0 | 3.20× faster |
| squeeze | 1 × 3 | 422.5 | 132.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,507.0 | 470.3 | 3.20× faster |
| Output reuse: positive | 8 × 3, float64 | 429.5 | 134.0 | 3.21× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 11,644.2 | 3,631.9 | 3.21× faster |
| frombuffer.offset | 3 elements | 614.0 | 191.5 | 3.21× faster |
| linspace: dtype=int64 | 512 samples | 9,880.0 | 3,080.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,217.7 | 379.2 | 3.21× faster |
| logical or | 3 elements | 595.9 | 185.5 | 3.21× faster |
| diagonal | 32 × 32 | 1,112.5 | 346.0 | 3.22× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 69,073.5 | 21,471.5 | 3.22× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,436.0 | 1,378.8 | 3.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,510.0 | 1,090.0 | 3.22× faster |
| reshape | 1,024 elements | 1,056.3 | 328.0 | 3.22× faster |
| greater | 1,024 elements | 1,060.9 | 329.3 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,218.7 | 378.2 | 3.22× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,380.5 | 428.3 | 3.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,190.0 | 1,610.0 | 3.22× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,476.8 | 1,388.5 | 3.22× faster |
| atleast 1d | 3 elements | 397.7 | 123.3 | 3.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,502.7 | 2,015.2 | 3.23× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.6 | 405.5 | 3.23× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 2,593.3 | 803.5 | 3.23× faster |
| fliplr | 3 elements | 450.5 | 139.5 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,776.6 | 1,787.5 | 3.23× faster |
| count nonzero | 3 elements | 450.3 | 139.3 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,227.7 | 379.7 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,155.0 | 9,940.0 | 3.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.5 | 451.6 | 3.24× faster |
| fliplr | 1,024 elements | 473.0 | 146.0 | 3.24× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 21,992.3 | 6,784.4 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,190.2 | 1,292.6 | 3.24× faster |
| divmod | 1,024 elements | 19,647.0 | 6,056.7 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| integer add | 3 elements, int64 | 472.2 | 145.4 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 720.0 | 3.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,528.9 | 470.3 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,065.0 | 1,250.0 | 3.25× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,522.4 | 3,235.2 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,493.8 | 458.6 | 3.26× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,262.5 | 387.2 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,495.7 | 458.6 | 3.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,478.9 | 453.1 | 3.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,695.5 | 3,273.2 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,493.4 | 457.0 | 3.27× faster |
| integer power | 3 elements, int64 | 460.6 | 140.9 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,339.8 | 409.8 | 3.27× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 32,068.8 | 9,791.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,251.0 | 381.5 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,473.4 | 448.4 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,667.5 | 811.0 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,416.0 | 430.5 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 1,900.0 | 3.29× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,161.7 | 2,783.5 | 3.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 2,400.0 | 3.29× faster |
| operator.divmod | 1,024 elements | 10,950.0 | 3,324.2 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,500.1 | 4,400.0 | 3.30× faster |
| integer equal | 3 elements, int64 | 467.5 | 141.8 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,780.5 | 539.1 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.8 | 415.6 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,950.0 | 1,193.7 | 3.31× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 939.3 | 283.7 | 3.31× faster |
| diag | 3 elements | 1,356.5 | 409.7 | 3.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.8 | 430.5 | 3.31× faster |
| linspace: dtype=bool | 512 samples | 8,695.0 | 2,625.0 | 3.31× faster |
| integer multiply | 3 elements, int64 | 475.3 | 143.4 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,054.7 | 1,523.4 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,489.5 | 448.8 | 3.32× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,634.8 | 1,998.8 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,400.0 | 3.32× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 45,179.0 | 13,601.7 | 3.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,600.2 | 481.5 | 3.32× faster |
| greater equal | 3 elements | 566.2 | 170.3 | 3.32× faster |
| logical or | 1,024 elements | 2,168.9 | 652.1 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,996.9 | 1,201.6 | 3.33× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 742.0 | 223.0 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.2 | 445.3 | 3.34× faster |
| integer less | 3 elements, int64 | 474.8 | 142.2 | 3.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,281.6 | 383.6 | 3.34× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,259.3 | 1,872.7 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,675.8 | 500.8 | 3.35× faster |
| Array method: prod | 3 elements | 763.7 | 228.2 | 3.35× faster |
| bitwise and | 3 elements | 555.3 | 165.8 | 3.35× faster |
| integer divmod | 1,024 elements, int64 | 10,496.0 | 3,132.7 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| argmin | 1,024 elements | 2,036.0 | 607.0 | 3.35× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 12,704.3 | 3,784.2 | 3.36× faster |
| integer subtract | 3 elements, int64 | 474.6 | 141.3 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,800.0 | 5,000.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,050.0 | 1,800.0 | 3.36× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,411.7 | 419.7 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,150.0 | 4,500.0 | 3.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,131.3 | 632.8 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 4,615.0 | 1,370.0 | 3.37× faster |
| bool | scalar 1,024 | 303.2 | 90.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,500.0 | 4,600.0 | 3.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,477.7 | 438.3 | 3.37× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,398.3 | 1,304.3 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 2,400.0 | 3.38× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,550.0 | 4,900.0 | 3.38× faster |
| integer not equal | 3 elements, int64 | 479.3 | 141.8 | 3.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,984.0 | 585.9 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,322.7 | 390.6 | 3.39× faster |
| integer operator.greater | 1,024 elements, int64 | 1,047.7 | 309.3 | 3.39× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.5 | 431.6 | 3.39× faster |
| integer pow | 3 elements, int64 | 476.6 | 140.6 | 3.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,857.0 | 2,317.2 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,730.5 | 510.2 | 3.39× faster |
| linspace: retstep=True | 512 samples | 7,300.0 | 2,150.0 | 3.40× faster |
| bool | scalar 3 | 306.3 | 90.0 | 3.40× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,287.2 | 378.0 | 3.41× faster |
| less | 3 elements | 582.0 | 170.6 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 607.8 | 178.1 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 607.8 | 178.1 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,360.5 | 1,277.7 | 3.41× faster |
| integer add | 1,024 elements, int64 | 1,275.5 | 373.6 | 3.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,526.6 | 446.9 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,550.0 | 4,550.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,943.0 | 568.5 | 3.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,605.1 | 469.5 | 3.42× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,038.3 | 5,552.9 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 610.9 | 178.1 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,160.5 | 337.8 | 3.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,508.6 | 439.1 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 8,015.0 | 2,330.0 | 3.44× faster |
| arange | 3 elements | 617.9 | 179.5 | 3.44× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,845.6 | 3,148.4 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,551.2 | 450.0 | 3.45× faster |
| integer greater equal | 3 elements, int64 | 483.4 | 140.2 | 3.45× faster |
| diag | 32 elements | 1,778.8 | 515.5 | 3.45× faster |
| left shift | 3 elements | 550.9 | 159.6 | 3.45× faster |
| bincount | 1,024 elements | 1,927.5 | 558.0 | 3.45× faster |
| logical not | 3 elements | 521.6 | 151.0 | 3.45× faster |
| bitwise xor | 3 elements | 576.3 | 166.8 | 3.46× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,656.2 | 479.3 | 3.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 3,500.0 | 3.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,605.5 | 464.1 | 3.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,807.0 | 521.5 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,741.0 | 502.3 | 3.47× faster |
| integer subtract | 1,024 elements, int64 | 1,283.3 | 370.2 | 3.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 11,879.9 | 3,426.7 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,800.0 | 3,400.0 | 3.47× faster |
| integer greater | 3 elements, int64 | 479.8 | 138.2 | 3.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,675.0 | 482.0 | 3.48× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 959.2 | 276.0 | 3.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,344.1 | 386.7 | 3.48× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,738.0 | 500.0 | 3.48× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,464.8 | 421.1 | 3.48× faster |
| integer less equal | 3 elements, int64 | 472.0 | 135.6 | 3.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 742.7 | 213.3 | 3.48× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,668.8 | 3,063.5 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,571.1 | 450.8 | 3.49× faster |
| nanmin | 1,024 elements, finite/NaN | 3,776.2 | 1,083.5 | 3.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,200.0 | 3,500.0 | 3.49× faster |
| bitwise or | 3 elements | 585.6 | 168.0 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,487.5 | 426.6 | 3.49× faster |
| random.uniform | 1,024 elements | 9,565.8 | 2,737.0 | 3.49× faster |
| sort | 3 elements, non-monotonic | 1,066.5 | 305.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,050.0 | 2,300.0 | 3.50× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 12,640.0 | 3,609.1 | 3.50× faster |
| integer multiply | 1,024 elements, int64 | 1,300.3 | 371.2 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,560.2 | 445.3 | 3.50× faster |
| equal | 3 elements | 604.0 | 172.1 | 3.51× faster |
| bitwise invert | 1,024 elements | 1,168.4 | 332.7 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,850.0 | 3.51× faster |
| integer operator.absolute | 3 elements, int64 | 474.8 | 135.1 | 3.51× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.1 | 371.1 | 3.52× faster |
| Array method: min | 3 elements | 770.2 | 218.9 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,440.0 | 3,250.0 | 3.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,870.7 | 1,667.6 | 3.52× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,437.2 | 408.2 | 3.52× faster |
| Output reuse: fabs | 8 × 3, float64 | 443.0 | 125.8 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 683.3 | 193.9 | 3.52× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 403.8 | 114.5 | 3.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,596.1 | 452.3 | 3.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,662.5 | 471.1 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,181.0 | 334.5 | 3.53× faster |
| integer operator.not equal | 1,024 elements, int64 | 960.1 | 271.9 | 3.53× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 12,019.4 | 3,400.5 | 3.53× faster |
| greater | 3 elements | 608.0 | 172.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,125.0 | 600.0 | 3.54× faster |
| right shift | 3 elements | 471.1 | 132.9 | 3.54× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,581.0 | 446.0 | 3.54× faster |
| diff | 3 elements | 2,967.5 | 837.0 | 3.55× faster |
| 2D vector unary plus | pre-existing rows | 468.9 | 132.1 | 3.55× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 11,369.2 | 3,202.3 | 3.55× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 13,897.7 | 3,912.5 | 3.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,900.0 | 3,350.0 | 3.55× faster |
| fmin.different | 3 elements | 489.2 | 137.7 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,368.8 | 385.2 | 3.55× faster |
| column stack | 3 elements | 3,188.3 | 896.7 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,725.0 | 4,140.0 | 3.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,614.1 | 453.5 | 3.56× faster |
| less equal | 3 elements | 592.4 | 166.2 | 3.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 2,029.3 | 569.2 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,893.8 | 1,652.5 | 3.57× faster |
| linspace: endpoint=False | 512 samples | 6,135.0 | 1,720.0 | 3.57× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,549.1 | 4,637.8 | 3.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,600.0 | 3,250.0 | 3.57× faster |
| bitwise not | 1,024 elements | 1,169.8 | 327.7 | 3.57× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 111,694.5 | 31,288.0 | 3.57× faster |
| 3D vector unary plus | pre-existing rows | 470.7 | 131.8 | 3.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,632.4 | 457.0 | 3.57× faster |
| invert | 1,024 elements | 1,463.6 | 409.4 | 3.57× faster |
| Output reuse: fmin | 8 × 3, float64 | 765.5 | 214.0 | 3.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,627.3 | 454.7 | 3.58× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,494.3 | 417.2 | 3.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,530.5 | 427.3 | 3.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,598.4 | 446.1 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,050.0 | 4,200.0 | 3.58× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 21,011.5 | 5,849.5 | 3.59× faster |
| count nonzero | 1,024 elements | 1,205.5 | 335.5 | 3.59× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,202.5 | 1,725.0 | 3.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,189.8 | 1,997.7 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 2,500.0 | 3.60× faster |
| integer operator.positive | 3 elements, int64 | 466.4 | 129.5 | 3.60× faster |
| Array method: sum | 1,024 elements | 1,079.9 | 299.7 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,429.9 | 396.3 | 3.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,616.8 | 447.7 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,450.0 | 4,000.0 | 3.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,606.2 | 444.5 | 3.61× faster |
| integer operator.equal | 1,024 elements, int64 | 975.8 | 270.0 | 3.61× faster |
| nanmax | 1,024 elements, finite/NaN | 3,730.5 | 1,030.7 | 3.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,641.0 | 452.7 | 3.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,491.4 | 410.9 | 3.63× faster |
| not equal | 3 elements | 614.6 | 169.1 | 3.63× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,288.8 | 354.5 | 3.64× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,603.0 | 440.8 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,550.0 | 4,000.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,658.2 | 1,554.3 | 3.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,076.5 | 9,908.5 | 3.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 3,031.7 | 832.5 | 3.64× faster |
| integer floor divide | 1,024 elements, int64 | 9,383.2 | 2,574.9 | 3.64× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,446.0 | 1,768.7 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,950.0 | 4,100.0 | 3.65× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 16,205.6 | 4,442.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,250.0 | 5,000.0 | 3.65× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 953.0 | 261.0 | 3.65× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,620.3 | 443.7 | 3.65× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,253.2 | 1,437.5 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,850.0 | 1,600.0 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,294.1 | 1,720.3 | 3.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,636.3 | 446.9 | 3.66× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,735.0 | 1,020.0 | 3.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,766.8 | 1,844.3 | 3.67× faster |
| Array method: max | 3 elements | 791.8 | 215.3 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,508.2 | 409.8 | 3.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,717.2 | 1,281.2 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,750.0 | 4,000.0 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,955.0 | 530.0 | 3.69× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,417.3 | 7,160.0 | 3.69× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,440.0 | 389.8 | 3.69× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 194.8 | 3.70× faster |
| sign | 1,024 elements | 2,042.9 | 552.2 | 3.70× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,387.7 | 3,343.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,460.0 | 2,280.0 | 3.71× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,450.0 | 660.0 | 3.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,630.5 | 439.1 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,513.7 | 1,484.8 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 18,200.0 | 4,900.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,250.0 | 4,100.0 | 3.72× faster |
| Output reuse: round | 512 × 3, float64 | 2,022.7 | 543.8 | 3.72× faster |
| broadcast arrays | 1,024 elements | 1,442.0 | 387.0 | 3.73× faster |
| operator.floordiv | 1,024 elements | 9,529.5 | 2,557.5 | 3.73× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 33,760.2 | 9,046.3 | 3.73× faster |
| random.rand | 3 elements | 741.8 | 198.7 | 3.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,581.0 | 422.8 | 3.74× faster |
| ptp | 1,024 elements | 4,306.0 | 1,150.3 | 3.74× faster |
| vecdot | 1,024 elements | 1,150.0 | 307.2 | 3.74× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,424.5 | 380.5 | 3.74× faster |
| 3D vector negation | pre-existing rows | 488.9 | 130.5 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,289.8 | 343.7 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,379.8 | 367.5 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 2,100.0 | 3.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| broadcast arrays | 3 elements | 1,461.3 | 387.8 | 3.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,500.0 | 4,900.0 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,489.5 | 394.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,250.0 | 4,300.0 | 3.78× faster |
| 2D vector negation | pre-existing rows | 490.9 | 129.8 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,930.1 | 1,303.5 | 3.78× faster |
| rollaxis | 16 × 64 | 792.5 | 209.5 | 3.78× faster |
| Output reuse: invert | 512 × 3, int64 | 1,228.2 | 324.5 | 3.78× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,359.8 | 358.5 | 3.79× faster |
| intp | scalar 1,024 | 338.5 | 89.2 | 3.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 51,250.0 | 13,500.0 | 3.80× faster |
| ix  | 1,024 elements | 2,961.3 | 780.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 499.9 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,250.0 | 4,800.0 | 3.80× faster |
| squared distance | 1,024 elements | 2,836.6 | 746.0 | 3.80× faster |
| mod | 3 elements | 638.1 | 167.6 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.0 | 2,100.0 | 3.81× faster |
| intp | scalar 3 | 341.2 | 89.5 | 3.81× faster |
| eye | 32 × 32 | 2,302.3 | 603.5 | 3.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,249.3 | 851.5 | 3.82× faster |
| int64 | scalar 1,024 | 339.7 | 89.0 | 3.82× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 28,305.8 | 7,411.2 | 3.82× faster |
| rollaxis | 1 × 3 | 800.5 | 209.2 | 3.83× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 578.7 | 151.2 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,796.7 | 2,035.7 | 3.83× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,590.0 | 1,720.0 | 3.83× faster |
| Output reuse: add | 8 × 3, float64 | 705.2 | 184.0 | 3.83× faster |
| in-place right shift | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Array protocol: iter | 1,024 int64 elements | 44,188.0 | 11,494.0 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,351.2 | 351.2 | 3.85× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 19,182.3 | 4,985.2 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,455.0 | 377.6 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,100.0 | 2,100.0 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,214.8 | 1,868.4 | 3.86× faster |
| int64 | scalar 3 | 343.7 | 89.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,400.0 | 4,500.0 | 3.87× faster |
| integer operator.invert | 1,024 elements, int64 | 1,230.1 | 318.1 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,309.0 | 1,630.5 | 3.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,900.0 | 2,300.0 | 3.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,987.2 | 2,063.5 | 3.87× faster |
| cumsum | 1,024 elements | 6,486.5 | 1,675.5 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| determinant | 32 × 32 | 12,743.0 | 3,285.7 | 3.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 19,400.0 | 5,000.0 | 3.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,832.0 | 1,500.8 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,550.0 | 4,000.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,400.0 | 3,700.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,069.1 | 1,815.6 | 3.89× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 664.1 | 170.3 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 2,000.0 | 3.90× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,800.0 | 2,000.0 | 3.90× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 82,643.2 | 21,187.7 | 3.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,277.0 | 583.6 | 3.90× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 676.6 | 173.4 | 3.90× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,341.5 | 343.5 | 3.91× faster |
| array equal | 1,024 elements | 3,227.7 | 826.0 | 3.91× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 26,440.7 | 6,764.2 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,442.3 | 1,647.8 | 3.91× faster |
| integer operator.add | 1,024 elements, int64 | 1,362.7 | 347.8 | 3.92× faster |
| Output reuse: subtract | 8 × 3, float64 | 723.7 | 184.7 | 3.92× faster |
| bitwise or | 1,024 elements | 1,547.2 | 394.8 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,700.0 | 4,250.0 | 3.93× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 85,183.3 | 21,674.0 | 3.93× faster |
| distance | 1,024 elements | 4,022.9 | 1,021.8 | 3.94× faster |
| linalg.det | 32 × 32 | 13,140.5 | 3,335.4 | 3.94× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 19,457.3 | 4,936.8 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,842.6 | 1,228.1 | 3.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| Output reuse: sum | 512 × 3, float64 | 8,742.3 | 2,215.2 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 1,950.0 | 3.95× faster |
| Output reuse: multiply | 8 × 3, float64 | 755.5 | 191.3 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,343.5 | 339.4 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 1,257.5 | 317.3 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,437.5 | 362.1 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,562.1 | 393.0 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,950.0 | 2,000.0 | 3.98× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,300.0 | 4,350.0 | 3.98× faster |
| isneginf | 1,024 elements | 3,451.5 | 864.5 | 3.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 966.2 | 241.9 | 3.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,400.0 | 4,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,800.0 | 3,700.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,600.0 | 400.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 693.7 | 173.4 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,597.3 | 1,648.8 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,905.1 | 725.0 | 4.01× faster |
| array equal | 3 elements | 2,203.8 | 548.8 | 4.02× faster |
| operator.right shift | 3 elements | 515.9 | 128.4 | 4.02× faster |
| Array protocol: contains | 1,024 int64 elements | 2,557.1 | 636.2 | 4.02× faster |
| flatnonzero | 3 elements | 1,700.8 | 423.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,850.0 | 2,200.0 | 4.02× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,654.5 | 15,320.0 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,333.9 | 331.0 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,450.4 | 359.4 | 4.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,550.0 | 4,100.0 | 4.04× faster |
| amin | 1,024 elements | 2,259.0 | 558.9 | 4.04× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,765.0 | 436.2 | 4.05× faster |
| bitwise xor | 1,024 elements | 1,510.8 | 372.6 | 4.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| count nonzero | 128 values, packed bool | 290.8 | 71.7 | 4.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.1 | 374.2 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,440.6 | 354.0 | 4.07× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 88,289.5 | 21,692.5 | 4.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,570.7 | 385.9 | 4.07× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 27,739.7 | 6,812.9 | 4.07× faster |
| Array method: all | 1,024 elements | 2,848.7 | 699.5 | 4.07× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,080.7 | 15,239.0 | 4.07× faster |
| Output reuse: positive | 512 × 3, float64 | 1,049.5 | 257.5 | 4.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 50,950.0 | 12,500.0 | 4.08× faster |
| vstack | 1,024 elements | 4,667.8 | 1,143.3 | 4.08× faster |
| ix  | 3 elements | 3,117.4 | 763.4 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 974.8 | 238.7 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,403.4 | 343.6 | 4.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,567.6 | 383.6 | 4.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,098.4 | 513.3 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,000.0 | 2,200.0 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,580.1 | 385.9 | 4.09× faster |
| Output reuse: equal | 8 × 3, float64 | 714.3 | 174.3 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,400.0 | 4,000.0 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,580.5 | 385.2 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,571.1 | 382.8 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,900.0 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,450.0 | 4,250.0 | 4.11× faster |
| operator.xor | 3 elements | 508.7 | 123.8 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| amax | 1,024 elements | 2,232.3 | 542.9 | 4.11× faster |
| clip | 1,024 elements | 4,008.7 | 974.8 | 4.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 50,600.0 | 12,300.0 | 4.11× faster |
| integer operator.add | 3 elements, int64 | 518.1 | 125.9 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,766.0 | 671.1 | 4.12× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 2,352.3 | 570.7 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 2,417.0 | 585.7 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,450.0 | 3,500.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,013.5 | 486.8 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,558.6 | 376.6 | 4.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,418.4 | 1,308.2 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 1,017.2 | 245.5 | 4.14× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,416.1 | 341.5 | 4.15× faster |
| trace | 32 × 32 | 1,462.3 | 352.5 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,600.0 | 4,000.0 | 4.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,974.0 | 716.5 | 4.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 736.8 | 177.5 | 4.15× faster |
| Output reuse: copysign | 8 × 3, float64 | 766.5 | 184.5 | 4.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 701.8 | 168.5 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,594.5 | 382.0 | 4.17× faster |
| bitwise and | 1,024 elements | 1,550.4 | 371.4 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,555.1 | 372.3 | 4.18× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 392.2 | 93.8 | 4.18× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 944.5 | 225.7 | 4.18× faster |
| diff | 1,024 elements | 3,158.2 | 754.3 | 4.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,550.0 | 370.0 | 4.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 728.3 | 173.8 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,685.5 | 640.6 | 4.19× faster |
| interp.unordered | 3 elements | 1,091.8 | 260.0 | 4.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,436.3 | 1,294.1 | 4.20× faster |
| copy | 3 elements | 645.7 | 153.5 | 4.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,679.0 | 1,586.0 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| positive | 1,024 elements | 1,174.6 | 278.2 | 4.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,330.9 | 315.2 | 4.22× faster |
| eye | 2 × 2 | 2,062.7 | 488.5 | 4.22× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 382.8 | 90.6 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 393.0 | 93.0 | 4.23× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,382.2 | 327.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,900.0 | 2,100.0 | 4.24× faster |
| integer operator.multiply | 3 elements, int64 | 522.7 | 123.3 | 4.24× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 2,500.0 | 4.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 534.8 | 126.0 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,571.8 | 370.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| rad2deg | 1,024 elements | 2,744.3 | 645.0 | 4.25× faster |
| array equiv | 3 elements | 3,082.0 | 724.2 | 4.26× faster |
| operator.xor | 1,024 elements | 1,294.3 | 304.1 | 4.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 2,700.0 | 4.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 540.1 | 126.7 | 4.26× faster |
| copysign | 1,024 elements | 3,155.5 | 740.0 | 4.26× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,325.0 | 2,420.0 | 4.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,652.0 | 1,558.6 | 4.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,050.0 | 480.0 | 4.27× faster |
| integer operator.less | 3 elements, int64 | 530.9 | 124.3 | 4.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,180.0 | 510.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,450.0 | 4.28× faster |
| interp | 3 elements | 1,092.5 | 255.5 | 4.28× faster |
| integer operator.not equal | 3 elements, int64 | 530.7 | 124.1 | 4.28× faster |
| integer operator.less equal | 3 elements, int64 | 530.8 | 124.1 | 4.28× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,496.0 | 349.3 | 4.28× faster |
| integer operator.greater | 3 elements, int64 | 532.8 | 124.4 | 4.28× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 88,174.3 | 20,568.0 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 395.3 | 92.2 | 4.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,060.0 | 480.0 | 4.29× faster |
| Arguments: take clip | 8 × 3, float64 | 1,362.7 | 317.5 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,586.7 | 369.5 | 4.29× faster |
| integer operator.subtract | 3 elements, int64 | 531.4 | 123.7 | 4.30× faster |
| integer operator.equal | 3 elements, int64 | 534.2 | 124.3 | 4.30× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,957.0 | 455.0 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 396.9 | 92.2 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,868.0 | 1,594.5 | 4.31× faster |
| searchsorted | 1,024 elements | 19,151.5 | 4,445.7 | 4.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,592.6 | 1,530.1 | 4.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,450.0 | 1,030.0 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 375.8 | 86.7 | 4.33× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,539.8 | 1,507.8 | 4.34× faster |
| array equiv | 1,024 elements | 4,039.0 | 931.2 | 4.34× faster |
| integer divide | 3 elements, int64 | 1,124.6 | 259.1 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,374.5 | 316.6 | 4.34× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,476.2 | 340.0 | 4.34× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,260.5 | 290.2 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,568.4 | 360.9 | 4.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,400.0 | 4.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,405.0 | 1,010.0 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,604.7 | 367.2 | 4.37× faster |
| Output reuse: minimum | 8 × 3, float64 | 754.2 | 172.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: greater | 8 × 3, float64 | 736.5 | 168.0 | 4.38× faster |
| vstack | 3 elements | 3,609.2 | 823.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| operator.left shift | 3 elements | 533.3 | 121.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,350.0 | 1,670.0 | 4.40× faster |
| integer true divide | 3 elements, int64 | 1,090.4 | 247.6 | 4.40× faster |
| identity | 32 × 32 | 3,112.3 | 706.0 | 4.41× faster |
| Output reuse: less | 8 × 3, float64 | 755.0 | 171.2 | 4.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,892.2 | 1,108.6 | 4.41× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 21,791.4 | 4,937.3 | 4.41× faster |
| degrees | 1,024 elements | 2,869.6 | 649.2 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,400.0 | 1,900.0 | 4.42× faster |
| Array method: any | 3 elements | 1,657.2 | 374.5 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 1,004.0 | 226.8 | 4.43× faster |
| integer operator.greater equal | 3 elements, int64 | 537.4 | 121.3 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.5 | 297.7 | 4.43× faster |
| copy | 1,024 elements | 1,025.5 | 231.3 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,610.9 | 361.7 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,575.4 | 353.5 | 4.46× faster |
| Output reuse: greater equal | 8 × 3, float64 | 747.2 | 167.5 | 4.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 2,600.0 | 4.46× faster |
| remainder | 3 elements | 612.3 | 137.2 | 4.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 1,400.0 | 4.46× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 11,078.7 | 2,479.8 | 4.47× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.8 | 334.4 | 4.48× faster |
| 2D vector subtraction | existing row, tuple as right operand | 1,073.2 | 238.7 | 4.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,663.8 | 370.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 740.0 | 4.50× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 799.9 | 4.50× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 610.0 | 4.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.5 | 285.9 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,266.4 | 280.5 | 4.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,200.0 | 5,800.0 | 4.52× faster |
| 3D vector addition | existing row, tuple as right operand | 1,117.2 | 247.2 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,888.0 | 638.5 | 4.52× faster |
| around | 1,024 elements | 1,717.0 | 379.5 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,150.0 | 1,800.0 | 4.53× faster |
| identity | 2 × 2 | 2,341.5 | 516.8 | 4.53× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 9,374.5 | 2,067.7 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,353.5 | 1,179.7 | 4.54× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,372.1 | 302.0 | 4.54× faster |
| trace | 1 × 3 | 1,441.3 | 317.2 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| integer positive | 1,024 elements, int64 | 1,035.0 | 227.6 | 4.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,375.2 | 301.9 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,200.0 | 1,800.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,800.0 | 2,150.0 | 4.56× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 1,002.5 | 219.5 | 4.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,374.6 | 300.8 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 1,064.8 | 232.9 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,718.4 | 5,622.3 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 25,738.7 | 5,618.8 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| full | 3 elements | 936.2 | 204.0 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,346.5 | 293.0 | 4.60× faster |
| clip | 16 × 16, int64, broadcast array bounds | 4,394.7 | 955.2 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,307.0 | 718.4 | 4.60× faster |
| squared length | 128 values, stepped bool | 358.3 | 77.8 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,518.0 | 1,415.2 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 27,200.0 | 5,900.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,300.0 | 1,800.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,300.0 | 1,800.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,750.0 | 6,000.0 | 4.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,850.0 | 400.0 | 4.62× faster |
| round | 1,024 elements | 2,159.2 | 466.4 | 4.63× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,409.3 | 5,251.7 | 4.65× faster |
| isclose | 1,024 elements | 33,247.5 | 7,150.5 | 4.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,140.0 | 890.0 | 4.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 23,348.4 | 5,016.4 | 4.65× faster |
| cross | 1,024 × 3 | 43,089.0 | 9,255.7 | 4.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 2,101.0 | 450.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,400.0 | 1,800.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 28,000.0 | 6,000.0 | 4.67× faster |
| ravel multi index | 3 elements | 1,291.2 | 276.5 | 4.67× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 73,835.2 | 15,800.5 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 1,086.0 | 232.3 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,391.8 | 297.7 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,650.0 | 5,700.0 | 4.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,727.7 | 369.5 | 4.68× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 21,103.2 | 4,505.8 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,200.0 | 1,750.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,300.0 | 5,600.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,325.4 | 282.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,000.0 | 1,700.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,367.6 | 290.6 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,300.0 | 5,800.0 | 4.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,285.0 | 910.0 | 4.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,672.7 | 355.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| divmod | 3 elements | 1,616.3 | 341.8 | 4.73× faster |
| nonzero | 1,024 elements | 6,035.5 | 1,276.2 | 4.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,980.0 | 630.0 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 27,950.0 | 5,900.0 | 4.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 4,677.0 | 985.7 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,600.0 | 5,600.0 | 4.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,430.0 | 301.0 | 4.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,370.0 | 1,130.0 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,566.8 | 4,955.1 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,378.9 | 289.8 | 4.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,185.5 | 5,287.1 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 1,700.0 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,460.2 | 725.8 | 4.77× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,629.3 | 2,228.5 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 28,400.0 | 5,950.0 | 4.77× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 9,652.0 | 2,019.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D vector addition | existing row, tuple as left operand | 1,100.1 | 229.8 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 28,250.0 | 5,900.0 | 4.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,298.4 | 271.1 | 4.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,100.0 | 1,900.0 | 4.79× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 9,600.0 | 2,000.0 | 4.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,846.2 | 800.7 | 4.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,488.7 | 309.8 | 4.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.7 | 283.6 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 1,600.0 | 4.81× faster |
| isposinf | 1,024 elements | 4,269.8 | 887.2 | 4.81× faster |
| full like | 3 elements | 1,280.8 | 266.0 | 4.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.4 | 268.0 | 4.82× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,419.9 | 5,482.0 | 4.82× faster |
| Arguments: fromiter count | 512 Python integers | 10,565.0 | 2,190.0 | 4.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,260.0 | 1,090.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,408.2 | 291.4 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 1,105.0 | 228.5 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 1,170.8 | 242.0 | 4.84× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 25,070.7 | 5,177.3 | 4.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,221.2 | 664.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,403.1 | 289.1 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,640.0 | 1,160.0 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,407.0 | 289.1 | 4.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,183.6 | 5,168.0 | 4.87× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,840.8 | 2,222.5 | 4.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,850.0 | 5,500.0 | 4.88× faster |
| Column-major output: add | 128 × 256, int64, transposed | 25,004.2 | 5,120.7 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,417.2 | 289.8 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1,156.0 | 235.9 | 4.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 2,400.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 1,089.3 | 221.5 | 4.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 24,411.3 | 4,962.5 | 4.92× faster |
| allclose | 1,024 elements | 37,477.5 | 7,615.2 | 4.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,465.6 | 5,169.1 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,100.0 | 5,500.0 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,513.3 | 5,177.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 24,237.9 | 4,911.3 | 4.94× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 77,611.0 | 15,703.0 | 4.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,542.6 | 1,322.7 | 4.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,730.9 | 956.3 | 4.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,750.0 | 5,400.0 | 4.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 28,000.0 | 5,650.0 | 4.96× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,600.0 | 4.96× faster |
| unique: return index | 512 elements | 18,775.0 | 3,780.0 | 4.97× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,796.5 | 965.2 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 1,159.3 | 232.2 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,448.0 | 289.8 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 800.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| repeat | 3 elements | 1,512.0 | 302.2 | 5.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 2,213.3 | 442.2 | 5.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,126.7 | 424.5 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,478.9 | 294.5 | 5.02× faster |
| fromiter | 1,024 elements | 18,311.8 | 3,633.8 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 24,672.3 | 4,894.1 | 5.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 1,028.2 | 203.8 | 5.05× faster |
| broadcast to | 3 elements | 2,727.2 | 539.8 | 5.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,415.6 | 1,264.8 | 5.07× faster |
| moveaxis | 1 × 3 | 2,723.8 | 536.0 | 5.08× faster |
| integer operator.positive | 1,024 elements, int64 | 1,050.4 | 206.5 | 5.09× faster |
| moveaxis | 16 × 64 | 2,716.3 | 534.0 | 5.09× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,653.2 | 1,701.0 | 5.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,300.0 | 3,400.0 | 5.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,520.0 | 690.0 | 5.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 751.3 | 147.0 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,330.9 | 650.8 | 5.12× faster |
| flatnonzero | 1,024 elements | 5,538.5 | 1,082.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 3,200.0 | 5.12× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,815.0 | 2,110.0 | 5.13× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 77,912.5 | 15,187.8 | 5.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,300.0 | 2,200.0 | 5.14× faster |
| Arguments: index range | 512 × 3, float64 | 36,110.0 | 7,025.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,960.0 | 1,740.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| Output reuse: hypot | 8 × 3, float64 | 817.5 | 158.5 | 5.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 26,022.7 | 5,045.3 | 5.16× faster |
| vecdot | 3 elements | 969.0 | 187.7 | 5.16× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 23,519.2 | 4,552.8 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| matmul | 3 elements | 1,289.9 | 249.5 | 5.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,595.0 | 1,080.0 | 5.18× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 93,819.7 | 18,109.8 | 5.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 800.0 | 5.19× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 25,041.2 | 4,825.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 9,208.5 | 1,767.5 | 5.21× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 8,399.0 | 1,611.3 | 5.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 4,935.0 | 946.3 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 2,100.0 | 5.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 3,014.7 | 575.5 | 5.24× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 93,217.2 | 17,734.2 | 5.26× faster |
| Array method: mean | 1,024 elements | 2,833.3 | 538.0 | 5.27× faster |
| all | 1,024 elements | 4,865.5 | 923.8 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,433.2 | 4,827.0 | 5.27× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,081.0 | 584.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 2,100.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,342.2 | 253.9 | 5.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,800.0 | 3,550.0 | 5.30× faster |
| meshgrid | two 32-element vectors | 14,275.0 | 2,694.7 | 5.30× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 25,953.1 | 4,898.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,950.0 | 1,500.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,250.0 | 800.0 | 5.31× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,800.0 | 5.32× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 1,558.8 | 292.3 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,200.0 | 2,100.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,000.0 | 1,500.0 | 5.33× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 6,234.7 | 1,168.0 | 5.34× faster |
| broadcast shapes | 3 elements | 1,525.2 | 285.3 | 5.35× faster |
| Arguments: unique equal nan | 512 elements | 16,200.0 | 3,030.0 | 5.35× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 23,142.8 | 4,325.9 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,355.5 | 4,916.0 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,910.2 | 356.2 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 3,300.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,635.5 | 4,964.8 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,903.9 | 354.7 | 5.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,673.4 | 1,241.8 | 5.37× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,158.0 | 215.0 | 5.39× faster |
| stack | 1,024 elements | 4,821.6 | 893.6 | 5.40× faster |
| prod | 1,024 elements | 3,682.5 | 682.2 | 5.40× faster |
| full | 1,024 elements | 1,375.2 | 254.5 | 5.40× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 22,264.2 | 4,117.0 | 5.41× faster |
| right shift | 1,024 elements | 2,309.0 | 426.5 | 5.41× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 23,955.7 | 4,424.8 | 5.41× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 21,394.9 | 3,945.3 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 699.9 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,150.0 | 1,500.0 | 5.43× faster |
| broadcast to | 1,024 elements | 2,638.3 | 485.5 | 5.43× faster |
| argmax | 3 elements | 1,632.5 | 300.2 | 5.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 24,911.7 | 4,575.0 | 5.45× faster |
| outer | 1,024 elements | 25,162.2 | 4,621.0 | 5.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,634.8 | 850.0 | 5.45× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 19,100.0 | 3,500.0 | 5.46× faster |
| where | 3 elements | 1,118.0 | 204.4 | 5.47× faster |
| full like | 1,024 elements | 2,232.7 | 407.2 | 5.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 1,123.8 | 204.6 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| Array protocol: repr | 1,024 int64 elements | 37,677.5 | 6,831.8 | 5.52× faster |
| integer operator.true divide | 3 elements, int64 | 1,193.9 | 215.5 | 5.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,881.3 | 2,676.8 | 5.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,400.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,400.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,800.0 | 1,400.0 | 5.57× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 24,672.9 | 4,422.8 | 5.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 11,290.0 | 2,020.0 | 5.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,640.0 | 650.0 | 5.60× faster |
| 2D vector cross product | pre-existing rows | 536.0 | 95.7 | 5.60× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 88,623.5 | 15,821.5 | 5.60× faster |
| random.randint | 1,024 elements | 12,390.5 | 2,210.5 | 5.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 18,500.0 | 3,300.0 | 5.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,744.7 | 489.5 | 5.61× faster |
| hstack | 1,024 elements | 3,621.6 | 645.3 | 5.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 19,100.0 | 3,400.0 | 5.62× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 878.0 | 155.8 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 1,400.0 | 5.64× faster |
| Output reuse: mean | 512 × 3, float64 | 12,093.0 | 2,140.5 | 5.65× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 200,654.7 | 35,486.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| hypot | 1,024 elements | 7,477.0 | 1,318.7 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 11,164.5 | 1,963.5 | 5.69× faster |
| indices | 32 × 32 | 4,247.8 | 746.0 | 5.69× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,329.3 | 3,913.7 | 5.71× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,424.0 | 249.5 | 5.71× faster |
| operator.right shift | 1,024 elements | 2,352.3 | 411.9 | 5.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1,088.7 | 190.6 | 5.71× faster |
| fabs | 1,024 elements | 3,599.7 | 630.2 | 5.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| take | 3 elements | 1,085.2 | 189.7 | 5.72× faster |
| integer operator.matmul | 3 elements, int64 | 1,053.5 | 183.4 | 5.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,375.8 | 757.8 | 5.77× faster |
| searchsorted | 3 elements | 1,411.0 | 243.7 | 5.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 14,330.0 | 2,470.0 | 5.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,636.7 | 797.3 | 5.82× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 165,856.0 | 28,492.5 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| argsort | 3 elements, non-monotonic | 1,305.0 | 223.2 | 5.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,049.6 | 1,203.9 | 5.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,200.0 | 1,400.0 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,053.9 | 1,202.7 | 5.87× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 1,165.6 | 198.5 | 5.87× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 19,457.2 | 3,313.3 | 5.87× faster |
| interp | 1,024 elements | 8,467.0 | 1,441.2 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,691.0 | 797.3 | 5.88× faster |
| sum | 1,024 elements | 2,399.2 | 407.3 | 5.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 88,900.0 | 15,045.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 775.0 | 131.0 | 5.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,827.5 | 3,833.0 | 5.96× faster |
| zeros like: dtype=bool | 8 elements | 1,430.0 | 240.0 | 5.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,326.2 | 1,060.9 | 5.96× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 18,500.0 | 3,100.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 21,600.0 | 3,600.0 | 6.00× faster |
| in-place mod | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,050.0 | 1,000.0 | 6.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,390.0 | 560.0 | 6.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 20,600.0 | 3,400.0 | 6.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 1,400.0 | 6.07× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,915.0 | 1,957.5 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 1,900.0 | 6.11× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,511.0 | 738.2 | 6.11× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 11,239.3 | 1,836.5 | 6.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,830.9 | 298.8 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,050.0 | 1,800.0 | 6.14× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 994.0 | 161.8 | 6.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,492.6 | 893.4 | 6.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,550.0 | 2,040.0 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| array | 1,024 elements | 46,438.0 | 7,530.3 | 6.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,848.8 | 299.2 | 6.18× faster |
| Output reuse: radians | 512 × 3, float64 | 2,951.3 | 477.5 | 6.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,792.6 | 289.8 | 6.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,861.7 | 300.8 | 6.19× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 21,050.0 | 3,400.0 | 6.19× faster |
| zeros like: dtype=bool | 512 elements | 1,550.0 | 250.0 | 6.20× faster |
| operator.left shift | 1,024 elements | 1,839.3 | 296.6 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,857.8 | 459.4 | 6.22× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,209.5 | 674.3 | 6.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,206.5 | 4,196.0 | 6.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,883.6 | 300.8 | 6.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,900.0 | 1,900.0 | 6.26× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 22,000.0 | 3,500.0 | 6.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,300.0 | 3,700.0 | 6.30× faster |
| zeros like: dtype=int | 8 elements | 1,450.0 | 230.0 | 6.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 83,745.0 | 13,215.0 | 6.34× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,891.8 | 456.2 | 6.34× faster |
| take | 1,024 elements | 4,634.7 | 729.8 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,800.0 | 1,700.0 | 6.35× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,451.3 | 1,327.8 | 6.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 75,750.0 | 11,900.0 | 6.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 600.0 | 6.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 20,860.0 | 3,250.0 | 6.42× faster |
| left shift | 1,024 elements | 2,255.7 | 351.4 | 6.42× faster |
| Arguments: sort descending | 512 × 3, float64 | 15,505.0 | 2,410.0 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 1,800.0 | 6.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,000.0 | 6.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,450.0 | 1,000.0 | 6.45× faster |
| expand dims | 3 elements | 1,728.5 | 267.8 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,400.0 | 1,300.0 | 6.46× faster |
| zeros like: dtype=float | 8 elements | 1,455.0 | 225.0 | 6.47× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 925.2 | 142.8 | 6.48× faster |
| around | 3 elements | 1,234.5 | 190.5 | 6.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Array method: sum | 3 elements | 753.3 | 115.4 | 6.53× faster |
| operator.matmul | 3 elements | 1,664.8 | 254.3 | 6.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 77,300.0 | 11,800.0 | 6.55× faster |
| meshgrid | two 3-element vectors | 12,436.5 | 1,896.8 | 6.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,050.0 | 6.57× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 951.3 | 144.7 | 6.57× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,151.8 | 631.2 | 6.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,000.0 | 3,800.0 | 6.58× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 3,100.0 | 6.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,705.0 | 1,170.0 | 6.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,000.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 499.9 | 6.60× faster |
| Array method: mean | 3 elements | 2,340.8 | 352.5 | 6.64× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,400.0 | 3,200.0 | 6.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,722.3 | 1,151.6 | 6.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 550.0 | 6.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 1,056.0 | 156.8 | 6.73× faster |
| zeros like: dtype=int | 512 elements | 1,760.0 | 260.0 | 6.77× faster |
| ravel multi index | 1,024 elements | 6,506.3 | 961.0 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,551.2 | 3,159.8 | 6.82× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,614.7 | 529.0 | 6.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| zeros like: dtype=float | 512 elements | 1,710.0 | 250.0 | 6.84× faster |
| expand dims | 1,024 elements | 3,006.8 | 438.0 | 6.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,080.9 | 884.8 | 6.87× faster |
| broadcast shapes | 1,024 elements | 2,051.0 | 298.0 | 6.88× faster |
| Output reuse: stack | 8 × 3, float64 | 4,213.5 | 612.0 | 6.88× faster |
| deg2rad | 1,024 elements | 2,866.3 | 415.7 | 6.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,450.0 | 500.0 | 6.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,810.5 | 262.0 | 6.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,685.2 | 531.7 | 6.93× faster |
| Output reuse: stack | 512 × 3, float64 | 11,276.8 | 1,622.5 | 6.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 450.0 | 7.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,920.0 | 560.0 | 7.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,829.3 | 260.9 | 7.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,865.0 | 550.0 | 7.03× faster |
| ones | 1,024 elements | 1,788.6 | 253.9 | 7.04× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,560.2 | 221.0 | 7.06× faster |
| ones like | 1,024 elements | 1,757.7 | 248.2 | 7.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,100.0 | 720.0 | 7.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,857.4 | 260.9 | 7.12× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,934.0 | 411.5 | 7.13× faster |
| cos | 1,024 elements | 5,856.6 | 820.9 | 7.13× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 870.3 | 121.9 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 881.2 | 123.4 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 700.0 | 7.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,930.0 | 270.0 | 7.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,297.5 | 1,019.8 | 7.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,015.0 | 700.0 | 7.16× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 875.0 | 121.9 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,050.0 | 700.0 | 7.21× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 879.7 | 121.9 | 7.22× faster |
| Output reuse: amin | 8 × 3, float64 | 2,635.3 | 364.7 | 7.23× faster |
| Arguments: take clip | 512 × 3, float64 | 7,380.0 | 1,020.0 | 7.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 882.0 | 121.9 | 7.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 882.8 | 121.9 | 7.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,915.0 | 540.0 | 7.25× faster |
| stack | 3 elements | 3,615.9 | 498.4 | 7.26× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,485.0 | 1,030.0 | 7.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 43,650.0 | 6,000.0 | 7.27× faster |
| Output reuse: floor divide | 512 × 3, float64 | 25,900.2 | 3,550.7 | 7.29× faster |
| sin | 1,024 elements | 5,649.4 | 771.9 | 7.32× faster |
| Array method: any | 1,024 elements | 2,831.5 | 385.3 | 7.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 7,102.2 | 964.5 | 7.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,670.0 | 770.0 | 7.36× faster |
| Output reuse: prod | 512 × 3, float64 | 7,713.5 | 1,046.5 | 7.37× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,360.0 | 590.0 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,767.8 | 1,044.2 | 7.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 28,300.0 | 3,800.0 | 7.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 550.0 | 7.45× faster |
| ones like | 3 elements | 1,447.0 | 194.0 | 7.46× faster |
| inner | 3 elements | 1,013.2 | 135.5 | 7.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 29,200.0 | 3,900.0 | 7.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 31,450.0 | 4,200.0 | 7.49× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,246.5 | 300.0 | 7.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 550.0 | 7.49× faster |
| argmin | 3 elements | 1,624.5 | 216.3 | 7.51× faster |
| Output reuse: amax | 8 × 3, float64 | 2,707.3 | 359.8 | 7.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,234.0 | 1,094.1 | 7.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,286.3 | 1,095.7 | 7.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,540.0 | 730.0 | 7.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 25,472.5 | 3,349.5 | 7.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,950.0 | 910.0 | 7.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 29,800.0 | 3,900.0 | 7.64× faster |
| Output reuse: std | 512 × 3, float64 | 34,061.0 | 4,448.7 | 7.66× faster |
| indices | 2 × 2 | 2,837.0 | 370.0 | 7.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,771.5 | 360.2 | 7.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,895.0 | 635.0 | 7.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,100.0 | 1,050.0 | 7.71× faster |
| split | 1,024 elements | 11,858.8 | 1,534.0 | 7.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,872.0 | 887.5 | 7.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,713.7 | 1,122.3 | 7.76× faster |
| 3D vector dot product | pre-existing rows | 823.8 | 105.8 | 7.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,586.2 | 965.2 | 7.86× faster |
| zeros like | 1,024 elements | 1,652.1 | 210.1 | 7.86× faster |
| array split | 1,024 elements | 10,618.0 | 1,348.7 | 7.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,663.7 | 465.0 | 7.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 356,410.0 | 45,045.0 | 7.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,460.0 | 690.0 | 7.91× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,239.5 | 283.0 | 7.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,535.8 | 320.0 | 7.92× faster |
| Arguments: std correction | 512 × 3, float64 | 31,480.0 | 3,950.0 | 7.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,935.0 | 7,625.0 | 7.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D vector dot product | pre-existing rows | 820.7 | 102.2 | 8.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 34,850.0 | 4,300.0 | 8.10× faster |
| split | 3 elements | 10,439.5 | 1,285.3 | 8.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,730.0 | 7,965.0 | 8.13× faster |
| array split | 3 elements | 9,333.8 | 1,144.5 | 8.16× faster |
| round | 3 elements | 1,503.3 | 184.3 | 8.16× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,561.5 | 679.0 | 8.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,660.0 | 690.0 | 8.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 64,905.0 | 7,910.0 | 8.21× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 18,262.0 | 2,216.7 | 8.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,648.4 | 1,048.4 | 8.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,280.0 | 640.0 | 8.25× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 17,651.5 | 2,137.5 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,546.5 | 1,996.1 | 8.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 400.0 | 8.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,010.0 | 240.0 | 8.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 67,350.0 | 8,030.0 | 8.39× faster |
| Arguments: interp period | 8 elements | 13,208.0 | 1,565.5 | 8.44× faster |
| Output reuse: round | 8 × 3, float64 | 1,378.5 | 163.2 | 8.45× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,305.7 | 3,347.7 | 8.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 32,300.0 | 3,800.0 | 8.50× faster |
| cumsum | 3 elements | 2,480.0 | 290.8 | 8.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,543.8 | 1,934.8 | 8.55× faster |
| radians | 1,024 elements | 2,863.3 | 334.7 | 8.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 68,550.0 | 8,000.0 | 8.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 500.0 | 8.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 500.0 | 8.60× faster |
| ones | 3 elements | 1,385.7 | 158.8 | 8.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,125.0 | 7,675.0 | 8.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,160.8 | 6,520.3 | 8.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 35,050.0 | 3,950.0 | 8.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 450.0 | 8.89× faster |
| random.uniform | 3 elements | 2,182.3 | 245.5 | 8.89× faster |
| linspace: dtype=int64 | 8 samples | 7,660.0 | 860.0 | 8.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,982.3 | 222.5 | 8.91× faster |
| repeat | 1,024 elements | 9,665.0 | 1,084.5 | 8.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,160.0 | 690.0 | 8.93× faster |
| prod | 3 elements | 2,031.5 | 227.0 | 8.95× faster |
| Output reuse: var | 512 × 3, float64 | 33,017.7 | 3,686.5 | 8.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 500.0 | 9.00× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 3,634.8 | 403.3 | 9.01× faster |
| Arguments: std ddof | 512 × 3, float64 | 34,300.0 | 3,800.0 | 9.03× faster |
| Output reuse: sum | 8 × 3, float64 | 2,486.5 | 275.2 | 9.04× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 68,430.0 | 7,550.0 | 9.06× faster |
| Output reuse: prod | 8 × 3, float64 | 2,326.0 | 255.7 | 9.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 44,170.0 | 4,855.0 | 9.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 900.0 | 9.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 350.0 | 9.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| mean | 1,024 elements | 4,578.3 | 497.5 | 9.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,758.8 | 407.5 | 9.22× faster |
| clip | 3 elements | 3,070.7 | 332.9 | 9.22× faster |
| unique: return index | 8 elements | 6,275.0 | 680.0 | 9.23× faster |
| 2D vector squared length | pre-existing rows | 854.7 | 92.5 | 9.24× faster |
| unique: return index, return counts, return inverse | 512 elements | 38,380.0 | 4,150.0 | 9.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| isneginf | 3 elements | 2,253.7 | 243.2 | 9.27× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,892.3 | 204.2 | 9.27× faster |
| dot | 3 elements | 1,004.0 | 108.3 | 9.27× faster |
| outer | 3 elements | 3,557.8 | 383.0 | 9.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,256.0 | 135.0 | 9.30× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 3,560.5 | 382.5 | 9.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 35,200.0 | 3,760.0 | 9.36× faster |
| Arguments: var correction | 512 × 3, float64 | 32,400.0 | 3,455.0 | 9.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 500.0 | 9.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 850.0 | 9.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 350.0 | 9.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| ptp | 3 elements | 3,686.0 | 390.0 | 9.45× faster |
| argwhere | 1,024 elements | 11,339.5 | 1,194.7 | 9.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 840.5 | 88.0 | 9.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,416.0 | 252.0 | 9.59× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 841.8 | 87.7 | 9.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,012.3 | 209.2 | 9.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 800.0 | 9.62× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,312.5 | 446.5 | 9.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,700.0 | 900.0 | 9.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,700.0 | 900.0 | 9.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| unique: axis=0, return counts | 512 × 2 | 251,310.0 | 25,980.0 | 9.67× faster |
| zeros like | 3 elements | 1,298.6 | 134.0 | 9.69× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,545.0 | 670.0 | 9.77× faster |
| diagflat | 32 elements | 7,273.0 | 742.0 | 9.80× faster |
| tile | 1,024 elements | 5,192.0 | 529.2 | 9.81× faster |
| linspace | 1,024 elements | 9,848.5 | 999.4 | 9.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,900.0 | 900.0 | 9.89× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,494.8 | 252.0 | 9.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,380.0 | 240.0 | 9.92× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 3,758.2 | 378.5 | 9.93× faster |
| var | 1,024 elements | 12,286.3 | 1,231.2 | 9.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,000.0 | 900.0 | 10.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,394.9 | 339.1 | 10.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,408.2 | 339.8 | 10.03× faster |
| interp.periodic | 3 elements | 11,558.2 | 1,150.3 | 10.05× faster |
| cumprod | 3 elements | 1,643.5 | 163.3 | 10.06× faster |
| Arguments: var ddof | 512 × 3, float64 | 34,310.0 | 3,400.0 | 10.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,300.0 | 2,900.0 | 10.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,100.0 | 900.0 | 10.11× faster |
| squared length | 16,384 values, stepped bool | 7,674.5 | 759.0 | 10.11× faster |
| tan | 1,024 elements | 8,768.7 | 866.8 | 10.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,056.0 | 202.5 | 10.15× faster |
| any | 3 elements | 3,625.3 | 355.7 | 10.19× faster |
| std | 1,024 elements | 13,001.8 | 1,274.5 | 10.20× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 3,267.5 | 320.0 | 10.21× faster |
| Output reuse: take | 512 × 3, float64 | 6,787.5 | 664.2 | 10.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,200.0 | 800.0 | 10.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 34,115.0 | 3,320.0 | 10.28× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,584.5 | 251.5 | 10.28× faster |
| linspace: dtype=float64 | 8 samples | 6,790.0 | 660.0 | 10.29× faster |
| Output reuse: clip | 8 × 3, float64 | 2,465.0 | 239.0 | 10.31× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,635.0 | 640.0 | 10.37× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,785.0 | 460.0 | 10.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,300.0 | 2,800.0 | 10.46× faster |
| hstack | 3 elements | 2,455.1 | 232.5 | 10.56× faster |
| amin | 3 elements | 1,859.5 | 174.6 | 10.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,195.0 | 580.0 | 10.68× faster |
| unique: axis=0, return index | 512 × 2 | 277,910.0 | 25,940.0 | 10.71× faster |
| arccos | 1,024 elements | 7,375.5 | 687.4 | 10.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,650.0 | 800.0 | 10.81× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,660.0 | 430.0 | 10.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,018.0 | 185.2 | 10.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,327.5 | 488.7 | 10.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,400.0 | 400.0 | 11.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,189.1 | 1,820.3 | 11.09× faster |
| Arguments: unique options | 512 elements | 39,820.0 | 3,570.0 | 11.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,350.0 | 300.0 | 11.17× faster |
| Output reuse: all | 8 × 3, float64 | 2,708.0 | 242.5 | 11.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 500.0 | 11.20× faster |
| amax | 3 elements | 1,884.2 | 168.0 | 11.22× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,445.0 | 660.0 | 11.28× faster |
| linspace: dtype=bool | 8 samples | 7,155.0 | 630.0 | 11.36× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 63,100.0 | 5,550.0 | 11.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,270.7 | 1,772.3 | 11.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 64,700.0 | 5,650.0 | 11.45× faster |
| Output reuse: any | 8 × 3, float64 | 2,677.8 | 233.8 | 11.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,439.2 | 300.0 | 11.46× faster |
| nansum | 1,024 elements, finite/NaN | 12,982.5 | 1,131.3 | 11.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 19,876.2 | 1,726.6 | 11.51× faster |
| Output reuse: all | 512 × 3, float64 | 11,596.5 | 1,004.7 | 11.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 87,605.0 | 7,580.0 | 11.56× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,828.3 | 243.5 | 11.62× faster |
| sum | 3 elements | 1,876.8 | 161.1 | 11.65× faster |
| squared length | 3 elements | 1,113.1 | 95.2 | 11.69× faster |
| linspace: endpoint=False | 8 samples | 5,390.0 | 460.0 | 11.72× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,050.0 | 260.0 | 11.73× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,973.2 | 252.2 | 11.79× faster |
| 2D tile | 2 × 3, reps (2, 2) | 4,445.0 | 376.5 | 11.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,600.0 | 1,400.0 | 11.86× faster |
| 3D vector squared length | pre-existing rows | 901.8 | 75.7 | 11.91× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 316,350.0 | 26,480.0 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,550.0 | 1,300.0 | 11.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| diagflat | 3 elements | 7,077.5 | 588.5 | 12.03× faster |
| Output reuse: take | 8 × 3, float64 | 2,862.2 | 237.2 | 12.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,900.0 | 1,400.0 | 12.07× faster |
| 3D vector length (norm) | pre-existing rows | 1,474.2 | 121.9 | 12.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,271.1 | 270.3 | 12.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 20,373.4 | 1,682.4 | 12.11× faster |
| isposinf | 3 elements | 2,915.0 | 239.8 | 12.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,000.0 | 1,300.0 | 12.31× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 6,335.3 | 512.7 | 12.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,873.0 | 151.2 | 12.39× faster |
| 2D vector length (norm) | pre-existing rows | 1,478.6 | 119.1 | 12.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,150.0 | 1,300.0 | 12.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,768.4 | 299.2 | 12.59× faster |
| linspace: retstep=True | 8 samples | 6,050.0 | 480.0 | 12.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,634.8 | 364.8 | 12.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 26,700.0 | 2,100.0 | 12.71× faster |
| 2D vector squared distance | pre-existing rows | 1,416.1 | 111.3 | 12.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,651.6 | 364.1 | 12.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 31,350.0 | 2,400.0 | 13.06× faster |
| 3D vector squared distance | pre-existing rows | 1,472.3 | 112.5 | 13.09× faster |
| unravel index | 1,024 elements | 15,823.5 | 1,208.8 | 13.09× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 4,363.5 | 331.0 | 13.18× faster |
| unique with inverse indices | 512 elements, float64, reversed | 34,850.0 | 2,600.0 | 13.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,500.0 | 1,300.0 | 13.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,555.0 | 1,510.0 | 13.61× faster |
| random.seed | seed value | 1,493.8 | 109.0 | 13.70× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 25,655.0 | 1,870.0 | 13.72× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 24,440.0 | 1,780.0 | 13.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,525.0 | 620.0 | 13.75× faster |
| sum | 128 values, packed bool | 2,644.5 | 192.2 | 13.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,000.0 | 1,300.0 | 13.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,205.1 | 1,022.7 | 13.89× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 2,000.0 | 13.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 24,615.0 | 1,770.0 | 13.91× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 5,971.0 | 427.5 | 13.97× faster |
| Array method: all | 3 elements | 1,576.8 | 112.8 | 13.98× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,410.0 | 240.0 | 14.21× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,185.0 | 2,608.2 | 14.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,499.0 | 174.2 | 14.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,400.0 | 1,200.0 | 14.50× faster |
| tile | 3 elements | 4,081.5 | 280.8 | 14.54× faster |
| mean | 3 elements | 4,000.2 | 273.5 | 14.63× faster |
| 3D vector distance | pre-existing rows | 2,297.9 | 156.6 | 14.67× faster |
| any | 1,024 elements | 5,183.8 | 350.2 | 14.80× faster |
| 2D vector distance | pre-existing rows | 2,281.9 | 153.8 | 14.84× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,163.0 | 278.0 | 14.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 500.0 | 15.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 67,720.0 | 4,505.0 | 15.03× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 67,920.0 | 4,500.0 | 15.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,516.2 | 298.5 | 15.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 68,710.0 | 4,530.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,200.0 | 1,000.0 | 15.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 13,856.5 | 909.0 | 15.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,960.8 | 128.5 | 15.26× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 204,070.3 | 13,353.3 | 15.28× faster |
| linspace: array endpoints, axis=1 | 512 samples | 31,505.0 | 2,060.0 | 15.29× faster |
| 2D vector normalization | pre-existing rows | 2,436.1 | 158.9 | 15.33× faster |
| 3D vector normalization | pre-existing rows | 2,460.0 | 160.2 | 15.36× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,314.7 | 280.5 | 15.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 500.0 | 15.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 15,051.2 | 971.5 | 15.49× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,320.2 | 272.2 | 15.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,950.0 | 1,000.0 | 15.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 450.0 | 16.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,000.0 | 500.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,100.0 | 1,000.0 | 16.10× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 772,382.0 | 47,834.2 | 16.15× faster |
| linalg.norm | 3 elements | 1,924.1 | 119.0 | 16.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,350.0 | 700.0 | 16.21× faster |
| random.randint | 3 elements | 5,086.5 | 312.5 | 16.28× faster |
| distance | 3 elements | 2,960.7 | 181.1 | 16.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 73,255.0 | 4,470.0 | 16.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,105.0 | 250.0 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,250.0 | 900.0 | 16.94× faster |
| roll | 1,024 elements | 11,712.2 | 690.5 | 16.96× faster |
| linalg.det | 3 × 3 | 3,569.6 | 209.4 | 17.05× faster |
| squared distance | 3 elements | 1,913.8 | 111.6 | 17.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,150.0 | 1,000.0 | 17.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,400.0 | 950.0 | 17.26× faster |
| argwhere | 3 elements | 3,453.1 | 199.4 | 17.32× faster |
| determinant | 3 × 3 | 3,564.5 | 205.7 | 17.33× faster |
| all | 3 elements | 3,136.5 | 177.8 | 17.64× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,365.8 | 358.2 | 17.77× faster |
| Output reuse: any | 512 × 3, float64 | 10,630.2 | 596.0 | 17.84× faster |
| in-place mod | 1,024 elements | 10,750.0 | 600.0 | 17.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,873.4 | 265.6 | 18.35× faster |
| Output reuse: mean | 8 × 3, float64 | 5,127.7 | 276.2 | 18.57× faster |
| nanmax | 3 elements, finite/NaN | 3,206.2 | 172.3 | 18.61× faster |
| unique: return counts | 8 elements | 11,660.0 | 620.0 | 18.81× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,586.8 | 242.3 | 18.93× faster |
| roll | 3 elements | 8,278.0 | 435.0 | 19.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,150.0 | 900.0 | 19.06× faster |
| nanmin | 3 elements, finite/NaN | 3,199.0 | 166.2 | 19.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,350.0 | 900.0 | 19.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,754.2 | 866.7 | 19.33× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,597.7 | 341.0 | 19.35× faster |
| unique | 1,024 elements | 16,636.0 | 859.2 | 19.36× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 80,535.0 | 4,130.0 | 19.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 83,340.0 | 4,240.0 | 19.66× faster |
| Output reuse: var | 8 × 3, float64 | 12,194.8 | 606.0 | 20.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,200.0 | 700.0 | 20.29× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 38,885.0 | 1,909.0 | 20.37× faster |
| normalize | 3 elements | 3,229.1 | 158.2 | 20.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,427.0 | 265.6 | 20.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,433.6 | 264.8 | 20.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,400.0 | 700.0 | 20.57× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,700.0 | 700.0 | 21.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,965.0 | 880.0 | 21.55× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 89,315.0 | 4,135.0 | 21.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,000.0 | 600.0 | 21.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,210.0 | 2,820.0 | 21.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 63,405.0 | 2,910.0 | 21.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 92,130.0 | 4,225.0 | 21.81× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,715.7 | 305.5 | 21.98× faster |
| sum method: out | 512 × 4 × 3, float64 | 114,730.0 | 5,130.0 | 22.36× faster |
| allclose | 16 × 16, strided float64, broadcast column | 25,899.5 | 1,151.5 | 22.49× faster |
| Output reuse: std | 8 × 3, float64 | 13,242.2 | 587.0 | 22.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,370.0 | 990.0 | 22.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,900.0 | 650.0 | 22.92× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,300.0 | 700.0 | 23.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 64,620.0 | 2,750.0 | 23.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,565.5 | 279.2 | 23.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,550.0 | 700.0 | 23.64× faster |
| Array protocol: contains | 3 int64 elements | 1,869.1 | 77.1 | 24.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,343.5 | 535.0 | 24.94× faster |
| linspace | 3 elements | 7,758.8 | 310.6 | 24.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,000.0 | 600.0 | 25.00× faster |
| isclose | 16 × 16, strided float64, broadcast column | 23,676.5 | 926.5 | 25.55× faster |
| Arguments: unique equal nan | 8 elements | 11,437.0 | 441.5 | 25.90× faster |
| Arguments: std correction | 8 × 3, float64 | 13,310.0 | 513.5 | 25.92× faster |
| unique: return counts | 512 elements | 16,005.0 | 580.0 | 27.59× faster |
| Arguments: unique options | 8 elements | 22,230.8 | 797.8 | 27.87× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,417.3 | 194.0 | 27.92× faster |
| Arguments: var correction | 8 × 3, float64 | 12,969.2 | 452.0 | 28.69× faster |
| nansum | 3 elements, finite/NaN | 6,581.0 | 225.5 | 29.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,731.7 | 456.0 | 30.11× faster |
| isclose | 16 × 16, strided int64, broadcast column | 24,627.3 | 804.5 | 30.61× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,989.5 | 405.7 | 32.02× faster |
| sum | 16,384 values, packed bool | 16,152.0 | 483.8 | 33.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,569.7 | 401.0 | 33.84× faster |
| unique | 3 elements | 9,700.0 | 275.1 | 35.26× faster |
| isclose | 3 elements | 24,739.0 | 589.5 | 41.97× faster |
| std | 3 elements | 10,851.7 | 232.5 | 46.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 50,263.8 | 988.5 | 50.85× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 133,325.8 | 2,455.0 | 54.31× faster |
| unique: axis=0, return index | 8 × 2 | 40,965.0 | 750.0 | 54.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 60,470.0 | 1,040.0 | 58.14× faster |
| var | 3 elements | 10,227.3 | 169.7 | 60.27× faster |
| unique: axis=0, return counts | 8 × 2 | 47,225.0 | 730.0 | 64.69× faster |
| allclose | 3 elements | 28,335.3 | 408.8 | 69.31× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 34,607.0 | 297.5 | 116.33× faster |
| 3D vector cross product | pre-existing rows | 20,109.0 | 150.6 | 133.53× faster |
| cross | 3 elements | 27,122.5 | 143.1 | 189.54× faster |
| Array protocol: repr | 3 int64 elements | 25,190.5 | 114.7 | 219.62× faster |
| coplanar | 4 points | 23,603.8 | 74.7 | 315.98× faster |
| coplanar | 1,024 points | 1,489,272.5 | 2,213.5 | 672.81× faster |
| get vector math | Python setting | — | 72.9 | — |
| set vector math | Python setting | — | 68.2 | — |
| vector math | Python setting | — | 1,453.5 | — |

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
