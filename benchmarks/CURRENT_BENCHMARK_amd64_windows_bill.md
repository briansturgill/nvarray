# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-21 14:06 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**5641 benchmark measurements** · **2819 NumPy comparisons**

nvarray faster than NumPy: **2788/2819**
Output reuse at or above 2.0× NumPy: **662/810**
Median nvarray vs NumPy: **3.62× faster** · Average nvarray vs NumPy: **5.52× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,215.5 | 24,168.0 | 1.70× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,090.0 | 5,224.5 | 1.69× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 42,397.5 | 69,212.5 | 1.63× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 12,712.0 | 18,711.5 | 1.47× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 348,690.0 | 457,171.2 | 1.31× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,473.0 | 17,470.3 | 1.30× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 370,758.3 | 457,622.2 | 1.23× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,793.5 | 450,376.3 | 1.22× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 369,427.5 | 445,794.0 | 1.21× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 369,132.0 | 444,908.5 | 1.21× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 723,995.2 | 841,295.0 | 1.16× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 904,431.5 | 1,024,643.3 | 1.13× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 6,518.2 | 7,267.3 | 1.11× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,560.2 | 23,506.2 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,041.4 | 22,809.8 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,401.2 | 1,512.9 | 1.08× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,407.4 | 1,509.4 | 1.07× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 14,749.2 | 15,732.7 | 1.07× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,164.1 | 22,069.9 | 1.04× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,430.9 | 1,481.6 | 1.04× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,847.7 | 22,615.2 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 91.0 | 94.0 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,428.5 | 1,472.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 89.8 | 92.2 | 1.03× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 9 by 512 × 1, float64/float64 | 6,692.5 | 6,873.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 90.0 | 92.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 90.2 | 92.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.9 | 52.2 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,387.9 | 1,393.8 | 1.00× slower |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 460,965.2 | 462,352.2 | 1.00× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 1 by 512 × 9, float64/float64 | 6,790.2 | 6,808.8 | 1.00× slower |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 14,565.5 | 14,511.0 | 1.00× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,176.0 | 12,107.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,312.0 | 9,213.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 238.8 | 235.1 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 52.7 | 51.7 | 1.02× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,378.9 | 1,352.3 | 1.02× faster |
| Array method: tobytes | 3 elements | 97.0 | 94.4 | 1.03× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,820.8 | 6,593.8 | 1.03× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 922,857.0 | 890,378.3 | 1.04× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,834.2 | 6,568.5 | 1.04× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,220.3 | 9,747.5 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,127.5 | 18,145.7 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,713.0 | 11,066.5 | 1.06× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,152.2 | 6,730.0 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,170.3 | 11,352.0 | 1.07× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,911.0 | 8,303.0 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,590.5 | 7,988.5 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,118.5 | 7,496.8 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,765.0 | 2,550.0 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 11,877.0 | 10,943.3 | 1.09× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 13,624.0 | 12,547.3 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,175.7 | 23,879.0 | 1.10× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 44,267.8 | 40,315.5 | 1.10× faster |
| log1p | 1,024 elements | 7,930.7 | 7,187.5 | 1.10× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 27,107.3 | 24,421.0 | 1.11× faster |
| sinh | 1,024 elements | 8,868.3 | 7,977.2 | 1.11× faster |
| log2 | 1,024 elements | 9,320.2 | 8,370.2 | 1.11× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,666.5 | 8,680.5 | 1.11× faster |
| Array method: tolist | 3 elements | 132.3 | 118.5 | 1.12× faster |
| arcsinh | 1,024 elements | 19,256.7 | 17,210.0 | 1.12× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,695.0 | 5,963.5 | 1.12× faster |
| expm1 | 1,024 elements | 6,623.0 | 5,878.5 | 1.13× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,431.6 | 1,269.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,934.5 | 78,328.3 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,053.5 | 67,665.5 | 1.14× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 7,919.5 | 6,954.2 | 1.14× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 156,883.2 | 137,520.0 | 1.14× faster |
| log10 | 1,024 elements | 6,211.0 | 5,421.7 | 1.15× faster |
| log | 1,024 elements | 5,960.7 | 5,182.2 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| arcsin | 1,024 elements | 7,205.3 | 6,218.5 | 1.16× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 919,234.3 | 790,383.8 | 1.16× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,455.1 | 1,250.4 | 1.16× faster |
| Array method: tolist | 1,024 elements | 16,423.0 | 14,099.0 | 1.16× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 158,540.0 | 135,987.3 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,012.3 | 58,330.8 | 1.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,638.5 | 10,826.5 | 1.17× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,445.5 | 2,094.5 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 327.5 | 277.1 | 1.18× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 913,221.5 | 772,337.5 | 1.18× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 913,722.8 | 771,291.0 | 1.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 401,837.8 | 338,490.8 | 1.19× faster |
| negative | 1,024 elements | 683.5 | 574.2 | 1.19× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 969,614.3 | 813,893.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,319.0 | 46,335.8 | 1.19× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 415,824.0 | 347,756.8 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.8 | 196.2 | 1.20× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,387.5 | 17,838.7 | 1.20× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,867.0 | 7,392.8 | 1.20× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 913,262.7 | 760,081.8 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.5 | 116.0 | 1.20× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,430.5 | 17,795.3 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 143.0 | 118.5 | 1.21× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 32,124.9 | 26,531.3 | 1.21× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,758.5 | 3,102.0 | 1.21× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,255.7 | 6,810.5 | 1.21× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 406,678.5 | 335,149.0 | 1.21× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 732,047.3 | 598,672.3 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 728,305.3 | 591,407.7 | 1.23× faster |
| exp | 1,024 elements | 6,103.0 | 4,941.2 | 1.24× faster |
| arctan | 1,024 elements | 6,130.2 | 4,952.5 | 1.24× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 911,621.7 | 736,309.0 | 1.24× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 421,046.7 | 339,813.5 | 1.24× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,265.5 | 18,774.8 | 1.24× faster |
| Array method: reshape | 1,024 elements | 209.5 | 168.7 | 1.24× faster |
| Array method: transpose | 1,024 elements | 252.0 | 202.8 | 1.24× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,904.5 | 3,943.3 | 1.24× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 909,002.0 | 730,677.7 | 1.24× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 396,030.7 | 317,725.8 | 1.25× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,808.5 | 2,250.5 | 1.25× faster |
| Array method: transpose | 3 elements | 264.8 | 211.0 | 1.25× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 456,343.5 | 361,136.7 | 1.26× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,272.5 | 11,174.3 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,738.8 | 10,737.3 | 1.28× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 31,459.2 | 24,546.0 | 1.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 4,079.7 | 3,177.0 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,809.2 | 10,715.5 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,685.9 | 2,077.8 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.0 | 131.2 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,629.2 | 1,244.2 | 1.31× faster |
| pow | 3 elements | 474.7 | 360.5 | 1.32× faster |
| power | 3 elements | 466.2 | 352.5 | 1.32× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,797.2 | 8,143.8 | 1.33× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,547.7 | 16,227.7 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 144.0 | 107.0 | 1.35× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 30,703.5 | 22,772.2 | 1.35× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,719.9 | 16,095.3 | 1.35× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 3,005.0 | 2,204.2 | 1.36× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 30,784.2 | 22,548.0 | 1.37× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,878.0 | 8,696.0 | 1.37× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 124,115.2 | 90,849.7 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,292.5 | 3,870.5 | 1.37× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 420,981.8 | 307,278.5 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 123,961.5 | 90,041.2 | 1.38× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 731.8 | 530.7 | 1.38× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 750.0 | 543.5 | 1.38× faster |
| Array method: reshape | 3 elements | 209.4 | 151.6 | 1.38× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 412,928.8 | 298,431.0 | 1.38× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,278.8 | 11,729.0 | 1.39× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,598.7 | 2,582.5 | 1.39× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 12,056.7 | 8,627.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 758.5 | 539.3 | 1.41× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 640,342.5 | 453,986.7 | 1.41× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 398,973.7 | 282,470.0 | 1.41× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,799.5 | 5,512.0 | 1.42× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,809.0 | 5,512.5 | 1.42× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,247.8 | 5,108.0 | 1.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 624,630.8 | 440,215.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,506.0 | 11,579.7 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,260.0 | 5,078.5 | 1.43× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 541,165.7 | 378,551.8 | 1.43× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,271.8 | 5,058.0 | 1.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 543,501.5 | 377,101.5 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 7,813.3 | 5,408.0 | 1.44× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 392,516.7 | 270,674.8 | 1.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,767.7 | 5,352.8 | 1.45× faster |
| float64 | scalar 1,024 | 123.8 | 85.0 | 1.46× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 395,490.0 | 271,281.2 | 1.46× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,828.5 | 2,620.2 | 1.46× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,530,084.0 | 1,041,301.0 | 1.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,419.0 | 5,042.2 | 1.47× faster |
| float64 | scalar 3 | 123.7 | 84.0 | 1.47× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 23,380.5 | 15,842.0 | 1.48× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 906.5 | 613.5 | 1.48× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,505.3 | 5,064.5 | 1.48× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,497.3 | 2,355.5 | 1.48× faster |
| sqrt | 1,024 elements | 1,137.6 | 761.4 | 1.49× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,142,511.5 | 761,575.2 | 1.50× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,291.0 | 4,846.7 | 1.50× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,979.5 | 5,937.0 | 1.51× faster |
| floor | 1,024 elements | 714.0 | 470.5 | 1.52× faster |
| argsort | 16 × 64, bool, strided axis 0 | 17,447.7 | 11,492.8 | 1.52× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 190,443.0 | 125,096.3 | 1.52× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 574,391.5 | 375,573.3 | 1.53× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,343.6 | 17,187.4 | 1.53× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,123,614.8 | 732,982.8 | 1.53× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,127,451.8 | 734,893.8 | 1.53× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 510.7 | 332.8 | 1.53× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,150,819.3 | 749,515.7 | 1.54× faster |
| add | 3 elements | 421.5 | 274.4 | 1.54× faster |
| ceil | 1,024 elements | 719.7 | 467.9 | 1.54× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 8,923.0 | 5,793.7 | 1.54× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,126,704.5 | 731,367.0 | 1.54× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,274.2 | 2,120.1 | 1.54× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 574,230.5 | 371,057.8 | 1.55× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,147,668.5 | 738,899.0 | 1.55× faster |
| subtract | 3 elements | 414.1 | 266.3 | 1.56× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,155.3 | 10,388.0 | 1.56× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,994.5 | 1,275.2 | 1.56× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,904.8 | 5,047.8 | 1.57× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 587.0 | 374.3 | 1.57× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 490.5 | 312.3 | 1.57× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 576,532.0 | 363,900.3 | 1.58× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,058,742.0 | 667,975.2 | 1.59× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 573,710.0 | 361,694.8 | 1.59× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,470.3 | 2,183.0 | 1.59× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 149,884.8 | 94,125.5 | 1.59× faster |
| iterable | 3 elements | 134.2 | 84.3 | 1.59× faster |
| iterable | 1,024 elements | 134.3 | 84.3 | 1.59× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,468.9 | 4,039.8 | 1.60× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 557.0 | 347.8 | 1.60× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 153,834.5 | 96,027.2 | 1.60× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 27,254.7 | 16,996.1 | 1.60× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,404.2 | 2,114.3 | 1.61× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 504.5 | 313.2 | 1.61× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,062,529.5 | 659,482.0 | 1.61× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,048,005.5 | 649,243.0 | 1.61× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.5 | 302.7 | 1.62× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,044,267.7 | 645,687.0 | 1.62× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,044,853.3 | 645,425.0 | 1.62× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,229.0 | 6,936.3 | 1.62× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 482.0 | 297.2 | 1.62× faster |
| sqrt out **Below 2.0×** | 512 elements | 780.0 | 480.0 | 1.62× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| multiply | 3 elements | 437.7 | 269.0 | 1.63× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,357.2 | 832.0 | 1.63× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 10,869.0 | 6,662.2 | 1.63× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,054,788.5 | 646,495.3 | 1.63× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,413.5 | 10,055.0 | 1.63× faster |
| maximum | 1,024 elements | 782.6 | 477.0 | 1.64× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,679.3 | 1,631.0 | 1.64× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,804.0 | 2,313.2 | 1.64× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,237.0 | 751.2 | 1.65× faster |
| minimum | 512 × 1, float64 | 697.5 | 423.3 | 1.65× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,820.0 | 4,741.5 | 1.65× faster |
| Array method: ravel | 1,024 elements | 145.0 | 87.7 | 1.65× faster |
| Array method: ravel | 3 elements | 145.7 | 88.0 | 1.66× faster |
| trunc | 1,024 elements | 827.7 | 499.0 | 1.66× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,409.0 | 5,641.0 | 1.67× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 564,186.7 | 338,178.7 | 1.67× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,649.8 | 18,315.2 | 1.67× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,064.8 | 2,420.3 | 1.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 564,285.3 | 335,522.0 | 1.68× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 454.2 | 269.0 | 1.69× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,655.7 | 1,567.5 | 1.69× faster |
| argsort | 64 × 64, bool, strided axis 0 | 31,046.8 | 18,318.5 | 1.69× faster |
| 3D vector addition | pre-existing rows | 447.9 | 263.7 | 1.70× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 564,853.8 | 332,546.5 | 1.70× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 536.0 | 315.5 | 1.70× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 513.5 | 302.2 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,048.5 | 5,900.7 | 1.70× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 510,421.0 | 299,391.0 | 1.70× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 538.3 | 315.5 | 1.71× faster |
| minimum | 1,024 elements | 793.6 | 464.2 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 1,028.3 | 601.1 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,466.0 | 856.4 | 1.71× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 473.7 | 276.0 | 1.72× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 506.0 | 294.7 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 583.5 | 339.7 | 1.72× faster |
| 2D vector addition | pre-existing rows | 445.8 | 259.5 | 1.72× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,111.8 | 5,878.5 | 1.72× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 563,006.3 | 327,188.3 | 1.72× faster |
| Array method: max | 1,024 elements | 978.3 | 568.1 | 1.72× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 10,073.8 | 5,842.2 | 1.72× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 10,160.2 | 5,884.7 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 491.0 | 283.8 | 1.73× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,564.0 | 5,527.0 | 1.73× faster |
| integer divide | 1,024 elements, int64 | 2,554.2 | 1,467.8 | 1.74× faster |
| arcsinh | 3 elements | 486.8 | 279.5 | 1.74× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,543.5 | 11,784.2 | 1.74× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,675.4 | 6,686.4 | 1.75× faster |
| true divide | 1,024 elements | 983.2 | 562.5 | 1.75× faster |
| divide | 1,024 elements | 986.6 | 564.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 576.2 | 329.3 | 1.75× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,120,866.0 | 638,892.5 | 1.75× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,123,843.7 | 639,606.8 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,250.0 | 1.76× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 495.5 | 281.3 | 1.76× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,160.7 | 9,725.5 | 1.76× faster |
| integer true divide | 1,024 elements, int64 | 2,587.1 | 1,465.9 | 1.76× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 398,781.2 | 225,433.8 | 1.77× faster |
| fmin.different | 1,024 elements | 829.5 | 468.5 | 1.77× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,648.5 | 2,050.2 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,135.0 | 8,474.5 | 1.79× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 668,114.5 | 373,347.5 | 1.79× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,082.7 | 11,777.8 | 1.79× faster |
| fmax | 1,024 elements | 895.7 | 499.5 | 1.79× faster |
| fmin | 1,024 elements | 897.5 | 500.2 | 1.79× faster |
| remainder | 1,024 elements | 14,617.0 | 8,144.4 | 1.79× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,240.5 | 2,359.5 | 1.80× faster |
| mod | 1,024 elements | 14,566.0 | 8,091.1 | 1.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,879.5 | 5,483.5 | 1.80× faster |
| nvarray | 3 elements | 187.6 | 104.0 | 1.80× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,960.0 | 1,640.0 | 1.80× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 9,819.5 | 5,413.0 | 1.81× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 22,361.5 | 12,326.8 | 1.81× faster |
| logical and | 1,024 elements | 1,525.4 | 840.2 | 1.82× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,538.3 | 1,940.2 | 1.82× faster |
| interp.periodic | 1,024 elements | 49,809.0 | 27,285.7 | 1.83× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,479.3 | 1,905.5 | 1.83× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,788.5 | 5,353.8 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 457.8 | 250.1 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,106.1 | 602.2 | 1.84× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,561.5 | 3,571.2 | 1.84× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 542.3 | 295.0 | 1.84× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,603.7 | 8,487.3 | 1.84× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,068,796.7 | 581,021.5 | 1.84× faster |
| isfinite | 1,024 elements | 810.5 | 439.5 | 1.84× faster |
| absolute | 1,024 elements | 710.4 | 384.8 | 1.85× faster |
| floor divide | 3 elements | 455.3 | 245.7 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,590.6 | 1,936.3 | 1.85× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,053.5 | 568.0 | 1.85× faster |
| empty | 3 elements | 186.4 | 100.5 | 1.85× faster |
| abs | 1,024 elements | 712.3 | 384.0 | 1.86× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 9,938.0 | 5,351.3 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 452.0 | 243.3 | 1.86× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,400.8 | 6,670.8 | 1.86× faster |
| 2D vector subtraction | pre-existing rows | 457.3 | 245.8 | 1.86× faster |
| sin out **Below 2.0×** | 8 elements | 410.0 | 220.0 | 1.86× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 958,779.2 | 513,939.2 | 1.87× faster |
| zeros | 3 elements | 182.1 | 97.5 | 1.87× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 604,138.8 | 322,405.2 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 608,063.2 | 323,705.3 | 1.88× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,068,785.0 | 568,410.5 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 811.2 | 431.3 | 1.88× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,656.0 | 880.0 | 1.88× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 575.5 | 305.7 | 1.88× faster |
| zeros | 1,024 elements | 323.7 | 171.9 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,100.2 | 583.4 | 1.89× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,475.3 | 5,554.2 | 1.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 961,620.8 | 508,717.0 | 1.89× faster |
| size | 3 elements | 254.0 | 134.0 | 1.90× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 612,806.5 | 323,271.2 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 539.5 | 284.3 | 1.90× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 177,304.0 | 93,343.7 | 1.90× faster |
| size | 1,024 elements | 254.8 | 134.0 | 1.90× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 681,182.0 | 357,944.5 | 1.90× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 612.0 | 320.8 | 1.91× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 455,663.8 | 238,684.0 | 1.91× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 909.7 | 475.8 | 1.91× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 528.0 | 276.0 | 1.91× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 41,400.4 | 21,630.8 | 1.91× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,108.7 | 577.7 | 1.92× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,590.5 | 5,511.3 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 660.0 | 1.92× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 182,737.5 | 94,939.5 | 1.92× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,513.7 | 22,069.0 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 455.7 | 236.5 | 1.93× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 844,397.3 | 437,903.7 | 1.93× faster |
| Array method: min | 1,024 elements | 867.7 | 449.3 | 1.93× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,459.8 | 1,791.0 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 2,238.1 | 1,158.2 | 1.93× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,372.3 | 1,742.6 | 1.94× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 833,013.8 | 429,724.5 | 1.94× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,101.5 | 173,781.7 | 1.95× faster |
| Arguments: empty like shape | 8 × 3, float64 | 416.5 | 214.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,950.0 | 1.95× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 542,834.0 | 278,224.8 | 1.95× faster |
| normalize | 1,024 elements | 3,137.4 | 1,603.0 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,421.9 | 1,747.7 | 1.96× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 3,000.0 | 1,530.0 | 1.96× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,929.3 | 2,512.5 | 1.96× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 710.0 | 361.5 | 1.96× faster |
| nvarray | 1,024 elements | 325.4 | 165.7 | 1.96× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,473.0 | 1,767.6 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 9,500.0 | 1.97× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,358.6 | 1,705.1 | 1.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,522.7 | 5,340.0 | 1.97× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,934.0 | 6,037.5 | 1.98× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 880,081.8 | 444,561.8 | 1.98× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 670,086.5 | 338,116.0 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 445.5 | 224.7 | 1.98× faster |
| arctan | 3 elements | 445.5 | 224.7 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 2,118.4 | 1,067.1 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,519.9 | 764.8 | 1.99× faster |
| multiply | 1,024 elements | 799.5 | 402.0 | 1.99× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 653.8 | 328.2 | 1.99× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 142,288.5 | 71,405.5 | 1.99× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 877,515.5 | 440,267.7 | 1.99× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 599.0 | 300.5 | 1.99× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 545.2 | 273.5 | 1.99× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 469.5 | 235.5 | 1.99× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 102,609.0 | 51,447.0 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,502.0 | 752.7 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,631.8 | 3,321.8 | 2.00× faster |
| integer power | 1,024 elements, int64 | 2,130.5 | 1,066.6 | 2.00× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 24,879.0 | 12,446.5 | 2.00× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,305.2 | 2,153.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,600.0 | 9,300.0 | 2.00× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 572.5 | 285.8 | 2.00× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,671.8 | 5,324.8 | 2.00× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 23,493.3 | 11,721.7 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 641.5 | 320.0 | 2.00× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 142,568.5 | 71,054.0 | 2.01× faster |
| arcsin | 3 elements | 451.2 | 224.7 | 2.01× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 576.2 | 286.8 | 2.01× faster |
| isscalar | 3 elements | 650.5 | 323.5 | 2.01× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 500.8 | 249.0 | 2.01× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 88,379.5 | 43,925.5 | 2.01× faster |
| Column-major output: less | 16 × 8, float64, transposed | 498.5 | 247.8 | 2.01× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,987.1 | 2,476.6 | 2.01× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,681.0 | 7,785.0 | 2.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,230.7 | 5,568.0 | 2.02× faster |
| arctan2 | 1,024 elements | 13,555.0 | 6,715.9 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,425.4 | 1,696.5 | 2.02× faster |
| expm1 | 3 elements | 464.0 | 229.8 | 2.02× faster |
| log1p | 3 elements | 444.5 | 220.0 | 2.02× faster |
| empty | 1,024 elements | 233.5 | 115.5 | 2.02× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 454,072.7 | 224,522.3 | 2.02× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,346.0 | 1,650.7 | 2.03× faster |
| subtract | 1,024 elements | 813.3 | 401.2 | 2.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,329.3 | 5,577.5 | 2.03× faster |
| isscalar | 1,024 elements | 654.3 | 322.0 | 2.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,283.0 | 5,552.0 | 2.03× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,063.8 | 1,997.2 | 2.03× faster |
| frombuffer.writable | 1,024 elements | 260.5 | 128.0 | 2.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 787,838.5 | 386,984.5 | 2.04× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 807,215.2 | 395,731.0 | 2.04× faster |
| Output reuse: tan | 8 × 3, float64 | 495.2 | 242.5 | 2.04× faster |
| log | 3 elements | 464.2 | 227.2 | 2.04× faster |
| sinh | 3 elements | 485.2 | 237.5 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 879.5 | 430.3 | 2.04× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,358.5 | 5,549.3 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,455.9 | 1,686.7 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,461.7 | 1,688.3 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,448.4 | 1,681.6 | 2.05× faster |
| exp | 3 elements | 471.5 | 229.8 | 2.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 602.0 | 293.0 | 2.05× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,392.8 | 6,027.0 | 2.06× faster |
| arctan2 | 3 elements | 453.7 | 220.6 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,900.0 | 8,700.1 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,900.0 | 8,700.1 | 2.06× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,528.2 | 7,546.8 | 2.06× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 585.0 | 284.3 | 2.06× faster |
| frombuffer.writable | 3 elements | 262.2 | 127.2 | 2.06× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 22,703.5 | 11,014.3 | 2.06× faster |
| integer mod | 1,024 elements, int64 | 8,012.0 | 3,883.9 | 2.06× faster |
| log10 | 3 elements | 458.5 | 222.2 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,894.1 | 1,887.5 | 2.06× faster |
| log2 | 3 elements | 482.2 | 233.2 | 2.07× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 344,987.2 | 166,722.2 | 2.07× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| signbit | 1,024 elements | 772.0 | 371.8 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 651,946.5 | 313,163.0 | 2.08× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 21,788.8 | 10,452.7 | 2.08× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 603,954.0 | 289,588.0 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 571.0 | 273.5 | 2.09× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,248.5 | 59,368.8 | 2.09× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 603.5 | 288.2 | 2.09× faster |
| power | 1,024 elements | 18,094.0 | 8,634.5 | 2.10× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,446.8 | 1,643.5 | 2.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,293.7 | 6,814.5 | 2.10× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 566.0 | 269.5 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,479.3 | 1,655.1 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,430.0 | 680.0 | 2.10× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,414.0 | 1,623.2 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,021.1 | 1,910.2 | 2.11× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 497.3 | 236.0 | 2.11× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,007.6 | 1,901.7 | 2.11× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,537.5 | 59,055.5 | 2.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 587,684.2 | 278,649.3 | 2.11× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,618.0 | 12,118.0 | 2.11× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,925.8 | 2,801.7 | 2.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 589,420.8 | 278,630.5 | 2.12× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,835.7 | 160,635.5 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 680.0 | 2.12× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 592,140.7 | 279,113.7 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,658.2 | 1,252.7 | 2.12× faster |
| Array method: astype | 1,024 elements | 1,006.8 | 474.0 | 2.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,067.0 | 6,610.0 | 2.13× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 574.0 | 269.5 | 2.13× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,272.5 | 4,819.0 | 2.13× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,507.8 | 3,051.0 | 2.13× faster |
| pow | 1,024 elements | 18,127.0 | 8,487.0 | 2.14× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,829.8 | 5,538.0 | 2.14× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,029.2 | 2,822.0 | 2.14× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 831,841.0 | 389,172.8 | 2.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,036.5 | 6,562.5 | 2.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,575.7 | 6,804.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 22,638.5 | 10,556.5 | 2.14× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 532.2 | 248.0 | 2.15× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 798,843.2 | 371,973.3 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,525.4 | 1,641.0 | 2.15× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,921.8 | 157,506.2 | 2.16× faster |
| matmul | 1,024 elements | 1,004.2 | 464.9 | 2.16× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 557.5 | 257.8 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,552.0 | 1,641.4 | 2.16× faster |
| integer remainder | 3 elements, int64 | 447.7 | 206.7 | 2.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.0 | 650.0 | 2.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,272.0 | 4,733.2 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,587.5 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,150.0 | 2.17× faster |
| frombuffer | 3 elements | 274.2 | 126.0 | 2.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,546.1 | 709.0 | 2.18× faster |
| integer maximum | 1,024 elements, int64 | 782.7 | 358.8 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,559.8 | 1,631.6 | 2.18× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 652.0 | 298.7 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,672.7 | 1,681.3 | 2.18× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 660.0 | 301.7 | 2.19× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,564.2 | 5,741.3 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,557.0 | 710.9 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,550.0 | 12,100.0 | 2.19× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 654.3 | 297.7 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| floor divide | 1,024 elements | 14,713.5 | 6,682.9 | 2.20× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,407.5 | 295,787.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,525.7 | 2,508.8 | 2.20× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 522.3 | 237.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,637.1 | 1,649.2 | 2.21× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 693,182.0 | 314,306.5 | 2.21× faster |
| squared length | 16,384 values, packed bool | 860.8 | 390.3 | 2.21× faster |
| Column-major output: add | 16 × 8, float64, transposed | 616.8 | 279.5 | 2.21× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 464.5 | 210.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.9 | 2,900.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 440.7 | 199.6 | 2.21× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 573.0 | 259.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,567.6 | 1,615.2 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,850.0 | 2.21× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 678.8 | 306.8 | 2.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,075.0 | 5,909.0 | 2.21× faster |
| Output reuse: sin | 8 × 3, float64 | 460.5 | 208.0 | 2.21× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,728.0 | 1,232.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,600.0 | 12,000.1 | 2.22× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,422.7 | 3,344.7 | 2.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,744.7 | 6,192.5 | 2.22× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 525.5 | 236.8 | 2.22× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,517.5 | 4,735.5 | 2.22× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,567.5 | 4,751.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,829.3 | 1,720.7 | 2.23× faster |
| Output reuse: abs | 512 × 3, float64 | 787.2 | 353.8 | 2.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 788,797.5 | 354,346.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 12,000.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,557.8 | 1,593.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,850.0 | 12,000.0 | 2.24× faster |
| cumprod | 1,024 elements | 4,935.5 | 2,205.6 | 2.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,987.5 | 4,909.5 | 2.24× faster |
| count nonzero | 16,384 values, packed bool | 861.5 | 384.5 | 2.24× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 790,846.0 | 352,931.5 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,020.0 | 2,240.0 | 2.24× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 741.3 | 330.5 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,600.0 | 11,400.1 | 2.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,952.5 | 4,876.7 | 2.25× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 669.8 | 298.0 | 2.25× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,782.5 | 1,682.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,591.8 | 2,038.8 | 2.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,015.8 | 4,879.5 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,836.7 | 1,697.7 | 2.26× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 719.5 | 318.3 | 2.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 810.8 | 357.7 | 2.27× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,822.5 | 804.0 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 449.6 | 198.2 | 2.27× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,827.5 | 5,211.0 | 2.27× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,061.0 | 4,872.3 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,328.9 | 1,903.9 | 2.27× faster |
| integer mod | 3 elements, int64 | 452.5 | 198.9 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,650.0 | 11,700.0 | 2.28× faster |
| arccos | 3 elements | 396.4 | 174.0 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 501.2 | 220.0 | 2.28× faster |
| integer operator.power | 3 elements, int64 | 458.5 | 201.1 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,052.0 | 1,776.6 | 2.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,460.0 | 640.0 | 2.28× faster |
| Output reuse: cos | 8 × 3, float64 | 461.5 | 202.3 | 2.28× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 12,047.8 | 5,278.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,478.0 | 2,398.7 | 2.28× faster |
| empty like | 3 elements | 335.3 | 146.7 | 2.28× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,073.0 | 2,220.5 | 2.28× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,809.5 | 1,666.7 | 2.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 721,909.0 | 315,553.2 | 2.29× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 600.2 | 262.0 | 2.29× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 698,442.2 | 304,737.5 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,000.0 | 10,900.1 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 505.0 | 220.0 | 2.30× faster |
| ndim | 3 elements | 217.5 | 94.7 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 585.5 | 255.1 | 2.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,030.2 | 6,111.0 | 2.30× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 566.7 | 246.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,650.0 | 2.30× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,232.0 | 4,881.3 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 8,600.0 | 2.30× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 694,121.0 | 301,245.5 | 2.30× faster |
| frombuffer | 1,024 elements | 273.2 | 118.5 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,271.9 | 1,417.2 | 2.31× faster |
| where(condition): 2d | 512 × 2 | 6,310.0 | 2,730.0 | 2.31× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,077.0 | 6,087.0 | 2.31× faster |
| square | 3 elements | 462.0 | 199.5 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 611.7 | 264.1 | 2.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| integer negative | 1,024 elements, int64 | 670.1 | 288.7 | 2.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,660.0 | 715.0 | 2.32× faster |
| ndim | 1,024 elements | 218.2 | 94.0 | 2.32× faster |
| Output reuse: rint | 512 × 3, float64 | 751.3 | 323.5 | 2.32× faster |
| 2D vector component-wise division | pre-existing rows | 450.5 | 193.8 | 2.32× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 627.5 | 269.7 | 2.33× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,375.6 | 3,169.3 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 835.5 | 358.7 | 2.33× faster |
| squared length | 128 values, packed bool | 270.8 | 116.3 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 7,899.9 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,344.9 | 577.3 | 2.33× faster |
| Output reuse: amax | 512 × 3, float64 | 15,416.0 | 6,613.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 553.0 | 237.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 4,199.9 | 2.33× faster |
| sin | 3 elements | 386.9 | 165.7 | 2.34× faster |
| dot | 1,024 elements | 824.9 | 353.1 | 2.34× faster |
| Array protocol: unpickle | 3 int64 elements | 3,426.0 | 1,465.6 | 2.34× faster |
| isinf | 3 elements | 452.0 | 193.3 | 2.34× faster |
| isfinite | 3 elements | 461.5 | 197.0 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,219.5 | 1,798.4 | 2.35× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 178,559.0 | 76,002.8 | 2.35× faster |
| tan | 3 elements | 394.1 | 167.6 | 2.35× faster |
| sqrt out | 8 elements | 400.0 | 170.0 | 2.35× faster |
| where(condition): 1d | 8 elements | 400.0 | 170.0 | 2.35× faster |
| isinf | 1,024 elements | 824.0 | 350.0 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.3 | 491.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,779.3 | 1,603.9 | 2.36× faster |
| floor | 3 elements | 388.4 | 164.8 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,991.0 | 844.5 | 2.36× faster |
| greater equal | 1,024 elements | 692.9 | 293.9 | 2.36× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 464.5 | 196.8 | 2.36× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,077.7 | 5,109.5 | 2.36× faster |
| cos | 3 elements | 393.9 | 166.5 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,549.2 | 654.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,805.5 | 1,605.5 | 2.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 595.0 | 251.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,550.0 | 11,200.0 | 2.37× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,976.7 | 2,519.5 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,878.5 | 1,634.4 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 950.2 | 399.8 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,034.5 | 435.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,352.7 | 1,409.4 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,139.1 | 1,735.2 | 2.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 376.5 | 157.8 | 2.39× faster |
| squeeze | 1 × 16 × 64 | 382.5 | 160.3 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,350.0 | 8,100.1 | 2.39× faster |
| isnan | 3 elements | 409.7 | 171.5 | 2.39× faster |
| less | 1,024 elements | 694.7 | 290.3 | 2.39× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,322.5 | 4,726.5 | 2.40× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 201,199,633.3 | 83,899,900.0 | 2.40× faster |
| less equal | 1,024 elements | 695.4 | 290.0 | 2.40× faster |
| Output reuse: add | 1,024 elements, packed float64 | 721.0 | 300.5 | 2.40× faster |
| greater | 1,024 elements | 697.1 | 290.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,739.8 | 2,388.7 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,972.7 | 1,647.7 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,843.0 | 1,593.0 | 2.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 939.8 | 389.5 | 2.41× faster |
| equal | 1,024 elements | 691.4 | 286.5 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,895.3 | 1,611.7 | 2.42× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,473.0 | 2,677.5 | 2.42× faster |
| signbit | 3 elements | 449.5 | 185.7 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,949.6 | 1,630.1 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,890.2 | 1,603.1 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,977.3 | 1,638.3 | 2.43× faster |
| not equal | 1,024 elements | 699.7 | 288.0 | 2.43× faster |
| rad2deg | 3 elements | 378.3 | 155.6 | 2.43× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 472.8 | 194.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,600.0 | 7,650.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,492.2 | 613.7 | 2.43× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,496.8 | 5,548.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 643.0 | 264.1 | 2.43× faster |
| Column-major output: square | 16 × 8, float64, transposed | 605.2 | 248.5 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,000.0 | 4,099.9 | 2.44× faster |
| Array method: flatten | 3 elements | 271.5 | 111.3 | 2.44× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,754.0 | 718.7 | 2.44× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,928.3 | 5,296.2 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,042.6 | 1,245.7 | 2.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,516.5 | 3,482.4 | 2.45× faster |
| operator.matmul | 1,024 elements | 1,064.0 | 434.5 | 2.45× faster |
| Output reuse: trunc | 8 × 3, float64 | 358.8 | 146.5 | 2.45× faster |
| Array method: astype | 3 elements | 357.6 | 146.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,899.9 | 2,000.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,211.3 | 1,718.0 | 2.45× faster |
| hypot | 3 elements | 423.9 | 172.8 | 2.45× faster |
| logical and | 3 elements | 427.7 | 174.4 | 2.45× faster |
| Array protocol: pickle | 3 int64 elements | 5,745.1 | 2,339.2 | 2.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,582.5 | 5,527.5 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,525.4 | 1,841.4 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,189.8 | 1,704.7 | 2.46× faster |
| Output reuse: amin | 512 × 3, float64 | 15,413.3 | 6,268.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 7,399.9 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 392.5 | 159.5 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,512.9 | 1,833.6 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.1 | 4,100.0 | 2.46× faster |
| degrees | 3 elements | 378.6 | 153.7 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 633.2 | 257.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,500.0 | 7,100.1 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,813.3 | 1,545.3 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,177.3 | 1,692.6 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,869.5 | 1,564.1 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,538.7 | 621.9 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.47× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,229.3 | 899.5 | 2.48× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 290.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 640.6 | 257.8 | 2.48× faster |
| integer remainder | 1,024 elements, int64 | 8,620.5 | 3,466.8 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,523.8 | 612.5 | 2.49× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,765.3 | 709.5 | 2.49× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,611.0 | 1,451.2 | 2.49× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,250.7 | 1,305.3 | 2.49× faster |
| Array method: copy | 3 elements | 271.9 | 109.1 | 2.49× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 157,651.2 | 63,126.5 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,532.8 | 1,814.5 | 2.50× faster |
| reshape | 1,024 elements | 750.3 | 300.2 | 2.50× faster |
| radians | 3 elements | 376.6 | 150.7 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| column stack | 1,024 elements | 3,566.0 | 1,425.5 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,893.8 | 1,554.7 | 2.50× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 462.8 | 184.7 | 2.50× faster |
| ceil | 3 elements | 400.2 | 159.7 | 2.51× faster |
| Output reuse: square | 8 × 3, float64 | 355.3 | 141.7 | 2.51× faster |
| bitwise not | 3 elements | 389.8 | 155.5 | 2.51× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 663,447.7 | 264,482.0 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,510.9 | 1,795.7 | 2.51× faster |
| squared length | 1,024 elements | 881.4 | 350.7 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,236.3 | 1,685.5 | 2.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 956.5 | 380.0 | 2.52× faster |
| rint | 1,024 elements | 798.2 | 317.0 | 2.52× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 157,675.7 | 62,540.0 | 2.52× faster |
| invert | 3 elements | 378.8 | 150.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,527.0 | 1,791.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,543.0 | 609.4 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,525.8 | 1,787.1 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,799.9 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,389.1 | 1,731.6 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,650.0 | 10,500.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,519.5 | 1,779.3 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.0 | 10,300.0 | 2.54× faster |
| bitwise invert | 3 elements | 384.8 | 151.1 | 2.55× faster |
| argmax | 1,024 elements | 1,377.3 | 540.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,007.5 | 395.0 | 2.55× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 31,308.8 | 12,274.5 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,345.7 | 527.3 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,620.7 | 1,810.2 | 2.55× faster |
| integer operator.negative | 1,024 elements, int64 | 682.7 | 267.4 | 2.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 422.0 | 165.2 | 2.56× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 900.0 | 2.56× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 430.5 | 168.2 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| Arguments: interp period | 512 elements | 21,250.0 | 8,300.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,220.3 | 1,647.7 | 2.56× faster |
| Arguments: fromiter count | 8 Python integers | 776.7 | 303.2 | 2.56× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,299.7 | 2,457.3 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,557.0 | 1,777.3 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,390.6 | 1,709.4 | 2.57× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,226.2 | 3,188.3 | 2.58× faster |
| deg2rad | 3 elements | 383.1 | 148.4 | 2.58× faster |
| logical not | 1,024 elements | 1,189.5 | 459.7 | 2.59× faster |
| trunc | 3 elements | 435.3 | 168.0 | 2.59× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 440.0 | 2.59× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 621,469.0 | 239,818.0 | 2.59× faster |
| empty like | 1,024 elements | 379.3 | 146.2 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 829.3 | 319.7 | 2.59× faster |
| Output reuse: less | 512 × 3, float64 | 819.8 | 315.5 | 2.60× faster |
| around.decimals | 3 elements | 2,703.5 | 1,040.3 | 2.60× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 12,100.3 | 4,654.5 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| where(condition): 1d | 512 elements | 1,950.0 | 750.0 | 2.60× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,836.7 | 4,167.5 | 2.60× faster |
| rint | 3 elements | 431.0 | 165.8 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 10,300.0 | 2.60× faster |
| integer less equal | 1,024 elements, int64 | 777.9 | 298.9 | 2.60× faster |
| inner | 1,024 elements | 1,078.2 | 414.0 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,384.8 | 531.6 | 2.60× faster |
| Output reuse: square | 512 × 3, float64 | 751.5 | 288.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 10,250.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,036.7 | 781.6 | 2.61× faster |
| Output reuse: equal | 512 × 3, float64 | 851.3 | 326.2 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,046.1 | 1,933.6 | 2.61× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,587.4 | 3,673.4 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,514.8 | 1,346.5 | 2.61× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 47,387.0 | 18,146.7 | 2.61× faster |
| Arguments: tobytes order | 8 × 3, float64 | 414.0 | 158.5 | 2.61× faster |
| integer greater equal | 1,024 elements, int64 | 781.0 | 298.9 | 2.61× faster |
| integer less | 1,024 elements, int64 | 775.0 | 296.4 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.5 | 491.4 | 2.62× faster |
| integer negative | 3 elements, int64 | 389.7 | 148.9 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,416.8 | 541.0 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 811.5 | 309.7 | 2.62× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 56,779,266.7 | 21,644,200.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,250.0 | 8,100.1 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,443.4 | 550.0 | 2.62× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,795.0 | 1,065.0 | 2.62× faster |
| isclose | 128 × 128, strided float64, broadcast column | 76,397.2 | 29,093.0 | 2.63× faster |
| copysign | 3 elements | 470.8 | 179.3 | 2.63× faster |
| round.decimals | 3 elements | 2,734.7 | 1,040.5 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,487.5 | 565.6 | 2.63× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,294.0 | 491.5 | 2.63× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 35,024.7 | 13,293.5 | 2.63× faster |
| integer greater | 1,024 elements, int64 | 781.3 | 296.5 | 2.64× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 25,235.7 | 9,568.2 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.4 | 491.8 | 2.64× faster |
| operator.floordiv | 3 elements | 473.1 | 179.2 | 2.64× faster |
| Column-major output: add | 16 × 8, int64, transposed | 650.8 | 246.3 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,613.0 | 610.2 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,482.8 | 560.5 | 2.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,482.0 | 1,316.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,249.2 | 1,227.7 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,499.9 | 1,700.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,299.9 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,941.3 | 17,700.8 | 2.65× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,938.5 | 1,484.7 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.8 | 490.2 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 355,159.3 | 133,786.8 | 2.65× faster |
| Output reuse: radians | 8 × 3, float64 | 369.7 | 139.3 | 2.66× faster |
| allclose | 128 × 128, strided float64, broadcast column | 78,402.5 | 29,504.7 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,222.3 | 459.8 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,682.8 | 1,761.3 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,297.3 | 487.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,950.0 | 9,750.0 | 2.66× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,384.0 | 3,147.3 | 2.66× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 696.8 | 261.5 | 2.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,079.7 | 780.5 | 2.66× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 664.5 | 249.2 | 2.67× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 459.3 | 172.3 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,625.8 | 609.7 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,257.0 | 2,343.2 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,000.0 | 10,850.0 | 2.67× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,890.2 | 4,074.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,461.3 | 1,666.0 | 2.68× faster |
| concatenate | 3 elements | 772.5 | 288.0 | 2.68× faster |
| Arguments: searchsorted right | 512 elements | 1,100.0 | 410.0 | 2.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 583.0 | 217.3 | 2.68× faster |
| atleast 2d | 1,024 elements | 560.3 | 208.7 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: logical not | 8 × 3, float64 | 357.7 | 133.3 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,264.8 | 1,588.3 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,424.6 | 530.5 | 2.69× faster |
| operator.divmod | 3 elements | 1,113.1 | 414.4 | 2.69× faster |
| atleast 2d | 3 elements | 562.2 | 209.3 | 2.69× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,422.2 | 3,134.1 | 2.69× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 708.5 | 263.5 | 2.69× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 355,971.8 | 132,342.8 | 2.69× faster |
| transpose | 1 × 3 | 444.7 | 165.3 | 2.69× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 701,407.8 | 260,350.5 | 2.69× faster |
| maximum | 3 elements | 443.1 | 164.3 | 2.70× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 696,002.5 | 257,936.8 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 2,500.0 | 2.70× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,198.0 | 4,147.0 | 2.70× faster |
| Array method: flatten | 1,024 elements | 492.8 | 182.3 | 2.70× faster |
| atleast 1d | 1,024 elements | 291.2 | 107.8 | 2.70× faster |
| random.rand | 1,024 elements | 7,101.8 | 2,627.2 | 2.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,694.5 | 3,955.8 | 2.70× faster |
| logical or | 1,024 elements | 1,524.3 | 563.7 | 2.70× faster |
| result type | 1,024 elements | 215.1 | 79.5 | 2.71× faster |
| integer divmod | 3 elements, int64 | 1,078.4 | 398.4 | 2.71× faster |
| add | 1,024 elements | 771.1 | 284.9 | 2.71× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 33,098.0 | 12,225.8 | 2.71× faster |
| result type | 3 elements | 214.7 | 79.3 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.9 | 1,561.7 | 2.71× faster |
| fromiter | 3 elements | 708.5 | 261.5 | 2.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,036.7 | 751.6 | 2.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 608,773.0 | 224,592.8 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,462.5 | 539.5 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,164.5 | 1,166.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,900.0 | 7,699.9 | 2.71× faster |
| atleast 1d | 3 elements | 291.2 | 107.2 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 9,500.1 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,116.8 | 410.9 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.5 | 1,555.5 | 2.72× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,521.0 | 3,132.7 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,036.3 | 1,483.6 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 9,700.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,140.6 | 418.8 | 2.72× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,462.0 | 3,106.2 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.8 | 485.9 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,419.9 | 521.1 | 2.72× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 2,061.0 | 755.7 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,483.2 | 543.8 | 2.73× faster |
| transpose | 16 × 64 | 444.7 | 163.0 | 2.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 621.0 | 227.5 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 647.2 | 237.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,638.7 | 1,698.4 | 2.73× faster |
| minimum | 3 elements | 443.1 | 162.2 | 2.73× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 707,245.2 | 258,787.5 | 2.73× faster |
| sign | 3 elements | 394.4 | 144.1 | 2.74× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,756.7 | 3,194.8 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,146.9 | 418.4 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,269.5 | 1,557.4 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,984.4 | 1,816.8 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 935.0 | 340.5 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 691.4 | 251.6 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,642.2 | 1,688.3 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 496.2 | 180.5 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,631.8 | 1,317.3 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,010.9 | 1,817.2 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.1 | 505.9 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,600.0 | 4,200.0 | 2.76× faster |
| count nonzero | 3 elements | 308.8 | 111.5 | 2.77× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 173,532.2 | 62,644.5 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,953.1 | 1,786.7 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,517.2 | 1,268.0 | 2.77× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 447,143.8 | 161,173.0 | 2.77× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.5 | 415.6 | 2.78× faster |
| Output reuse: sign | 512 × 3, float64 | 1,433.8 | 516.2 | 2.78× faster |
| diagonal | 1 × 3 | 693.3 | 249.5 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,359.4 | 1,208.6 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,850.0 | 7,500.1 | 2.78× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 699,549.8 | 251,633.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 882.0 | 317.2 | 2.78× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 449,036.0 | 161,494.3 | 2.78× faster |
| squared distance | 1,024 elements | 1,886.8 | 678.4 | 2.78× faster |
| integer abs | 3 elements, int64 | 393.8 | 141.5 | 2.78× faster |
| Output reuse: remainder | 8 × 3, float64 | 996.5 | 357.5 | 2.79× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,656.8 | 594.2 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,425.0 | 510.9 | 2.79× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,665.0 | 3,823.8 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,039.1 | 1,448.0 | 2.79× faster |
| unravel index | 3 elements | 922.0 | 330.5 | 2.79× faster |
| shape | 1,024 elements | 249.0 | 89.3 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,120.7 | 401.6 | 2.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,572.0 | 921.5 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.1 | 436.7 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 889.0 | 318.2 | 2.79× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,217.7 | 4,015.5 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,448.4 | 1,591.0 | 2.80× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 667.5 | 238.5 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,174.6 | 419.1 | 2.80× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,792.9 | 3,136.4 | 2.80× faster |
| fmax | 3 elements | 470.5 | 167.2 | 2.81× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,785.8 | 3,120.8 | 2.82× faster |
| divide | 3 elements | 405.8 | 144.0 | 2.82× faster |
| shape | 3 elements | 249.5 | 88.5 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,010.9 | 1,777.3 | 2.82× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,183.0 | 5,027.7 | 2.82× faster |
| integer absolute | 3 elements, int64 | 384.2 | 136.1 | 2.82× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,891.1 | 3,148.7 | 2.82× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,181.0 | 1,126.2 | 2.82× faster |
| Array method: copy | 1,024 elements | 512.0 | 181.3 | 2.82× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,508.0 | 1,241.8 | 2.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,222.3 | 786.5 | 2.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 942.8 | 333.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,607.8 | 567.2 | 2.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,315.8 | 3,988.5 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,750.1 | 7,999.9 | 2.84× faster |
| fabs | 3 elements | 435.3 | 153.0 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,489.1 | 523.4 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 907.7 | 319.0 | 2.85× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,323.6 | 2,572.1 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,771.1 | 1,673.0 | 2.85× faster |
| Output reuse: sign | 8 × 3, float64 | 365.7 | 128.2 | 2.85× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,575.2 | 3,707.0 | 2.85× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 594,870.3 | 208,472.8 | 2.85× faster |
| isnan | 1,024 elements | 750.5 | 263.0 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,588.3 | 1,957.0 | 2.86× faster |
| isclose | 128 × 128, strided int64, broadcast column | 81,531.3 | 28,540.5 | 2.86× faster |
| Array protocol: contains | 1,024 int64 elements | 2,247.3 | 786.4 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,775.0 | 1,669.1 | 2.86× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,098.9 | 3,180.0 | 2.86× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,384.8 | 2,577.2 | 2.87× faster |
| interp.unordered | 1,024 elements | 38,143.2 | 13,302.8 | 2.87× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,909.0 | 2,060.0 | 2.87× faster |
| logical xor | 1,024 elements | 2,079.5 | 724.0 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 394.8 | 137.3 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,809.4 | 1,672.7 | 2.88× faster |
| reshape | 3 elements | 783.3 | 272.3 | 2.88× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,963.6 | 3,112.4 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 699.2 | 242.2 | 2.89× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 164,063.0 | 56,816.5 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,371.5 | 3,932.0 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 7,050.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,151.2 | 397.7 | 2.89× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 896.0 | 309.5 | 2.89× faster |
| fmin | 3 elements | 478.0 | 165.0 | 2.90× faster |
| diagonal | 32 × 32 | 733.3 | 253.0 | 2.90× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,204.5 | 415.2 | 2.90× faster |
| Output reuse: floor | 8 × 3, float64 | 358.2 | 123.5 | 2.90× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 173,499.0 | 59,753.0 | 2.90× faster |
| true divide | 3 elements | 407.2 | 140.2 | 2.90× faster |
| Output reuse: sqrt | 8 × 3, float64 | 386.0 | 132.7 | 2.91× faster |
| integer equal | 3 elements, int64 | 416.8 | 143.3 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,523.8 | 523.4 | 2.91× faster |
| sqrt | 3 elements | 379.2 | 130.2 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,932.4 | 1,349.6 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 398.7 | 136.7 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,061.7 | 1,734.8 | 2.92× faster |
| flip | 3 elements | 475.8 | 163.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,930.9 | 1,344.5 | 2.92× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,909.7 | 2,021.2 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.2 | 389.8 | 2.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 910.0 | 311.0 | 2.93× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.8 | 423.4 | 2.93× faster |
| flip | 1,024 elements | 475.3 | 162.3 | 2.93× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 28,241.0 | 9,639.0 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 726.2 | 247.7 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,452.3 | 495.3 | 2.93× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,416.1 | 483.0 | 2.93× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,804.2 | 1,296.2 | 2.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,002.5 | 3,745.2 | 2.94× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 168,538.8 | 57,368.5 | 2.94× faster |
| logical xor | 3 elements | 418.9 | 142.5 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,930.9 | 1,336.7 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,956.6 | 1,685.2 | 2.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 857.5 | 291.5 | 2.94× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 972.7 | 330.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,299.9 | 1,800.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,149.2 | 389.8 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,152.0 | 390.6 | 2.95× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,968.5 | 9,803.2 | 2.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,098.5 | 371.5 | 2.96× faster |
| integer not equal | 1,024 elements, int64 | 755.1 | 255.2 | 2.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 947.0 | 320.0 | 2.96× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,653.8 | 1,234.5 | 2.96× faster |
| array | 3 elements | 389.5 | 131.5 | 2.96× faster |
| integer operator.less | 1,024 elements, int64 | 828.0 | 279.5 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,375.4 | 464.1 | 2.96× faster |
| abs | 3 elements | 398.0 | 133.9 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.4 | 417.6 | 2.97× faster |
| integer equal | 1,024 elements, int64 | 732.0 | 245.9 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,489.8 | 500.0 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,407.0 | 1,814.5 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,425.8 | 478.1 | 2.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,021.2 | 342.2 | 2.98× faster |
| square | 1,024 elements | 824.2 | 275.5 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,035.5 | 1,682.8 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,118.0 | 373.4 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,150.8 | 384.0 | 3.00× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,785.0 | 1,262.7 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.8 | 414.8 | 3.00× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,503.7 | 3,168.2 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,661.8 | 2,553.2 | 3.00× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 43,323.5 | 14,432.2 | 3.00× faster |
| integer operator.greater equal | 1,024 elements, int64 | 846.9 | 282.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,105.5 | 368.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,558.6 | 518.7 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,057.8 | 684.8 | 3.01× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 9,360.7 | 3,113.4 | 3.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.4 | 443.0 | 3.01× faster |
| logical or | 3 elements | 420.6 | 139.8 | 3.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,155.5 | 716.2 | 3.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,442.2 | 478.9 | 3.01× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,561.3 | 518.4 | 3.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,098.5 | 1,360.2 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,579.7 | 1,851.6 | 3.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,132.0 | 1,702.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,523.4 | 505.1 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,483.2 | 491.4 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.2 | 375.8 | 3.02× faster |
| Output reuse: rint | 8 × 3, float64 | 348.5 | 115.3 | 3.02× faster |
| negative | 3 elements | 406.3 | 134.3 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,703.0 | 1,224.3 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,500.0 | 3,800.0 | 3.03× faster |
| positive | 3 elements | 393.1 | 129.8 | 3.03× faster |
| bincount | 3 elements | 462.3 | 152.5 | 3.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,385.5 | 457.0 | 3.03× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.1 | 369.5 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.7 | 375.0 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.8 | 381.6 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,160.9 | 381.6 | 3.04× faster |
| absolute | 3 elements | 405.5 | 133.2 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.7 | 371.1 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.6 | 378.1 | 3.05× faster |
| linspace: dtype=int64 | 512 samples | 7,705.0 | 2,530.0 | 3.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 904.2 | 296.5 | 3.05× faster |
| linspace: dtype=float64 | 512 samples | 6,130.0 | 2,010.0 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,487.9 | 487.5 | 3.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,484.4 | 485.9 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,499.9 | 1,800.0 | 3.06× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,787.8 | 585.0 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,437.9 | 470.3 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,173.0 | 383.6 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,471.1 | 480.9 | 3.06× faster |
| Output reuse: isnan | 8 × 3, float64 | 372.5 | 121.8 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,452.3 | 1,782.0 | 3.06× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,117.6 | 365.2 | 3.06× faster |
| integer minimum | 3 elements, int64 | 424.9 | 138.9 | 3.06× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.7 | 371.9 | 3.06× faster |
| integer positive | 3 elements, int64 | 394.4 | 128.8 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.5 | 376.6 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,458.6 | 1,781.6 | 3.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,115.2 | 364.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,798.0 | 1,239.1 | 3.07× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,080.9 | 678.1 | 3.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 354.8 | 115.5 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,992.6 | 1,950.0 | 3.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,475.8 | 479.7 | 3.08× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,551.5 | 2,128.0 | 3.08× faster |
| integer maximum | 3 elements, int64 | 430.7 | 139.7 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.8 | 1,554.7 | 3.09× faster |
| Arguments: bincount weights | 8 elements | 631.7 | 204.5 | 3.09× faster |
| Output reuse: invert | 8 × 3, int64 | 390.5 | 126.3 | 3.09× faster |
| integer operator.greater | 1,024 elements, int64 | 868.6 | 280.8 | 3.09× faster |
| Output reuse: ceil | 8 × 3, float64 | 360.5 | 116.3 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,107.4 | 357.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.6 | 371.1 | 3.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,150.0 | 370.0 | 3.11× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,714.7 | 6,654.8 | 3.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 880.6 | 282.8 | 3.11× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,322.5 | 2,028.8 | 3.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,257.0 | 403.1 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,362.9 | 1,077.0 | 3.12× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,117.0 | 357.5 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,514.1 | 484.4 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.4 | 370.7 | 3.13× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,034.0 | 330.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,162.9 | 1,648.0 | 3.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,127.0 | 3,550.5 | 3.13× faster |
| logical not | 3 elements | 392.7 | 125.3 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,670.7 | 532.8 | 3.14× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,106.8 | 1,309.5 | 3.14× faster |
| frombuffer.offset | 3 elements | 563.8 | 179.7 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.4 | 400.8 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,463.3 | 466.0 | 3.14× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 323,718.0 | 103,007.0 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.1 | 355.5 | 3.15× faster |
| Output reuse: abs | 8 × 3, float64 | 396.8 | 126.0 | 3.15× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,286.5 | 3,263.2 | 3.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 364.5 | 115.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 1,600.0 | 3.16× faster |
| where | 1,024 elements | 2,149.6 | 681.0 | 3.16× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,172.0 | 371.2 | 3.16× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 9,094.7 | 2,880.8 | 3.16× faster |
| nonzero | 3 elements | 617.5 | 195.5 | 3.16× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 326,733.8 | 103,437.0 | 3.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,244.8 | 1,976.0 | 3.16× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 324,551.3 | 102,605.0 | 3.16× faster |
| integer operator.invert | 3 elements, int64 | 410.5 | 129.7 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,134.4 | 357.8 | 3.17× faster |
| Output reuse: negative | 8 × 3, float64 | 396.5 | 125.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,450.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,972.7 | 1,566.8 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,416.4 | 446.1 | 3.18× faster |
| Output reuse: concatenate | 8 × 3, float64 | 997.5 | 314.0 | 3.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.9 | 360.9 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 570.5 | 179.2 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.5 | 352.3 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.9 | 352.3 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.6 | 396.9 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,136.3 | 355.9 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,240.6 | 388.3 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,508.6 | 471.9 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,340.6 | 1,044.5 | 3.20× faster |
| sort | 3 elements, non-monotonic | 1,023.5 | 320.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| integer operator.negative | 3 elements, int64 | 417.4 | 130.3 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,205.0 | 687.5 | 3.21× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 32,193.5 | 10,037.3 | 3.21× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 324,317.3 | 101,016.0 | 3.21× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,490.0 | 2,955.0 | 3.21× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,384.5 | 430.8 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,840.2 | 1,816.8 | 3.21× faster |
| arange | 3 elements | 432.8 | 134.5 | 3.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,675.0 | 8,280.0 | 3.22× faster |
| divmod | 1,024 elements | 14,235.0 | 4,416.5 | 3.22× faster |
| bitwise and | 3 elements | 423.2 | 131.2 | 3.23× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,159.0 | 359.2 | 3.23× faster |
| around.decimals | 1,024 elements | 4,054.2 | 1,256.0 | 3.23× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,798.3 | 1,796.0 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,714.5 | 1,769.1 | 3.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,490.0 | 1,390.0 | 3.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,261.8 | 2,552.7 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.8 | 391.4 | 3.24× faster |
| Output reuse: isinf | 8 × 3, float64 | 365.8 | 113.0 | 3.24× faster |
| not equal | 3 elements | 443.1 | 136.9 | 3.24× faster |
| concatenate | 1,024 elements | 1,965.8 | 607.0 | 3.24× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,128.5 | 3,127.5 | 3.24× faster |
| fliplr | 3 elements | 420.0 | 129.5 | 3.24× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,133.3 | 1,274.0 | 3.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,247.2 | 1,000.5 | 3.25× faster |
| squeeze | 1 × 3 | 391.2 | 120.5 | 3.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,855.0 | 8,270.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,570.3 | 1,099.2 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,125.8 | 346.1 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.4 | 387.1 | 3.25× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,547.7 | 1,090.5 | 3.25× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,698.0 | 1,134.2 | 3.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,260.0 | 8,345.0 | 3.27× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,476.7 | 452.0 | 3.27× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,697.8 | 1,131.8 | 3.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,135.9 | 347.7 | 3.27× faster |
| integer divmod | 1,024 elements, int64 | 9,043.1 | 2,765.6 | 3.27× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,380.0 | 2,562.5 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.1 | 393.0 | 3.28× faster |
| random.uniform | 1,024 elements | 9,248.8 | 2,823.5 | 3.28× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 759.2 | 231.7 | 3.28× faster |
| integer power | 3 elements, int64 | 404.5 | 123.4 | 3.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,089.8 | 332.5 | 3.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,727.8 | 1,136.7 | 3.28× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,150.0 | 960.0 | 3.28× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 12,582.3 | 3,834.5 | 3.28× faster |
| bool | scalar 1,024 | 265.0 | 80.8 | 3.28× faster |
| bitwise or | 3 elements | 420.6 | 128.1 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,128.9 | 343.7 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: positive | 8 × 3, float64 | 391.3 | 119.0 | 3.29× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 354,220.8 | 107,690.8 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,423.8 | 1,039.8 | 3.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,033.2 | 617.2 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,423.0 | 1,342.6 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,299.6 | 1,305.1 | 3.29× faster |
| fliplr | 1,024 elements | 422.7 | 128.3 | 3.30× faster |
| column stack | 3 elements | 2,165.2 | 656.5 | 3.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,580.0 | 1,995.0 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,277.3 | 386.7 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.6 | 348.0 | 3.30× faster |
| operator.divmod | 1,024 elements | 9,006.6 | 2,726.5 | 3.30× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,453.0 | 6,486.2 | 3.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,026.2 | 612.5 | 3.31× faster |
| round.decimals | 1,024 elements | 4,104.0 | 1,239.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,296.9 | 391.4 | 3.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,055.0 | 620.0 | 3.31× faster |
| bitwise xor | 3 elements | 423.4 | 127.7 | 3.32× faster |
| integer greater equal | 3 elements, int64 | 419.1 | 126.3 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,573.8 | 474.2 | 3.32× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,733.3 | 521.8 | 3.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,233.2 | 371.1 | 3.32× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 74,836.5 | 22,509.0 | 3.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.9 | 385.2 | 3.33× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,215.5 | 365.5 | 3.33× faster |
| integer multiply | 3 elements, int64 | 418.7 | 125.9 | 3.33× faster |
| bool | scalar 3 | 263.0 | 79.0 | 3.33× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 355,164.0 | 106,678.3 | 3.33× faster |
| less equal | 3 elements | 431.8 | 129.7 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,886.3 | 566.4 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,132.4 | 339.8 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,384.4 | 1,315.6 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| linspace: dtype=bool | 512 samples | 7,300.0 | 2,190.0 | 3.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,772.7 | 1,731.8 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 353.5 | 106.0 | 3.33× faster |
| greater | 3 elements | 431.2 | 129.1 | 3.34× faster |
| less | 3 elements | 429.0 | 128.4 | 3.34× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,366.0 | 408.6 | 3.34× faster |
| integer add | 3 elements, int64 | 416.2 | 124.4 | 3.35× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,031.5 | 1,802.8 | 3.35× faster |
| integer less equal | 3 elements, int64 | 421.2 | 125.9 | 3.35× faster |
| equal | 3 elements | 433.3 | 129.4 | 3.35× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,196.5 | 2,746.0 | 3.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,520.0 | 1,050.0 | 3.35× faster |
| diag | 3 elements | 1,159.3 | 345.7 | 3.35× faster |
| integer multiply | 1,024 elements, int64 | 1,069.2 | 318.8 | 3.35× faster |
| integer greater | 3 elements, int64 | 417.2 | 124.4 | 3.35× faster |
| greater equal | 3 elements | 431.6 | 128.7 | 3.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,109.0 | 3,012.7 | 3.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,052.0 | 611.3 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| integer not equal | 3 elements, int64 | 418.4 | 124.4 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,533.6 | 455.5 | 3.37× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,512.5 | 2,825.0 | 3.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,048.0 | 608.2 | 3.37× faster |
| integer subtract | 3 elements, int64 | 419.6 | 124.5 | 3.37× faster |
| integer pow | 3 elements, int64 | 417.3 | 123.8 | 3.37× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,015.8 | 2,374.0 | 3.38× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,982.8 | 1,179.0 | 3.38× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,227.0 | 2,434.2 | 3.38× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,338.3 | 395.8 | 3.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.7 | 380.5 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,635.2 | 482.8 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,517.6 | 447.7 | 3.39× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,160.2 | 2,699.8 | 3.39× faster |
| linspace: retstep=True | 512 samples | 5,705.0 | 1,680.0 | 3.40× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 767.5 | 226.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,177.0 | 346.1 | 3.40× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,111.4 | 6,498.6 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 382.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,523.4 | 447.7 | 3.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 510.9 | 150.0 | 3.41× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 11,797.2 | 3,463.2 | 3.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.4 | 371.9 | 3.41× faster |
| integer subtract | 1,024 elements, int64 | 1,073.4 | 314.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,428.5 | 1,004.3 | 3.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,200.0 | 3.42× faster |
| vecdot | 1,024 elements | 906.2 | 264.8 | 3.42× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,814.5 | 4,901.7 | 3.43× faster |
| count nonzero | 1,024 elements | 1,007.0 | 293.0 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,194.5 | 2,675.0 | 3.44× faster |
| argmin | 1,024 elements | 1,383.0 | 402.2 | 3.44× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 11,810.2 | 3,432.7 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 959.1 | 278.6 | 3.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 521.9 | 151.6 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,876.2 | 1,124.6 | 3.45× faster |
| left shift | 3 elements | 420.3 | 121.8 | 3.45× faster |
| invert | 1,024 elements | 1,011.3 | 292.9 | 3.45× faster |
| nanmin | 1,024 elements, finite/NaN | 3,514.7 | 1,017.5 | 3.45× faster |
| integer less | 3 elements, int64 | 431.6 | 124.8 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,681.2 | 1,641.8 | 3.46× faster |
| fmin.different | 3 elements | 437.0 | 126.2 | 3.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 525.0 | 151.6 | 3.46× faster |
| right shift | 3 elements | 418.1 | 120.7 | 3.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,780.7 | 2,245.3 | 3.47× faster |
| squared length | 128 values, stepped bool | 339.0 | 97.7 | 3.47× faster |
| bitwise not | 1,024 elements | 1,005.8 | 289.6 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.1 | 1,900.0 | 3.47× faster |
| integer floor divide | 1,024 elements, int64 | 7,949.6 | 2,287.3 | 3.48× faster |
| isneginf | 1,024 elements | 2,435.2 | 700.0 | 3.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,473.7 | 423.3 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,450.0 | 1,850.0 | 3.49× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,157.3 | 3,482.3 | 3.49× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,467.3 | 2,710.2 | 3.49× faster |
| integer operator.not equal | 1,024 elements, int64 | 815.7 | 233.3 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,899.9 | 1,400.0 | 3.50× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,466.3 | 2,990.1 | 3.50× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 43,653.0 | 12,466.0 | 3.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 479,114.7 | 136,791.5 | 3.50× faster |
| bitwise invert | 1,024 elements | 1,041.5 | 297.3 | 3.50× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,055.2 | 1,441.8 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,534.4 | 437.5 | 3.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,460.5 | 416.4 | 3.51× faster |
| diag | 32 elements | 1,597.0 | 454.5 | 3.51× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,366.7 | 2,380.5 | 3.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,585.9 | 1,302.3 | 3.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 657.8 | 186.7 | 3.52× faster |
| Output reuse: fmin | 8 × 3, float64 | 644.5 | 182.7 | 3.53× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,272.7 | 3,479.7 | 3.53× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,378.8 | 2,654.5 | 3.53× faster |
| 3D vector unary plus | pre-existing rows | 409.0 | 115.7 | 3.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,110.0 | 880.0 | 3.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,514.1 | 428.1 | 3.54× faster |
| nanmax | 1,024 elements, finite/NaN | 3,395.7 | 959.8 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,599.9 | 1,300.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| eye | 32 × 32 | 1,656.3 | 468.0 | 3.54× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,466.5 | 2,674.2 | 3.54× faster |
| integer operator.positive | 3 elements, int64 | 411.4 | 116.1 | 3.54× faster |
| 2D vector unary plus | pre-existing rows | 406.6 | 114.7 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 164,310.5 | 46,228.5 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,600.0 | 3.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,477.2 | 2,663.0 | 3.56× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,041.5 | 2,259.3 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,194.9 | 1,739.1 | 3.56× faster |
| integer operator.absolute | 3 elements, int64 | 419.8 | 117.8 | 3.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 1,500.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 1,500.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,692.6 | 1,035.2 | 3.57× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 166,016.8 | 46,497.7 | 3.57× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 610,126.5 | 170,877.7 | 3.57× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 925.8 | 259.2 | 3.57× faster |
| integer operator.equal | 1,024 elements, int64 | 821.7 | 230.1 | 3.57× faster |
| operator.floordiv | 1,024 elements | 7,866.5 | 2,202.2 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 969.5 | 271.2 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.1 | 1,900.0 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,040.0 | 1,687.5 | 3.58× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,177.0 | 328.5 | 3.58× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,638.0 | 456.7 | 3.59× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 164,712.7 | 45,926.2 | 3.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.4 | 348.4 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.1 | 3,900.0 | 3.59× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 608,342.8 | 169,402.0 | 3.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 348.0 | 3.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 392.5 | 109.2 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,053.7 | 293.2 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,500.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,147.7 | 318.7 | 3.60× faster |
| bincount | 1,024 elements | 1,519.7 | 422.0 | 3.60× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 18,685.4 | 5,183.8 | 3.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,278.8 | 354.5 | 3.61× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 495,041.5 | 137,227.3 | 3.61× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,840.0 | 510.0 | 3.61× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,980.0 | 1,657.0 | 3.61× faster |
| sign | 1,024 elements | 1,517.3 | 420.4 | 3.61× faster |
| ptp | 1,024 elements | 3,069.5 | 850.3 | 3.61× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,626.2 | 7,371.5 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 991.5 | 274.4 | 3.61× faster |
| cumsum | 1,024 elements | 4,164.2 | 1,152.0 | 3.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,308.0 | 8,659.7 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,900.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 3,900.0 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,589.5 | 1,821.9 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 972.5 | 268.8 | 3.62× faster |
| Array method: prod | 1,024 elements | 1,943.0 | 536.8 | 3.62× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 4,873.8 | 1,344.2 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 987.2 | 272.3 | 3.63× faster |
| diff | 3 elements | 1,965.5 | 542.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,500.0 | 3.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 165,732.8 | 45,610.5 | 3.63× faster |
| Array method: sum | 1,024 elements | 913.2 | 251.3 | 3.63× faster |
| Array method: prod | 3 elements | 769.3 | 211.5 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,852.7 | 1,332.8 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| mod | 3 elements | 457.2 | 125.4 | 3.65× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,921.2 | 2,171.7 | 3.65× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 558.6 | 153.1 | 3.65× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.0 | 348.8 | 3.65× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,110.0 | 3,590.0 | 3.65× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 57,953.3 | 15,854.5 | 3.66× faster |
| Column-major output: square | 128 × 256, float64, transposed | 11,495.8 | 3,144.7 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,665.6 | 1,274.2 | 3.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,986.0 | 5,457.0 | 3.66× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,537.7 | 2,603.3 | 3.66× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,446.0 | 394.5 | 3.67× faster |
| count nonzero | 128 values, packed bool | 263.5 | 71.7 | 3.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.9 | 343.7 | 3.67× faster |
| ix | 1,024 elements | 2,227.1 | 606.1 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,400.0 | 3.68× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,960.8 | 41,586.3 | 3.68× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 557.8 | 151.6 | 3.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,876.5 | 2,411.5 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.1 | 1,900.0 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,081.5 | 293.5 | 3.68× faster |
| distance | 1,024 elements | 2,675.8 | 725.9 | 3.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 475,966.8 | 129,032.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,699.9 | 1,000.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,031.5 | 278.8 | 3.70× faster |
| Array method: max | 3 elements | 675.3 | 182.4 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,240.8 | 1,415.5 | 3.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 440.0 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,934.4 | 1,331.6 | 3.71× faster |
| 3D vector negation | pre-existing rows | 420.5 | 113.5 | 3.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,569.9 | 423.4 | 3.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,119.8 | 301.9 | 3.71× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,020.4 | 274.9 | 3.71× faster |
| 2D vector negation | pre-existing rows | 421.2 | 113.3 | 3.72× faster |
| remainder | 3 elements | 467.1 | 125.6 | 3.72× faster |
| bitwise xor | 1,024 elements | 1,050.6 | 282.3 | 3.72× faster |
| ix | 3 elements | 2,163.3 | 581.1 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,011.0 | 271.3 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 954.1 | 255.8 | 3.73× faster |
| Array protocol: iter | 1,024 int64 elements | 31,557.0 | 8,450.8 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,011.8 | 270.9 | 3.73× faster |
| integer add | 1,024 elements, int64 | 1,137.3 | 303.8 | 3.74× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 168,246.5 | 44,939.5 | 3.74× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,947.3 | 2,121.0 | 3.75× faster |
| amax | 1,024 elements | 1,563.5 | 417.1 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,539.8 | 410.2 | 3.75× faster |
| Output reuse: invert | 512 × 3, int64 | 1,229.8 | 327.5 | 3.75× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,145.0 | 570.0 | 3.76× faster |
| bitwise and | 1,024 elements | 1,059.4 | 281.4 | 3.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,115.0 | 2,151.3 | 3.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,157.4 | 306.6 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 958.5 | 253.7 | 3.78× faster |
| intp | scalar 3 | 299.5 | 79.2 | 3.78× faster |
| broadcast arrays | 1,024 elements | 1,356.0 | 358.7 | 3.78× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,315.5 | 2,198.0 | 3.78× faster |
| array equal | 1,024 elements | 2,157.0 | 570.0 | 3.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 562,220.0 | 148,547.7 | 3.78× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,380.8 | 2,478.2 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| broadcast arrays | 3 elements | 1,334.5 | 352.5 | 3.79× faster |
| linspace: endpoint=False | 512 samples | 4,960.0 | 1,310.0 | 3.79× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,339.5 | 353.8 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 987.4 | 260.5 | 3.79× faster |
| Output reuse: sum | 512 × 3, float64 | 7,378.8 | 1,943.2 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: add | 8 × 3, float64 | 627.5 | 165.0 | 3.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,940.2 | 510.2 | 3.80× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 412,175.7 | 108,367.5 | 3.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 560,023.8 | 147,150.5 | 3.81× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,854.7 | 2,060.0 | 3.81× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,333.7 | 349.8 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,300.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 980.0 | 256.4 | 3.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,255.1 | 1,113.3 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,499.9 | 1,700.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,499.9 | 1,700.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| array equiv | 1,024 elements | 2,736.0 | 715.2 | 3.83× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,678.0 | 39,907.5 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,650.0 | 3,300.0 | 3.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,120.3 | 292.2 | 3.83× faster |
| int64 | scalar 1,024 | 299.2 | 78.0 | 3.84× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,429.5 | 2,194.5 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,004.1 | 261.2 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,305.0 | 1,900.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 3,900.0 | 3.85× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,385.8 | 2,699.1 | 3.85× faster |
| Output reuse: divide | 8 × 3, float64 | 604.2 | 157.0 | 3.85× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,205.2 | 312.7 | 3.85× faster |
| Array method: min | 3 elements | 695.2 | 180.1 | 3.86× faster |
| rollaxis | 16 × 64 | 744.2 | 192.8 | 3.86× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,371.0 | 355.0 | 3.86× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,151.0 | 1,849.0 | 3.87× faster |
| clip | 1,024 elements | 2,751.3 | 711.0 | 3.87× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,836.5 | 1,508.3 | 3.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,245.5 | 321.8 | 3.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,612.0 | 119,460.8 | 3.87× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,096.2 | 6,986.3 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,599.9 | 1,700.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,290.6 | 1,104.3 | 3.89× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 582.8 | 150.0 | 3.89× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,503.5 | 901.5 | 3.89× faster |
| intp | scalar 1,024 | 301.2 | 77.5 | 3.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 900.0 | 3.89× faster |
| isclose | 1,024 elements | 20,039.8 | 5,151.0 | 3.89× faster |
| array equiv | 3 elements | 2,067.5 | 530.2 | 3.90× faster |
| random.rand | 3 elements | 711.0 | 182.2 | 3.90× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,544.3 | 2,446.0 | 3.90× faster |
| rollaxis | 1 × 3 | 762.0 | 195.2 | 3.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 530.0 | 3.91× faster |
| amin | 1,024 elements | 1,561.2 | 399.6 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,400.0 | 3.91× faster |
| diff | 1,024 elements | 2,900.7 | 741.3 | 3.91× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,303.5 | 333.0 | 3.91× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 552,778.8 | 140,982.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 3,900.0 | 3.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,435.9 | 875.8 | 3.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 464,993.2 | 118,494.0 | 3.92× faster |
| integer operator.invert | 1,024 elements, int64 | 1,057.7 | 269.5 | 3.92× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,879.8 | 2,007.2 | 3.93× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,462.8 | 882.0 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,493.4 | 889.5 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,800.0 | 3,000.0 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,837.0 | 1,483.0 | 3.94× faster |
| arange | 1,024 elements | 798.5 | 202.9 | 3.94× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 388,238.5 | 98,503.8 | 3.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,141.3 | 2,064.3 | 3.94× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 472,362.3 | 119,748.2 | 3.94× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,981.4 | 6,584.5 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,168.8 | 296.1 | 3.95× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 62,001.3 | 15,706.2 | 3.95× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,930.5 | 2,008.7 | 3.95× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 549.3 | 139.0 | 3.95× faster |
| Output reuse: subtract | 8 × 3, float64 | 589.3 | 149.0 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,143.4 | 289.1 | 3.96× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 495,635.8 | 125,277.8 | 3.96× faster |
| copy | 3 elements | 580.8 | 146.8 | 3.96× faster |
| flatnonzero | 3 elements | 1,138.5 | 287.5 | 3.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 870.7 | 3.96× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,648.8 | 920.7 | 3.96× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,406.0 | 858.0 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,553.5 | 642.2 | 3.98× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,564.2 | 393.3 | 3.98× faster |
| vstack | 1,024 elements | 3,138.0 | 788.5 | 3.98× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 436,258.5 | 109,543.3 | 3.98× faster |
| Arguments: searchsorted right | 8 elements | 1,090.3 | 273.5 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,041.4 | 261.1 | 3.99× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,983.8 | 1,499.3 | 3.99× faster |
| array equal | 3 elements | 1,573.3 | 393.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,535.9 | 884.4 | 4.00× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,523.7 | 2,381.5 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 2,500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 2,500.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 2,450.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,457.0 | 864.1 | 4.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,044.3 | 2,009.7 | 4.00× faster |
| vstack | 3 elements | 2,307.0 | 575.5 | 4.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 80,878.8 | 20,155.5 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,850.0 | 3,700.0 | 4.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,685.5 | 419.5 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,294.5 | 1,065.6 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,397.7 | 1,089.8 | 4.04× faster |
| bitwise or | 1,024 elements | 1,135.4 | 281.1 | 4.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 628.5 | 155.5 | 4.04× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,868.8 | 14,538.5 | 4.05× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,169.2 | 1,768.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,799.9 | 4.06× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,805.0 | 1,675.5 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,380.5 | 585.9 | 4.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,196.6 | 294.4 | 4.06× faster |
| positive | 1,024 elements | 815.7 | 200.5 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,227.5 | 2,021.7 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,882.8 | 5,376.6 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 2,800.0 | 4.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,900.0 | 3,899.9 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.1 | 2,500.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| eye | 2 × 2 | 1,448.7 | 354.5 | 4.09× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,950.0 | 3,900.0 | 4.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,738.7 | 425.0 | 4.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,865.6 | 455.9 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,729.7 | 1,400.0 | 4.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,787.0 | 1,902.5 | 4.09× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,682.8 | 3,091.0 | 4.10× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 58,776.5 | 14,308.3 | 4.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 567,211.2 | 137,989.0 | 4.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,708.6 | 415.6 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,399.9 | 1,800.0 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,347.3 | 327.5 | 4.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,751.6 | 425.8 | 4.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,218.2 | 295.5 | 4.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 469,362.0 | 113,848.2 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,832.4 | 5,293.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,950.0 | 1,200.0 | 4.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,909.8 | 947.7 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.2 | 335.5 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,571.1 | 5,214.5 | 4.14× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,951.8 | 1,438.5 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 338.3 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,056.6 | 5,329.3 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Array method: all | 1,024 elements | 2,526.0 | 608.5 | 4.15× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 391,464.5 | 94,262.0 | 4.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,950.5 | 1,429.5 | 4.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 430.0 | 4.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.0 | 3,600.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.1 | 1,800.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,362.9 | 327.0 | 4.17× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,499.7 | 839.5 | 4.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,704.3 | 408.6 | 4.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,930.7 | 1,900.0 | 4.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,727.3 | 413.7 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,200.0 | 3,400.0 | 4.18× faster |
| integer operator.add | 3 elements, int64 | 458.6 | 109.8 | 4.18× faster |
| int64 | scalar 3 | 324.0 | 77.5 | 4.18× faster |
| 2D vector addition | existing row, tuple as right operand | 770.9 | 184.4 | 4.18× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,706.6 | 407.8 | 4.18× faster |
| integer operator.add | 1,024 elements, int64 | 1,200.2 | 286.8 | 4.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,340.0 | 320.0 | 4.19× faster |
| integer operator.greater | 3 elements, int64 | 465.7 | 111.2 | 4.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,734.0 | 1,130.5 | 4.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 624.0 | 149.0 | 4.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,046.6 | 249.5 | 4.19× faster |
| integer operator.less equal | 3 elements, int64 | 468.9 | 111.8 | 4.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 665.0 | 158.5 | 4.20× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,190.5 | 283.7 | 4.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,627.3 | 1,102.7 | 4.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,015.5 | 1,433.0 | 4.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,841.4 | 1,153.1 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,833.2 | 5,199.2 | 4.20× faster |
| operator.right shift | 3 elements | 454.3 | 108.2 | 4.20× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 84,825.8 | 20,167.0 | 4.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 468.4 | 111.3 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 449,254.0 | 106,713.0 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 335.9 | 79.7 | 4.22× faster |
| allclose | 1,024 elements | 22,342.8 | 5,298.7 | 4.22× faster |
| integer operator.less | 3 elements, int64 | 467.7 | 110.9 | 4.22× faster |
| Output reuse: not equal | 8 × 3, float64 | 617.8 | 146.2 | 4.22× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,008.6 | 5,207.4 | 4.23× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 449,300.0 | 106,307.7 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 317.2 | 75.0 | 4.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,296.5 | 306.5 | 4.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,339.1 | 316.4 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,850.0 | 2,800.0 | 4.23× faster |
| integer operator.not equal | 3 elements, int64 | 469.4 | 110.9 | 4.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 466.7 | 110.2 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,199.9 | 1,700.0 | 4.24× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 337.5 | 79.7 | 4.24× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,488.5 | 2,238.0 | 4.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,746.5 | 411.7 | 4.24× faster |
| Output reuse: greater | 8 × 3, float64 | 600.2 | 141.5 | 4.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,700.0 | 3,700.0 | 4.24× faster |
| divmod | 3 elements | 1,148.7 | 270.6 | 4.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 3,600.0 | 4.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 3,599.9 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,099.9 | 1,200.0 | 4.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,751.6 | 411.7 | 4.25× faster |
| cross | 1,024 × 3 | 25,973.0 | 6,103.3 | 4.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 917.4 | 215.5 | 4.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 641.2 | 150.5 | 4.26× faster |
| isposinf | 1,024 elements | 3,178.0 | 745.8 | 4.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,657.8 | 1,327.3 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,179.5 | 744.5 | 4.27× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,838.0 | 430.3 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,335.9 | 312.5 | 4.27× faster |
| Output reuse: positive | 512 × 3, float64 | 955.5 | 223.5 | 4.28× faster |
| integer operator.multiply | 3 elements, int64 | 463.3 | 108.3 | 4.28× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,969.8 | 1,395.7 | 4.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,600.0 | 4.28× faster |
| operator.xor | 3 elements | 458.8 | 107.1 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.2 | 312.9 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 328.1 | 76.6 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: take clip | 8 × 3, float64 | 1,181.2 | 275.5 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,585.0 | 602.7 | 4.29× faster |
| copy | 1,024 elements | 925.5 | 215.8 | 4.29× faster |
| operator.left shift | 3 elements | 455.7 | 106.2 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 768.1 | 179.0 | 4.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 573,068.5 | 133,457.8 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,503.1 | 350.0 | 4.29× faster |
| Array method: any | 3 elements | 1,523.0 | 354.2 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,360.5 | 316.4 | 4.30× faster |
| integer operator.equal | 3 elements, int64 | 477.0 | 110.8 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,673.8 | 1,083.2 | 4.31× faster |
| integer divide | 3 elements, int64 | 986.3 | 228.5 | 4.32× faster |
| Array protocol: iter | 3 int64 elements | 625.4 | 144.8 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,360.9 | 314.8 | 4.32× faster |
| integer true divide | 3 elements, int64 | 990.1 | 228.9 | 4.33× faster |
| integer operator.greater equal | 3 elements, int64 | 475.4 | 109.9 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 263.3 | 4.33× faster |
| 3D vector addition | existing row, tuple as right operand | 800.5 | 184.9 | 4.33× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,500.0 | 1,270.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| integer operator.subtract | 3 elements, int64 | 469.7 | 108.4 | 4.33× faster |
| trace | 32 × 32 | 1,323.0 | 305.2 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,447.7 | 334.0 | 4.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 574,372.5 | 132,476.0 | 4.34× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 149.5 | 4.35× faster |
| Output reuse: less | 8 × 3, float64 | 623.0 | 143.3 | 4.35× faster |
| integer positive | 1,024 elements, int64 | 889.5 | 204.5 | 4.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 3,700.0 | 4.35× faster |
| copysign | 1,024 elements | 2,667.5 | 612.8 | 4.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,751.2 | 401.6 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,533.2 | 351.6 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,759.5 | 1,777.5 | 4.37× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 1,656.0 | 379.2 | 4.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,550.0 | 1,500.0 | 4.37× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 334.4 | 76.6 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,372.7 | 314.1 | 4.37× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 448,215.7 | 102,512.3 | 4.37× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,498.3 | 342.5 | 4.37× faster |
| clip | 16 × 16, int64, broadcast array bounds | 4,022.8 | 919.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 3,400.0 | 4.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,738.3 | 394.9 | 4.40× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 942.3 | 214.0 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 766.4 | 174.0 | 4.40× faster |
| 2D vector addition | existing row, tuple as left operand | 763.6 | 173.3 | 4.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,550.0 | 3,300.0 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,551.6 | 351.6 | 4.41× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,112.5 | 1,385.0 | 4.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 629.0 | 142.5 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 338.3 | 76.6 | 4.42× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,313.2 | 297.0 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 768.3 | 173.7 | 4.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,158.6 | 261.7 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 448,636.0 | 101,281.7 | 4.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,887.5 | 425.8 | 4.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,814.7 | 1,761.5 | 4.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.1 | 1,600.0 | 4.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,760.2 | 396.5 | 4.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,773.4 | 399.2 | 4.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 2,700.0 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,394.9 | 313.7 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D vector subtraction | existing row, tuple as right operand | 822.7 | 184.7 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as right operand | 838.6 | 188.0 | 4.46× faster |
| interp.unordered | 3 elements | 1,062.0 | 238.0 | 4.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,739.8 | 389.8 | 4.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,856.0 | 1,535.5 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.8 | 305.5 | 4.47× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 475,766.0 | 106,288.0 | 4.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,138.5 | 1,370.0 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 799.8 | 178.2 | 4.49× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 809.5 | 180.4 | 4.49× faster |
| Output reuse: greater equal | 8 × 3, float64 | 630.0 | 140.3 | 4.49× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 335,174.0 | 74,548.8 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,389.8 | 4,753.9 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,000.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,413.5 | 314.0 | 4.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,755.5 | 389.8 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 765.0 | 169.9 | 4.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 798.2 | 177.2 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,283.2 | 950.0 | 4.51× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 460,376.7 | 101,987.5 | 4.51× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,784.3 | 74,475.0 | 4.52× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,739.1 | 384.0 | 4.53× faster |
| identity | 2 × 2 | 1,830.7 | 404.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,049.0 | 74,765.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,627.3 | 4,768.0 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,254.7 | 1,378.1 | 4.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,815.0 | 840.0 | 4.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,753.5 | 385.9 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,025.8 | 665.6 | 4.55× faster |
| identity | 32 × 32 | 2,324.2 | 511.2 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,762.5 | 827.0 | 4.55× faster |
| full like | 3 elements | 1,187.0 | 260.7 | 4.55× faster |
| 3D vector addition | existing row, tuple as left operand | 807.4 | 177.3 | 4.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,164.1 | 255.5 | 4.56× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 485,920.0 | 106,426.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,499.9 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| interp | 3 elements | 1,098.5 | 240.3 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,682.8 | 368.0 | 4.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,740.2 | 380.5 | 4.57× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,038.7 | 445.5 | 4.58× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,425.7 | 1,841.0 | 4.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,875.5 | 1,720.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,393.0 | 303.5 | 4.59× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,638.8 | 2,316.5 | 4.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,600.0 | 4,700.0 | 4.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,355.0 | 730.0 | 4.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,514.3 | 328.7 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,900.0 | 5,400.0 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,599.9 | 4,900.0 | 4.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,741.0 | 377.3 | 4.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,650.0 | 4,900.0 | 4.62× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 814.3 | 176.0 | 4.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 510.0 | 4.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.0 | 3,399.9 | 4.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.8 | 244.5 | 4.63× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,623.2 | 73,722.2 | 4.63× faster |
| 3D vector subtraction | existing row, tuple as left operand | 831.2 | 179.3 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,799.9 | 4,700.0 | 4.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,228.9 | 264.9 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| operator.xor | 1,024 elements | 1,196.5 | 257.6 | 4.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.7 | 244.5 | 4.65× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,466.5 | 530.0 | 4.65× faster |
| determinant | 32 × 32 | 10,754.0 | 2,309.3 | 4.66× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,385.0 | 12,536.8 | 4.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,895.8 | 97,868.0 | 4.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,589.8 | 341.3 | 4.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,384.0 | 296.9 | 4.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,227.6 | 263.2 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,049.9 | 4.67× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,903.5 | 1,693.5 | 4.67× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,155.0 | 890.0 | 4.67× faster |
| rad2deg | 1,024 elements | 2,028.3 | 434.2 | 4.67× faster |
| trace | 1 × 3 | 1,317.8 | 282.0 | 4.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,650.0 | 995.0 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,532.8 | 1,397.7 | 4.67× faster |
| degrees | 1,024 elements | 2,000.1 | 427.8 | 4.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 249.6 | 4.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 458,865.7 | 98,058.8 | 4.68× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,763.3 | 376.6 | 4.68× faster |
| unique: return index | 512 elements | 15,360.0 | 3,280.0 | 4.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,541.8 | 1,396.1 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.1 | 4,800.0 | 4.69× faster |
| matmul | 3 elements | 877.0 | 186.9 | 4.69× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,358.0 | 1,780.2 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,460.2 | 523.4 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,799.9 | 4,850.0 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.0 | 4,700.0 | 4.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,099.9 | 4,900.0 | 4.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 458,382.2 | 97,206.5 | 4.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,500.0 | 530.0 | 4.72× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,319.7 | 700.7 | 4.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,637.2 | 345.5 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,750.0 | 4,800.0 | 4.74× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,747.7 | 1,633.2 | 4.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 4,950.0 | 4.75× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,947.3 | 1,673.7 | 4.75× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 828.9 | 174.2 | 4.76× faster |
| linalg.det | 32 × 32 | 11,050.0 | 2,317.0 | 4.77× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,950.0 | 4.77× faster |
| prod | 1,024 elements | 2,574.2 | 539.3 | 4.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,899.8 | 1,863.5 | 4.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,895.2 | 1,652.5 | 4.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,081.5 | 1,900.0 | 4.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,825.2 | 590.5 | 4.78× faster |
| Output reuse: round | 512 × 3, float64 | 1,680.7 | 351.3 | 4.79× faster |
| vecdot | 3 elements | 787.5 | 164.5 | 4.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,140.0 | 1,700.0 | 4.79× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,965.7 | 1,663.3 | 4.79× faster |
| stack | 1,024 elements | 3,153.5 | 658.4 | 4.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,999.9 | 4,800.0 | 4.79× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 486,900.3 | 101,529.8 | 4.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,605.0 | 750.0 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,500.0 | 5,299.9 | 4.81× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,349.5 | 695.5 | 4.82× faster |
| nonzero | 1,024 elements | 4,493.2 | 931.3 | 4.82× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,615.0 | 955.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,057.0 | 4,560.5 | 4.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,190.6 | 866.4 | 4.84× faster |
| full | 3 elements | 862.0 | 178.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,477.6 | 5,459.6 | 4.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,000.0 | 4.85× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,952.3 | 4,524.6 | 4.85× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,758.4 | 5,101.3 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| moveaxis | 1 × 3 | 2,415.0 | 496.5 | 4.86× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 150,921.2 | 30,982.0 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 910.1 | 186.6 | 4.88× faster |
| all | 1,024 elements | 3,306.7 | 676.5 | 4.89× faster |
| full like | 1,024 elements | 1,533.0 | 313.5 | 4.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,912.1 | 391.0 | 4.89× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,151.3 | 1,666.5 | 4.89× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 150,757.7 | 30,811.7 | 4.89× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 68,237.0 | 13,939.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,804.3 | 572.7 | 4.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,793.0 | 364.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.7 | 234.4 | 4.93× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,658.8 | 1,553.2 | 4.93× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,848.0 | 1,793.5 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,600.0 | 4.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,485.5 | 503.0 | 4.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,695.0 | 950.0 | 4.94× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 151,177.8 | 30,580.0 | 4.94× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 550.0 | 4.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,457.2 | 1,912.3 | 4.95× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,775.0 | 358.6 | 4.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,799.9 | 4,600.0 | 4.96× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,200.0 | 1,250.0 | 4.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.4 | 235.2 | 4.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,850.0 | 4,400.0 | 4.97× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 150,627.0 | 30,313.3 | 4.97× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,738.3 | 550.0 | 4.98× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 17,500.9 | 3,514.8 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,749.2 | 1,151.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,999.9 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,499.9 | 4,300.0 | 5.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,546.1 | 1,107.0 | 5.01× faster |
| moveaxis | 16 × 64 | 2,483.5 | 495.2 | 5.01× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,630.3 | 1,720.8 | 5.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,764.8 | 350.0 | 5.04× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,804.3 | 357.8 | 5.04× faster |
| flatnonzero | 1,024 elements | 4,967.5 | 984.2 | 5.05× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 90,773.5 | 17,913.8 | 5.07× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 76,486.5 | 15,088.5 | 5.07× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 69,091.0 | 13,625.8 | 5.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,008.7 | 1,774.3 | 5.08× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,060.5 | 1,783.2 | 5.08× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,110.8 | 67,519.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| searchsorted | 1,024 elements | 15,452.2 | 3,036.8 | 5.09× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,475.7 | 1,467.7 | 5.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,140.0 | 420.0 | 5.10× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 773.5 | 151.7 | 5.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,960.0 | 580.0 | 5.10× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,771.8 | 3,480.9 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 486,977.3 | 95,212.5 | 5.11× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 344,301.8 | 67,282.8 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,876.7 | 366.5 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,848.8 | 1,141.0 | 5.13× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 18,895.3 | 3,675.6 | 5.14× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 17,611.3 | 3,421.5 | 5.15× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 17,638.8 | 3,422.1 | 5.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 344,787.5 | 66,777.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 31,982.0 | 6,182.2 | 5.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,001.6 | 773.4 | 5.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 711.5 | 137.5 | 5.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,710.0 | 910.0 | 5.18× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 342,753.3 | 66,174.0 | 5.18× faster |
| around | 1,024 elements | 1,755.5 | 338.8 | 5.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 796.2 | 153.5 | 5.19× faster |
| Arguments: index range | 512 × 3, float64 | 30,310.0 | 5,830.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,799.9 | 1,500.0 | 5.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,400.0 | 2,000.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 17,783.5 | 3,419.3 | 5.20× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,957.3 | 1,529.3 | 5.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,810.0 | 1,500.0 | 5.21× faster |
| Output reuse: mean | 512 × 3, float64 | 10,093.8 | 1,938.5 | 5.21× faster |
| full | 1,024 elements | 1,210.0 | 232.0 | 5.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 9,057.5 | 1,734.5 | 5.22× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,957.0 | 1,523.0 | 5.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,858.6 | 1,120.3 | 5.23× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,695.0 | 2,044.0 | 5.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| broadcast shapes | 3 elements | 1,413.2 | 269.0 | 5.25× faster |
| ravel multi index | 3 elements | 1,360.7 | 258.8 | 5.26× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,903.7 | 1,122.5 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,029.3 | 574.6 | 5.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,821.1 | 345.3 | 5.27× faster |
| broadcast shapes | 1,024 elements | 1,428.0 | 270.5 | 5.28× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 532,354.7 | 100,828.5 | 5.28× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,366.8 | 258.6 | 5.29× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,980.8 | 1,509.2 | 5.29× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 230,253.5 | 43,458.5 | 5.30× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 89,026.2 | 16,769.5 | 5.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 796.5 | 150.0 | 5.31× faster |
| hstack | 1,024 elements | 2,423.2 | 456.1 | 5.31× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,703.5 | 1,448.7 | 5.32× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,800.0 | 5.32× faster |
| fabs | 1,024 elements | 2,651.0 | 497.7 | 5.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.2 | 142.5 | 5.33× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,038.5 | 1,508.5 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 1,800.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,535.5 | 287.5 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,181.2 | 221.1 | 5.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,892.6 | 1,289.5 | 5.35× faster |
| round | 1,024 elements | 1,564.4 | 292.6 | 5.35× faster |
| indices | 32 × 32 | 3,545.3 | 663.0 | 5.35× faster |
| Arguments: fromiter count | 512 Python integers | 9,095.0 | 1,700.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,350.0 | 999.9 | 5.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,657.0 | 309.4 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,655.9 | 308.6 | 5.37× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,811.3 | 1,453.8 | 5.37× faster |
| outer | 1,024 elements | 17,575.5 | 3,267.3 | 5.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 772.0 | 143.5 | 5.38× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,271.5 | 2,835.3 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 531,745.5 | 98,421.2 | 5.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,422.7 | 263.3 | 5.40× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,700.0 | 5.41× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 19,551.7 | 3,613.7 | 5.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,700.0 | 5.41× faster |
| broadcast to | 3 elements | 2,363.7 | 436.5 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,499.9 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,499.9 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,949.2 | 1,467.3 | 5.42× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,085.0 | 1,860.0 | 5.42× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 229,514.0 | 42,319.0 | 5.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,640.0 | 1,775.0 | 5.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,219.5 | 1,143.7 | 5.44× faster |
| searchsorted | 3 elements | 1,088.2 | 200.0 | 5.44× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 795.0 | 146.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,739.8 | 1,053.9 | 5.45× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,243.8 | 3,707.8 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,700.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,150.0 | 5.48× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 528,011.3 | 96,300.5 | 5.48× faster |
| Arguments: unique equal nan | 512 elements | 13,820.0 | 2,520.0 | 5.48× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,179.7 | 215.0 | 5.49× faster |
| broadcast to | 1,024 elements | 2,402.8 | 437.5 | 5.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,412.5 | 257.0 | 5.50× faster |
| hypot | 1,024 elements | 5,301.8 | 964.4 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,435.9 | 260.9 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,498.4 | 4,085.5 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,441.4 | 261.7 | 5.51× faster |
| integer operator.true divide | 3 elements, int64 | 1,048.9 | 190.4 | 5.51× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,681.8 | 1,392.5 | 5.52× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 2,100.0 | 5.52× faster |
| meshgrid | two 32-element vectors | 14,182.0 | 2,567.2 | 5.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,758.5 | 1,584.0 | 5.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,862.1 | 1,059.8 | 5.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,594.9 | 288.3 | 5.53× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,935.2 | 710.5 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,099.9 | 1,100.0 | 5.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,410.2 | 4,040.2 | 5.55× faster |
| integer operator.matmul | 3 elements, int64 | 924.1 | 166.6 | 5.55× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,988.8 | 1,440.0 | 5.55× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 24,799.0 | 4,468.5 | 5.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,500.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,250.8 | 3,996.9 | 5.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,316.4 | 4,000.8 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,953.5 | 4,110.5 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,700.0 | 5.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,732.3 | 488.5 | 5.59× faster |
| where | 3 elements | 951.9 | 170.2 | 5.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Array method: mean | 1,024 elements | 2,832.0 | 505.3 | 5.61× faster |
| array | 1,024 elements | 35,887.0 | 6,395.0 | 5.61× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,239.2 | 576.5 | 5.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D vector cross product | pre-existing rows | 471.1 | 83.7 | 5.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,418.4 | 3,971.5 | 5.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,604.7 | 283.6 | 5.66× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 600.0 | 5.67× faster |
| repeat | 3 elements | 1,190.2 | 210.0 | 5.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 519,398.5 | 91,635.0 | 5.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,500.0 | 5.68× faster |
| argsort | 3 elements, non-monotonic | 1,243.0 | 218.3 | 5.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,312.8 | 3,560.0 | 5.71× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 442,472.0 | 77,508.7 | 5.71× faster |
| right shift | 1,024 elements | 1,902.6 | 333.1 | 5.71× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 522,514.0 | 91,299.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,200.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| take | 3 elements | 1,046.0 | 182.5 | 5.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,884.8 | 676.6 | 5.74× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 758.2 | 132.0 | 5.74× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,450.0 | 600.0 | 5.75× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 776.0 | 134.7 | 5.76× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,906.4 | 3,455.8 | 5.76× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,565.0 | 1,486.0 | 5.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,350.0 | 1,100.0 | 5.77× faster |
| left shift | 1,024 elements | 1,566.8 | 271.2 | 5.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,700.0 | 4,100.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,343.0 | 231.5 | 5.80× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 446,790.5 | 77,006.3 | 5.80× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,940.2 | 1,368.2 | 5.80× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,350.3 | 3,844.3 | 5.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 534,569.0 | 91,922.2 | 5.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,837.3 | 1,341.5 | 5.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,700.0 | 5.85× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,972.0 | 27,778.7 | 5.87× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 187,817.2 | 31,975.0 | 5.87× faster |
| operator.right shift | 1,024 elements | 1,955.8 | 332.0 | 5.89× faster |
| zeros like: dtype=bool | 8 elements | 1,180.0 | 200.0 | 5.90× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,556.8 | 1,450.0 | 5.90× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 445,375.5 | 75,303.0 | 5.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,600.0 | 5.92× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,391.8 | 1,753.2 | 5.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,145.0 | 530.0 | 5.93× faster |
| fromiter | 1,024 elements | 17,751.2 | 2,989.5 | 5.94× faster |
| interp | 1,024 elements | 7,912.8 | 1,332.5 | 5.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,735.5 | 964.8 | 5.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,477.5 | 1,425.8 | 5.95× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,551.0 | 1,436.0 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,025.4 | 1,011.7 | 5.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,994.5 | 1,006.3 | 5.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,519.0 | 1,427.2 | 5.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 446,045.5 | 74,690.7 | 5.97× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,977.3 | 665.7 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,947.7 | 659.8 | 5.98× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,491.5 | 1,417.8 | 5.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,941.4 | 657.8 | 5.99× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 457,873.0 | 76,357.5 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 150.0 | 6.00× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 458,085.8 | 76,172.2 | 6.01× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,894.0 | 1,311.8 | 6.02× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 735.0 | 121.8 | 6.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,560.2 | 1,417.7 | 6.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,567.6 | 259.4 | 6.04× faster |
| sum | 1,024 elements | 1,687.6 | 279.1 | 6.05× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,538.3 | 253.9 | 6.06× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 16,685.4 | 2,747.6 | 6.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,079.5 | 507.0 | 6.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,100.0 | 6.09× faster |
| Output reuse: stack | 8 × 3, float64 | 2,799.3 | 459.5 | 6.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,592.6 | 261.3 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,200.1 | 1,500.0 | 6.13× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 12,365.3 | 2,015.2 | 6.14× faster |
| Arguments: index range | 8 × 3, float64 | 2,684.0 | 435.5 | 6.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 2,400.0 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,593.7 | 2,041.3 | 6.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,625.0 | 747.3 | 6.19× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,920.3 | 1,278.3 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,099.9 | 500.0 | 6.20× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,500.0 | 2,500.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,771.5 | 1,249.5 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,599.9 | 900.0 | 6.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,478.5 | 237.5 | 6.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,593.0 | 255.5 | 6.24× faster |
| argmin | 3 elements | 1,099.0 | 175.5 | 6.26× faster |
| Output reuse: radians | 512 × 3, float64 | 2,628.7 | 419.7 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.1 | 1,500.0 | 6.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,565.6 | 409.4 | 6.27× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 278,588.5 | 44,314.0 | 6.29× faster |
| take | 1,024 elements | 4,405.5 | 700.8 | 6.29× faster |
| argmax | 3 elements | 1,151.0 | 183.0 | 6.29× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,795.0 | 2,030.0 | 6.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,090.0 | 490.0 | 6.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,621.9 | 257.0 | 6.31× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,548.5 | 1,670.2 | 6.32× faster |
| zeros like: dtype=int | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,850.0 | 1,400.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,605.5 | 253.9 | 6.32× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,457.7 | 1,178.7 | 6.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,835.0 | 1,710.0 | 6.34× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,615.0 | 2,780.0 | 6.34× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,015.0 | 2,050.0 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,999.9 | 1,100.0 | 6.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,550.0 | 400.0 | 6.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,479.3 | 857.8 | 6.39× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,200.1 | 4,100.0 | 6.39× faster |
| Output reuse: stack | 512 × 3, float64 | 7,416.7 | 1,160.3 | 6.39× faster |
| zeros like: dtype=bool | 512 elements | 1,280.0 | 200.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,500.0 | 6.40× faster |
| stack | 3 elements | 2,434.5 | 380.1 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,399.2 | 373.8 | 6.42× faster |
| expand dims | 3 elements | 1,551.0 | 241.0 | 6.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,700.0 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,500.0 | 6.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| around | 3 elements | 1,176.3 | 180.7 | 6.51× faster |
| expand dims | 1,024 elements | 1,569.8 | 241.0 | 6.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,107.3 | 476.3 | 6.52× faster |
| operator.left shift | 1,024 elements | 1,672.8 | 255.7 | 6.54× faster |
| ravel multi index | 1,024 elements | 6,479.0 | 988.0 | 6.56× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,081.7 | 1,226.3 | 6.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,700.0 | 6.59× faster |
| argwhere | 1,024 elements | 7,237.3 | 1,096.7 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 507,127.0 | 76,425.3 | 6.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,860.0 | 11,130.0 | 6.64× faster |
| zeros like: dtype=float | 512 elements | 1,400.0 | 210.0 | 6.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,695.5 | 3,393.7 | 6.69× faster |
| operator.matmul | 3 elements | 921.8 | 137.5 | 6.70× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,780.2 | 563.5 | 6.71× faster |
| zeros like: dtype=int | 512 elements | 1,410.0 | 210.0 | 6.71× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 180.0 | 6.72× faster |
| random.randint | 1,024 elements | 11,821.5 | 1,757.5 | 6.73× faster |
| Array method: any | 1,024 elements | 2,711.2 | 403.0 | 6.73× faster |
| Array method: sum | 3 elements | 632.2 | 93.9 | 6.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,625.0 | 4,240.0 | 6.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,595.7 | 236.0 | 6.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,950.0 | 10,770.0 | 6.77× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,840.0 | 1,157.0 | 6.78× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,517.0 | 223.7 | 6.78× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 2,500.0 | 6.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 501,617.5 | 73,683.0 | 6.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,450.0 | 800.0 | 6.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,769.9 | 992.6 | 6.82× faster |
| meshgrid | two 3-element vectors | 12,331.8 | 1,795.7 | 6.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,700.0 | 6.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,558.2 | 952.0 | 6.89× faster |
| Array method: mean | 3 elements | 2,324.0 | 337.0 | 6.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,146.0 | 889.2 | 6.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,487.9 | 791.0 | 6.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 445,544.2 | 64,147.2 | 6.95× faster |
| Output reuse: prod | 512 × 3, float64 | 6,462.0 | 930.0 | 6.95× faster |
| ones | 1,024 elements | 1,247.9 | 179.5 | 6.95× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,804.8 | 1,121.3 | 6.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,500.0 | 2,800.0 | 6.96× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 495,996.5 | 70,974.7 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,599.9 | 800.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 450.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| deg2rad | 1,024 elements | 1,974.4 | 282.0 | 7.00× faster |
| radians | 1,024 elements | 2,009.2 | 285.5 | 7.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,834.2 | 1,112.5 | 7.04× faster |
| split | 1,024 elements | 7,342.8 | 1,040.8 | 7.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,620.0 | 9,440.0 | 7.06× faster |
| array split | 1,024 elements | 6,743.0 | 954.5 | 7.06× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,791.3 | 1,099.7 | 7.08× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,025.0 | 9,590.0 | 7.09× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,457.4 | 204.7 | 7.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,301.5 | 884.7 | 7.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,914.8 | 1,108.2 | 7.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,954.3 | 273.4 | 7.15× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,765.5 | 63,702.2 | 7.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,096.2 | 292.8 | 7.16× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 2,400.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| cos | 1,024 elements | 4,226.8 | 589.1 | 7.18× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 457,160.5 | 63,411.0 | 7.21× faster |
| Arguments: take clip | 512 × 3, float64 | 6,210.0 | 860.0 | 7.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,598.8 | 221.1 | 7.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,400.0 | 470.0 | 7.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 495,484.0 | 68,471.3 | 7.24× faster |
| ones like | 1,024 elements | 1,757.7 | 242.8 | 7.24× faster |
| sin | 1,024 elements | 4,183.5 | 577.4 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 500.0 | 7.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,721.7 | 920.3 | 7.30× faster |
| indices | 2 × 2 | 2,611.5 | 357.3 | 7.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,375.0 | 870.0 | 7.33× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,049.3 | 1,097.0 | 7.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,450.0 | 470.0 | 7.34× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,750.0 | 510.0 | 7.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,980.9 | 946.5 | 7.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,636.5 | 1,034.3 | 7.38× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,180.0 | 970.0 | 7.40× faster |
| split | 3 elements | 6,421.8 | 867.3 | 7.40× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,630.0 | 220.0 | 7.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,042.7 | 275.0 | 7.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 595.0 | 7.45× faster |
| inner | 3 elements | 968.8 | 129.5 | 7.48× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,224.5 | 3,364.5 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 399.9 | 7.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,671.5 | 355.5 | 7.51× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,366.0 | 314.8 | 7.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,300.0 | 7.52× faster |
| array split | 3 elements | 5,848.5 | 776.8 | 7.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,545.0 | 470.0 | 7.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,935.0 | 650.0 | 7.59× faster |
| zeros like | 1,024 elements | 1,335.7 | 175.7 | 7.60× faster |
| Arguments: interp period | 8 elements | 11,307.2 | 1,487.0 | 7.60× faster |
| Output reuse: amin | 8 × 3, float64 | 2,277.5 | 297.2 | 7.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,495.0 | 585.0 | 7.68× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,585.0 | 40,770.0 | 7.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,201.8 | 804.3 | 7.71× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 437,866.0 | 56,593.2 | 7.74× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,812.8 | 622.0 | 7.74× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,402.7 | 955.9 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,298.5 | 296.2 | 7.76× faster |
| ones like | 3 elements | 1,417.0 | 182.0 | 7.79× faster |
| round | 3 elements | 1,121.4 | 143.0 | 7.84× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 436,506.5 | 55,544.7 | 7.86× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,634.0 | 842.8 | 7.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,310.5 | 925.0 | 7.90× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,245.0 | 790.0 | 7.91× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,645.0 | 460.0 | 7.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,450.0 | 560.0 | 7.95× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,900.0 | 3,000.0 | 7.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 481,190.7 | 60,399.0 | 7.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 3,100.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,486.5 | 2,282.0 | 8.10× faster |
| prod | 3 elements | 1,377.5 | 169.8 | 8.11× faster |
| cumsum | 3 elements | 1,590.5 | 195.0 | 8.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,014.2 | 2,562.3 | 8.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,686.0 | 933.5 | 8.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 24,800.0 | 3,000.0 | 8.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,895.0 | 6,760.0 | 8.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 530.0 | 8.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,000.1 | 2,900.0 | 8.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| ones | 3 elements | 942.5 | 113.6 | 8.30× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,239.0 | 3,400.0 | 8.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,671.5 | 917.5 | 8.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Output reuse: std | 512 × 3, float64 | 31,007.3 | 3,683.3 | 8.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,070.0 | 600.0 | 8.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,740.0 | 6,710.0 | 8.46× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,902.7 | 224.3 | 8.48× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,961.3 | 937.2 | 8.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.1 | 800.0 | 8.50× faster |
| 2D vector dot product | pre-existing rows | 710.3 | 83.4 | 8.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,324.2 | 1,672.3 | 8.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,785.0 | 6,850.0 | 8.58× faster |
| 3D vector dot product | pre-existing rows | 714.8 | 82.9 | 8.62× faster |
| Output reuse: round | 8 × 3, float64 | 1,095.0 | 127.0 | 8.62× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,753.3 | 1,362.7 | 8.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 56,220.0 | 6,510.0 | 8.64× faster |
| linspace | 1,024 elements | 6,183.1 | 715.4 | 8.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,213.0 | 371.5 | 8.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,599.9 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,920.0 | 6,445.0 | 8.68× faster |
| repeat | 1,024 elements | 7,053.5 | 811.8 | 8.69× faster |
| random.uniform | 3 elements | 2,099.2 | 241.5 | 8.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,075.0 | 580.0 | 8.75× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,670.0 | 190.0 | 8.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,405.1 | 842.2 | 8.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,020.0 | 6,710.0 | 8.80× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,860.7 | 211.3 | 8.81× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,635.0 | 3,360.0 | 8.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.9 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 27,400.0 | 3,100.0 | 8.84× faster |
| Output reuse: prod | 8 × 3, float64 | 2,014.8 | 227.0 | 8.88× faster |
| mean | 1,024 elements | 3,226.0 | 361.8 | 8.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 750.0 | 8.93× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,845.0 | 3,330.0 | 8.96× faster |
| dot | 3 elements | 731.1 | 81.4 | 8.98× faster |
| isneginf | 3 elements | 1,630.0 | 181.5 | 8.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,740.0 | 6,540.0 | 8.98× faster |
| interp.periodic | 3 elements | 11,114.2 | 1,236.7 | 8.99× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,350.0 | 3,265.0 | 8.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,399.9 | 600.0 | 9.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 400.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| zeros like | 3 elements | 1,062.6 | 117.9 | 9.01× faster |
| diagflat | 32 elements | 4,818.5 | 534.2 | 9.02× faster |
| Arguments: std correction | 512 × 3, float64 | 29,945.0 | 3,320.0 | 9.02× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,625.0 | 6,480.0 | 9.05× faster |
| hstack | 3 elements | 1,716.8 | 189.7 | 9.05× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,278.2 | 251.0 | 9.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,905.0 | 540.0 | 9.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,299.9 | 800.0 | 9.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,705.0 | 840.0 | 9.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,885.2 | 50,570.0 | 9.17× faster |
| Output reuse: var | 512 × 3, float64 | 29,816.2 | 3,239.0 | 9.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,285.7 | 248.0 | 9.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,152.3 | 50,441.5 | 9.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 460,524.0 | 49,825.0 | 9.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,909.5 | 49,827.2 | 9.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,302.7 | 1,539.5 | 9.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,770.2 | 190.3 | 9.30× faster |
| clip | 3 elements | 2,187.9 | 234.8 | 9.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,500.0 | 590.0 | 9.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 759.0 | 81.3 | 9.34× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,254.2 | 241.0 | 9.35× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,783.0 | 403.7 | 9.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.1 | 700.0 | 9.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.1 | 749.9 | 9.47× faster |
| tile | 1,024 elements | 3,572.8 | 377.2 | 9.47× faster |
| outer | 3 elements | 2,372.5 | 249.7 | 9.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| nansum | 1,024 elements, finite/NaN | 10,079.3 | 1,052.0 | 9.58× faster |
| Output reuse: sum | 8 × 3, float64 | 2,160.0 | 225.2 | 9.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,007.8 | 104.7 | 9.63× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,575.0 | 2,965.0 | 9.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,095.3 | 113.5 | 9.65× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 982.8 | 101.6 | 9.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 998.4 | 103.1 | 9.68× faster |
| linspace: dtype=int64 | 8 samples | 6,345.0 | 655.0 | 9.69× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 772.8 | 79.8 | 9.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 103.1 | 9.70× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,001.6 | 103.1 | 9.71× faster |
| Arguments: var correction | 512 × 3, float64 | 28,400.0 | 2,920.0 | 9.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,750.5 | 179.0 | 9.78× faster |
| any | 3 elements | 2,270.8 | 232.0 | 9.79× faster |
| Arguments: unique options | 512 elements | 33,050.0 | 3,360.0 | 9.84× faster |
| 2D vector squared length | pre-existing rows | 792.6 | 80.6 | 9.84× faster |
| ptp | 3 elements | 2,470.0 | 251.0 | 9.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 3D vector squared length | pre-existing rows | 790.3 | 80.1 | 9.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,430.0 | 550.0 | 9.87× faster |
| squared length | 3 elements | 803.7 | 81.2 | 9.90× faster |
| tan | 1,024 elements | 6,198.5 | 626.2 | 9.90× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 36,484.3 | 3,683.0 | 9.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,029.7 | 103.9 | 9.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| linspace: dtype=float64 | 8 samples | 5,500.0 | 550.0 | 10.00× faster |
| diagflat | 3 elements | 4,331.2 | 430.8 | 10.06× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,499.0 | 248.5 | 10.06× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,860.0 | 2,860.0 | 10.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,259.2 | 322.5 | 10.11× faster |
| cumprod | 3 elements | 1,466.8 | 144.0 | 10.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,331.0 | 227.2 | 10.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 699.9 | 10.29× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,834.2 | 372.5 | 10.29× faster |
| squared length | 16,384 values, stepped bool | 7,325.5 | 710.5 | 10.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 200.0 | 10.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 500.0 | 10.40× faster |
| amin | 3 elements | 1,307.8 | 125.6 | 10.42× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 28,774.2 | 2,759.0 | 10.43× faster |
| Output reuse: take | 512 × 3, float64 | 6,319.3 | 602.5 | 10.49× faster |
| var | 1,024 elements | 12,387.3 | 1,179.0 | 10.51× faster |
| unique: axis=0, return counts | 512 × 2 | 252,700.0 | 24,050.0 | 10.51× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,652.5 | 251.0 | 10.57× faster |
| amax | 3 elements | 1,304.2 | 123.3 | 10.58× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,409.8 | 227.2 | 10.60× faster |
| arccos | 1,024 elements | 6,667.5 | 627.0 | 10.63× faster |
| std | 1,024 elements | 13,099.3 | 1,231.8 | 10.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,014.8 | 281.3 | 10.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,032.4 | 281.3 | 10.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,016.0 | 277.5 | 10.87× faster |
| unique: return index | 8 elements | 6,015.0 | 550.0 | 10.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,585.0 | 510.0 | 10.95× faster |
| Output reuse: clip | 8 × 3, float64 | 2,330.5 | 212.7 | 10.95× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 18,256.0 | 1,663.5 | 10.97× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,350.0 | 2,400.0 | 10.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,200.1 | 2,200.0 | 11.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 44,180.0 | 4,015.0 | 11.00× faster |
| sum | 3 elements | 1,349.6 | 121.8 | 11.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,210.0 | 560.0 | 11.09× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,177.8 | 283.0 | 11.23× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,666.8 | 415.2 | 11.24× faster |
| Output reuse: all | 512 × 3, float64 | 8,839.7 | 784.3 | 11.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,815.7 | 161.0 | 11.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,089.2 | 185.2 | 11.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,050.8 | 1,510.9 | 11.28× faster |
| linspace: dtype=bool | 8 samples | 5,870.0 | 520.0 | 11.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,081.3 | 1,507.8 | 11.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,559.0 | 224.6 | 11.39× faster |
| isposinf | 3 elements | 2,141.8 | 187.2 | 11.44× faster |
| Output reuse: all | 8 × 3, float64 | 2,312.3 | 201.3 | 11.49× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,350.0 | 2,200.0 | 11.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.1 | 1,200.0 | 11.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,239.8 | 1,478.1 | 11.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,134.0 | 39,200.0 | 11.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,050.0 | 1,200.0 | 11.71× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 457,068.0 | 39,033.0 | 11.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,350.0 | 370.0 | 11.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.1 | 4,499.9 | 11.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,985.7 | 167.5 | 11.86× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,390.0 | 370.0 | 11.86× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,497.5 | 38,298.0 | 11.87× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 453,457.5 | 38,153.3 | 11.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 459,409.8 | 38,506.5 | 11.93× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 471,024.0 | 39,319.2 | 11.98× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 458,302.7 | 38,257.0 | 11.98× faster |
| linspace: retstep=True | 8 samples | 4,915.0 | 410.0 | 11.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 457,638.5 | 38,056.3 | 12.03× faster |
| Output reuse: any | 8 × 3, float64 | 2,415.0 | 200.8 | 12.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,250.0 | 4,500.0 | 12.06× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,912.3 | 240.5 | 12.11× faster |
| unique: axis=0, return index | 512 × 2 | 277,770.0 | 22,810.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,150.0 | 12.22× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,580.3 | 129.0 | 12.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,645.0 | 21,945.0 | 12.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,590.0 | 210.0 | 12.33× faster |
| linspace: endpoint=False | 8 samples | 4,645.0 | 375.0 | 12.39× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,085.0 | 570.0 | 12.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,343.0 | 1,472.7 | 12.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,953.2 | 236.3 | 12.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,700.0 | 2,200.0 | 12.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,964.3 | 2,526.3 | 12.65× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 445,626.8 | 35,016.5 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,537.3 | 34,409.3 | 12.86× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,715.0 | 287.5 | 12.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,003.5 | 303.5 | 13.19× faster |
| Array method: all | 3 elements | 1,271.9 | 96.4 | 13.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,055.9 | 303.9 | 13.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,306.6 | 247.7 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 1,100.0 | 13.41× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,852.5 | 212.0 | 13.46× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,490.2 | 259.0 | 13.48× faster |
| mean | 3 elements | 2,681.8 | 198.8 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| tile | 3 elements | 2,833.8 | 206.5 | 13.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,074.2 | 875.8 | 13.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,579.5 | 256.2 | 13.97× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.1 | 1,650.0 | 14.00× faster |
| random.seed | seed value | 1,411.0 | 100.5 | 14.04× faster |
| 2D vector distance | pre-existing rows | 1,958.8 | 139.3 | 14.07× faster |
| 3D vector distance | pre-existing rows | 1,992.2 | 140.6 | 14.17× faster |
| unravel index | 1,024 elements | 15,321.7 | 1,077.5 | 14.22× faster |
| distance | 3 elements | 2,018.0 | 141.4 | 14.28× faster |
| 3D vector length (norm) | pre-existing rows | 1,349.0 | 93.7 | 14.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,050.0 | 349.9 | 14.43× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,437.2 | 653.0 | 14.45× faster |
| any | 1,024 elements | 3,485.8 | 239.3 | 14.57× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,500.1 | 1,600.0 | 14.69× faster |
| sum | 128 values, packed bool | 2,690.3 | 182.2 | 14.76× faster |
| 2D vector length (norm) | pre-existing rows | 1,332.0 | 90.2 | 14.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,245.0 | 1,230.0 | 14.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,855.0 | 1,540.0 | 14.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,240.0 | 3,890.0 | 14.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,826.5 | 255.0 | 15.01× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,695.0 | 1,700.0 | 15.11× faster |
| 2D vector squared distance | pre-existing rows | 1,310.2 | 86.5 | 15.15× faster |
| 3D vector squared distance | pre-existing rows | 1,302.7 | 85.8 | 15.18× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,426.0 | 159.8 | 15.19× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,750.0 | 510.0 | 15.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,195.0 | 3,860.0 | 15.34× faster |
| squared distance | 3 elements | 1,329.1 | 86.3 | 15.40× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 694,464.0 | 45,017.3 | 15.43× faster |
| linalg.norm | 3 elements | 1,442.3 | 93.5 | 15.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,115.0 | 1,430.0 | 15.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,535.0 | 1,450.0 | 15.54× faster |
| roll | 1,024 elements | 8,037.8 | 516.5 | 15.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,880.0 | 185.0 | 15.57× faster |
| all | 3 elements | 2,128.5 | 136.1 | 15.64× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,039.5 | 130.2 | 15.66× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 458,709.0 | 29,041.7 | 15.79× faster |
| random.randint | 3 elements | 4,748.3 | 298.5 | 15.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,260.0 | 3,725.0 | 15.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,236.7 | 829.7 | 15.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,055.0 | 3,700.0 | 15.96× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,820.0 | 239.3 | 15.97× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 202,735.7 | 12,665.0 | 16.01× faster |
| argwhere | 3 elements | 2,393.9 | 149.5 | 16.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 400.0 | 16.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 800.0 | 16.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 444,314.5 | 27,117.7 | 16.38× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,747.7 | 26,906.7 | 16.49× faster |
| determinant | 3 × 3 | 2,934.4 | 177.8 | 16.50× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 462,004.8 | 27,987.0 | 16.51× faster |
| linalg.det | 3 × 3 | 2,907.1 | 175.6 | 16.55× faster |
| in-place mod | 1,024 elements | 8,299.9 | 500.0 | 16.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 443,065.0 | 26,522.7 | 16.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,973.8 | 26,042.7 | 17.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,435.0 | 200.0 | 17.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,303.5 | 248.8 | 17.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,358.2 | 248.4 | 17.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,250.0 | 800.0 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 800.0 | 17.87× faster |
| 3D vector normalization | pre-existing rows | 2,265.6 | 125.9 | 18.00× faster |
| 2D vector normalization | pre-existing rows | 2,207.2 | 122.5 | 18.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,450.0 | 800.0 | 18.06× faster |
| normalize | 3 elements | 2,202.5 | 121.2 | 18.17× faster |
| unique | 1,024 elements | 13,442.0 | 739.3 | 18.18× faster |
| roll | 3 elements | 7,284.5 | 391.3 | 18.62× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,563.4 | 237.2 | 19.24× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,490.8 | 336.0 | 19.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| unique: return counts | 8 elements | 9,585.0 | 490.0 | 19.56× faster |
| Output reuse: any | 512 × 3, float64 | 9,294.8 | 473.2 | 19.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,607.0 | 232.0 | 19.86× faster |
| Output reuse: mean | 8 × 3, float64 | 4,501.3 | 225.7 | 19.94× faster |
| nanmax | 3 elements, finite/NaN | 3,020.3 | 150.2 | 20.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,585.5 | 226.6 | 20.24× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,521.5 | 319.8 | 20.40× faster |
| nanmin | 3 elements, finite/NaN | 3,080.0 | 151.0 | 20.40× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,670.0 | 3,500.0 | 20.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 600.0 | 20.67× faster |
| linspace | 3 elements | 4,903.3 | 236.0 | 20.78× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,018.0 | 709.5 | 21.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,100.0 | 900.0 | 21.22× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,390.0 | 3,440.0 | 21.63× faster |
| Output reuse: var | 8 × 3, float64 | 11,666.0 | 536.5 | 21.74× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,477.7 | 288.0 | 22.49× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,390.0 | 2,390.0 | 22.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,170.0 | 3,510.0 | 22.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,605.0 | 2,430.0 | 22.88× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,750.0 | 600.0 | 22.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,900.0 | 599.9 | 23.17× faster |
| allclose | 16 × 16, strided float64, broadcast column | 27,339.8 | 1,173.5 | 23.30× faster |
| Output reuse: std | 8 × 3, float64 | 12,278.3 | 524.7 | 23.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,835.0 | 2,410.0 | 23.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 500.0 | 23.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,775.0 | 700.0 | 23.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,355.0 | 2,340.0 | 24.08× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,511.3 | 474.5 | 24.26× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,520.0 | 3,290.0 | 24.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,300.0 | 500.0 | 24.60× faster |
| Arguments: unique equal nan | 8 elements | 9,694.7 | 393.5 | 24.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,619.0 | 227.0 | 24.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,400.0 | 500.0 | 24.80× faster |
| Array protocol: contains | 3 int64 elements | 1,734.3 | 69.3 | 25.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.1 | 500.0 | 25.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 41,646.5 | 1,615.7 | 25.78× faster |
| Arguments: var correction | 8 × 3, float64 | 11,370.5 | 432.3 | 26.31× faster |
| Arguments: unique options | 8 elements | 18,505.8 | 699.0 | 26.47× faster |
| isclose | 16 × 16, strided float64, broadcast column | 23,709.8 | 881.0 | 26.91× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,477.3 | 166.0 | 26.97× faster |
| nansum | 3 elements, finite/NaN | 4,367.0 | 161.8 | 27.00× faster |
| unique: return counts | 512 elements | 13,010.0 | 480.0 | 27.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,019.7 | 402.5 | 29.86× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,468.3 | 368.0 | 31.16× faster |
| isclose | 16 × 16, strided int64, broadcast column | 24,728.0 | 776.5 | 31.85× faster |
| Arguments: std correction | 8 × 3, float64 | 11,968.0 | 359.0 | 33.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,051.5 | 351.0 | 34.33× faster |
| unique | 3 elements | 7,600.1 | 219.7 | 34.60× faster |
| isclose | 3 elements | 15,391.3 | 405.5 | 37.96× faster |
| sum | 16,384 values, packed bool | 15,767.8 | 381.5 | 41.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,768.0 | 896.0 | 47.73× faster |
| std | 3 elements | 11,221.5 | 212.0 | 52.93× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 131,111.5 | 2,448.8 | 53.54× faster |
| unique: axis=0, return index | 8 × 2 | 37,455.0 | 690.0 | 54.28× faster |
| var | 3 elements | 10,386.0 | 176.5 | 58.84× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 60,505.0 | 1,020.0 | 59.32× faster |
| unique: axis=0, return counts | 8 × 2 | 46,850.0 | 730.0 | 64.18× faster |
| allclose | 3 elements | 17,422.7 | 255.7 | 68.12× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 37,234.7 | 287.0 | 129.74× faster |
| cross | 3 elements | 17,191.5 | 132.5 | 129.78× faster |
| 3D vector cross product | pre-existing rows | 17,205.5 | 130.8 | 131.53× faster |
| Array protocol: repr | 3 int64 elements | 21,261.5 | 101.0 | 210.50× faster |
| coplanar | 4 points | 23,819.3 | 69.7 | 341.49× faster |
| coplanar | 1,024 points | 1,429,677.7 | 2,138.7 | 668.46× faster |
| get vector math | Python setting | — | 67.0 | — |
| set vector math | Python setting | — | 60.3 | — |
| vector math | Python setting | — | 1,295.1 | — |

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
