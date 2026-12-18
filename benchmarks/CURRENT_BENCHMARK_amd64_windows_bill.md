# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-18 08:20 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2277/2291**
Output reuse at or above 2.0× NumPy: **210/272**
Median nvarray vs NumPy: **3.66× faster** · Average nvarray vs NumPy: **5.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 8,572.0 | 15,323.7 | 1.79× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,260.5 | 27,572.0 | 1.70× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,184.5 | 197,305.3 | 1.64× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,505.0 | 49,212.5 | 1.56× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 10,385.2 | 15,297.0 | 1.47× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 11,907.0 | 15,338.0 | 1.29× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,572.3 | 38,030.2 | 1.20× slower |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,895.0 | 3,146.5 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 87.7 | 90.2 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 89.3 | 91.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 89.0 | 91.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 91.5 | 93.5 | 1.02× slower |
| Array method: transpose **NumPy wins** | 3 elements | 266.2 | 268.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.8 | 51.2 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 52.6 | 52.1 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 247.4 | 241.5 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,927.5 | 19,451.2 | 1.02× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,794.8 | 23,085.0 | 1.03× faster |
| isclose | 128 × 128, strided int64, broadcast column | 75,051.8 | 72,543.2 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,383.7 | 8,062.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,465.5 | 9,036.5 | 1.05× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,945.5 | 15,222.5 | 1.05× faster |
| Array method: tobytes | 3 elements | 103.8 | 98.7 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 11,003.3 | 10,396.0 | 1.06× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,675.5 | 7,192.0 | 1.07× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 27,400.7 | 25,621.5 | 1.07× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,263.5 | 25,480.0 | 1.07× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,067.8 | 7,521.0 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,521.5 | 7,902.0 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 13,306.0 | 12,327.8 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,683.5 | 11,724.0 | 1.08× faster |
| arcsinh | 1,024 elements | 18,739.7 | 17,217.0 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,554.4 | 38,982.0 | 1.09× faster |
| log2 | 1,024 elements | 9,229.2 | 8,443.5 | 1.09× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,872.7 | 8,985.5 | 1.10× faster |
| expm1 | 1,024 elements | 6,470.5 | 5,849.5 | 1.11× faster |
| sin out | 512 elements | 2,870.0 | 2,590.0 | 1.11× faster |
| Array method: tolist | 3 elements | 135.9 | 122.6 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,502.5 | 80,399.5 | 1.11× faster |
| sinh | 1,024 elements | 8,863.0 | 7,941.0 | 1.12× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,661.5 | 8,621.3 | 1.12× faster |
| log10 | 1,024 elements | 6,105.3 | 5,446.0 | 1.12× faster |
| log1p | 1,024 elements | 8,004.0 | 7,111.5 | 1.13× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,342.5 | 15,316.8 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,133.0 | 15,100.0 | 1.13× faster |
| arcsin | 1,024 elements | 6,792.0 | 5,981.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,273.5 | 67,018.0 | 1.14× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,744.3 | 5,925.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log | 1,024 elements | 5,978.2 | 5,154.5 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 333.0 | 284.4 | 1.17× faster |
| negative | 1,024 elements | 678.9 | 579.6 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.3 | 118.0 | 1.17× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,622.5 | 18,163.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 142.5 | 118.5 | 1.20× faster |
| Array method: reshape | 1,024 elements | 214.1 | 177.2 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 174.5 | 1.21× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 60,219.8 | 49,578.3 | 1.21× faster |
| arctan | 1,024 elements | 6,084.8 | 4,992.0 | 1.22× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,390.2 | 57,652.5 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,696.1 | 2,204.3 | 1.22× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 32,072.0 | 26,070.6 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,849.4 | 3,126.7 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,661.2 | 45,965.0 | 1.23× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,038.5 | 97,355.5 | 1.23× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,944.7 | 3,995.5 | 1.24× faster |
| exp | 1,024 elements | 6,094.0 | 4,860.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,685.0 | 10,840.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,722.0 | 10,848.8 | 1.26× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 276.0 | 214.3 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 144.0 | 110.0 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,624.7 | 1,240.3 | 1.31× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,607.5 | 11,118.7 | 1.31× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 780.5 | 590.5 | 1.32× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 770.8 | 582.5 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.0 | 129.7 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,249.8 | 3,945.2 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| fmin | 1,024 elements | 955.8 | 715.5 | 1.34× faster |
| float64 | scalar 3 | 134.0 | 100.0 | 1.34× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,146.8 | 10,552.0 | 1.34× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 28,010.0 | 20,827.5 | 1.34× faster |
| float64 | scalar 1,024 | 136.0 | 100.3 | 1.36× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 120,258.0 | 88,569.5 | 1.36× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 813.8 | 598.0 | 1.36× faster |
| Array method: reshape | 3 elements | 214.1 | 157.2 | 1.36× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,768.8 | 11,577.0 | 1.36× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 805.0 | 589.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 120,399.3 | 87,871.7 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| power | 3 elements | 473.5 | 340.5 | 1.39× faster |
| pow | 3 elements | 474.7 | 339.3 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 999.9 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,167.5 | 11,283.2 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,303.4 | 2,286.0 | 1.45× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 31,040.8 | 21,289.1 | 1.46× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 31,242.1 | 21,156.4 | 1.48× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 60,204.8 | 40,627.8 | 1.48× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 28,168.3 | 18,965.7 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,972.1 | 13,886.8 | 1.51× faster |
| add | 3 elements | 420.0 | 277.7 | 1.51× faster |
| sqrt | 1,024 elements | 1,151.7 | 758.7 | 1.52× faster |
| floor | 1,024 elements | 711.8 | 467.5 | 1.52× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 571.5 | 373.8 | 1.53× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,177.5 | 766.3 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 798.6 | 517.3 | 1.54× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,969.3 | 14,156.8 | 1.55× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,325.7 | 17,558.7 | 1.56× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,995.0 | 1,920.0 | 1.56× faster |
| ceil | 1,024 elements | 729.3 | 465.8 | 1.57× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 511.0 | 325.8 | 1.57× faster |
| subtract | 3 elements | 420.6 | 267.9 | 1.57× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,245.3 | 3,975.5 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,547.3 | 1,618.7 | 1.57× faster |
| multiply | 3 elements | 426.4 | 269.4 | 1.58× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 580.5 | 363.7 | 1.60× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 509.7 | 319.3 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 475.3 | 295.2 | 1.61× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 540.0 | 335.0 | 1.61× faster |
| iterable | 3 elements | 136.8 | 84.8 | 1.61× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,924.7 | 1,186.3 | 1.62× faster |
| sqrt out | 512 elements | 780.0 | 480.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 148.0 | 90.5 | 1.64× faster |
| minimum | 1,024 elements | 785.1 | 477.7 | 1.64× faster |
| Array method: ravel | 3 elements | 149.1 | 90.6 | 1.65× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,473.0 | 894.5 | 1.65× faster |
| iterable | 1,024 elements | 139.5 | 84.3 | 1.65× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,986.5 | 7,218.9 | 1.66× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,281.8 | 3,778.1 | 1.66× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 626.8 | 375.3 | 1.67× faster |
| integer divide | 1,024 elements, int64 | 2,618.7 | 1,557.9 | 1.68× faster |
| trunc | 1,024 elements | 801.7 | 475.2 | 1.69× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 466.3 | 276.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 42,359.2 | 24,913.1 | 1.70× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 505.5 | 296.8 | 1.70× faster |
| linalg.norm | 1,024 elements | 1,455.4 | 854.4 | 1.70× faster |
| maximum | 1,024 elements | 803.4 | 470.0 | 1.71× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 504.0 | 294.7 | 1.71× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 538.3 | 314.0 | 1.71× faster |
| divide | 1,024 elements | 984.0 | 573.4 | 1.72× faster |
| integer true divide | 1,024 elements, int64 | 2,763.0 | 1,600.9 | 1.73× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,975.5 | 4,604.0 | 1.73× faster |
| true divide | 1,024 elements | 976.1 | 561.3 | 1.74× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,200.0 | 1.75× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 456,489.0 | 259,748.5 | 1.76× faster |
| fmax | 1,024 elements | 943.0 | 533.7 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,133.8 | 8,552.8 | 1.77× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 410,145.7 | 231,338.5 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,967.0 | 24,128.4 | 1.78× faster |
| nvarray | 3 elements | 187.8 | 105.4 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,043.6 | 585.4 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,110.8 | 623.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,051.8 | 587.0 | 1.79× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,157.0 | 3,976.3 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,142.6 | 1,190.2 | 1.80× faster |
| 2D vector addition | pre-existing rows | 457.5 | 253.9 | 1.80× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 542.5 | 300.7 | 1.80× faster |
| empty | 3 elements | 184.8 | 102.4 | 1.80× faster |
| logical and | 1,024 elements | 1,523.7 | 842.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 465.1 | 256.4 | 1.81× faster |
| interp.periodic | 1,024 elements | 50,688.0 | 27,910.3 | 1.82× faster |
| fmin.different | 1,024 elements | 893.0 | 490.7 | 1.82× faster |
| isfinite | 1,024 elements | 778.0 | 426.8 | 1.82× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 581.5 | 318.5 | 1.83× faster |
| size | 1,024 elements | 250.5 | 136.8 | 1.83× faster |
| zeros | 3 elements | 188.2 | 102.7 | 1.83× faster |
| zeros | 1,024 elements | 331.6 | 180.8 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,518.4 | 1,917.6 | 1.83× faster |
| absolute | 1,024 elements | 707.2 | 385.3 | 1.84× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.3 | 266.5 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 493.5 | 268.5 | 1.84× faster |
| floor divide | 3 elements | 453.9 | 246.0 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 467.2 | 253.1 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| size | 3 elements | 253.0 | 136.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,704.3 | 1,985.5 | 1.87× faster |
| abs | 1,024 elements | 721.2 | 385.6 | 1.87× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,438.2 | 6,646.3 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,123.3 | 2,197.0 | 1.88× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 476,391.0 | 253,606.5 | 1.88× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,960.1 | 8,471.7 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,693.2 | 1,423.9 | 1.89× faster |
| subtract | 1,024 elements | 764.0 | 403.6 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,095.0 | 1,630.0 | 1.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,749.6 | 1,966.0 | 1.91× faster |
| normalize | 1,024 elements | 3,275.0 | 1,715.7 | 1.91× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,694.0 | 886.5 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,095.0 | 572.8 | 1.91× faster |
| Array method: max | 1,024 elements | 894.2 | 466.9 | 1.92× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 526.0 | 274.3 | 1.92× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 23,464.3 | 12,233.8 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 558.5 | 290.8 | 1.92× faster |
| nvarray | 1,024 elements | 329.2 | 171.2 | 1.92× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,695.3 | 1,400.3 | 1.92× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 98,347.3 | 51,053.0 | 1.93× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 84,967.0 | 44,040.7 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 762.2 | 394.0 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 472.2 | 243.9 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 472.2 | 243.7 | 1.94× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,110.2 | 572.5 | 1.94× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,393.2 | 11,539.7 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 471.1 | 241.7 | 1.95× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 438,547.0 | 224,741.2 | 1.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,692.2 | 1,877.3 | 1.97× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 527,323.8 | 267,794.5 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,305.0 | 660.0 | 1.98× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 958.5 | 484.2 | 1.98× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 531.0 | 267.8 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 2,234.1 | 1,126.6 | 1.98× faster |
| remainder | 1,024 elements | 15,229.5 | 7,678.4 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 426.8 | 214.5 | 1.99× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,837.5 | 3,435.1 | 1.99× faster |
| Array method: min | 1,024 elements | 902.1 | 452.8 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,682.0 | 844.2 | 1.99× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 676.3 | 339.2 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 2,129.5 | 1,068.0 | 1.99× faster |
| integer power | 1,024 elements, int64 | 2,126.6 | 1,065.9 | 2.00× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 89,235.0 | 44,720.5 | 2.00× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 530.2 | 265.7 | 2.00× faster |
| multiply | 1,024 elements | 783.2 | 391.9 | 2.00× faster |
| arcsinh | 3 elements | 509.3 | 254.7 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| log2 | 3 elements | 453.2 | 225.7 | 2.01× faster |
| Output reuse: isfinite | 512 × 3, float64 | 686.2 | 341.5 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 686.7 | 341.0 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,373.4 | 1,672.7 | 2.02× faster |
| isscalar | 1,024 elements | 674.8 | 334.3 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 2,600.0 | 2.02× faster |
| integer remainder | 1,024 elements, int64 | 8,026.8 | 3,968.4 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,362.3 | 2,648.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,374.0 | 2,650.7 | 2.03× faster |
| frombuffer.writable | 1,024 elements | 258.5 | 127.5 | 2.03× faster |
| mod | 1,024 elements | 14,874.5 | 7,336.2 | 2.03× faster |
| frombuffer.writable | 3 elements | 264.7 | 130.5 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,420.0 | 700.0 | 2.03× faster |
| isscalar | 3 elements | 677.8 | 333.0 | 2.04× faster |
| empty | 1,024 elements | 233.1 | 114.4 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,886.3 | 1,901.6 | 2.04× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,152.0 | 3,487.3 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 816.0 | 397.5 | 2.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,094.5 | 3,942.1 | 2.05× faster |
| integer mod | 1,024 elements, int64 | 8,032.8 | 3,908.2 | 2.06× faster |
| arcsin | 3 elements | 471.2 | 229.2 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 495.5 | 240.7 | 2.06× faster |
| pow | 1,024 elements | 17,513.5 | 8,495.3 | 2.06× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 82,008.8 | 39,698.0 | 2.07× faster |
| power | 1,024 elements | 17,519.0 | 8,471.8 | 2.07× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 486.2 | 235.0 | 2.07× faster |
| exp | 3 elements | 458.0 | 220.8 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,487.9 | 717.2 | 2.07× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.2 | 458.0 | 2.07× faster |
| expm1 | 3 elements | 454.2 | 218.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,450.0 | 2.08× faster |
| sinh | 3 elements | 480.5 | 230.8 | 2.08× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,919.8 | 2,360.3 | 2.08× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 519.8 | 248.8 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,140.0 | 2,460.0 | 2.09× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,708.2 | 4,155.5 | 2.10× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 606.5 | 289.3 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,492.8 | 1,188.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,430.0 | 680.0 | 2.10× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 641.7 | 305.0 | 2.10× faster |
| integer maximum | 1,024 elements, int64 | 769.3 | 365.5 | 2.10× faster |
| arctan2 | 1,024 elements | 13,521.0 | 6,411.6 | 2.11× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 465.0 | 220.5 | 2.11× faster |
| matmul | 1,024 elements | 1,006.3 | 476.0 | 2.11× faster |
| arctan2 | 3 elements | 456.1 | 215.7 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,827.0 | 1,809.4 | 2.12× faster |
| log10 | 3 elements | 467.5 | 221.0 | 2.12× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 34,670.7 | 16,363.7 | 2.12× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 515.2 | 242.7 | 2.12× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 558.0 | 261.5 | 2.13× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,733.2 | 812.0 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,810.5 | 847.8 | 2.14× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,503.7 | 3,509.7 | 2.14× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 581.7 | 271.7 | 2.14× faster |
| log1p | 3 elements | 477.8 | 223.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,391.8 | 1,579.3 | 2.15× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 556.0 | 258.5 | 2.15× faster |
| Column-major output: less | 16 × 8, float64, transposed | 507.0 | 235.7 | 2.15× faster |
| log | 3 elements | 463.0 | 215.2 | 2.15× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,146.4 | 1,922.9 | 2.16× faster |
| arctan | 3 elements | 455.7 | 211.3 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.9 | 1,758.6 | 2.16× faster |
| signbit | 1,024 elements | 771.5 | 356.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 8,700.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 621.1 | 285.9 | 2.17× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 564.0 | 259.5 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,685.9 | 1,693.7 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 456.5 | 209.7 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.4 | 1,744.5 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.7 | 1,711.7 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| Output reuse: logical not | 8 × 3, float64 | 378.0 | 173.3 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,800.0 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 728.3 | 333.8 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 320.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,440.6 | 1,571.1 | 2.19× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,737.3 | 1,704.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,518.0 | 690.6 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 650.0 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.2 | 673.8 | 2.20× faster |
| count nonzero | 16,384 values, packed bool | 824.2 | 373.8 | 2.20× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 645.2 | 292.5 | 2.21× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 563.0 | 255.2 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 439.9 | 199.3 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,622.7 | 734.8 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,762.1 | 797.7 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,342.6 | 1,512.5 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 461.7 | 208.9 | 2.21× faster |
| frombuffer | 3 elements | 283.0 | 128.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,916.0 | 1,768.7 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,566.8 | 1,610.9 | 2.21× faster |
| dot | 1,024 elements | 802.8 | 362.4 | 2.22× faster |
| Output reuse: rint | 512 × 3, float64 | 771.3 | 348.0 | 2.22× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,653.0 | 745.8 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 627.0 | 282.7 | 2.22× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 483.3 | 217.7 | 2.22× faster |
| integer mod | 3 elements, int64 | 435.6 | 195.0 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 496.5 | 222.0 | 2.24× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 655.3 | 293.0 | 2.24× faster |
| Output reuse: cos | 8 × 3, float64 | 458.0 | 204.5 | 2.24× faster |
| Column-major output: add | 16 × 8, float64, transposed | 631.8 | 282.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 8,700.0 | 2.24× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 522.5 | 233.0 | 2.24× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,264.8 | 2,789.4 | 2.25× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 90,757.3 | 40,396.2 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 8,900.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,100.0 | 8,050.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,741.8 | 2,108.6 | 2.25× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 581.7 | 258.5 | 2.25× faster |
| integer remainder | 3 elements, int64 | 442.0 | 196.4 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 863.5 | 383.3 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,250.0 | 8,100.0 | 2.25× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,785.3 | 2,122.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 2,900.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,178.5 | 1,849.6 | 2.26× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 21,042.5 | 9,309.8 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 11,800.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 578.8 | 255.3 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,330.5 | 1,468.8 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,031.6 | 1,776.6 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| where(condition): 1d | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,560.9 | 1,557.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,514.8 | 1,973.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,800.0 | 11,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| cumprod | 1,024 elements | 5,084.8 | 2,213.3 | 2.30× faster |
| ndim | 1,024 elements | 213.8 | 93.0 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,020.7 | 1,748.4 | 2.30× faster |
| frombuffer | 1,024 elements | 286.5 | 124.5 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,792.3 | 9,462.8 | 2.30× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 701.2 | 304.0 | 2.31× faster |
| integer negative | 1,024 elements, int64 | 674.9 | 292.1 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,705.1 | 1,602.3 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,186.7 | 1,807.8 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 8,200.0 | 2.32× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 589.2 | 254.2 | 2.32× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,616.3 | 5,439.2 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,398.4 | 602.7 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 11,150.0 | 2.32× faster |
| square | 3 elements | 456.0 | 196.3 | 2.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 390.0 | 167.8 | 2.32× faster |
| arccos | 3 elements | 395.6 | 170.2 | 2.32× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 541.2 | 232.8 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,527.3 | 1,516.8 | 2.33× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 592.5 | 254.7 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 11,600.0 | 2.33× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,506.5 | 646.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 554.0 | 237.3 | 2.33× faster |
| not equal | 1,024 elements | 683.3 | 292.6 | 2.34× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 598.0 | 255.8 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,974.2 | 1,700.0 | 2.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,773.0 | 1,613.7 | 2.34× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 573.5 | 245.2 | 2.34× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 571.0 | 244.0 | 2.34× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,902.5 | 8,927.8 | 2.34× faster |
| ndim | 3 elements | 219.5 | 93.7 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,604.3 | 684.4 | 2.34× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 467.8 | 199.5 | 2.34× faster |
| empty like | 3 elements | 331.8 | 141.5 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,000.0 | 11,500.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 4,300.0 | 2.35× faster |
| greater | 1,024 elements | 682.8 | 290.6 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| sqrt out | 8 elements | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,300.0 | 8,200.0 | 2.35× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 717.2 | 304.7 | 2.35× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 619.5 | 263.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,902.3 | 807.4 | 2.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,682.5 | 2,407.7 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,740.6 | 1,584.8 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,150.0 | 4,300.0 | 2.36× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,358.8 | 4,388.0 | 2.36× faster |
| Output reuse: greater | 512 × 3, float64 | 880.0 | 372.5 | 2.36× faster |
| less equal | 1,024 elements | 713.2 | 301.8 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,188.7 | 1,769.9 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,452.3 | 1,457.4 | 2.37× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,746.0 | 18,884.5 | 2.37× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 427.7 | 180.3 | 2.37× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 471.5 | 198.5 | 2.38× faster |
| cos | 3 elements | 385.3 | 161.9 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 461.4 | 193.8 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,799.2 | 2,012.5 | 2.38× faster |
| Output reuse: amin | 512 × 3, float64 | 16,100.0 | 6,747.5 | 2.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 373.7 | 156.3 | 2.39× faster |
| Output reuse: sign | 512 × 3, float64 | 1,489.0 | 622.7 | 2.39× faster |
| Output reuse: multiply | 512 × 3, float64 | 992.5 | 415.0 | 2.39× faster |
| signbit | 3 elements | 431.0 | 180.2 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,850.0 | 10,800.0 | 2.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,366.2 | 988.5 | 2.39× faster |
| Output reuse: isnan | 512 × 3, float64 | 638.5 | 266.7 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 11,100.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| tan | 3 elements | 390.0 | 162.2 | 2.40× faster |
| column stack | 1,024 elements | 3,463.8 | 1,440.2 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,309.2 | 959.8 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.0 | 10,800.0 | 2.41× faster |
| Array method: flatten | 3 elements | 278.3 | 115.6 | 2.41× faster |
| floor | 3 elements | 390.0 | 161.8 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,700.0 | 2.41× faster |
| logical and | 3 elements | 422.8 | 175.2 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,156.3 | 1,720.3 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,324.2 | 547.7 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,143.7 | 1,713.7 | 2.42× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 215.0 | 2.42× faster |
| sin | 3 elements | 390.2 | 161.0 | 2.42× faster |
| floor divide | 1,024 elements | 14,963.5 | 6,166.6 | 2.43× faster |
| squared length | 128 values, packed bool | 263.0 | 108.3 | 2.43× faster |
| hypot | 3 elements | 424.1 | 174.5 | 2.43× faster |
| Array method: astype | 3 elements | 376.1 | 154.7 | 2.43× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 594.5 | 244.5 | 2.43× faster |
| isinf | 1,024 elements | 861.5 | 353.5 | 2.44× faster |
| integer operator.power | 3 elements, int64 | 457.2 | 187.6 | 2.44× faster |
| Output reuse: amax | 512 × 3, float64 | 16,113.3 | 6,606.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,314.1 | 537.9 | 2.44× faster |
| greater equal | 1,024 elements | 713.2 | 291.9 | 2.44× faster |
| Array method: copy | 3 elements | 277.4 | 113.5 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 634.0 | 259.4 | 2.44× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 900.0 | 2.44× faster |
| where(condition): 2d | 512 × 2 | 6,970.0 | 2,850.0 | 2.45× faster |
| isnan | 3 elements | 410.5 | 167.8 | 2.45× faster |
| Output reuse: add | 1,024 elements, packed float64 | 690.3 | 282.0 | 2.45× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,192.3 | 3,345.3 | 2.45× faster |
| argmax | 1,024 elements | 1,351.8 | 552.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,815.6 | 1,557.8 | 2.45× faster |
| equal | 1,024 elements | 698.0 | 284.7 | 2.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 13,863.5 | 5,652.0 | 2.45× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,066.7 | 4,096.7 | 2.46× faster |
| less | 1,024 elements | 698.3 | 284.1 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,294.5 | 526.6 | 2.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 428.7 | 174.2 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,661.3 | 674.7 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 5,852.7 | 2,376.0 | 2.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 529.7 | 215.0 | 2.46× faster |
| degrees | 3 elements | 389.1 | 157.9 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,845.3 | 1,966.0 | 2.46× faster |
| Arguments: fromiter count | 8 Python integers | 765.8 | 310.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,315.5 | 936.8 | 2.47× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,280.0 | 517.3 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 941.7 | 380.0 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 383.8 | 154.8 | 2.48× faster |
| ceil | 3 elements | 392.5 | 158.3 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 627.7 | 253.1 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,460.2 | 588.7 | 2.48× faster |
| isfinite | 3 elements | 461.5 | 186.0 | 2.48× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,211.3 | 3,308.3 | 2.48× faster |
| rad2deg | 3 elements | 378.4 | 152.3 | 2.48× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 624.0 | 251.0 | 2.49× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 531.0 | 213.3 | 2.49× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 11,084.0 | 4,450.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,505.1 | 603.9 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,577.7 | 632.8 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,516.8 | 1,809.8 | 2.50× faster |
| Output reuse: equal | 512 × 3, float64 | 855.2 | 342.5 | 2.50× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,470.7 | 3,792.7 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,593.4 | 1,839.1 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,298.0 | 519.5 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,864.5 | 1,544.1 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,944.9 | 775.0 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,466.8 | 582.8 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 655.1 | 260.2 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,933.6 | 1,561.3 | 2.52× faster |
| Array protocol: unpickle | 3 int64 elements | 3,671.8 | 1,456.2 | 2.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 392.2 | 155.5 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,512.9 | 1,789.1 | 2.52× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,217.0 | 3,255.7 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,244.5 | 493.0 | 2.52× faster |
| Output reuse: square | 8 × 3, float64 | 379.0 | 150.0 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,342.6 | 531.2 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,490.6 | 589.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,665.6 | 657.8 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,076.0 | 424.5 | 2.53× faster |
| logical not | 1,024 elements | 1,185.5 | 467.5 | 2.54× faster |
| isinf | 3 elements | 459.0 | 180.8 | 2.54× faster |
| Arguments: interp period | 512 elements | 21,025.0 | 8,280.0 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,406.3 | 553.1 | 2.54× faster |
| integer operator.negative | 1,024 elements, int64 | 693.6 | 272.6 | 2.54× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 440.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 966.0 | 378.2 | 2.55× faster |
| interp.unordered | 1,024 elements | 39,218.5 | 15,342.7 | 2.56× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,441.5 | 3,300.6 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,920.0 | 750.0 | 2.56× faster |
| squared length | 1,024 elements | 889.7 | 347.5 | 2.56× faster |
| deg2rad | 3 elements | 383.4 | 149.7 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,325.4 | 517.2 | 2.56× faster |
| Output reuse: square | 512 × 3, float64 | 735.2 | 286.8 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,104.7 | 1,210.5 | 2.56× faster |
| operator.matmul | 1,024 elements | 1,011.2 | 394.2 | 2.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,034.8 | 403.3 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,410.9 | 549.6 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,552.3 | 1,773.0 | 2.57× faster |
| radians | 3 elements | 378.4 | 147.3 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 672.3 | 261.7 | 2.57× faster |
| Arguments: searchsorted right | 512 elements | 1,080.0 | 420.0 | 2.57× faster |
| Output reuse: radians | 8 × 3, float64 | 398.7 | 155.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.4 | 493.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,607.0 | 1,787.5 | 2.58× faster |
| reshape | 1,024 elements | 732.3 | 284.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,530.9 | 1,757.0 | 2.58× faster |
| Output reuse: not equal | 512 × 3, float64 | 848.5 | 329.0 | 2.58× faster |
| fromiter | 3 elements | 680.2 | 263.2 | 2.58× faster |
| round.decimals | 3 elements | 2,748.5 | 1,061.0 | 2.59× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,532.6 | 3,292.7 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,394.1 | 1,308.6 | 2.59× faster |
| Column-major output: square | 16 × 8, float64, transposed | 632.2 | 243.7 | 2.59× faster |
| rint | 1,024 elements | 813.8 | 313.5 | 2.60× faster |
| integer less equal | 1,024 elements, int64 | 783.6 | 301.7 | 2.60× faster |
| integer less | 1,024 elements, int64 | 781.2 | 300.7 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 612.0 | 235.5 | 2.60× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,048.5 | 1,173.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 448.5 | 172.5 | 2.60× faster |
| around.decimals | 3 elements | 2,708.0 | 1,041.2 | 2.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,129.0 | 1,586.5 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 388.0 | 149.0 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,268.4 | 486.7 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,271.5 | 487.5 | 2.61× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,584.7 | 3,289.4 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,610.2 | 1,381.3 | 2.61× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.5 | 340.7 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,377.0 | 1,672.3 | 2.62× faster |
| integer negative | 3 elements, int64 | 390.1 | 149.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,624.2 | 1,765.6 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,976.6 | 1,898.4 | 2.62× faster |
| inner | 1,024 elements | 1,117.7 | 426.2 | 2.62× faster |
| integer greater equal | 1,024 elements, int64 | 792.7 | 302.1 | 2.62× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,093.8 | 2,702.9 | 2.62× faster |
| Output reuse: less | 512 × 3, float64 | 899.3 | 342.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,931.6 | 1,878.1 | 2.63× faster |
| operator.floordiv | 3 elements | 486.1 | 185.1 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,003.1 | 1,905.1 | 2.63× faster |
| invert | 3 elements | 384.0 | 145.9 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,649.2 | 1,764.8 | 2.63× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 47,998.3 | 18,200.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 10,150.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,765.2 | 1,802.7 | 2.64× faster |
| bitwise invert | 3 elements | 387.7 | 146.6 | 2.64× faster |
| integer greater | 1,024 elements, int64 | 782.9 | 295.9 | 2.65× faster |
| copysign | 3 elements | 479.0 | 181.0 | 2.65× faster |
| transpose | 16 × 64 | 425.0 | 160.5 | 2.65× faster |
| result type | 1,024 elements | 213.0 | 80.4 | 2.65× faster |
| transpose | 1 × 3 | 423.0 | 159.5 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,579.7 | 595.3 | 2.65× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,334.6 | 4,648.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,992.6 | 1,880.9 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,602.7 | 1,729.7 | 2.66× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,936.0 | 3,354.3 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,589.5 | 596.5 | 2.66× faster |
| bitwise not | 3 elements | 386.3 | 144.9 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,231.6 | 461.7 | 2.67× faster |
| empty like | 1,024 elements | 380.5 | 142.5 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,589.5 | 594.9 | 2.67× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,969.0 | 4,103.5 | 2.67× faster |
| result type | 3 elements | 213.3 | 79.7 | 2.68× faster |
| operator.divmod | 3 elements | 1,127.5 | 420.6 | 2.68× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,896.2 | 3,318.6 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,700.0 | 7,700.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,650.0 | 2,100.0 | 2.69× faster |
| Array method: astype | 1,024 elements | 1,081.4 | 401.9 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,530.5 | 568.8 | 2.69× faster |
| atleast 1d | 1,024 elements | 297.5 | 110.5 | 2.69× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 920.8 | 341.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,743.4 | 1,758.6 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,343.0 | 1,609.4 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,331.3 | 492.6 | 2.70× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 888.2 | 328.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| shape | 1,024 elements | 249.0 | 92.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,611.7 | 595.3 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 7,900.0 | 2.71× faster |
| logical or | 1,024 elements | 1,529.1 | 564.2 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 693.0 | 255.5 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| atleast 1d | 3 elements | 291.0 | 107.2 | 2.71× faster |
| linspace: dtype=float64 | 512 samples | 6,135.0 | 2,260.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,356.6 | 1,970.7 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,319.1 | 1,221.1 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,650.0 | 9,800.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,349.2 | 496.1 | 2.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,541.7 | 11,956.3 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| Array method: flatten | 1,024 elements | 526.2 | 193.1 | 2.73× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,504.8 | 550.8 | 2.73× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,500.0 | 2.73× faster |
| concatenate | 3 elements | 782.7 | 286.0 | 2.74× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,017.9 | 3,294.1 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,382.0 | 1,600.4 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 959.8 | 350.5 | 2.74× faster |
| maximum | 3 elements | 436.8 | 159.4 | 2.74× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,064.3 | 753.2 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 7,400.0 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,067.6 | 1,847.3 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,150.0 | 2.74× faster |
| add | 1,024 elements | 759.9 | 276.7 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,339.1 | 487.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.9 | 501.6 | 2.75× faster |
| minimum | 3 elements | 435.6 | 158.2 | 2.75× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,137.5 | 3,317.1 | 2.75× faster |
| count nonzero | 3 elements | 312.2 | 113.2 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,397.3 | 1,594.1 | 2.76× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,063.6 | 3,281.7 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| Output reuse: sign | 8 × 3, float64 | 379.5 | 137.3 | 2.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 454.2 | 164.3 | 2.76× faster |
| shape | 3 elements | 244.2 | 88.3 | 2.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.8 | 466.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,900.0 | 9,350.0 | 2.77× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.4 | 409.4 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,112.1 | 1,123.0 | 2.77× faster |
| rint | 3 elements | 453.2 | 163.5 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.4 | 1,800.4 | 2.78× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,155.4 | 3,296.1 | 2.78× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,599.8 | 575.5 | 2.78× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,035.5 | 372.5 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,236.3 | 1,523.8 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 9,600.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 972.5 | 349.5 | 2.78× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 650.5 | 233.5 | 2.79× faster |
| reshape | 3 elements | 754.5 | 270.8 | 2.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,056.0 | 379.0 | 2.79× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 651.5 | 233.8 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 6,600.0 | 2.79× faster |
| Array method: copy | 1,024 elements | 530.4 | 190.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.0 | 9,600.0 | 2.79× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,680.0 | 960.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 479.5 | 171.4 | 2.80× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,696.0 | 25,965.5 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 976.0 | 348.5 | 2.80× faster |
| atleast 2d | 3 elements | 550.5 | 196.5 | 2.80× faster |
| integer abs | 3 elements, int64 | 380.2 | 135.7 | 2.80× faster |
| squared distance | 1,024 elements | 1,896.0 | 676.5 | 2.80× faster |
| atleast 2d | 1,024 elements | 549.5 | 195.7 | 2.81× faster |
| integer absolute | 3 elements, int64 | 381.5 | 135.7 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,070.3 | 1,802.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,051.2 | 1,439.8 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,415.6 | 503.1 | 2.81× faster |
| allclose | 128 × 128, strided float64, broadcast column | 72,520.7 | 25,770.5 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,362.9 | 483.6 | 2.82× faster |
| isnan | 1,024 elements | 717.5 | 254.5 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 952.5 | 337.8 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,875.8 | 1,727.7 | 2.82× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 719.3 | 254.5 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,303.1 | 460.9 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,750.0 | 9,100.0 | 2.83× faster |
| integer divmod | 3 elements, int64 | 1,116.3 | 394.4 | 2.83× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,348.3 | 3,302.2 | 2.83× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 666.7 | 235.5 | 2.83× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,520.6 | 3,715.7 | 2.83× faster |
| trunc | 3 elements | 441.5 | 155.8 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,466.0 | 517.2 | 2.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,229.7 | 786.5 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,150.0 | 7,100.0 | 2.84× faster |
| diagonal | 1 × 3 | 729.8 | 257.0 | 2.84× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 956.8 | 336.5 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,338.7 | 1,525.0 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,350.0 | 6,800.0 | 2.85× faster |
| linspace: retstep=True | 512 samples | 5,380.0 | 1,890.0 | 2.85× faster |
| array | 3 elements | 371.8 | 130.6 | 2.85× faster |
| sign | 3 elements | 393.2 | 138.1 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,999.6 | 1,403.9 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,000.0 | 9,100.0 | 2.86× faster |
| logical xor | 1,024 elements | 2,091.4 | 731.9 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,314.8 | 459.4 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,050.0 | 4,200.0 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,374.6 | 478.9 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,382.0 | 481.3 | 2.87× faster |
| diagonal | 32 × 32 | 747.3 | 260.2 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,349.2 | 1,512.9 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 9,100.0 | 2.88× faster |
| bincount | 3 elements | 449.8 | 156.2 | 2.88× faster |
| linspace: dtype=int64 | 512 samples | 7,700.0 | 2,670.0 | 2.88× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 470.5 | 163.0 | 2.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,334.4 | 462.1 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 12,072.8 | 4,174.9 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,163.3 | 402.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,178.5 | 1,789.1 | 2.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 952.0 | 328.7 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,779.7 | 1,649.6 | 2.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,372.3 | 473.4 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,435.9 | 495.3 | 2.90× faster |
| concatenate | 1,024 elements | 1,353.5 | 465.5 | 2.91× faster |
| squared length | 16,384 values, packed bool | 832.0 | 286.0 | 2.91× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 47,522.5 | 16,330.5 | 2.91× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 11,774.8 | 4,045.2 | 2.91× faster |
| unravel index | 3 elements | 962.0 | 330.3 | 2.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 958.5 | 329.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,819.1 | 1,653.9 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.7 | 401.6 | 2.92× faster |
| logical xor | 3 elements | 420.8 | 144.3 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,800.0 | 2.92× faster |
| Arguments: bincount weights | 8 elements | 607.2 | 208.0 | 2.92× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,484.2 | 9,395.2 | 2.93× faster |
| fmin | 3 elements | 509.5 | 174.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,816.0 | 1,644.5 | 2.93× faster |
| linspace: dtype=bool | 512 samples | 7,065.0 | 2,410.0 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.5 | 413.3 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,437.1 | 489.8 | 2.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.0 | 6,100.0 | 2.93× faster |
| Output reuse: floor | 8 × 3, float64 | 373.8 | 127.3 | 2.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,337.9 | 455.5 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.6 | 391.0 | 2.95× faster |
| Output reuse: sqrt | 8 × 3, float64 | 384.5 | 130.5 | 2.95× faster |
| fabs | 3 elements | 445.5 | 151.2 | 2.95× faster |
| Output reuse: invert | 8 × 3, int64 | 370.0 | 125.5 | 2.95× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,074.0 | 364.0 | 2.95× faster |
| true divide | 3 elements | 407.6 | 138.1 | 2.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 960.8 | 325.5 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,482.8 | 502.3 | 2.95× faster |
| integer positive | 3 elements, int64 | 381.5 | 128.9 | 2.96× faster |
| integer operator.greater equal | 1,024 elements, int64 | 854.7 | 288.6 | 2.96× faster |
| random.rand | 1,024 elements | 7,247.7 | 2,446.0 | 2.96× faster |
| integer less equal | 3 elements, int64 | 419.9 | 141.7 | 2.96× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,690.0 | 570.0 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,195.5 | 403.0 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,366.4 | 1,134.4 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,471.9 | 1,842.2 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.3 | 389.1 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 924.5 | 311.0 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,018.2 | 342.5 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,512.5 | 508.6 | 2.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,381.6 | 1,809.4 | 2.97× faster |
| divide | 3 elements | 411.1 | 138.1 | 2.98× faster |
| fmax | 3 elements | 506.2 | 170.0 | 2.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 6,100.0 | 2.98× faster |
| integer not equal | 1,024 elements, int64 | 759.6 | 254.0 | 2.99× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,177.5 | 9,421.5 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,230.5 | 410.9 | 2.99× faster |
| sqrt | 3 elements | 381.9 | 127.5 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,387.9 | 1,798.4 | 3.00× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,382.1 | 460.9 | 3.00× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,466.8 | 3,155.7 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.3 | 400.8 | 3.00× faster |
| square | 1,024 elements | 822.8 | 273.8 | 3.01× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 817.2 | 271.9 | 3.01× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 824.2 | 274.2 | 3.01× faster |
| absolute | 3 elements | 394.5 | 131.1 | 3.01× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,077.0 | 357.0 | 3.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,078.2 | 357.2 | 3.02× faster |
| positive | 3 elements | 387.8 | 128.4 | 3.02× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,480.0 | 490.0 | 3.02× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.5 | 394.5 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 832.0 | 274.2 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,428.1 | 470.3 | 3.04× faster |
| 2D vector absolute value | pre-existing rows | 406.3 | 133.8 | 3.04× faster |
| abs | 3 elements | 397.3 | 130.8 | 3.04× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.5 | 398.4 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.3 | 393.0 | 3.04× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,022.8 | 6,581.8 | 3.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.7 | 395.3 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.0 | 394.9 | 3.04× faster |
| Output reuse: ceil | 8 × 3, float64 | 380.5 | 125.0 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,254.7 | 411.7 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,341.4 | 1,096.1 | 3.05× faster |
| negative | 3 elements | 397.6 | 130.4 | 3.05× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.3 | 396.9 | 3.05× faster |
| integer equal | 1,024 elements, int64 | 765.3 | 250.6 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,095.7 | 358.5 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 406.2 | 132.9 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,426.2 | 466.4 | 3.06× faster |
| integer divmod | 1,024 elements, int64 | 9,080.5 | 2,969.2 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 696.5 | 227.5 | 3.06× faster |
| logical or | 3 elements | 425.1 | 138.7 | 3.06× faster |
| nonzero | 3 elements | 627.0 | 204.5 | 3.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.7 | 123.5 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.5 | 351.6 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,388.3 | 452.3 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,392.6 | 453.1 | 3.07× faster |
| integer operator.less | 1,024 elements, int64 | 879.4 | 286.1 | 3.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 961.5 | 312.8 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,000.0 | 3.08× faster |
| integer operator.greater | 1,024 elements, int64 | 871.9 | 283.5 | 3.08× faster |
| flip | 3 elements | 472.5 | 153.5 | 3.08× faster |
| flip | 1,024 elements | 473.5 | 153.5 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,425.0 | 461.7 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.6 | 415.2 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,237.5 | 400.8 | 3.09× faster |
| Output reuse: isnan | 8 × 3, float64 | 387.8 | 125.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,468.0 | 475.0 | 3.09× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,065.8 | 344.8 | 3.09× faster |
| Output reuse: rint | 8 × 3, float64 | 382.3 | 123.5 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.8 | 392.2 | 3.10× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 11,165.7 | 3,600.5 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,412.1 | 1,744.5 | 3.10× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,637.7 | 527.5 | 3.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,381.3 | 444.5 | 3.11× faster |
| logical not | 3 elements | 390.6 | 125.6 | 3.11× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 8,985.9 | 2,887.4 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.0 | 414.8 | 3.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 993.2 | 318.5 | 3.12× faster |
| integer minimum | 3 elements, int64 | 426.9 | 136.8 | 3.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,340.0 | 1,390.0 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,375.0 | 1,080.0 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Column-major output: add | 16 × 8, int64, transposed | 817.2 | 261.0 | 3.13× faster |
| where | 1,024 elements | 2,163.8 | 690.9 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,241.0 | 396.1 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.5 | 233.0 | 3.14× faster |
| squeeze | 1 × 3 | 394.2 | 125.7 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,302.7 | 1,053.1 | 3.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,985.0 | 8,285.0 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,040.0 | 650.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,143.4 | 1,638.7 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,300.0 | 3.14× faster |
| Output reuse: abs | 8 × 3, float64 | 395.3 | 125.7 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,643.8 | 1,792.6 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,650.0 | 3.15× faster |
| arange | 1,024 elements | 773.5 | 245.3 | 3.15× faster |
| integer maximum | 3 elements, int64 | 432.8 | 137.2 | 3.15× faster |
| Output reuse: negative | 8 × 3, float64 | 393.5 | 124.7 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.6 | 374.6 | 3.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 895.9 | 283.5 | 3.16× faster |
| Output reuse: positive | 8 × 3, float64 | 385.0 | 121.7 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,598.6 | 3,661.1 | 3.17× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 30,412.5 | 9,597.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,751.2 | 1,813.3 | 3.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,543.8 | 802.0 | 3.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 948.0 | 298.5 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,241.8 | 391.0 | 3.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 392.3 | 123.5 | 3.18× faster |
| diag | 3 elements | 1,194.0 | 375.8 | 3.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,341.5 | 422.2 | 3.18× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 915.2 | 288.0 | 3.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,325.0 | 8,275.0 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.3 | 430.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,485.5 | 466.4 | 3.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,925.0 | 603.9 | 3.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,805.9 | 1,819.9 | 3.19× faster |
| round.decimals | 1,024 elements | 4,123.7 | 1,290.7 | 3.19× faster |
| fliplr | 3 elements | 411.0 | 128.5 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| fliplr | 1,024 elements | 412.2 | 128.8 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,050.0 | 2,200.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,387.9 | 432.8 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 419.3 | 130.5 | 3.21× faster |
| integer operator.invert | 3 elements, int64 | 418.1 | 129.9 | 3.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,890.0 | 8,345.0 | 3.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.4 | 336.3 | 3.22× faster |
| around.decimals | 1,024 elements | 4,109.3 | 1,273.8 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,788.3 | 1,792.2 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.8 | 433.6 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,389.5 | 429.7 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,147.7 | 354.7 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,161.6 | 2,829.9 | 3.24× faster |
| integer multiply | 3 elements, int64 | 419.6 | 129.5 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,538.3 | 1,090.6 | 3.24× faster |
| argmin | 1,024 elements | 1,348.2 | 415.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,850.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,410.9 | 434.4 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,624.2 | 1,729.3 | 3.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.1 | 403.5 | 3.26× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,510.0 | 2,920.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 579.3 | 177.8 | 3.26× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,419.9 | 2,890.7 | 3.26× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 30,168.2 | 9,249.5 | 3.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.1 | 333.2 | 3.26× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,070.0 | 940.0 | 3.27× faster |
| divmod | 1,024 elements | 14,387.5 | 4,405.0 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.2 | 378.1 | 3.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.4 | 400.8 | 3.27× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 76,604.8 | 23,394.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,800.0 | 3.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 336.7 | 3.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.5 | 421.1 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 4,200.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,200.0 | 3.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.3 | 119.7 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.1 | 361.7 | 3.29× faster |
| frombuffer.offset | 1,024 elements | 596.0 | 181.2 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,375.0 | 418.0 | 3.29× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 11,815.6 | 3,587.7 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| linspace: endpoint=False | 512 samples | 4,820.0 | 1,460.0 | 3.30× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,366.0 | 413.7 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.2 | 380.9 | 3.30× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 18,196.0 | 5,507.1 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.7 | 396.9 | 3.30× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 881.5 | 266.5 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,864.0 | 562.8 | 3.31× faster |
| ix  | 1,024 elements | 2,119.7 | 640.0 | 3.31× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,537.8 | 2,876.5 | 3.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 393.8 | 3.32× faster |
| integer subtract | 3 elements, int64 | 417.6 | 125.8 | 3.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,675.0 | 2,010.0 | 3.32× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,082.5 | 325.5 | 3.33× faster |
| not equal | 3 elements | 431.1 | 129.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,381.6 | 1,015.6 | 3.33× faster |
| bitwise xor | 3 elements | 415.8 | 124.8 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,461.3 | 1,035.9 | 3.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,237.1 | 1,864.1 | 3.35× faster |
| integer add | 3 elements, int64 | 419.3 | 125.3 | 3.35× faster |
| integer multiply | 1,024 elements, int64 | 1,119.4 | 334.5 | 3.35× faster |
| integer greater equal | 3 elements, int64 | 421.7 | 126.0 | 3.35× faster |
| bool | scalar 3 | 297.7 | 88.8 | 3.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.7 | 328.9 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| integer less | 3 elements, int64 | 418.3 | 124.6 | 3.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.8 | 332.0 | 3.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 394.5 | 3.36× faster |
| integer equal | 3 elements, int64 | 430.6 | 128.2 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,468.0 | 436.7 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.3 | 410.9 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| integer pow | 3 elements, int64 | 414.4 | 123.2 | 3.36× faster |
| bool | scalar 1,024 | 296.7 | 88.2 | 3.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.5 | 394.9 | 3.36× faster |
| integer greater | 3 elements, int64 | 421.9 | 125.4 | 3.36× faster |
| vecdot | 1,024 elements | 1,013.0 | 301.0 | 3.37× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,125.9 | 6,567.9 | 3.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,370.3 | 1,000.4 | 3.37× faster |
| equal | 3 elements | 431.0 | 127.9 | 3.37× faster |
| integer power | 3 elements, int64 | 416.2 | 123.5 | 3.37× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 41,295.0 | 12,253.0 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,485.2 | 440.6 | 3.37× faster |
| eye | 32 × 32 | 1,668.5 | 494.0 | 3.38× faster |
| ix  | 3 elements | 2,096.1 | 619.5 | 3.38× faster |
| bitwise and | 3 elements | 418.9 | 123.8 | 3.38× faster |
| less equal | 3 elements | 433.9 | 128.2 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,472.7 | 434.4 | 3.39× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,595.8 | 4,894.0 | 3.39× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,187.0 | 1,824.5 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 977.8 | 288.3 | 3.39× faster |
| greater | 3 elements | 434.9 | 128.2 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,416.8 | 417.2 | 3.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,000.0 | 3.40× faster |
| integer not equal | 3 elements, int64 | 429.5 | 126.3 | 3.40× faster |
| nanmin | 1,024 elements, finite/NaN | 3,537.8 | 1,039.3 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.3 | 392.2 | 3.41× faster |
| greater equal | 3 elements | 437.7 | 128.2 | 3.41× faster |
| integer add | 1,024 elements, int64 | 1,055.4 | 308.9 | 3.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.3 | 396.9 | 3.42× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 409.4 | 3.42× faster |
| arange | 3 elements | 440.6 | 128.8 | 3.42× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 510.9 | 149.2 | 3.42× faster |
| bitwise or | 3 elements | 429.2 | 125.3 | 3.43× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,807.5 | 2,862.2 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,090.0 | 900.0 | 3.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.9 | 326.6 | 3.44× faster |
| right shift | 3 elements | 431.0 | 125.4 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,166.8 | 339.1 | 3.44× faster |
| diag | 32 elements | 1,624.8 | 472.2 | 3.44× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 942.7 | 273.8 | 3.44× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 22,631.5 | 6,571.2 | 3.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 318.8 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,673.8 | 1,357.0 | 3.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,419.5 | 411.7 | 3.45× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,513.9 | 3,048.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,630.9 | 1,051.6 | 3.45× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,433.8 | 2,731.7 | 3.45× faster |
| sort | 3 elements, non-monotonic | 996.5 | 288.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 2,200.0 | 3.45× faster |
| left shift | 3 elements | 421.1 | 121.8 | 3.46× faster |
| integer operator.not equal | 1,024 elements, int64 | 825.3 | 238.6 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,469.9 | 424.2 | 3.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.8 | 429.7 | 3.47× faster |
| fmin.different | 3 elements | 474.3 | 136.5 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,250.0 | 4,100.0 | 3.48× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.5 | 115.2 | 3.48× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,365.3 | 5,569.8 | 3.48× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.3 | 374.6 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 4,100.0 | 3.49× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,176.2 | 3,490.5 | 3.49× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,752.7 | 6,518.8 | 3.49× faster |
| count nonzero | 1,024 elements | 1,053.5 | 301.7 | 3.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.5 | 425.8 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 4,150.0 | 3.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,499.3 | 429.0 | 3.49× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,445.5 | 413.5 | 3.50× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,951.5 | 1,416.3 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,600.0 | 3.50× faster |
| column stack | 3 elements | 2,125.5 | 607.2 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.7 | 291.5 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,224.6 | 349.2 | 3.51× faster |
| less | 3 elements | 447.0 | 127.2 | 3.51× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.2 | 403.1 | 3.52× faster |
| nanmax | 1,024 elements, finite/NaN | 3,520.3 | 1,000.5 | 3.52× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.3 | 422.7 | 3.52× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,903.2 | 1,676.2 | 3.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.2 | 421.1 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,450.0 | 4,100.0 | 3.52× faster |
| Array method: min | 3 elements | 676.5 | 191.9 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,535.2 | 1,284.8 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,015.6 | 1,703.1 | 3.53× faster |
| random.uniform | 1,024 elements | 9,412.2 | 2,664.5 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,243.0 | 351.5 | 3.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,497.3 | 423.4 | 3.54× faster |
| integer subtract | 1,024 elements, int64 | 1,115.8 | 315.5 | 3.54× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.7 | 373.4 | 3.54× faster |
| integer floor divide | 1,024 elements, int64 | 8,071.3 | 2,281.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as right operand | 972.4 | 274.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,500.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,700.0 | 3,300.0 | 3.55× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,285.0 | 1,770.5 | 3.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,035.0 | 1,980.0 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,022.5 | 287.3 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,457.8 | 409.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,700.0 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| bitwise invert | 1,024 elements | 1,010.7 | 282.8 | 3.57× faster |
| 3D vector unary plus | pre-existing rows | 417.9 | 116.9 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,102.0 | 2,266.3 | 3.57× faster |
| integer operator.absolute | 3 elements, int64 | 418.4 | 117.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,350.0 | 3,450.0 | 3.58× faster |
| integer operator.positive | 3 elements, int64 | 413.1 | 115.4 | 3.58× faster |
| Array method: sum | 1,024 elements | 946.9 | 264.5 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,785.9 | 1,336.7 | 3.58× faster |
| outer | 1,024 elements | 16,976.0 | 4,740.0 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,905.8 | 1,648.8 | 3.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 672.8 | 187.7 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,143.0 | 1,434.5 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,400.0 | 3.59× faster |
| integer operator.equal | 1,024 elements, int64 | 848.4 | 236.4 | 3.59× faster |
| distance | 1,024 elements | 2,622.8 | 730.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,850.0 | 3,300.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 948.0 | 263.4 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector unary plus | pre-existing rows | 422.7 | 117.3 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,600.0 | 3.61× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 379.2 | 105.0 | 3.61× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,391.3 | 385.0 | 3.61× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 556.3 | 153.9 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.7 | 381.6 | 3.62× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 559.4 | 154.7 | 3.62× faster |
| Output reuse: invert | 512 × 3, int64 | 1,173.7 | 324.5 | 3.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 699.8 | 193.3 | 3.62× faster |
| cumsum | 1,024 elements | 4,301.8 | 1,187.5 | 3.62× faster |
| bitwise not | 1,024 elements | 1,029.4 | 284.1 | 3.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.7 | 417.2 | 3.62× faster |
| in-place left shift | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,136.5 | 3,347.7 | 3.63× faster |
| Array method: prod | 3 elements | 820.7 | 226.3 | 3.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 524.2 | 144.5 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 970.6 | 267.5 | 3.63× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,415.8 | 2,870.4 | 3.63× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 61,922.0 | 17,050.0 | 3.63× faster |
| invert | 1,024 elements | 1,023.1 | 281.5 | 3.63× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 550.0 | 3.64× faster |
| bincount | 1,024 elements | 1,590.0 | 437.2 | 3.64× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,402.7 | 385.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,600.0 | 3.64× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,651.3 | 453.5 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 984.3 | 270.3 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 590.0 | 3.64× faster |
| Output reuse: add | 8 × 3, float64 | 620.3 | 170.0 | 3.65× faster |
| Array method: max | 3 elements | 678.0 | 185.7 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,846.1 | 1,327.3 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 983.7 | 269.4 | 3.65× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,646.2 | 7,015.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,017.6 | 277.8 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,268.0 | 346.1 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,008.2 | 275.1 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 979.9 | 267.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,250.0 | 1,700.0 | 3.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,344.5 | 1,180.9 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,250.0 | 3,600.0 | 3.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 411.7 | 3.68× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 524.2 | 142.2 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 982.1 | 266.4 | 3.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,899.2 | 514.5 | 3.69× faster |
| mod | 3 elements | 465.9 | 126.1 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,159.8 | 1,664.1 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,523.0 | 8,783.9 | 3.70× faster |
| sign | 1,024 elements | 1,521.3 | 410.7 | 3.70× faster |
| ptp | 1,024 elements | 3,002.8 | 810.3 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,450.0 | 389.8 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,013.9 | 272.2 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 953.1 | 255.7 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,315.6 | 352.3 | 3.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,350.0 | 1,700.0 | 3.74× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,263.3 | 338.2 | 3.74× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,329.0 | 355.5 | 3.74× faster |
| Output reuse: sum | 512 × 3, float64 | 7,626.0 | 2,038.0 | 3.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 867.5 | 231.5 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,007.8 | 267.6 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 992.7 | 263.5 | 3.77× faster |
| 2D vector negation | pre-existing rows | 431.8 | 114.6 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,090.0 | 3,470.0 | 3.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,151.7 | 834.0 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,019.9 | 269.7 | 3.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,271.1 | 600.4 | 3.78× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,941.8 | 7,384.7 | 3.78× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,462.3 | 386.3 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,305.5 | 344.5 | 3.79× faster |
| Array method: all | 1,024 elements | 2,484.0 | 654.8 | 3.79× faster |
| 3D vector negation | pre-existing rows | 429.2 | 112.8 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| array equal | 1,024 elements | 2,171.3 | 569.0 | 3.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,286.3 | 1,384.4 | 3.82× faster |
| Arguments: searchsorted right | 8 elements | 1,065.5 | 279.0 | 3.82× faster |
| random.rand | 3 elements | 724.5 | 189.7 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,436.0 | 375.5 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,021.4 | 266.8 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 3,600.0 | 3.83× faster |
| Output reuse: divide | 8 × 3, float64 | 648.7 | 169.2 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,900.0 | 3,100.0 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,241.8 | 321.9 | 3.86× faster |
| intp | scalar 3 | 333.0 | 86.3 | 3.86× faster |
| diff | 3 elements | 2,070.5 | 536.5 | 3.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,590.0 | 930.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,900.0 | 3,600.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,000.0 | 3,100.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 32,425.0 | 8,363.8 | 3.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,785.0 | 460.0 | 3.88× faster |
| intp | scalar 1,024 | 336.5 | 86.7 | 3.88× faster |
| rollaxis | 1 × 3 | 742.5 | 191.3 | 3.88× faster |
| clip | 1,024 elements | 2,679.6 | 690.2 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 1,300.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,411.7 | 1,393.0 | 3.88× faster |
| allclose | 1,024 elements | 22,142.5 | 5,697.3 | 3.89× faster |
| array equal | 3 elements | 1,508.2 | 387.8 | 3.89× faster |
| isclose | 1,024 elements | 20,378.5 | 5,236.5 | 3.89× faster |
| broadcast arrays | 3 elements | 1,351.7 | 347.3 | 3.89× faster |
| bitwise or | 1,024 elements | 1,088.3 | 279.5 | 3.89× faster |
| bitwise xor | 1,024 elements | 1,095.3 | 281.1 | 3.90× faster |
| isneginf | 1,024 elements | 2,437.0 | 625.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,240.6 | 1,087.5 | 3.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,280.1 | 582.4 | 3.92× faster |
| int64 | scalar 1,024 | 340.7 | 87.0 | 3.92× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,482.3 | 378.5 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,050.0 | 1,800.0 | 3.92× faster |
| array equiv | 1,024 elements | 2,665.0 | 679.0 | 3.92× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 589.1 | 150.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,682.0 | 1,444.8 | 3.93× faster |
| amax | 1,024 elements | 1,578.7 | 401.1 | 3.94× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,207.8 | 306.8 | 3.94× faster |
| remainder | 3 elements | 499.4 | 126.7 | 3.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,362.5 | 345.3 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,068.0 | 777.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,450.0 | 2,900.0 | 3.95× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 66,574.2 | 16,824.7 | 3.96× faster |
| broadcast arrays | 1,024 elements | 1,375.5 | 347.5 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 2,550.0 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,309.8 | 1,589.5 | 3.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,343.4 | 338.3 | 3.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 858.2 | 216.1 | 3.97× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,217.7 | 306.4 | 3.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,173.0 | 295.0 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.8 | 320.3 | 3.98× faster |
| rollaxis | 16 × 64 | 748.7 | 188.2 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,541.8 | 1,390.2 | 3.99× faster |
| Output reuse: multiply | 8 × 3, float64 | 642.0 | 161.0 | 3.99× faster |
| bitwise and | 1,024 elements | 1,123.6 | 281.5 | 3.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,523.4 | 1,383.2 | 3.99× faster |
| 2D vector addition | existing row, tuple as right operand | 756.6 | 189.4 | 3.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 3,600.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 637.5 | 159.2 | 4.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,151.6 | 536.0 | 4.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,050.0 | 2,500.0 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.0 | 318.7 | 4.02× faster |
| copy | 3 elements | 552.0 | 137.0 | 4.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,857.0 | 955.5 | 4.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,701.0 | 1,906.2 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 2,500.0 | 4.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,368.4 | 338.3 | 4.04× faster |
| searchsorted | 1,024 elements | 14,420.2 | 3,562.5 | 4.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 623.7 | 154.0 | 4.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,150.0 | 2,500.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| Arguments: take clip | 8 × 3, float64 | 1,168.5 | 287.5 | 4.06× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,206.0 | 296.5 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 597.3 | 146.8 | 4.07× faster |
| integer operator.invert | 1,024 elements, int64 | 1,073.8 | 263.9 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| trace | 32 × 32 | 1,328.2 | 326.0 | 4.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,737.8 | 426.5 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.6 | 186.4 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 791.8 | 194.0 | 4.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,405.5 | 1,077.3 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,443.4 | 1,574.2 | 4.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,700.0 | 1,390.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,850.0 | 4.11× faster |
| array equiv | 3 elements | 2,070.0 | 503.8 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,800.0 | 4.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 410.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.4 | 314.1 | 4.13× faster |
| positive | 1,024 elements | 824.7 | 199.4 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 2,900.0 | 4.14× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,325.0 | 320.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.0 | 331.3 | 4.14× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,293.0 | 2,483.0 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,670.0 | 885.0 | 4.15× faster |
| integer operator.add | 1,024 elements, int64 | 1,204.8 | 290.5 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.6 | 313.3 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,658.2 | 1,121.5 | 4.15× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,289.7 | 310.0 | 4.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,729.5 | 1,856.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,250.0 | 300.0 | 4.17× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,730.5 | 415.0 | 4.17× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,236.6 | 296.5 | 4.17× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,751.3 | 898.5 | 4.18× faster |
| Output reuse: equal | 8 × 3, float64 | 673.8 | 161.3 | 4.18× faster |
| cross | 1,024 × 3 | 25,953.5 | 6,208.8 | 4.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.5 | 342.2 | 4.18× faster |
| squared length | 128 values, stepped bool | 329.0 | 78.7 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 2,700.0 | 4.19× faster |
| eye | 2 × 2 | 1,439.5 | 343.7 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,550.0 | 1,800.0 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 813.0 | 193.8 | 4.20× faster |
| amin | 1,024 elements | 1,612.7 | 384.3 | 4.20× faster |
| Output reuse: positive | 512 × 3, float64 | 969.7 | 230.8 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,855.5 | 1,393.4 | 4.20× faster |
| operator.right shift | 3 elements | 475.0 | 113.0 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 763.0 | 181.5 | 4.20× faster |
| Array method: any | 3 elements | 1,512.0 | 359.3 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 753.1 | 178.8 | 4.21× faster |
| integer operator.add | 3 elements, int64 | 460.7 | 109.3 | 4.22× faster |
| operator.xor | 3 elements | 474.4 | 112.4 | 4.22× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,300.0 | 2,200.0 | 4.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,712.2 | 641.5 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 469.4 | 110.8 | 4.24× faster |
| copy | 1,024 elements | 921.5 | 217.5 | 4.24× faster |
| 2D vector addition | existing row, tuple as left operand | 759.5 | 179.2 | 4.24× faster |
| flatnonzero | 3 elements | 1,197.5 | 282.5 | 4.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 331.2 | 78.1 | 4.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,740.0 | 410.0 | 4.24× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,002.2 | 6,126.1 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.2 | 313.3 | 4.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,890.5 | 1,386.2 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.1 | 307.0 | 4.25× faster |
| int64 | scalar 3 | 370.0 | 87.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.5 | 308.6 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 339.1 | 79.7 | 4.25× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,600.0 | 3,900.0 | 4.26× faster |
| operator.left shift | 3 elements | 474.4 | 111.4 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,150.0 | 4.26× faster |
| integer operator.multiply | 3 elements, int64 | 465.2 | 109.1 | 4.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.0 | 415.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| integer operator.less equal | 3 elements, int64 | 466.8 | 109.4 | 4.27× faster |
| diff | 1,024 elements | 3,001.0 | 703.2 | 4.27× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,650.0 | 3,900.0 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 340.6 | 79.7 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.6 | 307.8 | 4.27× faster |
| interp.unordered | 3 elements | 1,028.0 | 240.5 | 4.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.2 | 154.3 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,287.9 | 534.4 | 4.28× faster |
| integer operator.not equal | 3 elements, int64 | 468.8 | 109.4 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,100.0 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,862.5 | 1,366.7 | 4.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,569.5 | 1,065.2 | 4.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 335.2 | 78.1 | 4.29× faster |
| integer operator.greater | 3 elements, int64 | 469.2 | 109.3 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,190.0 | 510.0 | 4.29× faster |
| divmod | 3 elements | 1,173.6 | 273.2 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 775.3 | 180.4 | 4.30× faster |
| integer operator.less | 3 elements, int64 | 480.5 | 111.8 | 4.30× faster |
| vstack | 3 elements | 2,360.5 | 549.2 | 4.30× faster |
| integer operator.equal | 3 elements, int64 | 472.0 | 109.8 | 4.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,699.2 | 1,093.0 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 762.8 | 177.2 | 4.30× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,823.3 | 888.0 | 4.31× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,500.0 | 3,600.0 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.4 | 295.3 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.4 | 248.4 | 4.32× faster |
| copysign | 1,024 elements | 2,911.8 | 673.5 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 296.9 | 4.32× faster |
| interp | 3 elements | 1,046.0 | 241.7 | 4.33× faster |
| integer true divide | 3 elements, int64 | 1,012.4 | 233.9 | 4.33× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 3,500.0 | 4.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,491.8 | 344.5 | 4.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 661.7 | 152.8 | 4.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 713.0 | 164.5 | 4.33× faster |
| integer operator.subtract | 3 elements, int64 | 473.4 | 109.2 | 4.34× faster |
| identity | 2 × 2 | 1,710.5 | 394.5 | 4.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 678.2 | 156.0 | 4.35× faster |
| integer operator.greater equal | 3 elements, int64 | 473.9 | 109.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| identity | 32 × 32 | 2,178.8 | 499.3 | 4.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 687.8 | 157.5 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,341.0 | 307.0 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.3 | 246.9 | 4.37× faster |
| count nonzero | 128 values, packed bool | 310.7 | 71.0 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,343.0 | 306.3 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 814.7 | 185.8 | 4.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.0 | 248.8 | 4.39× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 335.9 | 76.6 | 4.39× faster |
| integer divide | 3 elements, int64 | 994.7 | 226.7 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 5,100.0 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,400.0 | 5,100.0 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,450.0 | 5,100.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 950.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,165.0 | 1,390.0 | 4.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.0 | 960.0 | 4.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,166.0 | 262.5 | 4.44× faster |
| Output reuse: less | 8 × 3, float64 | 666.7 | 150.0 | 4.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,472.3 | 331.2 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,389.8 | 312.5 | 4.45× faster |
| trace | 1 × 3 | 1,292.5 | 290.5 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 806.7 | 181.3 | 4.45× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 326.6 | 73.4 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,665.2 | 598.4 | 4.45× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,409.7 | 316.5 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 3D vector addition | existing row, tuple as left operand | 800.8 | 179.7 | 4.46× faster |
| Output reuse: greater | 8 × 3, float64 | 649.0 | 145.5 | 4.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 497.5 | 111.4 | 4.47× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,100.0 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,147.7 | 256.3 | 4.48× faster |
| integer positive | 1,024 elements, int64 | 896.5 | 200.1 | 4.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 5,100.0 | 4.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,401.2 | 311.7 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,673.4 | 594.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,157.0 | 257.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 789.6 | 175.3 | 4.50× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,160.0 | 257.5 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 817.4 | 181.3 | 4.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,385.0 | 750.0 | 4.51× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,235.6 | 273.7 | 4.51× faster |
| operator.xor | 1,024 elements | 1,210.2 | 267.8 | 4.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 239.1 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 815.2 | 179.9 | 4.53× faster |
| vstack | 1,024 elements | 3,409.5 | 752.2 | 4.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,242.2 | 935.9 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,150.0 | 5,100.0 | 4.54× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,388.5 | 305.5 | 4.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,200.0 | 4.55× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,095.5 | 900.0 | 4.55× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,614.3 | 794.2 | 4.55× faster |
| degrees | 1,024 elements | 1,985.0 | 436.0 | 4.55× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,578.8 | 2,103.5 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,116.4 | 4,852.0 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,250.0 | 5,100.0 | 4.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 5,000.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,970.0 | 2,180.0 | 4.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,196.9 | 261.7 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,495.0 | 980.0 | 4.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,950.0 | 5,000.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,466.8 | 5,316.0 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,154.7 | 250.8 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,150.0 | 900.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.7 | 239.1 | 4.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,178.1 | 253.9 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,050.0 | 1,300.0 | 4.65× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,459.5 | 313.0 | 4.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,520.0 | 540.0 | 4.67× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,016.0 | 646.2 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,175.0 | 251.6 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,153.1 | 246.9 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,193.4 | 255.1 | 4.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,243.7 | 265.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,390.0 | 935.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,186.7 | 252.7 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 5,000.0 | 4.70× faster |
| rad2deg | 1,024 elements | 2,019.0 | 429.5 | 4.70× faster |
| matmul | 3 elements | 887.2 | 188.5 | 4.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,590.0 | 550.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,700.0 | 4,800.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,150.0 | 1,300.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,150.0 | 1,300.0 | 4.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,817.0 | 595.3 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,177.0 | 248.4 | 4.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,510.0 | 740.0 | 4.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 19,450.0 | 4,100.0 | 4.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,549.5 | 326.5 | 4.75× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 26,634.4 | 5,608.8 | 4.75× faster |
| in-place bitwise xor | 3 elements | 950.0 | 200.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,450.0 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,216.0 | 255.5 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 814.5 | 171.0 | 4.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,134.0 | 4,646.9 | 4.76× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 70,972.8 | 14,895.7 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,531.0 | 530.0 | 4.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,400.0 | 4,900.0 | 4.78× faster |
| determinant | 32 × 32 | 10,718.5 | 2,244.2 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,950.0 | 4,800.0 | 4.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,989.7 | 832.3 | 4.79× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,773.4 | 4,541.0 | 4.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,236.7 | 257.8 | 4.80× faster |
| isposinf | 1,024 elements | 3,086.0 | 642.7 | 4.80× faster |
| Arguments: fromiter count | 512 Python integers | 8,710.0 | 1,810.0 | 4.81× faster |
| prod | 1,024 elements | 2,540.5 | 527.7 | 4.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,818.0 | 792.6 | 4.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,055.0 | 1,670.0 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,246.1 | 258.2 | 4.83× faster |
| moveaxis | 1 × 3 | 2,455.5 | 508.7 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,550.0 | 1,975.0 | 4.84× faster |
| full | 3 elements | 870.7 | 180.0 | 4.84× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,912.1 | 4,526.2 | 4.84× faster |
| Output reuse: round | 512 × 3, float64 | 1,690.0 | 349.0 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,496.9 | 4,644.1 | 4.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,578.5 | 325.8 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| linalg.det | 32 × 32 | 11,025.5 | 2,267.3 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,685.8 | 4,044.3 | 4.87× faster |
| full like | 3 elements | 1,150.5 | 236.2 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,653.1 | 544.5 | 4.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,115.6 | 4,538.3 | 4.87× faster |
| unique: return index | 512 elements | 15,720.0 | 3,225.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.0 | 4,600.0 | 4.89× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,255.0 | 13,339.0 | 4.89× faster |
| moveaxis | 16 × 64 | 2,525.0 | 515.0 | 4.90× faster |
| vecdot | 3 elements | 891.7 | 181.5 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,455.5 | 4,562.9 | 4.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,581.6 | 1,946.5 | 4.92× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,332.0 | 4,326.6 | 4.93× faster |
| all | 1,024 elements | 3,448.9 | 697.9 | 4.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,250.0 | 4,500.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 1,900.0 | 4.95× faster |
| stack | 1,024 elements | 3,178.2 | 639.6 | 4.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,499.2 | 1,106.2 | 4.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,450.0 | 1,900.0 | 4.97× faster |
| full like | 1,024 elements | 1,439.5 | 289.3 | 4.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 920.0 | 4.99× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,222.2 | 2,048.5 | 4.99× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,407.0 | 1,683.2 | 4.99× faster |
| in-place bitwise and | 3 elements | 999.9 | 200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 700.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| integer operator.positive | 1,024 elements, int64 | 942.8 | 188.5 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,865.6 | 771.9 | 5.01× faster |
| full | 1,024 elements | 1,162.0 | 231.5 | 5.02× faster |
| right shift | 1,024 elements | 1,874.9 | 373.3 | 5.02× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,151.2 | 826.0 | 5.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,745.5 | 545.8 | 5.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 4,600.0 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,986.7 | 4,550.8 | 5.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,494.9 | 1,282.8 | 5.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 1,500.0 | 5.07× faster |
| around | 1,024 elements | 1,733.7 | 342.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,907.5 | 375.0 | 5.09× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.2 | 145.5 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,639.1 | 321.9 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,800.0 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Array protocol: repr | 1,024 int64 elements | 31,686.0 | 6,181.6 | 5.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,023.0 | 4,685.9 | 5.13× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,700.2 | 3,836.8 | 5.13× faster |
| searchsorted | 3 elements | 1,043.3 | 203.0 | 5.14× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,710.0 | 1,500.0 | 5.14× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,095.7 | 212.8 | 5.15× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,850.0 | 2,300.0 | 5.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,767.6 | 1,119.1 | 5.15× faster |
| Output reuse: mean | 512 × 3, float64 | 10,330.7 | 2,003.0 | 5.16× faster |
| flatnonzero | 1,024 elements | 5,140.2 | 996.0 | 5.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,844.9 | 4,426.2 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,787.8 | 1,506.7 | 5.17× faster |
| hstack | 1,024 elements | 2,326.4 | 449.3 | 5.18× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 21,491.2 | 4,144.8 | 5.19× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 21,378.3 | 4,122.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 750.0 | 5.20× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,496.7 | 11,055.0 | 5.20× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,865.2 | 1,127.0 | 5.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 739.2 | 141.8 | 5.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 746.5 | 143.2 | 5.21× faster |
| nonzero | 1,024 elements | 4,755.2 | 912.0 | 5.21× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 21,731.7 | 4,167.0 | 5.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,407.8 | 4,293.0 | 5.22× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,265.0 | 817.0 | 5.22× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 18,630.4 | 3,566.3 | 5.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,655.1 | 316.8 | 5.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,550.0 | 4,500.0 | 5.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,552.3 | 4,308.2 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,170.7 | 223.4 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,700.0 | 4,324.6 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| broadcast to | 1,024 elements | 2,360.7 | 449.5 | 5.25× faster |
| broadcast to | 3 elements | 2,372.8 | 451.3 | 5.26× faster |
| meshgrid | two 32-element vectors | 13,413.5 | 2,549.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| Arguments: index range | 512 × 3, float64 | 29,580.0 | 5,610.0 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,696.1 | 4,301.2 | 5.28× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,135.7 | 14,037.5 | 5.28× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 21,347.2 | 4,036.3 | 5.29× faster |
| fromiter | 1,024 elements | 17,996.5 | 3,402.5 | 5.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,910.0 | 550.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| where | 3 elements | 955.6 | 180.1 | 5.31× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,378.3 | 4,402.3 | 5.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 800.0 | 5.31× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,179.7 | 3,607.2 | 5.32× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 793.5 | 149.2 | 5.32× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 18,686.9 | 3,512.9 | 5.32× faster |
| round | 1,024 elements | 1,540.7 | 289.6 | 5.32× faster |
| Arguments: index range | 8 × 3, float64 | 2,368.5 | 444.5 | 5.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 715.3 | 134.2 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: unique equal nan | 512 elements | 13,935.0 | 2,610.0 | 5.34× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,300.0 | 5.35× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,858.9 | 3,518.7 | 5.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,725.5 | 507.7 | 5.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,889.5 | 1,096.9 | 5.37× faster |
| fabs | 1,024 elements | 2,683.2 | 499.3 | 5.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 795.2 | 147.8 | 5.38× faster |
| repeat | 3 elements | 1,086.5 | 201.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| hypot | 1,024 elements | 5,308.9 | 978.8 | 5.42× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,700.0 | 2,700.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 16,291.3 | 2,981.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 916.0 | 167.5 | 5.47× faster |
| broadcast shapes | 1,024 elements | 1,424.7 | 259.2 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Array method: mean | 1,024 elements | 2,776.3 | 504.5 | 5.50× faster |
| integer operator.true divide | 3 elements, int64 | 1,043.4 | 188.8 | 5.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.4 | 1,044.5 | 5.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,856.3 | 693.0 | 5.56× faster |
| ravel multi index | 3 elements | 1,455.0 | 261.2 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| random.randint | 1,024 elements | 12,002.5 | 2,143.0 | 5.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,805.0 | 2,280.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| broadcast shapes | 3 elements | 1,451.2 | 256.7 | 5.65× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| take | 3 elements | 1,016.5 | 179.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.0 | 450.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,700.0 | 5.67× faster |
| operator.right shift | 1,024 elements | 2,104.0 | 370.9 | 5.67× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,062.0 | 715.2 | 5.68× faster |
| indices | 32 × 32 | 4,121.3 | 720.5 | 5.72× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,064.0 | 3,846.5 | 5.74× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 803.8 | 140.0 | 5.74× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,401.5 | 243.5 | 5.76× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 757.0 | 131.5 | 5.76× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 757.7 | 131.5 | 5.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,150.0 | 2,800.0 | 5.77× faster |
| 2D vector cross product | pre-existing rows | 484.0 | 83.9 | 5.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,050.0 | 2,600.0 | 5.79× faster |
| interp | 1,024 elements | 8,033.8 | 1,386.8 | 5.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,445.0 | 2,320.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| left shift | 1,024 elements | 1,586.3 | 272.7 | 5.82× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,024.0 | 2,924.2 | 5.82× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 157,097.2 | 26,898.7 | 5.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,850.0 | 2,700.0 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,974.6 | 677.0 | 5.87× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,949.3 | 672.5 | 5.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,970.0 | 12,210.0 | 5.89× faster |
| zeros like: dtype=int | 8 elements | 1,180.0 | 200.0 | 5.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 699.8 | 118.0 | 5.93× faster |
| argmin | 3 elements | 1,060.0 | 178.5 | 5.94× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,781.5 | 468.0 | 5.94× faster |
| argsort | 3 elements, non-monotonic | 1,265.0 | 212.3 | 5.96× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,600.0 | 5.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,270.3 | 380.5 | 5.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.5 | 947.3 | 5.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,985.0 | 500.0 | 5.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,790.0 | 12,190.0 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,843.8 | 643.4 | 5.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 150.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,509.0 | 750.8 | 6.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 2,700.0 | 6.04× faster |
| sum | 1,024 elements | 1,687.0 | 279.2 | 6.04× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,320.0 | 3,030.0 | 6.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,445.0 | 10,800.0 | 6.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,429.7 | 894.9 | 6.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,905.5 | 3,935.8 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,144.5 | 1,009.4 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,074.2 | 668.4 | 6.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,305.0 | 540.0 | 6.12× faster |
| array | 1,024 elements | 36,210.0 | 5,905.7 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,298.8 | 374.2 | 6.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,836.8 | 2,088.0 | 6.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,584.8 | 257.0 | 6.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| zeros like: dtype=bool | 8 elements | 1,175.0 | 190.0 | 6.18× faster |
| argmax | 3 elements | 1,164.7 | 188.0 | 6.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,135.0 | 990.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,588.7 | 256.2 | 6.20× faster |
| Output reuse: radians | 512 × 3, float64 | 2,706.3 | 436.2 | 6.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,564.8 | 251.6 | 6.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,602.0 | 257.0 | 6.23× faster |
| Output reuse: stack | 8 × 3, float64 | 2,800.3 | 448.7 | 6.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,414.1 | 865.6 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,905.0 | 1,740.0 | 6.27× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 18,182.6 | 2,901.0 | 6.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,550.0 | 2,800.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,900.0 | 6.28× faster |
| stack | 3 elements | 2,350.2 | 373.1 | 6.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,450.0 | 1,500.0 | 6.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,564.1 | 247.7 | 6.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,383.6 | 1,010.2 | 6.32× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 450.0 | 6.33× faster |
| expand dims | 3 elements | 1,516.0 | 238.2 | 6.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,846.0 | 1,232.0 | 6.37× faster |
| Output reuse: stack | 512 × 3, float64 | 7,532.0 | 1,182.5 | 6.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,509.8 | 237.0 | 6.37× faster |
| Array method: sum | 3 elements | 630.4 | 98.8 | 6.38× faster |
| expand dims | 1,024 elements | 1,545.0 | 241.7 | 6.39× faster |
| operator.left shift | 1,024 elements | 1,690.6 | 263.5 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,150.0 | 800.0 | 6.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 450.0 | 6.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 200.0 | 6.45× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,498.0 | 3,323.5 | 6.47× faster |
| ones | 1,024 elements | 1,209.9 | 187.0 | 6.47× faster |
| around | 3 elements | 1,200.7 | 185.5 | 6.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 2,700.0 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,850.0 | 2,900.0 | 6.50× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 182,952.8 | 28,145.0 | 6.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,750.0 | 3,800.0 | 6.51× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,537.5 | 385.5 | 6.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,966.2 | 602.5 | 6.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| take | 1,024 elements | 4,509.0 | 678.2 | 6.65× faster |
| operator.matmul | 3 elements | 886.8 | 133.2 | 6.66× faster |
| meshgrid | two 3-element vectors | 11,855.7 | 1,779.0 | 6.66× faster |
| argwhere | 1,024 elements | 7,327.6 | 1,099.4 | 6.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 741.4 | 110.9 | 6.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,600.0 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,260.0 | 10,045.0 | 6.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| Array method: any | 1,024 elements | 2,553.5 | 374.3 | 6.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,850.0 | 2,900.0 | 6.84× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| Array method: mean | 3 elements | 2,332.8 | 338.7 | 6.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,765.0 | 4,175.0 | 6.89× faster |
| zeros like: dtype=float | 512 elements | 1,380.0 | 200.0 | 6.90× faster |
| zeros like: dtype=int | 512 elements | 1,415.0 | 205.0 | 6.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,750.0 | 3,000.0 | 6.92× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,600.0 | 6.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,235.0 | 610.0 | 6.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 717.2 | 103.1 | 6.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,150.0 | 3,900.0 | 6.96× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,083.3 | 299.0 | 6.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,600.0 | 660.0 | 6.97× faster |
| deg2rad | 1,024 elements | 2,127.2 | 304.8 | 6.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,869.5 | 983.2 | 6.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,901.6 | 986.7 | 6.99× faster |
| radians | 1,024 elements | 2,014.7 | 288.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,495.7 | 928.1 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| cos | 1,024 elements | 4,240.5 | 605.3 | 7.01× faster |
| ravel multi index | 1,024 elements | 6,547.5 | 934.2 | 7.01× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,140.0 | 590.0 | 7.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,321.5 | 473.0 | 7.02× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 742.2 | 105.5 | 7.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,331.3 | 471.7 | 7.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,320.0 | 470.0 | 7.06× faster |
| split | 1,024 elements | 7,483.7 | 1,057.0 | 7.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,700.0 | 240.0 | 7.08× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 743.7 | 104.7 | 7.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,576.2 | 221.9 | 7.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,950.0 | 1,400.0 | 7.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,240.5 | 877.5 | 7.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,385.0 | 475.0 | 7.13× faster |
| sin | 1,024 elements | 4,196.5 | 588.0 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 743.8 | 103.9 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| array split | 1,024 elements | 6,925.0 | 962.5 | 7.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,390.0 | 470.0 | 7.21× faster |
| Output reuse: amin | 8 × 3, float64 | 2,235.7 | 309.3 | 7.23× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,560.0 | 630.0 | 7.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 724.2 | 100.0 | 7.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,340.0 | 460.0 | 7.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,680.0 | 920.0 | 7.26× faster |
| ones like | 1,024 elements | 1,661.7 | 228.2 | 7.28× faster |
| indices | 2 × 2 | 2,561.3 | 350.8 | 7.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,450.0 | 880.0 | 7.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,587.1 | 216.4 | 7.33× faster |
| split | 3 elements | 6,586.7 | 896.0 | 7.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,140.0 | 560.0 | 7.39× faster |
| Output reuse: amax | 8 × 3, float64 | 2,261.5 | 305.2 | 7.41× faster |
| inner | 3 elements | 971.5 | 131.0 | 7.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 350.0 | 7.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,024.8 | 806.5 | 7.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,050.0 | 3,200.0 | 7.52× faster |
| array split | 3 elements | 5,950.3 | 791.5 | 7.52× faster |
| Arguments: take clip | 512 × 3, float64 | 6,315.0 | 840.0 | 7.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 317,065.0 | 42,115.0 | 7.53× faster |
| Output reuse: prod | 512 × 3, float64 | 6,762.2 | 897.0 | 7.54× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 12,388.0 | 1,631.3 | 7.59× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,179.2 | 813.5 | 7.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,085.0 | 800.0 | 7.61× faster |
| zeros like: dtype=float | 8 elements | 1,370.0 | 180.0 | 7.61× faster |
| ones like | 3 elements | 1,338.0 | 175.5 | 7.62× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,338.5 | 2,404.7 | 7.63× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,678.0 | 610.5 | 7.66× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,602.0 | 208.7 | 7.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,200.0 | 7.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,338.3 | 303.9 | 7.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,750.0 | 3,200.0 | 7.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.0 | 550.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| round | 3 elements | 1,069.7 | 137.4 | 7.79× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,370.3 | 3,254.5 | 7.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,695.0 | 600.0 | 7.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,870.7 | 876.3 | 7.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,550.0 | 580.0 | 7.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,883.6 | 1,002.0 | 7.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| zeros like | 1,024 elements | 1,406.6 | 178.3 | 7.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,913.7 | 1,000.0 | 7.91× faster |
| Arguments: interp period | 8 elements | 11,059.5 | 1,394.5 | 7.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,550.3 | 824.8 | 7.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,078.7 | 261.0 | 7.96× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: std | 512 × 3, float64 | 29,693.0 | 3,674.0 | 8.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,200.0 | 8.09× faster |
| ones | 3 elements | 956.7 | 117.2 | 8.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,045.5 | 250.5 | 8.17× faster |
| prod | 3 elements | 1,370.8 | 166.5 | 8.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| linspace: dtype=int64 | 8 samples | 6,040.0 | 730.0 | 8.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| cumsum | 3 elements | 1,696.0 | 202.7 | 8.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 400.0 | 8.38× faster |
| dot | 3 elements | 703.3 | 83.7 | 8.40× faster |
| 2D vector dot product | pre-existing rows | 700.6 | 83.2 | 8.42× faster |
| 3D vector dot product | pre-existing rows | 707.4 | 83.8 | 8.44× faster |
| linspace | 1,024 elements | 6,052.1 | 715.5 | 8.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,660.0 | 550.0 | 8.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,780.0 | 210.0 | 8.48× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,104.5 | 248.2 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,807.4 | 914.8 | 8.53× faster |
| hstack | 3 elements | 1,604.1 | 187.5 | 8.56× faster |
| clip | 3 elements | 2,022.8 | 236.0 | 8.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| outer | 3 elements | 2,219.8 | 257.2 | 8.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| diagflat | 32 elements | 5,002.5 | 577.0 | 8.67× faster |
| Output reuse: sum | 8 × 3, float64 | 2,093.2 | 240.8 | 8.69× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,709.2 | 196.2 | 8.71× faster |
| mean | 1,024 elements | 3,152.7 | 361.7 | 8.72× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 35,812.7 | 4,105.8 | 8.72× faster |
| zeros like | 3 elements | 1,131.2 | 129.6 | 8.73× faster |
| repeat | 1,024 elements | 6,875.2 | 784.8 | 8.76× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,005.0 | 3,078.0 | 8.77× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,114.2 | 240.2 | 8.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| Output reuse: var | 512 × 3, float64 | 28,767.8 | 3,242.0 | 8.87× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,685.0 | 3,345.0 | 8.87× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,570.0 | 3,330.0 | 8.88× faster |
| random.uniform | 3 elements | 2,103.0 | 236.2 | 8.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 600.0 | 8.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,502.3 | 392.3 | 8.93× faster |
| Output reuse: round | 8 × 3, float64 | 1,109.5 | 124.2 | 8.93× faster |
| tile | 1,024 elements | 3,304.8 | 368.7 | 8.96× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 202.0 | 9.06× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 731.8 | 80.5 | 9.09× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,712.5 | 1,837.5 | 9.10× faster |
| isneginf | 3 elements | 1,604.2 | 176.0 | 9.11× faster |
| Arguments: std correction | 512 × 3, float64 | 29,540.0 | 3,235.0 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| interp.periodic | 3 elements | 11,098.0 | 1,210.3 | 9.17× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,369.7 | 258.3 | 9.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,048.2 | 114.0 | 9.19× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,890.0 | 421.8 | 9.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,270.0 | 570.0 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,411.8 | 365.2 | 9.34× faster |
| nansum | 1,024 elements, finite/NaN | 9,702.5 | 1,033.5 | 9.39× faster |
| ptp | 3 elements | 2,446.3 | 260.5 | 9.39× faster |
| Output reuse: prod | 8 × 3, float64 | 2,083.7 | 221.5 | 9.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,110.0 | 540.0 | 9.46× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 767.3 | 81.0 | 9.47× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,140.0 | 3,360.0 | 9.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| Arguments: var correction | 512 × 3, float64 | 28,345.0 | 2,955.0 | 9.59× faster |
| unique: return index | 8 elements | 5,430.0 | 565.0 | 9.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,860.0 | 2,985.0 | 9.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| any | 3 elements | 2,170.7 | 223.0 | 9.73× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,791.8 | 184.0 | 9.74× faster |
| linspace: dtype=float64 | 8 samples | 5,260.0 | 540.0 | 9.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,321.1 | 1,569.5 | 9.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,824.0 | 186.2 | 9.80× faster |
| tan | 1,024 elements | 6,170.0 | 627.5 | 9.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,177.2 | 220.0 | 9.90× faster |
| squared length | 16,384 values, stepped bool | 7,221.0 | 729.3 | 9.90× faster |
| diagflat | 3 elements | 4,517.5 | 455.7 | 9.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,798.3 | 181.0 | 9.94× faster |
| cumprod | 3 elements | 1,481.9 | 148.3 | 9.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,350.0 | 3,020.0 | 10.05× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,259.0 | 223.8 | 10.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,640.2 | 260.0 | 10.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,450.8 | 1,423.0 | 10.16× faster |
| amin | 3 elements | 1,312.5 | 129.2 | 10.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,315.0 | 520.0 | 10.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,700.0 | 2,400.0 | 10.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,025.0 | 390.0 | 10.32× faster |
| arccos | 1,024 elements | 6,536.7 | 632.9 | 10.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,898.4 | 280.5 | 10.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| amax | 3 elements | 1,322.0 | 127.5 | 10.37× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,240.0 | 215.0 | 10.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,700.0 | 5,245.0 | 10.43× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,655.0 | 2,740.0 | 10.46× faster |
| Output reuse: take | 512 × 3, float64 | 6,212.3 | 593.3 | 10.47× faster |
| Output reuse: clip | 8 × 3, float64 | 2,265.5 | 215.5 | 10.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 2,400.0 | 10.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 350.0 | 10.57× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,892.7 | 367.0 | 10.61× faster |
| var | 1,024 elements | 12,335.8 | 1,163.0 | 10.61× faster |
| Arguments: unique options | 512 elements | 34,035.0 | 3,180.0 | 10.70× faster |
| 3D vector squared length | pre-existing rows | 784.7 | 73.2 | 10.72× faster |
| 2D vector squared length | pre-existing rows | 774.4 | 72.0 | 10.76× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,150.0 | 570.0 | 10.79× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,955.0 | 5,085.0 | 10.81× faster |
| linspace: dtype=bool | 8 samples | 5,770.0 | 530.0 | 10.89× faster |
| squared length | 3 elements | 786.5 | 72.2 | 10.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,833.7 | 168.0 | 10.91× faster |
| sum | 3 elements | 1,349.9 | 123.6 | 10.92× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,055.0 | 370.0 | 10.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,086.7 | 1,554.7 | 10.99× faster |
| Output reuse: all | 8 × 3, float64 | 2,345.5 | 213.0 | 11.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,295.0 | 480.0 | 11.03× faster |
| unique: axis=0, return counts | 512 × 2 | 227,740.0 | 20,585.0 | 11.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,991.0 | 270.3 | 11.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,775.0 | 5,040.0 | 11.07× faster |
| std | 1,024 elements | 13,282.0 | 1,196.8 | 11.10× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 54,820.0 | 4,910.0 | 11.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,200.0 | 11.17× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,602.7 | 232.3 | 11.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,015.6 | 1,505.5 | 11.30× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,883.5 | 430.5 | 11.34× faster |
| Output reuse: any | 8 × 3, float64 | 2,336.5 | 205.7 | 11.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,050.0 | 5,100.0 | 11.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,795.0 | 5,130.0 | 11.46× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,985.7 | 260.5 | 11.46× faster |
| Output reuse: all | 512 × 3, float64 | 10,058.8 | 876.5 | 11.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,471.9 | 1,607.8 | 11.49× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 4,700.0 | 11.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,209.8 | 1,493.4 | 11.52× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 4,600.0 | 11.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,440.0 | 210.0 | 11.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,530.0 | 5,020.0 | 11.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,220.0 | 5,055.0 | 11.72× faster |
| isposinf | 3 elements | 2,121.5 | 181.0 | 11.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 1,150.0 | 11.74× faster |
| linspace: retstep=True | 8 samples | 4,660.0 | 395.0 | 11.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,879.8 | 158.8 | 11.84× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,500.0 | 2,050.0 | 11.95× faster |
| unique: axis=0, return index | 512 × 2 | 243,705.0 | 20,390.0 | 11.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,825.0 | 235.2 | 12.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,350.0 | 1,100.0 | 12.14× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,248.2 | 265.0 | 12.26× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,775.3 | 226.2 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,640.0 | 1,350.0 | 12.33× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,126.8 | 253.2 | 12.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,400.0 | 2,200.0 | 12.45× faster |
| linspace: endpoint=False | 8 samples | 4,490.0 | 360.0 | 12.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,752.7 | 300.0 | 12.51× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,553.5 | 122.5 | 12.68× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,801.6 | 298.4 | 12.74× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.0 | 1,800.0 | 12.83× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 272,375.0 | 21,210.0 | 12.84× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,680.3 | 285.2 | 12.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| mean | 3 elements | 2,646.5 | 200.8 | 13.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,289.5 | 247.3 | 13.30× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 1,800.0 | 13.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,950.0 | 520.0 | 13.37× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,488.7 | 260.3 | 13.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 1,100.0 | 13.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,944.9 | 887.9 | 13.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 1,100.0 | 13.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,145.0 | 1,560.0 | 13.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,355.0 | 1,490.0 | 13.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,049.2 | 882.0 | 13.66× faster |
| unravel index | 1,024 elements | 15,404.5 | 1,125.5 | 13.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,676.0 | 2,309.0 | 13.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,519.8 | 256.3 | 13.73× faster |
| tile | 3 elements | 2,756.8 | 200.2 | 13.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,228.5 | 160.5 | 13.88× faster |
| Array method: all | 3 elements | 1,357.5 | 97.7 | 13.89× faster |
| any | 1,024 elements | 3,252.8 | 230.5 | 14.11× faster |
| random.seed | seed value | 1,414.3 | 100.2 | 14.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,515.0 | 1,450.0 | 14.15× faster |
| sum | 128 values, packed bool | 2,555.0 | 180.2 | 14.18× faster |
| distance | 3 elements | 1,981.8 | 139.1 | 14.25× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,687.0 | 679.7 | 14.25× faster |
| 3D vector length (norm) | pre-existing rows | 1,326.3 | 92.4 | 14.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,830.0 | 1,715.0 | 14.48× faster |
| 3D vector distance | pre-existing rows | 2,000.9 | 137.8 | 14.52× faster |
| linalg.norm | 3 elements | 1,326.8 | 91.3 | 14.53× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,070.0 | 210.0 | 14.62× faster |
| 3D vector squared distance | pre-existing rows | 1,301.4 | 88.2 | 14.76× faster |
| 2D vector distance | pre-existing rows | 2,002.2 | 135.6 | 14.77× faster |
| squared distance | 3 elements | 1,294.5 | 87.3 | 14.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,649.5 | 245.5 | 14.87× faster |
| 2D vector length (norm) | pre-existing rows | 1,347.6 | 89.9 | 14.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,355.0 | 3,880.0 | 15.04× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| argwhere | 3 elements | 2,294.3 | 149.6 | 15.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 400.0 | 15.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 400.0 | 15.37× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,490.0 | 3,780.0 | 15.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,195.0 | 3,820.0 | 15.50× faster |
| all | 3 elements | 2,171.7 | 140.0 | 15.51× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,727.3 | 237.0 | 15.73× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 199,067.2 | 12,605.3 | 15.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,912.5 | 120.8 | 15.83× faster |
| 2D vector squared distance | pre-existing rows | 1,345.9 | 85.0 | 15.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 800.0 | 15.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,665.0 | 230.0 | 15.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,800.0 | 800.0 | 16.00× faster |
| random.randint | 3 elements | 4,931.5 | 305.2 | 16.16× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 730,103.8 | 45,008.5 | 16.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,100.0 | 3,640.0 | 16.24× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,189.5 | 1,426.0 | 16.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,050.0 | 800.0 | 16.31× faster |
| in-place mod | 1,024 elements | 8,200.0 | 500.0 | 16.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,150.0 | 800.0 | 16.44× faster |
| determinant | 3 × 3 | 2,932.4 | 176.1 | 16.65× faster |
| linalg.det | 3 × 3 | 2,935.9 | 176.3 | 16.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 400.0 | 16.75× faster |
| roll | 1,024 elements | 7,960.5 | 474.5 | 16.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| unique | 1,024 elements | 13,597.0 | 768.6 | 17.69× faster |
| roll | 3 elements | 6,991.0 | 393.8 | 17.75× faster |
| Output reuse: any | 512 × 3, float64 | 9,340.2 | 523.5 | 17.84× faster |
| normalize | 3 elements | 2,176.9 | 121.6 | 17.90× faster |
| nanmin | 3 elements, finite/NaN | 3,024.7 | 167.5 | 18.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,156.6 | 228.9 | 18.16× faster |
| 3D vector normalization | pre-existing rows | 2,233.1 | 122.5 | 18.23× faster |
| Output reuse: mean | 8 × 3, float64 | 4,432.0 | 240.7 | 18.41× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,353.3 | 231.3 | 18.82× faster |
| 2D vector normalization | pre-existing rows | 2,256.6 | 119.2 | 18.93× faster |
| nanmax | 3 elements, finite/NaN | 3,045.5 | 159.0 | 19.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,500.0 | 600.0 | 19.17× faster |
| unique: return counts | 8 elements | 9,820.0 | 510.0 | 19.25× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,503.3 | 335.7 | 19.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,700.0 | 600.0 | 19.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,550.8 | 743.5 | 19.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,870.0 | 2,890.0 | 19.68× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,515.0 | 3,590.0 | 19.92× faster |
| Output reuse: var | 8 × 3, float64 | 10,853.5 | 544.5 | 19.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,050.0 | 599.9 | 20.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,520.7 | 224.2 | 20.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,539.5 | 225.0 | 20.18× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,344.8 | 314.2 | 20.19× faster |
| linspace | 3 elements | 4,851.5 | 236.1 | 20.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,500.0 | 600.0 | 20.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 80,260.0 | 3,790.0 | 21.18× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,198.2 | 289.0 | 21.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,315.0 | 710.0 | 21.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,100.0 | 820.0 | 22.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,100.0 | 2,480.0 | 22.22× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,450.0 | 3,540.0 | 22.44× faster |
| Output reuse: std | 8 × 3, float64 | 11,523.8 | 507.2 | 22.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,775.0 | 2,440.0 | 22.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,750.0 | 600.0 | 22.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,800.0 | 600.0 | 23.00× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 38,673.2 | 1,679.2 | 23.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,125.0 | 3,450.0 | 23.22× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,622.2 | 1,054.0 | 23.36× faster |
| nansum | 3 elements, finite/NaN | 4,163.2 | 175.5 | 23.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,630.8 | 234.5 | 24.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 500.0 | 24.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,888.8 | 446.0 | 24.41× faster |
| Array protocol: contains | 3 int64 elements | 1,662.1 | 67.9 | 24.48× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,430.0 | 2,380.0 | 24.97× faster |
| Arguments: unique equal nan | 8 elements | 9,880.8 | 393.2 | 25.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: unique options | 8 elements | 18,257.3 | 716.2 | 25.49× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,219.2 | 848.8 | 26.18× faster |
| Arguments: var correction | 8 × 3, float64 | 10,738.7 | 401.5 | 26.75× faster |
| unique: return counts | 512 elements | 13,025.0 | 480.0 | 27.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,552.5 | 412.0 | 28.04× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,882.2 | 171.5 | 28.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,897.0 | 365.0 | 29.85× faster |
| Arguments: std correction | 8 × 3, float64 | 11,384.3 | 362.0 | 31.45× faster |
| unique | 3 elements | 7,300.0 | 227.5 | 32.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,290.3 | 352.0 | 34.92× faster |
| isclose | 3 elements | 14,948.3 | 401.7 | 37.21× faster |
| sum | 16,384 values, packed bool | 15,201.3 | 367.0 | 41.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,809.0 | 904.0 | 47.36× faster |
| std | 3 elements | 11,125.0 | 226.2 | 49.18× faster |
| unique: axis=0, return index | 8 × 2 | 32,040.0 | 610.0 | 52.52× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 125,069.7 | 2,293.8 | 54.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,220.0 | 855.0 | 57.57× faster |
| var | 3 elements | 10,216.8 | 169.0 | 60.45× faster |
| unique: axis=0, return counts | 8 × 2 | 38,115.0 | 620.0 | 61.48× faster |
| allclose | 3 elements | 17,088.3 | 273.0 | 62.59× faster |
| cross | 3 elements | 16,874.0 | 131.3 | 128.51× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 34,622.0 | 266.7 | 129.82× faster |
| 3D vector cross product | pre-existing rows | 17,819.0 | 132.0 | 134.99× faster |
| Array protocol: repr | 3 int64 elements | 21,109.0 | 104.6 | 201.81× faster |
| coplanar | 4 points | 24,765.0 | 72.0 | 343.96× faster |
| coplanar | 1,024 points | 1,451,873.5 | 2,125.5 | 683.07× faster |
| get vector math | Python setting | — | 64.9 | — |
| set vector math | Python setting | — | 58.7 | — |
| vector math | Python setting | — | 1,274.1 | — |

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
