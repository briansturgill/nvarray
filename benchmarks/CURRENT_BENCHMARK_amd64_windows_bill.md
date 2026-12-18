# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-17 20:48 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2277/2291**
Output reuse at or above 2.0× NumPy: **212/272**
Median nvarray vs NumPy: **3.64× faster** · Average nvarray vs NumPy: **5.84× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 8,548.0 | 15,029.0 | 1.76× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,571.3 | 27,510.8 | 1.66× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 122,277.3 | 196,992.2 | 1.61× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,187.2 | 50,197.0 | 1.61× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 10,541.2 | 15,345.2 | 1.46× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 12,096.5 | 15,187.5 | 1.26× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,233.0 | 38,804.2 | 1.24× slower |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,873.5 | 3,048.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 90.7 | 93.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 91.0 | 93.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.3 | 93.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.9 | 52.4 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 91.7 | 92.5 | 1.01× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 74,206.7 | 74,420.7 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 52.3 | 51.7 | 1.01× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 24,302.9 | 23,965.8 | 1.01× faster |
| Array method: tobytes | 3 elements | 96.1 | 93.8 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,685.7 | 10,407.5 | 1.03× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,970.5 | 15,399.2 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 13,266.8 | 12,751.8 | 1.04× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,726.0 | 25,428.2 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,806.2 | 18,778.8 | 1.05× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,529.5 | 7,038.3 | 1.07× faster |
| arcsinh | 1,024 elements | 18,327.5 | 17,039.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,602.8 | 7,980.5 | 1.08× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,283.3 | 8,605.5 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,072.3 | 7,462.5 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,424.0 | 11,449.7 | 1.09× faster |
| log1p | 1,024 elements | 7,604.5 | 7,006.2 | 1.09× faster |
| Array method: tolist | 3 elements | 133.2 | 122.7 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,221.2 | 25,002.5 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 259.4 | 238.1 | 1.09× faster |
| log2 | 1,024 elements | 8,986.8 | 8,230.2 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 43,372.0 | 39,603.0 | 1.10× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,764.5 | 8,898.8 | 1.10× faster |
| log10 | 1,024 elements | 6,059.3 | 5,494.5 | 1.10× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,682.5 | 8,737.2 | 1.11× faster |
| expm1 | 1,024 elements | 6,499.3 | 5,821.0 | 1.12× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,334.7 | 15,448.2 | 1.12× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,634.5 | 5,906.8 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,795.5 | 79,942.8 | 1.12× faster |
| arcsin | 1,024 elements | 6,755.7 | 5,991.7 | 1.13× faster |
| sinh | 1,024 elements | 8,804.2 | 7,785.7 | 1.13× faster |
| log | 1,024 elements | 5,735.5 | 5,024.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,642.5 | 67,795.5 | 1.15× faster |
| sin out | 512 elements | 3,090.0 | 2,660.0 | 1.16× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,362.0 | 7,195.8 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,030.5 | 14,461.5 | 1.18× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 58,805.7 | 49,664.7 | 1.18× faster |
| negative | 1,024 elements | 704.2 | 592.4 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.0 | 113.5 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,220.3 | 58,053.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.2 | 176.5 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 334.7 | 278.6 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,554.5 | 46,197.0 | 1.20× faster |
| exp | 1,024 elements | 5,808.0 | 4,826.8 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 141.0 | 117.0 | 1.21× faster |
| Array method: transpose | 3 elements | 252.3 | 208.3 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,690.7 | 2,218.7 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 121,311.5 | 99,212.0 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,917.3 | 3,983.0 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 253.8 | 204.5 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 752.5 | 601.0 | 1.25× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,705.7 | 19,680.2 | 1.26× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 31,611.7 | 25,113.7 | 1.26× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,951.0 | 3,138.6 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,526.7 | 10,743.3 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,557.7 | 10,730.5 | 1.26× faster |
| arctan | 1,024 elements | 6,236.8 | 4,894.3 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 755.3 | 583.5 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,627.3 | 1,242.3 | 1.31× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,652.0 | 10,394.7 | 1.31× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,268.0 | 3,995.5 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 766.3 | 576.3 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 143.0 | 107.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.3 | 131.0 | 1.35× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 121,924.5 | 89,615.8 | 1.36× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 8,135.0 | 5,966.5 | 1.36× faster |
| Array method: reshape | 3 elements | 214.2 | 156.7 | 1.37× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,074.8 | 11,752.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| Array method: reshape | 1,024 elements | 215.4 | 157.2 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 121,787.7 | 88,688.7 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 821.5 | 593.5 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,326.3 | 11,523.7 | 1.42× faster |
| pow | 3 elements | 468.9 | 330.8 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,221.8 | 2,268.9 | 1.42× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,840.8 | 10,439.5 | 1.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 999.9 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| power | 3 elements | 474.8 | 326.1 | 1.46× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 59,565.2 | 40,750.2 | 1.46× faster |
| float64 | scalar 1,024 | 139.0 | 95.0 | 1.46× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,565.2 | 1,750.5 | 1.47× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 27,321.0 | 18,506.1 | 1.48× faster |
| float64 | scalar 3 | 140.0 | 94.8 | 1.48× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,917.0 | 20,859.4 | 1.48× faster |
| sqrt | 1,024 elements | 1,144.9 | 760.3 | 1.51× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 586.0 | 383.0 | 1.53× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,195.3 | 13,852.2 | 1.53× faster |
| ceil | 1,024 elements | 712.9 | 465.2 | 1.53× faster |
| floor | 1,024 elements | 718.8 | 467.2 | 1.54× faster |
| add | 3 elements | 421.0 | 272.2 | 1.55× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 31,368.3 | 20,172.5 | 1.56× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,664.5 | 17,645.2 | 1.57× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,552.7 | 13,743.1 | 1.57× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 514.2 | 327.0 | 1.57× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,194.7 | 758.2 | 1.58× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 604.7 | 382.8 | 1.58× faster |
| iterable | 3 elements | 132.7 | 84.0 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,900.0 | 1,835.0 | 1.58× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 120.0 | 1.58× faster |
| subtract | 3 elements | 413.4 | 260.6 | 1.59× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 508.3 | 318.3 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,935.3 | 1,208.0 | 1.60× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 571.5 | 356.5 | 1.60× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 27,517.3 | 17,160.8 | 1.60× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 5,742.8 | 3,557.8 | 1.61× faster |
| iterable | 1,024 elements | 134.0 | 83.0 | 1.61× faster |
| sqrt out | 512 elements | 780.0 | 480.0 | 1.62× faster |
| multiply | 3 elements | 420.9 | 258.7 | 1.63× faster |
| trunc | 1,024 elements | 810.3 | 497.5 | 1.63× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,395.8 | 851.5 | 1.64× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 529.2 | 322.7 | 1.64× faster |
| Array method: ravel | 1,024 elements | 150.2 | 91.0 | 1.65× faster |
| Array method: ravel | 3 elements | 149.9 | 90.4 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 1,007.5 | 598.7 | 1.68× faster |
| maximum | 1,024 elements | 808.0 | 477.9 | 1.69× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 512.5 | 302.5 | 1.69× faster |
| linalg.norm | 1,024 elements | 1,412.2 | 831.8 | 1.70× faster |
| fmin.different | 1,024 elements | 866.0 | 509.5 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 469.0 | 275.5 | 1.70× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 484.5 | 284.5 | 1.70× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 504.5 | 295.7 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 1,038.4 | 599.9 | 1.73× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 416,548.5 | 238,997.0 | 1.74× faster |
| zeros | 1,024 elements | 325.8 | 186.2 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| divide | 1,024 elements | 990.4 | 563.1 | 1.76× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,082.2 | 613.8 | 1.76× faster |
| fmax | 1,024 elements | 930.2 | 527.3 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 851.0 | 482.3 | 1.76× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,424.8 | 261,895.8 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| fmin | 1,024 elements | 963.3 | 539.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,554.3 | 1,428.8 | 1.79× faster |
| true divide | 1,024 elements | 986.7 | 550.2 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,555.1 | 1,415.2 | 1.81× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 480.3 | 264.8 | 1.81× faster |
| zeros | 3 elements | 188.3 | 103.3 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,454.8 | 8,465.5 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,452.3 | 1,887.9 | 1.83× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 447.0 | 244.3 | 1.83× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 493.2 | 269.0 | 1.83× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 42,739.3 | 23,250.0 | 1.84× faster |
| minimum | 1,024 elements | 888.8 | 483.2 | 1.84× faster |
| nvarray | 3 elements | 187.0 | 101.6 | 1.84× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,194.3 | 6,620.1 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 486.8 | 263.2 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| absolute | 1,024 elements | 708.7 | 382.2 | 1.85× faster |
| 3D vector addition | pre-existing rows | 455.8 | 245.6 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| logical and | 1,024 elements | 1,563.1 | 840.3 | 1.86× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,546.7 | 6,742.2 | 1.86× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,077.8 | 578.3 | 1.86× faster |
| empty | 3 elements | 184.2 | 98.3 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,067.5 | 4,300.3 | 1.88× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,882.3 | 8,438.0 | 1.88× faster |
| size | 3 elements | 248.0 | 131.7 | 1.88× faster |
| abs | 1,024 elements | 720.7 | 382.4 | 1.88× faster |
| 2D vector addition | pre-existing rows | 454.4 | 240.9 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,378.1 | 1,789.5 | 1.89× faster |
| normalize | 1,024 elements | 2,960.2 | 1,566.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,102.9 | 583.3 | 1.89× faster |
| Array method: min | 1,024 elements | 894.3 | 472.4 | 1.89× faster |
| size | 1,024 elements | 248.0 | 130.5 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,648.2 | 1,392.0 | 1.90× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 23,126.8 | 12,142.3 | 1.90× faster |
| integer remainder | 1,024 elements, int64 | 7,798.1 | 4,090.9 | 1.91× faster |
| isfinite | 1,024 elements | 783.2 | 410.5 | 1.91× faster |
| floor divide | 3 elements | 461.6 | 241.9 | 1.91× faster |
| Arguments: empty like shape | 8 × 3, float64 | 404.8 | 211.0 | 1.92× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 82,937.0 | 43,225.7 | 1.92× faster |
| integer mod | 1,024 elements, int64 | 7,857.5 | 4,095.0 | 1.92× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,695.1 | 22,240.1 | 1.92× faster |
| arcsinh | 3 elements | 486.3 | 252.5 | 1.93× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,656.5 | 1,379.0 | 1.93× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 484.0 | 251.2 | 1.93× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 942.8 | 489.0 | 1.93× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,404.0 | 1,246.3 | 1.93× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 469,095.8 | 242,903.2 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 764.8 | 396.0 | 1.93× faster |
| interp.periodic | 1,024 elements | 50,615.2 | 26,157.7 | 1.94× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 542.5 | 280.3 | 1.94× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 535.3 | 276.5 | 1.94× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,685.8 | 869.5 | 1.94× faster |
| subtract | 1,024 elements | 772.1 | 397.8 | 1.94× faster |
| isscalar | 1,024 elements | 672.8 | 345.5 | 1.95× faster |
| isscalar | 3 elements | 680.7 | 349.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,957.3 | 4,071.9 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,930.1 | 3,525.1 | 1.97× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 573.8 | 291.3 | 1.97× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 527,437.7 | 267,390.7 | 1.97× faster |
| Array method: max | 1,024 elements | 883.4 | 447.6 | 1.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,388.3 | 1,716.4 | 1.97× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.5 | 751.2 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 462.6 | 233.5 | 1.98× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 561.3 | 282.2 | 1.99× faster |
| frombuffer.writable | 1,024 elements | 262.0 | 131.5 | 1.99× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 9,010.2 | 4,522.0 | 1.99× faster |
| sinh | 3 elements | 568.3 | 285.2 | 1.99× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,342.6 | 1,675.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,448.8 | 725.4 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| Output reuse: rint | 512 × 3, float64 | 743.3 | 371.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 458.5 | 228.6 | 2.01× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 447,559.3 | 222,984.7 | 2.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 88,926.8 | 44,291.5 | 2.01× faster |
| frombuffer.writable | 3 elements | 261.7 | 130.2 | 2.01× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,158.5 | 3,063.5 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,300.0 | 9,100.0 | 2.01× faster |
| arcsin | 3 elements | 444.5 | 220.0 | 2.02× faster |
| expm1 | 3 elements | 449.0 | 222.0 | 2.02× faster |
| log1p | 3 elements | 434.0 | 214.3 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,291.0 | 1,624.2 | 2.03× faster |
| mod | 1,024 elements | 14,272.0 | 7,033.6 | 2.03× faster |
| multiply | 1,024 elements | 780.9 | 384.8 | 2.03× faster |
| log10 | 3 elements | 443.3 | 218.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,100.0 | 8,900.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,375.8 | 1,658.2 | 2.04× faster |
| nvarray | 1,024 elements | 326.9 | 160.5 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 676.7 | 332.0 | 2.04× faster |
| empty | 1,024 elements | 231.8 | 113.5 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 484.2 | 237.0 | 2.04× faster |
| exp | 3 elements | 445.7 | 217.8 | 2.05× faster |
| arctan | 3 elements | 426.2 | 208.2 | 2.05× faster |
| remainder | 1,024 elements | 14,425.0 | 7,040.1 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,226.6 | 2,060.3 | 2.05× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 481.2 | 234.0 | 2.06× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,900.0 | 1,410.0 | 2.06× faster |
| power | 1,024 elements | 17,283.0 | 8,402.5 | 2.06× faster |
| arctan2 | 1,024 elements | 13,576.0 | 6,592.5 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 487.7 | 236.1 | 2.07× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 81,303.5 | 39,311.8 | 2.07× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 925.7 | 447.3 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,793.2 | 866.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,280.5 | 3,513.2 | 2.07× faster |
| pow | 1,024 elements | 17,449.5 | 8,411.0 | 2.07× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 667.5 | 321.5 | 2.08× faster |
| arctan2 | 3 elements | 457.2 | 220.2 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,840.6 | 1,848.8 | 2.08× faster |
| Output reuse: isfinite | 512 × 3, float64 | 676.8 | 325.5 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,713.5 | 821.8 | 2.09× faster |
| signbit | 1,024 elements | 749.5 | 358.5 | 2.09× faster |
| 2D vector subtraction | pre-existing rows | 486.4 | 232.5 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,384.4 | 1,616.4 | 2.09× faster |
| Output reuse: tan | 8 × 3, float64 | 496.0 | 236.8 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,450.0 | 690.0 | 2.10× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 546.0 | 259.7 | 2.10× faster |
| log2 | 3 elements | 464.7 | 221.0 | 2.10× faster |
| log | 3 elements | 441.8 | 210.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,458.2 | 690.6 | 2.11× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,068.0 | 1,919.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,400.0 | 8,200.0 | 2.12× faster |
| Output reuse: abs | 512 × 3, float64 | 795.8 | 375.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,286.7 | 605.5 | 2.13× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 23,278.3 | 10,947.2 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,338.3 | 2,508.2 | 2.13× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 549.2 | 258.0 | 2.13× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,495.8 | 2,110.5 | 2.13× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 551.3 | 258.8 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,253.1 | 1,524.6 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,430.0 | 670.0 | 2.13× faster |
| Column-major output: less | 16 × 8, float64, transposed | 552.2 | 258.7 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 8,900.0 | 2.13× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,632.8 | 1,697.8 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,359.2 | 2,501.2 | 2.14× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 530.0 | 246.2 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 617.6 | 286.7 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,837.1 | 1,778.1 | 2.16× faster |
| integer maximum | 1,024 elements, int64 | 762.8 | 353.3 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,404.3 | 1,575.4 | 2.16× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 586.5 | 271.3 | 2.16× faster |
| matmul | 1,024 elements | 1,001.4 | 463.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,857.8 | 1,782.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 488.5 | 225.0 | 2.17× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 626.5 | 288.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,000.0 | 9,200.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 9,000.0 | 2.18× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 100,261.3 | 46,035.7 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,362.5 | 1,541.4 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 35,574.5 | 16,289.5 | 2.18× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 645.7 | 295.2 | 2.19× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,380.0 | 630.0 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,614.8 | 736.7 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.0 | 2,850.0 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,711.7 | 780.1 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,250.0 | 8,300.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 499.9 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 431.0 | 195.8 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,252.0 | 1,930.5 | 2.20× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 607.2 | 275.5 | 2.20× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 572.7 | 259.7 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,250.0 | 11,900.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,873.5 | 849.2 | 2.21× faster |
| frombuffer | 1,024 elements | 282.8 | 128.0 | 2.21× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,116.5 | 3,220.1 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,332.4 | 1,960.2 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 11,700.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.0 | 9,300.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,456.6 | 1,560.5 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.8 | 1,532.8 | 2.22× faster |
| dot | 1,024 elements | 796.8 | 359.0 | 2.22× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 539.3 | 242.7 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 460.3 | 207.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,470.3 | 1,560.2 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,800.0 | 4,400.0 | 2.23× faster |
| integer remainder | 3 elements, int64 | 430.8 | 193.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 4,300.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,600.0 | 4,300.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,488.7 | 1,561.3 | 2.23× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,951.0 | 2,212.5 | 2.24× faster |
| frombuffer | 3 elements | 285.5 | 127.3 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,378.1 | 614.1 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,936.3 | 1,751.2 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,428.1 | 1,524.2 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,650.0 | 11,400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 495.0 | 220.0 | 2.25× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 766.8 | 340.7 | 2.25× faster |
| less | 1,024 elements | 670.6 | 297.8 | 2.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 389.7 | 172.8 | 2.26× faster |
| Arguments: astype dtype | 8 × 3, float64 | 378.0 | 167.5 | 2.26× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 90,211.2 | 39,937.5 | 2.26× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 647.5 | 286.5 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 568.8 | 251.3 | 2.26× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 568.5 | 251.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer mod | 3 elements, int64 | 433.7 | 191.1 | 2.27× faster |
| square | 3 elements | 434.5 | 191.3 | 2.27× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 595.2 | 262.0 | 2.27× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 588.5 | 258.8 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,527.0 | 671.1 | 2.28× faster |
| cumprod | 1,024 elements | 5,025.6 | 2,206.5 | 2.28× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 525.8 | 230.3 | 2.28× faster |
| Output reuse: cos | 8 × 3, float64 | 465.7 | 203.8 | 2.29× faster |
| Column-major output: add | 16 × 8, float64, transposed | 641.0 | 280.5 | 2.29× faster |
| empty like | 3 elements | 318.2 | 139.0 | 2.29× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,504.3 | 5,454.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,650.0 | 11,600.0 | 2.30× faster |
| less equal | 1,024 elements | 696.4 | 302.6 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,487.1 | 1,515.2 | 2.30× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,405.0 | 610.0 | 2.30× faster |
| Output reuse: greater equal | 512 × 3, float64 | 864.5 | 374.5 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,478.1 | 1,504.7 | 2.31× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 21,665.0 | 9,370.5 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,144.9 | 1,792.2 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| integer negative | 1,024 elements, int64 | 655.8 | 282.7 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,330.5 | 1,434.4 | 2.32× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 679.5 | 292.3 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,607.4 | 1,550.8 | 2.33× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 517.5 | 222.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,600.0 | 8,400.0 | 2.33× faster |
| column stack | 1,024 elements | 3,333.5 | 1,427.0 | 2.34× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 21,409.3 | 9,157.8 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,300.0 | 12,100.0 | 2.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,600.3 | 2,394.2 | 2.34× faster |
| floor divide | 1,024 elements | 14,732.5 | 6,295.1 | 2.34× faster |
| isinf | 1,024 elements | 828.0 | 353.3 | 2.34× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 645.2 | 275.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 616.0 | 262.5 | 2.35× faster |
| arccos | 3 elements | 400.2 | 170.2 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,400.0 | 10,800.0 | 2.35× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 722.5 | 307.0 | 2.35× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 569.5 | 241.8 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 695.5 | 295.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,650.0 | 12,150.0 | 2.36× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 569.5 | 241.5 | 2.36× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 560.2 | 237.5 | 2.36× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 541.5 | 229.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,296.9 | 549.6 | 2.36× faster |
| Output reuse: add | 1,024 elements, packed float64 | 744.5 | 315.5 | 2.36× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| ndim | 3 elements | 210.7 | 89.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,539.5 | 1,493.0 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 984.5 | 415.2 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,950.0 | 10,500.0 | 2.38× faster |
| Output reuse: radians | 8 × 3, float64 | 389.0 | 163.7 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,334.0 | 561.3 | 2.38× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 460.5 | 193.5 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,993.7 | 2,097.7 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,787.5 | 1,591.0 | 2.38× faster |
| integer operator.power | 1,024 elements, int64 | 2,189.7 | 917.0 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,646.5 | 689.5 | 2.39× faster |
| floor | 3 elements | 394.6 | 165.2 | 2.39× faster |
| isinf | 3 elements | 438.0 | 183.3 | 2.39× faster |
| ndim | 1,024 elements | 211.5 | 88.5 | 2.39× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 205.0 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,765.2 | 1,575.0 | 2.39× faster |
| equal | 1,024 elements | 695.9 | 290.6 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 591.5 | 247.0 | 2.39× faster |
| cos | 3 elements | 387.9 | 161.8 | 2.40× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 486.8 | 203.0 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,006.3 | 419.3 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| sin | 3 elements | 388.6 | 161.9 | 2.40× faster |
| not equal | 1,024 elements | 691.0 | 287.8 | 2.40× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 644.8 | 268.5 | 2.40× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 22,544.5 | 9,387.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,112.9 | 1,711.7 | 2.40× faster |
| greater equal | 1,024 elements | 696.9 | 289.7 | 2.41× faster |
| tan | 3 elements | 393.5 | 163.5 | 2.41× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 43,980.3 | 18,272.3 | 2.41× faster |
| where(condition): 1d | 8 elements | 410.0 | 170.0 | 2.41× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 7,798.4 | 3,229.3 | 2.41× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,567.3 | 648.7 | 2.42× faster |
| Output reuse: greater | 512 × 3, float64 | 901.8 | 373.2 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,323.4 | 547.3 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,159.8 | 1,719.1 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,678.9 | 1,520.3 | 2.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 584.5 | 241.5 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,792.2 | 1,566.8 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,802.3 | 1,566.4 | 2.43× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 280.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,827.7 | 1,575.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,550.0 | 2.43× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,559.2 | 640.0 | 2.44× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 7,810.5 | 3,205.9 | 2.44× faster |
| Output reuse: sign | 512 × 3, float64 | 1,521.2 | 624.2 | 2.44× faster |
| Array method: flatten | 3 elements | 284.9 | 116.9 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,821.5 | 1,567.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,550.0 | 11,700.0 | 2.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 374.0 | 153.0 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,653.7 | 676.5 | 2.44× faster |
| minimum | 3 elements | 425.1 | 173.8 | 2.45× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 567.5 | 231.8 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,953.5 | 797.3 | 2.45× faster |
| Array method: copy | 3 elements | 276.3 | 112.5 | 2.46× faster |
| greater | 1,024 elements | 713.7 | 290.3 | 2.46× faster |
| ceil | 3 elements | 394.8 | 160.5 | 2.46× faster |
| argmax | 1,024 elements | 1,385.0 | 563.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,257.0 | 510.9 | 2.46× faster |
| count nonzero | 3 elements | 313.0 | 127.2 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| squared length | 128 values, packed bool | 271.5 | 110.0 | 2.47× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,244.3 | 5,760.5 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,770.3 | 1,524.2 | 2.47× faster |
| rad2deg | 3 elements | 381.2 | 154.1 | 2.47× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,062.0 | 4,067.0 | 2.47× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,182.3 | 882.0 | 2.47× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,280.6 | 2,537.7 | 2.47× faster |
| isnan | 3 elements | 410.5 | 165.7 | 2.48× faster |
| Output reuse: amin | 512 × 3, float64 | 16,110.8 | 6,503.0 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 379.2 | 153.0 | 2.48× faster |
| integer power | 1,024 elements, int64 | 2,078.7 | 837.1 | 2.48× faster |
| hypot | 3 elements | 423.7 | 170.4 | 2.49× faster |
| degrees | 3 elements | 383.6 | 154.2 | 2.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,653.9 | 664.8 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 625.0 | 250.8 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,824.2 | 1,534.4 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 450.6 | 180.5 | 2.50× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,020.0 | 2,010.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 440.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 920.8 | 368.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,321.1 | 1,326.2 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,337.9 | 534.0 | 2.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,845.3 | 1,534.4 | 2.51× faster |
| Array protocol: unpickle | 3 int64 elements | 3,613.4 | 1,441.7 | 2.51× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 428.8 | 171.0 | 2.51× faster |
| Array method: astype | 3 elements | 380.7 | 151.4 | 2.51× faster |
| 3D vector component-wise division | pre-existing rows | 477.4 | 189.7 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.4 | 592.2 | 2.52× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,098.1 | 3,215.0 | 2.52× faster |
| Output reuse: amax | 512 × 3, float64 | 16,327.5 | 6,479.8 | 2.52× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 571.7 | 226.7 | 2.52× faster |
| Output reuse: square | 8 × 3, float64 | 381.0 | 151.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,096.5 | 1,623.4 | 2.52× faster |
| Arguments: fromiter count | 8 Python integers | 762.2 | 302.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 671.1 | 265.6 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 428.9 | 169.7 | 2.53× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,106.3 | 3,207.2 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 7,200.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,502.3 | 1,780.5 | 2.53× faster |
| integer pow | 1,024 elements, int64 | 2,117.2 | 836.6 | 2.53× faster |
| logical not | 1,024 elements | 1,184.5 | 467.6 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,464.1 | 577.3 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,189.3 | 861.3 | 2.54× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,134.7 | 3,199.0 | 2.54× faster |
| logical and | 3 elements | 449.9 | 176.9 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.5 | 149.0 | 2.55× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,109.1 | 3,174.8 | 2.55× faster |
| Array protocol: pickle | 3 int64 elements | 5,887.4 | 2,303.7 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 7,900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 7,900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,210.9 | 2,037.9 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 939.8 | 367.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.0 | 1,700.0 | 2.56× faster |
| integer less | 1,024 elements, int64 | 756.3 | 295.5 | 2.56× faster |
| signbit | 3 elements | 447.0 | 174.5 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,548.0 | 1,775.0 | 2.56× faster |
| sqrt out | 8 elements | 410.0 | 160.0 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,375.4 | 535.9 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,195.5 | 855.0 | 2.57× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,620.3 | 3,352.9 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,200.0 | 9,800.0 | 2.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.0 | 245.0 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,177.3 | 1,622.7 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,489.8 | 578.1 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.7 | 233.0 | 2.58× faster |
| integer greater equal | 1,024 elements, int64 | 820.5 | 318.1 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,013.7 | 1,943.0 | 2.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,036.5 | 401.5 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,344.5 | 520.3 | 2.58× faster |
| operator.matmul | 1,024 elements | 1,088.0 | 420.8 | 2.59× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 419.5 | 162.2 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 867.0 | 334.5 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,150.0 | 7,000.0 | 2.59× faster |
| Column-major output: square | 16 × 8, float64, transposed | 616.5 | 237.7 | 2.59× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,174.5 | 18,959.5 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,595.7 | 1,771.1 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,460.5 | 1,718.7 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.4 | 1,579.3 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 6,285.0 | 2,420.0 | 2.60× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,430.1 | 3,631.0 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 661.7 | 254.7 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,496.1 | 575.8 | 2.60× faster |
| squared length | 1,024 elements | 893.1 | 342.9 | 2.60× faster |
| fromiter | 3 elements | 672.7 | 258.0 | 2.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,239.5 | 475.0 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,243.0 | 475.8 | 2.61× faster |
| Output reuse: square | 512 × 3, float64 | 749.8 | 287.0 | 2.61× faster |
| transpose | 1 × 3 | 401.0 | 153.3 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,900.0 | 9,900.0 | 2.62× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,954.2 | 4,185.6 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 901.0 | 344.0 | 2.62× faster |
| empty like | 1,024 elements | 361.5 | 138.0 | 2.62× faster |
| deg2rad | 3 elements | 385.8 | 147.2 | 2.62× faster |
| Output reuse: equal | 512 × 3, float64 | 880.3 | 335.8 | 2.62× faster |
| radians | 3 elements | 385.4 | 147.0 | 2.62× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 545.7 | 207.8 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.4 | 475.8 | 2.63× faster |
| isfinite | 3 elements | 483.0 | 183.5 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,252.7 | 1,615.6 | 2.63× faster |
| add | 1,024 elements | 788.1 | 299.2 | 2.63× faster |
| shape | 3 elements | 233.3 | 88.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,357.8 | 514.8 | 2.64× faster |
| 2D vector component-wise division | pre-existing rows | 486.0 | 184.2 | 2.64× faster |
| integer less equal | 1,024 elements, int64 | 779.2 | 295.3 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,594.1 | 1,740.6 | 2.64× faster |
| bitwise invert | 3 elements | 390.0 | 147.7 | 2.64× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.5 | 411.7 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,277.7 | 1,619.1 | 2.64× faster |
| integer negative | 3 elements, int64 | 385.3 | 145.8 | 2.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,640.0 | 620.0 | 2.65× faster |
| Output reuse: less | 512 × 3, float64 | 885.7 | 334.7 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,306.6 | 1,627.3 | 2.65× faster |
| linspace: dtype=float64 | 512 samples | 5,965.0 | 2,250.0 | 2.65× faster |
| shape | 1,024 elements | 233.3 | 88.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,400.0 | 4,300.0 | 2.65× faster |
| integer greater | 1,024 elements, int64 | 767.2 | 289.3 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,750.0 | 9,700.0 | 2.65× faster |
| Output reuse: not equal | 512 × 3, float64 | 885.8 | 333.5 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,818.4 | 1,437.5 | 2.66× faster |
| rint | 3 elements | 435.7 | 164.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,359.0 | 1,640.6 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,194.5 | 1,202.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.9 | 480.9 | 2.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,041.3 | 391.3 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,700.0 | 7,400.0 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,234.4 | 1,214.8 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,850.0 | 8,200.0 | 2.66× faster |
| transpose | 16 × 64 | 413.2 | 155.0 | 2.67× faster |
| invert | 3 elements | 389.8 | 146.2 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,335.5 | 500.8 | 2.67× faster |
| round.decimals | 3 elements | 2,977.0 | 1,114.2 | 2.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 550.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,591.4 | 1,717.6 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,647.7 | 1,737.9 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,070.0 | 400.0 | 2.68× faster |
| inner | 1,024 elements | 1,106.7 | 413.3 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.8 | 528.1 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,462.5 | 1,665.6 | 2.68× faster |
| result type | 3 elements | 211.7 | 79.0 | 2.68× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 720.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,903.9 | 1,828.9 | 2.68× faster |
| operator.floordiv | 3 elements | 490.7 | 183.0 | 2.68× faster |
| reshape | 1,024 elements | 771.3 | 287.5 | 2.68× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,168.3 | 435.3 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| result type | 1,024 elements | 211.9 | 78.9 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,352.3 | 1,248.0 | 2.69× faster |
| operator.divmod | 3 elements | 1,157.9 | 430.8 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,120.3 | 1,532.0 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,424.6 | 529.3 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 688.3 | 255.5 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,100.0 | 8,200.0 | 2.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 375.5 | 139.3 | 2.70× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,049.8 | 4,098.5 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,298.8 | 481.6 | 2.70× faster |
| rint | 1,024 elements | 839.7 | 310.0 | 2.71× faster |
| atleast 1d | 3 elements | 291.3 | 107.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,368.4 | 504.3 | 2.71× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,653.3 | 3,189.0 | 2.71× faster |
| atleast 1d | 1,024 elements | 292.0 | 107.5 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 834.0 | 307.0 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.4 | 505.5 | 2.72× faster |
| copysign | 3 elements | 482.3 | 177.5 | 2.72× faster |
| integer operator.negative | 1,024 elements, int64 | 719.3 | 264.4 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.6 | 1,610.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,343.8 | 493.4 | 2.72× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 934.2 | 343.0 | 2.72× faster |
| logical or | 1,024 elements | 1,543.2 | 565.9 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.8 | 471.1 | 2.73× faster |
| Output reuse: sign | 8 × 3, float64 | 381.0 | 139.7 | 2.73× faster |
| concatenate | 1,024 elements | 1,295.0 | 474.7 | 2.73× faster |
| bitwise not | 3 elements | 403.2 | 147.7 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 882.3 | 323.0 | 2.73× faster |
| concatenate | 3 elements | 755.5 | 276.5 | 2.73× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,500.0 | 2.73× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,942.0 | 710.3 | 2.73× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,782.9 | 3,211.8 | 2.73× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,018.5 | 1,103.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,368.0 | 500.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| reshape | 3 elements | 734.7 | 268.3 | 2.74× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,092.7 | 3,681.8 | 2.74× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,767.5 | 3,195.4 | 2.74× faster |
| integer divmod | 3 elements, int64 | 1,064.5 | 387.9 | 2.74× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 594.2 | 216.3 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,996.5 | 1,818.4 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 929.5 | 338.2 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place power | 1,024 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,891.8 | 1,777.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 21,170.0 | 7,690.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,988.7 | 722.3 | 2.75× faster |
| around.decimals | 3 elements | 2,722.0 | 988.5 | 2.75× faster |
| linspace: dtype=int64 | 512 samples | 7,465.0 | 2,710.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 883.0 | 320.5 | 2.76× faster |
| maximum | 3 elements | 448.0 | 162.6 | 2.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,044.5 | 379.0 | 2.76× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,773.0 | 3,182.2 | 2.76× faster |
| squared distance | 1,024 elements | 1,864.9 | 676.2 | 2.76× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.7 | 407.0 | 2.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 961.7 | 348.5 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,592.6 | 576.6 | 2.76× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 640.5 | 231.8 | 2.76× faster |
| Column-major output: add | 16 × 8, int64, transposed | 639.8 | 231.5 | 2.76× faster |
| Array method: copy | 1,024 elements | 521.8 | 188.8 | 2.76× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,298.0 | 3,725.2 | 2.76× faster |
| atleast 2d | 1,024 elements | 532.0 | 192.3 | 2.77× faster |
| Arguments: bincount weights | 8 elements | 559.3 | 202.0 | 2.77× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,663.0 | 3,488.0 | 2.77× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 639.0 | 230.5 | 2.77× faster |
| atleast 2d | 3 elements | 531.2 | 191.5 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,591.8 | 572.7 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,585.0 | 930.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 9,600.0 | 2.78× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,092.8 | 392.8 | 2.78× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 9,904.5 | 3,560.0 | 2.78× faster |
| linspace: retstep=True | 512 samples | 5,655.0 | 2,030.0 | 2.79× faster |
| trunc | 3 elements | 433.5 | 155.5 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,665.2 | 1,673.0 | 2.79× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 682.0 | 244.5 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,657.4 | 1,668.4 | 2.79× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,570.5 | 562.5 | 2.79× faster |
| Array protocol: contains | 1,024 int64 elements | 2,185.0 | 781.7 | 2.80× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,816.0 | 26,029.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,203.5 | 1,501.2 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,300.0 | 10,100.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,285.9 | 1,529.3 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 740.6 | 264.1 | 2.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 804.5 | 286.0 | 2.81× faster |
| array | 3 elements | 370.8 | 131.7 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,324.6 | 470.3 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 971.2 | 344.8 | 2.82× faster |
| count nonzero | 16,384 values, packed bool | 843.5 | 298.8 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,001.6 | 1,416.8 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,618.7 | 572.7 | 2.83× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,294.8 | 2,580.8 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,550.0 | 10,100.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,616.8 | 571.9 | 2.83× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 490.0 | 173.3 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,394.9 | 493.0 | 2.83× faster |
| unravel index | 3 elements | 911.2 | 322.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,631.2 | 576.2 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.4 | 409.4 | 2.83× faster |
| diagonal | 32 × 32 | 721.7 | 254.5 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,273.4 | 448.8 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,372.7 | 483.6 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,273.0 | 448.4 | 2.84× faster |
| logical xor | 1,024 elements | 2,083.8 | 733.9 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,257.8 | 1,147.3 | 2.84× faster |
| count nonzero | 1,024 elements | 1,041.8 | 366.5 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,272.7 | 447.7 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,328.1 | 466.4 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,182.0 | 1,117.2 | 2.85× faster |
| Array method: flatten | 1,024 elements | 521.9 | 183.2 | 2.85× faster |
| allclose | 128 × 128, strided float64, broadcast column | 75,200.5 | 26,360.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,927.7 | 1,724.2 | 2.86× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,593.7 | 9,649.5 | 2.86× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 423.2 | 147.7 | 2.87× faster |
| sign | 3 elements | 396.3 | 138.3 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,433.6 | 500.0 | 2.87× faster |
| integer operator.remainder | 3 elements, int64 | 477.4 | 166.4 | 2.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.8 | 409.4 | 2.87× faster |
| bincount | 3 elements | 448.2 | 155.8 | 2.88× faster |
| Output reuse: floor | 8 × 3, float64 | 373.0 | 129.5 | 2.88× faster |
| integer abs | 3 elements, int64 | 382.6 | 132.8 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,411.3 | 489.1 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.9 | 379.3 | 2.89× faster |
| diagonal | 1 × 3 | 717.5 | 248.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,417.2 | 490.6 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| integer absolute | 3 elements, int64 | 382.5 | 132.4 | 2.89× faster |
| fmin | 3 elements | 507.8 | 175.7 | 2.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,017.0 | 351.7 | 2.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,272.3 | 439.5 | 2.89× faster |
| logical xor | 3 elements | 424.1 | 146.3 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,755.5 | 1,638.3 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,424.2 | 489.8 | 2.91× faster |
| integer equal | 1,024 elements, int64 | 720.3 | 247.6 | 2.91× faster |
| interp.unordered | 1,024 elements | 39,253.8 | 13,486.7 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,339.8 | 460.2 | 2.91× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,119.8 | 3,128.3 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.5 | 412.9 | 2.92× faster |
| fabs | 3 elements | 428.5 | 146.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,371.1 | 468.7 | 2.93× faster |
| fmax | 3 elements | 509.7 | 174.2 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,180.5 | 402.7 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,786.7 | 1,632.4 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| isnan | 1,024 elements | 739.0 | 251.5 | 2.94× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 41,922.3 | 14,256.2 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,345.7 | 1,817.6 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.1 | 364.1 | 2.94× faster |
| integer operator.less | 1,024 elements, int64 | 820.4 | 278.6 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.6 | 365.6 | 2.94× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.7 | 405.9 | 2.95× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,561.1 | 4,247.9 | 2.96× faster |
| linspace: dtype=bool | 512 samples | 6,985.0 | 2,360.0 | 2.96× faster |
| squared length | 16,384 values, packed bool | 890.2 | 300.5 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,957.4 | 1,672.7 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,326.6 | 446.9 | 2.97× faster |
| random.rand | 1,024 elements | 7,228.7 | 2,435.0 | 2.97× faster |
| divide | 3 elements | 410.8 | 138.2 | 2.97× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,140.0 | 1,390.0 | 2.98× faster |
| square | 1,024 elements | 801.5 | 269.0 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,298.0 | 1,777.3 | 2.98× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.9 | 400.8 | 2.98× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 659.0 | 221.0 | 2.98× faster |
| integer not equal | 1,024 elements, int64 | 748.1 | 250.8 | 2.98× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,264.5 | 9,447.5 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 963.8 | 322.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 748.4 | 250.0 | 2.99× faster |
| sqrt | 3 elements | 388.9 | 129.8 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,330.9 | 444.1 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,978.1 | 1,327.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 388.8 | 129.5 | 3.00× faster |
| abs | 3 elements | 397.5 | 132.3 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 976.8 | 325.0 | 3.01× faster |
| 3D vector absolute value | pre-existing rows | 390.2 | 129.8 | 3.01× faster |
| where | 1,024 elements | 2,171.9 | 721.8 | 3.01× faster |
| nonzero | 3 elements | 615.5 | 204.5 | 3.01× faster |
| true divide | 3 elements | 406.5 | 135.0 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,014.1 | 1,662.1 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.7 | 360.2 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,691.0 | 1,886.3 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.6 | 362.1 | 3.02× faster |
| absolute | 3 elements | 398.1 | 131.9 | 3.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,122.3 | 1,695.7 | 3.02× faster |
| negative | 3 elements | 402.3 | 133.1 | 3.02× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,355.7 | 447.5 | 3.03× faster |
| flip | 1,024 elements | 471.3 | 155.5 | 3.03× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 398.8 | 3.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,345.0 | 8,350.0 | 3.04× faster |
| Output reuse: rint | 8 × 3, float64 | 358.2 | 118.0 | 3.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.8 | 405.5 | 3.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 968.7 | 318.0 | 3.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 375.0 | 123.0 | 3.05× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,687.0 | 553.0 | 3.05× faster |
| flip | 3 elements | 471.5 | 154.5 | 3.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 919.2 | 301.1 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.1 | 361.3 | 3.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,060.0 | 1,000.0 | 3.06× faster |
| integer maximum | 3 elements, int64 | 416.8 | 136.1 | 3.06× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,093.8 | 356.8 | 3.07× faster |
| Output reuse: invert | 8 × 3, int64 | 371.0 | 121.0 | 3.07× faster |
| integer positive | 3 elements, int64 | 378.5 | 123.4 | 3.07× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 897.7 | 292.5 | 3.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 757.8 | 246.9 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,550.0 | 9,300.0 | 3.07× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,135.0 | 6,556.2 | 3.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,155.0 | 8,190.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,036.7 | 1,639.5 | 3.07× faster |
| positive | 3 elements | 398.2 | 129.5 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.1 | 358.6 | 3.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,153.5 | 1,674.2 | 3.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 865.4 | 281.1 | 3.08× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,094.2 | 354.5 | 3.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 992.5 | 321.5 | 3.09× faster |
| Output reuse: signbit | 8 × 3, float64 | 362.2 | 117.3 | 3.09× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,777.5 | 10,603.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,393.0 | 449.6 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,079.7 | 348.4 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,810.2 | 1,550.8 | 3.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.2 | 388.7 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,180.0 | 2,950.0 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.4 | 393.7 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,423.0 | 457.0 | 3.11× faster |
| Output reuse: isnan | 8 × 3, float64 | 389.8 | 125.0 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.6 | 413.3 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,250.0 | 2,000.0 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,711.7 | 1,825.0 | 3.13× faster |
| round.decimals | 1,024 elements | 3,985.2 | 1,273.2 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,707.8 | 1,822.7 | 3.13× faster |
| less | 3 elements | 432.2 | 138.0 | 3.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,440.7 | 778.7 | 3.13× faster |
| less equal | 3 elements | 432.0 | 137.6 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,247.7 | 1,034.4 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,010.0 | 640.0 | 3.14× faster |
| logical not | 3 elements | 389.8 | 123.9 | 3.15× faster |
| arange | 1,024 elements | 768.5 | 244.2 | 3.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 380.2 | 120.8 | 3.15× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 790.3 | 251.0 | 3.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,409.4 | 1,082.8 | 3.15× faster |
| around.decimals | 1,024 elements | 4,002.0 | 1,271.0 | 3.15× faster |
| Output reuse: negative | 8 × 3, float64 | 396.2 | 125.7 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.8 | 382.8 | 3.16× faster |
| integer operator.greater | 1,024 elements, int64 | 870.1 | 275.5 | 3.16× faster |
| 2D vector absolute value | pre-existing rows | 407.1 | 128.9 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,399.2 | 442.2 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,396.9 | 441.4 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 346.9 | 3.17× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,128.3 | 355.5 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,750.0 | 3,700.0 | 3.18× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,122.5 | 353.3 | 3.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| logical or | 3 elements | 450.3 | 141.2 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.0 | 332.0 | 3.19× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,104.3 | 9,748.8 | 3.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,500.0 | 8,300.0 | 3.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 921.1 | 288.3 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,670.7 | 1,764.1 | 3.21× faster |
| Output reuse: abs | 8 × 3, float64 | 397.0 | 123.5 | 3.21× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.0 | 401.6 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,050.0 | 3.22× faster |
| argmin | 1,024 elements | 1,336.7 | 415.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,519.5 | 1,092.2 | 3.22× faster |
| Output reuse: positive | 8 × 3, float64 | 390.0 | 121.0 | 3.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,216.0 | 377.0 | 3.23× faster |
| diag | 3 elements | 1,163.5 | 360.7 | 3.23× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,166.0 | 2,221.0 | 3.23× faster |
| integer operator.negative | 3 elements, int64 | 415.1 | 128.6 | 3.23× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.2 | 330.5 | 3.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,590.0 | 2,040.0 | 3.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,017.0 | 314.8 | 3.23× faster |
| integer divmod | 1,024 elements, int64 | 8,815.4 | 2,727.5 | 3.23× faster |
| squeeze | 1 × 3 | 377.2 | 116.5 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 916.9 | 283.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 9,158.2 | 2,825.9 | 3.24× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 30,616.0 | 9,432.7 | 3.25× faster |
| integer operator.invert | 3 elements, int64 | 412.9 | 127.2 | 3.25× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,897.3 | 3,665.0 | 3.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,110.0 | 2,190.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.3 | 327.3 | 3.25× faster |
| bitwise and | 3 elements | 413.1 | 127.0 | 3.25× faster |
| Output reuse: concatenate | 8 × 3, float64 | 968.0 | 297.5 | 3.25× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 75,173.7 | 23,090.3 | 3.26× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,816.4 | 3,935.7 | 3.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.1 | 400.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,282.8 | 1,007.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 3,650.0 | 3.26× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,194.9 | 3,126.9 | 3.26× faster |
| column stack | 3 elements | 2,092.7 | 641.8 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.2 | 342.6 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.2 | 371.1 | 3.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 693.0 | 212.5 | 3.26× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,417.3 | 434.5 | 3.26× faster |
| equal | 3 elements | 430.8 | 132.0 | 3.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.0 | 390.6 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 578.8 | 177.3 | 3.26× faster |
| fliplr | 3 elements | 410.5 | 125.7 | 3.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.7 | 401.6 | 3.27× faster |
| frombuffer.offset | 3 elements | 585.3 | 179.0 | 3.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.3 | 398.8 | 3.27× faster |
| arange | 3 elements | 421.6 | 128.9 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,397.3 | 427.0 | 3.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.5 | 375.8 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.0 | 366.4 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,240.8 | 683.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.7 | 415.6 | 3.28× faster |
| Output reuse: isinf | 8 × 3, float64 | 380.7 | 116.0 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 371.1 | 3.28× faster |
| fliplr | 1,024 elements | 408.0 | 124.3 | 3.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.8 | 396.1 | 3.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.7 | 371.5 | 3.29× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,352.2 | 411.5 | 3.29× faster |
| integer minimum | 3 elements, int64 | 433.5 | 131.9 | 3.29× faster |
| divmod | 1,024 elements | 14,064.0 | 4,277.5 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,480.1 | 450.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,744.9 | 1,745.3 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.4 | 369.5 | 3.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.4 | 371.5 | 3.30× faster |
| integer add | 3 elements, int64 | 409.4 | 124.1 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,141.8 | 346.1 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 989.4 | 299.8 | 3.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.7 | 393.0 | 3.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,810.5 | 547.7 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.2 | 339.1 | 3.32× faster |
| greater | 3 elements | 433.5 | 130.6 | 3.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,717.2 | 1,119.5 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,900.0 | 3.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.9 | 344.5 | 3.32× faster |
| not equal | 3 elements | 426.8 | 128.4 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 913.4 | 274.6 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,414.1 | 425.0 | 3.33× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,212.8 | 2,768.2 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,395.3 | 1,019.9 | 3.33× faster |
| bitwise xor | 3 elements | 417.2 | 125.3 | 3.33× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,914.8 | 1,475.2 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.8 | 372.7 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 396.9 | 3.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,419.1 | 425.0 | 3.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.7 | 396.1 | 3.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,202.5 | 360.0 | 3.34× faster |
| greater equal | 3 elements | 432.6 | 129.5 | 3.34× faster |
| 2D vector addition | indexed row, tuple as right operand | 937.1 | 280.2 | 3.34× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 21,997.9 | 6,571.3 | 3.35× faster |
| integer power | 3 elements, int64 | 409.1 | 122.2 | 3.35× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,368.5 | 408.5 | 3.35× faster |
| bool | scalar 1,024 | 298.2 | 89.0 | 3.35× faster |
| integer greater equal | 3 elements, int64 | 425.7 | 127.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,750.0 | 3,500.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,050.0 | 1,800.0 | 3.36× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.9 | 365.6 | 3.36× faster |
| integer pow | 3 elements, int64 | 410.6 | 122.1 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,879.8 | 558.8 | 3.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.5 | 380.5 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 3,950.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 943.4 | 279.8 | 3.37× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,660.0 | 1,085.0 | 3.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,083.6 | 321.1 | 3.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 782.0 | 231.7 | 3.38× faster |
| integer less | 3 elements, int64 | 409.9 | 121.4 | 3.38× faster |
| vecdot | 1,024 elements | 1,002.0 | 296.2 | 3.38× faster |
| linspace: endpoint=False | 512 samples | 4,860.0 | 1,435.0 | 3.39× faster |
| integer greater | 3 elements, int64 | 413.7 | 122.1 | 3.39× faster |
| integer equal | 3 elements, int64 | 413.6 | 122.0 | 3.39× faster |
| bitwise or | 3 elements | 426.5 | 125.8 | 3.39× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 42,301.0 | 12,476.5 | 3.39× faster |
| integer subtract | 3 elements, int64 | 415.2 | 122.3 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,375.4 | 404.7 | 3.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| eye | 32 × 32 | 1,574.5 | 463.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,435.5 | 1,597.3 | 3.40× faster |
| bool | scalar 3 | 298.8 | 87.7 | 3.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.6 | 389.1 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 943.2 | 276.6 | 3.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,450.0 | 1,598.0 | 3.41× faster |
| operator.floordiv | 1,024 elements | 8,064.0 | 2,363.8 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 550.0 | 160.9 | 3.42× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.6 | 314.8 | 3.42× faster |
| integer less equal | 3 elements, int64 | 413.8 | 120.8 | 3.43× faster |
| ix  | 1,024 elements | 2,090.5 | 610.2 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,646.5 | 1,939.1 | 3.43× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,447.8 | 2,754.2 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,500.0 | 3.43× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,200.0 | 5,300.0 | 3.43× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,409.5 | 410.3 | 3.44× faster |
| integer subtract | 1,024 elements, int64 | 1,060.4 | 308.4 | 3.44× faster |
| integer operator.not equal | 1,024 elements, int64 | 806.8 | 234.6 | 3.44× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 559.4 | 162.5 | 3.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 559.4 | 162.5 | 3.44× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 22,126.0 | 6,426.3 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,767.9 | 2,834.8 | 3.45× faster |
| sort | 3 elements, non-monotonic | 992.0 | 287.8 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,800.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,657.4 | 1,640.6 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| right shift | 3 elements | 414.9 | 120.2 | 3.45× faster |
| integer not equal | 3 elements, int64 | 420.8 | 121.9 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.5 | 396.1 | 3.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.5 | 316.4 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,550.0 | 3.46× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,938.1 | 2,867.3 | 3.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,547.3 | 1,023.4 | 3.47× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,009.0 | 1,733.2 | 3.47× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,098.0 | 2,622.3 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,250.0 | 1,800.0 | 3.47× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 12,092.2 | 3,482.5 | 3.47× faster |
| random.rand | 3 elements | 717.3 | 206.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,760.9 | 2,227.1 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 957.0 | 274.6 | 3.49× faster |
| integer multiply | 3 elements, int64 | 424.2 | 121.7 | 3.49× faster |
| diag | 32 elements | 1,637.2 | 469.2 | 3.49× faster |
| left shift | 3 elements | 439.0 | 125.8 | 3.49× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,718.7 | 6,503.2 | 3.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,970.0 | 850.0 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.7 | 375.8 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.8 | 381.2 | 3.50× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,619.9 | 2,750.5 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 563.3 | 160.9 | 3.50× faster |
| random.uniform | 1,024 elements | 9,424.5 | 2,691.7 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.2 | 381.3 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,553.1 | 1,297.7 | 3.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,250.0 | 5,200.0 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 982.6 | 279.9 | 3.51× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,115.0 | 317.5 | 3.51× faster |
| integer operator.equal | 1,024 elements, int64 | 821.7 | 233.8 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,450.0 | 3.52× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.3 | 369.9 | 3.53× faster |
| Array method: min | 3 elements | 671.4 | 190.4 | 3.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,350.0 | 1,800.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 3,400.0 | 3.53× faster |
| fmin.different | 3 elements | 476.7 | 135.0 | 3.53× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,148.8 | 4,573.1 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| integer add | 1,024 elements, int64 | 1,081.8 | 305.6 | 3.54× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,406.2 | 1,807.7 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.1 | 382.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,100.0 | 2,000.0 | 3.55× faster |
| bincount | 1,024 elements | 1,550.8 | 436.5 | 3.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,990.0 | 560.0 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.9 | 385.2 | 3.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,100.0 | 590.0 | 3.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,228.5 | 345.0 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,292.6 | 1,486.3 | 3.56× faster |
| integer multiply | 1,024 elements, int64 | 1,124.3 | 315.7 | 3.56× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,633.0 | 5,503.0 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,207.4 | 338.3 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.7 | 104.3 | 3.57× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,365.2 | 382.0 | 3.57× faster |
| cumsum | 1,024 elements | 4,028.0 | 1,127.0 | 3.57× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.3 | 112.5 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,632.8 | 1,294.9 | 3.58× faster |
| Output reuse: sum | 512 × 3, float64 | 7,442.0 | 2,079.5 | 3.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,901.0 | 1,647.3 | 3.58× faster |
| Array method: prod | 3 elements | 782.2 | 218.2 | 3.58× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 4,850.0 | 3.59× faster |
| Output reuse: fmax | 8 × 3, float64 | 667.7 | 186.0 | 3.59× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.9 | 371.9 | 3.59× faster |
| Array method: max | 3 elements | 684.7 | 190.5 | 3.59× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.5 | 374.2 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| nanmax | 1,024 elements, finite/NaN | 3,524.7 | 978.8 | 3.60× faster |
| nanmin | 1,024 elements, finite/NaN | 3,497.0 | 970.3 | 3.60× faster |
| integer operator.absolute | 3 elements, int64 | 415.0 | 115.1 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,036.3 | 287.2 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,099.8 | 1,413.0 | 3.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.3 | 368.7 | 3.61× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,023.8 | 3,328.7 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 905.3 | 250.5 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,614.2 | 446.3 | 3.62× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,802.3 | 2,707.8 | 3.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.4 | 371.1 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,096.9 | 1,406.6 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| bitwise and | 1,024 elements | 1,011.5 | 279.0 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.2 | 281.2 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 939.0 | 258.5 | 3.63× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,220.0 | 335.7 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,567.6 | 1,256.3 | 3.64× faster |
| rollaxis | 1 × 3 | 730.2 | 200.5 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,850.0 | 2,700.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 977.5 | 267.9 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 944.9 | 258.5 | 3.66× faster |
| Output reuse: fmin | 8 × 3, float64 | 677.7 | 185.2 | 3.66× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 58,639.5 | 16,002.5 | 3.66× faster |
| Array method: sum | 1,024 elements | 924.6 | 252.2 | 3.67× faster |
| invert | 1,024 elements | 1,021.8 | 278.5 | 3.67× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,206.9 | 3,326.3 | 3.67× faster |
| ptp | 1,024 elements | 2,970.2 | 809.0 | 3.67× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,179.8 | 321.2 | 3.67× faster |
| remainder | 3 elements | 456.3 | 124.1 | 3.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,447.7 | 393.4 | 3.68× faster |
| ix  | 3 elements | 2,091.4 | 568.1 | 3.68× faster |
| count nonzero | 128 values, packed bool | 272.5 | 74.0 | 3.68× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 799.9 | 3.69× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,700.5 | 461.0 | 3.69× faster |
| sign | 1,024 elements | 1,523.2 | 412.9 | 3.69× faster |
| isclose | 1,024 elements | 19,970.3 | 5,412.5 | 3.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,871.1 | 507.0 | 3.69× faster |
| bitwise not | 1,024 elements | 1,029.8 | 279.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,721.9 | 1,278.9 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 955.1 | 258.6 | 3.69× faster |
| bitwise invert | 1,024 elements | 1,028.8 | 278.4 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,050.0 | 3,800.0 | 3.70× faster |
| integer operator.positive | 3 elements, int64 | 409.0 | 110.6 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| distance | 1,024 elements | 2,634.9 | 711.5 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 984.7 | 265.7 | 3.71× faster |
| array equal | 3 elements | 1,571.5 | 423.5 | 3.71× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,238.1 | 2,755.2 | 3.72× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,992.0 | 1,609.7 | 3.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.0 | 3,900.0 | 3.73× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.5 | 363.3 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,275.0 | 341.4 | 3.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,407.3 | 376.8 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 985.7 | 263.8 | 3.74× faster |
| broadcast arrays | 3 elements | 1,402.2 | 375.2 | 3.74× faster |
| Output reuse: divide | 8 × 3, float64 | 615.0 | 164.5 | 3.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 2,700.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,900.0 | 3.74× faster |
| broadcast arrays | 1,024 elements | 1,374.0 | 367.0 | 3.74× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,428.5 | 381.2 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| integer operator.add | 1,024 elements, int64 | 1,083.7 | 287.9 | 3.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,195.8 | 6,424.5 | 3.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 2,600.0 | 3.77× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,437.0 | 380.7 | 3.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,169.2 | 309.0 | 3.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,315.6 | 1,668.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 3,800.0 | 3.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,053.8 | 805.3 | 3.79× faster |
| Arguments: take clip | 8 × 3, float64 | 1,138.7 | 300.2 | 3.79× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,686.3 | 444.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| intp | scalar 3 | 331.0 | 87.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 3,150.0 | 3.81× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,848.7 | 4,681.8 | 3.81× faster |
| rollaxis | 16 × 64 | 741.8 | 194.5 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 1,700.0 | 3.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 2,900.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,500.0 | 3.83× faster |
| int64 | scalar 1,024 | 332.5 | 86.8 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| array equal | 1,024 elements | 2,140.2 | 556.8 | 3.84× faster |
| isneginf | 1,024 elements | 2,412.3 | 627.5 | 3.84× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,294.5 | 336.5 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,150.0 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,221.1 | 316.4 | 3.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 1,800.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,700.0 | 3.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 838.3 | 216.9 | 3.86× faster |
| vstack | 1,024 elements | 2,997.7 | 775.3 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,316.8 | 1,632.8 | 3.87× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,200.0 | 8,314.4 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 611.7 | 157.8 | 3.88× faster |
| intp | scalar 1,024 | 334.8 | 86.3 | 3.88× faster |
| 2D vector unary plus | pre-existing rows | 428.7 | 110.5 | 3.88× faster |
| 3D vector unary plus | pre-existing rows | 429.9 | 110.8 | 3.88× faster |
| diff | 3 elements | 2,110.8 | 544.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,627.0 | 677.0 | 3.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,084.7 | 1,825.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,450.0 | 3.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 625.0 | 160.9 | 3.88× faster |
| clip | 1,024 elements | 2,716.4 | 699.3 | 3.88× faster |
| Output reuse: invert | 512 × 3, int64 | 1,174.2 | 302.2 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| Output reuse: add | 8 × 3, float64 | 678.5 | 174.3 | 3.89× faster |
| Array method: all | 1,024 elements | 2,494.6 | 640.6 | 3.89× faster |
| identity | 2 × 2 | 1,582.7 | 405.8 | 3.90× faster |
| 3D vector negation | pre-existing rows | 436.2 | 111.4 | 3.92× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.0 | 323.0 | 3.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,369.5 | 349.2 | 3.92× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,242.6 | 316.8 | 3.92× faster |
| bitwise xor | 1,024 elements | 1,103.4 | 281.2 | 3.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,555.9 | 1,160.2 | 3.93× faster |
| allclose | 1,024 elements | 22,062.8 | 5,611.2 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,464.1 | 624.6 | 3.95× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,339.5 | 339.5 | 3.95× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.4 | 318.8 | 3.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,368.0 | 1,103.9 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.4 | 324.2 | 3.96× faster |
| array equiv | 1,024 elements | 2,642.2 | 666.0 | 3.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,165.2 | 1,048.8 | 3.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,371.9 | 345.3 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,333.2 | 335.5 | 3.97× faster |
| amin | 1,024 elements | 1,669.1 | 420.0 | 3.97× faster |
| copy | 3 elements | 542.5 | 136.5 | 3.97× faster |
| 2D vector negation | pre-existing rows | 438.3 | 110.2 | 3.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,870.0 | 470.0 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 727.9 | 182.7 | 3.98× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,239.8 | 6,580.7 | 3.99× faster |
| Output reuse: multiply | 8 × 3, float64 | 625.5 | 156.8 | 3.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,665.0 | 1,420.0 | 3.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,355.1 | 339.5 | 3.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,035.0 | 3,510.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,182.2 | 295.0 | 4.01× faster |
| Output reuse: subtract | 8 × 3, float64 | 622.7 | 155.3 | 4.01× faster |
| Output reuse: positive | 512 × 3, float64 | 938.5 | 233.8 | 4.01× faster |
| array equiv | 3 elements | 2,074.0 | 516.0 | 4.02× faster |
| copysign | 1,024 elements | 2,887.0 | 718.0 | 4.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,580.0 | 890.0 | 4.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,602.0 | 1,392.5 | 4.02× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 62,966.5 | 15,643.5 | 4.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,483.2 | 614.5 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 1,200.0 | 4.04× faster |
| flatnonzero | 3 elements | 1,140.0 | 280.7 | 4.06× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,164.5 | 286.5 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 1,039.5 | 255.5 | 4.07× faster |
| bitwise or | 1,024 elements | 1,136.5 | 279.3 | 4.07× faster |
| Array method: any | 3 elements | 1,521.0 | 373.7 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| mod | 3 elements | 494.0 | 121.3 | 4.07× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,683.7 | 902.3 | 4.08× faster |
| integer operator.invert | 1,024 elements, int64 | 1,037.9 | 253.9 | 4.09× faster |
| determinant | 32 × 32 | 10,526.0 | 2,572.0 | 4.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 2,100.0 | 4.10× faster |
| vstack | 3 elements | 2,329.7 | 568.2 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,390.6 | 339.1 | 4.10× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,592.5 | 388.2 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,696.9 | 1,388.7 | 4.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,600.0 | 3,800.0 | 4.11× faster |
| trace | 32 × 32 | 1,311.2 | 318.5 | 4.12× faster |
| Array protocol: iter | 1,024 int64 elements | 33,199.0 | 8,061.2 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,300.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.3 | 338.3 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,700.0 | 3,800.0 | 4.13× faster |
| Array protocol: iter | 3 int64 elements | 600.8 | 145.4 | 4.13× faster |
| int64 | scalar 3 | 360.5 | 87.2 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,447.3 | 350.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector addition | existing row, tuple as right operand | 764.6 | 184.4 | 4.15× faster |
| Output reuse: equal | 8 × 3, float64 | 654.8 | 157.7 | 4.15× faster |
| squared length | 128 values, stepped bool | 341.0 | 82.0 | 4.16× faster |
| amax | 1,024 elements | 1,597.1 | 384.0 | 4.16× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,290.0 | 310.0 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,585.9 | 1,102.0 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,534.4 | 1,089.5 | 4.16× faster |
| divmod | 3 elements | 1,113.3 | 267.3 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 639.0 | 153.3 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 735.7 | 176.4 | 4.17× faster |
| eye | 2 × 2 | 1,448.2 | 346.8 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,500.0 | 3,700.0 | 4.19× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,792.0 | 903.5 | 4.20× faster |
| cross | 1,024 × 3 | 26,271.0 | 6,256.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 733.4 | 174.6 | 4.20× faster |
| operator.xor | 3 elements | 475.5 | 113.2 | 4.20× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,262.5 | 300.5 | 4.20× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,229.7 | 292.6 | 4.20× faster |
| positive | 1,024 elements | 833.9 | 197.5 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,100.0 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,265.2 | 535.9 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 731.5 | 172.9 | 4.23× faster |
| linalg.det | 32 × 32 | 10,812.0 | 2,554.1 | 4.23× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.8 | 310.9 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.2 | 263.3 | 4.24× faster |
| integer operator.add | 3 elements, int64 | 450.5 | 106.3 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,931.6 | 690.6 | 4.25× faster |
| interp.unordered | 3 elements | 1,029.3 | 241.8 | 4.26× faster |
| integer operator.less | 3 elements, int64 | 455.5 | 106.9 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 771.3 | 181.0 | 4.26× faster |
| operator.right shift | 3 elements | 475.4 | 111.5 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 353.1 | 82.8 | 4.26× faster |
| identity | 32 × 32 | 2,125.8 | 498.3 | 4.27× faster |
| 2D vector addition | existing row, tuple as left operand | 727.8 | 170.4 | 4.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,435.0 | 570.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 735.5 | 172.1 | 4.27× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,721.5 | 636.5 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,564.1 | 1,066.8 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,253.5 | 526.6 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| integer operator.greater | 3 elements, int64 | 458.2 | 106.8 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 362.5 | 84.4 | 4.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 658.5 | 153.0 | 4.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 465.0 | 108.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,327.7 | 308.2 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 769.9 | 178.7 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,304.3 | 302.3 | 4.31× faster |
| integer operator.bitwise or | 3 elements, int64 | 469.9 | 108.9 | 4.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,750.0 | 1,100.0 | 4.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,405.9 | 1,248.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,700.0 | 2,700.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| integer operator.greater equal | 3 elements, int64 | 484.7 | 111.8 | 4.34× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,170.0 | 500.0 | 4.34× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,385.8 | 319.0 | 4.34× faster |
| interp | 3 elements | 1,062.8 | 244.0 | 4.36× faster |
| copy | 1,024 elements | 912.0 | 209.3 | 4.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,243.4 | 285.2 | 4.36× faster |
| integer divide | 3 elements, int64 | 965.1 | 221.3 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| integer operator.less equal | 3 elements, int64 | 464.8 | 106.5 | 4.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,896.3 | 1,351.0 | 4.36× faster |
| integer true divide | 3 elements, int64 | 967.8 | 221.5 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.1 | 294.5 | 4.37× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,622.0 | 828.5 | 4.37× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,138.5 | 260.2 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 362.5 | 82.8 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,510.0 | 1,030.0 | 4.38× faster |
| integer operator.equal | 3 elements, int64 | 465.9 | 106.3 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,238.3 | 282.0 | 4.39× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,147.5 | 261.3 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 771.8 | 175.2 | 4.41× faster |
| diff | 1,024 elements | 3,014.2 | 684.2 | 4.41× faster |
| integer operator.not equal | 3 elements, int64 | 466.4 | 105.7 | 4.41× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,020.3 | 684.0 | 4.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,065.0 | 1,370.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 699.9 | 4.43× faster |
| integer operator.multiply | 3 elements, int64 | 464.8 | 104.7 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 990.0 | 4.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 704.5 | 158.5 | 4.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,450.0 | 3,700.0 | 4.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 705.2 | 158.5 | 4.45× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 756.1 | 169.9 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.6 | 292.2 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 3,700.0 | 4.46× faster |
| 3D vector addition | existing row, tuple as left operand | 769.9 | 172.6 | 4.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,325.0 | 745.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 1,400.0 | 4.46× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 356.2 | 79.7 | 4.47× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 356.2 | 79.7 | 4.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,468.0 | 999.2 | 4.47× faster |
| integer operator.subtract | 3 elements, int64 | 470.0 | 105.1 | 4.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,550.0 | 3,700.0 | 4.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 667.5 | 149.2 | 4.47× faster |
| operator.left shift | 3 elements | 487.0 | 108.8 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,126.6 | 251.6 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,200.0 | 5,400.0 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,737.1 | 4,848.4 | 4.48× faster |
| Output reuse: less | 8 × 3, float64 | 674.8 | 150.5 | 4.48× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,353.0 | 301.3 | 4.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.5 | 292.2 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,156.6 | 257.4 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| in-place mod | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,890.0 | 420.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.4 | 235.2 | 4.50× faster |
| Output reuse: greater | 8 × 3, float64 | 665.3 | 147.7 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.8 | 235.9 | 4.51× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,394.8 | 309.0 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 5,000.0 | 4.52× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,100.0 | 4.52× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 346.9 | 76.6 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.8 | 240.6 | 4.54× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,409.5 | 310.5 | 4.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,635.0 | 800.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| full like | 3 elements | 1,136.2 | 249.8 | 4.55× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,820.0 | 400.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,116.4 | 4,853.5 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,300.0 | 1,600.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 3D vector subtraction | existing row, tuple as left operand | 807.3 | 176.3 | 4.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,296.9 | 283.2 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| integer positive | 1,024 elements, int64 | 888.8 | 193.5 | 4.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 665.5 | 144.7 | 4.60× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,000.0 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,160.5 | 251.6 | 4.61× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 795.7 | 172.5 | 4.61× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,475.0 | 1,620.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,298.0 | 4,614.8 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,511.0 | 327.2 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,145.3 | 248.0 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 5,000.0 | 4.62× faster |
| degrees | 1,024 elements | 1,994.2 | 431.6 | 4.62× faster |
| outer | 1,024 elements | 16,804.5 | 3,636.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,400.0 | 1,600.0 | 4.62× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 19,352.7 | 4,177.4 | 4.63× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 760.9 | 164.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,850.0 | 5,350.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.0 | 4,800.0 | 4.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,521.3 | 327.3 | 4.65× faster |
| trace | 1 × 3 | 1,324.0 | 284.5 | 4.65× faster |
| vecdot | 3 elements | 867.0 | 186.2 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,700.0 | 5,300.0 | 4.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,850.0 | 4,900.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,480.0 | 745.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 4,900.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 4,700.0 | 4.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,217.5 | 260.1 | 4.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.0 | 950.0 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 4,800.0 | 4.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,525.0 | 325.3 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,850.0 | 4,650.0 | 4.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,821.9 | 4,642.6 | 4.70× faster |
| broadcast to | 3 elements | 2,303.8 | 490.0 | 4.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,680.0 | 570.0 | 4.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,727.7 | 1,218.0 | 4.70× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,773.2 | 1,652.8 | 4.70× faster |
| rad2deg | 1,024 elements | 2,024.6 | 430.1 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,100.0 | 4.71× faster |
| Output reuse: round | 512 × 3, float64 | 1,676.5 | 355.5 | 4.72× faster |
| operator.xor | 1,024 elements | 1,284.4 | 271.9 | 4.72× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 794.8 | 168.2 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,750.8 | 4,812.9 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,112.1 | 869.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,162.1 | 245.7 | 4.73× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,171.7 | 670.3 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,164.5 | 246.1 | 4.73× faster |
| full | 3 elements | 867.7 | 183.3 | 4.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 253.1 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,137.5 | 239.8 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,871.1 | 815.6 | 4.75× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,900.0 | 400.0 | 4.75× faster |
| stack | 1,024 elements | 3,155.1 | 662.9 | 4.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,042.0 | 638.3 | 4.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,410.0 | 925.0 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,800.0 | 5,200.0 | 4.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,344.2 | 1,326.8 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,759.4 | 4,544.5 | 4.79× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,606.5 | 5,121.8 | 4.80× faster |
| nonzero | 1,024 elements | 4,607.5 | 956.3 | 4.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| unique: return index | 512 elements | 15,570.0 | 3,230.0 | 4.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 1,400.0 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,178.9 | 244.5 | 4.82× faster |
| moveaxis | 16 × 64 | 2,448.5 | 507.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 71,619.0 | 14,812.5 | 4.84× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 25,197.7 | 5,204.8 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,880.1 | 1,212.5 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 4,700.0 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,243.8 | 256.3 | 4.85× faster |
| searchsorted | 1,024 elements | 14,754.8 | 3,039.8 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| isposinf | 1,024 elements | 3,033.8 | 624.5 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,174.6 | 4,558.6 | 4.86× faster |
| moveaxis | 1 × 3 | 2,475.8 | 508.5 | 4.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,582.8 | 4,432.4 | 4.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 703.7 | 144.5 | 4.87× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,566.0 | 4,420.7 | 4.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,800.0 | 1,800.0 | 4.89× faster |
| matmul | 3 elements | 890.9 | 181.6 | 4.91× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 72,852.5 | 14,840.0 | 4.91× faster |
| full like | 1,024 elements | 1,449.2 | 295.0 | 4.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.5 | 229.7 | 4.91× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,031.7 | 820.0 | 4.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,237.9 | 251.6 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,161.5 | 840.0 | 4.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,300.0 | 4,900.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,907.8 | 3,203.5 | 4.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,390.5 | 481.2 | 4.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 728.3 | 146.5 | 4.97× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,964.5 | 4,416.0 | 4.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 4,500.0 | 4.98× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,450.0 | 2,300.0 | 4.98× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,239.5 | 248.8 | 4.98× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,145.0 | 831.5 | 4.98× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,120.5 | 826.5 | 4.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,450.0 | 4,300.0 | 4.99× faster |
| all | 1,024 elements | 3,331.3 | 667.8 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,000.0 | 1,800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,811.0 | 2,161.5 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,172.7 | 234.4 | 5.00× faster |
| right shift | 1,024 elements | 1,866.1 | 372.7 | 5.01× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,546.0 | 1,705.5 | 5.01× faster |
| full | 1,024 elements | 1,174.5 | 234.3 | 5.01× faster |
| flatnonzero | 1,024 elements | 5,206.5 | 1,036.5 | 5.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,400.0 | 5.04× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,696.2 | 534.5 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,100.0 | 1,800.0 | 5.06× faster |
| integer operator.positive | 1,024 elements, int64 | 919.5 | 181.6 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,443.8 | 1,073.8 | 5.07× faster |
| around | 1,024 elements | 1,698.0 | 334.8 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,377.3 | 1,246.5 | 5.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,638.3 | 515.6 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,895.2 | 370.0 | 5.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,586.7 | 1,090.2 | 5.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,870.0 | 560.0 | 5.12× faster |
| prod | 1,024 elements | 2,562.0 | 498.8 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,250.0 | 1,800.0 | 5.14× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,480.0 | 1,650.0 | 5.14× faster |
| broadcast to | 1,024 elements | 2,336.0 | 454.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,866.8 | 4,436.7 | 5.15× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,099.5 | 213.3 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 599.9 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 599.9 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,778.5 | 343.8 | 5.17× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,421.3 | 3,754.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,784.4 | 344.5 | 5.18× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,506.5 | 11,282.3 | 5.19× faster |
| hstack | 1,024 elements | 2,334.0 | 448.9 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,637.5 | 4,348.8 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 1,200.0 | 5.21× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 75,238.5 | 14,444.3 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,477.7 | 4,310.5 | 5.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,303.1 | 4,270.7 | 5.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 717.2 | 137.3 | 5.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 726.2 | 139.0 | 5.22× faster |
| round | 1,024 elements | 1,519.1 | 290.5 | 5.23× faster |
| Output reuse: hypot | 8 × 3, float64 | 755.7 | 144.5 | 5.23× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 17,767.8 | 3,397.4 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 2,600.0 | 5.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,362.5 | 4,275.0 | 5.23× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 17,798.1 | 3,388.7 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 31,767.5 | 6,035.9 | 5.26× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 18,681.6 | 3,545.2 | 5.27× faster |
| meshgrid | two 32-element vectors | 13,510.2 | 2,561.5 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,321.1 | 4,229.3 | 5.28× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 768.7 | 145.3 | 5.29× faster |
| Output reuse: mean | 512 × 3, float64 | 10,308.7 | 1,947.7 | 5.29× faster |
| repeat | 3 elements | 1,008.8 | 190.5 | 5.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| ravel multi index | 3 elements | 1,398.8 | 263.5 | 5.31× faster |
| where | 3 elements | 945.6 | 177.9 | 5.32× faster |
| Arguments: unique equal nan | 512 elements | 13,365.0 | 2,510.0 | 5.32× faster |
| Arguments: fromiter count | 512 Python integers | 8,665.0 | 1,625.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| hypot | 1,024 elements | 5,439.9 | 1,019.7 | 5.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,629.7 | 1,805.0 | 5.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,067.2 | 1,136.3 | 5.34× faster |
| fabs | 1,024 elements | 2,600.0 | 486.7 | 5.34× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,830.5 | 4,445.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,650.3 | 3,646.2 | 5.39× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,814.0 | 1,077.5 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 499.9 | 5.40× faster |
| broadcast shapes | 3 elements | 1,463.5 | 270.8 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 875.7 | 161.6 | 5.42× faster |
| Array method: mean | 1,024 elements | 2,765.5 | 508.7 | 5.44× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 19,498.9 | 3,583.7 | 5.44× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,098.8 | 753.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| searchsorted | 3 elements | 1,073.0 | 196.8 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,098.4 | 1,116.8 | 5.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,973.4 | 722.7 | 5.50× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,925.1 | 3,441.3 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,793.4 | 1,052.3 | 5.51× faster |
| Column-major output: add | 128 × 256, int64, transposed | 18,680.8 | 3,385.3 | 5.52× faster |
| indices | 32 × 32 | 4,042.0 | 732.0 | 5.52× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,350.0 | 2,230.0 | 5.54× faster |
| broadcast shapes | 1,024 elements | 1,504.7 | 271.3 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,978.1 | 708.2 | 5.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,650.0 | 2,600.0 | 5.63× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 18,966.6 | 3,361.8 | 5.64× faster |
| operator.right shift | 1,024 elements | 2,091.9 | 369.9 | 5.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| integer operator.true divide | 3 elements, int64 | 1,044.0 | 184.2 | 5.67× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 797.5 | 140.7 | 5.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,784.0 | 667.2 | 5.67× faster |
| random.randint | 1,024 elements | 12,205.5 | 2,152.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,496.9 | 263.3 | 5.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,100.0 | 1,600.0 | 5.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,510.0 | 1,845.0 | 5.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,700.0 | 5.71× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 186,419.5 | 32,667.0 | 5.71× faster |
| left shift | 1,024 elements | 1,572.3 | 275.3 | 5.71× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,600.0 | 5.73× faster |
| Arguments: index range | 8 × 3, float64 | 2,356.5 | 411.2 | 5.73× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,164.8 | 377.3 | 5.74× faster |
| take | 3 elements | 1,027.5 | 179.0 | 5.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,865.0 | 2,240.0 | 5.74× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,209.7 | 1,777.5 | 5.74× faster |
| zeros like: dtype=bool | 8 elements | 1,150.0 | 200.0 | 5.75× faster |
| interp | 1,024 elements | 8,017.5 | 1,389.3 | 5.77× faster |
| argmax | 3 elements | 1,094.7 | 189.5 | 5.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,494.1 | 258.6 | 5.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,050.0 | 2,600.0 | 5.79× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,076.8 | 703.7 | 5.79× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,310.0 | 226.0 | 5.80× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,615.8 | 3,728.2 | 5.80× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,527.7 | 28,367.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D vector cross product | pre-existing rows | 460.0 | 79.2 | 5.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,825.4 | 657.0 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,698.8 | 291.4 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| sum | 1,024 elements | 1,722.9 | 295.0 | 5.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,700.0 | 5.85× faster |
| argsort | 3 elements, non-monotonic | 1,271.2 | 217.0 | 5.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,285.0 | 560.0 | 5.87× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,719.1 | 293.0 | 5.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,665.2 | 283.6 | 5.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,165.0 | 1,730.0 | 5.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,773.8 | 810.9 | 5.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,700.0 | 5.89× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 765.0 | 129.8 | 5.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| fromiter | 1,024 elements | 17,978.5 | 3,044.0 | 5.91× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 762.0 | 129.0 | 5.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,702.3 | 457.0 | 5.91× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,270.3 | 4,269.3 | 5.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,333.2 | 900.8 | 5.92× faster |
| Arguments: index range | 512 × 3, float64 | 30,350.0 | 5,105.0 | 5.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,950.0 | 1,500.0 | 5.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,950.0 | 1,500.0 | 5.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,000.0 | 1,500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 600.0 | 6.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 682.5 | 113.0 | 6.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,650.0 | 1,100.0 | 6.05× faster |
| stack | 3 elements | 2,403.0 | 395.1 | 6.08× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,045.0 | 500.0 | 6.09× faster |
| zeros like: dtype=bool | 512 elements | 1,250.0 | 205.0 | 6.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,478.9 | 404.7 | 6.13× faster |
| Arguments: take clip | 512 × 3, float64 | 6,050.0 | 980.0 | 6.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,639.3 | 426.8 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,950.0 | 800.0 | 6.19× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=int | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,880.0 | 2,875.0 | 6.22× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,220.0 | 1,000.0 | 6.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,710.0 | 1,720.0 | 6.23× faster |
| argmin | 3 elements | 1,072.5 | 171.7 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,106.0 | 495.5 | 6.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,387.1 | 858.2 | 6.28× faster |
| array | 1,024 elements | 35,528.0 | 5,657.4 | 6.28× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| Output reuse: stack | 8 × 3, float64 | 2,788.2 | 439.5 | 6.34× faster |
| expand dims | 3 elements | 1,486.7 | 234.0 | 6.35× faster |
| argwhere | 1,024 elements | 7,292.3 | 1,146.2 | 6.36× faster |
| Array method: any | 1,024 elements | 2,444.5 | 384.0 | 6.37× faster |
| operator.left shift | 1,024 elements | 1,676.7 | 263.2 | 6.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,190.0 | 970.0 | 6.38× faster |
| Array method: sum | 3 elements | 616.9 | 96.6 | 6.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,737.0 | 1,210.2 | 6.39× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,473.8 | 230.5 | 6.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| expand dims | 1,024 elements | 1,500.5 | 234.0 | 6.41× faster |
| Output reuse: stack | 512 × 3, float64 | 7,463.8 | 1,162.2 | 6.42× faster |
| zeros like: dtype=int | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,410.0 | 11,065.0 | 6.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,850.0 | 4,150.0 | 6.47× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,586.2 | 2,712.6 | 6.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,024.0 | 466.2 | 6.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 2,650.0 | 6.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.0 | 630.0 | 6.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 2,600.0 | 6.50× faster |
| around | 3 elements | 1,177.3 | 180.8 | 6.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,968.0 | 606.0 | 6.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,615.0 | 10,900.0 | 6.57× faster |
| ones | 1,024 elements | 1,185.2 | 180.3 | 6.57× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,811.1 | 2,709.4 | 6.57× faster |
| ravel multi index | 1,024 elements | 6,589.3 | 1,002.3 | 6.57× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,402.5 | 3,556.7 | 6.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,700.0 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,900.0 | 3,000.0 | 6.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 2,500.0 | 6.64× faster |
| take | 1,024 elements | 4,490.7 | 675.8 | 6.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,450.0 | 2,900.0 | 6.71× faster |
| zeros like: dtype=float | 512 elements | 1,410.0 | 210.0 | 6.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,528.9 | 227.7 | 6.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,977.5 | 1,928.2 | 6.73× faster |
| operator.matmul | 3 elements | 950.5 | 141.2 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 610.0 | 6.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,065.0 | 9,585.0 | 6.79× faster |
| meshgrid | two 3-element vectors | 11,900.0 | 1,748.0 | 6.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,580.0 | 670.0 | 6.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,744.5 | 984.8 | 6.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 350.0 | 6.86× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,145.7 | 895.7 | 6.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| array split | 1,024 elements | 6,812.8 | 989.5 | 6.89× faster |
| split | 1,024 elements | 7,533.8 | 1,093.8 | 6.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,082.0 | 301.7 | 6.90× faster |
| radians | 1,024 elements | 2,001.4 | 289.5 | 6.91× faster |
| Array method: mean | 3 elements | 2,354.2 | 340.0 | 6.92× faster |
| deg2rad | 1,024 elements | 2,007.9 | 288.0 | 6.97× faster |
| split | 3 elements | 6,536.0 | 935.0 | 6.99× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,675.0 | 810.0 | 7.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.0 | 470.0 | 7.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,165.0 | 450.0 | 7.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,536.0 | 642.5 | 7.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,650.0 | 2,500.0 | 7.06× faster |
| Output reuse: prod | 512 × 3, float64 | 6,534.2 | 924.8 | 7.07× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,546.1 | 218.8 | 7.07× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 785.2 | 110.9 | 7.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,265.0 | 460.0 | 7.10× faster |
| array split | 3 elements | 5,980.0 | 842.3 | 7.10× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 789.8 | 110.9 | 7.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,693.7 | 936.3 | 7.15× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 793.8 | 110.9 | 7.16× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 785.9 | 109.4 | 7.18× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 787.5 | 109.4 | 7.20× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,571.3 | 1,600.7 | 7.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 793.7 | 109.4 | 7.26× faster |
| sin | 1,024 elements | 4,174.9 | 575.3 | 7.26× faster |
| indices | 2 × 2 | 2,572.5 | 353.8 | 7.27× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,200.0 | 4,150.0 | 7.28× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,660.0 | 640.0 | 7.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,740.0 | 4,220.0 | 7.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,355.0 | 460.0 | 7.29× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,561.8 | 898.2 | 7.31× faster |
| ones like | 1,024 elements | 1,632.0 | 222.7 | 7.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,690.0 | 230.0 | 7.35× faster |
| Output reuse: amax | 8 × 3, float64 | 2,281.3 | 310.0 | 7.36× faster |
| inner | 3 elements | 951.5 | 128.8 | 7.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,845.0 | 9,040.0 | 7.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,699.9 | 3,200.0 | 7.41× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,019.2 | 2,430.5 | 7.41× faster |
| cos | 1,024 elements | 4,291.1 | 578.3 | 7.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 570.0 | 7.44× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,550.0 | 208.0 | 7.45× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,576.5 | 345.3 | 7.46× faster |
| Output reuse: amin | 8 × 3, float64 | 2,265.0 | 303.2 | 7.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,135.5 | 815.8 | 7.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,640.0 | 610.0 | 7.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,190.0 | 550.0 | 7.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| ones like | 3 elements | 1,308.2 | 171.5 | 7.63× faster |
| cumsum | 3 elements | 1,564.3 | 204.5 | 7.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,199.6 | 1,846.5 | 7.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,891.3 | 760.0 | 7.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,329.7 | 300.4 | 7.76× faster |
| zeros like | 1,024 elements | 1,386.9 | 178.8 | 7.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,516.8 | 968.8 | 7.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,910.0 | 890.0 | 7.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,985.0 | 255.3 | 7.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,523.4 | 961.7 | 7.82× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 3,000.0 | 7.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,615.0 | 40,790.0 | 7.84× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,482.0 | 824.0 | 7.87× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 17,747.0 | 2,246.2 | 7.90× faster |
| round | 3 elements | 1,080.4 | 136.7 | 7.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,441.0 | 941.4 | 7.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,610.0 | 580.0 | 7.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,700.0 | 3,100.0 | 7.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 24,800.0 | 3,100.0 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,680.0 | 210.0 | 8.00× faster |
| ones | 3 elements | 909.2 | 113.4 | 8.02× faster |
| Output reuse: std | 512 × 3, float64 | 29,420.5 | 3,653.3 | 8.05× faster |
| Arguments: interp period | 8 elements | 11,099.2 | 1,377.8 | 8.06× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,790.0 | 590.0 | 8.12× faster |
| prod | 3 elements | 1,412.3 | 172.7 | 8.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,440.3 | 2,620.5 | 8.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 600.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 600.0 | 8.33× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,605.5 | 3,291.3 | 8.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,274.6 | 1,690.6 | 8.44× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,188.5 | 258.7 | 8.46× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 35,117.5 | 4,144.3 | 8.47× faster |
| 3D vector dot product | pre-existing rows | 682.5 | 80.4 | 8.49× faster |
| Output reuse: round | 8 × 3, float64 | 1,079.3 | 127.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 600.0 | 8.50× faster |
| random.uniform | 3 elements | 2,091.8 | 245.5 | 8.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,290.0 | 3,320.0 | 8.52× faster |
| dot | 3 elements | 688.4 | 80.3 | 8.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 600.0 | 8.58× faster |
| 2D vector dot product | pre-existing rows | 686.5 | 79.9 | 8.59× faster |
| linspace | 1,024 elements | 5,995.7 | 697.7 | 8.59× faster |
| Output reuse: sum | 8 × 3, float64 | 2,022.0 | 233.8 | 8.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,190.0 | 600.0 | 8.65× faster |
| mean | 1,024 elements | 3,086.3 | 356.5 | 8.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,091.2 | 241.0 | 8.68× faster |
| clip | 3 elements | 2,016.1 | 231.8 | 8.70× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,809.5 | 207.8 | 8.71× faster |
| linspace: dtype=int64 | 8 samples | 6,010.0 | 690.0 | 8.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| repeat | 1,024 elements | 6,748.8 | 768.7 | 8.78× faster |
| hstack | 3 elements | 1,611.6 | 182.4 | 8.84× faster |
| diagflat | 32 elements | 4,814.5 | 544.2 | 8.85× faster |
| diagflat | 3 elements | 4,281.5 | 480.0 | 8.92× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,142.5 | 238.7 | 8.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| tile | 1,024 elements | 3,534.5 | 392.2 | 9.01× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,595.0 | 3,280.0 | 9.02× faster |
| Output reuse: var | 512 × 3, float64 | 28,709.2 | 3,162.5 | 9.08× faster |
| zeros like | 3 elements | 1,109.3 | 122.1 | 9.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,936.0 | 212.3 | 9.12× faster |
| outer | 3 elements | 2,192.7 | 239.5 | 9.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 300.0 | 9.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,463.5 | 377.5 | 9.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,050.7 | 113.5 | 9.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,830.0 | 197.0 | 9.29× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,767.2 | 190.2 | 9.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 776.2 | 82.5 | 9.41× faster |
| isneginf | 3 elements | 1,639.0 | 174.2 | 9.41× faster |
| unique: return index | 8 elements | 5,270.0 | 560.0 | 9.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,889.5 | 411.5 | 9.45× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 759.5 | 80.3 | 9.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,880.0 | 3,250.0 | 9.50× faster |
| ptp | 3 elements | 2,385.7 | 250.3 | 9.53× faster |
| linspace: dtype=float64 | 8 samples | 5,440.0 | 570.0 | 9.54× faster |
| interp.periodic | 3 elements | 11,016.7 | 1,153.3 | 9.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,412.3 | 356.7 | 9.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,510.0 | 3,380.0 | 9.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,680.0 | 2,980.0 | 9.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,300.0 | 2,500.0 | 9.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,873.8 | 294.5 | 9.76× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,876.6 | 291.4 | 9.87× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,834.7 | 185.7 | 9.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,040.0 | 510.0 | 9.88× faster |
| any | 3 elements | 2,247.8 | 227.3 | 9.89× faster |
| cumprod | 3 elements | 1,480.4 | 149.0 | 9.94× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,205.8 | 221.7 | 9.95× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,337.0 | 234.3 | 9.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,802.5 | 180.0 | 10.01× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,230.0 | 222.0 | 10.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,230.0 | 520.0 | 10.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,050.0 | 700.0 | 10.07× faster |
| Arguments: std correction | 512 × 3, float64 | 31,220.0 | 3,095.0 | 10.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| Arguments: unique options | 512 elements | 33,010.0 | 3,255.0 | 10.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| Arguments: var correction | 512 × 3, float64 | 29,990.0 | 2,930.0 | 10.24× faster |
| squared length | 16,384 values, stepped bool | 7,179.0 | 700.0 | 10.26× faster |
| nansum | 1,024 elements, finite/NaN | 9,586.8 | 934.2 | 10.26× faster |
| unique: axis=0, return counts | 512 × 2 | 223,680.0 | 21,780.0 | 10.27× faster |
| amin | 3 elements | 1,353.2 | 131.6 | 10.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,760.0 | 2,790.0 | 10.31× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,090.0 | 590.0 | 10.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| amax | 3 elements | 1,307.2 | 126.5 | 10.33× faster |
| tan | 1,024 elements | 6,474.5 | 621.1 | 10.42× faster |
| Output reuse: take | 512 × 3, float64 | 5,991.0 | 571.5 | 10.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,050.0 | 195.0 | 10.51× faster |
| arccos | 1,024 elements | 6,513.9 | 618.9 | 10.52× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,838.8 | 361.8 | 10.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,650.0 | 2,600.0 | 10.63× faster |
| squared length | 3 elements | 757.9 | 71.2 | 10.64× faster |
| 3D vector squared length | pre-existing rows | 760.2 | 71.3 | 10.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 1,200.0 | 10.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,230.0 | 490.0 | 10.67× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,426.5 | 227.2 | 10.68× faster |
| 2D vector squared length | pre-existing rows | 759.2 | 70.6 | 10.75× faster |
| sum | 3 elements | 1,371.8 | 127.3 | 10.78× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,115.0 | 380.0 | 10.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,791.3 | 165.0 | 10.86× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,855.0 | 5,035.0 | 10.89× faster |
| Output reuse: all | 8 × 3, float64 | 2,219.8 | 203.2 | 10.92× faster |
| std | 1,024 elements | 12,957.0 | 1,183.5 | 10.95× faster |
| Output reuse: clip | 8 × 3, float64 | 2,304.7 | 210.3 | 10.96× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,050.0 | 5,000.0 | 11.01× faster |
| unique: axis=0, return index | 512 × 2 | 243,515.0 | 22,000.0 | 11.07× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,000.0 | 360.0 | 11.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,814.8 | 1,512.5 | 11.12× faster |
| linspace: dtype=bool | 8 samples | 5,785.0 | 520.0 | 11.12× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 52,930.0 | 4,755.0 | 11.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,896.5 | 1,503.1 | 11.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,615.0 | 4,945.0 | 11.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,570.0 | 5,095.0 | 11.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,280.0 | 5,135.0 | 11.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.0 | 1,200.0 | 11.38× faster |
| var | 1,024 elements | 12,593.2 | 1,100.2 | 11.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,550.0 | 4,500.0 | 11.46× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,848.5 | 248.0 | 11.49× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,850.0 | 4,600.0 | 11.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,900.0 | 2,600.0 | 11.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,896.1 | 1,468.0 | 11.51× faster |
| Output reuse: any | 8 × 3, float64 | 2,255.3 | 195.8 | 11.52× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,056.2 | 264.5 | 11.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,084.8 | 1,476.2 | 11.57× faster |
| Output reuse: all | 512 × 3, float64 | 9,992.0 | 863.2 | 11.58× faster |
| Output reuse: take | 8 × 3, float64 | 1,867.5 | 161.0 | 11.60× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,300.0 | 5,020.0 | 11.61× faster |
| linspace: retstep=True | 8 samples | 4,800.0 | 410.0 | 11.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,011.5 | 425.3 | 11.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 1,100.0 | 11.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,801.6 | 236.7 | 11.84× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 262,635.0 | 22,170.0 | 11.85× faster |
| isposinf | 3 elements | 2,090.0 | 175.0 | 11.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,096.5 | 342.2 | 11.97× faster |
| linspace: endpoint=False | 8 samples | 4,430.0 | 370.0 | 11.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,149.2 | 262.5 | 12.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 250.0 | 12.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,520.0 | 210.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,250.0 | 1,100.0 | 12.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,139.8 | 342.6 | 12.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,589.5 | 211.0 | 12.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,945.0 | 4,790.0 | 12.31× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,216.8 | 260.7 | 12.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,500.0 | 1,800.0 | 12.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,551.8 | 122.3 | 12.69× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,605.0 | 205.2 | 12.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,760.0 | 530.0 | 12.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,835.0 | 1,630.0 | 12.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| Array method: all | 3 elements | 1,296.6 | 100.1 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,600.0 | 1,800.0 | 13.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,205.0 | 1,540.0 | 13.12× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,689.0 | 280.8 | 13.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,220.0 | 1,530.0 | 13.22× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 737,220.5 | 55,356.7 | 13.32× faster |
| mean | 3 elements | 2,639.2 | 197.3 | 13.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,890.0 | 1,245.0 | 13.57× faster |
| sum | 128 values, packed bool | 2,498.3 | 183.8 | 13.59× faster |
| any | 1,024 elements | 3,140.0 | 229.5 | 13.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,353.8 | 244.7 | 13.71× faster |
| tile | 3 elements | 2,840.2 | 206.7 | 13.74× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,835.2 | 2,316.0 | 13.75× faster |
| random.seed | seed value | 1,409.2 | 102.5 | 13.75× faster |
| unravel index | 1,024 elements | 15,418.8 | 1,114.7 | 13.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,970.3 | 852.0 | 14.05× faster |
| linalg.norm | 3 elements | 1,318.2 | 91.7 | 14.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,600.3 | 248.2 | 14.51× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,312.2 | 159.0 | 14.54× faster |
| 3D vector length (norm) | pre-existing rows | 1,311.3 | 89.9 | 14.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 399.9 | 14.75× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,410.8 | 637.0 | 14.77× faster |
| 2D vector length (norm) | pre-existing rows | 1,310.2 | 88.6 | 14.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,140.0 | 1,700.0 | 14.79× faster |
| distance | 3 elements | 1,953.9 | 131.3 | 14.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,614.0 | 242.0 | 14.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,001.6 | 802.3 | 14.96× faster |
| 3D vector squared distance | pre-existing rows | 1,286.2 | 85.9 | 14.97× faster |
| 3D vector distance | pre-existing rows | 1,967.8 | 131.4 | 14.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| all | 3 elements | 2,100.5 | 139.9 | 15.01× faster |
| 2D vector distance | pre-existing rows | 1,950.1 | 129.3 | 15.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,335.0 | 3,835.0 | 15.21× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 201,886.3 | 13,241.0 | 15.25× faster |
| squared distance | 3 elements | 1,300.5 | 85.2 | 15.26× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,280.0 | 3,810.0 | 15.30× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,850.0 | 185.0 | 15.41× faster |
| argwhere | 3 elements | 2,264.2 | 146.9 | 15.41× faster |
| roll | 1,024 elements | 7,729.8 | 499.8 | 15.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,225.0 | 3,765.0 | 15.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,815.0 | 3,730.0 | 15.77× faster |
| 2D vector squared distance | pre-existing rows | 1,290.0 | 81.8 | 15.77× faster |
| random.randint | 3 elements | 4,819.8 | 305.5 | 15.78× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,350.0 | 210.0 | 15.95× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,386.0 | 1,446.5 | 16.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,664.2 | 226.5 | 16.18× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,926.5 | 118.0 | 16.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 300.0 | 16.33× faster |
| determinant | 3 × 3 | 2,871.0 | 173.8 | 16.52× faster |
| linalg.det | 3 × 3 | 2,899.3 | 174.7 | 16.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,050.0 | 900.0 | 16.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,050.0 | 900.0 | 16.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,450.0 | 800.0 | 16.81× faster |
| in-place mod | 1,024 elements | 8,500.0 | 500.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,393.5 | 357.0 | 17.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,250.0 | 900.0 | 18.06× faster |
| unique | 1,024 elements | 13,357.0 | 737.3 | 18.12× faster |
| normalize | 3 elements | 2,135.6 | 116.4 | 18.35× faster |
| roll | 3 elements | 7,038.8 | 382.5 | 18.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,880.0 | 3,000.0 | 18.63× faster |
| 3D vector normalization | pre-existing rows | 2,214.6 | 117.7 | 18.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,150.0 | 750.0 | 18.87× faster |
| nanmin | 3 elements, finite/NaN | 2,978.0 | 157.3 | 18.93× faster |
| 2D vector normalization | pre-existing rows | 2,182.4 | 115.2 | 18.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,178.9 | 220.3 | 18.97× faster |
| nanmax | 3 elements, finite/NaN | 3,035.7 | 159.0 | 19.09× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,484.8 | 234.1 | 19.16× faster |
| unique: return counts | 8 elements | 9,415.0 | 490.0 | 19.21× faster |
| Output reuse: mean | 8 × 3, float64 | 4,428.0 | 230.3 | 19.23× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,924.0 | 359.5 | 19.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,950.0 | 600.0 | 19.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 228.1 | 19.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 600.0 | 20.17× faster |
| Output reuse: any | 512 × 3, float64 | 9,387.5 | 464.8 | 20.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,300.0 | 800.0 | 20.38× faster |
| linspace | 3 elements | 4,750.0 | 231.5 | 20.52× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,600.0 | 3,460.0 | 20.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,110.0 | 730.0 | 20.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,486.3 | 215.6 | 20.81× faster |
| Output reuse: var | 8 × 3, float64 | 10,982.3 | 527.3 | 20.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,399.5 | 683.5 | 21.07× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 80,260.0 | 3,805.0 | 21.09× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,959.5 | 514.5 | 21.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 550.0 | 21.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,380.0 | 2,515.0 | 21.62× faster |
| Output reuse: std | 8 × 3, float64 | 11,686.3 | 532.8 | 21.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,300.0 | 600.0 | 22.17× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,351.0 | 284.7 | 22.31× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,015.0 | 3,535.0 | 22.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,625.0 | 2,420.0 | 22.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,470.0 | 800.0 | 23.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,900.0 | 600.0 | 23.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,050.0 | 600.0 | 23.42× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,865.0 | 3,350.0 | 23.84× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,470.0 | 1,022.7 | 23.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,442.7 | 226.2 | 24.06× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 38,896.8 | 1,611.0 | 24.14× faster |
| Arguments: unique equal nan | 8 elements | 9,697.0 | 401.5 | 24.15× faster |
| Array protocol: contains | 3 int64 elements | 1,657.9 | 67.9 | 24.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,390.0 | 2,400.0 | 24.75× faster |
| Arguments: var correction | 8 × 3, float64 | 10,703.3 | 431.2 | 24.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,400.0 | 600.0 | 25.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,500.0 | 600.0 | 25.83× faster |
| nansum | 3 elements, finite/NaN | 4,214.7 | 160.8 | 26.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,477.8 | 431.0 | 26.63× faster |
| Arguments: unique options | 8 elements | 18,298.0 | 685.7 | 26.69× faster |
| unique: return counts | 512 elements | 12,840.0 | 480.0 | 26.75× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,463.2 | 834.0 | 26.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,753.5 | 172.0 | 27.64× faster |
| Arguments: std correction | 8 × 3, float64 | 11,304.8 | 368.5 | 30.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,868.2 | 348.0 | 31.23× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,498.5 | 351.5 | 32.71× faster |
| unique | 3 elements | 8,200.0 | 222.2 | 36.90× faster |
| isclose | 3 elements | 15,031.5 | 399.0 | 37.67× faster |
| sum | 16,384 values, packed bool | 15,608.0 | 376.2 | 41.49× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,203.5 | 902.5 | 46.76× faster |
| std | 3 elements | 11,030.0 | 214.0 | 51.54× faster |
| unique: axis=0, return index | 8 × 2 | 32,160.0 | 610.0 | 52.72× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 129,742.5 | 2,365.5 | 54.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,185.0 | 850.0 | 57.86× faster |
| unique: axis=0, return counts | 8 × 2 | 38,025.0 | 610.0 | 62.34× faster |
| var | 3 elements | 9,921.5 | 151.5 | 65.49× faster |
| allclose | 3 elements | 17,138.2 | 259.0 | 66.17× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 34,954.0 | 308.7 | 113.23× faster |
| cross | 3 elements | 16,828.0 | 127.9 | 131.57× faster |
| 3D vector cross product | pre-existing rows | 17,179.0 | 126.2 | 136.13× faster |
| Array protocol: repr | 3 int64 elements | 22,784.0 | 99.7 | 228.53× faster |
| coplanar | 4 points | 23,991.8 | 72.5 | 330.92× faster |
| coplanar | 1,024 points | 1,441,586.5 | 2,180.0 | 661.28× faster |
| get vector math | Python setting | — | 68.8 | — |
| set vector math | Python setting | — | 60.9 | — |
| vector math | Python setting | — | 1,272.1 | — |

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
