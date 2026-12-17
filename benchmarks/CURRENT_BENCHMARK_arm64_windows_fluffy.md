# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-16 17:34 Mountain Standard Time on **fluffy**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2090/2125**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,607.5 | 18,365.5 | 3.28× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,628.5 | 17,789.0 | 3.16× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,641.5 | 17,813.0 | 3.16× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,689.5 | 16,621.0 | 2.92× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,696.0 | 16,550.0 | 2.91× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 13,225.0 | 21,889.0 | 1.66× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 13,599.0 | 21,868.0 | 1.61× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 379.0 | 537.0 | 1.42× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,877.0 | 8,279.5 | 1.41× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,955.5 | 8,276.0 | 1.39× slower |
| Typed indices: unravel index **NumPy wins** | 1,024 indices, strided int64 matrix, C order | 3,802.0 | 4,960.5 | 1.30× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 382.0 | 492.5 | 1.29× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 388.0 | 498.0 | 1.28× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 418.5 | 489.0 | 1.17× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,519.5 | 2,909.5 | 1.15× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 345.5 | 380.5 | 1.10× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 346.0 | 379.5 | 1.10× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 340.5 | 368.5 | 1.08× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 351.5 | 375.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 78.5 | 83.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 83.5 | 1.06× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 12,275.0 | 12,994.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.0 | 82.0 | 1.05× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,731.0 | 9,060.0 | 1.04× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 359.5 | 371.0 | 1.03× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,857.5 | 6,003.5 | 1.02× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,715.0 | 8,918.0 | 1.02× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,727.0 | 8,910.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 80.5 | 82.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.4 | 53.3 | 1.02× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,873.0 | 5,973.0 | 1.02× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,727.0 | 8,872.0 | 1.02× slower |
| Strided predicates: signbit **NumPy wins** | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,687.0 | 2,710.0 | 1.01× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,943.0 | 12,976.5 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 203.7 | 203.1 | 1.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,954.0 | 8,918.5 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,498.0 | 11,378.0 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,728.0 | 8,618.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.3 | 50.6 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,191.5 | 9,066.0 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,899.0 | 8,601.0 | 1.03× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,589.0 | 10,229.0 | 1.04× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 714.5 | 688.5 | 1.04× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,200.0 | 5,927.5 | 1.05× faster |
| Array method: tobytes | 3 elements | 84.0 | 80.3 | 1.05× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 376.0 | 358.0 | 1.05× faster |
| Array method: tolist | 3 elements | 106.7 | 98.8 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,873.0 | 47,698.0 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,316.0 | 10,217.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,367.0 | 51,397.5 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,317.6 | 1,177.1 | 1.12× faster |
| Array method: reshape | 1,024 elements | 152.6 | 135.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 218.3 | 188.8 | 1.16× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,826.0 | 8,468.5 | 1.16× faster |
| Array method: tolist | 1,024 elements | 12,232.0 | 10,430.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 160.0 | 136.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 172.5 | 146.0 | 1.18× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 557.0 | 465.5 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 118.5 | 98.5 | 1.20× faster |
| Array method: transpose | 3 elements | 175.5 | 145.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,096.5 | 20,601.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 98.4 | 80.3 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 620.0 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,530.5 | 1,203.4 | 1.27× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,685.5 | 6,812.0 | 1.28× faster |
| Array method: ravel | 3 elements | 103.4 | 80.2 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 54,038.5 | 41,871.5 | 1.29× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,187.0 | 13,267.0 | 1.30× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,834.0 | 1,403.5 | 1.31× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,687.5 | 6,615.0 | 1.31× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,682.0 | 6,589.5 | 1.32× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,687.0 | 6,570.0 | 1.32× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,691.0 | 6,563.0 | 1.32× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,690.5 | 6,543.5 | 1.33× faster |
| Array method: reshape | 3 elements | 154.3 | 114.4 | 1.35× faster |
| float64 | scalar 1,024 | 115.5 | 83.5 | 1.38× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 49,743.0 | 35,707.5 | 1.39× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,081.5 | 2,183.5 | 1.41× faster |
| float64 | scalar 3 | 117.5 | 83.0 | 1.42× faster |
| iterable | 1,024 elements | 112.0 | 78.0 | 1.44× faster |
| remainder | 3 elements | 302.5 | 209.3 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,331.5 | 1,604.0 | 1.45× faster |
| divide | 3 elements | 263.5 | 179.5 | 1.47× faster |
| true divide | 3 elements | 260.1 | 177.0 | 1.47× faster |
| iterable | 3 elements | 115.5 | 77.5 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 199.9 | 1.50× faster |
| mod | 3 elements | 298.9 | 197.7 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,350.0 | 4,170.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,340.0 | 4,160.0 | 1.52× faster |
| zeros | 1,024 elements | 270.1 | 176.9 | 1.53× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 374.0 | 242.5 | 1.54× faster |
| integer add | 1,024 elements, int64 | 505.0 | 325.9 | 1.55× faster |
| Column-major output: add | 16 × 8, float64, transposed | 379.0 | 243.0 | 1.56× faster |
| absolute | 1,024 elements | 435.9 | 279.2 | 1.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,925.0 | 10,200.0 | 1.56× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 362.5 | 231.5 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 165.0 | 105.0 | 1.57× faster |
| interp.periodic | 1,024 elements | 26,263.0 | 16,711.5 | 1.57× faster |
| nvarray | 3 elements | 142.4 | 90.6 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,246.5 | 10,255.5 | 1.58× faster |
| negative | 1,024 elements | 425.7 | 267.9 | 1.59× faster |
| trunc | 3 elements | 271.0 | 170.0 | 1.59× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 386.0 | 242.0 | 1.60× faster |
| frombuffer.writable | 3 elements | 166.0 | 104.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| empty | 3 elements | 141.3 | 88.2 | 1.60× faster |
| sqrt | 1,024 elements | 629.7 | 393.0 | 1.60× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| integer operator.add | 1,024 elements, int64 | 495.0 | 306.0 | 1.62× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 359.0 | 221.5 | 1.62× faster |
| floor divide | 3 elements | 304.0 | 187.5 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,165.9 | 2,561.7 | 1.63× faster |
| sqrt out | 512 elements | 480.0 | 295.0 | 1.63× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 359.0 | 220.5 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,074.5 | 3,109.5 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,060.0 | 9,825.0 | 1.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,860.0 | 9,680.0 | 1.64× faster |
| fabs | 3 elements | 268.0 | 163.5 | 1.64× faster |
| integer maximum | 1,024 elements, int64 | 521.0 | 317.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 560.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 560.0 | 1.64× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 803.5 | 489.0 | 1.64× faster |
| zeros | 3 elements | 149.8 | 90.6 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 362.5 | 219.0 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 480.8 | 289.2 | 1.66× faster |
| integer floor divide | 3 elements, int64 | 264.4 | 159.0 | 1.66× faster |
| integer subtract | 3 elements, int64 | 280.5 | 168.4 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| ndim | 3 elements | 162.5 | 97.5 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 549.1 | 327.8 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| abs | 1,024 elements | 454.2 | 269.8 | 1.68× faster |
| Column-major output: less | 16 × 8, float64, transposed | 364.5 | 216.5 | 1.68× faster |
| ndim | 1,024 elements | 162.5 | 96.5 | 1.68× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 368.0 | 218.5 | 1.68× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 363.0 | 215.5 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 415.0 | 1.69× faster |
| Output reuse: square | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,700.0 | 1.69× faster |
| frombuffer | 3 elements | 166.0 | 98.0 | 1.69× faster |
| frombuffer | 1,024 elements | 164.0 | 96.5 | 1.70× faster |
| integer add | 3 elements, int64 | 282.3 | 165.4 | 1.71× faster |
| nvarray | 1,024 elements | 270.8 | 158.1 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 245.0 | 1.71× faster |
| Column-major output: add | 16 × 8, int64, transposed | 396.5 | 231.0 | 1.72× faster |
| integer equal | 1,024 elements, int64 | 454.6 | 264.5 | 1.72× faster |
| integer multiply | 3 elements, int64 | 277.6 | 161.1 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,310.0 | 1,340.0 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 508.6 | 294.7 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| integer power | 3 elements, int64 | 268.4 | 154.9 | 1.73× faster |
| subtract | 1,024 elements | 496.8 | 285.8 | 1.74× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 381.5 | 218.5 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: power | 512 × 3, float64 | 10,155.0 | 5,790.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,270.0 | 1.76× faster |
| integer greater | 1,024 elements, int64 | 455.5 | 258.1 | 1.76× faster |
| fromiter | 3 elements | 400.0 | 226.5 | 1.77× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 406.5 | 230.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,794.0 | 3,837.5 | 1.77× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 392.5 | 220.0 | 1.78× faster |
| empty like | 3 elements | 226.0 | 126.5 | 1.79× faster |
| right shift | 3 elements | 280.8 | 157.1 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| integer greater equal | 1,024 elements, int64 | 456.0 | 254.5 | 1.79× faster |
| add | 1,024 elements | 499.0 | 278.4 | 1.79× faster |
| integer pow | 3 elements, int64 | 277.7 | 154.5 | 1.80× faster |
| Output reuse: divmod | 8 × 3, float64 | 980.0 | 545.0 | 1.80× faster |
| bitwise and | 3 elements | 269.2 | 149.6 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| array | 3 elements | 247.9 | 137.4 | 1.80× faster |
| arcsinh | 3 elements | 283.5 | 157.0 | 1.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,430.0 | 790.0 | 1.81× faster |
| trunc | 1,024 elements | 454.5 | 251.0 | 1.81× faster |
| size | 3 elements | 187.0 | 103.0 | 1.82× faster |
| isinf | 1,024 elements | 430.5 | 237.0 | 1.82× faster |
| logical not | 1,024 elements | 715.3 | 393.6 | 1.82× faster |
| integer less equal | 1,024 elements, int64 | 469.8 | 258.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| multiply | 1,024 elements | 495.2 | 272.3 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 2,010.5 | 1,105.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 280.0 | 1.82× faster |
| size | 1,024 elements | 186.0 | 102.0 | 1.82× faster |
| left shift | 3 elements | 277.7 | 152.1 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 494.4 | 270.7 | 1.83× faster |
| integer less | 1,024 elements, int64 | 476.0 | 260.1 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| logical xor | 3 elements | 285.3 | 155.5 | 1.83× faster |
| bitwise or | 1,024 elements | 500.7 | 272.9 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,713.0 | 933.0 | 1.84× faster |
| operator.divmod | 3 elements | 598.5 | 325.5 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,435.0 | 780.0 | 1.84× faster |
| sinh | 3 elements | 283.5 | 154.0 | 1.84× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| integer less | 3 elements, int64 | 273.6 | 148.5 | 1.84× faster |
| bitwise xor | 1,024 elements | 489.9 | 265.8 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| copysign | 1,024 elements | 775.0 | 419.5 | 1.85× faster |
| sqrt out | 8 elements | 260.0 | 140.0 | 1.86× faster |
| Array method: copy | 3 elements | 182.0 | 97.8 | 1.86× faster |
| integer remainder | 3 elements, int64 | 269.4 | 144.6 | 1.86× faster |
| bitwise xor | 3 elements | 279.1 | 149.8 | 1.86× faster |
| expm1 | 3 elements | 275.0 | 147.5 | 1.86× faster |
| not equal | 3 elements | 273.4 | 146.6 | 1.86× faster |
| true divide | 1,024 elements | 502.8 | 269.6 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,980.0 | 1.87× faster |
| Output reuse: arctan | 8 × 3, float64 | 355.0 | 190.0 | 1.87× faster |
| 3D vector component-wise division | pre-existing rows | 279.9 | 149.8 | 1.87× faster |
| arcsin | 3 elements | 279.5 | 149.5 | 1.87× faster |
| arctan2 | 3 elements | 288.7 | 154.4 | 1.87× faster |
| square | 3 elements | 273.0 | 146.0 | 1.87× faster |
| bitwise and | 1,024 elements | 512.4 | 273.5 | 1.87× faster |
| Array method: flatten | 3 elements | 181.4 | 96.8 | 1.87× faster |
| ones | 1,024 elements | 824.8 | 439.9 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,200.0 | 1.88× faster |
| logical or | 3 elements | 270.7 | 144.3 | 1.88× faster |
| arctan | 3 elements | 281.5 | 150.0 | 1.88× faster |
| log1p | 3 elements | 283.5 | 151.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: exp | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| isnan | 1,024 elements | 449.0 | 238.0 | 1.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| integer greater equal | 3 elements, int64 | 268.7 | 142.2 | 1.89× faster |
| bitwise or | 3 elements | 270.5 | 143.0 | 1.89× faster |
| integer operator.less | 1,024 elements, int64 | 472.7 | 249.6 | 1.89× faster |
| exp | 3 elements | 269.0 | 142.0 | 1.89× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.0 | 261.1 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,650.0 | 870.0 | 1.90× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 494.5 | 260.5 | 1.90× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| floor divide | 1,024 elements | 7,922.0 | 4,166.8 | 1.90× faster |
| integer greater | 3 elements, int64 | 269.4 | 141.6 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| 2D vector component-wise division | pre-existing rows | 281.0 | 147.5 | 1.91× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 472.0 | 247.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer equal | 3 elements, int64 | 268.9 | 140.7 | 1.91× faster |
| empty | 1,024 elements | 174.2 | 91.0 | 1.91× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 497.0 | 259.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer not equal | 3 elements, int64 | 273.1 | 142.1 | 1.92× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 870.0 | 452.5 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| less equal | 3 elements | 273.7 | 142.3 | 1.92× faster |
| rad2deg | 3 elements | 240.9 | 125.1 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 1,040.0 | 540.0 | 1.93× faster |
| unique: return counts | 512 elements | 7,420.0 | 3,850.0 | 1.93× faster |
| log10 | 3 elements | 280.5 | 145.5 | 1.93× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 575.5 | 298.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| isscalar | 1,024 elements | 473.0 | 245.0 | 1.93× faster |
| greater equal | 3 elements | 278.2 | 144.0 | 1.93× faster |
| greater | 3 elements | 276.5 | 143.0 | 1.93× faster |
| square | 1,024 elements | 450.0 | 232.0 | 1.94× faster |
| log2 | 3 elements | 274.5 | 141.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Array method: copy | 1,024 elements | 372.0 | 191.0 | 1.95× faster |
| divide | 1,024 elements | 501.3 | 257.2 | 1.95× faster |
| divmod | 1,024 elements | 7,887.0 | 4,043.5 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| integer less equal | 3 elements, int64 | 278.2 | 142.4 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 526.7 | 268.0 | 1.97× faster |
| isfinite | 1,024 elements | 432.5 | 220.0 | 1.97× faster |
| radians | 3 elements | 245.4 | 124.8 | 1.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,030.0 | 1,030.0 | 1.97× faster |
| less | 3 elements | 295.7 | 149.9 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| logical and | 1,024 elements | 1,027.9 | 519.4 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 540.0 | 1.98× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,770.0 | 1.98× faster |
| isscalar | 3 elements | 470.5 | 237.0 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.0 | 258.4 | 1.99× faster |
| log | 3 elements | 276.0 | 139.0 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,100.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,550.0 | 5,300.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,150.0 | 5,600.0 | 1.99× faster |
| Array method: astype | 3 elements | 216.3 | 108.5 | 1.99× faster |
| integer divmod | 3 elements, int64 | 592.4 | 297.0 | 1.99× faster |
| deg2rad | 3 elements | 250.5 | 125.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 150.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place power | 3 elements | 400.0 | 200.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 470.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 240.0 | 2.00× faster |
| integer mod | 3 elements, int64 | 279.8 | 139.7 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 821.8 | 410.3 | 2.00× faster |
| minimum | 1,024 elements | 500.7 | 249.5 | 2.01× faster |
| full | 1,024 elements | 741.0 | 367.0 | 2.02× faster |
| signbit | 1,024 elements | 416.0 | 206.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,700.0 | 2.02× faster |
| equal | 3 elements | 289.0 | 142.9 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| operator.xor | 1,024 elements | 522.5 | 258.0 | 2.03× faster |
| isnan | 3 elements | 273.0 | 134.5 | 2.03× faster |
| operator.left shift | 3 elements | 286.4 | 141.1 | 2.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 483.2 | 237.7 | 2.03× faster |
| integer operator.greater | 1,024 elements, int64 | 480.6 | 236.4 | 2.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,575.0 | 6,185.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,954.0 | 958.0 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,968.5 | 964.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,700.0 | 2.04× faster |
| maximum | 1,024 elements | 513.4 | 251.2 | 2.04× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| isfinite | 3 elements | 272.0 | 132.5 | 2.05× faster |
| signbit | 3 elements | 270.0 | 131.5 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 284.1 | 138.3 | 2.05× faster |
| Array method: flatten | 1,024 elements | 380.8 | 185.0 | 2.06× faster |
| isinf | 3 elements | 275.0 | 133.5 | 2.06× faster |
| logical and | 3 elements | 286.2 | 138.9 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,690.0 | 820.0 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| rint | 3 elements | 265.5 | 128.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| integer maximum | 3 elements, int64 | 264.5 | 127.9 | 2.07× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 472.5 | 228.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,815.0 | 6,150.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,100.0 | 5,800.0 | 2.09× faster |
| tan | 1,024 elements | 3,781.8 | 1,812.5 | 2.09× faster |
| fmax | 1,024 elements | 583.5 | 279.5 | 2.09× faster |
| hypot | 3 elements | 272.0 | 130.2 | 2.09× faster |
| fmin | 1,024 elements | 583.0 | 279.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 448.5 | 214.5 | 2.09× faster |
| integer operator.equal | 1,024 elements, int64 | 496.6 | 237.0 | 2.10× faster |
| integer operator.equal | 3 elements, int64 | 284.3 | 135.6 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 501.6 | 239.2 | 2.10× faster |
| integer operator.subtract | 3 elements, int64 | 282.1 | 134.4 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,030.0 | 490.0 | 2.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,030.0 | 490.0 | 2.10× faster |
| right shift | 1,024 elements | 558.8 | 265.8 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,420.0 | 1,620.0 | 2.11× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 11,076.0 | 5,231.0 | 2.12× faster |
| degrees | 3 elements | 253.5 | 119.7 | 2.12× faster |
| operator.floordiv | 3 elements | 299.5 | 141.2 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,600.0 | 2.12× faster |
| integer operator.remainder | 3 elements, int64 | 279.4 | 131.1 | 2.13× faster |
| where(condition): 1d | 8 elements | 320.0 | 150.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 837.0 | 391.6 | 2.14× faster |
| operator.right shift | 3 elements | 297.0 | 138.6 | 2.14× faster |
| integer minimum | 3 elements, int64 | 266.5 | 124.3 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 303.8 | 141.1 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.0 | 195.0 | 2.15× faster |
| Output reuse: logical not | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 150.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 120.0 | 2.17× faster |
| copysign | 3 elements | 317.5 | 146.5 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,220.0 | 1,485.0 | 2.17× faster |
| round.decimals | 3 elements | 1,594.5 | 734.5 | 2.17× faster |
| expm1 | 1,024 elements | 2,985.0 | 1,375.0 | 2.17× faster |
| arctan | 1,024 elements | 3,624.5 | 1,669.5 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,410.0 | 1,570.0 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,920.0 | 2.18× faster |
| full like | 1,024 elements | 875.5 | 402.0 | 2.18× faster |
| around.decimals | 3 elements | 1,539.0 | 706.5 | 2.18× faster |
| Array method: max | 1,024 elements | 552.1 | 253.4 | 2.18× faster |
| fmin.different | 1,024 elements | 544.0 | 249.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.0 | 165.0 | 2.18× faster |
| rint | 1,024 elements | 457.0 | 209.0 | 2.19× faster |
| Output reuse: tan | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| concatenate | 3 elements | 472.5 | 216.0 | 2.19× faster |
| maximum | 3 elements | 273.7 | 125.1 | 2.19× faster |
| exp | 1,024 elements | 2,310.5 | 1,054.5 | 2.19× faster |
| Output reuse: sign | 8 × 3, float64 | 285.0 | 130.0 | 2.19× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 310.0 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,150.0 | 980.0 | 2.19× faster |
| operator.right shift | 1,024 elements | 559.6 | 254.5 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| left shift | 1,024 elements | 541.6 | 246.0 | 2.20× faster |
| integer operator.power | 3 elements, int64 | 299.1 | 135.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 296.4 | 133.8 | 2.22× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,610.0 | 2,080.0 | 2.22× faster |
| cos | 3 elements | 245.7 | 110.8 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| linspace: dtype=float64 | 512 samples | 3,660.0 | 1,645.0 | 2.22× faster |
| not equal | 1,024 elements | 601.4 | 270.2 | 2.23× faster |
| integer operator.not equal | 3 elements, int64 | 288.2 | 129.4 | 2.23× faster |
| arccos | 3 elements | 263.8 | 118.3 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 390.0 | 2.23× faster |
| minimum | 3 elements | 273.4 | 122.5 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 431.1 | 193.0 | 2.23× faster |
| invert | 3 elements | 243.4 | 108.6 | 2.24× faster |
| shape | 3 elements | 176.0 | 78.5 | 2.24× faster |
| sin | 3 elements | 264.7 | 117.9 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.3 | 125.7 | 2.25× faster |
| operator.xor | 3 elements | 299.9 | 133.5 | 2.25× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,050.0 | 2.25× faster |
| squeeze | 1 × 16 × 64 | 271.0 | 120.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: rint | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| equal | 1,024 elements | 598.3 | 265.8 | 2.25× faster |
| bitwise not | 3 elements | 256.7 | 114.0 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 433.1 | 192.2 | 2.25× faster |
| tan | 3 elements | 249.0 | 110.5 | 2.25× faster |
| positive | 3 elements | 244.0 | 108.2 | 2.26× faster |
| integer negative | 3 elements, int64 | 244.0 | 108.2 | 2.26× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 5,540.0 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 390.0 | 2.26× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 390.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,470.0 | 2,420.0 | 2.26× faster |
| shape | 1,024 elements | 177.5 | 78.5 | 2.26× faster |
| floor | 1,024 elements | 425.3 | 188.0 | 2.26× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 265.0 | 2.26× faster |
| bitwise invert | 3 elements | 245.9 | 108.6 | 2.26× faster |
| invert | 1,024 elements | 445.1 | 196.3 | 2.27× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 390.0 | 2.28× faster |
| copy | 1,024 elements | 533.0 | 233.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: cos | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| copy | 3 elements | 342.0 | 149.5 | 2.29× faster |
| less equal | 1,024 elements | 607.4 | 265.3 | 2.29× faster |
| ceil | 1,024 elements | 443.1 | 193.5 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 439.4 | 191.8 | 2.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| ones like | 1,024 elements | 1,082.0 | 471.5 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 505.0 | 220.0 | 2.30× faster |
| operator.left shift | 1,024 elements | 570.2 | 248.0 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| fmax | 3 elements | 319.0 | 138.5 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,450.0 | 2,800.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| bitwise not | 1,024 elements | 432.6 | 187.3 | 2.31× faster |
| cos | 1,024 elements | 2,999.8 | 1,297.5 | 2.31× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 160.0 | 2.31× faster |
| result type | 1,024 elements | 162.1 | 70.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 429.7 | 185.3 | 2.32× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 668.5 | 288.0 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 302.0 | 130.1 | 2.32× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,046.0 | 450.0 | 2.32× faster |
| Array method: min | 1,024 elements | 565.5 | 243.1 | 2.33× faster |
| transpose | 1 × 3 | 289.0 | 124.0 | 2.33× faster |
| result type | 3 elements | 155.1 | 66.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: negative | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: positive | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 668.0 | 286.0 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 288.1 | 123.3 | 2.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| greater equal | 1,024 elements | 599.9 | 256.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 246.3 | 104.9 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 290.6 | 123.5 | 2.35× faster |
| bitwise invert | 1,024 elements | 440.7 | 187.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| fmin | 3 elements | 326.5 | 138.5 | 2.36× faster |
| integer positive | 3 elements, int64 | 245.6 | 104.1 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 5,000.0 | 2.36× faster |
| Output reuse: subtract | 512 × 3, float64 | 685.0 | 290.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 5,500.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 249.6 | 105.5 | 2.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 450.0 | 2.37× faster |
| bincount | 3 elements | 279.5 | 118.0 | 2.37× faster |
| transpose | 16 × 64 | 292.0 | 123.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 622.5 | 261.0 | 2.39× faster |
| 3D vector absolute value | pre-existing rows | 251.2 | 105.3 | 2.39× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,234.5 | 1,768.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.0 | 480.0 | 2.40× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 5,300.0 | 2.40× faster |
| less | 1,024 elements | 604.6 | 252.1 | 2.40× faster |
| arccos | 1,024 elements | 4,298.2 | 1,791.5 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 470.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 250.9 | 104.3 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| power | 1,024 elements | 6,853.7 | 2,845.3 | 2.41× faster |
| greater | 1,024 elements | 603.4 | 250.4 | 2.41× faster |
| sign | 3 elements | 264.2 | 109.6 | 2.41× faster |
| Array protocol: pickle | 3 int64 elements | 4,200.0 | 1,740.9 | 2.41× faster |
| prod | 1,024 elements | 2,181.5 | 903.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 6,100.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 298.3 | 122.9 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| Array method: all | 1,024 elements | 1,257.3 | 517.3 | 2.43× faster |
| round.decimals | 1,024 elements | 2,205.5 | 907.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.0 | 115.0 | 2.43× faster |
| sqrt | 3 elements | 252.5 | 103.7 | 2.43× faster |
| count nonzero | 3 elements | 235.0 | 96.5 | 2.44× faster |
| Arguments: interp period | 512 elements | 11,755.0 | 4,820.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,350.0 | 6,700.0 | 2.44× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 315.0 | 129.0 | 2.44× faster |
| where | 1,024 elements | 1,206.4 | 493.9 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,080.0 | 1,670.0 | 2.44× faster |
| pow | 1,024 elements | 6,849.6 | 2,803.1 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 470.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 458.4 | 187.2 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 6,000.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| unravel index | 3 elements | 534.0 | 217.5 | 2.46× faster |
| bool | scalar 1,024 | 201.5 | 82.0 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,700.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| operator.divmod | 1,024 elements | 2,064.7 | 837.9 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,300.0 | 6,600.1 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,520.0 | 2,640.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| arcsin | 1,024 elements | 4,317.0 | 1,740.5 | 2.48× faster |
| linspace: retstep=True | 512 samples | 3,450.0 | 1,390.0 | 2.48× faster |
| logical not | 3 elements | 250.7 | 100.8 | 2.49× faster |
| reshape | 1,024 elements | 479.5 | 192.5 | 2.49× faster |
| ceil | 3 elements | 244.2 | 98.0 | 2.49× faster |
| around.decimals | 1,024 elements | 2,163.0 | 868.0 | 2.49× faster |
| integer operator.negative | 1,024 elements, int64 | 470.4 | 188.4 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,951.9 | 781.3 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 875.0 | 350.0 | 2.50× faster |
| Output reuse: sin | 8 × 3, float64 | 350.0 | 140.0 | 2.50× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 120.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 199.9 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,810.0 | 2.50× faster |
| frombuffer.offset | 3 elements | 340.5 | 136.0 | 2.50× faster |
| absolute | 3 elements | 251.3 | 100.3 | 2.51× faster |
| bool | scalar 3 | 203.0 | 81.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,300.0 | 2.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,350.0 | 930.0 | 2.53× faster |
| column stack | 1,024 elements | 2,488.5 | 980.5 | 2.54× faster |
| pow | 3 elements | 283.7 | 111.7 | 2.54× faster |
| abs | 3 elements | 268.2 | 105.5 | 2.54× faster |
| power | 3 elements | 284.8 | 111.9 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 4,200.0 | 2.55× faster |
| frombuffer.offset | 1,024 elements | 346.5 | 136.0 | 2.55× faster |
| negative | 3 elements | 268.0 | 104.9 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,500.0 | 2.56× faster |
| linspace: dtype=bool | 512 samples | 4,140.0 | 1,620.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| mod | 1,024 elements | 7,906.7 | 3,090.7 | 2.56× faster |
| remainder | 1,024 elements | 7,927.6 | 3,095.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,650.0 | 6,100.0 | 2.57× faster |
| concatenate | 1,024 elements | 1,033.5 | 402.5 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 494.2 | 192.4 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| isclose | 1,024 elements | 11,122.5 | 4,311.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| Arguments: index range | 512 × 3, float64 | 18,040.0 | 6,970.0 | 2.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 700.0 | 270.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 4,250.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 259.0 | 99.6 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 3,950.0 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 705.0 | 270.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| where(condition): 1d | 512 elements | 1,230.0 | 470.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 710.0 | 270.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,400.0 | 2.65× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 710.0 | 267.5 | 2.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,650.0 | 2.65× faster |
| integer operator.invert | 1,024 elements, int64 | 482.4 | 181.4 | 2.66× faster |
| arange | 3 elements | 296.3 | 111.3 | 2.66× faster |
| integer pow | 1,024 elements, int64 | 1,321.7 | 495.8 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 150.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| diagonal | 32 × 32 | 481.5 | 180.5 | 2.67× faster |
| add | 3 elements | 272.2 | 101.9 | 2.67× faster |
| normalize | 1,024 elements | 2,038.0 | 762.6 | 2.67× faster |
| arange | 1,024 elements | 510.2 | 190.5 | 2.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| subtract | 3 elements | 273.7 | 102.0 | 2.68× faster |
| Array method: min | 3 elements | 432.4 | 161.1 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 3,800.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,700.0 | 2.69× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| fmin.different | 3 elements | 293.0 | 109.0 | 2.69× faster |
| Output reuse: vecdot | 8 × 3, float64 | 820.0 | 305.0 | 2.69× faster |
| sinh | 1,024 elements | 4,934.0 | 1,834.0 | 2.69× faster |
| floor | 3 elements | 259.2 | 96.1 | 2.70× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 380.0 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 271.5 | 100.6 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,550.0 | 2,795.0 | 2.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,810.0 | 1,040.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 4,200.0 | 2.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 262.4 | 96.9 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| atleast 1d | 1,024 elements | 238.5 | 88.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,030.0 | 380.0 | 2.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 705.0 | 260.0 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,354.7 | 499.3 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| fliplr | 1,024 elements | 281.0 | 103.5 | 2.71× faster |
| atleast 1d | 3 elements | 239.0 | 88.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,600.0 | 2.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 710.0 | 260.0 | 2.73× faster |
| reshape | 3 elements | 483.0 | 176.5 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| linspace: dtype=int64 | 512 samples | 4,520.0 | 1,650.0 | 2.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,400.0 | 2.74× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.0 | 390.0 | 2.74× faster |
| diagonal | 1 × 3 | 496.0 | 180.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| operator.floordiv | 1,024 elements | 1,523.2 | 552.2 | 2.76× faster |
| fliplr | 3 elements | 285.5 | 103.5 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.1 | 2,500.0 | 2.76× faster |
| atleast 2d | 1,024 elements | 407.5 | 147.5 | 2.76× faster |
| Output reuse: remainder | 8 × 3, float64 | 665.0 | 240.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,100.0 | 2.77× faster |
| Array method: max | 3 elements | 440.8 | 158.7 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 899.9 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 1,419.2 | 510.7 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| integer remainder | 1,024 elements, int64 | 1,409.0 | 504.4 | 2.79× faster |
| atleast 2d | 3 elements | 413.5 | 148.0 | 2.79× faster |
| unravel index | 1,024 elements | 1,950.0 | 697.0 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| matmul | 1,024 elements | 932.9 | 332.4 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,600.0 | 2.81× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,375.0 | 4,050.0 | 2.81× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,857.5 | 10,259.0 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 262.8 | 93.4 | 2.81× faster |
| squeeze | 1 × 3 | 270.0 | 95.5 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,950.0 | 2.83× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,258.5 | 1,503.5 | 2.83× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 270.5 | 95.5 | 2.83× faster |
| multiply | 3 elements | 274.5 | 96.9 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| nonzero | 3 elements | 408.0 | 144.0 | 2.83× faster |
| flip | 3 elements | 353.0 | 124.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,777.0 | 6,965.5 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 4,600.0 | 2.85× faster |
| integer floor divide | 1,024 elements, int64 | 1,485.0 | 521.2 | 2.85× faster |
| divmod | 3 elements | 615.1 | 215.8 | 2.85× faster |
| array equiv | 3 elements | 1,137.0 | 398.5 | 2.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,397.5 | 489.4 | 2.86× faster |
| Array method: prod | 3 elements | 477.0 | 167.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,315.0 | 1,160.0 | 2.86× faster |
| outer | 1,024 elements | 7,054.5 | 2,467.5 | 2.86× faster |
| linalg.norm | 1,024 elements | 1,248.1 | 436.5 | 2.86× faster |
| flip | 1,024 elements | 355.0 | 124.0 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,472.0 | 513.5 | 2.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 566.6 | 197.5 | 2.87× faster |
| Array method: any | 3 elements | 778.0 | 271.0 | 2.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 580.2 | 201.9 | 2.87× faster |
| random.rand | 1,024 elements | 3,821.5 | 1,329.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,150.0 | 400.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,250.0 | 2.89× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 557.1 | 192.8 | 2.89× faster |
| log2 | 1,024 elements | 3,130.0 | 1,082.0 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,465.0 | 4,650.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 5,400.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,500.0 | 2.90× faster |
| diag | 32 elements | 1,024.5 | 352.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,400.0 | 2.91× faster |
| sign | 1,024 elements | 1,011.5 | 347.3 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,400.0 | 4,600.0 | 2.91× faster |
| allclose | 1,024 elements | 12,313.5 | 4,226.5 | 2.91× faster |
| int64 | scalar 1,024 | 229.0 | 78.5 | 2.92× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,180.0 | 1,090.0 | 2.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 556.5 | 190.6 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,730.0 | 1,620.0 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 271.3 | 92.8 | 2.92× faster |
| array equal | 3 elements | 967.0 | 330.5 | 2.93× faster |
| log | 1,024 elements | 3,155.0 | 1,078.0 | 2.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 580.0 | 197.9 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,755.0 | 1,620.0 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 591.7 | 201.5 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 5,100.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,200.0 | 2.94× faster |
| int64 | scalar 3 | 231.0 | 78.5 | 2.94× faster |
| logical or | 1,024 elements | 1,075.5 | 364.9 | 2.95× faster |
| integer operator.positive | 3 elements, int64 | 275.0 | 93.3 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,350.0 | 2.95× faster |
| Array method: astype | 1,024 elements | 650.5 | 219.7 | 2.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 560.2 | 189.2 | 2.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 598.8 | 202.2 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,305.0 | 440.0 | 2.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,982.0 | 4,704.0 | 2.97× faster |
| Array method: sum | 1,024 elements | 619.0 | 208.0 | 2.98× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,124.5 | 713.5 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,450.0 | 2,500.0 | 2.98× faster |
| 2D vector negation | pre-existing rows | 261.9 | 87.8 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 4,450.0 | 2.99× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,858.0 | 3,959.5 | 2.99× faster |
| 3D vector unary plus | pre-existing rows | 278.7 | 93.0 | 3.00× faster |
| squared distance | 1,024 elements | 1,420.0 | 473.7 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 370.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 100.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,350.0 | 450.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 299.9 | 3.00× faster |
| Arguments: var correction | 512 × 3, float64 | 14,255.0 | 4,740.0 | 3.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,350.0 | 4,100.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,070.0 | 1,350.0 | 3.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 580.3 | 192.4 | 3.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,215.0 | 4,710.0 | 3.02× faster |
| where(condition): 2d | 512 × 2 | 4,740.0 | 1,570.0 | 3.02× faster |
| intp | scalar 3 | 237.0 | 78.5 | 3.02× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,461.5 | 2,138.5 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| linspace: endpoint=False | 512 samples | 3,220.0 | 1,065.0 | 3.02× faster |
| intp | scalar 1,024 | 236.0 | 78.0 | 3.03× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,316.0 | 4,395.5 | 3.03× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 145.0 | 3.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,610.0 | 860.0 | 3.03× faster |
| logical xor | 1,024 elements | 974.2 | 320.9 | 3.04× faster |
| log1p | 1,024 elements | 4,974.5 | 1,638.5 | 3.04× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| column stack | 3 elements | 1,424.0 | 468.5 | 3.04× faster |
| eye | 32 × 32 | 1,064.0 | 350.0 | 3.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,765.0 | 4,520.0 | 3.05× faster |
| clip | 1,024 elements | 1,998.7 | 652.0 | 3.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 585.6 | 190.7 | 3.07× faster |
| sort | 3 elements, non-monotonic | 618.0 | 201.0 | 3.07× faster |
| arctan2 | 1,024 elements | 9,151.8 | 2,970.8 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,650.0 | 3.09× faster |
| diag | 3 elements | 791.5 | 255.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| stack | 1,024 elements | 2,025.9 | 653.4 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,575.0 | 830.0 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 715.0 | 230.0 | 3.11× faster |
| array equal | 1,024 elements | 1,368.5 | 440.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,490.0 | 800.0 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 14,010.0 | 4,490.0 | 3.12× faster |
| eye | 2 × 2 | 767.0 | 245.5 | 3.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,000.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,720.0 | 550.0 | 3.13× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 611.0 | 195.0 | 3.13× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,769.5 | 564.0 | 3.14× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 579.8 | 184.5 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: round | 512 × 3, float64 | 880.0 | 280.0 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 615.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 5,100.0 | 3.16× faster |
| Output reuse: logical not | 512 × 3, float64 | 885.0 | 280.0 | 3.16× faster |
| vstack | 3 elements | 1,495.5 | 473.0 | 3.16× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,775.0 | 560.0 | 3.17× faster |
| matmul | 3 elements | 502.3 | 158.3 | 3.17× faster |
| 3D vector negation | pre-existing rows | 282.5 | 89.0 | 3.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 586.4 | 184.5 | 3.18× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 578.5 | 181.9 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 750.0 | 3.19× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| vstack | 1,024 elements | 2,144.5 | 671.5 | 3.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 4,000.0 | 3.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 4,000.0 | 3.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 4,250.0 | 3.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 604.3 | 188.7 | 3.20× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,781.5 | 556.0 | 3.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,505.0 | 2,340.0 | 3.21× faster |
| cumprod | 1,024 elements | 4,354.7 | 1,357.3 | 3.21× faster |
| Arguments: index tuple | 8 × 3, float64 | 995.0 | 310.0 | 3.21× faster |
| random.rand | 3 elements | 420.5 | 131.0 | 3.21× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 30,882.0 | 9,599.5 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 605.0 | 3.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,950.0 | 4,000.0 | 3.24× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,655.0 | 510.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,810.0 | 4,550.0 | 3.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 618.6 | 190.0 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 4,100.0 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 135.0 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,665.0 | 1,430.0 | 3.26× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,600.0 | 490.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,145.0 | 4,330.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 4,000.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 14,950.0 | 4,560.0 | 3.28× faster |
| integer divide | 3 elements, int64 | 585.4 | 178.4 | 3.28× faster |
| trace | 32 × 32 | 767.0 | 233.5 | 3.28× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 140.0 | 3.29× faster |
| determinant | 32 × 32 | 6,800.7 | 2,068.0 | 3.29× faster |
| operator.matmul | 1,024 elements | 957.0 | 291.0 | 3.29× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 847.0 | 257.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 200.0 | 3.30× faster |
| 2D vector subtraction | pre-existing rows | 286.8 | 86.9 | 3.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 478.3 | 144.7 | 3.31× faster |
| random.uniform | 1,024 elements | 4,714.0 | 1,426.0 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,450.0 | 740.0 | 3.31× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 190.0 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 530.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 25,175.0 | 7,552.5 | 3.33× faster |
| 2D vector addition | existing row, tuple as right operand | 473.6 | 141.6 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,010.0 | 600.0 | 3.35× faster |
| positive | 1,024 elements | 652.5 | 194.7 | 3.35× faster |
| all | 1,024 elements | 1,587.4 | 472.9 | 3.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 496.5 | 147.9 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| diff | 1,024 elements | 1,584.5 | 471.0 | 3.36× faster |
| count nonzero | 1,024 elements | 595.5 | 176.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 3D vector subtraction | pre-existing rows | 285.4 | 84.3 | 3.39× faster |
| repeat | 1,024 elements | 1,765.5 | 521.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| diff | 3 elements | 1,315.5 | 387.5 | 3.39× faster |
| linalg.det | 32 × 32 | 6,937.5 | 2,043.0 | 3.40× faster |
| integer true divide | 3 elements, int64 | 609.0 | 179.3 | 3.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,480.0 | 730.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 3D vector addition | pre-existing rows | 298.5 | 87.4 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 472.7 | 138.4 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 480.0 | 140.0 | 3.43× faster |
| Output reuse: right shift | 8 × 3, int64 | 480.0 | 140.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 462.3 | 134.1 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,000.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,000.0 | 3.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| Arguments: fromiter count | 512 Python integers | 7,080.0 | 2,050.0 | 3.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D vector addition | pre-existing rows | 297.2 | 86.0 | 3.46× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,100.0 | 3.47× faster |
| moveaxis | 1 × 3 | 1,722.0 | 496.0 | 3.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,390.0 | 400.0 | 3.48× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,390.0 | 400.0 | 3.48× faster |
| 3D vector addition | existing row, tuple as right operand | 495.4 | 142.5 | 3.48× faster |
| inner | 1,024 elements | 971.0 | 279.0 | 3.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 488.4 | 140.1 | 3.49× faster |
| trace | 1 × 3 | 762.0 | 218.5 | 3.49× faster |
| dot | 1,024 elements | 844.5 | 241.9 | 3.49× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,378.3 | 394.5 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 699.9 | 200.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 140.0 | 3.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 487.7 | 139.3 | 3.50× faster |
| rollaxis | 1 × 3 | 540.0 | 154.0 | 3.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| Arguments: unique equal nan | 512 elements | 8,395.0 | 2,390.0 | 3.51× faster |
| 3D vector component-wise multiplication | pre-existing rows | 292.3 | 83.1 | 3.52× faster |
| integer operator.matmul | 3 elements, int64 | 498.9 | 141.6 | 3.52× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 3D vector subtraction | existing row, tuple as right operand | 505.4 | 143.2 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D vector subtraction | existing row, tuple as right operand | 499.1 | 141.4 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 5,370.0 | 1,520.0 | 3.53× faster |
| sin | 1,024 elements | 4,127.8 | 1,168.3 | 3.53× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 130.0 | 3.54× faster |
| rollaxis | 16 × 64 | 543.5 | 153.5 | 3.54× faster |
| moveaxis | 16 × 64 | 1,749.5 | 493.5 | 3.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 500.7 | 141.0 | 3.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,507.0 | 5,769.6 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: left shift | 8 × 3, int64 | 480.0 | 135.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,700.0 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 483.5 | 135.8 | 3.56× faster |
| empty like | 1,024 elements | 440.5 | 123.5 | 3.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 291.4 | 81.6 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 140.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,030.0 | 1,120.0 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 19,621.0 | 5,451.9 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| in-place mod | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,150.0 | 1,700.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 800.0 | 3.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 486.4 | 134.1 | 3.63× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,200.0 | 1,150.0 | 3.65× faster |
| 2D vector addition | existing row, tuple as left operand | 508.3 | 139.0 | 3.66× faster |
| cross | 1,024 × 3 | 16,815.5 | 4,593.2 | 3.66× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 488.3 | 133.3 | 3.66× faster |
| isneginf | 1,024 elements | 1,314.0 | 358.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| broadcast arrays | 1,024 elements | 867.5 | 236.5 | 3.67× faster |
| fromiter | 1,024 elements | 13,951.0 | 3,799.0 | 3.67× faster |
| broadcast arrays | 3 elements | 868.5 | 236.0 | 3.68× faster |
| arcsinh | 1,024 elements | 6,748.0 | 1,831.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,350.0 | 2,800.0 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 423.5 | 114.5 | 3.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 980.0 | 3.71× faster |
| ravel multi index | 3 elements | 708.5 | 190.5 | 3.72× faster |
| Output reuse: argmin | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 2,600.0 | 3.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,523.0 | 1,747.5 | 3.73× faster |
| identity | 32 × 32 | 1,407.5 | 376.0 | 3.74× faster |
| interp.unordered | 1,024 elements | 43,035.0 | 11,483.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 240.0 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 450.0 | 120.0 | 3.75× faster |
| array equiv | 1,024 elements | 1,912.0 | 509.5 | 3.75× faster |
| Output reuse: prod | 512 × 3, float64 | 4,060.0 | 1,080.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| vecdot | 3 elements | 503.5 | 133.5 | 3.77× faster |
| ix  | 3 elements | 1,521.3 | 402.8 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 2,700.0 | 3.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 135.0 | 3.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 450.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,400.0 | 2,750.0 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 494.8 | 130.8 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| argmax | 1,024 elements | 1,221.5 | 318.5 | 3.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,450.0 | 1,675.0 | 3.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,800.0 | 3.86× faster |
| Arguments: astype dtype | 512 × 3, float64 | 965.0 | 250.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,645.0 | 1,460.0 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 890.0 | 230.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 3D vector addition | existing row, tuple as left operand | 544.0 | 140.3 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| distance | 1,024 elements | 2,007.6 | 512.7 | 3.92× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 950.0 | 3.92× faster |
| meshgrid | two 32-element vectors | 7,627.0 | 1,941.5 | 3.93× faster |
| flatnonzero | 3 elements | 772.0 | 196.0 | 3.94× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,723.0 | 437.0 | 3.94× faster |
| squared length | 1,024 elements | 925.7 | 233.4 | 3.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,350.0 | 340.0 | 3.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,670.0 | 420.0 | 3.98× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| integer operator.true divide | 3 elements, int64 | 610.0 | 152.9 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| in-place floor divide | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| ix  | 1,024 elements | 1,596.2 | 398.6 | 4.00× faster |
| hypot | 1,024 elements | 3,068.8 | 765.9 | 4.01× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,750.0 | 4.04× faster |
| identity | 2 × 2 | 1,102.5 | 273.0 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| stack | 3 elements | 1,451.7 | 357.7 | 4.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 690.0 | 170.0 | 4.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 400.0 | 4.06× faster |
| Array protocol: repr | 1,024 int64 elements | 16,024.0 | 3,943.4 | 4.06× faster |
| full like | 3 elements | 687.0 | 169.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,850.0 | 700.0 | 4.07× faster |
| around | 1,024 elements | 884.0 | 217.0 | 4.07× faster |
| unique: return index | 512 elements | 13,995.0 | 3,430.0 | 4.08× faster |
| where | 3 elements | 577.4 | 141.5 | 4.08× faster |
| searchsorted | 3 elements | 607.5 | 148.0 | 4.10× faster |
| take | 3 elements | 614.0 | 149.5 | 4.11× faster |
| sin out | 512 elements | 2,880.0 | 700.0 | 4.11× faster |
| full | 3 elements | 533.5 | 129.5 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 594.5 | 143.5 | 4.14× faster |
| interp.unordered | 3 elements | 673.5 | 162.5 | 4.14× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,709.0 | 9,801.5 | 4.15× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,391.0 | 14,537.5 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,995.0 | 480.0 | 4.16× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 37,384.5 | 8,977.5 | 4.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 900.0 | 4.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| broadcast shapes | 1,024 elements | 866.0 | 207.5 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,425.0 | 580.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| operator.matmul | 3 elements | 509.0 | 121.0 | 4.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,360.0 | 560.0 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,250.0 | 4.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 900.0 | 4.22× faster |
| round | 1,024 elements | 853.4 | 201.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 200.0 | 4.25× faster |
| Arguments: full like shape | 8 × 3, float64 | 935.0 | 220.0 | 4.25× faster |
| broadcast shapes | 3 elements | 881.5 | 207.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| degrees | 1,024 elements | 1,279.8 | 298.2 | 4.29× faster |
| rad2deg | 1,024 elements | 1,280.8 | 297.7 | 4.30× faster |
| integer divide | 1,024 elements, int64 | 1,785.0 | 414.2 | 4.31× faster |
| vecdot | 1,024 elements | 962.5 | 223.0 | 4.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 430.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,600.0 | 1,060.0 | 4.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,080.0 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,713.0 | 1,079.5 | 4.37× faster |
| interp | 3 elements | 671.0 | 153.5 | 4.37× faster |
| ptp | 1,024 elements | 1,722.5 | 394.0 | 4.37× faster |
| Array method: all | 3 elements | 703.9 | 161.0 | 4.37× faster |
| cumsum | 1,024 elements | 4,450.0 | 1,017.5 | 4.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 210.0 | 4.38× faster |
| Array method: mean | 1,024 elements | 1,610.0 | 367.5 | 4.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,070.0 | 4.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 420.0 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 850.0 | 4.41× faster |
| integer true divide | 1,024 elements, int64 | 1,824.8 | 412.2 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| repeat | 3 elements | 630.0 | 142.0 | 4.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 380.0 | 4.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 500.0 | 4.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,360.0 | 7,250.0 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,210.0 | 1,610.0 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 310.0 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,180.0 | 6,930.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 899.9 | 200.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 899.9 | 200.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,655.0 | 1,255.0 | 4.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,265.0 | 500.0 | 4.53× faster |
| expand dims | 3 elements | 1,064.0 | 233.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,750.0 | 600.0 | 4.58× faster |
| Array method: any | 1,024 elements | 1,250.0 | 272.5 | 4.59× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,088.0 | 9,587.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| broadcast to | 3 elements | 1,534.0 | 332.5 | 4.61× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,770.0 | 1,250.0 | 4.62× faster |
| isposinf | 1,024 elements | 1,657.0 | 358.5 | 4.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| expand dims | 1,024 elements | 1,080.5 | 233.5 | 4.63× faster |
| argmin | 3 elements | 691.0 | 149.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.0 | 6,020.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 800.0 | 4.73× faster |
| argmax | 3 elements | 699.5 | 148.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 400.0 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.0 | 330.0 | 4.76× faster |
| fabs | 1,024 elements | 1,560.0 | 326.5 | 4.78× faster |
| Array method: sum | 3 elements | 445.0 | 93.0 | 4.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,080.0 | 6,275.0 | 4.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,769.6 | 368.6 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 900.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,800.0 | 1,200.0 | 4.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,257.2 | 260.1 | 4.83× faster |
| broadcast to | 1,024 elements | 1,617.0 | 334.5 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 480.0 | 4.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,510.0 | 720.0 | 4.88× faster |
| ravel multi index | 1,024 elements | 3,795.0 | 778.0 | 4.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,710.0 | 350.0 | 4.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,940.0 | 2,030.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| inner | 3 elements | 530.5 | 108.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 54,614.0 | 11,089.0 | 4.93× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,950.0 | 2,020.0 | 4.93× faster |
| hstack | 1,024 elements | 1,632.5 | 329.7 | 4.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,030.0 | 610.0 | 4.97× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,690.0 | 340.0 | 4.97× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 999.9 | 200.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 380.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,215.0 | 5,035.0 | 5.01× faster |
| Output reuse: stack | 512 × 3, float64 | 4,540.0 | 905.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,270.0 | 5,030.0 | 5.02× faster |
| around | 3 elements | 701.0 | 139.5 | 5.03× faster |
| 2D vector cross product | pre-existing rows | 353.5 | 70.3 | 5.03× faster |
| meshgrid | two 3-element vectors | 6,583.0 | 1,305.0 | 5.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 940.0 | 5.07× faster |
| sum | 1,024 elements | 1,182.4 | 232.9 | 5.08× faster |
| amax | 1,024 elements | 1,062.3 | 209.1 | 5.08× faster |
| argsort | 3 elements, non-monotonic | 796.0 | 156.0 | 5.10× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,790.0 | 350.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 400.0 | 5.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,000.0 | 390.0 | 5.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 350.0 | 5.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| Output reuse: round | 8 × 3, float64 | 670.0 | 130.0 | 5.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,665.0 | 710.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 600.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,815.0 | 4,995.0 | 5.17× faster |
| nonzero | 1,024 elements | 2,960.0 | 570.0 | 5.19× faster |
| array split | 1,024 elements | 4,154.5 | 797.5 | 5.21× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 2,800.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 120.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| array | 1,024 elements | 22,126.0 | 4,201.4 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,750.0 | 2,800.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,800.0 | 1,100.0 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,590.0 | 1,060.0 | 5.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,060.0 | 5,320.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,300.0 | 2,900.0 | 5.28× faster |
| amin | 1,024 elements | 1,058.2 | 199.7 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 999.9 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,800.0 | 5,040.0 | 5.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 14,900.0 | 2,800.0 | 5.32× faster |
| take | 1,024 elements | 2,481.5 | 465.5 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| array split | 3 elements | 3,523.0 | 660.0 | 5.34× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,605.0 | 300.0 | 5.35× faster |
| split | 1,024 elements | 4,669.5 | 871.0 | 5.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,975.0 | 5,010.0 | 5.38× faster |
| flatnonzero | 1,024 elements | 3,364.0 | 623.0 | 5.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,620.0 | 300.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 600.0 | 5.42× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,025.0 | 4,980.0 | 5.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,650.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,185.0 | 5,000.0 | 5.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,505.0 | 460.0 | 5.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,250.0 | 2,800.0 | 5.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 830.0 | 5.46× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,196.0 | 1,134.5 | 5.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,300.0 | 2,800.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,300.0 | 2,800.0 | 5.46× faster |
| indices | 32 × 32 | 2,793.0 | 511.0 | 5.47× faster |
| argwhere | 1,024 elements | 4,045.0 | 739.0 | 5.47× faster |
| interp | 1,024 elements | 4,824.5 | 879.0 | 5.49× faster |
| radians | 1,024 elements | 1,227.0 | 223.3 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 999.9 | 5.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,005.0 | 545.0 | 5.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 650.0 | 5.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,350.0 | 600.0 | 5.58× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| zeros like | 1,024 elements | 985.7 | 175.9 | 5.60× faster |
| 3D vector dot product | pre-existing rows | 408.6 | 72.8 | 5.61× faster |
| zeros like: dtype=bool | 512 elements | 900.0 | 160.0 | 5.62× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 140.0 | 5.64× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 170.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| Array method: mean | 3 elements | 1,412.5 | 249.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 245.0 | 5.67× faster |
| dot | 3 elements | 436.6 | 76.7 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 470.0 | 5.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 400.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 400.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| argmin | 1,024 elements | 1,211.0 | 209.5 | 5.78× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,405.0 | 415.0 | 5.80× faster |
| split | 3 elements | 4,377.5 | 746.0 | 5.87× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,405.0 | 580.0 | 5.87× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,891.0 | 16,838.5 | 5.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 400.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 1,740.0 | 295.0 | 5.90× faster |
| deg2rad | 1,024 elements | 1,249.3 | 211.8 | 5.90× faster |
| nansum | 1,024 elements, finite/NaN | 4,480.0 | 759.5 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 135.0 | 5.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,220.0 | 200.0 | 6.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 450.0 | 6.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,364.5 | 222.0 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,239.0 | 201.0 | 6.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 300.0 | 6.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| searchsorted | 1,024 elements | 9,834.5 | 1,584.5 | 6.21× faster |
| random.randint | 1,024 elements | 8,148.5 | 1,302.0 | 6.26× faster |
| bincount | 1,024 elements | 1,556.5 | 247.5 | 6.29× faster |
| round | 3 elements | 686.0 | 109.0 | 6.29× faster |
| cumsum | 3 elements | 910.5 | 144.5 | 6.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,345.0 | 3,370.0 | 6.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 170.0 | 6.35× faster |
| 2D vector dot product | pre-existing rows | 447.9 | 70.5 | 6.35× faster |
| Arguments: unique options | 512 elements | 21,040.0 | 3,290.0 | 6.40× faster |
| ones like | 3 elements | 828.5 | 129.5 | 6.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,883.0 | 294.0 | 6.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 440.0 | 6.43× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,804.0 | 279.0 | 6.47× faster |
| Output reuse: sum | 8 × 3, float64 | 1,270.0 | 195.0 | 6.51× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,175.0 | 180.0 | 6.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 430.0 | 6.58× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 267,631.5 | 40,578.5 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 900.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,200.0 | 180.0 | 6.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,720.0 | 1,290.0 | 6.76× faster |
| any | 3 elements | 1,255.5 | 185.5 | 6.77× faster |
| Output reuse: prod | 8 × 3, float64 | 1,220.0 | 180.0 | 6.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 700.0 | 6.79× faster |
| unique: return index | 8 elements | 3,020.0 | 445.0 | 6.79× faster |
| ones | 3 elements | 631.7 | 92.9 | 6.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| prod | 3 elements | 922.5 | 135.5 | 6.81× faster |
| Arguments: interp period | 8 elements | 6,210.0 | 910.0 | 6.82× faster |
| mean | 1,024 elements | 1,884.0 | 274.5 | 6.86× faster |
| diagflat | 32 elements | 2,794.0 | 406.0 | 6.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,920.0 | 1,290.0 | 6.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,040.0 | 150.0 | 6.93× faster |
| ptp | 3 elements | 1,464.0 | 211.0 | 6.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,865.0 | 2,430.0 | 6.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,793.5 | 1,985.0 | 6.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,045.0 | 150.0 | 6.97× faster |
| random.uniform | 3 elements | 1,194.0 | 171.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| outer | 3 elements | 1,242.5 | 176.0 | 7.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 600.0 | 7.08× faster |
| tile | 1,024 elements | 2,236.5 | 314.5 | 7.11× faster |
| hstack | 3 elements | 1,054.5 | 147.6 | 7.14× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,159.5 | 162.0 | 7.16× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 425.0 | 7.18× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,010.0 | 140.0 | 7.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,700.0 | 7.24× faster |
| squared length | 3 elements | 471.7 | 65.1 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,160.0 | 160.0 | 7.25× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,547.5 | 212.5 | 7.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 500.0 | 7.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,685.0 | 230.0 | 7.33× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,864.0 | 254.0 | 7.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,835.0 | 380.0 | 7.46× faster |
| isneginf | 3 elements | 988.5 | 132.0 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 300.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,330.0 | 310.0 | 7.52× faster |
| interp.periodic | 3 elements | 6,008.5 | 798.5 | 7.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.0 | 360.0 | 7.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,280.0 | 170.0 | 7.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,810.0 | 1,700.0 | 7.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| cumprod | 3 elements | 854.6 | 112.9 | 7.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 250.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,600.0 | 1,650.0 | 7.64× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,306.5 | 171.0 | 7.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,580.0 | 1,640.0 | 7.67× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 170.0 | 7.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,315.0 | 170.0 | 7.74× faster |
| clip | 3 elements | 1,318.1 | 170.4 | 7.74× faster |
| 3D vector squared length | pre-existing rows | 479.5 | 61.9 | 7.75× faster |
| zeros like | 3 elements | 792.0 | 102.2 | 7.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,400.0 | 1,600.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| indices | 2 × 2 | 1,696.5 | 217.5 | 7.80× faster |
| 2D vector squared length | pre-existing rows | 476.5 | 60.7 | 7.85× faster |
| diagflat | 3 elements | 2,461.5 | 312.0 | 7.89× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,325.0 | 166.5 | 7.96× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 140.0 | 8.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 960.0 | 120.0 | 8.00× faster |
| var | 1,024 elements | 5,910.0 | 738.5 | 8.00× faster |
| amin | 3 elements | 879.1 | 109.7 | 8.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| linspace: dtype=int64 | 8 samples | 3,610.0 | 440.0 | 8.20× faster |
| std | 1,024 elements | 6,271.0 | 764.0 | 8.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| linspace: dtype=float64 | 8 samples | 3,150.0 | 380.0 | 8.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amax | 3 elements | 926.7 | 111.1 | 8.34× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,420.0 | 290.0 | 8.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 200.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,220.0 | 260.0 | 8.54× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,351.5 | 156.5 | 8.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,490.0 | 400.0 | 8.72× faster |
| linspace: dtype=bool | 8 samples | 3,350.0 | 380.0 | 8.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,545.0 | 1,530.0 | 8.85× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,330.0 | 150.0 | 8.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| sum | 3 elements | 967.4 | 109.0 | 8.88× faster |
| isposinf | 3 elements | 1,137.5 | 128.0 | 8.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,895.0 | 210.0 | 9.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 800.0 | 9.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,450.0 | 160.0 | 9.06× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,595.0 | 176.0 | 9.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| roll | 1,024 elements | 4,058.5 | 439.5 | 9.23× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 12,104.5 | 1,310.0 | 9.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 750.0 | 9.47× faster |
| all | 3 elements | 1,138.6 | 120.2 | 9.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,515.0 | 265.0 | 9.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,900.0 | 200.0 | 9.50× faster |
| squared distance | 3 elements | 754.0 | 79.2 | 9.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 500.0 | 9.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 500.0 | 9.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 800.0 | 9.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| linspace | 1,024 elements | 3,597.7 | 371.4 | 9.69× faster |
| distance | 3 elements | 1,145.0 | 117.3 | 9.76× faster |
| linspace: retstep=True | 8 samples | 2,940.0 | 300.0 | 9.80× faster |
| linspace: endpoint=False | 8 samples | 2,750.0 | 280.0 | 9.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,650.0 | 370.0 | 9.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,655.0 | 470.0 | 9.90× faster |
| 2D vector distance | pre-existing rows | 1,187.4 | 119.4 | 9.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,200.0 | 120.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 750.0 | 10.13× faster |
| 3D vector distance | pre-existing rows | 1,170.4 | 115.3 | 10.15× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,807.5 | 177.0 | 10.21× faster |
| 3D vector length (norm) | pre-existing rows | 853.1 | 83.3 | 10.24× faster |
| 2D vector length (norm) | pre-existing rows | 851.2 | 83.0 | 10.26× faster |
| any | 1,024 elements | 1,931.5 | 187.5 | 10.30× faster |
| 2D vector squared distance | pre-existing rows | 751.2 | 72.9 | 10.30× faster |
| linalg.norm | 3 elements | 810.4 | 78.1 | 10.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,505.0 | 240.0 | 10.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,880.0 | 180.0 | 10.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| random.randint | 3 elements | 2,463.5 | 234.5 | 10.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 170.0 | 10.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 600.0 | 10.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 700.0 | 10.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| determinant | 3 × 3 | 1,604.3 | 144.6 | 11.09× faster |
| linalg.det | 3 × 3 | 1,624.0 | 144.8 | 11.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 3D vector squared distance | pre-existing rows | 869.9 | 75.9 | 11.46× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,171.0 | 449.5 | 11.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,190.0 | 710.0 | 11.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| mean | 3 elements | 1,889.0 | 158.5 | 11.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,030.0 | 170.0 | 11.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 145.0 | 12.00× faster |
| tile | 3 elements | 1,755.0 | 145.0 | 12.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 300.0 | 12.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,465.0 | 200.0 | 12.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 300.0 | 12.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,700.0 | 1,105.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,850.0 | 470.0 | 12.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 500.0 | 12.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,745.0 | 2,120.0 | 12.62× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,024.5 | 239.0 | 12.65× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,155.0 | 2,130.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 500.0 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,190.0 | 2,095.0 | 12.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| nanmax | 3 elements, finite/NaN | 1,808.5 | 139.0 | 13.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,630.0 | 2,200.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,239.0 | 170.5 | 13.13× faster |
| argwhere | 3 elements | 1,486.3 | 112.5 | 13.21× faster |
| unique: return counts | 8 elements | 5,295.0 | 400.0 | 13.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 500.0 | 13.50× faster |
| nanmin | 3 elements, finite/NaN | 1,795.5 | 133.0 | 13.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,755.0 | 940.0 | 13.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,695.0 | 640.0 | 13.59× faster |
| normalize | 3 elements | 1,259.8 | 92.4 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| roll | 3 elements | 3,710.0 | 267.5 | 13.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| 2D vector normalization | pre-existing rows | 1,315.1 | 94.4 | 13.93× faster |
| Output reuse: std | 8 × 3, float64 | 6,190.0 | 440.0 | 14.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,130.0 | 150.0 | 14.20× faster |
| 3D vector normalization | pre-existing rows | 1,378.3 | 96.9 | 14.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,450.0 | 450.0 | 14.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,880.0 | 200.0 | 14.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 26,961.5 | 1,839.0 | 14.66× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,120.0 | 1,690.0 | 14.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,685.0 | 1,990.0 | 14.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,804.5 | 3,709.5 | 15.04× faster |
| linspace | 3 elements | 2,801.2 | 181.1 | 15.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,050.0 | 520.0 | 15.48× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,945.0 | 1,610.0 | 15.49× faster |
| random.seed | seed value | 1,437.0 | 92.5 | 15.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,555.0 | 160.0 | 15.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,990.0 | 500.0 | 15.98× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,895.0 | 1,960.0 | 16.27× faster |
| Arguments: unique equal nan | 8 elements | 4,920.0 | 300.0 | 16.40× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,665.0 | 1,560.0 | 16.45× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,765.0 | 350.0 | 16.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,210.0 | 1,650.0 | 16.49× faster |
| Array protocol: contains | 3 int64 elements | 1,035.8 | 62.5 | 16.57× faster |
| Arguments: unique options | 8 elements | 8,710.0 | 520.0 | 16.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,545.0 | 2,000.0 | 16.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,705.0 | 1,955.0 | 17.24× faster |
| Arguments: var correction | 8 × 3, float64 | 5,715.0 | 330.0 | 17.32× faster |
| nansum | 3 elements, finite/NaN | 2,350.5 | 135.5 | 17.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 350.0 | 17.86× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,959.0 | 221.0 | 17.91× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,060.0 | 219.0 | 18.54× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,580.0 | 300.0 | 18.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,045.0 | 310.0 | 19.50× faster |
| Arguments: std correction | 8 × 3, float64 | 5,955.0 | 290.0 | 20.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,100.0 | 290.0 | 21.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 19,100.0 | 830.0 | 23.01× faster |
| unique | 1,024 elements | 12,783.0 | 466.8 | 27.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,165.0 | 660.0 | 27.52× faster |
| isclose | 3 elements | 8,285.0 | 272.0 | 30.46× faster |
| std | 3 elements | 5,333.5 | 159.0 | 33.54× faster |
| unique | 3 elements | 6,900.0 | 204.4 | 33.76× faster |
| unique: axis=0, return index | 8 × 2 | 15,250.0 | 430.0 | 35.47× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,055.0 | 5,310.0 | 35.60× faster |
| var | 3 elements | 5,089.5 | 140.5 | 36.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,315.0 | 550.0 | 36.94× faster |
| unique: axis=0, return counts | 512 × 2 | 145,560.0 | 3,790.0 | 38.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,345.0 | 3,965.0 | 39.18× faster |
| unique: axis=0, return counts | 8 × 2 | 17,460.0 | 440.0 | 39.68× faster |
| unique: axis=0, return index | 512 × 2 | 154,480.0 | 3,610.0 | 42.79× faster |
| allclose | 3 elements | 9,441.0 | 183.5 | 51.45× faster |
| 3D vector cross product | pre-existing rows | 10,462.0 | 102.6 | 101.97× faster |
| cross | 3 elements | 10,884.0 | 97.8 | 111.29× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 24,304.0 | 216.5 | 112.26× faster |
| Array protocol: repr | 3 int64 elements | 11,870.0 | 90.1 | 131.74× faster |
| coplanar | 4 points | 13,125.0 | 65.5 | 200.38× faster |
| coplanar | 1,024 points | 809,910.0 | 1,059.0 | 764.79× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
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
